# Disk cleanup at the end of the playbook.
# Called by 70-final.yml as TrustedInstaller:
#   Standard   no switch: temporary files and caches only. Restore points, event logs,
#              update history and an earlier Windows stay.
#   Lite       -FullWinSxS: more folders, then the component cleanup
#   Tiny       -FullWinSxS -Extreme: the same without DISM. 24-shrink.yml has done that
#              part, and after the trim there DISM must not run again.
#   -Temp      temporary folders only. The last step of the playbook.
param(
    [switch]$Temp,
    [switch]$FullWinSxS,
    [switch]$Extreme
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

# An update was waiting for a restart when the playbook started. Its files must
# survive until that restart.
$skipServicing = Test-AtomServicingPending -SinceStart
$standard = -not $FullWinSxS
$own = @($PSScriptRoot.Split('\')) + 'AME'

# Empties a folder. Files in use stay, links are removed without touching their target.
# The playbook still runs from a folder below TEMP, so every name in its path is left out.
function Clear-Folder([string]$path) {
    $path = Resolve-AtomDeletePath $path
    foreach ($item in Get-ChildItem -LiteralPath $path -Force -ErrorAction SilentlyContinue) {
        if ($own -contains $item.Name) { continue }
        if ($item.PSIsContainer) { try { [void](Remove-AtomPath $item.FullName) } catch { } }
        else { Remove-Item -LiteralPath $item.FullName -Force -ErrorAction SilentlyContinue }
    }
}

if ($Temp) {
    Invoke-AtomStep 'Cleanup: temporary files' {
        $folders = "$env:SystemRoot\Temp", "$env:SystemRoot\SystemTemp"
        # TEMP can point to a folder or drive that also holds files of the user
        if ($env:TEMP -match '\\te?mp\\?$') { $folders += $env:TEMP }
        foreach ($folder in $folders) { Clear-Folder $folder }
    }
    return
}

Invoke-AtomStep 'Cleanup: Windows disk cleanup' {
    $caches = 'Active Setup Temp Folders', 'BranchCache', 'Delivery Optimization Files', 'Diagnostic Data Viewer database files',
        'Downloaded Program Files', 'Internet Cache Files', 'Offline Pages Files', 'Old ChkDsk Files', 'RetailDemo Offline Content',
        'System error memory dump files', 'System error minidump files', 'Temporary Files', 'Temporary Sync Files', 'Thumbnail Cache',
        'Windows Error Reporting Files'
    if (-not $standard) {
        $caches += 'Device Driver Packages', 'Setup Log Files', 'Windows Defender'
        # Could service Windows, and on Tiny the component store is trimmed by now
        if (-not $Extreme) { $caches += 'Language Pack' }
        if (-not $skipServicing) { $caches += 'Temporary Setup Files', 'Upgrade Discarded Files', 'Windows Reset Log Files', 'Windows Upgrade Log Files' }
    }
    # Every other entry loses the mark an older version may have set. 'User file versions'
    # is File History, and 'Update Cleanup' would service the component store.
    foreach ($key in Get-ChildItem -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches') {
        if ($caches -contains $key.PSChildName) { Set-AtomValue $key.PSPath 'StateFlags1337' 2 }
        else { Remove-ItemProperty -LiteralPath $key.PSPath -Name 'StateFlags1337' -Force -ErrorAction SilentlyContinue }
    }
    [void](Invoke-AtomProgram "$env:SystemRoot\System32\cleanmgr.exe" '/sagerun:1337' 600)
}

Invoke-AtomStep 'Cleanup: folders' {
    # Holds files in System32\sru and System32\WDI open
    if (-not $standard) { Stop-AtomService 'DPS' }
    $windows = $env:SystemRoot
    $folders = "$windows\LiveKernelReports", "$env:ProgramData\Microsoft\Windows\WER"
    if (-not $standard) { $folders += "$windows\Panther", "$windows\System32\LogFiles", "$windows\System32\SleepStudy", "$windows\System32\sru", "$windows\System32\WDI\LogFiles" }
    # Downloaded updates for other PCs. Tiny has no delivery service left that could empty it
    if ($Extreme) { $folders += "$windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache" }
    # The list of files that search has read. Windows makes a new one when search is turned on
    if (-not $standard -and -not (Test-AtomOption 'keep-search')) {
        Stop-AtomService 'WSearch'
        $folders += "$env:ProgramData\Microsoft\Search\Data\Applications\Windows"
    }
    if (-not $skipServicing) {
        $folders += "$windows\SoftwareDistribution\Download"
        # Tiny has no Windows Update that could read its list
        if ($Extreme) { $folders += "$windows\SoftwareDistribution\DataStore" }
        if (-not $standard) { $folders += "$windows\Logs" }
        # The DISM steps of the playbook may need it until the restart
        if (-not $standard -and -not (Test-AtomServicingPending) -and -not (Get-Process -Name 'TiWorker' -ErrorAction SilentlyContinue)) { $folders += "$windows\CbsTemp" }
    }
    foreach ($folder in $folders) { Clear-Folder $folder }
}

if (-not $standard) {
    Invoke-AtomStep 'Cleanup: earlier Windows and setup files' {
        if ($skipServicing) { return 'SKIPPED: an update is waiting for a restart' }
        $paths = 'Windows.old', '$Windows.~BT', '$Windows.~WS', '$WinREAgent' | ForEach-Object { "$env:SystemDrive\$_" }
        # Windows needs this folder to patch or repair installed programs
        if ($Extreme) { $paths += "$env:SystemRoot\Installer\`$PatchCache`$" }
        $left = @($paths | Where-Object { -not (Remove-AtomPath $_ -TakeOwnership) })
        if ($left) { throw "still there: $($left -join ', ')" }
    }

    Invoke-AtomStep 'Cleanup: restore points' {
        # Only the Windows drive: other drives can hold backups of the user
        [void](Invoke-AtomProgram "$env:SystemRoot\System32\vssadmin.exe" "delete shadows /for=$env:SystemDrive /all /quiet" 60)
        $key = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore'
        Set-AtomValue $key 'RPSessionInterval' 0
        Set-AtomValue "$key\cfg" 'DiskPercent' 0
    }

    Invoke-AtomStep 'Cleanup: event logs' {
        $logs = @(& wevtutil.exe el 2>$null)
        foreach ($log in $logs | Select-Object -First 100) { & wevtutil.exe cl $log 2>$null }
        foreach ($log in 'Microsoft-Windows-SleepStudy/Diagnostic', 'Microsoft-Windows-Kernel-Processor-Power/Diagnostic', 'Microsoft-Windows-UserModePowerService/Diagnostic') {
            & wevtutil.exe set-log $log /e:false 2>$null
        }
        "$([math]::Min($logs.Count, 100)) cleared"
    }

    Invoke-AtomStep 'NTFS settings' {
        $key = 'HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem'
        Set-AtomValue $key 'NtfsDisableLastAccessUpdate' 1
        Set-AtomValue $key 'NtfsDisable8dot3NameCreation' 1
    }
}

if ($FullWinSxS -and -not $Extreme) { & (Join-Path $PSScriptRoot 'Clean-Servicing.ps1') -Step All }
