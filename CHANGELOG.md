# Changelog

## 0.1.2 - 2026-12-22

This version was not run on a live Windows.

**All profiles**

- Fixed: 24 of 44 inline PowerShell steps of 0.1.1 never ran, because AME Wizard does not escape double quotes. They are scripts in `Executables` now. Among them: the component trim, OneDrive and Edge clean-up, link power saving, the timer task, the search repair and the report.
- Added: every script step writes its result to `C:\Windows\Atom\Logs\playbook.log`. The report lists failed steps and compares what was planned with what is there.
- Added: the start type of every service is saved in `C:\Windows\Atom\Backup` before the first change, with a restore script in `PostInstall\7 Reverts & Fixes`.
- Changed: an upgrade first puts back what an earlier version changed, so the result is the same as on a new install.
- Changed: WebView2 is never removed, because many apps draw their windows with it.
- Changed: telemetry tasks are disabled, not deleted. The task that installs new Secure Boot certificates stays on.
- Changed: the graphics driver timeouts stay at the Windows default.
- Fixed: a program folder path is checked before every deletion in a script.
- Fixed: while an update waits for a restart, no step touches its files.
- Fixed: updates of Windows no longer fail because of an empty Edge folder (Lite and Standard). The Edge updater no longer lists the browser.
- Fixed: the playbook stops before the first change when group policy blocks PowerShell scripts. Before, half of a profile was applied.
- Fixed: programs that a script starts have a time limit. `DISM` and the compression are never stopped halfway.
- Fixed: BitLocker does not ask for the recovery key because of a changed start setting.
- Removed: 30 services and about 100 registry values that Windows does not have, does not read, or that had no use.
- Removed: insider builds from the supported list. It holds 9 released versions now.

**Tiny**

- Fixed: the component store trim runs, and deletes only files that nothing outside the store uses.
- Fixed: LZX compression leaves out files that Windows reads early in the start.
- Fixed: the paging file and the recovery image are really removed, and only when Windows confirms that they are not in use.
- Changed: Windows Update, Store and Edge servers are blocked in the hosts file. `DISM` no longer runs after the trim.
- Changed: saved updates, the Windows Sandbox image and the Delivery Optimization cache are deleted too.

**Lite**

- Changed: with every option ticked, 17 services are turned off instead of 96. Time sync, Windows Hello, VPN, backup, sensors, Remote Desktop and phone file transfer work again. Nearly all of them do not run until they are used.
- Changed: laptops keep hibernation, link power saving and the defaults of the network driver.
- Changed: small crash dumps. Shutdown timeouts, input queues, socket buffers and congestion control are back to the Windows default.
- Changed: the network counter and the phishing watcher of Windows do not start. App installation starts when it is needed.
- Added: Game Mode, optimizations for windowed games and variable refresh rate on (Windows 11).
- Changed: the tray icon of Windows Security does not start any more. The protection stays on.
- Fixed: background apps stay on when Xbox is kept, because Game Bar is one.
- Fixed: "Network & Internet" in Settings opens on Windows 10 (Tiny too).
- Fixed: no "you need a new app" window over a game when Xbox is removed (Tiny too).
- Fixed: Windows Update can offer the next Windows version. The check for it was turned off (Standard too).
- Fixed: a second run or a change of profile keeps power, network and most service settings that you changed yourself (all profiles).
- Changed: favorites and passwords saved in Edge are no longer deleted (Standard too).
- Changed: core parking is left alone on Ryzen X3D processors with two chiplets (Tiny too).

**Standard**

- Changed: Photos, Calculator, Camera, Snipping Tool, Paint, Terminal and codecs stay.
- Changed: 4 services are turned off instead of 86. Notifications, clipboard history, Windows Hello, reserved storage, restore points, event logs and `Windows.old` stay.
- Added: a restore point before the first change.
- Fixed: a change from Tiny or Lite takes out the 0.5 ms timer and puts back core parking and the screen and sleep timeouts.

**Tools and toolkit**

- Fixed: 23 errors in `PostInstall` scripts, for example reverts that wrote wrong start types.
- Removed: the setting that turned off heat protection of AMD graphics cards, from four files.
- Added: `tools\simulate.js` and `tools\make-reference.js`, and a [list of every setting](docs/reference/SETTINGS.md) with its effect and source. The check reads the task files with a real YAML parser and tries every inline PowerShell step the way AME passes it on.

Details: `docs/releases/0.1.2/`

## 0.1.1 - 2026-12-09

- Fixed: with Keep Windows Search on Windows 11, the WebView2 runtime that draws the search window is kept, or installed again if the Edge removal took it. Edge itself is still removed (not tested on a live system).
- Added: the report in `C:\AtomOS-Report.txt` shows search state and WebView2.
- Changed: can be applied over any earlier version (`0.0.9`, `0.1.0`).

Details: `docs/releases/0.1.1/`

## 0.1.0 - 2026-12-01

- Added: upgrade from 0.0.9, anti-cheat restore on upgrades, browser installer fallback, `restore-lean-services.bat`, check, build and measurement tools.
- Changed: Tiny removes Windows Update; Lite turns off restore points and hibernation; virtualization-based security is turned off only on Tiny; fewer processes on Tiny and Lite.
- Changed: Lite keeps connection sharing and WSL file services on demand, enables long file paths, keeps Windows default shutdown timeouts and input queues, leaves Game Mode on and no longer overrides Modern Standby.
- Fixed: popups from the Edge uninstaller, the wallpaper theme edit, toolkit copy on upgrades, paging file and registry scripts.
- Fixed: Keep Windows Search keeps the Windows web engine helpers, shell packages and sign-in service that search needs, turns on the search services and shows the search icon (not tested on a live system).
- Changed: the AtomToolBox installer is replaced by a shortcut to its GitHub page.
- Removed: the disk write cache script and the unused `Install-AtomToolBox.ps1`.

Details: `docs/releases/0.1.0/`

## 0.0.9 - 2026-11-11

- Added: first version in this repository. Earlier changes are not verified.
