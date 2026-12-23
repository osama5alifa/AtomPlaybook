# Power saving of devices that shows up as latency: PCI Express, USB, SATA and wired
# network adapters. Every old value is kept in C:\Windows\Atom\Backup\device-power.csv.
#   Apply      Tiny on every PC. Lite only on PCs that are not laptops: there it costs
#              battery and heat, and heat lowers game clocks. Laptops get the old values back.
#   Restore    Standard: puts back what an earlier Tiny or Lite changed
#   Plan       Tiny and Lite: no core parking, except on Ryzen X3D with two chiplets.
#              Not on laptops: screen and PC stay on when plugged in
#   Hibernation   Lite: off, except on laptops
# Called by 21-light.yml, 23-tuned.yml and 40-networking.yml as TrustedInstaller.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Apply', 'Restore', 'Plan', 'Hibernation')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$record = Join-Path $atomFolder 'Backup\device-power.csv'
$tiny = Test-AtomOption 'profile-tiny'
$standard = $Step -eq 'Restore'
# An AtomOS before 0.1.2 was here. It kept no record, so a value like ours is taken as ours.
# DevicePowerKnown is written once that is done: from then on such a value is the user's
$legacy = (Get-AtomValue $atomKey 'PreviousInstall') -eq 1 -and (Get-AtomValue $atomKey 'DevicePowerKnown') -ne 1

# Settings of the power plan: subgroup, setting, value, Windows default when plugged in
$links = @(
    @('501a4d13-42af-4429-9fd1-a8218c268e20', 'ee12f906-d277-404b-b6da-e5fa1a576df5', 0, 1),   # PCI Express link power
    @('2a737441-1930-4402-8d77-b2bebba308a3', '48e6b7a6-50f5-4782-a5d4-53bb8f07e226', 0, 1),   # USB selective suspend
    @('0012ee47-9041-4b5d-9b77-535fba8b1442', '0b2d69d7-a2a1-449c-9680-f91c70521c60', 0, 1)    # SATA link power (HIPM, DIPM)
)

# A low minimum lets the CPU idle, a maximum of 100 keeps boost
$processor = @(
    @('54533251-82be-4824-96c1-47b60b740d00', '893dee8e-2bef-41e0-89c6-b55d0929964c', 5, 5),       # minimum state
    @('54533251-82be-4824-96c1-47b60b740d00', 'bc5038f7-23e0-4960-96da-33abaf5935ec', 100, 100),   # maximum state
    @('54533251-82be-4824-96c1-47b60b740d00', '0cc5b647-c1df-4637-891a-dec35c318583', 100, 100)    # cores that are never parked
)

# Ryzen X3D with two chiplets: its driver parks the chiplet without the large cache while a
# game runs. Without parking the game would spread over both
function Test-ParkingNeeded([string]$cpu = (Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue | Select-Object -First 1).Name) {
    return $cpu -match '\b(79[05]0|99[05]0)X3D|\b(7945|9955)HX3D'
}

# In seconds
$timeouts = @(
    @('238c9fa8-0aad-41ed-83f4-97be242c8f20', '29f6c1db-86da-48c5-9fdb-f2b67b1f44da', 0, 1800),   # sleep
    @('7516b95f-f776-4464-8c53-06167f40cc99', '3c0bc021-c8a8-4e07-a973-6b14cbcb2b7e', 0, 600)      # screen
)

# Standard keywords for network drivers, documented by Microsoft
$nicKeywords = '*InterruptModeration', '*EEE', '*SelectiveSuspend'
# Tiny also turns off what costs throughput or wake-up functions
if ($tiny) { $nicKeywords += '*FlowControl', '*WakeOnMagicPacket', '*WakeOnPattern', '*PacketCoalescing', '*PMARPOffload', '*PMNSOffload' }

# The value for plugged in, read from powercfg. The last two numbers are plugged in and
# battery; the text around them depends on the Windows language.
function Get-PlanValue([string]$group, [string]$setting) {
    $numbers = @(& powercfg.exe /qh SCHEME_CURRENT $group $setting 2>$null | ForEach-Object { if ($_ -match '0x([0-9a-fA-F]{8})\s*$') { [Convert]::ToInt64($Matches[1], 16) } })
    if ($numbers.Count -ge 2) { return $numbers[-2] }
}

function Get-Record { if (Test-Path -LiteralPath $record) { return @(Import-Csv -LiteralPath $record) } else { return @() } }

