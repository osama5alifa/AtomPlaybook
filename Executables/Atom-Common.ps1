# Shared helpers for the scripts in this folder.
# Load with: . (Join-Path $PSScriptRoot 'Atom-Common.ps1')
$atomKey = 'HKLM:\SOFTWARE\Project Atom'
$atomFolder = Join-Path $env:SystemRoot 'Atom'
$atomLog = Join-Path $atomFolder 'Logs\playbook.log'
$adminSid = '*S-1-5-32-544'

# One line per step: time, step, result, message. Reads the same on every Windows language.
function Write-AtomLog([string]$step, [ValidateSet('OK', 'SKIPPED', 'FAILED', 'INFO')][string]$result, [string]$message = '') {
    # The log may be shared for support, so user names stay out of it
    $message = ($message -replace '(?i)(\\Users\\)(?!Public\\|Default\\)[^\\"]+', '$1<user>') -replace '\s+', ' '
    $line = '{0}  {1,-7}  {2}  {3}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $result, $step, $message
    Write-Host $line.TrimEnd()
    try {
        $folder = Split-Path $atomLog -Parent
        if (-not (Test-Path -LiteralPath $folder)) { [void][IO.Directory]::CreateDirectory($folder) }
        [IO.File]::AppendAllText($atomLog, $line.TrimEnd() + "`r`n", [Text.Encoding]::UTF8)
    } catch { Write-Host "Log not written: $($_.Exception.Message)" }
}

# Runs one step and writes how it ended. The step may return a short text for the log.
# 'SKIPPED: reason' as the text marks a step that had nothing to do.
function Invoke-AtomStep([string]$step, [scriptblock]$action) {
    try {
        $text = [string](& $action | Select-Object -Last 1)
        if ($text -like 'SKIPPED:*') { Write-AtomLog $step 'SKIPPED' $text.Substring(8).Trim() }
        else { Write-AtomLog $step 'OK' $text }
    } catch {
        Write-AtomLog $step 'FAILED' "$($_.Exception.Message) (line $($_.InvocationInfo.ScriptLineNumber))"
    }
}

function Get-AtomValue([string]$path, [string]$name) {
    $item = Get-ItemProperty -LiteralPath $path -Name $name -ErrorAction SilentlyContinue
    if ($item) { return $item.$name }
}

function Set-AtomValue([string]$path, [string]$name, $value, [string]$type = 'DWord') {
    if (-not (Test-Path -LiteralPath $path)) { New-Item -Path $path -Force -ErrorAction Stop | Out-Null }
    New-ItemProperty -LiteralPath $path -Name $name -Value $value -PropertyType $type -Force -ErrorAction Stop | Out-Null
}

# Chassis type first, battery second: a UPS on a desktop also shows up as a battery.
function Test-AtomLaptop {
    param([int[]]$Chassis, [object]$HasBattery)
    if (-not $PSBoundParameters.ContainsKey('Chassis')) {
        $Chassis = @((Get-CimInstance Win32_SystemEnclosure -ErrorAction SilentlyContinue).ChassisTypes)
    }
    # Portable, laptop, notebook, handheld, docking station, sub notebook, expansion,
    # tablet, convertible, detachable (SMBIOS chassis types)
    if (@($Chassis | Where-Object { $_ -in 8, 9, 10, 11, 12, 14, 18, 30, 31, 32 }).Count) { return $true }
    # Desktop, low profile, pizza box, mini tower, tower, all in one, space saving,
    # lunch box, main server, rack, sealed case, mini PC, stick PC
    if (@($Chassis | Where-Object { $_ -in 3, 4, 5, 6, 7, 13, 15, 16, 17, 23, 24, 35, 36 }).Count) { return $false }
    if (-not $PSBoundParameters.ContainsKey('HasBattery')) {
        $HasBattery = [bool](Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue)
    }
    return [bool]$HasBattery
}

# True when Windows still has servicing work to finish after a restart.
function Test-AtomServicingPending([switch]$SinceStart) {
    if ((Get-AtomValue $atomKey 'PendingUpdateAtStart') -eq 1) { return $true }
    if ($SinceStart) { return $false }
    if (Test-Path -LiteralPath (Join-Path $env:SystemRoot 'WinSxS\pending.xml')) { return $true }
    $servicing = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing'
    foreach ($name in 'RebootPending', 'RebootInProgress', 'PackagesPending') {
        if (Test-Path -LiteralPath "$servicing\$name") { return $true }
    }
    # The subkeys of SessionsPending are old, finished sessions. Only this value counts.
    return [bool](Get-AtomValue "$servicing\SessionsPending" 'Exclusive')
}

