@echo off
title Revert Print Services
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting Print Services...
for %%s in (Spooler PrintNotify) do ( sc config %%s start= demand >nul 2>&1 )
:: Not manual on a clean Windows
for %%s in (Spooler) do sc config %%s start= auto >nul 2>&1
echo Done.
pause
