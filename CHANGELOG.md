# Changelog

## 0.1.0 - 2026-12-01

- Added: upgrade from 0.0.9, anti-cheat restore on upgrades, browser installer fallback, `restore-lean-services.bat`, check, build and measurement tools.
- Changed: Tiny removes Windows Update; Lite turns off restore points and hibernation; virtualization-based security is turned off only on Tiny; fewer processes on Tiny and Lite.
- Changed: Lite keeps connection sharing and WSL file services on demand, enables long file paths, keeps Windows default shutdown timeouts and input queues, leaves Game Mode on and no longer overrides Modern Standby.
- Fixed: popups from the Edge uninstaller, the wallpaper theme edit, toolkit copy on upgrades, paging file and registry scripts.
- Fixed: Keep Windows Search now turns on the search services and shows the search icon (not tested on a live system).
- Changed: the AtomToolBox installer is replaced by a shortcut to its GitHub page.
- Removed: the disk write cache script and the unused `Install-AtomToolBox.ps1`.

Details: `docs/releases/0.1.0/`

## 0.0.9 - 2026-11-11

- Added: first version in this repository. Earlier changes are not verified.
