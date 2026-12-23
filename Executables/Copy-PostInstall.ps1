# Copies the PostInstall folder to the Desktop of the signed-in user.
# Called by 60-postinstall.yml.
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

Invoke-AtomStep 'PostInstall folder' {
    $source = Join-Path (Split-Path $PSScriptRoot -Parent) 'PostInstall'
    if (-not (Test-Path -LiteralPath $source)) { throw 'PostInstall is missing in the playbook' }
    # The Desktop can be moved to another folder, so Windows is asked where it is.
    # robocopy merges into an existing folder. Copy-Item would nest PostInstall\PostInstall
    # on an upgrade and leave the old scripts on top.
    $target = Join-Path ([Environment]::GetFolderPath('Desktop')) 'PostInstall'
    $code = Invoke-AtomProgram "$env:SystemRoot\System32\robocopy.exe" "`"$source`" `"$target`" /E /R:1 /W:1 /NFL /NDL /NJH /NJS" 600
    # robocopy exit codes below 8 mean success
    if ($code -ge 8) { throw "robocopy exit code $code" }
}
