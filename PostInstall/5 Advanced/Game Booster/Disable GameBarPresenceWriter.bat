@echo off
title Disable GameBarPresenceWriter
:: Xbox Game Bar starts gamebarpresencewriter.exe by itself. This stops it.
:: To turn it back on, change "/d 0" to "/d 1" and run this again.
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
set "_ns=%~dp0..\Services and Debloat\Services Lab\!NSudo.exe"
set "_k=HKLM\SOFTWARE\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Gaming.GameBar.PresenceServer.Internal.PresenceWriter"
if not exist "%_ns%" (
  echo !NSudo.exe was not found in 5 Advanced\Services and Debloat\Services Lab. It is needed, because TrustedInstaller owns this key.
  pause
  exit /b 1
)
"%_ns%" -U:T -P:E -ShowWindowMode:Hide -Wait reg.exe add "%_k%" /v ActivationType /t REG_DWORD /d 0 /f
reg query "%_k%" /v ActivationType
pause
