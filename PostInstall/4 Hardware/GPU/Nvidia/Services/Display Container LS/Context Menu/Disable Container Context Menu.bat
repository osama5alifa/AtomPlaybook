@echo off
title Disable Container Context Menu
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg delete "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer" /f >nul 2>&1
echo NVIDIA Container menu removed from the desktop right-click menu.
pause
exit /b
