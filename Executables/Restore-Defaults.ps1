# Upgrade only: gives back to Windows what an earlier AtomOS changed, so that the chosen
# profile starts from the values of Windows and ends the same as on a new install.
# Restore-Defaults.csv lists every value and service. An entry is touched only while it
# still holds what AtomOS wrote; a value that the user changed later stays.
# Called by main.yml as TrustedInstaller, before the first change.
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

# Registry numbers are read as signed, the list has them unsigned
function ConvertTo-Text($value) {
    if ($value -is [int]) { return [string][BitConverter]::ToUInt32([BitConverter]::GetBytes($value), 0) }
    return [string]$value
}

# Returns $true when the value was put back. An empty $windows means that Windows has no such value.
function Restore-Value([string]$path, [string]$name, [string]$old, [string]$windows) {
    $key = Get-Item -LiteralPath $path -ErrorAction SilentlyContinue
    if (-not $key -or $key.GetValueNames() -notcontains $name) { return $false }
    $current = ConvertTo-Text $key.GetValue($name, $null, 'DoNotExpandEnvironmentNames')
    $list = $old.Split('|')
    if ($list -notcontains $current -and @($list | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_) }) -notcontains $current) { return $false }
    # .NET instead of Remove-ItemProperty: some names start with *, which that would read as a wildcard
    $kind = $key.GetValueKind($name)
    $writable = (Get-Item -LiteralPath (Split-Path $path -Parent)).OpenSubKey((Split-Path $path -Leaf), $true)
    try {
        if ($windows -eq '') { $writable.DeleteValue($name) }
        elseif ($kind -eq 'DWord') { $writable.SetValue($name, [BitConverter]::ToInt32([BitConverter]::GetBytes([uint32]$windows), 0), $kind) }
        else { $writable.SetValue($name, $windows, $kind) }
    } finally { $writable.Close() }
    return $true
}

# $original holds the start types from before the first AtomOS, when a backup of them exists.
# $after holds those at the end of the last run: a service that differs was changed by the user
function Restore-Service($row, $original, [string]$root = 'HKLM:\SYSTEM\CurrentControlSet\Services', $after = @{}) {
    $current = Get-AtomValue "$root\$($row.Path)" 'Start'
    if ($after.ContainsKey($row.Path) -and $after[$row.Path] -ne [string]$current) { return $false }
    if ($null -eq $current -or $row.Old.Split('|') -notcontains [string]$current) { return $false }
    $start = if ($original.ContainsKey($row.Path)) { $original[$row.Path] } else { $row.Windows }
    if ([int]$start -eq $current) { return $false }
    Set-AtomValue "$root\$($row.Path)" 'Start' ([int]$start)
    return $true
}

if ((Get-AtomValue $atomKey 'PreviousInstall') -ne 1) {
    Write-AtomLog 'Upgrade' 'SKIPPED' 'no earlier AtomOS on this PC'
    return
}
$tiny = Test-AtomOption 'profile-tiny'
$rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'Restore-Defaults.csv'))

Invoke-AtomStep 'Upgrade: values of Windows' {
    $count = 0
    $failed = @()
    $gameBar = Get-AppxPackage -AllUsers -Name 'Microsoft.XboxGamingOverlay' -ErrorAction SilentlyContinue
    foreach ($row in $rows | Where-Object { $_.Kind -ne 'service' -and $_.Path -like 'HKLM\*' }) {
        # The silent answer to calls for Game Bar stays for as long as Game Bar is missing
        if (-not $gameBar -and $row.Path -like '*\Classes\ms-gam*') { continue }
        # Only Tiny of 0.1.2 writes it. Before that a 0 is the choice of the user
        if ($row.Name -eq 'DevicePasswordLessBuildVersion' -and (Get-AtomValue $atomKey 'PreviousProfile') -ne 'profile-tiny') { continue }
        $path = $row.Path -replace '^HKLM\\', 'HKLM:\'
        try {
            if ($row.Kind -eq 'key') { if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Recurse -Force -ErrorAction Stop; $count++ } }
            elseif (Restore-Value $path $row.Name $row.Old $row.Windows) { $count++ }
        } catch { $failed += "$path\$($row.Name)" }
    }
    if ($failed) { throw "$count put back, not possible: $($failed -join ', ')" }
    "$count put back"
}

Invoke-AtomStep 'Upgrade: user settings' {
    $user = @($rows | Where-Object { $_.Path -like 'HKCU\*' })
    $restore = {
        param($hive)
        if (-not $hive) { return }
        foreach ($row in $user) {
            try { [void](Restore-Value ($hive + $row.Path.Substring(4)) $row.Name $row.Old $row.Windows) } catch { Write-AtomLog 'Upgrade: user settings' 'INFO' "$($row.Name): $($_.Exception.Message)" }
        }
    }
    Invoke-AtomUser $restore
    # Settings for accounts that are made later. AME Wizard has this registry open.
    if (Test-Path -LiteralPath 'Registry::HKEY_USERS\AME_UserHive_Default') { & $restore 'Registry::HKEY_USERS\AME_UserHive_Default' }
}

$after = @{}
$afterFile = Join-Path $atomFolder 'Backup\services-after.csv'
if (Test-Path -LiteralPath $afterFile) { Import-Csv -LiteralPath $afterFile | ForEach-Object { $after[$_.Name] = $_.Start } }

