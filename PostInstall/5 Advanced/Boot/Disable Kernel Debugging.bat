@echo off
title Disable Kernel Debugging
echo Disabling Kernel Debugging...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /debug off >nul
bcdedit /dbgsettings none >nul
echo Kernel Debugging disabled.
pause
