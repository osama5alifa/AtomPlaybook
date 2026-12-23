# The 0.5 ms timer: SetTimerResolution.exe holds the request for as long as it runs.
# Called by 42-timer.yml and 22-standard.yml as TrustedInstaller.
#   Install   Tiny on every Windows, Lite on Windows 11. Lite on Windows 10 removes it,
#             because there a request helps only the program that made it
#   Remove    Standard: takes out the timer of an earlier Tiny or Lite
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Install', 'Remove')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$program = Join-Path $atomFolder 'SetTimerResolution.exe'
$arguments = '--resolution 5000 --no-console'
$timerKey = "$atomKey\TimerResolution"

function Remove-Timer {
    Stop-ScheduledTask -TaskPath '\Atom\' -TaskName 'Atom-TimerResolution' -ErrorAction SilentlyContinue
    Unregister-ScheduledTask -TaskPath '\Atom\' -TaskName 'Atom-TimerResolution' -Confirm:$false -ErrorAction SilentlyContinue
    # Older versions could also start it from here
    Remove-ItemProperty -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' -Name 'AtomTimerResolution' -Force -ErrorAction SilentlyContinue
    $running = @(Get-Process -Name 'SetTimerResolution' -ErrorAction SilentlyContinue)
    $running | Stop-Process -Force -ErrorAction SilentlyContinue
    # The file stays locked for a moment, and the next step replaces it
    foreach ($process in $running) { [void]$process.WaitForExit(5000) }
    if ($running) { Start-Sleep -Milliseconds 500 }
    Set-AtomValue $timerKey 'Enabled' 0
}

if ($Step -eq 'Remove' -or (-not (Test-AtomOption 'profile-tiny') -and [Environment]::OSVersion.Version.Build -lt 22000)) {
    Invoke-AtomStep '0.5 ms timer: off' {
        if (-not (Test-Path -LiteralPath $timerKey)) { return 'SKIPPED: never installed' }
        Remove-Timer
    }
    return
}

Invoke-AtomStep '0.5 ms timer' {
    # A running copy would lock the file
    Remove-Timer
    [void][IO.Directory]::CreateDirectory($atomFolder)
    Copy-Item -LiteralPath (Join-Path (Split-Path $PSScriptRoot -Parent) 'PostInstall\5 Advanced\Timer Resolution\SetTimerResolution.exe') -Destination $program -Force -ErrorAction Stop

    $action = New-ScheduledTaskAction -Execute $program -Argument $arguments
    $principal = New-ScheduledTaskPrincipal -UserId 'S-1-5-18' -LogonType ServiceAccount -RunLevel Highest
    # Lite: not on battery, where it would cost running time
    $battery = (Test-AtomOption 'profile-tiny') -or -not (Test-AtomLaptop)
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries:$battery -DontStopIfGoingOnBatteries:$battery -ExecutionTimeLimit ([TimeSpan]::Zero) -MultipleInstances IgnoreNew
    Register-ScheduledTask -TaskPath '\Atom\' -TaskName 'Atom-TimerResolution' -Action $action -Trigger (New-ScheduledTaskTrigger -AtLogOn) -Principal $principal -Settings $settings -Force -ErrorAction Stop | Out-Null
    Start-ScheduledTask -TaskPath '\Atom\' -TaskName 'Atom-TimerResolution' -ErrorAction Stop

    Start-Sleep -Seconds 3
    $process = Get-Process -Name 'SetTimerResolution' -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $process) { Remove-Timer; throw 'the timer program did not start' }
    # Holding the timer must not cost CPU time: more than 5% of one core stops it
    $before = $process.TotalProcessorTime.TotalMilliseconds
    Start-Sleep -Seconds 3
    $process.Refresh()
    if (($process.TotalProcessorTime.TotalMilliseconds - $before) / 3000 -gt 0.05) {
        Remove-Timer
        Set-AtomValue $timerKey 'AbortedForCpu' 1
        throw 'the timer program used too much CPU time and was removed'
    }

    Set-AtomValue $timerKey 'RequestedUnits' 5000
    Set-AtomValue $timerKey 'RequestedMilliseconds' '0.5' String
    Set-AtomValue $timerKey 'Mechanism' "SetTimerResolution.exe $arguments (SYSTEM logon task)" String
    # Last: this value says that the task exists
    Set-AtomValue $timerKey 'Enabled' 1
}
