# Saves the state of Windows. All steps except the last run before anything is changed.
#   Info           what the playbook runs on, for support and for the later scripts
#   Backup         start type of every service and driver, in C:\Windows\Atom\Backup
#   RestorePoint   Standard only
#   After          last step: start types as this playbook left them. A later run then knows
#                  what the user changed
# Called by main.yml and 70-final.yml as TrustedInstaller.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Info', 'Backup', 'RestorePoint', 'After')]
    [string]$Step
)
# Group policy can restrict PowerShell so that no script of the playbook works. main.yml then
# stops before the first change
if ($ExecutionContext.SessionState.LanguageMode -ne 'FullLanguage') { exit 1 }
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

switch ($Step) {
    'Info' {
        # The key exists only if an earlier AtomOS ran here
        $previous = Test-Path -LiteralPath $atomKey
        Invoke-AtomStep "Start of the playbook, earlier install: $previous" {
            # First: choices of an earlier run must be gone even when a later line fails
            $last = 'profile-tiny', 'profile-light', 'profile-standard' | Where-Object { Test-AtomOption $_ } | Select-Object -First 1
            Remove-Item -LiteralPath "$atomKey\Options" -Recurse -Force -ErrorAction SilentlyContinue
            Set-AtomValue $atomKey 'PreviousProfile' ([string]$last) String
            Set-AtomValue $atomKey 'PreviousInstall' ([int]$previous)
            $system = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
            Set-AtomValue $atomKey 'FreeMBAtStart' ([int]((New-Object IO.DriveInfo $env:SystemDrive).AvailableFreeSpace / 1MB))
            Set-AtomValue $atomKey 'DetectedBuild' ([int]$system.BuildNumber)
            Set-AtomValue $atomKey 'DetectedVersion' ([string]$system.Version) String
            Set-AtomValue $atomKey 'DetectedCaption' ([string]$system.Caption) String
            # Results of an earlier run would show up in the report as results of this one
            foreach ($name in 'KeepSearch', 'WebView2', 'ReservedStorage', 'ShrinkGB', 'ShrinkFamilies', 'TrimResult', 'TrimStarts', 'CleanupLater', 'AntiCheatRestored', 'Browser', 'BrowserInstall') {
                Remove-ItemProperty -LiteralPath $atomKey -Name $name -Force -ErrorAction SilentlyContinue
            }
            # Left by an earlier Tiny, perhaps running right now. This run makes a new one if needed
            # DISM is never cut off. The trim itself can be stopped at any time
            while ((Get-Process -Name 'Dism', 'DismHost' -ErrorAction SilentlyContinue) -and (Get-ScheduledTask -TaskPath '\Atom\' -TaskName 'Atom-TrimComponentStore' -ErrorAction SilentlyContinue).State -eq 'Running') { Start-Sleep -Seconds 5 }
            Stop-ScheduledTask -TaskPath '\Atom\' -TaskName 'Atom-TrimComponentStore' -ErrorAction SilentlyContinue
            Unregister-AtomStartupTask 'Atom-TrimComponentStore'
            # An update waiting for a restart. Checked here, before this playbook's own
            # DISM steps can set the same flags.
            Set-AtomValue $atomKey 'PendingUpdateAtStart' 0
            $pending = (Test-AtomServicingPending) -or (Test-Path -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')
            Set-AtomValue $atomKey 'PendingUpdateAtStart' ([int]$pending)
            "$($system.Caption) build $($system.BuildNumber), update waiting for a restart: $pending"
        }
    }
    'Backup' {
        Invoke-AtomStep 'Backup of service start types' {
            $folder = Join-Path $atomFolder 'Backup'
            [void][IO.Directory]::CreateDirectory($folder)
            # A new name every time: the oldest file is the one from before AtomOS
            $file = Join-Path $folder ('services-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
            if (Test-Path -LiteralPath "$file.csv") { throw "$file.csv exists already" }
            $rows = foreach ($key in Get-ChildItem -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services' -ErrorAction SilentlyContinue) {
                $start = $key.GetValue('Start')
                if ($null -eq $start) { continue }
                [pscustomobject]@{ Name = $key.PSChildName; Start = $start; DelayedAutostart = $key.GetValue('DelayedAutostart'); Type = $key.GetValue('Type') }
            }
            if (-not $rows) { throw 'no services found' }
            $rows | Export-Csv -LiteralPath "$file.csv" -NoTypeInformation -Encoding UTF8
            $text = 'Windows Registry Editor Version 5.00', ''
            foreach ($row in $rows) { $text += "[HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\$($row.Name)]", ('"Start"=dword:{0:x8}' -f $row.Start), '' }
            [IO.File]::WriteAllLines("$file.reg", $text, [Text.Encoding]::Unicode)
            # Without an earlier AtomOS these are the start types of the user. An upgrade reads them.
            if ((Get-AtomValue $atomKey 'PreviousInstall') -eq 0) { Set-AtomValue $atomKey 'OriginalServices' "$file.csv" String }
            "$(@($rows).Count) services and drivers in $file.csv"
        }
    }
    'After' {
        Invoke-AtomStep 'Service start types after the changes' {
            $file = Join-Path $atomFolder 'Backup\services-after.csv'
            # Changed by the user before this run: the older value stays in the list, so it still differs
            $user = @{}
            foreach ($line in @(Get-AtomValue $atomKey 'UserServices')) { if ($line) { $name, $start = $line.Split('='); $user[$name] = $start } }
            Get-ChildItem -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services' -ErrorAction SilentlyContinue | Where-Object { $null -ne $_.GetValue('Start') } |
                ForEach-Object { [pscustomobject]@{ Name = $_.PSChildName; Start = $(if ($user.ContainsKey($_.PSChildName)) { $user[$_.PSChildName] } else { $_.GetValue('Start') }) } } | Export-Csv -LiteralPath $file -NoTypeInformation -Encoding UTF8
            # Unlike PreviousProfile this is written only by a run that came to its end
            Set-AtomValue $atomKey 'FinishedProfile' ([string]('profile-tiny', 'profile-light', 'profile-standard' | Where-Object { Test-AtomOption $_ } | Select-Object -First 1)) String
            'saved'
        }
    }
    'RestorePoint' {
        Invoke-AtomStep 'Restore point' {
            $key = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore'
            foreach ($name in 'VSS', 'swprv') { Set-Service -Name $name -StartupType Manual -ErrorAction Stop }
            Remove-ItemProperty -LiteralPath 'HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore' -Name 'DisableSR', 'DisableConfig' -Force -ErrorAction SilentlyContinue
            if ((Get-AtomValue $key 'DisableSR') -eq 1) { Set-AtomValue $key 'DisableSR' 0 }
            Enable-ComputerRestore -Drive "$env:SystemDrive\" -ErrorAction Stop
            # Windows allows one restore point per day unless this is 0
            $old = Get-AtomValue $key 'SystemRestorePointCreationFrequency'
            Set-AtomValue $key 'SystemRestorePointCreationFrequency' 0
            # In a process of its own, because the command has no time limit. Windows makes the
            # restore point in a service, so stopping the process breaks nothing.
            $command = "try { Checkpoint-Computer -Description 'Before AtomOS' -RestorePointType MODIFY_SETTINGS -ErrorAction Stop } catch { exit 1 }"
            try {
                $code = Invoke-AtomProgram "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" "-NoProfile -ExecutionPolicy Bypass -Command `"$command`"" 600
                if ($code -ne 0) { throw 'Windows did not make one' }
            }
            finally {
                if ($null -eq $old) { Remove-ItemProperty -LiteralPath $key -Name 'SystemRestorePointCreationFrequency' -Force -ErrorAction SilentlyContinue }
                else { Set-AtomValue $key 'SystemRestorePointCreationFrequency' $old }
            }
        }
    }
}
