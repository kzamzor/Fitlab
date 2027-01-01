Fit Lab 1.1.0 RC4.2 | Experimental update (SDL LAB)
- Automatic prompts use the game's existing SDL3 library when available.
  VISE still handles inputs. F3 cycles manual labels.
- NPC edits now use additive scale offsets and retry incomplete bone detection.
- Added partner lookup for inactive leads and NPC replacements after reload.
- Removed height correction for C High and D High. These poses may clip.
- Physical DualSense detection, model deformation and respawn recovery still
  need in-game confirmation. No additional downloads are required for SDL.

Included RC4.1 changes
- Removed the old coloured controller prompts during menu startup.
- Added the keyboard full reset shortcut to the footer. Press Home twice
  within three seconds, Xbox LB + Y or PlayStation L1 + Triangle.
- Hold X or Square to compare as before. Saved profiles are unchanged.

Included RC4 changes

- Added keyboard direction and menu input guards while editing, with cleanup on close.
- Updated device detection and white keyboard prompts. F3 forces a label family.
- Reordered Overview, Shape, chest and physique browsing by build, keeping saved IDs.
- Removed the rapid-tap animation instruction.
- Added NPC replacement editing, F2 fallback, model-specific slots and F1N sharing.
- Added named story slots, clipboard and manual codes. Check the target before import.
- Rebuilds the inactive lead's plan from saved edits without selecting the lead first.
- Added NPC respawn and delayed rig retries and wardrobe copy matching.
- Full and patch ZIPs support direct copy and a manual-path-only BAT.
  No PowerShell or setup executable is needed. Files are not digitally signed.

Limitations
Physical device mapping, model swaps and respawn visuals need in-game confirmation.
Steam Input or DS4Windows may mask the physical device. Try F3.
Extreme scales may affect clothing or limb length. Models sharing an ID also share
adjustments within a lead. NPCs use native skin. The game controls texture caching.
Only the active character is reset. Share codes include values, not outfits or names.

Credits
CharacterAtelier derives from lucia-shape. FitLabSurface is a modified Modmee loader
and core under GPL-3.0-or-later, with research credited to KLVS and Z-ROX.
VISE SDK by letilav0. Barlow fonts are included under the OFL in the full package.
Keep the corresponding source archive and license notices with redistributions.
