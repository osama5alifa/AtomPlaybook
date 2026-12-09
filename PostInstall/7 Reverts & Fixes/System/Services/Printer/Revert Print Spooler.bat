@echo off
title Revert Print Spooler
echo Reverting Print Spooler...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config Spooler start= auto >nul
sc config PrintNotify start= demand >nul 2>&1
sc start Spooler >nul 2>&1
echo Print Spooler reverted.
pause