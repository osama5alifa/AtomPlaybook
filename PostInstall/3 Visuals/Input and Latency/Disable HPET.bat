@echo off
title Disable HPET
echo Disabling High Precision Event Timer...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set disabledynamictick yes >nul
bcdedit /set useplatformtick no >nul
bcdedit /set tscsyncpolicy Enhanced >nul 2>&1
echo HPET disabled. Restart required.
pause
