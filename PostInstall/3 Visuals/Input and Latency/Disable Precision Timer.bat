@echo off
title Disable Precision Timer
echo Disabling Precision Timer...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set useplatformclock false >nul
bcdedit /set useplatformtick no >nul
echo Precision Timer disabled. Restart required.
pause
