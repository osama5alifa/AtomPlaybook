@echo off
title Enable Ultimate Performance Power Plan
echo Enabling Ultimate Performance Power Plan...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: own copy of the plan, so it can be found again
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 a70a0505-0a70-4a70-8a70-a70a05a70a05 >nul 2>&1
powercfg /setactive a70a0505-0a70-4a70-8a70-a70a05a70a05 >nul 2>&1 && (
    echo Ultimate Performance Power Plan enabled.
) || (
    echo FAILED. This PC does not offer the Ultimate Performance plan.
)
pause