Invoke-AtomStep 'Upgrade: services' {
    $original = @{}
    $file = [string](Get-AtomValue $atomKey 'OriginalServices')
    if ($file -and (Test-Path -LiteralPath $file)) { Import-Csv -LiteralPath $file | ForEach-Object { $original[$_.Name] = $_.Start } }
    $count = 0
    $failed = @()
    foreach ($row in $rows | Where-Object { $_.Kind -eq 'service' }) {
        try { if (Restore-Service $row $original -after $after) { $count++ } } catch { $failed += $row.Path }
    }
    # What the user changed is kept in the list that the last step writes, for the run after this
    $user = @($after.Keys | Where-Object { $now = Get-AtomValue "HKLM:\SYSTEM\CurrentControlSet\Services\$_" 'Start'; $null -ne $now -and [string]$now -ne $after[$_] } | ForEach-Object { "$_=$($after[$_])" })
    Set-AtomValue $atomKey 'UserServices' ([string[]]$user) MultiString
    # The last step of this run writes it again. A run that stops halfway leaves none
    Remove-Item -LiteralPath $afterFile -Force -ErrorAction SilentlyContinue
    # Lite gives the Xbox services a process of their own (23-tuned.yml). 0x10 = own, 0x20 = shared
    foreach ($name in 'XblAuthManager', 'XblGameSave', 'XboxNetApiSvc', 'XboxGipSvc') {
        $key = "HKLM:\SYSTEM\CurrentControlSet\Services\$name"
        if ((Get-AtomValue $key 'Type') -eq 0x10) { Set-AtomValue $key 'Type' 0x20 }
    }
    if ($failed) { throw "$count put back, not possible: $($failed -join ', ')" }
    "$count put back"
}

Invoke-AtomStep 'Upgrade: scheduled tasks' {
    # From 0.1.2 on, Standard turns off no task that another profile wants
    if ($after.Count -and (Get-AtomValue $atomKey 'FinishedProfile') -eq 'profile-standard') { return 'SKIPPED: Standard was here before' }
    # The task files turn off again what the chosen profile does not want
    $folders = 'Application Experience', 'PI', 'CloudExperienceHost', 'Maps', 'MemoryDiagnostic', 'Defrag', 'DiskFootprint', 'Sysmain', 'Diagnosis', 'Maintenance', 'RetailDemo', 'WindowsUpdate', 'UpdateOrchestrator', 'WaaSMedic' | ForEach-Object { "\Microsoft\Windows\$_\" }
    $tasks = @(Get-ScheduledTask -TaskPath ($folders + '\Microsoft\XblGameSave\') -ErrorAction SilentlyContinue | Where-Object { $_.State -eq 'Disabled' -and $_.TaskName -ne 'Sqm-Tasks' })
    $tasks | Enable-ScheduledTask -ErrorAction SilentlyContinue | Out-Null
    "$($tasks.Count) switched on"
}

Invoke-AtomStep 'Upgrade: start of Windows' {
    # Not there on most PCs, and then bcdedit reports an error that means nothing
    foreach ($name in 'disableelamdrivers', 'disabledynamictick') { & bcdedit.exe /deletevalue '{current}' $name 2>$null | Out-Null }
    if ($tiny) { return }
    & bcdedit.exe /set '{current}' recoveryenabled yes 2>$null | Out-Null
    if (((& bcdedit.exe /enum '{current}' 2>$null) -join "`n") -match '(?im)^\s*hypervisorlaunchtype\s+(?!Auto)\S') { & bcdedit.exe /set '{current}' hypervisorlaunchtype auto | Out-Null }
}

if ($tiny) { return }

Invoke-AtomStep 'Upgrade: paging file and hibernation' {
    # Work that a Tiny install left for the next start
    foreach ($name in 'Atom-CheckPagefile', 'Atom-TrimComponentStore') { Unregister-AtomStartupTask $name }
    $memory = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'
    # ?: lets Windows choose the drive and the size
    if (-not (@(Get-AtomValue $memory 'PagingFiles') -join '')) { Set-AtomValue $memory 'PagingFiles' ([string[]]@('?:\pagefile.sys')) MultiString }
    # Standard never turned it off. 21-light.yml turns it off again on desktops. Versions
    # before 0.1.2 did not write the profile down; only Tiny and Lite wrote RequestedUnits.
    $last = Get-AtomValue $atomKey 'PreviousProfile'
    # The second sign also counts when a first run of Standard was stopped halfway
    $wasOff = ($last -and $last -ne 'profile-standard') -or $null -ne (Get-AtomValue "$atomKey\TimerResolution" 'RequestedUnits')
    if ($wasOff -and (Get-AtomValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' 'HibernateEnabled') -eq 0) { & powercfg.exe /h on }
}

if ((Test-AtomOption 'profile-standard') -and (Test-AtomOption 'defender-keep')) {
    Invoke-AtomStep 'Upgrade: Windows Security icon' {
        $program = Join-Path $env:SystemRoot 'System32\SecurityHealthSystray.exe'
        if (-not (Test-Path -LiteralPath $program)) { return 'SKIPPED: not on this PC' }
        Set-AtomValue 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' 'SecurityHealth' '%windir%\system32\SecurityHealthSystray.exe' ExpandString
    }
}

# Deleted services cannot be put back from here
$missing = @('wuauserv', 'UsoSvc', 'WaaSMedicSvc') + @(if (Test-AtomOption 'defender-keep') { 'WinDefend' })
$missing = @($missing | Where-Object { -not (Test-Path -LiteralPath "HKLM:\SYSTEM\CurrentControlSet\Services\$_") })
if ((Test-AtomOption 'store-xbox-keep') -and -not (Get-AppxPackage -AllUsers -Name 'Microsoft.WindowsStore' -ErrorAction SilentlyContinue)) { Write-AtomLog 'Upgrade: Microsoft Store' 'FAILED' 'an earlier run removed it. Keep cannot bring it back' }
if ($missing) { Write-AtomLog 'Upgrade: removed parts' 'FAILED' "an earlier profile deleted $($missing -join ', '). Only a repair install or a new install of Windows brings them back" }
