@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Puts fvevol first and keeps the other volume filters
powershell -NoProfile -Command "$k='HKLM:\SYSTEM\CurrentControlSet\Control\Class\{71a27cdd-812a-11d0-bec7-08002be2092f}'; $f=@((Get-ItemProperty $k).LowerFilters | Where-Object {$_ -and $_ -ne 'fvevol'}); Set-ItemProperty $k LowerFilters ([string[]](@('fvevol')+$f)) -Type MultiString"
reg add "HKLM\SYSTEM\CurrentControlSet\Services\fvevol" /v "Start" /t REG_DWORD /d "0" /f
