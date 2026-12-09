@echo off
title Disable Turbo Boost Limit
echo Removing the Windows limits on Turbo Boost...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Boost mode aggressive, boost policy 100 percent, no frequency cap
powercfg -setacvalueindex scheme_current sub_processor be337238-0d82-4146-a960-4f3749d470c7 2
powercfg -setdcvalueindex scheme_current sub_processor be337238-0d82-4146-a960-4f3749d470c7 2
powercfg -setacvalueindex scheme_current sub_processor 45bcc044-d885-43e2-8605-ee0ec6e96b59 100
powercfg -setdcvalueindex scheme_current sub_processor 45bcc044-d885-43e2-8605-ee0ec6e96b59 100
powercfg -setacvalueindex scheme_current sub_processor 75b0ae3f-bce0-45a7-8c89-c9611c25e100 0
powercfg -setdcvalueindex scheme_current sub_processor 75b0ae3f-bce0-45a7-8c89-c9611c25e100 0
powercfg /setactive scheme_current
echo Windows limits on Turbo Boost removed. The power limits in the BIOS stay as they are.
pause
