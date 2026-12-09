@echo off
title Disable Network Discovery
echo Disabling Network Discovery...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation" /v "EnableInsecureGuestLogons" /t REG_DWORD /d 0 /f >nul
sc config FDResPub start= disabled >nul 2>&1
sc config fdHOST start= disabled >nul 2>&1
sc stop FDResPub >nul 2>&1
sc stop fdHOST >nul 2>&1
echo Network Discovery disabled.
pause
