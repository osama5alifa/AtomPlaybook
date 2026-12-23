@echo off
title Restore Service Start Types from Backup
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: The playbook saves the start type of every service and driver before its first change.
:: Versions before 0.1.2 made no backup, so on a PC that had one the oldest file holds the
:: start types of that version. Services that were deleted stay deleted.
echo This puts all services and drivers back to the oldest backup in C:\Windows\Atom\Backup.
echo The profile you chose will use more memory after this.
choice /c YN /m "Continue"
if errorlevel 2 exit /b
powershell -NoProfile -ExecutionPolicy Bypass -Command "$f=Get-ChildItem ($env:SystemRoot+'\Atom\Backup\services-*.csv') -ErrorAction SilentlyContinue | Sort-Object Name | Select-Object -First 1; if(-not $f){'No backup was found.'; exit 1}; $n=0; $bad=@(); foreach($r in Import-Csv -LiteralPath $f.FullName){ $k='HKLM:\SYSTEM\CurrentControlSet\Services\'+$r.Name; if(-not (Test-Path -LiteralPath $k)){continue}; if((Get-Item -LiteralPath $k).GetValue('Start') -eq [int]$r.Start){continue}; try{Set-ItemProperty -LiteralPath $k -Name Start -Value ([int]$r.Start) -Type DWord -ErrorAction Stop; $n++}catch{$bad+=$r.Name} }; ''+$n+' services put back from '+$f.Name; if($bad){'FAILED for: '+($bad -join ', ')}"
echo Done. Restart the PC.
pause
