@echo off
title Delete Temporary Files
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo by techiesavi
:: empties the folders and keeps them, so their access rights stay right
if not defined temp exit /b 1
for %%d in ("%temp%" "%SystemRoot%\Temp") do if exist "%%~d" (
  del /f /q "%%~d\*" >nul 2>&1
  for /d %%s in ("%%~d\*") do rd /s /q "%%~s" >nul 2>&1
)
echo Done. Files in use were skipped.
pause
