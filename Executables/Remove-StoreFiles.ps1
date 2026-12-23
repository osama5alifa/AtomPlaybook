# Deletes the Store and Xbox folders that stay behind after the packages are removed.
# A folder goes only when no user has that package registered any more.
# Called by 12-store-xbox.yml as TrustedInstaller.
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

Invoke-AtomStep 'Store and Xbox: files' {
    $registered = @(Get-AppxPackage -AllUsers -ErrorAction Stop)
    # An empty answer means that the package list could not be read, not that nothing is installed
    if (-not $registered) { throw 'the list of installed packages is empty' }
    $names = @($registered | ForEach-Object { $_.PackageFullName; $_.PackageFamilyName })
    $patterns = 'Microsoft.WindowsStore_*', 'Microsoft.StorePurchaseApp_*', 'Microsoft.Xbox*'

    $folders = @(Join-Path $env:ProgramFiles 'WindowsApps')
    $users = [string](Get-AtomValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList' 'ProfilesDirectory')
    if ($users) {
        $folders += Get-ChildItem -LiteralPath $users -Directory -Force | Where-Object { -not $_.LinkType } |
            ForEach-Object { Join-Path $_.FullName 'AppData\Local\Packages' }
    }

    $count = 0
    $left = @()
    foreach ($folder in $folders) {
        foreach ($item in Get-ChildItem -LiteralPath $folder -Directory -Force -ErrorAction SilentlyContinue) {
            if ($names -contains $item.Name) { continue }
            if (-not ($patterns | Where-Object { $item.Name -like $_ })) { continue }
            if (Remove-AtomPath $item.FullName -TakeOwnership) { $count++ } else { $left += $item.Name }
        }
    }
    if ($left) { throw "still there: $($left -join ', ')" }
    "$count folder(s) deleted"
}
