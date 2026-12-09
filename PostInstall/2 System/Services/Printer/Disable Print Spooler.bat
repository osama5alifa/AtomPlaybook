@echo off
title Disable Print Spooler
echo Disabling Print Spooler...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config Spooler start= disabled >nul
sc stop Spooler >nul 2>&1
echo Print Spooler disabled.
pause
