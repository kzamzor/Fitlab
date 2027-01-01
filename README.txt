FIT LAB  |  1.1.0 RC3.1
Windows x64  /  Offline story mode  /  Release candidate

QUICK START
1. Extract the entire ZIP into its own folder outside your game. Close the game.
2. Run "Install Fit Lab.bat". Choose Browse, Detect builds, or Paste path.
3. Pick the game folder, not plugins or scripts. The installer checks the folder
   itself, native and bin. If it finds several VISE builds, select one by number.
4. Check the two destination paths and press Y. Run setup again for another build.
5. Start the game. Choose Fit Lab in Pause or press Ctrl + Shift + K by default.

INPUT GUIDE
The menu follows your most recent input. VISE identifies the controller family.
DualSense uses Create and DualShock uses Share. A controller translated to
Xbox by Windows or remapping software may show Xbox prompts.

Action                  PlayStation        Xbox              Keyboard
Open                    Pause > Fit Lab   Pause > Fit Lab   Ctrl + Shift + K
Previous / next page    L1 / R1            LB / RB           Shift+Tab / Tab
Select or adjust        D-pad / left stick D-pad / left stick Arrows
Confirm action          Cross              A                 Enter
Compare native body     Hold Square        Hold X            B toggles
Reset row               Triangle           Y                 Delete
Native body reset       L1 + Triangle      LB + Y            Home twice
Orbit / zoom            Right stick, L2/R2 Right stick, LT/RT WASD, +/-
Centre                  R3                 RS click          R
Help                    L1 + R3            LB + RS click     F1
Back or close           Circle             B                 Esc

Use Compare outside Help. Hold the button while looking at the native body,
then release to return to the edited shape. Keyboard users press B again.
Compare does not force a wardrobe texture refresh. A cached skin may remain
visible. In Help, Square or X loads saved slot 1 instead.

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

RC3 adds automatic controller and keyboard prompts and Compare cleanup on Help. Native components remain unchanged.

RC3.1 | Help and map input patch
With Fit Lab open, hold LB and click the right stick on Xbox, or hold L1 and
press R3 on PlayStation. Press the same combo again to return, or use B / Circle.
On keyboard press F1. The original View, Create and Share shortcuts remain
available. If your launcher handles these separately, use the stick combo.
The patch suppresses native pause and map actions only inside the editor.
