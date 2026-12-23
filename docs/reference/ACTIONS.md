# Atom Playbook: every action

Applies to version `0.1.2`.

## 1. How to read the tables

The tables list 994 actions from `main.yml` and 25 task files, in the order they run. Progress messages and task calls are not listed.

| Cell | Meaning |
| --- | --- |
| yes | Always runs for that profile |
| - | Never runs for that profile |
| if ... | Depends on your wizard choices |

What each script does: [02 §4](../02_ARCHITECTURE_AND_CORE.md#4-execution-pipeline).

This page is written by `tools\make-reference.js`. Change the task files, not this page.

## 2. `main.yml` (28 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `Save-State.ps1 -Step Info` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\profile-tiny` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\profile-light` = `1` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\profile-standard` = `1` | - | - | yes |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\keep-bluetooth` = `1` | if Bluetooth ticked | if Bluetooth ticked | if Bluetooth ticked |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\keep-printing` = `1` | if Printing ticked | if Printing ticked | if Printing ticked |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\keep-search` = `1` | if Search ticked | if Search ticked | if Search ticked |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\store-xbox-keep` = `1` | if Store kept | if Store kept | if Store kept |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\store-xbox-remove` = `1` | if Store removed | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\defender-keep` = `1` | if Defender kept | if Defender kept | if Defender kept |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\defender-disable` = `1` | if Defender removed | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\browser-brave` = `1` | if Brave chosen | if Brave chosen | if Brave chosen |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\browser-firefox` = `1` | if Firefox chosen | if Firefox chosen | if Firefox chosen |
| Registry | `HKLM\SOFTWARE\Project Atom\Options\browser-chrome` = `1` | if Chrome chosen | if Chrome chosen | if Chrome chosen |
| Script | `Save-State.ps1 -Step Backup` | yes | yes | yes |
| Script | `Save-State.ps1 -Step RestorePoint` | - | - | yes |
| Script | `Restore-Defaults.ps1` | yes | yes | yes |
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

## 3. `10-services.yml` (94 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Service | `DiagTrack` set to Disabled | yes | yes | yes |
| Service | `dmwappushservice` set to Disabled | yes | yes | yes |
| Service | `RetailDemo` set to Disabled | yes | yes | yes |
| Service | `WpnService` set to Disabled | yes | yes | - |
| Service | `WpnUserService` set to Disabled (build >=22000) | yes | yes | - |
| Service | `DPS` set to Disabled | yes | yes | - |
| Service | `PcaSvc` set to Disabled | yes | yes | - |
| Service | `OneSyncSvc` set to Disabled | yes | yes | - |
| Service | `UserDataSvc` set to Disabled | yes | yes | - |
| Service | `UnistoreSvc` set to Disabled | yes | yes | - |
| Service | `PimIndexMaintenanceSvc` set to Disabled | yes | yes | - |
| Service | `cbdhsvc` set to Disabled | yes | yes | - |
| Service | `TrkWks` set to Disabled | yes | yes | - |
| Service | `MapsBroker` set to Disabled | yes | yes | - |
| Service | `lmhosts` set to Disabled | yes | yes | - |
| Service | `Themes` set to Manual | yes | - | - |
| Service | `ShellHWDetection` set to Manual | yes | yes | - |
| Service | `FontCache` set to Manual | yes | yes | - |
| Service | `diagnosticshub.standardcollector.service` set to Disabled | yes | - | - |
| Service | `diagsvc` set to Disabled | yes | - | - |
| Service | `WdiServiceHost` set to Disabled | yes | - | - |
| Service | `WdiSystemHost` set to Disabled | yes | - | - |
| Service | `WerSvc` set to Disabled | yes | - | - |
| Service | `wercplsupport` set to Disabled | yes | - | - |
| Service | `pla` set to Disabled | yes | - | - |
| Service | `wmiApSrv` set to Disabled | yes | - | - |
| Service | `Wecsvc` set to Disabled | yes | - | - |
| Service | `TroubleshootingSvc` set to Disabled | yes | - | - |
| Service | `DsSvc` set to Disabled | yes | - | - |
| Service | `cloudidsvc` set to Disabled | yes | - | - |
| Service | `CloudBackupRestoreSvc` set to Disabled | yes | - | - |
| Service | `MessagingService` set to Disabled | yes | - | - |
| Service | `AarSvc` set to Disabled | yes | - | - |
| Service | `VacSvc` set to Disabled | yes | - | - |
| Service | `spectrum` set to Disabled | yes | - | - |
| Service | `SpatialGraphFilter` set to Disabled | yes | - | - |
| Service | `SharedRealitySvc` set to Disabled | yes | - | - |
| Service | `perceptionsimulation` set to Disabled | yes | - | - |
| Service | `MixedRealityOpenXRSvc` set to Disabled | yes | - | - |
| Service | `SensrSvc` set to Disabled | yes | - | - |
| Service | `SensorService` set to Disabled | yes | - | - |
| Service | `SensorDataService` set to Disabled | yes | - | - |
| Service | `lfsvc` set to Disabled | yes | - | - |
| Service | `WPDBusEnum` set to Disabled | yes | - | - |
| Service | `WMPNetworkSvc` set to Disabled | yes | - | - |
| Service | `PhoneSvc` set to Disabled | yes | - | - |
| Service | `SmsRouter` set to Disabled | yes | - | - |
| Service | `SSDPSRV` set to Disabled | yes | - | - |
| Service | `TermService` set to Disabled | yes | - | - |
| Service | `SessionEnv` set to Disabled | yes | - | - |
| Service | `UmRdpService` set to Disabled | yes | - | - |
| Service | `terminpt` set to Disabled | yes | - | - |
| Service | `TsUsbGD` set to Disabled | yes | - | - |
| Service | `icssvc` set to Disabled | yes | - | - |
| Service | `SharedAccess` set to Disabled | yes | - | - |
| Service | `TapiSrv` set to Disabled | yes | - | - |
| Service | `RasAuto` set to Disabled | yes | - | - |
| Service | `RasAcd` set to Disabled | yes | - | - |
| Service | `IpxlatCfgSvc` set to Disabled | yes | - | - |
| Service | `PNRPsvc` set to Disabled | yes | - | - |
| Service | `p2psvc` set to Disabled | yes | - | - |
| Service | `p2pimsvc` set to Disabled | yes | - | - |
| Service | `PeerDistSvc` set to Disabled | yes | - | - |
| Service | `MSiSCSI` set to Disabled | yes | - | - |
| Service | `P9RdrService` set to Disabled | yes | - | - |
| Service | `SCardSvr` set to Disabled | yes | - | - |
| Service | `ScDeviceEnum` set to Disabled | yes | - | - |
| Service | `SCPolicySvc` set to Disabled | yes | - | - |
| Service | `scfilter` set to Disabled | yes | - | - |
| Service | `SEMgrSvc` set to Disabled | yes | - | - |
| Service | `WalletService` set to Disabled | yes | - | - |
| Service | `W32Time` set to Disabled | yes | - | - |
| Service | `autotimesvc` set to Disabled | yes | - | - |
| Service | `VSS` set to Disabled | yes | - | - |
| Service | `wbengine` set to Disabled | yes | - | - |
| Service | `WbioSrvc` set to Disabled | yes | - | - |
| Service | `DisplayEnhancementService` set to Disabled | yes | - | - |
| Service | `defragsvc` set to Disabled | yes | - | - |
| Service | `KtmRm` set to Disabled | yes | - | - |
| Service | `MSDTC` set to Disabled | yes | - | - |
| Service | `svsvc` set to Disabled | yes | - | - |
| Service | `embeddedmode` set to Disabled | yes | - | - |
| Service | `wisvc` set to Disabled | yes | - | - |
| Service | `WpcMonSvc` set to Disabled | yes | - | - |
| Service | `WarpJITSvc` set to Disabled | yes | - | - |
| Service | `AJRouter` set to Disabled | yes | - | - |
| Service | `AxInstSV` set to Disabled | yes | - | - |
| Service | `PenService` set to Disabled | yes | - | - |
| Service | `WEPHOSTSVC` set to Disabled | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\EnableLUA` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\ConsentPromptBehaviorAdmin` = `0` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\PromptOnSecureDesktop` = `0` | yes | yes | - |
| Script | `Clean-Servicing.ps1 -Step Reserved` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager\ShippedWithReserves` = `0` | yes | yes | - |

</details>

## 4. `11-appx.yml` (149 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| App | remove packages matching `*Microsoft.Windows.SecureAssessmentBrowser*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Windows.PeopleExperienceHost*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WindowsCamera*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WidgetsPlatformRuntime*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.StartExperiencesApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsAlarms*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WindowsMaps*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.MicrosoftStickyNotes*` (family) | yes | yes | - |
| App | remove packages matching `*microsoft.windowscommunicationsapps*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.People*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BingNews*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BingWeather*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.MicrosoftSolitaireCollection*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsFeedbackHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.GetHelp*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Getstarted*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Todos*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.PowerAutomateDesktop*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.549981C3F5F10*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.QuickAssist*` (family) | yes | yes | - |
| App | remove packages matching `*MicrosoftCorporationII.MicrosoftFamily*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.ZuneMusic*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.ZuneVideo*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WindowsSoundRecorder*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Windows.Photos*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WindowsTerminal*` (family) | yes | yes | - |
| App | remove packages matching `*Clipchamp.Clipchamp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Whiteboard*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.MicrosoftTeamsforSurfaceHub*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.MailforSurfaceHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftPowerBIForWindows*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.SkypeApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftOfficeHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.Excel*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Office.PowerPoint*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Office.Word*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Office.OneNote*` (family) | yes | yes | - |
| App | remove packages matching `*OutlookForWindows*` (family) | yes | yes | - |
| App | remove packages matching `*OutlookPWA*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Microsoft3DViewer*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Advertising*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MSPaint*` (family) | yes | yes | - |
| App | remove packages matching `*MicrosoftTeams*` (family) | yes | yes | - |
| App | remove packages matching `*MSTeams*` (family) | yes | yes | - |
| App | remove packages matching `*DevHome*` (family) | yes | yes | yes |
| App | remove packages matching `*WindowsBackup*` (app) | yes | yes | yes |
| App | remove packages matching `*Flipgrid*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.YourPhone*` (family) | yes | yes | - |
| App | remove packages matching `*MicrosoftWindows.CrossDevice*` (family) | yes | yes | - |
| App | remove packages matching `*MicrosoftWindows.Client.AIX*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Recall*` (family) | yes | yes | yes |
| App | remove packages matching `*Disney*` (family) | yes | yes | - |
| App | remove packages matching `*Spotify*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WindowsCalculator*` (family) | yes | yes | - |
| App | remove packages matching `*ScreenSketch*` (family) | yes | yes | - |
| App | remove packages matching `*Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Copilot*` (app) | yes | yes | yes |
| App | remove packages matching `*WebExperience*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MixedReality*` (family) | yes | yes | yes |
| App | remove packages matching `*NcsiUwpApp*` (family) | yes | - | - |
| App | remove packages matching `*Microsoft.AVCEncoderVideoExtension*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.AV1VideoExtension*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.MPEG2VideoExtension*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.ApplicationCompatibilityEnhancements*` (family) | yes | - | - |
| App | remove packages matching `*Microsoft.HEIFImageExtension*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.HEVCVideoExtension*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.VP9VideoExtensions*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WebpImageExtension*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.WebMediaExtensions*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.RawImageExtension*` (family) | yes | yes | - |
| App | remove packages matching `*Edge.GameAssist*` (family) | yes | yes | yes |
| App | remove packages matching `*ContentDeliveryManager*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.ECApp*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Lockapp*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.BioEnrollment*` (family) | yes | - | - |
| App | remove packages matching `*c5e2524a-ea46-4f67-841f-6a9465d9d515*` (family) | yes | yes | - |
| App | remove packages matching `*F46D4000-FD22-4DB4-AC8E-4E1DDDE828FE*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Windows.AssignedAccessLockApp*` (family) | yes | yes | - |
| App | remove packages matching `*NarratorQuickStart*` (family) | yes | yes | - |
| App | remove packages matching `*XGpuEjectDialog*` (family) | yes | yes | - |
| App | remove packages matching `*ParentalControls*` (family) | yes | yes | - |
| App | remove packages matching `*Microsoft.Windows.CallingShellApp*` (family) | yes | yes | - |
| App | remove packages matching `*Livtop*` (family) | yes | yes | - |
| App | remove packages matching `*InpApp*` (family) | yes | yes | - |
| App | remove packages matching `*Speion*` (family) | yes | yes | - |
| App | remove packages matching `*Voiess*` (family) | yes | yes | - |
| App | remove packages matching `*Filons*` (family) | yes | yes | - |
| App | remove packages matching `*DesktopSpotlight*` (app) | yes | yes | - |
| App | remove packages matching `*IrisService*` (app) | yes | yes | - |
| App | remove packages matching `*CrossDeviceResume*` (app) | yes | yes | - |
| App | remove packages matching `*Global.ValueBanner*` (app) | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OneDrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\microsoft.microsoftskydrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.SkyDrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OutlookForWindows_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MSPaint_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.Photos_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftOfficeHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftSolitaireCollection_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftStickyNotes_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingNews_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingWeather_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingSearch_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.GetHelp_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Getstarted_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Todos_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.PowerAutomateDesktop_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.QuickAssist_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.MicrosoftFamily_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsAlarms_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsFeedbackHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsMaps_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.ZuneMusic_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.ZuneVideo_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsSoundRecorder_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsCamera_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Clipchamp.Clipchamp_yxz26nhyzhsrt` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Whiteboard_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.SkypeApp_kzf8qxf38zg5c` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.People_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\microsoft.windowscommunicationsapps_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Advertising.Xaml_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MixedReality.Portal_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.Word_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.Excel_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.PowerPoint_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.OneNote_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OutlookPWA_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftTeams_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MSTeams_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.DevHome_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.YourPhone_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftWindows.CrossDevice_cw5n1h2txyewy` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Microsoft3DViewer_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftPowerBIForWindows_8wekyb3d8bbwe` | yes | yes | - |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.MailforSurfaceHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftTeamsforSurfaceHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Flipgrid_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsBackup_8wekyb3d8bbwe` | yes | yes | yes |
| App | clear the cache of `*Client.CBS*` | yes | yes | yes |
| App | clear the cache of `*StartMenuExperienceHost*` | yes | yes | yes |
| App | clear the cache of `*TCUI*` | yes | yes | yes |
| Process | stop `OneDrive` | yes | yes | yes |
| Process | stop `OneDriveSetup` | yes | yes | yes |
| Process | stop `OneDriveStandaloneUpdater` | yes | yes | yes |
| App | remove packages matching `*OneDrive*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.SkyDrive*` (family) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive\DisableFileSyncNGSC` = `1` | yes | yes | yes |
| Script | `Remove-OneDrive.ps1` | yes | yes | yes |

</details>

## 5. `14-privacy.yml` (66 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection\AllowTelemetry` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection\AllowTelemetry` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection\MaxTelemetryAllowed` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat\AITEnable` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat\DisableInventory` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat\DisableUAR` = `1` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo\Enabled` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo\DisabledByGroupPolicy` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SystemPaneSuggestionsEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SoftLandingEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\RotatingLockScreenEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\RotatingLockScreenOverlayEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SubscribedContent-338387Enabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SubscribedContent-353694Enabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SubscribedContent-353696Enabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SubscribedContent-310093Enabled` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent\DisableWindowsSpotlightFeatures` = `1` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent\DisableWindowsConsumerFeatures` = `1` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent\DisableSoftLanding` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent\DisableCloudOptimizedContent` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\FeatureManagementEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\OemPreInstalledAppsEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\PreInstalledAppsEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SilentInstalledAppsEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location\Value` = `Deny` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors\DisableLocation` = `1` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Diagtrack-Listener\Start` = `0` | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\SQMLogger\Start` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting\Disabled` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting\Disabled` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Siuf\Rules\NumberOfSIUFInPeriod` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Siuf\Rules\PeriodInNanoSeconds` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection\DoNotShowFeedbackNotifications` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager\SubscribedContent-338389Enabled` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System\EnableActivityFeed` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System\PublishUserActivities` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System\UploadUserActivities` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System\AllowClipboardHistory` = `0` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System\AllowCrossDeviceClipboard` = `0` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace\AllowWindowsInkWorkspace` = `0` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports\PreventHandwritingErrorReports` = `1` | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Input\TIPC\Enabled` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata\PreventDeviceMetadataFromNetwork` = `1` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search\AllowCortana` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search\DisableWebSearch` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search\ConnectedSearchUseWeb` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search\AllowSearchToUseLocation` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search\AllowCloudSearch` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Biometrics\Enabled` = `0` | yes | - | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search\BingSearchEnabled` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search\CortanaConsent` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization\RestrictImplicitTextCollection` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization\RestrictImplicitInkCollection` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\NoInternetOpenWith` = `1` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot\TurnOffWindowsCopilot` = `1` | yes | yes | yes |
| Registry | `HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot\TurnOffWindowsCopilot` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI\DisableAIDataAnalysis` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI\AllowRecallEnablement` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI\DisableClickToDo` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync\DisableSettingSync` = `2` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync\DisableSettingSyncUserOverride` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent\DisableTailoredExperiencesWithDiagnosticData` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection\DisableOneSettingsDownloads` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\UserProfileEngagement\ScoobeSystemSettingEnabled` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Appx\AllowAutomaticAppArchiving` = `0` | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\BitLocker\PreventDeviceEncryption` = `1` | yes | yes | yes |

</details>

## 6. `15-performance.yml` (44 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl\Win32PrioritySeparation` = `38` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\GlobalUserDisabled` = `1` | if Search unticked | if Store removed and Search unticked | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search\BackgroundAppGlobalToggle` = `0` | if Search unticked | if Store removed and Search unticked | - |
| Registry | `HKCU\Control Panel\Desktop\UserPreferencesMask` = `9012038010000000` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop\WindowMetrics\MinAnimate` = `0` | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\ListviewShadow` = `0` | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\DWM\EnableAeroPeek` = `0` | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\DWM\AlwaysHibernateThumbnails` = `0` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop\DragFullWindows` = `0` | yes | yes | - |
| Registry | `HKCU\Control Panel\Desktop\FontSmoothing` = `2` | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarAnimations` = `0` | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\IconsOnly` = `1` | yes | yes | - |
| Registry | `HKCU\Control Panel\Desktop\MenuShowDelay` = `0` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop\LowLevelHooksTimeout` = `1000` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop\WaitToKillAppTimeout` = `2000` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WaitToKillServiceTimeout` = `2000` | yes | - | - |
| Registry | `HKCU\Control Panel\Desktop\HungAppTimeout` = `1000` | yes | - | - |
| Registry | `HKCU\Control Panel\Desktop\AutoEndTasks` = `1` | yes | - | - |
| Registry | delete `HKCU\Control Panel\Desktop\WaitToKillAppTimeout` | - | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WaitToKillServiceTimeout` = `5000` | - | yes | yes |
| Registry | delete `HKCU\Control Panel\Desktop\HungAppTimeout` | - | yes | yes |
| Registry | delete `HKCU\Control Panel\Desktop\AutoEndTasks` | - | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Serialize\StartupDelayInMSec` = `0` | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\ShouldPrelaunchFileExplorer` = `0` (build >=22000) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Keyboard\PrintScreenKeyForSnippingEnabled` = `0` | yes | yes | - |
| Registry | `HKCU\Control Panel\Mouse\MouseSpeed` = `0` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse\MouseThreshold1` = `0` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse\MouseThreshold2` = `0` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse\DoubleClickSpeed` = `400` | yes | yes | - |
| Registry | `HKCU\Control Panel\Mouse\MouseHoverTime` = `10` | yes | yes | - |
| Registry | `HKCU\Control Panel\Keyboard\KeyboardDelay` = `0` | yes | yes | - |
| Registry | `HKCU\Control Panel\Keyboard\KeyboardSpeed` = `31` | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters\MouseDataQueueSize` = `100` | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters\KeyboardDataQueueSize` = `100` | yes | yes | yes |
| Registry | `HKCU\Control Panel\Accessibility\StickyKeys\Flags` = `506` | yes | yes | - |
| Registry | `HKCU\Control Panel\Accessibility\Keyboard Response\Flags` = `122` | yes | yes | - |
| Registry | `HKCU\Control Panel\Accessibility\ToggleKeys\Flags` = `58` | yes | yes | - |
| Registry | `HKCU\Control Panel\Mouse\RawMouseThrottleEnabled` = `1` (build >=22621) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse\RawMouseThrottleForced` = `1` (build >=22621) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse\RawMouseThrottleDuration` = `20` (build >=22621) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse\RawMouseThrottleLeeway` = `0` (build >=22621) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar\AutoGameModeEnabled` = `1` | - | yes | yes |
| Registry | delete `HKCU\SOFTWARE\Microsoft\GameBar\AutoGameModeDeclaredAllowed` | - | yes | yes |
| Script | `Set-Shell.ps1 -Step WindowedGames` | - | yes | yes |

</details>

## 7. `12-store-xbox.yml` (51 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `WinStore.App` | yes | if Store removed | if Store removed |
| Process | stop `WinStore.App.Host` | yes | if Store removed | if Store removed |
| Process | stop `InstallAgent` | yes | if Store removed | if Store removed |
| Process | stop `InstallAgentUserSvc` | yes | if Store removed | if Store removed |
| Process | stop `GameBar` | yes | if Store removed | if Store removed |
| Process | stop `GameBarFTServer` | yes | if Store removed | if Store removed |
| Process | stop `XboxGameBarWidgets` | yes | if Store removed | if Store removed |
| Service | `AppXSvc` set to Manual | yes | if Store removed | if Store removed |
| Service | `ClipSVC` set to Manual | yes | if Store removed | if Store removed |
| Service | `InstallService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XblAuthManager` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XblGameSave` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XboxGipSvc` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XboxNetApiSvc` set to Disabled | yes | if Store removed | if Store removed |
| Service | `BcastDVRUserService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `TokenBroker` set to Disabled | yes | - | - |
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
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar\UseNexusForGameBarEnabled` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar\AutoGameModeEnabled` = `0` | yes | - | - |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar\ShowStartupPanel` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKCU\System\GameConfigStore\GameDVR_Enabled` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR\AppCaptureEnabled` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR\HistoricalCaptureEnabled` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR\AudioCaptureEnabled` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR\CursorCaptureEnabled` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR\AllowGameDVR` = `0` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamebar\URL Protocol` = empty | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamebar\NoOpenWith` = empty | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamebar\shell\open\command\(default)` = `%SystemRoot%\System32\systray.exe` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamebarservices\URL Protocol` = empty | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamebarservices\NoOpenWith` = empty | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamebarservices\shell\open\command\(default)` = `%SystemRoot%\System32\systray.exe` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamingoverlay\URL Protocol` = empty | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamingoverlay\NoOpenWith` = empty | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Classes\ms-gamingoverlay\shell\open\command\(default)` = `%SystemRoot%\System32\systray.exe` | yes | if Store removed | if Store removed |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore\RemoveWindowsStore` = `1` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore\AutoDownload` = `2` | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\InstallService\SmartRetry` | yes | if Store removed | if Store removed |
| Task | disable `\Microsoft\XblGameSave\XblGameSaveTask` | yes | if Store removed | if Store removed |
| Script | `Remove-StoreFiles.ps1` | yes | if Store removed | if Store removed |

</details>

## 8. `13-defender.yml` (51 actions)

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
| Service | `webthreatdefusersvc` set to Disabled | yes | if Defender removed | if Defender removed |
| Service | `webthreatdefsvc` removed | yes | if Defender removed | if Defender removed |
| Service | `MDCoreSvc` removed | yes | if Defender removed | if Defender removed |
| Service | `WdFilter` removed | yes | if Defender removed | if Defender removed |
| Service | `WdBoot` removed | yes | if Defender removed | if Defender removed |
| Service | `WdNisDrv` removed | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Cleanup` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Verification` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\DisableAntiSpyware` = `1` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection\DisableBehaviorMonitoring` = `1` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection\DisableScanOnRealtimeEnable` = `1` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\PUAProtection` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\SmartScreenEnabled` = `Off` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\Software\Policies\Microsoft\System\EnableSmartScreen` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\Software\Policies\Microsoft\Windows Defender\SmartScreen\EnableSmartScreen` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost\EnableWebContentEvaluation` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Edge\SmartScreenEnabled` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity\Enabled` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CI\Config\VulnerableDriverBlocklistEnable` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CI\Policy\VerifiedAndReputablePolicyState` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger\Start` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger\Start` = `0` | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\*\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\Drive\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\Directory\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Systray\HideSystray` = `1` | yes | if Defender removed | if Defender removed |
| Registry | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run\SecurityHealth` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WTDS\Components\ServiceEnabled` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows Defender\Spynet\SubmitSamplesConsent` = `0` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows Defender\Spynet\SpyNetReporting` = `0` | yes | if Defender removed | if Defender removed |
| App | remove packages matching `*SecHealthUI*` (family) | yes | if Defender removed | if Defender removed |
| App | remove packages matching `Microsoft.Windows.Apprep.ChxApp*` (family) | yes | if Defender removed | if Defender removed |
| Script | `Clean-Servicing.ps1 -Step Defender` | - | - | if Defender removed |
| Script | `Remove-DefenderFiles.ps1 -Step Files` | yes | if Defender removed | if Defender removed |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.SecHealthUI_cw5n1h2txyewy` | yes | if Defender removed | if Defender removed |
| Script | `Remove-DefenderFiles.ps1 -Step Folders` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel\DisableExceptionChainValidation` = `1` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel\DisableControlFlowGuardXfg` = `1` | yes | - | - |

</details>

## 9. `23-tuned.yml` (57 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | `bcdedit /deletevalue useplatformclock` | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel\GlobalTimerResolutionRequests` = `1` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\SystemResponsiveness` = `10` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\NetworkThrottlingIndex` = `4294967295` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\NoLazyMode` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\LazyModeTimeout` = `0` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games\GPU Priority` = `8` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games\Priority` = `6` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games\Scheduling Category` = `High` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games\SFIO Priority` = `High` | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\SvcHostSplitThresholdInKB` = `4294967295` | yes | yes | - |
| Command | `sc.exe config XblAuthManager type= own` | - | if Store kept | - |
| Command | `sc.exe config XblGameSave type= own` | - | if Store kept | - |
| Command | `sc.exe config XboxNetApiSvc type= own` | - | if Store kept | - |
| Command | `sc.exe config XboxGipSvc type= own` | - | if Store kept | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\DisablePagingExecutive` = `0` | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\LargeSystemCache` = `0` | yes | yes | - |
| Registry | delete `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\DisablePageCombining` | yes | yes | - |
| Command | `Enable-MMAgent -PageCombining` | - | yes | - |
| Script | `Set-DevicePower.ps1 -Step Plan` | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling\PowerThrottlingOff` = `1` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimationEnabled` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\ThermalTelemetryVerbosity` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power\HiberbootEnabled` = `0` | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\PlatformAoAcOverride` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\AwayModeEnabled` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters\Device\IdlePowerMode` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Storage\StorageD3InModernStandby` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers\HwSchMode` = `2` | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\EnableVirtualizationBasedSecurity` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\HyperVVirtualizationBasedSecurityOptout` = `1` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\RequirePlatformSecurityFeatures` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\CredentialGuard\Enabled` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\SystemGuard\Enabled` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\KernelShadowStacks\Enabled` = `0` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Lsa\LsaCfgFlags` = `0` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard\EnableVirtualizationBasedSecurity` = `0` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity\Enabled` = `0` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard\Scenarios\CredentialGuard\Enabled` = `0` | yes | - | - |
| Service | `CDPSvc` set to Disabled | yes | yes | - |
| Service | `CDPUserSvc` set to Disabled | yes | yes | - |
| Service | `RasMan` set to Disabled | yes | - | - |
| Service | `SstpSvc` set to Disabled | yes | - | - |
| Service | `LanmanServer` set to Disabled | yes | yes | - |
| Service | `DusmSvc` set to Disabled | yes | - | - |
| Service | `Ndu` set to Disabled | yes | yes | - |
| Service | `AppXSvc` set to Manual | - | if Store kept | - |
| Service | `webthreatdefusersvc` set to Disabled | - | if Defender kept | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WTDS\Components\ServiceEnabled` = `0` | - | if Defender kept | - |
| Service | `InventorySvc` set to Disabled | yes | - | - |
| Service | `whesvc` set to Disabled | yes | yes | - |
| Service | `WSAIFabricSvc` set to Disabled | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\AggregatorHost.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy\LetAppsRunInBackground` = `2` | if Search unticked | if Store removed and Search unticked | - |
| Registry | `HKLM\SOFTWARE\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Gaming.GameBar.PresenceServer.Internal.PresenceWriter\ActivationType` = `0` | yes | if Store removed | - |

</details>

## 10. `20-tiny.yml` (28 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | `bcdedit /set {current} hypervisorlaunchtype off` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\FeatureSettingsOverride` = `3` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\FeatureSettingsOverrideMask` = `3` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\PasswordLess\Device\DevicePasswordLessBuildVersion` = `0` | yes | - | - |
| Service | `SysMain` set to Disabled | yes | - | - |
| Command | `powercfg /h off` | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\HibernateEnabledDefault` = `0` | yes | - | - |
| Script | `Set-TinyStorage.ps1 -Step Pagefile` | yes | - | - |
| Script | `Set-TinyStorage.ps1 -Step Recovery` | yes | - | - |
| Command | `bcdedit /set {current} recoveryenabled no` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore\DisableSR` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore\RPSessionInterval` = `0` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore\DisableConfig` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\DODownloadMode` = `0` | yes | - | - |
| Service | `DoSvc` set to Disabled | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\StorageSense\AllowStorageSenseGlobal` = `0` | yes | - | - |
| Registry | `HKCU\System\GameConfigStore\GameDVR_FSEBehaviorMode` = `2` | yes | - | - |
| Registry | `HKCU\System\GameConfigStore\GameDVR_HonorUserFSEBehaviorMode` = `1` | yes | - | - |
| Registry | `HKCU\System\GameConfigStore\GameDVR_FSEBehavior` = `2` | yes | - | - |
| Registry | `HKCU\System\GameConfigStore\GameDVR_DXGIHonorFSEWindowsCompatible` = `1` | yes | - | - |
| Registry | `HKCU\System\GameConfigStore\GameDVR_EFSEFeatureFlags` = `0` | yes | - | - |
| Task | disable `\Microsoft\Windows\Defrag\ScheduledDefrag` | yes | - | - |
| Task | disable `\Microsoft\Windows\DiskFootprint\Diagnostics` | yes | - | - |
| Task | disable `\Microsoft\Windows\Sysmain\HybridDriveCachePrepopulate` | yes | - | - |
| Task | disable `\Microsoft\Windows\Sysmain\ResPriStaticDbSync` | yes | - | - |
| Task | disable `\Microsoft\Windows\Sysmain\WsSwapAssessmentTask` | yes | - | - |
| App | remove packages matching `*Microsoft.Windows.AugLoop.CBS*` (family) | if Search unticked | - | - |
| App | remove packages matching `*Global.ExperienceExtensions*` (app) | if Search unticked | - | - |

</details>

## 11. `21-light.yml` (21 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | `taskkill /f /im HelpPane.exe 2>nul & takeown /f "%WinDir%\HelpPane.exe" 2>nul & icacls "%WinDir%\HelpPane.exe" /deny *S-1-1-0:(X) 2>nul` | - | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem\LongPathsEnabled` = `1` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore\DisableSR` = `1` | - | yes | - |
| Script | `Set-DevicePower.ps1 -Step Hibernation` | - | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR\HistoricalCaptureEnabled` = `0` | - | if Store kept | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU\NoAutoUpdate` = `0` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU\AUOptions` = `2` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU\NoAutoRebootWithLoggedOnUsers` = `1` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU\AUPowerManagement` = `0` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\DeferFeatureUpdates` = `1` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\DeferFeatureUpdatesPeriodInDays` = `365` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\DeferQualityUpdates` = `1` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\DeferQualityUpdatesPeriodInDays` = `7` | - | yes | - |
| Script | `Block-WindowsUpdate.ps1 -Step Unblock` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\ExcludeWUDriversInQualityUpdate` = `1` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\DODownloadMode` = `0` | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan\AvgCPULoadFactor` = `25` | - | if Defender kept | - |
| Registry | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run\SecurityHealth` | - | if Defender kept | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl\CrashDumpEnabled` = `3` | - | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl\AutoReboot` = `0` | - | yes | - |
| Command | `bcdedit /set {current} bootstatuspolicy ignoreshutdownfailures` | - | yes | - |

</details>

## 12. `22-standard.yml` (10 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | `taskkill /f /im HelpPane.exe 2>nul & takeown /f "%WinDir%\HelpPane.exe" 2>nul & icacls "%WinDir%\HelpPane.exe" /deny *S-1-1-0:(X) 2>nul` | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\ConsentPromptBehaviorAdmin` = `5` | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\PromptOnSecureDesktop` = `1` | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore\DisableSR` = `0` | - | - | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl\CrashDumpEnabled` = `7` | - | - | yes |
| Command | `bcdedit /set {current} bootstatuspolicy ignoreshutdownfailures` | - | - | yes |
| Script | `Block-WindowsUpdate.ps1 -Step Unblock` | - | - | yes |
| Script | `Set-Timer.ps1 -Step Remove` | - | - | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization\DODownloadMode` = `0` | - | - | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan\AvgCPULoadFactor` = `25` | - | - | if Defender kept |

</details>

## 13. `25-anticheat.yml` (1 action)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `Restore-AntiCheat.ps1` | - | if Defender kept | if Defender kept |

</details>

## 14. `30-toggles.yml` (152 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Service | `BluetoothUserService` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BthAvctpSvc` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BthEnum` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BthHFEnum` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BthLEEnum` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BthA2dp` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BTHMODEM` set to Disabled | if Bluetooth unticked | - | - |
| Service | `Microsoft_Bluetooth_AvrcpTransport` set to Disabled | if Bluetooth unticked | - | - |
| Service | `RFCOMM` set to Disabled | if Bluetooth unticked | - | - |
| Service | `bthserv` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BTAGService` set to Disabled | if Bluetooth unticked | - | - |
| Service | `BthMini` set to Disabled | if Bluetooth unticked | - | - |
| Service | `RmSvc` set to Disabled | if Bluetooth unticked | - | - |
| Service | `DevicesFlowUserSvc` set to Disabled | if Bluetooth unticked | - | - |
| Service | `Spooler` set to Disabled | if Printing unticked | - | - |
| Service | `printworkflowusersvc` set to Disabled | if Printing unticked | - | - |
| Service | `stisvc` set to Disabled | if Printing unticked | - | - |
| Service | `PrintNotify` set to Disabled | if Printing unticked | - | - |
| Service | `usbprint` set to Disabled | if Printing unticked | - | - |
| Service | `PrintScanBrokerService` set to Disabled | if Printing unticked | - | - |
| Service | `PrintDeviceConfigurationService` set to Disabled | if Printing unticked | - | - |
| Service | `McpManagementService` set to Disabled | if Printing unticked | - | - |
| Service | `DsmSvc` set to Disabled | if Printing unticked and Bluetooth unticked | - | - |
| Service | `WSearch` set to Disabled | if Search unticked | - | - |
| App | remove packages matching `*Microsoft.BingSearch*` (family) | if Search unticked | - | - |
| App | remove packages matching `*Microsoft.Windows.Search*` (family) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.LKG.Search*` (family) | if Search unticked | - | - |
| App | remove packages matching `*Cortana*` (family) | if Search unticked | - | - |
| App | remove packages matching `*AIChat*` (family) | if Search unticked | - | - |
| App | remove packages matching `*CortanaUI*` (app) | if Search unticked | - | - |
| App | remove packages matching `*MiniSearchUI*` (app) | if Search unticked | - | - |
| App | remove packages matching `*FESearchUI*` (app) | if Search unticked | - | - |
| App | clear the cache of `*Windows.Search*` | if Search unticked | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SearchHost.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` (build >=22000) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.UndockedDevKit*` (family) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.LKG.AccountsService*` (family) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.LKG.RulesEngine*` (family) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.LKG.TwinSxS*` (family) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.LKG.DesktopSpotlight*` (family) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.LKG.IrisService*` (family) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.LKG.SpeechRuntime*` (family) | if Search unticked | - | - |
| App | remove packages matching `*Windows.CBSPreview*` (family) | if Search unticked | - | - |
| App | remove packages matching `*Microsoft.AsyncTextService*` (family) | if Search unticked | - | - |
| App | remove packages matching `*CortanaUIFullTrustApp*` (app) | if Search unticked | - | - |
| App | remove packages matching `*CopilotNudges*` (app) | if Search unticked | - | - |
| App | remove packages matching `*FamilyValueProp*` (app) | if Search unticked | - | - |
| App | remove packages matching `*PackageMetadata*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.AppListBackup*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.DesktopStickerEditor*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.DesktopVisual*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.LiveCaptionsDesktop*` (app) | if Search unticked | - | - |
| App | remove packages matching `*LogonWebHost*` (app) | if Search unticked | - | - |
| App | remove packages matching `*VisualAssist*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.FeatureDiscoverability*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.MicrosoftGraphRecentItemsManager*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.PersonaCardManager*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.RulesEngine*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.WindowsMigration*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.SpeechRecognizerExtension*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.TwinSxS*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.SpeechSynthesizerExtension*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.WindowsPeopleExperience*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.WsxPackManager*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.BackupBanner*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.VoiceAccessHost*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.VoiceAccessPlugin*` (app) | if Search unticked | - | - |
| App | remove packages matching `*CrossDeviceResumeApp*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.DragTray*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.LockCanvas*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.WidgetDataModel*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.WidgetPicker*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.WidgetViewUWP*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.WidgetViewWinUI3*` (app) | if Search unticked | - | - |
| App | remove packages matching `*Global.wsw*` (app) | if Search unticked | - | - |
| App | remove packages matching `*MicrosoftWindows.Client.CoreAI*` (app) | if Search unticked | - | - |
| App | remove packages matching `*DesktopStickerEditorCentennial*` (app) | if Search unticked | - | - |
| Service | `BluetoothUserService` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BthAvctpSvc` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BthEnum` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BthHFEnum` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BthLEEnum` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BthA2dp` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BTHMODEM` set to Disabled | - | if Bluetooth unticked | - |
| Service | `Microsoft_Bluetooth_AvrcpTransport` set to Disabled | - | if Bluetooth unticked | - |
| Service | `RFCOMM` set to Disabled | - | if Bluetooth unticked | - |
| Service | `bthserv` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BTAGService` set to Disabled | - | if Bluetooth unticked | - |
| Service | `BthMini` set to Disabled | - | if Bluetooth unticked | - |
| Service | `RmSvc` set to Disabled | - | - | - |
| Service | `DevicesFlowUserSvc` set to Disabled | - | - | - |
| Service | `Spooler` set to Disabled | - | if Printing unticked | - |
| Service | `printworkflowusersvc` set to Disabled | - | if Printing unticked | - |
| Service | `stisvc` set to Disabled | - | if Printing unticked | - |
| Service | `PrintNotify` set to Disabled | - | if Printing unticked | - |
| Service | `usbprint` set to Disabled | - | if Printing unticked | - |
| Service | `PrintScanBrokerService` set to Disabled | - | if Printing unticked | - |
| Service | `PrintDeviceConfigurationService` set to Disabled | - | if Printing unticked | - |
| Service | `McpManagementService` set to Disabled | - | if Printing unticked | - |
| Service | `DsmSvc` set to Disabled | - | - | - |
| Service | `WSearch` set to Disabled | - | if Search unticked | - |
| App | remove packages matching `*Microsoft.BingSearch*` (family) | - | if Search unticked | - |
| App | remove packages matching `*Microsoft.Windows.Search*` (family) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.Search*` (family) | - | if Search unticked | - |
| App | remove packages matching `*Cortana*` (family) | - | if Search unticked | - |
| App | remove packages matching `*AIChat*` (family) | - | if Search unticked | - |
| App | remove packages matching `*CortanaUI*` (app) | - | if Search unticked | - |
| App | remove packages matching `*MiniSearchUI*` (app) | - | if Search unticked | - |
| App | remove packages matching `*FESearchUI*` (app) | - | if Search unticked | - |
| App | clear the cache of `*Windows.Search*` | - | if Search unticked | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SearchHost.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` (build >=22000) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.UndockedDevKit*` (family) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.AccountsService*` (family) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.RulesEngine*` (family) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.TwinSxS*` (family) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.DesktopSpotlight*` (family) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.IrisService*` (family) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.SpeechRuntime*` (family) | - | if Search unticked | - |
| App | remove packages matching `*Windows.CBSPreview*` (family) | - | if Search unticked | - |
| App | remove packages matching `*Microsoft.AsyncTextService*` (family) | - | if Search unticked | - |
| App | remove packages matching `*CortanaUIFullTrustApp*` (app) | - | if Search unticked | - |
| App | remove packages matching `*CopilotNudges*` (app) | - | if Search unticked | - |
| App | remove packages matching `*FamilyValueProp*` (app) | - | if Search unticked | - |
| App | remove packages matching `*PackageMetadata*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.AppListBackup*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.DesktopStickerEditor*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.DesktopVisual*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.LiveCaptionsDesktop*` (app) | - | if Search unticked | - |
| App | remove packages matching `*LogonWebHost*` (app) | - | if Search unticked | - |
| App | remove packages matching `*VisualAssist*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.FeatureDiscoverability*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.MicrosoftGraphRecentItemsManager*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.PersonaCardManager*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.RulesEngine*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.WindowsMigration*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.SpeechRecognizerExtension*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.TwinSxS*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.SpeechSynthesizerExtension*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.WindowsPeopleExperience*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.WsxPackManager*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.BackupBanner*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.VoiceAccessHost*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.VoiceAccessPlugin*` (app) | - | if Search unticked | - |
| App | remove packages matching `*CrossDeviceResumeApp*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.DragTray*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.LockCanvas*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.WidgetDataModel*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.WidgetPicker*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.WidgetViewUWP*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.WidgetViewWinUI3*` (app) | - | if Search unticked | - |
| App | remove packages matching `*Global.wsw*` (app) | - | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.Client.CoreAI*` (app) | - | if Search unticked | - |
| App | remove packages matching `*DesktopStickerEditorCentennial*` (app) | - | if Search unticked | - |

</details>

## 15. `31-search.yml` (20 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Project Atom\KeepSearch` = `1` | if Search ticked | if Search ticked | yes |
| Service | `WSearch` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `UserDataSvc` set to Manual | if Search ticked | if Search ticked | yes |
| Service | `UnistoreSvc` set to Manual | if Search ticked | if Search ticked | yes |
| Service | `PimIndexMaintenanceSvc` set to Manual | if Search ticked | if Search ticked | yes |
| Service | `CDPSvc` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `CDPUserSvc` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `WpnService` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `WpnUserService` set to Automatic | if Search ticked | if Search ticked | yes |
| Service | `TokenBroker` set to Manual | if Search ticked | if Search ticked | yes |
| Registry | delete `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SearchHost.exe\Debugger` | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications\GlobalUserDisabled` = `0` | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search\BackgroundAppGlobalToggle` = `1` | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Policies\Microsoft\Windows\Explorer\DisableSearchBoxSuggestions` = `1` | if Search ticked | if Search ticked | yes |
| Script | `Repair-Search.ps1 -Step Files` | if Search ticked | if Search ticked | yes |
| Script | `Repair-Search.ps1 -Step Apps` | if Search ticked | if Search ticked | yes |
| Process | stop `SearchApp` | if Search ticked | if Search ticked | yes |
| Process | stop `SearchHost` | if Search ticked | if Search ticked | yes |
| App | clear the cache of `*Microsoft.Windows.Search*` | if Search ticked | if Search ticked | yes |
| App | clear the cache of `*MicrosoftWindows.Client.CBS*` | if Search ticked | if Search ticked | yes |

</details>

## 16. `16-ui.yml` (47 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search\SearchboxTaskbarMode` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search\SearchboxTaskbarMode` = `1` | if Search ticked | if Search ticked | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\ShowTaskViewButton` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\ShowCopilotButton` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarMn` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDa` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarSmallIcons` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarGlomLevel` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\MMTaskbarGlomLevel` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\ShowSyncProviderNotifications` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\Start_TrackProgs` = `0` | yes | yes | - |
| Registry | `HKCU\Software\Policies\Microsoft\Windows\Explorer\HidePeopleBar` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\HideSCAMeetNow` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\HideSCAMeetNow` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Chat\ChatIcon` = `3` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds\EnableFeeds` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Feeds\ShellFeedsTaskbarViewMode` = `2` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Dsh\AllowNewsAndInterests` = `0` | yes | yes | yes |
| Script | `Set-Shell.ps1 -Step Pins` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShowFrequent` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\EnableAutoTray` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\DisallowShaking` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShowRunAsDifferentUserInStart` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\LaunchTO` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\HideMergeConflicts` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\NavPaneShowAllFolders` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState\FullPath` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState\FullPathAddress` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Max Cached Icons` = `4096` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications\ToastEnabled` = `0` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications\NoCloudApplicationNotification` = `1` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND` = `0` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK` = `0` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings\NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK` = `0` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize\AppsUseLightTheme` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize\SystemUsesLightTheme` = `0` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize\EnableTransparency` = `0` | yes | yes | yes |
| Registry | `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32\(default)` = empty (build >=22000) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel\{645FF040-5081-101B-9F08-00AA002F954E}` = `1` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\Hidden` = `1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\HideFileExt` = `0` | yes | yes | yes |
| Process | stop `explorer` | yes | yes | yes |
| Command | `Start-Process explorer.exe` | yes | yes | yes |
| Script | `Set-Shell.ps1 -Step StartMenu` | yes | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\IsBatteryPercentageEnabled` = `1` | yes | yes | yes |
| Script | `Set-Shell.ps1 -Step Terminal` | yes | yes | - |
| Script | `Set-Shell.ps1 -Step PowerShell` | yes | yes | yes |

</details>

## 17. `17-edge.yml` (50 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `msedge` | yes | yes | yes |
| Process | stop `MicrosoftEdge*` | yes | yes | yes |
| Process | stop `MicrosoftEdgeUpdate` | yes | yes | yes |
| Process | stop `MicrosoftEdgeElevationService` | yes | yes | yes |
| Process | stop `edge_core` | yes | yes | yes |
| Process | stop `msedgeupdater` | yes | yes | yes |
| Process | stop `MicrosoftEdgeUpdateCom` | yes | yes | yes |
| Service | `MicrosoftEdgeElevationService` removed | yes | yes | yes |
| Script | `Remove-Edge.ps1 -Step Uninstall` | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Stable*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdgeDevToolsClient*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.Edge*` (family) | yes | yes | yes |
| App | remove packages matching `MicrosoftEdge*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Beta*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Canary*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdgeDev*` (family) | yes | yes | yes |
| Script | `Remove-Edge.ps1 -Step Folders` | yes | yes | yes |
| Script | `Remove-Edge.ps1 -Step WebView2` | yes | yes | yes |
| Script | `Remove-Edge.ps1 -Step Updater` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Edge` | yes | yes | yes |
| Registry key | delete `HKCR\MSEdgePDF` | yes | yes | yes |
| Registry key | delete `HKCR\MSEdgeMHT` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Clients\StartMenuInternet\Microsoft Edge` | yes | yes | yes |
| Registry | delete `HKLM\SOFTWARE\RegisteredApplications\Microsoft Edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\msedge.exe` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\msedgewebview2.exe` | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate\InstallDefault` = `0` | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate\UpdateDefault` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate\Install{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}` = `1` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate\Update{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}` = `1` | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate\CreateDesktopShortcutDefault` = `0` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\EdgeUpdate\DoNotUpdateToEdgeWithChromium` = `1` | yes | yes | yes |
| Registry | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedge\AppExecutionAlias` | yes | yes | yes |
| Registry | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgebeta\AppExecutionAlias` | yes | yes | yes |
| Registry | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgecanary\AppExecutionAlias` | yes | yes | yes |
| Registry | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgewebview\AppExecutionAlias` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Classes\microsoft-edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Classes\MSEdgeHTM` | yes | yes | yes |
| Registry key | delete `HKCR\microsoft-edge` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdgeDevToolsClient_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Stable_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Beta_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Canary_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | add `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Dev_8wekyb3d8bbwe` | yes | yes | yes |
| Script | `Remove-Edge.ps1 -Step Placeholder` | yes | - | - |
| Script | `Remove-Edge.ps1 -Step Block` | yes | yes | yes |
| Script | `Remove-Edge.ps1 -Step Servers` | yes | yes | yes |

</details>

## 18. `18-updates.yml` (43 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU\NoAutoUpdate` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU\UseWUServer` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\WUServer` = `http://127.0.0.1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\WUStatusServer` = `http://127.0.0.1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\UpdateServiceUrlAlternate` = `http://127.0.0.1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\DoNotConnectToWindowsUpdateInternetLocations` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\DisableWindowsUpdateAccess` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\SetDisableUXWUAccess` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\ExcludeWUDriversInQualityUpdate` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching\SearchOrderConfig` = `0` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\SettingsPageVisibility` = `hide:windowsupdate` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\AUOptions` = `1` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\NoAutoUpdate` = `1` | yes | - | - |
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
| Task | delete folder `\Microsoft\Windows\WindowsUpdate` | yes | - | - |
| Task | delete folder `\Microsoft\Windows\UpdateOrchestrator` | yes | - | - |
| Task | delete folder `\Microsoft\Windows\WaaSMedic` | yes | - | - |
| Task | delete folder `\Microsoft\Windows\rempl` | yes | - | - |
| Script | `Block-WindowsUpdate.ps1 -Step Files` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\UsoClient.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MoUsoCoreWorker.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\usocoreworker.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\wuauclt.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\WaaSMedicAgent.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SIHClient.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\upfc.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotification.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotificationUx.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotifyIcon.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MoNotificationUx.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\Windows10UpgraderApp.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\UpdateAssistant.exe\Debugger` = `%SystemRoot%\System32\taskkill.exe` | yes | - | - |
| Script | `Block-WindowsUpdate.ps1 -Step Servers` | yes | - | - |

</details>

## 19. `19-wallpaper.yml` (2 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `WALLPAPER-APPLY.ps1` | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent\DisableSpotlightCollectionOnDesktop` = `1` | yes | yes | - |

</details>

## 20. `24-shrink.yml` (2 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `Clean-Servicing.ps1 -Step All` | yes | - | - |
| Script | `Trim-ComponentStore.ps1` | yes | - | - |

</details>

## 21. `40-networking.yml` (16 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\EnableICMPRedirect` = `0` | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\NetBT\Parameters\NodeType` = `2` | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient\EnableMulticast` = `0` | yes | yes | - |
| Registry | delete `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters\EnableOplocks` | yes | yes | yes |
| Script | `Set-DevicePower.ps1 -Step Apply` | yes | yes | - |
| Script | `Set-DevicePower.ps1 -Step Restore` | - | - | yes |
| Command | `netsh int tcp set global maxsynretransmissions=2` | yes | - | - |
| Command | `netsh int tcp set global maxsynretransmissions=4` | - | yes | yes |
| Command | `netsh int tcp set supplemental template=Internet congestionprovider=ctcp` | yes | - | - |
| Command | `netsh int tcp set supplemental template=InternetCustom congestionprovider=ctcp` | yes | - | - |
| Command | `netsh int tcp set supplemental template=Internet congestionprovider=cubic` | - | yes | yes |
| Command | `netsh int tcp set supplemental template=InternetCustom congestionprovider=cubic` | - | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters\SMB1` = `0` | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters\AutoShareServer` = `0` | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters\AutoShareWks` = `0` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\DisableStatusMessages` = `1` | yes | yes | - |

</details>

## 22. `41-gaming.yml` (4 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | delete `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters\DefaultReceiveWindow` | yes | yes | yes |
| Registry | delete `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters\DefaultSendWindow` | yes | yes | yes |
| Registry | delete `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters\FastCopyReceiveThreshold` | yes | yes | yes |
| Registry | delete `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters\FastSendDatagramThreshold` | yes | yes | yes |

</details>

## 23. `42-timer.yml` (1 action)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `Set-Timer.ps1 -Step Install` | yes | yes | - |

</details>

## 24. `50-browser.yml` (6 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `Install-Browser.ps1 -Browser brave` | if Brave chosen | if Brave chosen | if Brave chosen |
| Script | `Install-Browser.ps1 -Browser firefox` | if Firefox chosen | if Firefox chosen | if Firefox chosen |
| Script | `Install-Browser.ps1 -Browser chrome` | if Chrome chosen | if Chrome chosen | if Chrome chosen |
| Registry | `HKLM\SOFTWARE\Project Atom\Browser` = `brave` | if Brave chosen | if Brave chosen | if Brave chosen |
| Registry | `HKLM\SOFTWARE\Project Atom\Browser` = `firefox` | if Firefox chosen | if Firefox chosen | if Firefox chosen |
| Registry | `HKLM\SOFTWARE\Project Atom\Browser` = `chrome` | if Chrome chosen | if Chrome chosen | if Chrome chosen |

</details>

## 25. `60-postinstall.yml` (1 action)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `Copy-PostInstall.ps1` | yes | yes | yes |

</details>

## 26. `72-compact.yml` (2 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | `compact.exe /CompactOS:always` | yes | yes | - |
| Script | `Compress-System.ps1` | yes | - | - |

</details>

## 27. `70-final.yml` (48 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Script | `CLEANUP.ps1` | - | - | yes |
| Script | `CLEANUP.ps1 -FullWinSxS` | - | yes | - |
| Script | `CLEANUP.ps1 -FullWinSxS -Extreme` | yes | - | - |
| Task | disable `\Microsoft\Windows\Application Experience\AitAgent` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Application Experience\MareBackup` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser` | yes | - | - |
| Task | disable `\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser Exp` | yes | - | - |
| Task | disable `\Microsoft\Windows\Application Experience\PcaPatchDbTask` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Application Experience\ProgramDataUpdater` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Application Experience\StartupAppTask` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Autochk\Proxy` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Customer Experience Improvement Program\Consolidator` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Feedback\Siuf\DmClient` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Flighting\FeatureConfig\UsageDataFlushing` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Flighting\FeatureConfig\UsageDataReceiver` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Flighting\FeatureConfig\UsageDataReporting` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\PI\Sqm-Tasks` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Windows Error Reporting\QueueReporting` | yes | yes | yes |
| Task | disable `\Microsoft\Windows\Maps\MapsToastTask` | yes | yes | - |
| Task | disable `\Microsoft\Windows\Maps\MapsUpdateTask` | yes | yes | - |
| Task | disable `\Microsoft\Windows\MemoryDiagnostic\ProcessMemoryDiagnosticEvents` | yes | yes | - |
| Task | disable `\Microsoft\Windows\MemoryDiagnostic\RunFullMemoryDiagnostic` | yes | yes | - |
| Task | disable `\Microsoft\Windows\Diagnosis\Scheduled` | yes | yes | - |
| Task | disable `\Microsoft\Windows\Maintenance\WinSAT` | yes | yes | - |
| Task | disable `\Microsoft\Windows\RetailDemo\CleanupOfflineContent` | yes | yes | - |
| Command | `setx DOTNET_CLI_TELEMETRY_OPTOUT 1 /M` | yes | yes | yes |
| Command | `setx POWERSHELL_TELEMETRY_OPTOUT 1 /M` | yes | yes | yes |
| Command | `gpupdate.exe /wait:120` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate` | yes | yes | - |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\DevHomeUpdate` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\BlockedOobeUpdaters` = `["MS_Outlook"]` | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation\Manufacturer` = `Project Atom` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation\Model` = empty | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation\SupportURL` = empty | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\RegisteredOwner` = `Project Atom` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\RegisteredOrganization` = empty | yes | yes | yes |
| Command | `label %SystemDrive% "Project Atom"` | yes | yes | yes |
| Script | `Repair-Winget.ps1` | yes | yes | yes |
| Script | `Set-Shell.ps1 -Step Shortcuts` | yes | yes | yes |
| Script | `Save-State.ps1 -Step After` | yes | yes | yes |
| Script | `Write-Report.ps1` | yes | yes | yes |
| Command | `Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue Start-Sleep -Seconds 2 Start-Process explorer` | yes | yes | yes |
| Script | `CLEANUP.ps1 -Temp` | yes | yes | yes |

</details>
