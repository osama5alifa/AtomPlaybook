@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: new drivers keep nvidia-smi in System32, old ones in NVSMI
set "_smi=%SystemRoot%\System32\nvidia-smi.exe"
if not exist "%_smi%" set "_smi=%ProgramFiles%\NVIDIA Corporation\NVSMI\nvidia-smi.exe"
if exist "%_smi%" ( "%_smi%" -acp 0 ) else ( echo nvidia-smi.exe was not found. Install the NVIDIA driver first. )
pause
