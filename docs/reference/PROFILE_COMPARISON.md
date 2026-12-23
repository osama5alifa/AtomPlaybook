# Atom Playbook: full profile comparison

Applies to version `0.1.2`.

## 1. How to read the table

The cells describe what the task files and scripts are written to do. Not run on a live system.
Profile summaries are in [01 §4](../01_PRODUCT.md#4-profiles-modes-and-tiers).

## 2. Comparison

| Feature | Tiny | Lite | Standard |
| --- | --- | --- | --- |
| Telemetry, ads, Copilot, Recall | removed | removed | removed |
| Promoted apps (news, Clipchamp, widgets and more) | removed | removed | removed |
| Teams, new Outlook, Spotify, Disney+ | removed | removed | kept |
| Favorites and passwords saved in Edge | deleted | kept on the disk | kept on the disk |
| Check whether a new Windows version fits | off | kept | kept |
| Photos, Calculator, Camera, Snipping Tool, Paint, Terminal, media players, codecs | removed | removed | kept |
| OneDrive (including the local folder and its files) | removed | removed | removed |
| Microsoft Edge | removed, folder and servers blocked | removed, a yearly update can bring it back | removed, a yearly update can bring it back |
| WebView2 runtime | kept, no updates | kept | kept |
| Browser | your choice | your choice | your choice |
| Defender and SmartScreen | removed | your choice | your choice |
| Microsoft Store and Xbox | removed, servers blocked | your choice | your choice |
| Game capture (Game Bar recording) | off | Keep: manual only. Remove: off | Keep: unchanged. Remove: off |
| Game Mode | off | on (Windows default) | on (Windows default) |
| Notifications | off | off | on |
| Windows Update | removed and blocked permanently | notify, deferred | Windows default |
| Elevation prompts (UAC) | silent | silent | Windows default |
| Virtualization-based security, Memory Integrity | off | Windows default | Windows default |
| SEHOP and XFG exploit protection | off | default | default |
| CPU mitigations | off | on | on |
| Hypervisor (WSL2, Docker, Hyper-V) | off | available | available |
| Anti-cheat games (Valorant, FACEIT) | not supported | with Keep Defender | with Keep Defender |
| Paging file | none | Windows managed | Windows managed |
| Crash dumps | off | small | automatic |
| Hibernation | off | off on desktops, unchanged on laptops | unchanged |
| Fast Startup | off | off | unchanged |
| Recovery environment | removed | kept | kept |
| Existing restore points | deleted | deleted | kept, and a new one is made first |
| New restore points | off | off | on |
| Volume Shadow Copy, Windows backup | off | on demand | on demand |
| Time synchronisation | off | Windows default | Windows default |
| SysMain (prefetching) | off | Windows default | Windows default |
| Memory page combining | off | on | Windows default |
| Windows Search | off unless ticked | off unless ticked | kept |
| Bluetooth | off unless ticked | off unless ticked | kept |
| Printing | off unless ticked | off unless ticked | kept |
| Built-in VPN | off | available | available |
| Nearby share and phone services | off | off (on when search is ticked) | on |
| Sharing this PC's folders and printers | off | off | available |
| Remote Desktop, mobile hotspot, smart cards | off | Windows default | Windows default |
| Windows Hello (fingerprint, face) | off | available | available |
| Clipboard history | off | off | available |
| Print Screen key | copies the screen | copies the screen | opens Snipping Tool (Windows 11) |
| Night light | off | works when search is ticked | available |
| Network use per app (Task Manager, Settings) | not shown | not shown | available |
| Windows Sandbox | removed | available | available |
| Location | off and locked | off, can be switched on | off, can be switched on |
| Background Store apps | off unless search is ticked | off unless search is ticked | Windows default |
| Windows Security tray icon | removed with Defender | does not start. Protection stays | kept |
| 0.5 ms timer program | on | Windows 11 only | no |
| Power saving of PCI Express, USB, SATA, wired network | off | off on desktops, unchanged on laptops | unchanged |
| Power throttling, Modern Standby, NVMe idle states | off | Windows default | Windows default |
| Delivery Optimization | off | no sharing with other PCs | no sharing with other PCs |
| TCP congestion control | CTCP | CUBIC (Windows default) | CUBIC (Windows default) |
| Windowed game optimizations and variable refresh rate (Windows 11) | unchanged | on | on |
| Reserved storage | off | off | unchanged |
| Compression | CompactOS + LZX | CompactOS | none |
| Short shutdown timeouts | yes | no (Windows default) | no (Windows default) |
| Phone and camera file transfer over USB | off | on demand | on demand |
| Long file paths | unchanged | on | unchanged |
| WordPad, IE mode, PowerShell ISE | removed | kept | kept |
| Windows component store | cleaned, reset and trimmed | cleaned and reset | unchanged |
| `Windows.old`, event logs, update history | deleted | deleted | kept |
