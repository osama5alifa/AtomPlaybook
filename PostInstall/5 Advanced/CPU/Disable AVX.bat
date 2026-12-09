@echo off
title Disable AVX
echo WARNING: Disabling AVX may cause compatibility issues!
echo Disabling AVX...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "DisableAvx" /t REG_DWORD /d 1 /f >nul 2>&1
echo AVX disabled. Restart required.
pause
