# Atom Playbook 0.1.0

An AME Wizard playbook that makes Windows 10 and 11 lighter and tunes it for low latency.
These notes describe the package built from the current source.

## What is new

- You can apply it over 0.0.9.
- Tiny removes Windows Update permanently. EXE and MSI installers are meant to keep working.
- Tiny also removes WordPad, IE mode and PowerShell ISE.
- Lite and Standard no longer turn off virtualization-based security or Memory Integrity, which anti-cheat games can require.
- Tiny and Lite run fewer background processes: phone and nearby share, built-in VPN, folder sharing from this PC, data usage and notification services are off.
- Lite keeps connection sharing and the WSL file service on demand, so WSL2 and Hyper-V networking can start. It also keeps Windows default shutdown timeouts and input queues, enables long file paths and does not override Modern Standby.
- If winget fails, the browser is installed with the vendor installer.
- The Edge uninstaller no longer opens popups.
- Keep Windows Search now keeps the Windows parts search needs, turns on the search services and shows the search icon. Standard does the same. Not tested on a live system.
- The AtomToolBox installer is replaced by a shortcut to its GitHub page in the PostInstall folder. The package is smaller.

## Before you install

- Back up your files. Every profile deletes each user's `OneDrive` folder, restore points, `Windows.old` and caches, and removes Microsoft Edge.
- Tiny is permanent. Only a Windows reinstall goes back.
- Lite turns off System Restore and hibernation.
- Removing the Store and Xbox turns Game Mode off on Tiny and Standard. Lite leaves it on.
- A PC that ran Tiny should be reinstalled before you use it for anti-cheat games.
- Upgrades from 0.0.9 and anti-cheat games are not verified. See [VERIFICATION](VERIFICATION.md).

## Download

| File | Size | SHA-256 |
|---|---|---|
| `AtomPlayBookv0.1.0.apbx` | Not recorded: rebuild pending | Not recorded: rebuild pending |
