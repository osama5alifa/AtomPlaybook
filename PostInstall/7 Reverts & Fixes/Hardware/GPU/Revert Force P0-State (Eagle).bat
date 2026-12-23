@echo off
title Revert Force P0-State (Eagle)
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Revert Force P0-State (Eagle)...
for /f "delims=" %%i in ('powershell -NoProfile -Command "@((Get-CimInstance Win32_VideoController).PNPDeviceID) -like 'PCI*'"') do (
  for /f "tokens=2,*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Enum\%%i" /v Driver 2^>nul ^| find "{"') do (
    reg delete "HKLM\SYSTEM\CurrentControlSet\Control\Class\%%b" /v "DisableDynamicPstate" /f >nul 2>&1
  )
)
echo Done. Restart the PC.
pause
