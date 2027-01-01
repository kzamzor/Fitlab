FIT LAB  |  1.1.0 RC2
Windows x64  /  Offline story mode  /  Release candidate

QUICK START
1. Extract the entire ZIP into its own folder outside your game. Close the game.
2. Run "Install Fit Lab.bat". Choose Browse, Detect builds, or Paste path.
3. Pick the game folder, not plugins or scripts. The installer checks the folder
   itself, native and bin. If it finds several VISE builds, select one by number.
4. Check the two destination paths and press Y. Run setup again for another build.
5. Start the game. Choose Fit Lab in Pause or press Ctrl + Shift + K by default.

REQUIREMENTS
Use a compatible offline Windows build with VISE and its Luau plugin enabled.
Tested baseline: VISE 1.2.5. Official Windows release and installation instructions:
https://github.com/letilav0/VISE/releases/latest

Look for vise_core.dll and the VISE xinput1_4.dll beside the game executable,
plus plugins\vise-luau.asi. A matching VISE installation is required in each build.
An unknown version warning means setup cannot verify compatibility. Verify the
bundle before choosing Y. File checks cannot prove a plugin loads in game.
Disable standalone Modmee or legacy body providers before using Fit Lab.
No VISE download, driver, launcher change, or Wardrobe Studio install is performed.
The standard scripts and plugins directories are required.

IF SETUP DOES NOT RUN
The installer uses Windows PowerShell 5.1 and does not change security policies.
If Windows blocks it, use manual installation. With the game closed, verify
the dependencies above and back up your existing Fit Lab files. Merge only
Files\plugins and Files\scripts into the corresponding folders beside the
game executable. Keep your customized INIs. Never copy the source ZIP into
the game. See FILE-GUIDE.txt for details.

UPDATES AND RECOVERY
Setup verifies the package, skips matching files, keeps existing INIs and
does not touch your profile. Before replacing files, it saves their originals
under %LOCALAPPDATA%\FitLab\Backups in a separate timestamped folder.
Build.txt identifies the target. For a manual rollback, close the game, remove
only the new files named in New-files.txt and copy the matching originals
from Original into the build. Ignore .swap files. A clean install has no originals.
If installation fails, setup attempts to roll back file changes automatically.

UNINSTALL
Select native body on both characters, then exit the game. Restore the backup
as above, or remove only the mod files in Files\FILES.txt if installed manually.
Keep your profile if you may reinstall. Do not remove shared VISE components.

This is a test candidate. See Release-notes.txt for limitations and credits.
The matching source and licenses are included. Distribution clearance is pending.
