@echo off
title Disable Mobile Device Settings (default)
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v "NoConnectedUser" /t REG_DWORD /d "1" /f >nul
call :hide mobile-devices
choice /c YN /n /m "Remove the Phone Link app? (Y/N): "
if not errorlevel 2 powershell -NoProfile -Command "Get-AppxPackage -AllUsers Microsoft.YourPhone* | Remove-AppxPackage -AllUsers"
choice /c YN /n /m "Disable Store auto-updates? (Y/N): "
if errorlevel 2 ( reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "4" /f >nul ) else ( reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate" /v "AutoDownload" /t REG_DWORD /d "2" /f >nul )
echo Done.
pause
exit /b

:hide
:: hide one page in Settings and keep the pages that are already hidden
powershell -NoProfile -Command "$k='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; $v=[string](Get-ItemProperty $k -EA 0).SettingsPageVisibility; if ($v -notlike 'showonly:*') { $l=@(($v -replace 'hide:','') -split ';' | Where-Object { $_ -and $_ -ne '%~1' }); $l+='%~1'; if (-not (Test-Path $k)) { New-Item $k -Force | Out-Null }; Set-ItemProperty $k SettingsPageVisibility ('hide:'+($l -join ';')) }"
exit /b
