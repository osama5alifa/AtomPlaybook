@echo off
title Revert Touch Keyboard
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting Touch Keyboard...
sc config TabletInputService start= demand >nul
reg delete "HKLM\SOFTWARE\Policies\Microsoft\TabletPC" /v "PreventHandwritingDataSharing" /f >nul 2>&1
echo Done.
pause
