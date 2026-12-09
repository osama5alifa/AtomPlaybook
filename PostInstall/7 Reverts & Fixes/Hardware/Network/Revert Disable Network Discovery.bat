@echo off
title Revert Network Discovery
echo Enabling Network Discovery...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation" /v "EnableInsecureGuestLogons" /f >nul 2>&1
sc config FDResPub start= demand >nul
sc config fdHOST start= demand >nul
sc start FDResPub >nul 2>&1
sc start fdHOST >nul 2>&1
echo Network Discovery enabled.
pause
