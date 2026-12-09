@echo off
title Disable Anti-Cheat Compatibility (default)
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo This turns off DEP and exploit protection. FACEIT, Vanguard and other anti-cheats may refuse to start.
choice /c YN /n /m "Continue? (Y/N): "
if errorlevel 2 exit /b
bcdedit /set nx AlwaysOff >nul
powershell -NoProfile -Command "Set-ProcessMitigation -System -Disable DEP,EmulateAtlThunks,SEHOP,BottomUp,HighEntropy,CFG"
echo Done. Restart the PC to finish.
pause
exit /b
