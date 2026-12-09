@echo off
title Disable AMD Cool'n'Quiet
echo Disabling AMD Cool'n'Quiet...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Minimum processor state 100 percent: the CPU does not clock down
powercfg -setacvalueindex scheme_current sub_processor 893dee8e-2bef-41e0-89c6-b55d0929964c 100
powercfg -setdcvalueindex scheme_current sub_processor 893dee8e-2bef-41e0-89c6-b55d0929964c 100
powercfg /setactive scheme_current
echo AMD Cool'n'Quiet disabled.
pause
