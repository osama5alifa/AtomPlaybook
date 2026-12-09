@echo off
title Revert Connected User Experiences
echo Reverting Connected User Experiences...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config diagtrack start= auto >nul
sc start diagtrack >nul 2>&1
sc config dmwappushservice start= demand >nul
sc start dmwappushservice >nul 2>&1
echo Connected User Experiences reverted.
pause
