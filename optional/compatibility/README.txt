Fit Lab | Optional NPC compatibility patch v1
Experimental. Tested on sample files only. No in-game testing with either mod.
Use only if another mod's copied body appears to override Fit Lab sliders.
This patch changes one existing setting per run. It does not install Fit Lab,
add NPC rigs, fix texture routing or include the experimental Face build.

Close the game. Back up your settings. Install Fit Lab first. The RC4.6 batch
installer blocks Modmee. If Modmee is installed, follow the manual copy
instructions in the main Fit Lab README instead. Keep custom INIs.
Start each mod once to generate its settings and quit before editing.

Choose the mod that supplies your NPC. Extended Shops disables its own Play as
when Modmee is loaded. In that case choose Modmee. Leave texture selection
to Modmee while it is active. Do not hot-swap plugins during a session.

Manual option
* Extended Shops - switch off Body shape and height under Play as, or set
  play_as_body=0 under [ExtendedShops] in plugins\ExtendedShops\ExtendedShops.ini.
* Modmee - set shape=0 in plugins\modmee.ini. This affects all copied looks.
  Donor proportions may change. Frame, meshes, clothing and skins are untouched.
To undo a manual edit, put the original value back.

Optional automated edit
Extract the ZIP. Open PowerShell in this folder and run ONE command.

.\Compatibility.ps1 -Mod ExtendedShops -Apply
.\Compatibility.ps1 -Mod Modmee -Apply

Enter the game folder containing vise_core.dll. Omit -Apply to inspect only.
The script is unsigned. If blocked, use the manual option above.
The first change saves the original INI beside it with suffix .fitlab-original.
Run the same command with -Restore instead of -Apply to undo. If other settings
changed, restore only the original key by hand. Missing or duplicate keys and
unsupported formats are rejected.

Please report the game build, mod versions, NPC, slider and whether switching
outfits or resetting changes the result. Do not upload saves or personal files.