# True after Trim-ComponentStore.ps1 has run on this Windows. DISM must not work on a
# trimmed store. A repair or a new Windows brings the store back and has a new install date.
function Test-AtomStoreTrimmed {
    $mark = Get-AtomValue $atomKey 'StoreTrimmed'
    return $null -ne $mark -and $mark -eq (Get-AtomValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' 'InstallDate')
}

# One-time startup task under \Atom\ for work that has to wait for the next start. The
# playbook folder is gone by then, so the scripts are copied to C:\Windows\Atom first.
# The first script is the one that runs.
function Register-AtomStartupTask([string]$name, [string[]]$scripts, [string]$arguments) {
    $folder = Join-Path $atomFolder $name
    [void][IO.Directory]::CreateDirectory($folder)
    foreach ($file in @('Atom-Common.ps1') + $scripts) { Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination $folder -Force -ErrorAction Stop }
    $action = New-ScheduledTaskAction -Execute 'PowerShell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$folder\$($scripts[0])`" $arguments"
    $trigger = New-ScheduledTaskTrigger -AtStartup
    $trigger.Delay = 'PT5M'
    $principal = New-ScheduledTaskPrincipal -UserId 'S-1-5-18' -LogonType ServiceAccount -RunLevel Highest
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Hours 12)
    Register-ScheduledTask -TaskPath '\Atom\' -TaskName $name -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Force -ErrorAction Stop | Out-Null
}

function Unregister-AtomStartupTask([string]$name) {
    Unregister-ScheduledTask -TaskPath '\Atom\' -TaskName $name -Confirm:$false -ErrorAction SilentlyContinue
    [void](Remove-AtomPath (Join-Path $atomFolder $name))
}

# Runs a program for at most this many seconds and returns its exit code. Only for programs
# that are safe to stop, so never for DISM or compact.exe.
function Invoke-AtomProgram([string]$file, [string]$arguments, [int]$seconds) {
    $process = Start-Process -FilePath $file -ArgumentList $arguments -WindowStyle Hidden -PassThru
    # Without this line Windows PowerShell does not keep the exit code
    $null = $process.Handle
    if (-not $process.WaitForExit($seconds * 1000)) {
        try { $process.Kill() } catch { }
        throw "$(Split-Path $file -Leaf) did not end within $seconds seconds"
    }
    return $process.ExitCode
}

# Registers an installed app again for the signed-in user, from its manifest. In a process
# of its own, because the command has no time limit. The work itself is done by a service.
function Register-AtomApp([string]$manifest) {
    $command = "try { Add-AppxPackage -DisableDevelopmentMode -ForceApplicationShutdown -Register '$($manifest.Replace("'", "''"))' -ErrorAction Stop } catch { exit `$_.Exception.HResult }"
    $code = Invoke-AtomProgram "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" "-NoProfile -ExecutionPolicy Bypass -Command `"$command`"" 300
    if ($code -ne 0) { throw "not registered, 0x$('{0:X8}' -f $code)" }
}

