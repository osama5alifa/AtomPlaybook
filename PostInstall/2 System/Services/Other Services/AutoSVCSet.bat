@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
setlocal

:: Get total RAM in GB (integer)
for /f %%A in ('powershell -NoProfile -Command "[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB)"') do set RAMGB=%%A
if not defined RAMGB exit /b 1

:: Default value (all values are hex)
set VALUE=400000

:: Set according to table
if %RAMGB% GEQ 6  set VALUE=600000
if %RAMGB% GEQ 8  set VALUE=800000
if %RAMGB% GEQ 12 set VALUE=C00000
if %RAMGB% GEQ 16 set VALUE=1000000
if %RAMGB% GEQ 24 set VALUE=1800000
if %RAMGB% GEQ 32 set VALUE=2000000
if %RAMGB% GEQ 64 set VALUE=4000000

:: Apply to Registry silently
REG ADD "HKLM\SYSTEM\CurrentControlSet\Control" /v SvcHostSplitThresholdInKB /t REG_DWORD /d 0x%VALUE% /f >nul 2>&1

endlocal
exit
