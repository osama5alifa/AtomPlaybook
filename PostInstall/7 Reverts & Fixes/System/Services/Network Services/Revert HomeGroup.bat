@echo off
title Revert HomeGroup
echo Reverting HomeGroup...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config HomeGroupListener start= demand >nul
sc config HomeGroupProvider start= demand >nul
sc start HomeGroupListener >nul 2>&1
sc start HomeGroupProvider >nul 2>&1
echo HomeGroup reverted.
pause