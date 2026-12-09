@echo off
title Revert Bluetooth
echo Enabling Bluetooth services...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config BTAGService start= demand >nul
sc config bthserv start= demand >nul
sc config BluetoothUserService start= demand >nul
sc config RmSvc start= demand >nul
sc config BthAvctpSvc start= demand >nul
echo Bluetooth services enabled.
pause
