# Atom Playbook 0.1.1

A fix release for Windows Search on Windows 11.
Everything else is the same as [0.1.0](../0.1.0/RELEASE_NOTES.md).

## What is new

- If you keep Windows Search, the Windows 11 search window keeps working: the WebView2 part that draws it is kept, or installed again from Microsoft if it is missing. Microsoft Edge is still removed.
- `C:\AtomOS-Report.txt` now shows whether search was kept and the WebView2 state.
- You can apply 0.1.1 over 0.0.9 or 0.1.0.

## Before you install

- The 0.1.0 warnings still apply: back up your files, Tiny is permanent, Lite turns off System Restore and hibernation.
- Keep Windows Search on Windows 11 needs internet during the install if WebView2 has to be installed again.
- WebView2 does not get updates after the install.
- The search fix is not tested on a live system. See [VERIFICATION](VERIFICATION.md).

## Download

| File | Size | SHA-256 |
|---|---|---|
| `AtomPlayBookv0.1.1.apbx` | Not recorded: build pending | Not recorded: build pending |
