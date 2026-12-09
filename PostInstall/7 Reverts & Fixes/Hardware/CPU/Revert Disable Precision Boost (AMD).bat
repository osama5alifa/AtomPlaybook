@echo off
title Revert AMD Precision Boost
echo Enabling AMD Precision Boost...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: CPU idle back on (the old version of this file turned it off)
powercfg -setacvalueindex scheme_current sub_processor 5d76a2ca-e8c0-402f-a133-2158492d58ad 0
powercfg -setdcvalueindex scheme_current sub_processor 5d76a2ca-e8c0-402f-a133-2158492d58ad 0
powercfg -setacvalueindex scheme_current sub_processor be337238-0d82-4146-a960-4f3749d470c7 2
powercfg -setdcvalueindex scheme_current sub_processor be337238-0d82-4146-a960-4f3749d470c7 2
powercfg /setactive scheme_current
echo AMD Precision Boost enabled.
pause
