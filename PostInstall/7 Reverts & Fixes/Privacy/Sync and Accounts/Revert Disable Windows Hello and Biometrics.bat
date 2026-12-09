@echo off
title Re-enable Windows Hello and Biometrics
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Biometrics" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\PassportForWork" /v Enabled /f >nul 2>&1
for %%s in (NgcSvc NgcCtnrSvc WbioSrvc) do ( sc config %%s start= demand >nul 2>&1 )
echo Done.
pause
