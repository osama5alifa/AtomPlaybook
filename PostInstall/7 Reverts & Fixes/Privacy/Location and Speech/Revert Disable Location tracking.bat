@echo off
title Re-enable Location Tracking
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
for %%v in (DisableLocation DisableLocationScripting DisableWindowsLocationProvider) do reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v %%v /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location" /v Value /t REG_SZ /d Allow /f >nul 2>&1
sc config lfsvc start= demand >nul 2>&1
echo Done.
pause
