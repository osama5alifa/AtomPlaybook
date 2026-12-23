# Atom Playbook: build and operations

Applies to version `0.1.2`.

## 1. Toolchain and commands

Versions are those on the maintainer PC on 2026-12-22.

| Tool | Version |
|---|---|
| Windows PowerShell | 5.1.19041.2673 |
| 7-Zip | 25.01 (x64) |
| Git | 2.55.0.windows.5 |
| Node.js | 26.15.0 (for the YAML parser of the check) |
| AME Wizard | Not verified |

Run these from the repository root. The check needs the `yaml` package once: `npm install` in `tools\`.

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
| `tools\read-tasks.js` | Reads `main.yml` and the task files with a real YAML parser, in the order AME runs them. Used by the check |
| `tools\simulate.js` | Shows the final state for one set of wizard choices on paper. `--conflicts` lists values that are written twice with different data, `--repeats` values written twice with the same data. The scripts in `Executables\` are listed, not followed |
| `tools\make-reference.js` | Writes `ACTIONS.md`, `SERVICES.md` and `SETTINGS.md` in `docs\reference\` |
| `tools\measure.ps1` | Measures one state of a PC for a before and after comparison |
| `tools\system-report.bat` | One file report of enabled and disabled services, RAM use and process count |
| `validate.bat`, `build.bat` | Local double-click helpers for the first two. Ignored by git |
| `Push.bat` | Uploads to GitHub (§3.2). Ignored by git |

## 2. Tests and expected results

| Command | Checks | Expected |
|---|---|---|
| `tools\check-options.ps1` | Wizard page limits, defaults and images; YAML; option names; task and script references; one-line actions; inline PowerShell the way AME passes it on; PowerShell parse; batch line endings; `.reg` headers; Edge uninstall switches | `Inline PowerShell steps: 3, broken: 0.` and `Checked 13 option names, 1464 script files: 0 error(s), 0 warning(s).` The file count changes with `PostInstall` |
| `node tools\simulate.js --conflicts` | Values written twice with different data | 14, all intended: a service is disabled before it is deleted, and `31-search` puts back what `10-services` turned off |
| `node tools\simulate.js --repeats` | Values written twice with the same data | 1: the Copilot pattern, once as a family and once as an app |

The check does not install anything. No automated test runs the playbook.

Best before a release: each profile once in a virtual machine, the report read after it, and an upgrade from the previous version. When that is not done, `VERIFICATION.md` says so.

## 3. Packaging and publishing

### 3.1 Build

1. Set the version in `playbook.conf` (the `Version` element) and the title in `Configuration\main.yml`. Set the `UpgradableFrom` element if it changes.
2. Run the check.
3. Run the build. It packs `playbook.conf`, `playbook.png`, `Configuration`, `Executables`, `Images` and `PostInstall` into `AtomPlayBookv0.1.2.apbx` (the name follows the version) and tests the archive. Documents are not packed.
4. Test the package in a virtual machine, or write in `VERIFICATION.md` that it was not run on a live Windows.
5. Record size and SHA-256, and write the release records (§7).

### 3.2 Upload

`Push.bat` runs the check, stages a fixed list (`Configuration`, `Executables`, `PostInstall`, `Images`, `tools`, `docs`, `playbook.conf`, `playbook.png`, `README.md`, `CHANGELOG.md`, `LICENSE`, `.gitignore`), makes one commit and pushes `main` and all tags. It uses `--force-with-lease` for `main`: GitHub is overwritten, unless someone else pushed since the last fetch. A new file in the root is left out until it is added to the list.

Not uploaded, because `.gitignore` leaves them out: `CLAUDE.md`, `docs\archive\`, `tools\node_modules\`, logs and `.apbx` files.

### 3.3 GitHub release

AME Wizard finds updates by itself. It compares the tag of the newest GitHub release with `Version` in `playbook.conf`, and it downloads the package only when the release holds exactly one `.apbx` file.

1. On GitHub: **Releases**, then **Draft a new release**.
2. Tag: `v0.1.2` on `main`. The number must be the same as `Version`.
3. Title: `Atom Playbook 0.1.2`. Text: copy `RELEASE_NOTES.md`.
4. Attach `AtomPlayBookv0.1.2.apbx`. Attach no other file that ends in `.apbx`.
5. Tick **Set as the latest release**, then publish.
6. Open the release page, download the file and compare its SHA-256 with `VERIFICATION.md`.

## 4. Adding things

How to add a new tweak:

1. Add the action to the task file for the profiles it applies to. Set `errorAction: Ignore` and any `option`.
2. Write registry, service, task and app actions on one line. The report reads them line by line.
3. More than one short command belongs in a script in `Executables\`. Never use a double quote in inline PowerShell: AME does not escape it and the step does not run.
4. If the new value should go back to the Windows value on another profile, add it to `Executables\Restore-Defaults.csv` when it is removed or changed later.
5. Run `node tools\make-reference.js`. For a new service, add its purpose in [SERVICES](reference/SERVICES.md). For a new setting, add effect, source and evidence in [SETTINGS](reference/SETTINGS.md).
6. Update [PROFILE_COMPARISON](reference/PROFILE_COMPARISON.md) and [01](01_PRODUCT.md) if behaviour changes.
7. Run the check and `simulate.js --conflicts`.

How to add a new wizard option:

1. Add it to a page in `playbook.conf`. A page has at most 4 options. Pages with top or bottom text allow fewer; the check reports this.
2. Use its `Name` in `option` or `options` conditions. An `options` list that holds only `!` items is always skipped by AME.
3. Run the check.

How to add a new script:

1. Put it in `Executables\` and call it with `-File` followed by the script name, with `exeDir: true`.
2. Load `Atom-Common.ps1` and wrap the work in `Invoke-AtomStep`, so the log and the report show how it ended.
3. Delete files and folders with `Remove-AtomPath`. It refuses empty paths, drive roots and the main Windows folders.
4. Keep it silent. Nothing may wait for a click, and every wait has a time limit. `DISM` is the exception: it is never stopped.
5. Save it as UTF-8 with BOM. Windows PowerShell reads other files with the code page of the PC.

## 5. Never add

- A step that opens a window or waits for input during installation.
- A browser uninstall without `--force-uninstall`. It opens popups.
- A change that turns off virtualization-based security or Memory Integrity on Lite or Standard. Anti-cheat games need them.
- Removal of App Installer. The browser step and winget need it.
- A step after the last one in `70-final`. It clears the temporary folders.
- `DISM` on Tiny after `24-shrink`. The component store is trimmed there.
- An empty or locked `Program Files (x86)\Microsoft\Edge` folder on Lite or Standard. Windows updates then fail with `0x800f0922` ([Microsoft answer](https://learn.microsoft.com/en-us/answers/questions/438288/upgrade-to-20h2-fails-due-to-microsoftedgestandalo)).
- A change that turns off the heat protection of a processor or graphics card, also in the toolkit.
- `bcdedit /set nx`. BitLocker checks that value and can ask for the recovery key.
- Keys, tokens or passwords in task files, scripts or documents.

## 6. Definition of done

- [ ] The check passes with 0 errors.
- [ ] The changed profiles are tested in a virtual machine, or the change is marked **not verified**.
- [ ] Reference tables were written again with `make-reference.js`.
- [ ] Docs and vault are updated in the same pass.

## 7. Release folder and checksums

| File | Location | How the checksum is made |
|---|---|---|
| `AtomPlayBookv0.1.2.apbx` | Repository root (ignored by git) | `Get-FileHash AtomPlayBookv0.1.2.apbx -Algorithm SHA256` |
| Release records | `docs\releases\0.1.2\`, one folder per version | `RELEASE_NOTES.md`, `CHANGELOG.md`, `VERIFICATION.md` |

## 8. Credentials and rotation

Publishing uses the git sign-in already set up on the maintainer PC. The GitHub CLI needs `gh auth login` before it can manage releases. No credential is stored in the repository.

The package password is a public convention of the playbook format. It is not a secret and is not rotated.

## 9. Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `Build stopped: fix the errors above.` | The check found an error | Fix the listed file and line |
| `7-Zip was not found.` | 7-Zip is not installed or not on the path | Install it and build again |
| The wizard refuses to start | Pending requirement, third-party antivirus or unsupported build | Meet the requirements in [README §5](../README.md#5-requirements-and-install) |
| A step is missing after installation | See `FAILED STEPS` in the report | The error text and time are in `C:\Windows\Atom\Logs\playbook.log` |
| A report line reads `unknown` | Windows did not answer the question | Check the setting by hand |
| Anti-cheat game does not start after Tiny | Tiny turns off protections the game needs | Reinstall Windows and use Lite or Standard with Keep Defender |
| Out-of-memory crashes on Tiny | No paging file | Run `PostInstall\0 Start\10 Enable Paging File - USE IF YOU ARE FACING WEIRD CRASHES.bat` |

Logs: `C:\AtomOS-Report.txt`, `C:\Windows\Atom\Logs\playbook.log` and `HKLM\SOFTWARE\Project Atom` on the target PC.

## 10. Screenshots and release checklist

| Screenshot | Shows |
|---|---|
| Not applicable: no screenshots exist yet | Not applicable |

- [ ] Version updated everywhere
- [ ] The check passes
- [ ] Release file built, size and SHA-256 recorded
- [ ] Release records written
- [ ] Vault updated
