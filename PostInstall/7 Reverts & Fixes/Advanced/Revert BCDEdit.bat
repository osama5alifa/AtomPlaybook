@echo off
title Revert BCDEdit
echo Reverting BCD settings...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /deletevalue {current} disabledynamictick >nul 2>&1
bcdedit /deletevalue {current} useplatformtick >nul 2>&1
bcdedit /deletevalue {current} tscsyncpolicy >nul 2>&1
bcdedit /set {current} bootmenupolicy standard >nul
bcdedit /set {current} quietboot no >nul
bcdedit /set {current} bootux enabled >nul
bcdedit /timeout 30 >nul
echo BCD settings reverted.
pause