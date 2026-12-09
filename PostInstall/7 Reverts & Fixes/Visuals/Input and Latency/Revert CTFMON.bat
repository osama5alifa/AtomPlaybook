@echo off
title Revert CTFMON
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting CTFMON...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "ctfmon" /f >nul 2>&1
echo Done.
pause
