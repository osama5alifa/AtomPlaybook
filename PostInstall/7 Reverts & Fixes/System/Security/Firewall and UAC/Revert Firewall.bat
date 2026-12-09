@echo off
title Revert Firewall
echo Reverting Windows Firewall...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
netsh advfirewall set allprofiles state on >nul
sc config mpssvc start= auto >nul
sc start mpssvc >nul 2>&1
sc config mpsdrv start= auto >nul
sc start mpsdrv >nul 2>&1
echo Firewall reverted.
pause