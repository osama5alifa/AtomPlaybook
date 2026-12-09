@echo off
title Revert Clear Temp Folders
echo Temp folders cleared - nothing to restore.
echo This reverts the clearing action by ensuring folders exist.
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
md "%temp%" >nul 2>&1
md C:\Windows\Temp >nul 2>&1
md C:\Windows\Prefetch >nul 2>&1
echo Temp folders verified.
pause
