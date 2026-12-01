<# :
@echo off
title System report
echo Collecting services, RAM and processes...
set "REPORT_SCRIPT=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([IO.File]::ReadAllText($env:REPORT_SCRIPT))"
echo.
pause
exit /b
#>

# One-file report: enabled services, disabled services, RAM use, process count.
# Changes nothing; it only writes the report to the Desktop.

# Processes are listed first, so helpers started by the queries below are not counted.
$processes = @(Get-Process)

$memory = Get-CimInstance Win32_PerfRawData_PerfOS_Memory
$os = Get-CimInstance Win32_OperatingSystem
$perProcess = @(Get-CimInstance Win32_PerfRawData_PerfProc_Process | Where-Object { $_.Name -ne '_Total' -and $_.Name -ne 'Idle' })
$tree = @(Get-CimInstance Win32_Process -Property ProcessId, ParentProcessId, Name)
$services = @(Get-CimInstance Win32_Service | Sort-Object Name)

# This script's own processes: PowerShell, the cmd window that started it, and their console host.
$ownIds = @($PID)
$me = $tree | Where-Object { $_.ProcessId -eq $PID }
$parent = $tree | Where-Object { $_.ProcessId -eq $me.ParentProcessId -and $_.Name -eq 'cmd.exe' }
if ($parent) { $ownIds += $parent.ProcessId }
$ownIds += @($tree | Where-Object { $_.Name -eq 'conhost.exe' -and $ownIds -contains $_.ParentProcessId } | ForEach-Object { $_.ProcessId })
$ownCount = @($processes | Where-Object { $ownIds -contains $_.Id }).Count
$ownMB = [math]::Round((($perProcess | Where-Object { $ownIds -contains $_.IDProcess } | Measure-Object WorkingSetPrivate -Sum).Sum) / 1MB)

$totalMB = [math]::Round($os.TotalVisibleMemorySize / 1KB)
$availableMB = [math]::Round($memory.AvailableBytes / 1MB)
$usedMB = $totalMB - $availableMB

$disabled = @($services | Where-Object { $_.StartMode -eq 'Disabled' })
$enabled = @($services | Where-Object { $_.StartMode -ne 'Disabled' })
$automatic = @($enabled | Where-Object { $_.StartMode -eq 'Auto' }).Count
$manual = @($enabled | Where-Object { $_.StartMode -eq 'Manual' }).Count
$running = @($services | Where-Object { $_.State -eq 'Running' }).Count
# The uptime counter is not affected by clock or time zone changes after boot.
$uptime = [math]::Floor((Get-CimInstance Win32_PerfFormattedData_PerfOS_System).SystemUpTime / 60)

$summary = @(
    '================ SUMMARY ================'
    "Date                 : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    "Windows              : $($os.Caption) (build $($os.BuildNumber))"
    "Minutes since boot   : $uptime"
    $(if ($uptime -lt 10) { 'NOTE: wait 10 minutes after boot before comparing results.' } else { '' })
    "RAM installed        : $totalMB MB"
    "RAM in use           : $usedMB MB ($([math]::Round(100 * $usedMB / $totalMB))%)"
    "RAM without script   : about $($usedMB - $ownMB) MB"
    "RAM available        : $availableMB MB"
    "RAM committed        : $([math]::Round($memory.CommittedBytes / 1MB)) MB"
    ''
    "Processes            : $($processes.Count)"
    "Without this script  : $($processes.Count - $ownCount)"
    "svchost processes    : $(@($processes | Where-Object { $_.Name -eq 'svchost' }).Count)"
    ''
    "Services total       : $($services.Count)"
    "Enabled              : $($enabled.Count) (automatic $automatic, manual $manual)"
    "Disabled             : $($disabled.Count)"
    "Running now          : $running"
)

$row = '{0,-45} {1,-9} {2,-9} {3,-7} {4}'
function Format-Services($list) {
    $row -f 'Name', 'Start', 'State', 'PID', 'Display name'
    $row -f '----', '-----', '-----', '---', '------------'
    foreach ($s in $list) {
        $processId = if ($s.ProcessId) { $s.ProcessId } else { '-' }
        $row -f $s.Name, $s.StartMode, $s.State, $processId, $s.DisplayName
    }
}

$report = @($summary)
$report += '', "================ ENABLED SERVICES ($($enabled.Count)) ================"
$report += Format-Services $enabled
$report += '', "================ DISABLED SERVICES ($($disabled.Count)) ================"
$report += Format-Services $disabled
$report += '', '================ PROCESSES BY NAME (private RAM) ================'
$report += '{0,-45} {1,5} {2,10}' -f 'Name', 'Count', 'MB'
$report += $perProcess |
    Group-Object { $_.Name -replace '#\d+$', '' } |
    ForEach-Object { [pscustomobject]@{ Name = $_.Name; Count = $_.Count; MB = [math]::Round((($_.Group | Measure-Object WorkingSetPrivate -Sum).Sum) / 1MB, 1) } } |
    Sort-Object MB -Descending |
    ForEach-Object { '{0,-45} {1,5} {2,10}' -f $_.Name, $_.Count, $_.MB }

# REPORT_FOLDER and REPORT_NO_OPEN are optional overrides for automated runs.
$folder = if ($env:REPORT_FOLDER) { $env:REPORT_FOLDER } else { [Environment]::GetFolderPath('Desktop') }
if (-not (Test-Path -LiteralPath $folder)) { $folder = $env:TEMP }
$file = Join-Path $folder ("system-report-{0}.txt" -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
Set-Content -LiteralPath $file -Value $report -Encoding UTF8

Write-Host ''
$summary | ForEach-Object { Write-Host $_ }
Write-Host ''
Write-Host "Full report saved to: $file"
if (-not $env:REPORT_NO_OPEN) { Start-Process notepad.exe -ArgumentList ('"{0}"' -f $file) }