# Checks a path before a delete and returns it in full form. Deletes nothing.
# Refuses empty paths, wildcards, drive roots and the main Windows folders.
function Resolve-AtomDeletePath([string]$Path) {
    if ([string]::IsNullOrWhiteSpace($Path) -or $Path -match '[*?"%]' -or $Path -notmatch '^[A-Za-z]:\\') { throw "refused to delete '$Path'" }
    $full = [IO.Path]::GetFullPath($Path).TrimEnd('\')
    $protected = @($env:SystemRoot, $env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:ProgramData, $env:USERPROFILE,
        (Join-Path $env:SystemRoot 'System32'), (Join-Path $env:SystemRoot 'SysWOW64'), (Join-Path $env:SystemRoot 'WinSxS'),
        (Join-Path $env:SystemRoot 'SystemApps'), (Join-Path $env:ProgramFiles 'WindowsApps'), (Join-Path $env:SystemDrive '\Users'))
    if ($full.Length -lt 4 -or $protected -contains $full) { throw "refused to delete '$full'" }
    return $full
}

# Removes every link to another folder below this one. icacls /T would walk through them
# and change the permissions of files outside.
function Remove-AtomLink([string]$folder) {
    try { $list = [IO.Directory]::GetDirectories($folder) }
    catch [UnauthorizedAccessException] {
        & icacls.exe $folder /setowner $adminSid /C /L /Q 2>$null | Out-Null
        & icacls.exe $folder /reset /C /L /Q 2>$null | Out-Null
        & icacls.exe $folder /grant "${adminSid}:(F)" /C /L /Q 2>$null | Out-Null
        $list = [IO.Directory]::GetDirectories($folder)
    }
    foreach ($path in $list) {
        $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop
        if ($item.LinkType -in 'Junction', 'SymbolicLink') { $item.Delete() } else { Remove-AtomLink $path }
    }
}

# Deletes one file or folder. A link or junction is removed itself, its target is
# never touched. Returns $true when the path is gone.
function Remove-AtomPath([string]$Path, [switch]$TakeOwnership) {
    $full = Resolve-AtomDeletePath $Path
    $item = Get-Item -LiteralPath $full -Force -ErrorAction SilentlyContinue
    if (-not $item) { return $true }
    if ($item.LinkType -in 'Junction', 'SymbolicLink') {
        $item.Delete()
        return $true
    }
    for ($try = 0; $try -lt 2; $try++) {
        # rd deletes read-only files and removes links inside the folder without following them
        if ($item.PSIsContainer) { try { [void](Invoke-AtomProgram 'cmd.exe' "/d /c rd /s /q `"$full`"" 900) } catch { return $false } }
        else { Remove-Item -LiteralPath $full -Force -ErrorAction SilentlyContinue }
        if (-not (Test-Path -LiteralPath $full)) { return $true }
        if (-not $TakeOwnership -or $try) { break }
        if ($item.PSIsContainer) { try { Remove-AtomLink $full } catch { return $false } }
        # icacls instead of takeown: takeown asks a question whose answer depends on the Windows language
        # /reset drops deny entries too, such as the one Remove-Edge.ps1 sets
        foreach ($change in "/setowner $adminSid", '/reset', "/grant ${adminSid}:(F)") {
            try { [void](Invoke-AtomProgram 'icacls.exe' "`"$full`" $change /T /C /L /Q" 600) } catch { return $false }
        }
    }
    return $false
}

# Stops a service and waits up to 30 seconds. Stop-Service alone has no limit.
function Stop-AtomService([string]$name) {
    $service = Get-Service -Name $name -ErrorAction SilentlyContinue
    if (-not $service) { return }
    Stop-Service -Name $name -Force -NoWait -ErrorAction SilentlyContinue
    try { $service.WaitForStatus('Stopped', [TimeSpan]::FromSeconds(30)) } catch { }
}

# True when the option was ticked or chosen in the wizard (main.yml writes them)
function Test-AtomOption([string]$name) {
    return (Get-AtomValue "$atomKey\Options" $name) -eq 1
}

# Finds the registry of a user that is already loaded: by SID, or under the name AME
# gives to users that are not signed in.
function Get-AtomLoadedHive([string]$sid, [string]$folder, [string]$root = 'Registry::HKEY_USERS') {
    if (Test-Path -LiteralPath "$root\$sid") { return "$root\$sid" }
    foreach ($key in Get-ChildItem -LiteralPath $root -ErrorAction SilentlyContinue) {
        if ($key.PSChildName -notlike 'AME_UserHive_*' -or $key.PSChildName -like '*_Classes') { continue }
        $path = "$root\$($key.PSChildName)"
        $local = [string](Get-AtomValue "$path\Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Folders" 'Local AppData')
        if ($local.StartsWith("$folder\", [StringComparison]::OrdinalIgnoreCase)) { return $path }
    }
}

# Runs the block once for every user on the PC, signed in or not. The block gets the
# root of the user's registry ($null when it cannot be opened) and the profile folder.
function Invoke-AtomUser([scriptblock]$action) {
    $list = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList'
    foreach ($entry in Get-ChildItem -LiteralPath $list | Where-Object { $_.PSChildName -match '^S-1-(5-21|12-1)-[\d-]+$' }) {
        $sid = $entry.PSChildName
        $folder = ([string]$entry.GetValue('ProfileImagePath')).TrimEnd('\')
        if (-not $folder -or -not (Test-Path -LiteralPath $folder)) { continue }
        $hive = Get-AtomLoadedHive $sid $folder
        $loaded = $false
        if (-not $hive) {
            & reg.exe load "HKU\Atom_$sid" (Join-Path $folder 'NTUSER.DAT') 2>$null | Out-Null
            if ($LASTEXITCODE -eq 0) { $hive = "Registry::HKEY_USERS\Atom_$sid"; $loaded = $true }
        }
        try { & $action $hive $folder }
        finally {
            if ($loaded) {
                [GC]::Collect(); [GC]::WaitForPendingFinalizers()
                & reg.exe unload "HKU\Atom_$sid" 2>$null | Out-Null
            }
        }
    }
}

# Writes one marked block to the hosts file, or removes it when there are no names.
# Lines of the user are never changed.
function Set-AtomHosts([string]$tag, [string[]]$names, [string]$file = (Join-Path $env:SystemRoot 'System32\drivers\etc\hosts')) {
    $start = "# AtomOS $tag start"
    $end = "# AtomOS $tag end"
    # One byte per letter: comments of the user stay the same in every encoding
    $bytes = [Text.Encoding]::GetEncoding(28591)
    $text = if (Test-Path -LiteralPath $file) { [IO.File]::ReadAllText($file, $bytes) } else { '' }
    $clean = [regex]::Replace($text, "(?ms)^$([regex]::Escape($start))\r?\n.*?^$([regex]::Escape($end))[ \t]*(\r?\n|\z)", '')
    if ($names) {
        if ($clean -and -not $clean.EndsWith("`n")) { $clean += "`r`n" }
        $clean += (@($start) + @($names | ForEach-Object { "0.0.0.0 $_" }) + $end -join "`r`n") + "`r`n"
    }
    if ($clean -cne $text) {
        if (Test-Path -LiteralPath $file) { (Get-Item -LiteralPath $file -Force).IsReadOnly = $false }
        [IO.File]::WriteAllText($file, $clean, $bytes)
    }
}
