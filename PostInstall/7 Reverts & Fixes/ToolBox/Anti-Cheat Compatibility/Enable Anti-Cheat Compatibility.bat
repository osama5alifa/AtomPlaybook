@echo off
title Enable Anti-Cheat Compatibility
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
bcdedit /set nx OptIn >nul
powershell -NoProfile -Command "Set-ProcessMitigation -System -Enable DEP,EmulateAtlThunks,SEHOP,BottomUp,HighEntropy,CFG"
echo Done. Restart the PC to finish.
pause
exit /b
