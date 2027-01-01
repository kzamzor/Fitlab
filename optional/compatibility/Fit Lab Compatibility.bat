@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Fit Lab - Optional NPC compatibility
echo Close the game first. Extract all files from the ZIP.
echo This changes one setting in the selected mod. Experimental.
echo.
"%SystemRoot%\System32\cscript.exe" //nologo //E:JScript "%~dp0Compatibility.js"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Setup could not finish. See README.txt for manual instructions.
pause
exit /b 1
