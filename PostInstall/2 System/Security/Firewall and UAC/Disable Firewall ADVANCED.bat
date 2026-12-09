@echo off
title Disable Firewall
echo WARNING: Disabling Firewall reduces security!
echo Disabling Windows Firewall...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
netsh advfirewall set allprofiles state off >nul
sc config mpssvc start= disabled >nul
sc stop mpssvc >nul 2>&1
sc config mpsdrv start= disabled >nul
sc stop mpsdrv >nul 2>&1
echo Firewall disabled.
pause
