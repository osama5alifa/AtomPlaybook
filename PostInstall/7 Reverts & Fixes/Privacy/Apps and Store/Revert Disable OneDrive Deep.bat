@echo off
title Re-enable OneDrive
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /f >nul 2>&1
echo Done. Note: OneDrive can be reinstalled from the Store.
pause
