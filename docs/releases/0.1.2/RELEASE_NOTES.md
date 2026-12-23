# Atom Playbook 0.1.2

A repair release. Steps that silently did nothing in 0.1.1 now run, and each profile does what its description says.

## What is new

- **Steps that never ran:** 24 steps of 0.1.1 stopped before they started. They run now, and a log and the report show how each one ended.
- **Lite:** fewer services are turned off, and the ones that are left on wait until they are used. Laptops keep hibernation and power saving. Windows Update and the Store are not blocked.
- **Standard:** Photos, Calculator, Camera, Snipping Tool, Paint, Terminal, notifications, clipboard history and Windows Hello stay. A restore point is made first.
- **Tiny:** the component store trim, LZX compression, paging file and recovery removal work, with checks that keep Windows able to start.
- **Upgrades:** settings of an earlier version go back to the Windows values before the new profile is applied.
- **Service backup:** the start type of every service is saved first. A script in the toolkit puts it back.

## Before you install

- Restart Windows first if an update is waiting.
- **OneDrive is removed on every profile, with the OneDrive folder of every user and its files.** Copy them elsewhere first.
- **Edge is removed on every profile.** Export its passwords to a file first. Tiny also deletes its favorites and passwords from the disk.
- Tiny and Lite remove Sticky Notes, with every note that is not synced, and Photos, Calculator and Camera.
- A keyboard or mouse with Bluetooth: tick Bluetooth, or you cannot sign in after the restart.
- Tiny is permanent: no Defender, Store, Windows Update, paging file or recovery environment.
- Lite: night light works only when you tick Windows Search. Print Screen copies the screen, because Snipping Tool is removed.
- Lite and Standard: a yearly Windows update can bring Microsoft Edge back.
- Lite turns System Restore off and deletes restore points. Installed updates can no longer be uninstalled.
- You can apply 0.1.2 over 0.0.9, 0.1.0 or 0.1.1. Apps and services that an earlier version deleted do not come back.
- Ryzen X3D with two chiplets (7900X3D, 7950X3D, 9900X3D, 9950X3D) after 0.1.1: install the AMD chipset driver again, because core parking can stay off.
- This version was not run on a live Windows. See [VERIFICATION](VERIFICATION.md).

## Download

| File | Size | SHA-256 |
|---|---|---|
| `AtomPlayBookv0.1.2.apbx` | 107,826,517 bytes (102.8 MB) | `9df34ba3276caad9462528f1543405a6429e6372108c0d35f3d54522d45938de` |
