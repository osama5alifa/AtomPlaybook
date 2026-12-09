@echo off
title Disable C-States
echo Disabling C-States...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Deepest idle state allowed: C1
powercfg -setacvalueindex scheme_current sub_processor 9943e905-9a30-4ec1-9b99-44dd3b76f7a2 1
powercfg -setdcvalueindex scheme_current sub_processor 9943e905-9a30-4ec1-9b99-44dd3b76f7a2 1
powercfg /setactive scheme_current
echo C-States deeper than C1 disabled.
pause
