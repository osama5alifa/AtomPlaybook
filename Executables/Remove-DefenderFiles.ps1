# Deletes Defender files after its services are removed.
# Called by 13-defender.yml as TrustedInstaller.
#   Files     the security app and the network driver
#   Folders   Tiny only: the program and data folders
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Files', 'Folders')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

function Remove-All([string[]]$paths) {
    $left = @($paths | Where-Object { -not (Remove-AtomPath $_ -TakeOwnership) })
    if ($left) { throw "still there: $($left -join ', ')" }
}

switch ($Step) {
    'Files' {
        Invoke-AtomStep 'Defender: files' {
            $system = Join-Path $env:SystemRoot 'System32'
            $files = @('SecurityHealthSystray.exe', 'SecurityHealthService.exe', 'SecurityHealthAgent.dll', 'SecurityHealthHost.exe',
                'SecurityHealthCore.dll', 'SecurityHealthProxyStub.dll', 'SecurityHealthUdk.dll' | ForEach-Object { Join-Path $system $_ })
            # A driver that is still registered keeps its file. WdFilter.sys and WdBoot.sys
            # load before Windows does and always stay: without their keys they do nothing.
            if (-not (Test-Path -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services\WdNisDrv')) { $files += Join-Path $system 'drivers\WdNisDrv.sys' }
            Remove-All $files
        }
    }
    'Folders' {
        Invoke-AtomStep 'Defender: folders' {
            Remove-All @(
                (Join-Path $env:ProgramData 'Microsoft\Windows Defender')
                (Join-Path $env:ProgramFiles 'Windows Defender')
                (Join-Path $env:ProgramFiles 'Windows Defender Advanced Threat Protection')
                (Join-Path ${env:ProgramFiles(x86)} 'Windows Defender')
            )
        }
    }
}
