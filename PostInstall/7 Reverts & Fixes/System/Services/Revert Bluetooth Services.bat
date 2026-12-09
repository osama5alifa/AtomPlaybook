@echo off
title Revert Bluetooth Services
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting Bluetooth Services...
for %%s in (BTAGService bthserv BthAvctpSvc BluetoothUserService) do ( sc config %%s start= demand >nul 2>&1 )
echo Done.
pause
