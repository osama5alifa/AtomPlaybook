@echo off
title Disable WMP Network Sharing
echo Disabling Windows Media Player Network Sharing...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config WMPNetworkSvc start= disabled >nul
sc stop WMPNetworkSvc >nul 2>&1
echo WMP Network Sharing disabled.
pause
