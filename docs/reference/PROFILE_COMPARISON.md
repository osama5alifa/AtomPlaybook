# Atom Playbook: full profile comparison

Applies to version `0.1.0`.

## 1. How to read the table

The cells describe what the task files and scripts are written to do. Not tested on a live system.
Profile summaries are in [01 §4](../01_PRODUCT.md#4-profiles-modes-and-tiers).

## 2. Comparison

| Feature | Tiny | Lite | Standard |
| --- | --- | --- | --- |
| Telemetry, ads, Copilot, Recall | removed | removed | removed |
| Preinstalled apps (Photos, Calculator, Camera, Snipping Tool, Terminal, codecs and more) | removed | removed | removed |
| OneDrive (including the local folder) | removed | removed | removed |
| Microsoft Edge | removed | removed | removed |
| Browser | your choice | your choice | your choice |
| Defender and SmartScreen | removed | your choice | your choice |
| Microsoft Store and Xbox | removed | your choice | your choice |
| Game capture (Game Bar recording) | off | Keep: manual only. Remove: off | Keep: unchanged. Remove: off |
| Game Mode | off | on (Windows default) | off if removed |
| Notification pop-ups | off | off | off |
| Notification services | off | off | on |
| Windows Update | removed and blocked permanently | notify, deferred | Windows default |
| Elevation prompts (UAC) | silent | silent | Windows default |
| Virtualization-based security, Memory Integrity | off | Windows default | Windows default |
| SEHOP and XFG exploit protection | off | default | default |
| CPU mitigations | off | on | on |
| Hypervisor (WSL2, Docker, Hyper-V) | off | available | available |
| Anti-cheat games (Valorant, FACEIT) | not supported | with Keep Defender | with Keep Defender |
| Paging file | none | Windows managed | Windows managed |
| Crash dumps | off | automatic | automatic |
| Hibernation and Fast Startup | off | off | unchanged |
| Recovery environment | removed | kept | kept |
| Existing restore points | deleted | deleted | deleted |
| New restore points | off | off | switched on, but the cleanup sets their disk space to zero |
| Volume Shadow Copy service | disabled | disabled | manual |
| Time synchronisation | disabled | automatic | automatic |
| SysMain (prefetching) | disabled | on (page combining switches it on) | automatic |
| Memory page combining | off | on | unchanged |
| Windows Search | off unless ticked | off unless ticked | kept |
| Bluetooth | off unless ticked | off unless ticked | kept |
| Printing | off unless ticked | off unless ticked | kept |
| Built-in VPN | off | off | available |
| Nearby share and phone services | off | off | services kept (Phone Link app removed) |
| Sharing this PC's folders and printers | off | off | available |
| Remote Desktop, mobile hotspot, smart cards | off | off | off |
| Clipboard history, location, Windows Hello biometrics | off | off | off |
| Background Store apps | blocked; enforced by policy if Search unticked | same as Tiny | blocked by user setting |
| 0.5 ms timer program | yes | yes | no |
| Power saving | off | off | unchanged |
| Delivery Optimization | off | unchanged | unchanged |
| Reserved storage | off | off | off |
| Compression | CompactOS + LZX | CompactOS | none |
| Short shutdown timeouts and input queues | yes | no (Windows default) | yes |
| Connection sharing and WSL file services | disabled | manual | disabled |
| Long file paths | unchanged | on | unchanged |
| WordPad, IE mode, PowerShell ISE | removed | kept | kept |
| Windows component store | cleaned, reset and trimmed | cleaned and reset | cleaned |
