@echo off
title Revert Network Sharing Services
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting Network Sharing Services...
for %%s in (RemoteAccess SharedAccess lltdsvc SSDPSRV Browser PNRPsvc P2PImSv P2PSvc PolicyAgent) do ( sc config %%s start= demand >nul 2>&1 )
sc config RemoteAccess start= disabled >nul 2>&1
echo Done.
pause
