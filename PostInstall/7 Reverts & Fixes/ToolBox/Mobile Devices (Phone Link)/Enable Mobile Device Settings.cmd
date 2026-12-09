@echo off
title Enable Mobile Device Settings
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoConnectedUser" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "4" /f >nul
call :show mobile-devices
taskkill /f /im SystemSettings.exe >nul 2>&1
start ms-settings:mobile-devices
echo Done. You can now connect your phone in Settings.
pause
exit /b

:show
:: show one page in Settings again and keep the rest as it is
powershell -NoProfile -Command "$k='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; $v=[string](Get-ItemProperty $k -EA 0).SettingsPageVisibility; if ($v -notlike 'showonly:*') { $l=@(($v -replace 'hide:','') -split ';' | Where-Object { $_ -and $_ -ne '%~1' }); if ($l.Count) { Set-ItemProperty $k SettingsPageVisibility ('hide:'+($l -join ';')) } else { Remove-ItemProperty $k SettingsPageVisibility -EA 0 } }"
exit /b
