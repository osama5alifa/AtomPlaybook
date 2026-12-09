@echo off
title Revert Certificate Propagation
echo Reverting Certificate Propagation...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config CertPropSvc start= demand >nul
sc start CertPropSvc >nul 2>&1
echo Certificate Propagation reverted.
pause