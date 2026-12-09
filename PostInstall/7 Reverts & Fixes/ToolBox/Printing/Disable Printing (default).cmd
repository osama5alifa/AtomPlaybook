@echo off
title Disable Printing (default)
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
set "_bad="
:: Print in the right-click menu
reg add "HKCR\SystemFileAssociations\image\shell\print" /v "ProgrammaticAccessOnly" /t REG_SZ /d "" /f >nul
for %%a in (batfile cmdfile docxfile fonfile htmlfile inffile inifile JSEFile otffile pfmfile regfile rtffile ttcfile ttffile txtfile VBEFile VBSFile WSFFile) do reg add "HKCR\%%a\shell\print" /v "ProgrammaticAccessOnly" /t REG_SZ /d "" /f >nul
for /f "tokens=6 delims=[.] " %%a in ('ver') do if %%a GEQ 22000 for %%k in (Print PrintTo) do (
  reg add "HKCR\AppX4ztfk9wxr86nxmzzq47px0nh0e58b8fw\Shell\%%k" /v "LegacyDisable" /t REG_SZ /d "" /f >nul
  reg add "HKCR\AppX4ztfk9wxr86nxmzzq47px0nh0e58b8fw\Shell\%%k" /v "ProgrammaticAccessOnly" /t REG_SZ /d "" /f >nul
  reg add "HKCR\AppX4ztfk9wxr86nxmzzq47px0nh0e58b8fw\Shell\%%k" /v "HideBasedOnVelocityId" /t REG_DWORD /d "6527944" /f >nul
)
for %%s in (Spooler PrintWorkflowUserSvc) do call :svc %%s 4
call :hide printers
echo Turning off the printing features. This can take a few minutes...
for %%f in (Printing-Foundation-Features Printing-Foundation-InternetPrinting-Client Printing-XPSServices-Features Printing-PrintToPDFServices-Features) do dism /Online /Disable-Feature /FeatureName:%%f /NoRestart >nul
if defined _bad (
  echo FAILED for:%_bad%. Windows refused the change.
) else (
  echo Done. Restart the PC to finish.
)
pause
exit /b

:svc
:: %1 service name, %2 start type: 1 system, 2 automatic, 3 manual, 4 disabled
reg query "HKLM\SYSTEM\CurrentControlSet\Services\%~1" >nul 2>&1 || exit /b 0
reg add "HKLM\SYSTEM\CurrentControlSet\Services\%~1" /v Start /t REG_DWORD /d %2 /f >nul 2>&1 && exit /b 0
set "_m=demand"
if "%2"=="1" set "_m=system"
if "%2"=="2" set "_m=auto"
if "%2"=="4" set "_m=disabled"
sc config "%~1" start= %_m% >nul 2>&1 && exit /b 0
set "_bad=%_bad% %~1"
exit /b 1

:hide
:: hide one page in Settings and keep the pages that are already hidden
powershell -NoProfile -Command "$k='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; $v=[string](Get-ItemProperty $k -EA 0).SettingsPageVisibility; if ($v -notlike 'showonly:*') { $l=@(($v -replace 'hide:','') -split ';' | Where-Object { $_ -and $_ -ne '%~1' }); $l+='%~1'; if (-not (Test-Path $k)) { New-Item $k -Force | Out-Null }; Set-ItemProperty $k SettingsPageVisibility ('hide:'+($l -join ';')) }"
exit /b
