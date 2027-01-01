Fit Lab 1.1.0 RC4.5 | Windows x64 | Offline story mode

REQUIREMENTS
Install the matching Windows VISE runner with Luau first. VISE 1.2.6 in-game verification is pending.
https://github.com/letilav0/VISE/releases/latest
Use the standard plugins and scripts folders. Do not run a second body or
Surface provider such as Modmee alongside Fit Lab. Wardrobe Studio is optional.
This download does not contain VISE.

FULL OR PATCH
Use the full ZIP for a new installation, an older version, or missing files.
The patch updates an existing complete RC3.1 or later Fit Lab preview.
It replaces CharacterAtelier.asi, FitLabRow.asi and character_atelier.luau.
The Surface loader, core, default INIs, fonts and icons are unchanged.

INSTALL
1. Close the game. Extract the entire ZIP into its own folder outside the game.
2. Locate the exact folder containing vise_core.dll, xinput1_4.dll and plugins.
   On Tequila this is typically the native folder. On other builds it may be bin.
3. Run Install Fit Lab.bat (full) or Update Fit Lab.bat (patch).
   Paste that folder path, press Enter, verify the destination and type Y.
   There is no automatic search, PowerShell installer or setup executable.
   The batch file is unsigned. It checks component presence, not VISE versions.
4. Launch the game and choose Fit Lab from Pause. Default shortcut Ctrl+Shift+K.

MANUAL COPY
If you prefer manual setup, back up your existing Fit Lab files first.
Open Files and copy the plugins and scripts folders into the folder from
step 2. Merge the folders. Do not replace entire directories or copy Files
as a subfolder. Keep your customized INIs. Never remove scripts\.data.
See Manifest.sha256 for the exact runtime file list. Do not copy the source ZIP.

RECOVERY
The batch script saves replaced files under %LOCALAPPDATA%\FitLab\Backups.
With the game closed, use Build.txt to confirm the target, merge Original
back into that folder, then remove only additions listed in New-files.txt.
To uninstall, first reset both leads and any edited NPC models. Close the
game, back up profiles, then remove only Fit Lab files listed in the full
manifest. Leave VISE and other mods intact.

CONTROLS
Keyboard: arrows select and edit, Tab / Shift+Tab switch pages, Enter confirms,
Delete resets a row, Home twice within 3 seconds restores native body, B toggles Compare.
Esc goes back or closes. F1 opens Help. WASD orbits, +/- zooms and R recentres.
Xbox / PlayStation: D-pad or left stick edits, LB/RB or L1/R1 changes pages.
Y / Triangle resets a row. LB+Y / L1+Triangle restores the current lead.
Hold X / Square to compare. LB+RS click / L1+R3 opens Help.
The menu shows DETAIL LAB. Auto uses SDL3 when available and falls back to VISE.
F3 cycles Auto, PlayStation, Xbox and Keyboard labels. Use PlayStation if a
remapper reports an Xbox controller. The guide preference is saved.
On Surface, browse and confirm. Cached textures may require an outfit change.

PRESETS AND NPCs
In Slots, click LS/L3 or press S to save. A/Cross/Enter loads. D-pad Right
or M opens Rename, Show share code and Import. Copy with Ctrl+C, paste with
Ctrl+V or click LS/L3 in those screens. Y/Triangle/Enter validates. Review
and confirm before replacing a slot. Load explicitly to apply. Names stay local.
F1L and F1J codes are for Lucia and Jason. F1N codes require the same NPC model.
An NPC replacement may open the model sliders automatically. F2 toggles NPC
editing for the current model, including swaps that retain a story model ID.
Use LB/RB, L1/R1 or Shift+Tab / Tab to reach Presets. A/Cross/Enter rescans detected bone pairs.
Settings are per lead and model, not per outfit. A model swap tool is not included.
Return to the same replacement model after reload. The game must expose a
compatible rig and model ID. Preview and partner detection are experimental.
