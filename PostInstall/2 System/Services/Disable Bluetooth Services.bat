@echo off
title Disable Bluetooth Services

set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disable Bluetooth Services...
for %%s in (BTAGService bthserv BthAvctpSvc BluetoothUserService) do (
    sc stop %%s >nul 2>&1 & sc config %%s start= disabled >nul 2>&1
)
echo Done.
pause
