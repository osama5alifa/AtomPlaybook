# Atom Playbook: build and operations

Applies to version `0.1.0`.

## 1. Toolchain and commands

Versions are those on the maintainer PC on 2026-12-01.

| Tool | Version |
|---|---|
| Windows PowerShell | 5.1.19041.2673 |
| 7-Zip | 25.01 (x64) |
| Git | 2.55.0.windows.5 |
| AME Wizard | Not verified |

Run these from the repository root.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\check-options.ps1
```

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build_apbx.ps1
```

| File | Purpose |
| --- | --- |
| `tools\check-options.ps1` | Static check. Reads only |
| `tools\build_apbx.ps1` | Runs the check and packs the `.apbx`. **Replaces an existing package of the same version** |
| `tools\measure.ps1` | Records processes, services, RAM and disk on an installed PC |
| `tools\system-report.bat` | One file report of enabled and disabled services, RAM use and process count |
| `validate.bat`, `build.bat` | Local double-click helpers for the first two. Ignored by git |

## 2. Tests and expected results

| Command | Checks | Expected |
|---|---|---|
| `tools\check-options.ps1` | Wizard page limits, defaults and images; option names; task and script references; one-line action syntax; PowerShell parse; batch line endings; `.reg` headers; Edge uninstall switches | `Checked 13 option names, 219 script files: 0 error(s), 2 warning(s).` Both warnings are `.reg` headers in bundled third-party files |
| `tools\measure.ps1 -Label "0.1.0 Tiny"` | RAM, committed memory, processes, disk, services | A report on the Desktop. Run as administrator, 10 minutes after boot, on the same VM size. No fixed target |

The check does not install anything. No automated test runs the playbook.

A release needs a virtual machine test: each profile on a supported build, the report read after installation, and an upgrade from the previous version.

## 3. Packaging and publishing

1. Set the version in `playbook.conf` (the `Version` element) and the title in `Configuration\main.yml`. Set the `UpgradableFrom` element if it changes.
2. Run the check.
3. Run the build. It packs `playbook.conf`, `Configuration`, `Executables`, `Images` and `PostInstall` into `AtomPlayBookv0.1.0.apbx` (the name follows the version) and tests the archive. Documents are not packed.
4. Test the package in a virtual machine.
5. Record size and SHA-256, and write the release records (§7).
6. Publish the package on the GitHub releases page.

The local helper `push.bat` is not stored in git. It runs the check, then `git add -A`, `git commit --amend` and `git push -f origin main`. It therefore **rewrites the last commit** and publishes every file that is not ignored, including `docs\`.

## 4. Adding things

How to add a new tweak:

1. Add the action to the task file for the profiles it applies to. Set `errorAction: Ignore` and any `option`.
2. Add its row to [ACTIONS](reference/ACTIONS.md) in the same position, and update the count in the section heading.
3. For a service, update [SERVICES](reference/SERVICES.md).
4. Update [PROFILE_COMPARISON](reference/PROFILE_COMPARISON.md) and [01](01_PRODUCT.md) if behaviour changes.
5. If the change can be undone, add or extend a script in `PostInstall\3 Reverts`.
6. Run the check.

How to add a new wizard option:

1. Add it to a page in `playbook.conf`. A page has at most 4 options. Pages with top or bottom text allow fewer; the check reports this.
2. Use its `Name` in `option` or `options` conditions. An `options` list that holds only `!` items is always skipped by AME.
3. Run the check.

How to add a new script:

1. Put it in `Executables\` and call it with `-File` followed by the script name, with `exeDir: true`.
2. Keep it silent. Nothing may wait for a click.

## 5. Never add

- A step that opens a window or waits for input during installation.
- A browser uninstall without `--force-uninstall`. It opens popups.
- A change that turns off virtualization-based security or Memory Integrity on Lite or Standard. Anti-cheat games need them.
- Removal of App Installer. The browser step and winget need it.
- A `!task` after `70-final`. The final stage deletes the folder AME runs the task files from.
- Keys, tokens or passwords in task files, scripts or documents.

## 6. Definition of done

- [ ] The check passes with 0 errors.
- [ ] The changed profiles are tested in a virtual machine, or the change is marked **not tested**.
- [ ] Reference tables match the task files.
- [ ] Docs and vault are updated in the same pass.

## 7. Release folder and checksums

| File | Location | How the checksum is made |
|---|---|---|
| `AtomPlayBookv0.1.0.apbx` | Repository root (ignored by git) | `Get-FileHash AtomPlayBookv0.1.0.apbx -Algorithm SHA256` |
| Release records | `docs\releases\0.1.0\`, one folder per version | `RELEASE_NOTES.md`, `CHANGELOG.md`, `VERIFICATION.md` |

## 8. Credentials and rotation

Publishing uses the git sign-in already set up on the maintainer PC. The GitHub CLI needs `gh auth login` before it can manage releases. No credential is stored in the repository.

The package password is a public convention of the playbook format. It is not a secret and is not rotated.

## 9. Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `Build stopped: fix the errors above.` | The check found an error | Fix the listed file and line |
| `7-Zip was not found.` | 7-Zip is not installed or not on the path | Install it and build again |
| The wizard refuses to start | Pending requirement, third-party antivirus or unsupported build | Meet the requirements in [README §5](../README.md#5-requirements-and-install) |
| A report line reads `unknown` | Command output is not in English | Check the setting by hand |
| Anti-cheat game does not start after Tiny | Tiny turns off protections the game needs | Reinstall Windows and use Lite or Standard with Keep Defender |
| Out-of-memory crashes on Tiny | No paging file | Run `PostInstall\0 Start\10 Enable Paging File - USE IF YOU ARE FACING WEIRD CRASHES.bat` |

Logs: `C:\AtomOS-Report.txt` and `HKLM\SOFTWARE\Project Atom` on the target PC.

## 10. Screenshots and release checklist

| Screenshot | Shows |
|---|---|
| Not applicable: no screenshots exist yet | Not applicable |

- [ ] Version updated everywhere
- [ ] Tests pass
- [ ] Release file built, size and SHA-256 recorded
- [ ] Release records written
- [ ] Vault updated