# Keeps the first value ever seen, which is the one from before AtomOS
function Add-Record([string]$kind, [string]$device, [string]$name, $value) {
    if (@(Get-Record | Where-Object { $_.Kind -eq $kind -and $_.Device -eq $device -and $_.Name -eq $name }).Count) { return }
    [void][IO.Directory]::CreateDirectory((Split-Path $record -Parent))
    [pscustomobject]@{ Kind = $kind; Device = $device; Name = $name; Value = $value } | Export-Csv -LiteralPath $record -Append -NoTypeInformation -Encoding UTF8
}

# Keeps only the entries that $keep accepts
function Remove-Record([scriptblock]$keep) {
    $rest = @(Get-Record | Where-Object $keep)
    Remove-Item -LiteralPath $record -Force -ErrorAction Stop
    foreach ($row in $rest) { Add-Record $row.Kind $row.Device $row.Name $row.Value }
}

# Only while the value is still the one that AtomOS wrote. Returns the entries that are done:
# an adapter that is not there now, or that refuses, keeps its entry
function Restore-Adapter($rows) {
    foreach ($nic in @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)) {
        foreach ($row in $rows | Where-Object { $_.Device -eq $nic.InterfaceDescription }) {
            $now = Get-NetAdapterAdvancedProperty -Name $nic.Name -ErrorAction SilentlyContinue | Where-Object { $_.RegistryKeyword -eq $row.Name } | Select-Object -First 1
            if ([string]$now.RegistryValue -eq '0') {
                try { Set-NetAdapterAdvancedProperty -Name $nic.Name -RegistryKeyword $row.Name -RegistryValue $row.Value -NoRestart -ErrorAction Stop } catch { continue }
            }
            "$($row.Device)|$($row.Name)"
        }
    }
}

function Get-WiredAdapter { Get-NetAdapter -Physical -ErrorAction SilentlyContinue | Where-Object { $_.NdisPhysicalMedium -eq 14 } }

# Versions before 0.1.2 kept no record and changed more, on Wi-Fi too: back to the driver defaults
function Reset-Adapter {
    $all = $nicKeywords + '*InterruptModerationRate', '*GreenEthernet', '*FlowControl', '*WakeOnMagicPacket', '*WakeOnPattern', '*PacketCoalescing',
        '*PMARPOffload', '*PMNSOffload', '*ModerationInterval', '*ModerationFrameCount', '*RSC', '*PowerSaveMode', '*UAPSD'
    foreach ($nic in @(Get-NetAdapter -Physical -ErrorAction SilentlyContinue)) {
        foreach ($item in @(Get-NetAdapterAdvancedProperty -Name $nic.Name -ErrorAction SilentlyContinue | Where-Object { $all -contains $_.RegistryKeyword -and [string]$_.RegistryValue -eq '0' })) {
            Reset-NetAdapterAdvancedProperty -Name $nic.Name -DisplayName $item.DisplayName -NoRestart -ErrorAction SilentlyContinue
        }
        Enable-NetAdapterRsc -Name $nic.Name -NoRestart -ErrorAction SilentlyContinue
        Enable-NetAdapterPowerManagement -Name $nic.Name -NoRestart -ErrorAction SilentlyContinue
    }
}

function Set-Plan($settings) {
    # On an upgrade the values of the earlier AtomOS are not the ones of Windows
    $count = 0
    foreach ($item in $settings) {
        $old = Get-PlanValue $item[0] $item[1]
        if ($null -eq $old) { continue }
        if ($legacy -and $old -eq $item[2]) { $old = $item[3] }
        Add-Record 'plan' $item[0] $item[1] $old
        & powercfg.exe /setacvalueindex SCHEME_CURRENT $item[0] $item[1] $item[2] | Out-Null
        $count++
    }
    & powercfg.exe /setactive SCHEME_CURRENT | Out-Null
    "$count power plan setting(s)"
}

