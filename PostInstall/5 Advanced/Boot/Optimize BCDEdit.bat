@echo off
title Optimize BCDEdit
echo Optimizing BCD settings...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set {current} disabledynamictick yes >nul
bcdedit /set {current} useplatformtick no >nul
bcdedit /set {current} tscsyncpolicy Enhanced >nul 2>&1
bcdedit /set {current} bootmenupolicy legacy >nul
bcdedit /set {current} quietboot yes >nul
bcdedit /set {current} bootux disabled >nul
bcdedit /timeout 3 >nul
echo BCD settings optimized.
pause
