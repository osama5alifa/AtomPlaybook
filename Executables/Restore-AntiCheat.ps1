# Upgrade helper for Lite and Standard with Defender kept: removes what an older
# AtomOS left behind that anti-cheat software objects to. A value is only touched
# while it still holds exactly what the old playbook wrote. Nothing is forced on;
# removing the value hands the decision back to Windows.
#
#   -WhatIf   only list what would change. Changes nothing.
param([switch]$WhatIf)

. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$ErrorActionPreference = 'Stop'
$changes = 0

$previous = (Get-ItemProperty -Path $atomKey -ErrorAction SilentlyContinue).PreviousInstall -eq 1
if (-not $previous) {
    if (-not $WhatIf) {
        Write-AtomLog 'Anti-cheat support' 'SKIPPED' 'no earlier AtomOS on this PC'
        exit 0
    }
    Write-Output 'WhatIf: no earlier install detected, a real run would stop here. Checking anyway.'
}

function Get-Value([string]$path, [string]$name) {
    $item = Get-ItemProperty -Path $path -Name $name -ErrorAction SilentlyContinue
    if ($item) { return $item.$name }
    return $null
}

function Invoke-Change([string]$description, [scriptblock]$action) {
    if ($WhatIf) {
        Write-Output "WhatIf: $description"
        $script:changes++
        return
    }
    try {
        & $action
        Write-Output "AtomOS: $description"
        $script:changes++
    } catch {
        Write-AtomLog 'Anti-cheat support' 'FAILED' "$description - $($_.Exception.Message)"
    }
}

function Remove-OldValue([string]$path, [string]$name, [int]$oldValue) {
    $current = Get-Value $path $name
    if ($null -ne $current -and $current -eq $oldValue) {
        Invoke-Change "remove $name=$oldValue from $path" { Remove-ItemProperty -Path $path -Name $name -Force }
    }
}

$control = 'HKLM:\SYSTEM\CurrentControlSet\Control'
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'

# Virtualization-based security, Memory Integrity and the vulnerable driver blocklist
Remove-OldValue "$control\DeviceGuard" 'EnableVirtualizationBasedSecurity' 0
Remove-OldValue "$control\DeviceGuard" 'HyperVVirtualizationBasedSecurityOptout' 1
Remove-OldValue "$control\DeviceGuard" 'RequirePlatformSecurityFeatures' 0
Remove-OldValue "$control\DeviceGuard\Scenarios\CredentialGuard" 'Enabled' 0
Remove-OldValue "$control\DeviceGuard\Scenarios\SystemGuard" 'Enabled' 0
Remove-OldValue "$control\DeviceGuard\Scenarios\KernelShadowStacks" 'Enabled' 0
Remove-OldValue "$control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" 'Enabled' 0
Remove-OldValue "$control\Lsa" 'LsaCfgFlags' 0
Remove-OldValue "$control\CI\Config" 'VulnerableDriverBlocklistEnable' 0
Remove-OldValue $policy 'EnableVirtualizationBasedSecurity' 0
Remove-OldValue "$policy\Scenarios\HypervisorEnforcedCodeIntegrity" 'Enabled' 0
Remove-OldValue "$policy\Scenarios\CredentialGuard" 'Enabled' 0

# Exploit protection that old Tiny turned off (SEHOP and XFG)
Remove-OldValue "$control\Session Manager\kernel" 'DisableExceptionChainValidation' 1
Remove-OldValue "$control\Session Manager\kernel" 'DisableControlFlowGuardXfg' 1

# Boot settings written by old Tiny
$boot = (& bcdedit.exe /enum '{current}' 2>$null) -join "`n"
if ($boot -match '(?im)^\s*hypervisorlaunchtype\s+(?!Auto)\S') {
    Invoke-Change 'set hypervisorlaunchtype to auto' {
        & bcdedit.exe /set '{current}' hypervisorlaunchtype auto | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "bcdedit exit code $LASTEXITCODE" }
    }
}
if ($boot -match '(?im)^\s*disableelamdrivers\s') {
    Invoke-Change 'remove disableelamdrivers from the boot entry' {
        & bcdedit.exe /deletevalue '{current}' disableelamdrivers | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "bcdedit exit code $LASTEXITCODE" }
    }
}

# Windows Update freeze of old Tiny. This value is written by nothing else in AtomOS.
$autoUpdate = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update'
if ((Get-Value $autoUpdate 'NoAutoUpdate') -eq 1) {
    # Windows default start types: 2 = automatic, 3 = manual
    $services = @{ wuauserv = 3; UsoSvc = 2; BITS = 3; WaaSMedicSvc = 3; DoSvc = 2 }
    foreach ($name in $services.Keys) {
        $key = "HKLM:\SYSTEM\CurrentControlSet\Services\$name"
        if ((Get-Value $key 'Start') -eq 4) {
            $start = $services[$name]
            Invoke-Change "enable service $name (Start=$start)" { Set-ItemProperty -Path $key -Name 'Start' -Value $start -Type DWord -Force }
        }
    }
    Remove-OldValue $autoUpdate 'NoAutoUpdate' 1
    Remove-OldValue $autoUpdate 'AUOptions' 1
    Remove-OldValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU' 'NoAutoUpdate' 1
}

if ($WhatIf) {
    Write-Output "WhatIf: $changes change(s) would be made. Nothing was changed."
} else {
    Write-AtomLog 'Anti-cheat support' 'OK' "$changes setting(s) put back"
    if (Test-Path $atomKey) { Set-ItemProperty -Path $atomKey -Name 'AntiCheatRestored' -Value $changes -Type DWord -Force }
}
exit 0
