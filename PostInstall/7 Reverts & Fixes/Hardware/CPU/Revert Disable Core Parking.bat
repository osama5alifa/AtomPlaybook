@echo off
title Revert Core Parking
echo Re-enabling Core Parking...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
powercfg -setacvalueindex scheme_current sub_processor CPMINCORES 100
powercfg -setdcvalueindex scheme_current sub_processor CPMINCORES 10
powercfg -setacvalueindex scheme_current sub_processor CPMAXCORES 100
powercfg -setdcvalueindex scheme_current sub_processor CPMAXCORES 100
powercfg /setactive scheme_current
echo Core Parking re-enabled.
pause
