@echo off
title Revert BCDEdit Advanced
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting BCDEdit Advanced Settings...
bcdedit /set hypervisorlaunchtype auto
powershell -Command "Enable-MMAgent -PageCombining"
bcdedit /set disabledynamictick no
bcdedit /deletevalue useplatformtick
bcdedit /deletevalue tscsyncpolicy
bcdedit /set {current} forcefipscrypto no
reg delete "HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\0000" /v EnableUlps /f >nul 2>&1
echo Done.
pause
