# Everything that goes through Windows servicing (DISM), in one place.
# Called by 10-services.yml (Reserved), 13-defender.yml (Defender), 24-shrink.yml (All,
# Tiny) and CLEANUP.ps1 (All, Lite) as TrustedInstaller. On Tiny nothing may use DISM
# after 24-shrink.yml, because the component store is trimmed there. A later run of the
# playbook on the same Windows skips every step here for that reason.
#   Reserved   turns reserved storage off
#   Defender   turns the feature with the Defender definitions off
#   All        reserved storage again, component cleanup, optional parts, Defender feature
# Standard uses it only when Defender is removed (Defender): its component store stays the way Windows keeps it.
# Files of optional features that are off are not removed: Windows 10 and 11 keep them
# even when asked (learn.microsoft.com/powershell/module/dism/disable-windowsoptionalfeature).
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Reserved', 'Defender', 'All')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$tiny = Test-AtomOption 'profile-tiny'

# Windows refuses while an update or other servicing work is waiting, so the state is
# read back and the real result is kept for the report
function Disable-ReservedStorage {
    Invoke-AtomStep 'Reserved storage' {
        $message = ''
        try { Set-WindowsReservedStorageState -State Disabled -ErrorAction Stop | Out-Null } catch { $message = $_.Exception.Message }
        $state = [string](Get-WindowsReservedStorageState -ErrorAction Stop).ReservedStorageState
        Set-AtomValue $atomKey 'ReservedStorage' $state String
        if ($state -ne 'Disabled') { throw "still $state. $message" }
        'off'
    }
}

function Disable-DefenderFeature {
    Invoke-AtomStep 'Defender definitions' {
        $feature = Get-WindowsOptionalFeature -Online -FeatureName 'Windows-Defender-Default-Definitions' -ErrorAction Stop
        if (-not $feature -or $feature.State -ne 'Enabled') { return 'SKIPPED: not on this PC' }
        Disable-WindowsOptionalFeature -Online -FeatureName $feature.FeatureName -NoRestart -ErrorAction Stop | Out-Null
        'off'
    }
}

# Parts for old programs, stylus and speech that Tiny and Lite do not keep. Face sign-in
# belongs to Windows Hello, which Lite keeps.
function Remove-Capability {
    Invoke-AtomStep 'Optional parts: remove' {
        # LimitAccess: only what is on this PC, without a question to Windows Update
        $pattern = 'MathRecognizer|Language\.OCR|Language\.Speech|Language\.Handwriting|Wallpapers|QuickAssist|StepsRecorder|WindowsMediaPlayer'
        if ($tiny) { $pattern += '|Hello\.Face|Microsoft\.Windows\.WordPad|Browser\.InternetExplorer|Microsoft\.Windows\.PowerShell\.ISE' }
        $list = @(Get-WindowsCapability -Online -LimitAccess -ErrorAction Stop | Where-Object { $_.State -eq 'Installed' -and $_.Name -match $pattern })
        $failed = @()
        foreach ($item in $list) {
            try { Remove-WindowsCapability -Online -Name $item.Name -ErrorAction Stop | Out-Null } catch { $failed += $item.Name }
        }
        if ($failed) { throw "not removed: $($failed -join ', ')" }
        "$($list.Count) removed"
    }
}

# DISM is never stopped: cut off halfway it can leave a Windows that does not start
function Clear-ComponentStore {
    Invoke-AtomStep 'Component cleanup' {
        # ResetBase: replaced components go too. Installed updates can then no longer be uninstalled.
        $process = Start-Process -FilePath (Join-Path $env:SystemRoot 'System32\Dism.exe') -ArgumentList '/Online /Cleanup-Image /StartComponentCleanup /ResetBase /NoRestart' -WindowStyle Hidden -PassThru -Wait
        if ($process.ExitCode -notin 0, 3010) { throw "DISM exit code 0x$('{0:X8}' -f $process.ExitCode)" }
    }
}

if (Test-AtomStoreTrimmed) {
    Write-AtomLog 'Windows servicing' 'SKIPPED' 'the component store was trimmed by an earlier Tiny install'
    return
}
if ($Step -eq 'Reserved') { Disable-ReservedStorage; return }
if ($Step -eq 'Defender') { Disable-DefenderFeature; return }
if (Test-AtomServicingPending -SinceStart) {
    Write-AtomLog 'Windows servicing' 'SKIPPED' 'an update was waiting for a restart when the playbook started'
    return
}
if ((Get-AtomValue $atomKey 'ReservedStorage') -ne 'Disabled') { Disable-ReservedStorage }
# The cleanup comes first: removed parts can wait for a restart, and Windows may refuse
# the cleanup until then. Without such a wait it runs again and takes their files too.
Clear-ComponentStore
Remove-Capability
if ($tiny -or (Test-AtomOption 'defender-disable')) { Disable-DefenderFeature }
if (-not (Test-AtomServicingPending)) { Clear-ComponentStore }
