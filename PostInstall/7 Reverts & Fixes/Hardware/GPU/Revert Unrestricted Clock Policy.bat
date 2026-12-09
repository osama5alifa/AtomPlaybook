@echo off
title Revert Unrestricted Clock Policy
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Revert Unrestricted Clock Policy...
set "_smi=%SystemRoot%\System32\nvidia-smi.exe"
if not exist "%_smi%" set "_smi=%ProgramFiles%\NVIDIA Corporation\NVSMI\nvidia-smi.exe"
if exist "%_smi%" ( "%_smi%" -acp 1 ) else ( echo nvidia-smi.exe was not found. Install the NVIDIA driver first. )
echo Done. Restart the PC.
pause
