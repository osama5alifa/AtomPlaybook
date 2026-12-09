@echo off
title Revert Windows Camera Frame Server
echo Reverting Windows Camera Frame Server...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config FrameServer start= demand >nul
sc start FrameServer >nul 2>&1
echo Windows Camera Frame Server reverted.
pause