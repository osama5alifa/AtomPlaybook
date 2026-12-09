@echo off
title Revert Remote Registry
echo Reverting Remote Registry...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config RemoteRegistry start= disabled >nul
sc stop RemoteRegistry >nul 2>&1
echo Remote Registry is disabled. That is the Windows default.
pause