@echo off
title Revert C-States
echo Enabling C-States...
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
powercfg -setacvalueindex scheme_current sub_processor 9943e905-9a30-4ec1-9b99-44dd3b76f7a2 0
powercfg -setdcvalueindex scheme_current sub_processor 9943e905-9a30-4ec1-9b99-44dd3b76f7a2 0
powercfg /setactive scheme_current
echo C-States enabled.
pause
