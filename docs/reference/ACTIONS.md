# Atom Playbook: every action

Applies to version `0.1.1`.

## 1. How to read the tables

The tables list 1122 actions from `main.yml` and 25 task files, in file order. Progress messages and task calls are not listed.

| Cell | Meaning |
| --- | --- |
| yes | Always runs for that profile |
| - | Never runs for that profile |
| if ... | Depends on your wizard choices |

Checked on 2026-12-01 against the task files: row counts, registry, service, app, process and task names, and the profile columns.
The wording of command rows is a summary and was not checked by script. Execution order of the files: [02 §2](../02_ARCHITECTURE_AND_CORE.md#2-startup-sequence).

## 2. Preparation (`main.yml`, 12 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Record the Windows build and whether the playbook ran before | yes | yes | yes |
| Process | stop `explorer` | yes | yes | yes |
| Process | stop `SearchApp` | yes | yes | yes |
| Process | stop `SearchHost` | yes | yes | yes |
| Process | stop `RuntimeBroker` | yes | yes | yes |
| Process | stop `TextInputHost` | yes | yes | yes |
| Process | stop `ShellExperienceHost` | yes | yes | yes |
| Process | stop `backgroundTaskHost` | yes | yes | yes |
| Process | stop `Widgets` | yes | yes | yes |
| Process | stop `MicrosoftEdge*` | yes | yes | yes |
| Process | stop `msedge` | yes | yes | yes |
| Process | stop `OneDrive` | yes | yes | yes |

</details>

## 3. Services (`10-services.yml`, 119 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Service | `camsvc` set to Manual | yes | yes | yes |
| Service | `DiagTrack` set to Disabled | yes | yes | yes |
| Service | `dmwappushservice` set to Disabled | yes | yes | yes |
| Service | `WpnService` set to Disabled | yes | yes | - |
| Service | `WpnUserService` set to Disabled | yes | yes | - |
| Service | `diagnosticshub.standardcollector.service` set to Disabled | yes | yes | yes |
| Service | `diagsvc` set to Disabled | yes | yes | yes |
| Service | `WdiServiceHost` set to Disabled | yes | yes | yes |
| Service | `WdiSystemHost` set to Disabled | yes | yes | yes |
| Service | `WerSvc` set to Disabled | yes | yes | yes |
| Service | `wercplsupport` set to Disabled | yes | yes | yes |
| Service | `PcaSvc` set to Disabled | yes | yes | yes |
| Service | `Telemetry` set to Disabled | yes | yes | yes |
| Service | `pla` set to Disabled | yes | yes | yes |
| Service | `wmiApSrv` set to Disabled | yes | yes | yes |
| Service | `Wecsvc` set to Disabled | yes | yes | yes |
| Service | `DPS` set to Disabled | yes | yes | yes |
| Service | `TroubleshootingSvc` set to Disabled | yes | yes | yes |
| Service | `OneSyncSvc` set to Disabled | yes | yes | yes |
| Service | `Dssvc` set to Disabled | yes | yes | yes |
| Service | `DsSvc` set to Disabled | yes | yes | yes |
| Service | `CloudIdSvc` set to Disabled | yes | yes | yes |
| Service | `CloudBackupRestoreSvc` set to Disabled | yes | yes | yes |
| Service | `cbdhsvc` set to Disabled | yes | yes | yes |
| Service | `SysMain` set to Disabled | yes | yes | yes |
| Service | `Themes` set to Manual | yes | yes | yes |
| Service | `TrkWks` set to Disabled | yes | yes | yes |
| Service | `WMPNetworkSvc` set to Disabled | yes | yes | yes |
| Service | `VacSvc` set to Disabled | yes | yes | yes |
| Service | `UserDataSvc` set to Disabled | yes | yes | yes |
| Service | `UnistoreSvc` set to Disabled | yes | yes | yes |
| Service | `PimIndexMaintenanceSvc` set to Disabled | yes | yes | yes |
| Service | `spectrum` set to Disabled | yes | yes | yes |
| Service | `SpatialGraphFilter` set to Disabled | yes | yes | yes |
| Service | `SharedRealitySvc` set to Disabled | yes | yes | yes |
| Service | `SharedAccess` set to Disabled | yes | yes | yes |
| Service | `perceptionsimulation` set to Disabled | yes | yes | yes |
| Service | `MixedRealityOpenXRSvc` set to Disabled | yes | yes | yes |
| Service | `SensrSvc` set to Disabled | yes | yes | yes |
| Service | `SensorService` set to Disabled | yes | yes | yes |
| Service | `SensorDataService` set to Disabled | yes | yes | yes |
| Service | `svsvc` set to Disabled | yes | yes | yes |
| Service | `embeddedmode` set to Disabled | yes | yes | yes |
| Service | `WPDBusEnum` set to Disabled | yes | yes | yes |
| Service | `wisvc` set to Disabled | yes | yes | yes |
| Service | `WpcMonSvc` set to Disabled | yes | yes | yes |
| Service | `MapsBroker` set to Disabled | yes | yes | yes |
| Service | `RetailDemo` set to Disabled | yes | yes | yes |
| Service | `SessionEnv` set to Disabled | yes | yes | yes |
| Service | `TermService` set to Disabled | yes | yes | yes |
| Service | `UmRdpService` set to Disabled | yes | yes | yes |
| Service | `LicenseManager` set to Manual | yes | yes | yes |
| Service | `AutoTimeUpdater` set to Disabled | yes | yes | yes |
| Service | `tzautoupdate` set to Disabled | yes | yes | yes |
| Service | `W32Time` set to Disabled | yes | yes | yes |
| Service | `autotimesvc` set to Disabled | yes | yes | yes |
| Service | `MessagingService` set to Disabled | yes | yes | yes |
| Service | `Semgrsvc` set to Disabled | yes | yes | yes |
| Service | `WarpJITSvc` set to Disabled | yes | yes | yes |
| Service | `SSDPSRV` set to Disabled | yes | yes | yes |
| Service | `SmsRouter` set to Disabled | yes | yes | yes |
| Service | `IpxlatCfgSvc` set to Disabled | yes | yes | yes |
| Service | `NetTcpPortSharing` set to Disabled | yes | yes | yes |
| Service | `KtmRm` set to Disabled | yes | yes | yes |
| Service | `MSDTC` set to Disabled | yes | yes | yes |
| Service | `LanmanWorkstation` set to Manual | yes | yes | yes |
| Service | `LanmanServer` set to Manual | yes | yes | yes |
| Service | `lmhosts` set to Disabled | yes | yes | yes |
| Service | `NdisWan` set to Manual | yes | yes | yes |
| Service | `PhoneSvc` set to Disabled | yes | yes | yes |
| Service | `TapiSrv` set to Disabled | yes | yes | yes |
| Service | `lfsvc` set to Disabled | yes | yes | yes |
| Service | `SCardSvr` set to Disabled | yes | yes | yes |
| Service | `ScDeviceEnum` set to Disabled | yes | yes | yes |
| Service | `SCPolicySvc` set to Disabled | yes | yes | yes |
| Service | `scfilter` set to Disabled | yes | yes | yes |
| Service | `SEMgrSvc` set to Disabled | yes | yes | yes |
| Service | `AppVClient` set to Disabled | yes | yes | yes |
| Service | `AJRouter` set to Disabled | yes | yes | yes |
| Service | `AppIDSvc` set to Manual | yes | yes | yes |
| Service | `DialogBlockingService` set to Disabled | yes | yes | yes |
| Service | `MsKeyboardFilter` set to Disabled | yes | yes | yes |
| Service | `icssvc` set to Disabled | yes | yes | yes |
| Service | `ShellHWDetection` set to Manual | yes | yes | yes |
| Service | `defragsvc` set to Disabled | yes | yes | yes |
| Service | `FontCache` set to Manual | yes | yes | yes |
| Service | `MSiSCSI` set to Disabled | yes | yes | yes |
| Service | `PenService` set to Disabled | yes | yes | yes |
| Service | `P9RdrService` set to Disabled | yes | yes | yes |
| Service | `PNRPsvc` set to Disabled | yes | yes | yes |
| Service | `p2psvc` set to Disabled | yes | yes | yes |
| Service | `p2pimsvc` set to Disabled | yes | yes | yes |
| Service | `PeerDistSvc` set to Disabled | yes | yes | yes |
| Service | `RasAuto` set to Disabled | yes | yes | yes |
| Service | `RasAcd` set to Disabled | yes | yes | yes |
| Service | `terminpt` set to Disabled | yes | yes | yes |
| Service | `TsUsbGD` set to Disabled | yes | yes | yes |
| Service | `VSS` set to Disabled | yes | yes | yes |
| Service | `WaaSMedicSvc` set to Disabled | yes | yes | yes |
| Service | `WalletService` set to Disabled | yes | yes | yes |
| Service | `wbengine` set to Disabled | yes | yes | yes |
| Service | `WbioSrvc` set to Disabled | yes | yes | yes |
| Service | `WEPHOSTSVC` set to Disabled | yes | yes | yes |
| Service | `wdiservicehost` set to Disabled | yes | yes | yes |
| Service | `wdisystemhost` set to Disabled | yes | yes | yes |
| Service | `DisplayEnhancementService` set to Disabled | yes | yes | yes |
| Service | `VaultSvc` set to Manual | yes | yes | yes |
| Service | `EventSystem` set to Manual | yes | yes | yes |
| Service | `GraphicsPerfSvc` set to Disabled | yes | yes | yes |
| Service | `NVDisplay.ContainerLocalSystem` set to Automatic | yes | yes | yes |
| Service | `AxInstSV` set to Disabled | yes | yes | yes |
| Service | `AarSvc` set to Disabled | yes | yes | yes |
| Service | `cloudidsvc` set to Disabled | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `EnableLUA` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `ConsentPromptBehaviorAdmin` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `PromptOnSecureDesktop` = `0` (REG_DWORD) | yes | yes | yes |
| Command | Disable reserved storage (DISM) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager` : `ShippedWithReserves` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager` : `MiscellaneousPolicy` = `0` (REG_DWORD) | yes | yes | yes |

</details>

## 4. Apps and OneDrive (`11-appx.yml`, 161 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Save the list of installed app packages for the later component trim | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.SecureAssessmentBrowser*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.PeopleExperienceHost*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsCamera*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Client.WebExperience*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WidgetsPlatformRuntime*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsAlarms*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsMaps*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftStickyNotes*` (family) | yes | yes | yes |
| App | remove packages matching `*microsoft.windowscommunicationsapps*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.People*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BingNews*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BingWeather*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftSolitaireCollection*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsFeedbackHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.GetHelp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Getstarted*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Todos*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.PowerAutomateDesktop*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.549981C3F5F10*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.QuickAssist*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.MicrosoftFamily*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ZuneMusic*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ZuneVideo*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsSoundRecorder*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.Photos*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsTerminal*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsTerminalPreview*` (family) | yes | yes | yes |
| App | remove packages matching `*Clipchamp.Clipchamp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Whiteboard*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftTeamsforSurfaceHub*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.MailforSurfaceHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftPowerBIForWindows*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.SkypeApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftOfficeHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.Excel*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.PowerPoint*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.Word*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.OneNote*` (family) | yes | yes | yes |
| App | remove packages matching `*OutlookForWindows*` (family) | yes | yes | yes |
| App | remove packages matching `*OutlookPWA*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Microsoft3DViewer*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Advertising*` (family) | yes | yes | yes |
| App | remove packages matching `*MixedReality.Portal*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MSPaint*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftTeams*` (family) | yes | yes | yes |
| App | remove packages matching `*MSTeams*` (family) | yes | yes | yes |
| App | remove packages matching `*DevHome*` (family) | yes | yes | yes |
| App | unregister packages matching `*WindowsBackup*` (app) | yes | yes | yes |
| App | remove packages matching `*Flipgrid*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.YourPhone*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.CrossDevice*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.Ai.Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.Ai.Copilot.Provider*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Client.AIX*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Recall*` (family) | yes | yes | yes |
| App | remove packages matching `*CopilotChat*` (family) | yes | yes | yes |
| App | remove packages matching `*Disney*` (family) | yes | yes | yes |
| App | remove packages matching `*Spotify*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsCalculator*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsCalculator*` (app) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.DevHome*` (family) | yes | yes | yes |
| App | remove packages matching `*ScreenSketch*` (family) | yes | yes | yes |
| App | remove packages matching `*Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Windows.Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Copilot*` (app) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Copilot*` (app) | yes | yes | yes |
| App | remove packages matching `*Widget*` (family) | yes | yes | yes |
| App | remove packages matching `*WebExperience*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MixedReality*` (family) | yes | yes | yes |
| App | remove packages matching `*NcsiUwpApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.AVCEncoderVideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.AV1VideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MPEG2VideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ApplicationCompatibilityEnhancements*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.HEIFImageExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.HEVCVideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.VP9VideoExtensions*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WebpImageExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WebMediaExtensions*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.RawImageExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Edge.GameAssist*` (family) | yes | yes | yes |
| App | remove packages matching `*ContentDeliveryManager*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ECApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Lockapp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BioEnrollment*` (family) | yes | yes | yes |
| App | remove packages matching `*c5e2524a-ea46-4f67-841f-6a9465d9d515*` (family) | yes | yes | yes |
| App | remove packages matching `*F46D4000-FD22-4DB4-AC8E-4E1DDDE828FE*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.AssignedAccessLockApp*` (family) | yes | yes | yes |
| App | remove packages matching `*NarratorQuickStart*` (family) | yes | yes | yes |
| App | remove packages matching `*XGpuEjectDialog*` (family) | yes | yes | yes |
| App | remove packages matching `*ParentalControls*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.CallingShellApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Livtop*` (family) | yes | yes | yes |
| App | remove packages matching `*InpApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Speion*` (family) | yes | yes | yes |
| App | remove packages matching `*Voiess*` (family) | yes | yes | yes |
| App | remove packages matching `*Filons*` (family) | yes | yes | yes |
| App | remove packages matching `*DesktopSpotlight*` (app) | yes | yes | yes |
| App | remove packages matching `*IrisService*` (app) | yes | yes | yes |
| App | remove packages matching `*CrossDeviceResume*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.ValueBanner*` (app) | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OneDrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\microsoft.microsoftskydrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.SkyDrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OutlookForWindows_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MSPaint_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.Photos_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftOfficeHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftSolitaireCollection_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftStickyNotes_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingNews_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingWeather_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingSearch_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.GetHelp_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Getstarted_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Todos_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.PowerAutomateDesktop_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.QuickAssist_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.MicrosoftFamily_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsAlarms_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsFeedbackHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsMaps_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.ZuneMusic_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.ZuneVideo_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsSoundRecorder_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsCamera_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Clipchamp.Clipchamp_yxz26nhyzhsrt` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Whiteboard_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.SkypeApp_kzf8qxf38zg5c` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.People_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\microsoft.windowscommunicationsapps_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Advertising.Xaml_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MixedReality.Portal_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.Word_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.Excel_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.PowerPoint_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.OneNote_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OutlookPWA_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftTeams_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MSTeams_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.DevHome_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.YourPhone_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftWindows.CrossDevice_cw5n1h2txyewy` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Microsoft3DViewer_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftPowerBIForWindows_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.MailforSurfaceHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftTeamsforSurfaceHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Flipgrid_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsBackup_8wekyb3d8bbwe` | yes | yes | yes |
| App | clear the cache of `*Client.CBS*` | yes | yes | yes |
| App | clear the cache of `*StartMenuExperienceHost*` | yes | yes | yes |
| App | clear the cache of `*TCUI*` | yes | yes | yes |
| Process | stop `OneDrive` | yes | yes | yes |
| Process | stop `OneDriveSetup` | yes | yes | yes |
| Process | stop `OneDriveStandaloneUpdater` | yes | yes | yes |
| App | remove packages matching `*OneDrive*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.SkyDrive*` (family) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive` : `DisableFileSyncNGSC` = `1` (REG_DWORD) | yes | yes | yes |
| Command | Delete the OneDrive installer files | yes | yes | yes |

</details>

## 5. Privacy (`14-privacy.yml`, 93 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `AllowTelemetry` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection` : `AllowTelemetry` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection` : `MaxTelemetryAllowed` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `AITEnable` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableInventory` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableUAR` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo` : `DisabledByGroupPolicy` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SystemPaneSuggestionsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SoftLandingEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenOverlayEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-338387Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353694Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353696Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-310093Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableWindowsSpotlightFeatures` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableConsumerFeatures` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableSoftLanding` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableCloudOptimizedContent` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `FeatureManagementEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `OemPreInstalledAppsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `PreInstalledAppsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SilentInstalledAppsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SoftLandingEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors` : `DisableLocation` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors` : `DisableWindowsLocationProvider` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors` : `DisableLocationScripting` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location` : `Value` = `Deny` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsRunInBackground` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessCamera` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessMicrophone` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessAccountInfo` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessLocation` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessMotion` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessRadio` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-ConnectedLogger` : `Start` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-ListenerLogger` : `Start` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Microsoft-Windows-Diagnostics-Channel-Logger` : `Start` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting` : `Disabled` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting` : `Disabled` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Siuf\Rules` : `NumberOfSIUFInPeriod` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Siuf\Rules` : `PeriodInNanoSeconds` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `DoNotShowFeedbackNotifications` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-338389Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-310093Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `EnableActivityFeed` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `PublishUserActivities` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `UploadUserActivities` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `AllowClipboardHistory` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `AllowCrossDeviceClipboard` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace` : `AllowWindowsInkWorkspace` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports` : `PreventHandwritingErrorReports` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Input\TIPC` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata` : `PreventDeviceMetadataFromNetwork` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `AllowCortana` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `DisableWebSearch` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `ConnectedSearchUseWeb` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `AllowSearchToUseLocation` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `AllowCloudSearch` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `DisableIndexingEncryptedItems` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `PreventCloudSearchContent` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting` : `Value` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots` : `Value` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WcmSvc\wifinetworkmanager` : `AutoConnectAllowedOEM` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WcmSvc\GroupPolicy` : `fMinimizeConnections` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Biometrics` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableSoftLanding` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `DoNotShowFeedbackNotifications` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `AITEnable` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableInventory` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableUAR` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableScriptedEDP` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `BingSearchEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `CortanaConsent` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization` : `RestrictImplicitTextCollection` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization` : `RestrictImplicitInkCollection` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization\TrackedContacts` : `HCFeedbackOnASEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `NoInternetOpenWith` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `NoOnlineSharing` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot` : `TurnOffWindowsCopilot` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot` : `TurnOffWindowsCopilot` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot` : `DisableAIDataCollection` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `EnableAIShell` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `AllowAITelemetry` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `AllowCommercialDataPipeline` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `EnableAIAnalytics` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsBackup` : `DisableWindowsBackup` = `1` (REG_DWORD) | yes | yes | yes |
| Command | Remove the Steps Recorder feature | yes | yes | yes |
| Command | Remove the Media Player package (Windows 10 only) | yes | yes | yes |
| Command | Remove the Windows Media Player feature | yes | yes | yes |

</details>

## 6. Performance basics (`15-performance.yml`, 31 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl` : `Win32PrioritySeparation` = `38` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications` : `GlobalUserDisabled` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `BackgroundAppGlobalToggle` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `UserPreferencesMask` = `9012038010000000` (REG_BINARY) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop\WindowMetrics` : `MinAnimate` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ListviewShadow` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\DWM` : `EnableAeroPeek` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\DWM` : `AlwaysHibernateThumbnails` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `DragFullWindows` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `FontSmoothing` = `2` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarAnimations` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `IconsOnly` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `MenuShowDelay` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `LowLevelHooksTimeout` = `1000` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `WaitToKillAppTimeout` = `2000` (REG_SZ) | yes | - | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control` : `WaitToKillServiceTimeout` = `2000` (REG_SZ) | yes | - | yes |
| Registry | `HKCU\Control Panel\Desktop` : `HungAppTimeout` = `1000` (REG_SZ) | yes | - | yes |
| Registry | `HKCU\Control Panel\Desktop` : `AutoEndTasks` = `1` (REG_SZ) | yes | - | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\ContentIndex` : `StartupDelay` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Serialize` : `StartupDelayInMSec` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseSpeed` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseThreshold1` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseThreshold2` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `DoubleClickSpeed` = `400` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseHoverTime` = `10` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Keyboard` : `KeyboardDelay` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Keyboard` : `KeyboardSpeed` = `31` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters` : `MouseDataQueueSize` = `16` (REG_DWORD) | yes | - | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters` : `KeyboardDataQueueSize` = `16` (REG_DWORD) | yes | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `GPUThrottling` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\0000` : `RMHdcpKeyglobZero` = `1` (REG_DWORD) | yes | yes | yes |

</details>

## 7. Store and Xbox (`12-store-xbox.yml`, 56 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `WinStore.App` | yes | if Store removed | if Store removed |
| Process | stop `WinStore.App.Host` | yes | if Store removed | if Store removed |
| Process | stop `WSService` | yes | if Store removed | if Store removed |
| Process | stop `InstallAgent` | yes | if Store removed | if Store removed |
| Process | stop `InstallAgentUserSvc` | yes | if Store removed | if Store removed |
| Process | stop `GameBar` | yes | if Store removed | if Store removed |
| Process | stop `GameBarFTServer` | yes | if Store removed | if Store removed |
| Process | stop `XboxGameBarWidgets` | yes | if Store removed | if Store removed |
| Service | `AppXSvc` set to Manual | yes | if Store removed | if Store removed |
| Service | `ClipSVC` set to Manual | yes | if Store removed | if Store removed |
| Service | `InstallService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `WSService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `WalletService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XblAuthManager` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XblGameSave` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XboxGipSvc` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XboxNetApiSvc` set to Disabled | yes | if Store removed | if Store removed |
| Service | `BcastDVRUserService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `TokenBroker` set to Disabled | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.WindowsStore*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.StorePurchaseApp*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.StoreExtensions*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxIdentityProvider*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.Xbox.TCUI*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxGameOverlay*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxGamingOverlay*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxSpeechToTextOverlay*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.Xbox*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `*Microsoft.GamingApp*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `*Microsoft.XboxApp*` (family) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `UseNexusForGameBarEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `AutoGameModeEnabled` = `0` (REG_DWORD) | yes | - | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `AutoGameModeDeclaredAllowed` = `0` (REG_DWORD) | yes | - | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `ShowStartupPanel` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR` : `EnableGameDVR` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_AllowGameDVR` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `AppCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `HistoricalCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `AudioCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `CursorCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR` : `AllowGameDVR` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR` : `AppCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `RemoveWindowsStore` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `DisableStoreApps` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `AutoDownload` = `2` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `DisableOSUpgrade` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `DisableStoreContextSearch` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `AllowStoreToRunInBackground` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `EnableAutoStoreUpdates` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\InstallService\SmartRetry` | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\WS\WSRefreshBannedAppsListTask` | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\WS\WSTask` | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\WCM\WiFiTask` | yes | if Store removed | if Store removed |
| Command | Disable the Xbox game save tasks | yes | if Store removed | if Store removed |
| Command | Delete Store and Xbox program and data folders | yes | if Store removed | if Store removed |

</details>

## 8. Defender (`13-defender.yml`, 55 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `NisSrv` | yes | if Defender removed | if Defender removed |
| Process | stop `SecurityHealthHost` | yes | if Defender removed | if Defender removed |
| Process | stop `SecurityHealthService` | yes | if Defender removed | if Defender removed |
| Process | stop `SecurityHealthSystray` | yes | if Defender removed | if Defender removed |
| Process | stop `MsMpEng` | yes | if Defender removed | if Defender removed |
| Process | stop `smartscreen` | yes | if Defender removed | if Defender removed |
| Service | `WinDefend` removed | yes | if Defender removed | if Defender removed |
| Service | `Sense` removed | yes | if Defender removed | if Defender removed |
| Service | `WdNisSvc` removed | yes | if Defender removed | if Defender removed |
| Service | `SecurityHealthService` removed | yes | if Defender removed | if Defender removed |
| Service | `SgrmBroker` removed | yes | if Defender removed | if Defender removed |
| Service | `SgrmAgent` removed | yes | if Defender removed | if Defender removed |
| Service | `MsSecCore` removed | yes | if Defender removed | if Defender removed |
| Service | `webthreatdefusersvc` removed | yes | if Defender removed | if Defender removed |
| Service | `webthreatdefsvc` removed | yes | if Defender removed | if Defender removed |
| Service | `MDCoreSvc` removed | yes | if Defender removed | if Defender removed |
| Service | `WdFilter` removed | yes | if Defender removed | if Defender removed |
| Service | `WdBoot` removed | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Cleanup` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Verification` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender` : `DisableAntiSpyware` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection` : `DisableBehaviorMonitoring` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection` : `DisableScanOnRealtimeEnable` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Microsoft Antimalware\Real-Time Protection` : `DisableOnAccessProtection` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Microsoft Antimalware\Real-Time Protection` : `DisableScanOnRealtimeEnable` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender` : `PUAProtection` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `SmartScreenEnabled` = `Off` (REG_SZ) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\Software\Policies\Microsoft\System` : `EnableSmartScreen` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\Software\Policies\Microsoft\Windows Defender\SmartScreen` : `EnableSmartScreen` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost` : `EnableWebContentEvaluation` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Edge` : `SmartScreenEnabled` = `0` (REG_SZ) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CI\Config` : `VulnerableDriverBlocklistEnable` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CI\Policy` : `VerifiedAndReputablePolicyState` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger` : `Start` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger` : `Start` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\*\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\Drive\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\Directory\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry | delete value `SecurityHealth` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\Components` : `ServiceEnabled` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows Defender\Spynet` : `SubmitSamplesConsent` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows Defender\Spynet` : `SpyNetReporting` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| App | remove packages matching `*SecHealthUI*` (family) | yes | if Defender removed | if Defender removed |
| App | remove packages matching `Microsoft.Windows.Apprep.ChxApp*` (family) | yes | if Defender removed | if Defender removed |
| Command | Disable the Defender definitions feature (DISM) | yes | if Defender removed | if Defender removed |
| Command | Delete Windows Security program files and a Defender network driver | yes | if Defender removed | if Defender removed |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.SecHealthUI_cw5n1h2txyewy` | yes | if Defender removed | if Defender removed |
| Command | Turn off early-launch anti-malware drivers (boot setting) | yes | - | - |
| Command | Delete Defender driver files | yes | - | - |
| Command | Delete Defender program and data folders | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel` : `DisableExceptionChainValidation` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel` : `DisableControlFlowGuardXfg` = `1` (REG_DWORD) | yes | - | - |

</details>

## 9. Latency stack (`23-tuned.yml`, 76 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Remove the forced platform clock boot setting | yes | yes | - |
| Command | Set data execution prevention to opt-in | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel` : `GlobalTimerResolutionRequests` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `SystemResponsiveness` = `10` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `NetworkThrottlingIndex` = `4294967295` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `NoLazyMode` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `LazyModeTimeout` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `GPU Priority` = `8` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `Priority` = `6` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `Scheduling Category` = `High` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `SFIO Priority` = `High` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control` : `SvcHostSplitThresholdInKB` = `4294967295` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `DisablePagingExecutive` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `LargeSystemCache` = `0` (REG_DWORD) | yes | yes | - |
| Registry | delete value `DisablePageCombining` in `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` | yes | yes | - |
| Command | Turn on memory page combining | - | yes | - |
| Command | Power plan: minimum processor state 5% | yes | yes | - |
| Command | Power plan: maximum processor state 100% | yes | yes | - |
| Command | Power plan: keep all CPU cores unparked | yes | yes | - |
| Command | Apply the power plan | yes | yes | - |
| Command | Power plan: PCIe link power saving off | yes | yes | - |
| Command | Apply the power plan | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `PowerThrottlingOff` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling` : `PowerThrottlingOff` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `EnergyEstimationEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `EventProcessorEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `MSDisabled` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `ThermalTelemetryVerbosity` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `HiberbootEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `CsEnabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `PlatformAoAcOverride` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `AoAcRemotableEnable` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `AwayModeEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\USB` : `SelectiveSuspendEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\pci\Parameters` : `ASPMOverride` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\storahci\Parameters\Device` : `HIPM` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\storahci\Parameters\Device` : `DIPM` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\nvme\Parameters\Device` : `EnableAPST` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters\Device` : `IdlePowerMode` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters\Device` : `DisableDSTThrottle` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Storage` : `StorageD3InModernStandby` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\spaceport\Parameters` : `IoLatencyCap` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\rdyboost\Parameters` : `StopPolling` = `1` (REG_DWORD) | yes | yes | - |
| Command | Desktops only: never sleep, never turn off the screen, no lid action | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers` : `TdrDelay` = `10` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers` : `TdrLevel` = `3` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers` : `HwSchMode` = `2` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\fontdrvhost.exe\PerfOptions` : `CpuPriorityClass` = `3` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\ctfmon.exe\PerfOptions` : `CpuPriorityClass` = `3` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\sihost.exe\PerfOptions` : `CpuPriorityClass` = `3` (REG_DWORD) | yes | yes | - |
| Command | Turn off network adapter interrupt moderation | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard` : `EnableVirtualizationBasedSecurity` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard` : `HyperVVirtualizationBasedSecurityOptout` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard` : `RequirePlatformSecurityFeatures` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\CredentialGuard` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\SystemGuard` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\KernelShadowStacks` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Lsa` : `LsaCfgFlags` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard` : `EnableVirtualizationBasedSecurity` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard\Scenarios\CredentialGuard` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Service | `CDPSvc` set to Disabled | yes | yes | - |
| Service | `CDPUserSvc` set to Disabled | yes | yes | - |
| Service | `RasMan` set to Disabled | yes | yes | - |
| Service | `SstpSvc` set to Disabled | yes | yes | - |
| Service | `LanmanServer` set to Disabled | yes | yes | - |
| Service | `DusmSvc` set to Disabled | yes | yes | - |
| Service | `Ndu` set to Disabled | yes | yes | - |
| Service | `InventorySvc` set to Disabled | yes | yes | - |
| Service | `whesvc` set to Disabled | yes | yes | - |
| Service | `WSAIFabricSvc` set to Disabled | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\AggregatorHost.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsRunInBackground` = `2` (REG_DWORD) | if Search unticked | if Search unticked | - |
| Registry | `HKLM\SOFTWARE\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Gaming.GameBar.PresenceServer.Internal.PresenceWriter` : `ActivationType` = `0` (REG_DWORD) | yes | if Store removed | - |

</details>

## 10. Tiny layer (`20-tiny.yml`, 39 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Turn off the hypervisor at boot | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `FeatureSettingsOverride` = `3` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `FeatureSettingsOverrideMask` = `3` (REG_DWORD) | yes | - | - |
| Service | `SysMain` set to Disabled | yes | - | - |
| Command | Turn off hibernation | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `HibernateEnabledDefault` = `0` (REG_DWORD) | yes | - | - |
| Command | Remove the paging file and crash dumps | yes | - | - |
| Command | Disable the recovery environment | yes | - | - |
| Command | Delete recovery environment files | yes | - | - |
| Command | Turn off automatic recovery at boot | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `DisableSR` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `RPSessionInterval` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore` : `DisableConfig` = `1` (REG_DWORD) | yes | - | - |
| Command | Remove WordPad, IE mode and PowerShell ISE | yes | - | - |
| Command | Clean the component store (DISM) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization` : `DODownloadMode` = `0` (REG_DWORD) | yes | - | - |
| Service | `DoSvc` set to Disabled | yes | - | - |
| Service | `WaaSMedicSvc` set to Disabled | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\StorageSense` : `AllowStorageSenseGlobal` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Maintenance` : `NoAutomaticMaintenance` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters` : `MouseDataQueueSize` = `21` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters` : `KeyboardDataQueueSize` = `21` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters` : `ThreadPriority` = `31` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_FSEBehaviorMode` = `2` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_HonorUserFSEBehaviorMode` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_FSEBehavior` = `2` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_DXGIHonorFSEWindowsCompatible` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_EFSEFeatureFlags` = `0` (REG_DWORD) | yes | - | - |
| Task | delete `\Microsoft\Windows\Defrag\ScheduledDefrag` | yes | - | - |
| Task | delete `\Microsoft\Windows\DiskFootprint\Diagnostics` | yes | - | - |
| Task | delete `\Microsoft\Windows\Autochk\Proxy` | yes | - | - |
| Task | delete `\Microsoft\Windows\Sysmain\HybridDriveCachePrepopulate` | yes | - | - |
| Task | delete `\Microsoft\Windows\Sysmain\ResPriStaticDbSync` | yes | - | - |
| Task | delete `\Microsoft\Windows\Sysmain\WsSwapAssessmentTask` | yes | - | - |
| Task | delete `\Microsoft\Windows\Windows Error Reporting\QueueReporting` | yes | - | - |
| Task | delete `\Microsoft\Windows\Application Experience\PcaPatchDbTask` | yes | - | - |
| Task | delete `\Microsoft\Windows\Application Experience\StartupAppTask` | yes | - | - |
| App | remove packages matching `*Microsoft.Windows.AugLoop.CBS*` (family) | if Search unticked | - | - |
| App | remove packages matching `*Global.ExperienceExtensions*` (app) | if Search unticked | - | - |

</details>

## 11. Lite layer (`21-light.yml`, 26 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Block the old Help window program | - | yes | - |
| Service | `VSS` set to Disabled | - | yes | - |
| Service | `W32Time` set to Automatic | - | yes | - |
| Service | `defragsvc` set to Manual | - | yes | - |
| Service | `WbioSrvc` set to Manual | - | yes | - |
| Service | `WaaSMedicSvc` set to Manual | - | yes | - |
| Service | `DisplayEnhancementService` set to Manual | - | yes | - |
| Service | `SharedAccess` set to Manual | - | yes | - |
| Service | `P9RdrService` set to Manual | - | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem` : `LongPathsEnabled` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `DisableSR` = `1` (REG_DWORD) | - | yes | - |
| Command | Turn off hibernation | - | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `HistoricalCaptureEnabled` = `0` (REG_DWORD) | - | if Store kept | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `NoAutoUpdate` = `0` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `AUOptions` = `2` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `NoAutoRebootWithLoggedOnUsers` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `AUPowerManagement` = `0` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferFeatureUpdates` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferFeatureUpdatesPeriodInDays` = `365` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferQualityUpdates` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferQualityUpdatesPeriodInDays` = `7` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `BranchReadinessLevel` = `20` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `ExcludeWUDriversInQualityUpdate` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl` : `CrashDumpEnabled` = `7` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl` : `AutoReboot` = `0` (REG_DWORD) | - | yes | - |
| Command | Show all boot failures | - | yes | - |

</details>

## 12. Standard layer (`22-standard.yml`, 24 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Block the old Help window program | - | - | yes |
| Service | `VSS` set to Manual | - | - | yes |
| Service | `W32Time` set to Automatic | - | - | yes |
| Service | `defragsvc` set to Manual | - | - | yes |
| Service | `WbioSrvc` set to Manual | - | - | yes |
| Service | `WaaSMedicSvc` set to Manual | - | - | yes |
| Service | `DPS` set to Automatic | - | - | yes |
| Service | `wmiApSrv` set to Manual | - | - | yes |
| Service | `EventSystem` set to Manual | - | - | yes |
| Service | `SysMain` set to Automatic | - | - | yes |
| Service | `Themes` set to Automatic | - | - | yes |
| Service | `FontCache` set to Manual | - | - | yes |
| Service | `AppIDSvc` set to Manual | - | - | yes |
| Service | `ShellHWDetection` set to Automatic | - | - | yes |
| Service | `LicenseManager` set to Manual | - | - | yes |
| Service | `VaultSvc` set to Manual | - | - | yes |
| Service | `NVDisplay.ContainerLocalSystem` set to Automatic | - | - | yes |
| Service | `DisplayEnhancementService` set to Manual | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `EnableLUA` = `1` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `ConsentPromptBehaviorAdmin` = `5` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `PromptOnSecureDesktop` = `1` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `DisableSR` = `0` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl` : `CrashDumpEnabled` = `7` (REG_DWORD) | - | - | yes |
| Command | Show all boot failures | - | - | yes |

</details>

## 13. Anti-cheat support (`25-anticheat.yml`, 1 action)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Run Restore-AntiCheat.ps1 | - | if Defender kept | if Defender kept |

</details>

## 14. Optional hardware (`30-toggles.yml`, 82 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Service | `BluetoothUserService` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthAvctpSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthEnum` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthHFEnum` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthLEEnum` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthA2dp` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BTHMODEM` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `Microsoft_Bluetooth_AvrcpTransport` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `Microsoft_Bluetooth_AvctpTransport` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `RFCOMM` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `bthserv` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BTAGService` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BluetoothAudioSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthMini` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthRadUsb` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `RmSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `DevicesFlowUserSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `Spooler` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `printworkflowusersvc` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `stisvc` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `PrintNotify` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `usbprint` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `PrintScanBrokerService` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `PrintDeviceConfigurationService` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `LPTEnum` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `Parallel` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `McpManagementService` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `DsmSvc` set to Disabled | if Printing unticked and Bluetooth unticked | if Printing unticked and Bluetooth unticked | - |
| Service | `WSearch` set to Disabled | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Microsoft.BingSearch*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Microsoft.Windows.Search*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.Search*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Cortana*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*AI.*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*AIChat*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*CortanaUI*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MiniSearchUI*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*FESearchUI*` (app) | if Search unticked | if Search unticked | - |
| App | clear the cache of `*Windows.Search*` | if Search unticked | if Search unticked | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SearchHost.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) (Windows 11 only) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.UndockedDevKit*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.AccountsService*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.RulesEngine*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.TwinSxS*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.DesktopSpotlight*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.IrisService*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.SpeechRuntime*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Windows.CBSPreview*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Microsoft.AsyncTextService*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*CortanaUIFullTrustApp*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*CopilotNudges*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*FamilyValueProp*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*PackageMetadata*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.AppListBackup*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.DesktopStickerEditor*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.DesktopVisual*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.LiveCaptionsDesktop*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*LogonWebHost*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*VisualAssist*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.FeatureDiscoverability*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.MicrosoftGraphRecentItemsManager*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.PersonaCardManager*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.RulesEngine*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.WindowsMigration*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.SpeechRecognizerExtension*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.TwinSxS*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.SpeechSynthesizerExtension*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.WindowsPeopleExperience*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.WsxPackManager*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.BackupBanner*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.VoiceAccessHost*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.VoiceAccessPlugin*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*CrossDeviceResumeApp*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.DragTray*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.LockCanvas*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.WidgetDataModel*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.WidgetPicker*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.WidgetViewUWP*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.WidgetViewWinUI3*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Global.wsw*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.Client.CoreAI*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*DesktopStickerEditorCentennial*` (app) | if Search unticked | if Search unticked | - |

</details>

## 15. Keep Windows Search working (`31-search.yml`, 20 actions)

Runs only when Search is ticked, and always on Standard.

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Project Atom` : `KeepSearch` = `1` (REG_DWORD), read by `17-edge` | if Search ticked | if Search ticked | yes |
| Service | `WSearch` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `UserDataSvc` set to Manual | if Search ticked | if Search ticked | yes |
| Service | `UnistoreSvc` set to Manual | if Search ticked | if Search ticked | yes |
| Service | `PimIndexMaintenanceSvc` set to Manual | if Search ticked | if Search ticked | yes |
| Service | `CDPSvc` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `CDPUserSvc` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `WpnService` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `WpnUserService` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `TokenBroker` set to Manual | if Search ticked | if Search ticked | yes |
| Registry | delete value `Debugger` in `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SearchHost.exe` | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications` : `GlobalUserDisabled` = `0` (REG_DWORD) | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `BackgroundAppGlobalToggle` = `1` (REG_DWORD) | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Policies\Microsoft\Windows\Explorer` : `DisableSearchBoxSuggestions` = `1` (REG_DWORD) | if Search ticked | if Search ticked | yes |
| Command | Windows 10: restore missing web engine helpers (`MicrosoftEdgeCP`, `SH`, `BCHost`) with `sfc /scanfile` | if Search ticked | if Search ticked | yes |
| Command | Register the Windows shell packages search needs again, if missing or after an earlier install | if Search ticked | if Search ticked | yes |
| Process | stop `SearchApp` | if Search ticked | if Search ticked | yes |
| Process | stop `SearchHost` | if Search ticked | if Search ticked | yes |
| App | clear the cache of `*Microsoft.Windows.Search*` | if Search ticked | if Search ticked | yes |
| App | clear the cache of `*MicrosoftWindows.Client.CBS*` | if Search ticked | if Search ticked | yes |

</details>

## 16. Interface (`16-ui.yml`, 52 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `SearchboxTaskbarMode` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `SearchboxTaskbarMode` = `1` (REG_DWORD) | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowTaskViewButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowCopilotButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarMn` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarDa` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarSmallIcons` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarSi` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarGlomLevel` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `MMTaskbarGlomLevel` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowSyncProviderNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Start_TrackProgs` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Policies\Microsoft\Windows\Explorer` : `HidePeopleBar` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `HideSCAMeetNow` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `HideSCAMeetNow` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Chat` : `ChatIcon` = `3` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds` : `EnableFeeds` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Feeds` : `ShellFeedsTaskbarViewMode` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Dsh` : `AllowNewsAndInterests` = `0` (REG_DWORD) | yes | yes | yes |
| Command | Clear taskbar pins, jump lists and recent items | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowFrequent` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `EnableAutoTray` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `EnableBalloonTips` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `DisallowShaking` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowRunAsDifferentUserInStart` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `LaunchTO` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideMergeConflicts` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowCloudIconInNavigationPane` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `NavPaneShowAllFolders` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPath` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPathAddress` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `Max Cached Icons` = `4096` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications` : `ToastEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications` : `NoCloudApplicationNotification` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `AppsUseLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `SystemUsesLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `TransparencyEffects` = `0` (REG_DWORD) | yes | yes | yes |
| Registry key | create `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` | yes | yes | yes |
| Registry | `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` : `(Default)` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel` : `{645FF040-5081-101B-9F08-00AA002F954E}` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Hidden` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideFileExt` = `0` (REG_DWORD) | yes | yes | yes |
| Process | stop `explorer` | yes | yes | yes |
| Command | Restart Explorer | yes | yes | yes |
| Command | Remove some Start menu folders | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `IsBatteryPercentageEnabled` = `1` (REG_DWORD) | yes | yes | yes |
| Command | Show battery percentage for every user | yes | yes | yes |
| Command | Delete Terminal shortcuts | yes | yes | yes |
| Command | Keep a Windows PowerShell shortcut | yes | yes | yes |

</details>

## 17. Edge removal (`17-edge.yml`, 64 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `msedge` | yes | yes | yes |
| Process | stop `msedgewebview2` | yes | yes | yes |
| Process | stop `MicrosoftEdge*` | yes | yes | yes |
| Process | stop `MicrosoftEdgeUpdate` | yes | yes | yes |
| Process | stop `MicrosoftEdgeElevationService` | yes | yes | yes |
| Process | stop `edge_core` | yes | yes | yes |
| Process | stop `msedgeupdater` | yes | yes | yes |
| Process | stop `MicrosoftEdgeUpdateCom` | yes | yes | yes |
| Service | `edgeupdate` removed | yes | yes | yes |
| Service | `edgeupdatem` removed | yes | yes | yes |
| Service | `MicrosoftEdgeElevationService` removed | yes | yes | yes |
| Service | `MicrosoftEdgeUpdateService` removed | yes | yes | yes |
| Command | Run the Edge updater uninstall | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Stable*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdgeDevToolsClient*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.Edge*` (family) | yes | yes | yes |
| App | remove packages matching `MicrosoftEdge*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Beta*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Canary*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdgeDev*` (family) | yes | yes | yes |
| Command | Delete Edge files, shortcuts and folders | yes | yes | yes |
| Command | Take ownership and delete remaining Edge folders | yes | yes | yes |
| Command | Windows 11: keep WebView2 for search; install Microsoft's standalone runtime if it is missing, then delete its updater | if Search ticked | if Search ticked | yes |
| Task | delete `\Microsoft\EdgeUpdate\MicrosoftEdgeUpdateTaskMachineCore` | yes | yes | yes |
| Task | delete `\Microsoft\EdgeUpdate\MicrosoftEdgeUpdateTaskMachineUA` | yes | yes | yes |
| Command | Remove Edge update tasks | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge Update` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Edge` | yes | yes | yes |
| Registry key | delete `HKCR\MSEdgePDF` | yes | yes | yes |
| Registry key | delete `HKCR\MSEdgeMHT` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Clients\StartMenuInternet\Microsoft Edge` | yes | yes | yes |
| Registry | delete value `Microsoft Edge` in `HKLM\SOFTWARE\RegisteredApplications` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\msedge.exe` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\msedgewebview2.exe` | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate` : `InstallDefault` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate` : `UpdateDefault` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate` : `CreateDesktopShortcutDefault` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\EdgeUpdate` : `DoNotUpdateToEdgeWithChromium` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | delete value `NoRemove` in `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry | delete value `NoModify` in `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry | delete value `NoRepair` in `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdateDev` : `AllowUninstall` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedge` | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgebeta` | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgecanary` | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgewebview` | yes | yes | yes |
| Command | Delete Edge update tasks | yes | yes | yes |
| Command | Remove remaining Edge tasks | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Classes\microsoft-edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Classes\MSEdgeHTM` | yes | yes | yes |
| Registry key | delete `HKCR\microsoft-edge` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdgeDevToolsClient_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Stable_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Beta_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Canary_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Dev_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdgeDevToolsClient_8wekyb3d8bbwe` | yes | yes | yes |
| Command | Create a placeholder Edge file that blocks re-registration | yes | yes | yes |
| Command | Delete Edge task files | yes | yes | yes |
| Command | Deny access to Edge folders so they are not recreated | yes | yes | yes |
| Command | Add Edge, delivery and telemetry hosts to the hosts file | yes | yes | yes |

</details>

## 18. Windows Update removal (`18-updates.yml`, 42 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `NoAutoUpdate` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `UseWUServer` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `WUServer` = `http://127.0.0.1` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `WUStatusServer` = `http://127.0.0.1` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `UpdateServiceUrlAlternate` = `http://127.0.0.1` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DoNotConnectToWindowsUpdateInternetLocations` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DisableWindowsUpdateAccess` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `SetDisableUXWUAccess` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `ExcludeWUDriversInQualityUpdate` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching` : `SearchOrderConfig` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `SettingsPageVisibility` = `hide:windowsupdate` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update` : `AUOptions` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update` : `NoAutoUpdate` = `1` (REG_DWORD) | yes | - | - |
| Service | `wuauserv` set to Disabled | yes | - | - |
| Service | `UsoSvc` set to Disabled | yes | - | - |
| Service | `WaaSMedicSvc` set to Disabled | yes | - | - |
| Service | `uhssvc` set to Disabled | yes | - | - |
| Service | `sedsvc` set to Disabled | yes | - | - |
| Service | `wuauserv` removed | yes | - | - |
| Service | `UsoSvc` removed | yes | - | - |
| Service | `WaaSMedicSvc` removed | yes | - | - |
| Service | `uhssvc` removed | yes | - | - |
| Service | `sedsvc` removed | yes | - | - |
| Service | `BITS` set to Manual | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\WindowsUpdate` | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\UpdateOrchestrator` | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\WaaSMedic` | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\rempl` | yes | - | - |
| Command | Delete protected update tasks and the update health tools | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\UsoClient.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MoUsoCoreWorker.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\usocoreworker.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\wuauclt.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\WaaSMedicAgent.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SIHClient.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\upfc.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotification.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotificationUx.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotifyIcon.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MoNotificationUx.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\Windows10UpgraderApp.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\UpdateAssistant.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |

</details>

## 19. Wallpaper (`19-wallpaper.yml`, 10 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Reset permissions of the default theme | yes | yes | yes |
| Command | Run WALLPAPER-APPLY.ps1 | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableSpotlightCollectionOnDesktop` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenOverlayEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-338387Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353694Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353696Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-310093Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SystemPaneSuggestionsEnabled` = `0` (REG_DWORD) | yes | yes | yes |

</details>

## 20. Component trim (`24-shrink.yml`, 1 action)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Delete stored copies of removed apps and update backups | yes | - | - |

</details>

## 21. Network and system (`40-networking.yml`, 95 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `Tcp1323Opts` = `3` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `DefaultTTL` = `128` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `TcpMaxDupAcks` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `SackOpts` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `TcpTimedWaitDelay` = `30` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `MaxUserPort` = `65534` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `TcpNumConnections` = `16777214` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnablePMTUDiscovery` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnablePMTUBHDetect` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableDca` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableTCPA` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableWsd` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `MaxFreeTcbs` = `65536` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `MaxHashTableSize` = `65536` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `GlobalMaxTcpWindowSize` = `65535` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `SynAttackProtect` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableICMPRedirects` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableDeadGWDetect` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `KeepAliveTime` = `300000` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `PerformRouterDiscovery` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableMulticastForwarding` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableForcedIgmpRegistration` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\NetBT\Parameters` : `NodeType` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient` : `EnableMulticast` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `IRPStackSize` = `32` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `SizReqBuf` = `16384` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `Size` = `3` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `EnableOplocks` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters` : `DisableBandwidthThrottling` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters` : `DisableLargeMtu` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mrxsmb\Parameters` : `DisableBandwidthThrottling` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mrxsmb10\Parameters` : `DisableBandwidthThrottling` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\afdx\Parameters` : `*RSSQueueCount` = `4` (REG_DWORD) | yes | yes | yes |
| Command | TCP: chimney offload off | yes | yes | yes |
| Command | TCP: direct cache access on | yes | yes | yes |
| Command | TCP: NetDMA on | yes | yes | yes |
| Command | TCP: timestamps off | yes | yes | yes |
| Command | TCP: receive side scaling on | yes | yes | yes |
| Command | Turn off adapter power saving and coalescing features | yes | yes | yes |
| Command | TCP: non-SACK round trip resiliency off | yes | yes | yes |
| Command | TCP: two SYN retransmissions | yes | yes | yes |
| Command | TCP: CTCP congestion control (Internet) | yes | yes | yes |
| Command | TCP: CTCP congestion control (custom) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `DisableSMB1` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `DisableSMBPerf` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `EnableStrictVerify` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `AutoShareServer` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `AutoShareWks` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control` : `WaitToKillServiceTimeout` = `2000` (REG_SZ) | yes | - | yes |
| Registry | `HKCU\Control Panel\Desktop` : `WaitToKillAppTimeout` = `2000` (REG_SZ) | yes | - | yes |
| Registry | `HKCU\Control Panel\Desktop` : `HungAppTimeout` = `1000` (REG_SZ) | yes | - | yes |
| Registry | `HKCU\Control Panel\Desktop` : `AutoEndTasks` = `1` (REG_SZ) | yes | - | yes |
| Registry | `HKCU\Control Panel\Desktop` : `MenuShowDelay` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `LowLevelHooksTimeout` = `1000` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\ContentIndex` : `StartupDelay` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Serialize` : `StartupDelayInMSec` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `DisableStatusMessages` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `VerboseStatus` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\PersonalizationCSP` : `DesktopImagePath` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon` : `EnableQuickReboot` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon` : `PowerdownAfterShutdown` = `1` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `ShutdownWithoutLogon` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideFileExt` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Hidden` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `LaunchTO` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowTaskViewButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowCopilotButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarMn` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarDa` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowSyncProviderNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Start_TrackProgs` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ListviewShadow` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarAnimations` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `IconsOnly` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `EnableBalloonTips` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `DisallowShaking` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` : `ShowFrequent` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` : `EnableAutoTray` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` : `ShowRunAsDifferentUserInStart` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideMergeConflicts` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowCloudIconInNavigationPane` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `NavPaneShowAllFolders` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPath` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPathAddress` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications` : `ToastEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications` : `NoCloudApplicationNotification` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowSyncProviderNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `AppsUseLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `SystemUsesLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `TransparencyEffects` = `0` (REG_DWORD) | yes | yes | yes |
| Registry key | create `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` | yes | yes | yes |
| Registry | `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` : `(Default)` = (empty) (REG_SZ) | yes | yes | yes |

</details>

## 22. Gaming buffers (`41-gaming.yml`, 4 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `DefaultReceiveWindow` = `16384` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `DefaultSendWindow` = `16384` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `FastCopyReceiveThreshold` = `1024` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `FastSendDatagramThreshold` = `1024` (REG_DWORD) | yes | yes | yes |

</details>

## 23. Timer (`42-timer.yml`, 7 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Create C:\Windows\Atom | yes | yes | - |
| Command | Copy SetTimerResolution.exe | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `Enabled` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `RequestedUnits` = `5000` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `RequestedMilliseconds` = `0.5` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `Mechanism` = `SetTimerResolution.exe --resolution 5000 --no-console (SYSTEM logon task)` (REG_SZ) | yes | yes | - |
| Command | Register and start the 0.5 ms timer task with a CPU safety check | yes | yes | - |

</details>

## 24. Browser (`50-browser.yml`, 6 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Install Brave | if Brave chosen | if Brave chosen | if Brave chosen |
| Command | Install Firefox | if Firefox chosen | if Firefox chosen | if Firefox chosen |
| Command | Install Chrome | if Chrome chosen | if Chrome chosen | if Chrome chosen |
| Registry | `HKLM\SOFTWARE\Project Atom` : `Browser` = `brave` (REG_SZ) | if Brave chosen | if Brave chosen | if Brave chosen |
| Registry | `HKLM\SOFTWARE\Project Atom` : `Browser` = `firefox` (REG_SZ) | if Firefox chosen | if Firefox chosen | if Firefox chosen |
| Registry | `HKLM\SOFTWARE\Project Atom` : `Browser` = `chrome` (REG_SZ) | if Chrome chosen | if Chrome chosen | if Chrome chosen |

</details>

## 25. Toolkit (`60-postinstall.yml`, 1 action)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Copy the toolkit to the Desktop | yes | yes | yes |

</details>

## 26. Compression (`72-compact.yml`, 5 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Compress Windows system files (CompactOS) | yes | yes | - |
| Command | LZX compress the Windows folder | yes | - | - |
| Command | LZX compress Program Files | yes | - | - |
| Command | LZX compress Program Files (x86) | yes | - | - |
| Command | LZX compress ProgramData | yes | - | - |

</details>

## 27. Final stage (`70-final.yml`, 42 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Clean and reset the component store (DISM) | yes | yes | - |
| Command | Run CLEANUP.ps1 | yes | yes | yes |
| Command | Run CLEANUP.ps1 with the full cleanup switches | yes | - | - |
| Service | `wuauserv` set to Manual | - | - | yes |
| Service | `BITS` set to Manual | - | - | yes |
| Service | `CryptSvc` set to Automatic | - | - | yes |
| Service | `msiserver` set to Manual | - | - | yes |
| Service | `UsoSvc` set to Automatic | - | - | yes |
| Service | `WaaSMedicSvc` set to Manual | - | - | yes |
| Service | `TrustedInstaller` set to Manual | - | - | yes |
| Service | `AppXSvc` set to Manual | - | - | yes |
| Service | `ClipSVC` set to Manual | - | - | yes |
| Service | `StateRepository` set to Automatic | - | - | yes |
| Service | `TokenBroker` set to Manual | - | - | yes |
| Service | `InstallService` set to Manual | - | - | yes |
| Registry | delete value `NoAutoUpdate` in `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` | - | - | yes |
| Registry | delete value `AUOptions` in `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` | - | - | yes |
| Registry | delete value `DisableWindowsUpdateAccess` in `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` | - | - | yes |
| Command | Enable update scan tasks | - | - | yes |
| Command | Reset Windows Update folders and restart its services | - | - | yes |
| Command | Delete temporary files, prefetch, logs and dumps | yes | yes | yes |
| Command | Disable diagnostic and customer experience tasks | yes | yes | yes |
| Command | Disable update tasks | yes | - | - |
| Command | Disable tasks in telemetry, error reporting and similar folders | yes | yes | yes |
| Command | Disable the Xbox game save tasks | yes | yes | yes |
| Command | Disable all Windows Update tasks | yes | - | - |
| Command | Opt out of .NET telemetry | yes | yes | yes |
| Command | Opt out of PowerShell telemetry | yes | yes | yes |
| Command | Refresh group policy | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe` : `BlockedOobeUpdaters` = `["MS_Outlook","MS_Copilot","MS_CopilotUpdate","MS_WindowsCopilot","MS_WindowsAIX","MS_WindowsPhoton","MS_DevHome"]` (REG_SZ) | yes | yes | - |
| Command | Delete the app update scheduler task | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation` : `Manufacturer` = `Project Atom` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation` : `Model` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation` : `SupportURL` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion` : `RegisteredOwner` = `Project Atom` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion` : `RegisteredOrganization` = (empty) (REG_SZ) | yes | yes | yes |
| Command | Rename drive C: to Project Atom | yes | yes | yes |
| Command | Re-register winget if missing | yes | yes | yes |
| Command | Delete broken, Terminal and Edge shortcuts | yes | yes | yes |
| Service | `SysMain` set to Disabled | yes | - | - |
| Command | Write C:\AtomOS-Report.txt | yes | yes | yes |
| Command | Restart Explorer | yes | yes | yes |

</details>
