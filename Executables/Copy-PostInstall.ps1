$playbookRoot = Split-Path $PSScriptRoot -Parent
$src = Join-Path $playbookRoot "PostInstall"
$dst = Join-Path $env:USERPROFILE "Desktop\PostInstall"
if (Test-Path $src) {
    # robocopy merges into an existing folder. Copy-Item would nest PostInstall\PostInstall
    # on an upgrade and leave the old scripts on top.
    robocopy.exe $src $dst /E /R:1 /W:1 /NFL /NDL /NJH /NJS | Out-Null
    # robocopy exit codes below 8 mean success
    if ($LASTEXITCODE -ge 8) { exit 1 }
}
exit 0
