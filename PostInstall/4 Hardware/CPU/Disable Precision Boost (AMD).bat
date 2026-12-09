@echo off
title Disable AMD Precision Boost
echo Disabling AMD Precision Boost...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Processor boost mode off
powercfg -setacvalueindex scheme_current sub_processor be337238-0d82-4146-a960-4f3749d470c7 0
powercfg -setdcvalueindex scheme_current sub_processor be337238-0d82-4146-a960-4f3749d470c7 0
powercfg /setactive scheme_current
echo AMD Precision Boost disabled.
pause
