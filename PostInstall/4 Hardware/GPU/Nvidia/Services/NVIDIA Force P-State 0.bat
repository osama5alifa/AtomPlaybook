@echo off
title NVIDIA Force P-State 0
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
powershell -NoProfile -Command "$n=0; Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -EA 0 | Where-Object { $_.GetValue('ProviderName') -eq 'NVIDIA' } | ForEach-Object { Set-ItemProperty $_.PSPath DisableDynamicPstate 1 -Type DWord; $n++ }; if (-not $n) { exit 1 }" || ( echo No NVIDIA graphics card found. & pause & exit /b 1 )
echo The NVIDIA card now stays in P-State 0: full clocks, more heat and power use. Restart the PC to finish.
pause
exit /b
