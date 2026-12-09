@echo off
title Disable Thermal Throttling
echo Setting the cooling policy to fans first...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Cooling policy active: fans speed up before the CPU slows down
powercfg -setacvalueindex scheme_current sub_processor 94d3a615-a899-4ac5-ae2b-e4d8f634367f 1
powercfg -setdcvalueindex scheme_current sub_processor 94d3a615-a899-4ac5-ae2b-e4d8f634367f 1
powercfg /setactive scheme_current
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\94D3A615-A899-4AC5-AE2B-E4D8F634367F" /v "Attributes" /t REG_DWORD /d 0 /f >nul
echo Windows now uses the fans before it slows the CPU.
echo The heat protection inside the CPU stays on. Windows cannot turn it off.
pause
