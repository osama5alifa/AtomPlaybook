@echo off
title Disable Touch Keyboard
echo Disabling Touch Keyboard...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config TabletInputService start= disabled >nul
sc stop TabletInputService >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\TabletPC" /v "PreventHandwritingDataSharing" /t REG_DWORD /d 1 /f >nul
echo Touch Keyboard disabled.
pause
