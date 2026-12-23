# Writes C:\AtomOS-Report.txt: the state of Windows, the steps that failed, and a comparison
# of what the task files asked for with what is there now.
# Called by 70-final.yml as TrustedInstaller. Changes nothing except the report.
param(
    [string]$Configuration = (Join-Path (Split-Path $PSScriptRoot -Parent) 'Configuration'),
    [string[]]$Options,
    [int]$Build = [Environment]::OSVersion.Version.Build,
    [switch]$PlanOnly
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

if (-not $Options) { $Options = @((Get-Item -LiteralPath "$atomKey\Options" -ErrorAction SilentlyContinue).Property) }

# The rules of AME Wizard: in a list one entry without ! has to match, and all with ! too
function Test-Option([string]$text) {
    foreach ($name in $text.Split('&')) {
        $name = $name.Trim()
        if ($name.StartsWith('!')) { if ($Options -contains $name.Substring(1)) { return $false } }
        elseif ($Options -notcontains $name) { return $false }
    }
    return $true
}
function Test-Build([string]$text) {
    if ($text -notmatch '^(!?)(>=|<=|>|<|)(\d+)$') { return $false }
    $number = [int]$Matches[3]
    $result = switch ($Matches[2]) { '>=' { $Build -ge $number } '<=' { $Build -le $number } '>' { $Build -gt $number } '<' { $Build -lt $number } default { $Build -eq $number } }
    return $result -ne ($Matches[1] -eq '!')
}
function Test-List([string[]]$list, [scriptblock]$test) {
    if (-not $list) { return $true }
    $any = $false
    foreach ($item in $list) {
        $ok = & $test $item
        if ($item.StartsWith('!')) { if (-not $ok) { return $false } } elseif ($ok) { $any = $true }
    }
    return $any
}
function Test-Condition($data) {
    if ($data.option -and -not (Test-Option $data.option)) { return $false }
    return (Test-List $data.options { param($x) Test-Option $x }) -and (Test-List $data.builds { param($x) Test-Build $x })
}

# Reads one line such as "- !service: {name: 'x', operation: delete}". Every action that is
# compared here is written on one line; tools\read-tasks.js checks that.
function Read-Action([string]$line) {
    if ($line -notmatch '^\s*- !(\w+): \{(.*)\}\s*$') { return }
    $data = @{ action = $Matches[1] }
    foreach ($part in [regex]::Matches($Matches[2], "(\w+): (?:\[([^\]]*)\]|'((?:[^']|'')*)'|([^,]*))")) {
        $name = $part.Groups[1].Value
        if ($part.Groups[2].Success) { $data[$name] = @($part.Groups[2].Value.Split(',') | ForEach-Object { $_.Trim().Trim("'") }) }
        elseif ($part.Groups[3].Success) { $data[$name] = $part.Groups[3].Value.Replace("''", "'") }
        else { $data[$name] = $part.Groups[4].Value.Trim() }
    }
    return $data
}

# The last write wins, as in Windows
function Read-Plan {
    $plan = [ordered]@{}
    $read = {
        param([string]$file)
        $lines = [IO.File]::ReadAllLines((Join-Path $Configuration $file))
        # An option above the actions counts for the whole file
        foreach ($line in $lines) { if ($line -match '^option: (\S+)') { if (-not (Test-Option $Matches[1].Trim("'"))) { return } } elseif ($line -eq 'actions:') { break } }
        foreach ($line in $lines) {
            $data = Read-Action $line
            if (-not $data -or -not (Test-Condition $data)) { continue }
            switch ($data.action) {
                'task' { & $read $data.path }
                'service' { $plan["service|$($data.name)"] = if ($data.operation -eq 'change') { $data.startup } else { 'deleted' } }
                'scheduledTask' { $plan["task|$($data.path)"] = if ($data.operation -eq 'disable') { 'disabled' } else { 'deleted' } }
                'appx' { if ($data.type -eq 'family') { $plan["app|$($data.name)"] = 'deleted' } }
                'registryValue' { $plan["registry|$($data.path)|$($data.value)"] = if ($data.operation -eq 'delete') { 'deleted' } else { [string]$data.data } }
                'registryKey' {
                    if ($data.operation -eq 'add') { continue }
                    foreach ($name in @($plan.Keys | Where-Object { $_.StartsWith("registry|$($data.path)", [StringComparison]::OrdinalIgnoreCase) -and $_[9 + $data.path.Length] -in '|', '\' })) { $plan[$name] = 'deleted' }
                }
            }
        }
    }
    & $read 'main.yml'
    return $plan
}

$plan = Read-Plan
if ($PlanOnly) { return $plan }
# The UCPD driver of Windows refuses every change to this value. The widgets button is off
# through the policy AllowNewsAndInterests, so a refusal is not a difference.
$plan.Remove('registry|HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced|TaskbarDa')

# User settings are read from the first signed-in user
$user = @(Get-ChildItem -LiteralPath 'Registry::HKEY_USERS' -ErrorAction SilentlyContinue | Where-Object { $_.PSChildName -match '^S-1-(5-21|12-1)-[\d-]+$' })[0]

function Get-Actual([string]$kind, [string]$name) {
    switch ($kind) {
        'service' {
            $key = Get-Item -LiteralPath "HKLM:\SYSTEM\CurrentControlSet\Services\$name" -ErrorAction SilentlyContinue
            # A running service stays in the list, marked for deletion, until the next start
            if (-not $key -or $key.GetValue('DeleteFlag') -eq 1) { return 'deleted' }
            return [string]$key.GetValue('Start')
        }
        'task' {
            $task = Get-ScheduledTask -TaskPath ((Split-Path $name -Parent).TrimEnd('\') + '\') -TaskName (Split-Path $name -Leaf) -ErrorAction SilentlyContinue
            if (-not $task) { return 'deleted' }
            if ([string]$task.State -eq 'Disabled') { return 'disabled' } else { return 'active' }
        }
        'app' { if ($script:apps -like $name) { return 'installed' } else { return 'deleted' } }
        'registry' {
            $path, $value = $name.Split('|')
            if ($path -like 'HKCU\*') { if (-not $user) { return }; $path = "Registry::$($user.Name)$($path.Substring(4))" }
            else { $path = $path -replace '^HKLM\\', 'Registry::HKEY_LOCAL_MACHINE\' -replace '^HKCR\\', 'Registry::HKEY_CLASSES_ROOT\' }
            $key = Get-Item -LiteralPath $path -ErrorAction SilentlyContinue
            if (-not $key -or $key.GetValueNames() -notcontains $value) { return 'deleted' }
            $data = $key.GetValue($value, $null, 'DoNotExpandEnvironmentNames')
            if ($data -is [byte[]]) { return [BitConverter]::ToString($data).Replace('-', '') }
            if ($data -is [int]) { $data = [BitConverter]::ToUInt32([BitConverter]::GetBytes($data), 0) }
            return [string]$data
        }
    }
}

function Test-Same([string]$kind, [string]$wanted, [string]$actual) {
    if ($wanted -eq $actual -or [Environment]::ExpandEnvironmentVariables($wanted) -eq [Environment]::ExpandEnvironmentVariables($actual)) { return $true }
    # A service, task or app that this Windows does not have needs no change
    # unless the plan is to start it with Windows.
    return $kind -ne 'registry' -and $actual -eq 'deleted' -and -not ($kind -eq 'service' -and $wanted -eq '2')
}

$report = New-Object Collections.Generic.List[string]
function Add-Line([string]$name, [string]$text) { $report.Add($name.PadRight(19) + ': ' + $text) }
# One line that cannot be read must not cost the whole report
function Get-Text([scriptblock]$action) { try { return [string](& $action) } catch { return 'unknown' } }

Invoke-AtomStep 'Report' {
    $state = Get-ItemProperty -LiteralPath $atomKey -ErrorAction Stop
    $system = Get-CimInstance Win32_OperatingSystem
    $free = (New-Object IO.DriveInfo $env:SystemDrive).AvailableFreeSpace
    $report.Add('AtomOS verification report')
    Add-Line 'Generated' (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
    Add-Line 'Windows' "$($system.Caption) build $Build"
    Add-Line 'Options' ($Options -join ', ')
    if ($Options -contains 'defender-keep' -and $Options -notcontains 'profile-tiny') { Add-Line 'TO DO' 'open Windows Security and switch every protection back on' }
    $report.Add('')
    Add-Line 'Free space' "$([math]::Round($free / 1GB, 1)) GB$(if ($state.FreeMBAtStart) { ", $([math]::Round($state.FreeMBAtStart / 1KB, 1)) GB at the start" })"
    Add-Line 'Reserved storage' $(if ($state.ReservedStorage) { $state.ReservedStorage } else { 'not changed' })
    if ($state.TrimResult) { Add-Line 'Component store' $state.TrimResult }
    $files = [string](Get-AtomValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management' 'PagingFiles')
    Add-Line 'Paging file' $(if ($files) { $files } else { 'off after the restart' })
    Add-Line 'Hibernation' $(if ((Get-AtomValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' 'HibernateEnabled') -eq 1) { 'on' } else { 'off' })
    Add-Line 'Recovery' (Get-Text {
        $file = Join-Path $env:SystemRoot 'System32\Recovery\ReAgent.xml'
        if ((Test-Path -LiteralPath $file) -and ([xml][IO.File]::ReadAllText($file)).WindowsRE.InstallState.state -eq '1') { 'on' } else { 'off' }
    })
    # The answer is in the language of Windows, so it is shown and not interpreted
    Add-Line 'CompactOS' (Get-Text { & compact.exe /CompactOS:query | Where-Object { $_.Trim() } | Select-Object -First 1 })
    Add-Line 'Windows Update' $(if (Test-Path -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services\wuauserv') { 'present' } else { 'removed' })
    Add-Line 'Edge' $(if (${env:ProgramFiles(x86)}, $env:ProgramFiles | Where-Object { $_ -and (Test-Path -LiteralPath "$_\Microsoft\Edge\Application\msedge.exe") }) { 'PRESENT' } else { 'removed' })
    Add-Line 'WebView2' $state.WebView2
    Add-Line 'Browser' "$($state.Browser) $($state.BrowserInstall)".Trim()
    Add-Line 'Search' $(if ($state.KeepSearch -eq 1) { 'kept' } else { 'off' })
    Add-Line '0.5 ms timer' $(if ((Get-AtomValue "$atomKey\TimerResolution" 'Enabled') -eq 1) { 'on' } else { 'off' })
    Add-Line 'App Installer' $(if (Get-AppxPackage -AllUsers -Name 'Microsoft.DesktopAppInstaller' -ErrorAction SilentlyContinue) { 'present' } else { 'MISSING' })
    Add-Line 'Processes' (Get-Process).Count
    Add-Line 'Services running' @(Get-CimInstance Win32_Service -Filter "State='Running'").Count
    Add-Line 'Network adapter' (Get-Text { (Get-NetAdapter -Physical | ForEach-Object { "$($_.InterfaceDescription) (driver $($_.DriverVersion))" }) -join ', ' })

    $report.Add('')
    $report.Add('FAILED STEPS (all steps: C:\Windows\Atom\Logs\playbook.log)')
    $log = @(Get-Content -LiteralPath $atomLog -Encoding UTF8 -ErrorAction SilentlyContinue)
    # Only this run: the log keeps the earlier ones
    $first = 0
    for ($i = $log.Count - 1; $i -ge 0; $i--) { if ($log[$i] -like '*Start of the playbook*') { $first = $i; break } }
    $failed = @($log | Select-Object -Skip $first | Where-Object { $_ -match '^\S+ \S+  FAILED ' })
    if ($failed) { $report.AddRange([string[]]$failed) } else { $report.Add('none') }

    $script:apps = @(Get-AppxPackage -AllUsers -ErrorAction SilentlyContinue | ForEach-Object { $_.PackageFamilyName })
    $different = foreach ($entry in $plan.GetEnumerator()) {
        $kind, $name = $entry.Key.Split('|', 2)
        $actual = Get-Actual $kind $name
        if ($null -ne $actual -and -not (Test-Same $kind $entry.Value $actual)) { "$kind  $($name.Replace('|', '\'))  planned: $($entry.Value)  now: $actual" }
    }
    $report.Add('')
    $report.Add("PLANNED AND ACTUAL: $($plan.Count) settings compared, $(@($different).Count) different")
    if ($different) { $report.AddRange([string[]]@($different)) }
    $report.Add('A difference is not always an error: Windows protects some settings and changes others back.')

    [IO.File]::WriteAllLines("$env:SystemDrive\AtomOS-Report.txt", $report, (New-Object Text.UTF8Encoding($true)))
    "$(@($different).Count) of $($plan.Count) settings differ, $($failed.Count) failed step(s)"
}
