# Atom Playbook 0.1.0: full changes

Replaces `0.0.9`.

Compared from commit `17a5c28` (0.0.9) to the source of the built package (commit `78c54f1` plus the Lite changes in §7). Paths are under `Configuration\Tasks\` unless shown.

## 1. Wizard and upgrades

- `playbook.conf`: version `0.1.0`, `UpgradableFrom` 0.0.9, new texts on the profile, Store and Defender pages.
- `main.yml`: records `PreviousInstall`; progress messages show only for the chosen options.
- New `25-anticheat.yml` and `Executables\Restore-AntiCheat.ps1`: on upgrades with Defender kept, remove old values that block anti-cheat software.

## 2. Profiles

- `18-updates.yml`: Tiny now removes and blocks Windows Update instead of freezing it. Services and task folders are deleted. BITS is set to manual instead of disabled.
- `20-tiny.yml`: SysMain stays disabled, so memory compression is no longer enabled. WordPad, IE mode and PowerShell ISE are removed.
- `21-light.yml`: Volume Shadow Copy disabled, System Restore off, hibernation off, Game Bar background recording off when the Store is kept.
- `10-services.yml`: notification services are now off on Lite as well as Tiny.

## 3. Latency and memory

- `23-tuned.yml`: kernel stays pageable and large file cache off. The earlier rule that turned the large cache on and page combining off at 16 GB of RAM or more is gone. Page combining enabled on Lite.
- `23-tuned.yml`: virtualization-based security settings apply to Tiny only.
- `23-tuned.yml`: more services disabled (connected devices, VPN, file server, data usage, inventory, health, AI) and telemetry launcher programs blocked.

## 4. Removal and options

- `13-defender.yml`: services are deleted through the registry; Memory Integrity and the driver blocklist are changed on Tiny only.
- `12-store-xbox.yml` and `40-networking.yml`: game capture settings moved to the Store and Xbox file, so Keep leaves Game Bar working. A malformed registry entry was removed.
- `30-toggles.yml`: the radio switch, pairing, printer setup and device setup services follow the wizard choices; the Windows 11 search host is blocked when Search is unticked.
- `41-gaming.yml`: the disk write cache script was removed.

## 5. Browser, timer and final stage

- `50-browser.yml` and `Executables\Install-Browser.ps1`: winget first, then the vendor installer with a signature check; the result is recorded.
- `42-timer.yml`: state is written before the CPU guard, so the guard's result is kept.
- `70-final.yml`: the reinstall block uses the `UScheduler_Oobe` key, on Tiny and Lite only. Tiny disables SysMain again. The report gains Windows Update and SysMain lines.

## 6. Scripts and toolkit

- `Executables\CLEANUP.ps1`: Edge is uninstalled with `--force-uninstall`.
- `Executables\Copy-PostInstall.ps1`: merges into an existing Desktop folder.
- `Executables\WALLPAPER-APPLY.ps1`: theme edit fixed; the PowerShell folder and the Windows Security shortcut are no longer deleted.
- `PostInstall`: UAC and hibernation `.reg` files fixed, paging file scripts rewritten, `restore-lean-services.bat` added.
- `tools\`: `check-options.ps1`, `build_apbx.ps1`, `measure.ps1` and `system-report.bat` added.

## 7. Lite stability changes

Made after commit `78c54f1` and part of the built package. Only the `SharedAccess` service state was seen in a virtual machine.

- `12-store-xbox.yml`: Lite leaves Game Mode on.
- `15-performance.yml` and `40-networking.yml`: Lite keeps Windows default shutdown timeouts; `15-performance.yml` also keeps its default input queues.
- `21-light.yml`: `SharedAccess` and `P9RdrService` set to manual; long file paths enabled.
- `23-tuned.yml`: the Modern Standby override applies to Tiny only.

These apply to fresh installations. An upgraded PC keeps old values.

## 8. Search and toolkit

- New `31-search.yml`, called from `main.yml` when Search is ticked and always on Standard: `WSearch`, `UserDataSvc`, `UnistoreSvc`, `PimIndexMaintenanceSvc`, `CDPSvc`, `CDPUserSvc`, `WpnService` and `WpnUserService` go back to the Windows startup type; the `SearchHost.exe` block of an earlier run is deleted; the background apps setting is turned back on; the Search app packages are registered again from `C:\Windows\SystemApps` if an earlier run removed them.
- `16-ui.yml`: the taskbar shows the search icon when search is kept.
- `PostInstall`: `AtomToolBox-Setup-0.2.5.exe` removed, `AtomToolBox (GitHub).url` added. `Executables\Install-AtomToolBox.ps1` removed (no action ran it). `60-postinstall.yml`: progress text changed.

## 9. Search, second fix

The changes in §8 did not make search work in an owner test. These came after. Not tested on a live system.

- `17-edge.yml`: no longer deletes `MicrosoftEdgeCP`, `SH`, `BCHost`, `DevTools`, `CPBroker` and `ie_storagetrusted` from `System32`. They belong to the Windows web engine that draws the Windows 10 search window.
- `11-appx.yml`: 44 removals of Windows shell parts moved to `30-toggles.yml` (42) and `20-tiny.yml` (2). They run only when Search is unticked. Standard keeps these parts.
- `31-search.yml`: `TokenBroker` set to manual, web results off (`DisableSearchBoxSuggestions`), search cache cleared, and a repair for PCs that ran an older version.
