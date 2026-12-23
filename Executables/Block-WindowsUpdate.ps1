# Tiny: removes what is left of Windows Update and blocks the update and Store servers.
# Lite and Standard call it with -Step Unblock, which takes that block out again.
# Called by 18-updates.yml, 21-light.yml and 22-standard.yml as TrustedInstaller.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Files', 'Servers', 'Unblock')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

# From Microsoft's endpoint lists for Windows 10 and 11. Those use wildcards, which the
# hosts file does not know, so the server names behind them are written out.
# Not blocked on purpose:
#   ctldl.windowsupdate.com      certificate lists, needed by installers and secure sites
#   licensing.mp.microsoft.com   Windows activation
#   msedge.*.mp.microsoft.com    WebView2 downloads
#   cdn.winget.microsoft.com     winget
$servers = @(
    # Update search
    'windowsupdate.microsoft.com'
    'update.microsoft.com'
    'www.update.microsoft.com'
    'sls.update.microsoft.com'
    'slscr.update.microsoft.com'
    'fe2.update.microsoft.com'
    'fe2cr.update.microsoft.com'
    'fe3.update.microsoft.com'
    'fe3.delivery.mp.microsoft.com'
    'fe3cr.delivery.mp.microsoft.com'
    'statsfe2.update.microsoft.com'
    'statsfe2.ws.microsoft.com'
    'tsfe.trafficshaping.dsp.mp.microsoft.com'
    'settings-win.data.microsoft.com'
    # Update downloads
    'download.windowsupdate.com'
    'au.download.windowsupdate.com'
    'emdl.ws.microsoft.com'
    'adl.windows.com'
    'definitionupdates.microsoft.com'
    'dl.delivery.mp.microsoft.com'
    'tlu.dl.delivery.mp.microsoft.com'
    '2.tlu.dl.delivery.mp.microsoft.com'
    '3.tlu.dl.delivery.mp.microsoft.com'
    '4.tlu.dl.delivery.mp.microsoft.com'
    '11.tlu.dl.delivery.mp.microsoft.com'
    # Delivery Optimization
    'geo.prod.do.dsp.mp.microsoft.com'
    'geover.prod.do.dsp.mp.microsoft.com'
    'kv801.prod.do.dsp.mp.microsoft.com'
    'cp801.prod.do.dsp.mp.microsoft.com'
    'disc801.prod.do.dsp.mp.microsoft.com'
    # Microsoft Store
    'storeedge.microsoft.com'
    'storeedgefd.dsx.mp.microsoft.com'
    'storesdk.dsx.mp.microsoft.com'
    'livetileedge.dsx.mp.microsoft.com'
    'displaycatalog.mp.microsoft.com'
    'purchase.mp.microsoft.com'
    'storecatalogrevocation.storequality.microsoft.com'
)

switch ($Step) {
    'Files' {
        Invoke-AtomStep 'Windows Update: files and tasks' {
            $tasks = Join-Path $env:SystemRoot 'System32\Tasks\Microsoft\Windows'
            $tree = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule\TaskCache\Tree\Microsoft\Windows'
            $left = @()
            # Protected task files that survive the normal delete
            foreach ($name in 'WindowsUpdate', 'UpdateOrchestrator', 'WaaSMedic', 'rempl') {
                if (-not (Remove-AtomPath (Join-Path $tasks $name) -TakeOwnership)) { $left += $name }
                Remove-Item -LiteralPath (Join-Path $tree $name) -Recurse -Force -ErrorAction SilentlyContinue
            }
            if (-not (Remove-AtomPath (Join-Path $env:ProgramFiles 'Microsoft Update Health Tools') -TakeOwnership)) { $left += 'Microsoft Update Health Tools' }
            if ($left) { throw "still there: $($left -join ', ')" }
        }
    }
    'Servers' {
        Invoke-AtomStep 'Windows Update: server block' {
            Set-AtomHosts 'update servers' $servers
            "$($servers.Count) servers in the hosts file"
        }
    }
    'Unblock' {
        Invoke-AtomStep 'Windows Update: server block off' { Set-AtomHosts 'update servers' @() }
    }
}
