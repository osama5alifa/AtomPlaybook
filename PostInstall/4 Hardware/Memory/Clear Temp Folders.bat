@echo off
title Clear Temp Folders
echo Clearing temp folders...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: empties the folders and keeps them, so their access rights stay right
if not defined temp exit /b 1
for %%d in ("%temp%" "%SystemRoot%\Temp" "%SystemRoot%\Prefetch") do if exist "%%~d" (
  del /f /q "%%~d\*" >nul 2>&1
  for /d %%s in ("%%~d\*") do rd /s /q "%%~s" >nul 2>&1
)
echo Temp folders cleared.
pause