function Set-All {
    $known = @(Get-Record | Where-Object { $_.Kind -eq 'network' -or $_.Name -in $links.ForEach({ $_[1] }) }).Count
    if (-not $known -and $legacy) { Invoke-AtomStep 'Device power: driver defaults' { Reset-Adapter } }
    Invoke-AtomStep 'Device power: links' { Set-Plan $links }
    # Wi-Fi keeps the defaults of its driver: without them every packet is an interrupt
    Invoke-AtomStep 'Device power: wired network' {
        $count = 0
        $failed = @()
        # Tiny before, Lite now: what only Tiny turns off
        $extra = @(Get-Record | Where-Object { $_.Kind -eq 'network' -and $_.Name -notin $nicKeywords })
        if ($extra) {
            $back = @(Restore-Adapter $extra)
            Remove-Record { $_.Kind -ne 'network' -or "$($_.Device)|$($_.Name)" -notin $back }
        }
        foreach ($nic in @(Get-WiredAdapter)) {
            foreach ($item in @(Get-NetAdapterAdvancedProperty -Name $nic.Name -ErrorAction SilentlyContinue | Where-Object { $nicKeywords -contains $_.RegistryKeyword })) {
                $old = [string]$item.RegistryValue
                if ($old -eq '0') { continue }
                Add-Record 'network' $nic.InterfaceDescription $item.RegistryKeyword $old
                try {
                    Set-NetAdapterAdvancedProperty -Name $nic.Name -RegistryKeyword $item.RegistryKeyword -RegistryValue 0 -NoRestart -ErrorAction Stop
                    $count++
                } catch { $failed += $item.RegistryKeyword }
            }
        }
        if ($failed) { throw "$count setting(s) changed, refused: $($failed -join ', ')" }
        "$count setting(s), active after the restart"
    }
}

# $settings: the plan settings to put back
function Restore-All($settings, [switch]$PlanOnly) {
    Invoke-AtomStep 'Device power: Windows values' {
        $rows = @(Get-Record | Where-Object { ($_.Kind -eq 'network' -and -not $PlanOnly) -or $_.Name -in $settings.ForEach({ $_[1] }) })
        if (-not $rows -and -not $legacy) { return 'SKIPPED: nothing was changed' }
        # Only Tiny and Lite wrote this value. Without it a timeout of 0 is the user's choice.
        $timer = $null -ne (Get-AtomValue "$atomKey\TimerResolution" 'RequestedUnits')
        foreach ($item in $settings) {
            $old = ($rows | Where-Object { $_.Kind -eq 'plan' -and $_.Name -eq $item[1] } | Select-Object -First 1).Value
            if ($null -eq $old) {
                # Older versions kept no record. A value the user chose is left alone.
                if ($rows -or ($item[1] -in $timeouts.ForEach({ $_[1] }) -and -not $timer)) { continue }
                $old = $item[3]
            }
            # Another value was chosen by the user later
            if ((Get-PlanValue $item[0] $item[1]) -ne $item[2]) { continue }
            & powercfg.exe /setacvalueindex SCHEME_CURRENT $item[0] $item[1] $old | Out-Null
        }
        & powercfg.exe /setactive SCHEME_CURRENT | Out-Null

        if ($rows) {
            $back = @(Restore-Adapter @($rows | Where-Object { $_.Kind -eq 'network' }))
            # What was not put back stays in the record
            $done = $settings.ForEach({ $_[1] })
            Remove-Record { if ($_.Kind -eq 'network') { "$($_.Device)|$($_.Name)" -notin $back } else { $_.Name -notin $done } }
        } elseif (-not $PlanOnly) { Reset-Adapter }
        # Next time a timeout of 0 is the user's
        if ($standard) { Remove-ItemProperty -LiteralPath "$atomKey\TimerResolution" -Name 'RequestedUnits' -Force -ErrorAction SilentlyContinue }
        'put back'
    }
}

switch ($Step) {
    'Apply' { if ($tiny -or -not (Test-AtomLaptop)) { Set-All } else { Restore-All $links }; Set-AtomValue $atomKey 'DevicePowerKnown' 1 }
    'Restore' { Restore-All ($links + $processor + $timeouts); Set-AtomValue $atomKey 'DevicePowerKnown' 1 }
    'Plan' {
        if (Test-ParkingNeeded) {
            Restore-All @(, $processor[2]) -PlanOnly
            Invoke-AtomStep 'Power plan: processor' { Set-Plan $processor[0, 1] }
        } else { Invoke-AtomStep 'Power plan: processor' { Set-Plan $processor } }
        Invoke-AtomStep 'Screen and sleep timeouts' {
            if (Test-AtomLaptop) { return 'SKIPPED: laptop' }
            Set-Plan $timeouts
        }
    }
    'Hibernation' {
        Invoke-AtomStep 'Hibernation' {
            if (Test-AtomLaptop) { return 'SKIPPED: laptop' }
            & powercfg.exe /h off
            if ($LASTEXITCODE -ne 0) { throw "powercfg exit code $LASTEXITCODE" }
            'off'
        }
    }
}
