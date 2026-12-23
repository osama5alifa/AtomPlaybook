# Installs the browser picked in AME Wizard: winget first, then the vendor installer.
# Everything runs silently: nothing here may show a window that waits for a click.
# Edge is already gone at this point. When both ways fail, the installer goes to the Desktop.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('brave', 'firefox', 'chrome')]
    [string]$Browser
)

. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$ErrorActionPreference = 'SilentlyContinue'
$ProgressPreference = 'SilentlyContinue'
$timeout = 600   # seconds per method

# Brave and Chrome ship with the playbook. The small Firefox installer has no silent
# mode, so Firefox is downloaded as Mozilla's full installer, which does (/S).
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
    Set-AtomValue $atomKey 'Browser' $Browser String
    Set-AtomValue $atomKey 'BrowserInstall' $result String
    Write-AtomLog "Browser: $Browser" $(if ($result -like 'failed*') { 'FAILED' } else { 'OK' }) $result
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
        else { Write-AtomLog "Browser: $Browser" 'INFO' "winget ended with exit code $($process.ExitCode)" }
    }
}

if (Test-BrowserInstalled) { Save-Result 'winget'; exit 0 }

# 2. The vendor installer, run only if its signature is valid.
if ($choice.Url) {
    $installer = Join-Path $env:TEMP "atom-$Browser-setup.exe"
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $choice.Url -OutFile $installer -UseBasicParsing -TimeoutSec 300
} else {
    $installer = Join-Path (Split-Path $PSScriptRoot -Parent) "Executables\Browsers\$($choice.Installer)"
}

$signed = (Test-Path -LiteralPath $installer) -and (Get-AuthenticodeSignature -LiteralPath $installer).Status -eq 'Valid'
if ($signed) {
    $process = Start-Process -FilePath $installer -ArgumentList $choice.Arguments -PassThru -WindowStyle Hidden

    # Installers can hand over to a child process, so wait for the browser itself.
    $deadline = (Get-Date).AddSeconds($timeout)
    while (-not (Test-BrowserInstalled) -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 5 }
    if (Test-BrowserInstalled) { Save-Result 'vendor installer'; exit 0 }
}

$copy = Join-Path ([Environment]::GetFolderPath('Desktop')) "Install $Browser"
if ($signed) {
    $copy += '.exe'
    Copy-Item -LiteralPath $installer -Destination $copy -Force
} elseif ($choice.Url) {
    # No connection now, and without a browser the user could not download it later
    $copy += '.cmd'
    $file = "%TEMP%\atom-$Browser-setup.exe"
    [IO.File]::WriteAllLines($copy, @('@echo off', "curl.exe -f -L -o `"$file`" `"$($choice.Url)`" && `"$file`" || pause"), [Text.Encoding]::ASCII)
}
Save-Result $(if (Test-Path -LiteralPath $copy) { 'failed, the installer is on the Desktop' } else { 'failed' })
exit 1
