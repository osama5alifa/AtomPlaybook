@echo off
title Re-enable Customer Experience Improvement
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config wersvc start= demand >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\SQMClient\Windows" /v CEIPEnable /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\AppV\CEIP" /v CEIPEnable /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\SQMClient\Windows" /v CEIPEnable /f >nul 2>&1
sc config DiagTrack start= auto >nul 2>&1
echo Done.
pause
