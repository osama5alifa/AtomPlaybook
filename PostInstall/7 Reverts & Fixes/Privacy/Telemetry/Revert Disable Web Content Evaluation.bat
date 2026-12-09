@echo off
title Revert Disable Web Content Evaluation
echo Re-enabling Web Content Evaluation...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\AppHost" /v "ContentEvaluation" /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost" /v "EnableWebContentEvaluation" /f >nul 2>&1
echo Done.
pause
