@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Fit Lab 1.1.0 RC4.6
pushd "%~dp0" || exit /b 1
set "localRoot=%LOCALAPPDATA%"
set "result=1"
echo Fit Lab RC4.6 - Install or update
echo Close the game first. Extract the entire ZIP before running this file.
echo Enter the folder that contains vise_core.dll, usually native or bin.
echo Do not choose plugins or scripts. Leave blank to cancel.
set "target="
set /p "target=Build folder: "
if not defined target goto cancel
setlocal EnableDelayedExpansion
set "target=!target:"=!"
if not defined target goto cancel
if not exist "!target!\vise_core.dll" goto missing
if not exist "!target!\plugins\vise-luau.asi" goto missing
if not exist "!target!\xinput1_4.dll" goto missing
if not defined localRoot goto fail
for %%F in (modmee.asi lucia_mandy.asi lucia-shape.asi LuciaAtelier.asi) do if exist "!target!\plugins\%%F" (
 echo Conflicting plugin found: %%F. Disable it before installing.
 goto finish
)

set "files=plugins\CharacterAtelier.asi plugins\FitLabRow.asi plugins\FitLabSurface.asi plugins\CharacterAtelier\jason.ini plugins\CharacterAtelier\presets.ini plugins\FitLabSurface_core\FitLabSurface_core.dll scripts\character_atelier.luau scripts\fitlab_vice\BarlowCondensed-ExtraBoldItalic.ttf scripts\fitlab_vice\BarlowCondensed-SemiBold.ttf scripts\fitlab_vice\OFL.txt scripts\fitlab_vice\tab-0.png scripts\fitlab_vice\tab-1.png scripts\fitlab_vice\tab-2.png scripts\fitlab_vice\tab-3.png scripts\fitlab_vice\tab-4.png scripts\fitlab_vice\tab-5.png"
for %%F in (!files!) do (
 if not exist "Files\%%F" goto badzip
 if exist "!target!\%%F\" goto fail
)
echo Destination: !target!
echo Existing INI files and saved profiles will be kept.
set "answer="
set /p "answer=Continue? [Y/N] "
if /i not "!answer!"=="Y" goto cancel
set /a tries=0
:choosebackup
set /a tries+=1
if !tries! GTR 10 goto fail
set "backup=!localRoot!\FitLab\Backups\RC4.6-!RANDOM!-!RANDOM!-!RANDOM!"
if exist "!backup!" goto choosebackup
mkdir "!backup!\Original" || goto fail
echo Backup: !backup!
> "!backup!\Build.txt" echo(!target!
for %%D in (plugins scripts plugins\CharacterAtelier plugins\FitLabSurface_core scripts\fitlab_vice) do (
 if not exist "!backup!\Original\%%D\" mkdir "!backup!\Original\%%D" || goto fail
 if not exist "!target!\%%D\" mkdir "!target!\%%D" || goto fail
)
for %%F in (!files!) do (
 if exist "!target!\%%F" (
  copy /b /y "!target!\%%F" "!backup!\Original\%%F" >nul || goto fail
  "%SystemRoot%\System32\fc.exe" /b "!target!\%%F" "!backup!\Original\%%F" >nul || goto fail
 ) else (
  >>"!backup!\New-files.txt" echo %%F
 )
)
for %%F in (!files!) do (
 set "keep="
 if /i "%%~xF"==".ini" if exist "!target!\%%F" set "keep=1"
 if not defined keep (
  copy /b /y "Files\%%F" "!target!\%%F" >nul || goto rollback
  "%SystemRoot%\System32\fc.exe" /b "Files\%%F" "!target!\%%F" >nul || goto rollback
 )
)
for %%F in (!files!) do (
 if not exist "!target!\%%F" goto rollback
 if /i not "%%~xF"==".ini" "%SystemRoot%\System32\fc.exe" /b "Files\%%F" "!target!\%%F" >nul || goto rollback
)
echo Fit Lab RC4.6 verified all 16 files. Open Fit Lab from Pause.
set "result=0"
goto finish
:rollback
echo Copy failed. Close the game. Restoring replaced files.
for %%F in (!files!) do if exist "!backup!\Original\%%F" (
 copy /b /y "!backup!\Original\%%F" "!target!\%%F" >nul || echo Restore manually: %%F
)
echo Check the backup and New-files.txt for any partial additions.
goto finish
:missing
echo Missing VISE components or wrong directory. Install the matching VISE Windows
echo runner with Luau first. Tested on 1.2.5.
echo https://github.com/letilav0/VISE/releases/latest
goto finish
:incomplete
echo This update requires an existing Fit Lab installation. Use the full ZIP.
goto finish
:badzip
echo Missing files. Extract the entire ZIP to a separate folder.
goto finish
:fail
echo Setup could not prepare the backup or destination. Check the path and access.
goto finish
:cancel
echo Cancelled. No files copied.
:finish
popd
echo.
pause
exit /b %result%
