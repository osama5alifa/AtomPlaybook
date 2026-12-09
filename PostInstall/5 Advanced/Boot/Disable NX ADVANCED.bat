@echo off
title Disable NX (No Execute)
echo WARNING: Disabling NX reduces security!
echo Disabling NX...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set {current} nx AlwaysOff >nul
echo NX disabled. Restart required.
pause
