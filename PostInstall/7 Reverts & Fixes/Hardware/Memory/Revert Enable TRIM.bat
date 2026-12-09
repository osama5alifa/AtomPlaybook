@echo off
title Revert TRIM
echo Setting TRIM to the Windows default...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
fsutil behavior set DisableDeleteNotify 0 >nul
echo TRIM is on. That is the Windows default.
pause
