@echo off
title Disable Boot GUI
echo Disabling Boot GUI...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set {current} quietboot yes >nul
bcdedit /set {current} bootux disabled >nul
bcdedit /set {current} bootmenupolicy legacy >nul
echo Boot GUI disabled.
pause
