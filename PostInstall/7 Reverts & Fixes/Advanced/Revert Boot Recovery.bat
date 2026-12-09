@echo off
title Revert Boot Recovery
echo Reverting Boot Recovery...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set {current} recoveryenabled Yes >nul
bcdedit /set {current} bootstatuspolicy DisplayAllFailures >nul
echo Boot Recovery reverted.
pause