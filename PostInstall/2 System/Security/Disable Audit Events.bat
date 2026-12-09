@echo off
title Disable Audit Events

set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disable Audit Events...
auditpol /set /subcategory:"Process Termination" /success:disable /failure:enable
auditpol /set /subcategory:"RPC Events" /success:disable /failure:enable
auditpol /set /subcategory:"Filtering Platform Connection" /success:disable /failure:enable
auditpol /set /subcategory:"DPAPI Activity" /success:disable /failure:disable
auditpol /set /subcategory:"IPsec Driver" /success:disable /failure:enable
auditpol /set /subcategory:"Other System Events" /success:disable /failure:enable
auditpol /set /subcategory:"Security State Change" /success:disable /failure:enable
auditpol /set /subcategory:"Security System Extension" /success:disable /failure:enable
auditpol /set /subcategory:"System Integrity" /success:disable /failure:enable
echo Done.
pause
