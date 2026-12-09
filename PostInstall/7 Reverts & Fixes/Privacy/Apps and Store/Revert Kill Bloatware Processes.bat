@echo off
title Revert Kill Bloatware Processes - Warning Only
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo ==============================================
echo Cannot undo process termination. Those
echo processes will restart on their own next time
echo they are launched or at system startup.
echo ==============================================
echo Re-launching the killed processes...
start "" "%ProgramFiles%\Microsoft OneDrive\OneDrive.exe" >nul 2>&1
start "" "C:\Windows\System32\SearchApp.exe" >nul 2>&1
start "" "%ProgramFiles%\WindowsApps\Microsoft.YourPhone*\YourPhone.exe" >nul 2>&1
start "" "C:\Program Files\WindowsApps\MicrosoftWindows.Client.*\Widgets.exe" >nul 2>&1
start "" "C:\Program Files\WindowsApps\Microsoft.XboxGamingOverlay*\GameBar.exe" >nul 2>&1
start "" "C:\Program Files\WindowsApps\Microsoft.XboxGamingOverlay*\GameBarFTServer.exe" >nul 2>&1
echo Done. Some processes may auto-start on next login.
pause
