@echo off
title Re-enable Xbox
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /f >nul 2>&1
for %%s in (XboxGipSvc XblAuthManager XblGameSave XboxNetApiSvc BcastDVRUserService) do sc config %%s start= demand >nul 2>&1
echo Done.
pause
