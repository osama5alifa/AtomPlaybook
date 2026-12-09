@echo off
title Revert Offline Files
echo Reverting Offline Files...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config CscService start= demand >nul
sc start CscService >nul 2>&1
echo Offline Files reverted.
pause