@echo off
setlocal DisableDelayedExpansion
title Fit Lab 1.1 RC3.1 - Setup
pushd "%~dp0" || exit /b 1
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -STA -NoLogo -NoProfile -File ".\FitLab-Setup.ps1"
set "result=%ERRORLEVEL%"
popd
if not "%result%"=="0" (
  echo.
  echo Setup did not finish. Read the message above or use the manual instructions in README.txt.
  echo VISE releases: https://github.com/letilav0/VISE/releases/latest
)
echo.
pause
exit /b %result%
