@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Disable Reserved Storage via DISM
dism /Online /Set-ReservedStorageState /State:Disabled >nul 2>&1
:: Ensure policy-based disable (extra hardening)
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager" ^
/v ShippedWithReserves /t REG_DWORD /d 0 /f >nul 2>&1
:: Prevent future re-enablement
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\ReserveManager" ^
/v ShippedWithReserves /t REG_DWORD /d 0 /f >nul 2>&1
exit /b
