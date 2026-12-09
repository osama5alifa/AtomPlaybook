@echo off
title Revert Windows Update Services
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Revert Windows Update Services...
sc config "wuauserv" start= demand >nul 2>&1
sc config "UsoSvc" start= auto >nul 2>&1
sc config "WaaSMedicSvc" start= demand >nul 2>&1
sc start wuauserv >nul 2>&1
echo Done. Restart the PC.
pause
