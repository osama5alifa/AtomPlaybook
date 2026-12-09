@echo off
title Kill Bloatware Processes

set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Kill Bloatware Processes...
taskkill /F /IM OneDrive.exe >nul 2>&1
taskkill /F /IM SearchApp.exe >nul 2>&1
taskkill /F /IM YourPhone.exe >nul 2>&1
taskkill /F /IM Widgets.exe >nul 2>&1
taskkill /F /IM GameBar.exe >nul 2>&1
taskkill /F /IM GameBarFTServer.exe >nul 2>&1
echo Done.
pause
