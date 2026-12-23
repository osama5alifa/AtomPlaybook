# Builds AtomPlayBookv<version>.apbx in the repository root.
# Same format as the 0.0.9 build: zip, ZipCrypto, password "malte".
param([string]$Root = (Split-Path $PSScriptRoot -Parent))

$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path -LiteralPath $Root).Path

& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'check-options.ps1') -Root $Root
if ($LASTEXITCODE -ne 0) { Write-Host 'Build stopped: fix the errors above.'; exit 1 }

$sevenZip = @(
    (Join-Path $env:ProgramFiles '7-Zip\7z.exe'),
    (Join-Path ${env:ProgramFiles(x86)} '7-Zip\7z.exe')
) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $sevenZip) { $sevenZip = (Get-Command 7z.exe -ErrorAction SilentlyContinue).Source }
if (-not $sevenZip) { Write-Host '7-Zip was not found. Install it and run the build again.'; exit 1 }

[xml]$conf = Get-Content -LiteralPath (Join-Path $Root 'playbook.conf') -Raw -Encoding UTF8
$version = $conf.Playbook.Version
$output = Join-Path $Root "AtomPlayBookv$version.apbx"

# 7-Zip adds to an existing archive, so the previous build of this version goes first.
if (Test-Path -LiteralPath $output) { Remove-Item -LiteralPath $output -Force }

Push-Location -LiteralPath $Root
try {
    & $sevenZip a -tzip -pmalte -mem=ZipCrypto -bso0 -bsp0 $output 'playbook.conf' 'playbook.png' 'Configuration' 'Executables' 'Images' 'PostInstall'
    if ($LASTEXITCODE -ne 0) { Write-Host "7-Zip failed with exit code $LASTEXITCODE."; exit 1 }
    & $sevenZip t -pmalte -bso0 -bsp0 $output
    if ($LASTEXITCODE -ne 0) { Write-Host 'The archive failed its integrity test.'; exit 1 }
} finally {
    Pop-Location
}

Write-Host ("Built {0} ({1:N1} MB)" -f $output, ((Get-Item -LiteralPath $output).Length / 1MB))
exit 0
