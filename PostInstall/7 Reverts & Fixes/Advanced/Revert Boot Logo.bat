@echo off
title Revert Boot Logo
echo Reverting Boot Logo...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set {current} quietboot no >nul
bcdedit /set {current} bootux enabled >nul
echo Boot Logo reverted.
pause