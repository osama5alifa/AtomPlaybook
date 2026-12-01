# Installs the browser picked in AME Wizard: winget first, then the vendor installer.
# Everything runs silently: nothing here may show a window that waits for a click.
# Edge is already gone at this point, so failures are recorded.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('brave', 'firefox', 'chrome')]
    [string]$Browser
)

$ErrorActionPreference = 'SilentlyContinue'
$ProgressPreference = 'SilentlyContinue'
$timeout = 600   # seconds per method

# Brave and Chrome ship with the playbook. The bundled Firefox stub has no silent
# mode, so Firefox falls back to Mozilla's full installer, which does (/S).
$catalog = @{
    brave   = @{ Id = 'Brave.Brave';     Path = 'BraveSoftware\Brave-Browser\Application\brave.exe'; Installer = 'Brave.exe';         Arguments = '/silent /install' }
    firefox = @{ Id = 'Mozilla.Firefox'; Path = 'Mozilla Firefox\firefox.exe';                       Url = 'https://download.mozilla.org/?product=firefox-latest-ssl&os=win64&lang=en-US'; Arguments = '/S' }
    chrome  = @{ Id = 'Google.Chrome';   Path = 'Google\Chrome\Application\chrome.exe';              Installer = 'Google Chrome.exe'; Arguments = '/silent /install' }
}
$choice = $catalog[$Browser]

function Test-BrowserInstalled {
    foreach ($base in @($env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:LOCALAPPDATA)) {
        if ($base -and (Test-Path -LiteralPath (Join-Path $base $choice.Path))) { return $true }
    }
    return $false
}

function Save-Result([string]$result) {
    $key = 'HKLM:\SOFTWARE\Project Atom'
    if (-not (Test-Path $key)) { New-Item -Path $key -Force | Out-Null }
    Set-ItemProperty -Path $key -Name 'Browser' -Value $Browser -Type String -Force
    Set-ItemProperty -Path $key -Name 'BrowserInstall' -Value $result -Type String -Force
    Write-Output "AtomOS: browser '$Browser' - $result"
}

if (Test-BrowserInstalled) { Save-Result 'already installed'; exit 0 }

# 1. winget. --source winget keeps a removed or blocked Store source out of the way.
if (Get-Command winget.exe -ErrorAction SilentlyContinue) {
    $arguments = "install --id $($choice.Id) -e --source winget --silent --accept-package-agreements --accept-source-agreements"
    $process = Start-Process -FilePath 'winget.exe' -ArgumentList $arguments -PassThru -WindowStyle Hidden
    if ($process) {
        $null = $process.Handle   # needed so ExitCode can be read after the wait
        if (-not $process.WaitForExit($timeout * 1000)) { $process.Kill() }
        elseif ($process.ExitCode -eq 0 -and (Test-BrowserInstalled)) { Save-Result 'winget'; exit 0 }
        else { Write-Output "AtomOS: winget ended with exit code $($process.ExitCode)." }
    }
}

if (Test-BrowserInstalled) { Save-Result 'winget'; exit 0 }

# 2. The vendor installer, run only if its signature is valid.
if ($choice.Url) {
    $installer = Join-Path $env:TEMP "atom-$Browser-setup.exe"
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $choice.Url -OutFile $installer -UseBasicParsing -TimeoutSec 300
} else {
    $installer = Join-Path (Split-Path $PSScriptRoot -Parent) "PostInstall\4 Essentials\Browsers Installers\$($choice.Installer)"
}

if ((Test-Path -LiteralPath $installer) -and (Get-AuthenticodeSignature -LiteralPath $installer).Status -eq 'Valid') {
    $process = Start-Process -FilePath $installer -ArgumentList $choice.Arguments -PassThru -WindowStyle Hidden

    # Installers can hand over to a child process, so wait for the browser itself.
    $deadline = (Get-Date).AddSeconds($timeout)
    while (-not (Test-BrowserInstalled) -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 5 }
    if (Test-BrowserInstalled) { Save-Result 'vendor installer'; exit 0 }
}

Save-Result 'failed'
exit 1
