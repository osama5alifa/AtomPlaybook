@echo off
title Disable Notifications
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
set "_bad="
call :svc WpnService 4
sc stop WpnService >nul 2>&1
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f >nul
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v "NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND" /t REG_DWORD /d "0" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications" /v "ToastEnabled" /t REG_DWORD /d "0" /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v "NoCloudApplicationNotification" /t REG_DWORD /d "1" /f >nul
call :hide notifications
call :hide privacy-notifications
:: Windows 10 only. On Windows 11 this also removes the calendar.
for /f "tokens=6 delims=[.] " %%a in ('ver') do if %%a LSS 22000 reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t REG_DWORD /d "1" /f >nul
:: start with /includeuserservice to turn off the per-user service too
if /i "%~1"=="/includeuserservice" (
  reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t REG_DWORD /d "1" /f >nul
  call :svc WpnUserService 4
)
taskkill /f /im SystemSettings.exe >nul 2>&1
taskkill /f /im ShellExperienceHost.exe >nul 2>&1
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe
if defined _bad (
  echo FAILED for:%_bad%. Windows refused the change.
) else (
  echo Done. Restart the PC to finish.
)
pause
exit /b

:svc
:: %1 service name, %2 start type: 1 system, 2 automatic, 3 manual, 4 disabled
reg query "HKLM\SYSTEM\CurrentControlSet\Services\%~1" >nul 2>&1 || exit /b 0
reg add "HKLM\SYSTEM\CurrentControlSet\Services\%~1" /v Start /t REG_DWORD /d %2 /f >nul 2>&1 && exit /b 0
set "_m=demand"
if "%2"=="1" set "_m=system"
if "%2"=="2" set "_m=auto"
if "%2"=="4" set "_m=disabled"
sc config "%~1" start= %_m% >nul 2>&1 && exit /b 0
set "_bad=%_bad% %~1"
exit /b 1

:hide
:: hide one page in Settings and keep the pages that are already hidden
powershell -NoProfile -Command "$k='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; $v=[string](Get-ItemProperty $k -EA 0).SettingsPageVisibility; if ($v -notlike 'showonly:*') { $l=@(($v -replace 'hide:','') -split ';' | Where-Object { $_ -and $_ -ne '%~1' }); $l+='%~1'; if (-not (Test-Path $k)) { New-Item $k -Force | Out-Null }; Set-ItemProperty $k SettingsPageVisibility ('hide:'+($l -join ';')) }"
exit /b
