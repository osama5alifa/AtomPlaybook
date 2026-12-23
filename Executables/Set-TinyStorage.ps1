# Tiny only: no paging file, no crash dumps, no recovery environment.
#   CheckPagefile   one-time startup task: adds to the report whether it is really gone
# Called by 20-tiny.yml as TrustedInstaller.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Pagefile', 'CheckPagefile', 'Recovery')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

# True when Windows says that the recovery environment is off. reagentc prints that in the
# language of Windows, so its settings file is read instead.
function Test-RecoveryOff([string]$file = (Join-Path $env:SystemRoot 'System32\Recovery\ReAgent.xml')) {
    if (-not (Test-Path -LiteralPath $file)) { return $true }
    return ([xml][IO.File]::ReadAllText($file)).WindowsRE.InstallState.state -eq '0'
}

switch ($Step) {
    'Pagefile' {
        Invoke-AtomStep 'Paging file: off' {
            $memory = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'
            $files = @("$env:SystemDrive\pagefile.sys", "$env:SystemDrive\swapfile.sys")
            $files += @(Get-CimInstance Win32_PageFileUsage -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
            Set-AtomValue $memory 'PagingFiles' ([string[]]@()) MultiString
            Set-AtomValue $memory 'SwapfileControl' 0
            Set-AtomValue 'HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl' 'CrashDumpEnabled' 0

            # In use now. Windows deletes files on this list at the next start, before it
            # creates paging files.
            Add-Type -Namespace Atom -Name Move -MemberDefinition '[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)] public static extern bool MoveFileExW(string from, string to, uint flags);'
            $left = @()
            foreach ($file in $files | Select-Object -Unique) {
                if (-not (Get-Item -LiteralPath $file -Force -ErrorAction SilentlyContinue)) { continue }
                # 4 = MOVEFILE_DELAY_UNTIL_REBOOT. NullString, because $null would arrive as an empty text.
                if (-not [Atom.Move]::MoveFileExW($file, [NullString]::Value, 4)) { $left += $file }
            }
            Register-AtomStartupTask 'Atom-CheckPagefile' 'Set-TinyStorage.ps1' '-Step CheckPagefile'
            if ($left) { throw "will not be deleted: $($left -join ', ')" }
            'the files go at the next start'
        }
    }
    'CheckPagefile' {
        Invoke-AtomStep 'Paging file: after the restart' {
            $files = @("$env:SystemDrive\pagefile.sys", "$env:SystemDrive\swapfile.sys")
            $inUse = @(Get-CimInstance Win32_PageFileUsage -ErrorAction Stop | ForEach-Object { $_.Name })
            if (-not $inUse) { foreach ($file in $files) { [void](Remove-AtomPath $file) } }
            $left = @($inUse + $files | Where-Object { Get-Item -LiteralPath $_ -Force -ErrorAction SilentlyContinue } | Select-Object -Unique)
            $result = if ($left) { "still there: $($left -join ', ')" } else { 'gone' }
            $report = "$env:SystemDrive\AtomOS-Report.txt"
            if (Test-Path -LiteralPath $report) { [IO.File]::AppendAllText($report, "`r`nPaging file after the restart: $result`r`n", [Text.Encoding]::UTF8) }
            Unregister-AtomStartupTask 'Atom-CheckPagefile'
            if ($left) { throw $result }
            $result
        }
    }
    'Recovery' {
        Invoke-AtomStep 'Recovery environment: remove' {
            [void](Invoke-AtomProgram "$env:SystemRoot\System32\reagentc.exe" '/disable' 300)
            # While it is on, Windows can still start from this image
            if (-not (Test-RecoveryOff)) { throw 'reagentc could not turn it off, the files stay' }
            $left = @("$env:SystemRoot\System32\Recovery\Winre.wim", "$env:SystemDrive\Recovery", "$env:SystemDrive\`$WinREAgent" |
                Where-Object { -not (Remove-AtomPath $_ -TakeOwnership) })
            if ($left) { throw "still there: $($left -join ', ')" }
        }
    }
}
