# Fitlab
Fit Lab Studio
FIT LAB — Advanced Character Customization

![image alt](https://github.com/kzamzor/Fitlab/blob/56d74a45747625a600b944c0198cefeaac74934005ff41fc5e6473172de16c3c/banner3.jpeg)

## Fit Lab 1.1.0 RC4.6

**[Download the full ZIP](https://raw.githubusercontent.com/kzamzor/Fitlab/main/downloads/Fit-Lab-1.1.0-RC4.6-Installer.zip)** for a new installation or any upgrade. **[Download the patch](https://raw.githubusercontent.com/kzamzor/Fitlab/main/downloads/Fit-Lab-1.1.0-RC4.6-Patch.zip)** for an existing installation, including repairs.

**[Optional NPC compatibility patch v1](https://raw.githubusercontent.com/kzamzor/Fitlab/main/downloads/Fit-Lab-Optional-NPC-Compatibility-v1.zip)** — Experimental, untested in-game. If copied NPC bodies override sliders, this changes one setting in Extended Shops or Modmee. Extract all files and run **Fit Lab Compatibility.bat** for backup and restore. Uses Windows Script Host. Manual steps included. With Modmee, install Fit Lab by manual copy and use Modmee for skins. This patch does not change texture handling. [Instructions](optional/compatibility/README.txt)

Install the [VISE Windows runner with Luau](https://github.com/letilav0/VISE/releases/latest) first. Fit Lab was tested against VISE 1.2.5. Close the game and extract the entire ZIP.

- **Manual copy** — Merge `Files/plugins` and `Files/scripts` into the folder containing `vise_core.dll`. Preserve existing custom INIs. Back up files first.
- **Optional batch setup** — Run `Install Fit Lab.bat` or `Update Fit Lab.bat`, paste that same exact folder and press Y. Setup backs up replaced files and keeps existing INIs. No automatic search, installer EXE or PowerShell required. The batch files are unsigned.

**RC4.6** orders body presets by size and limits input blocking to active editing. The patch now includes all runtime files to repair incomplete installations.

**RC4.5** addresses D-pad input leaking into gameplay on NPC pages and reduces repeated control calls while the game confirms the player is locked. 69 mock checks passed. In-game verification on VISE 1.2.6 is pending.

**RC4.4** groups NPC controls into Shape, Muscle and Presets. Use LB/RB, L1/R1 or Shift+Tab / Tab to change pages. Go back one page from the first slider page to open Presets. Available sliders depend on the model.

**RC4.3 (DETAIL LAB)** adds direct slider updates, compatibility with older body settings and more detailed controls for supported NPC models. The former experimental looks are now in the main preset lists, ordered from smaller to larger builds. The slider changes passed mock tests and still need confirmation from affected players.

**RC4.2 (DETAIL LAB)** uses the existing SDL3 library for automatic controller prompts when available. It also revises NPC scaling and bone detection, adds a fallback for inactive character recovery, and removes the height correction for C High and D High. These poses may clip. Physical DualSense detection, NPC changes and recovery after restarting still need in-game confirmation. Press F3 to choose a prompt style manually.

**RC4.1** removes the old coloured prompts during startup and displays the keyboard full reset shortcut. Restore the current lead with **Home twice within three seconds**, **L1 + Triangle** on PlayStation or **LB + Y** on Xbox.

**RC4 hotfix** — Reordered presets without changing saved IDs, updated keyboard input handling and device prompts, and added inactive character recovery on reload. NPC support and wardrobe mirroring are experimental. Use F2 for NPC editing when a swap retains the story model. F3 cycles prompt styles if a controller is identified incorrectly.

**Preset sharing** — Open Slots, press D-pad Right or M and choose Rename, Show share code or Import. NPC slots are under Presets. Copy or paste with LS / L3 or Ctrl+C / Ctrl+V. Codes beginning with F1N require the same replacement model.

[Installation and controls](README.txt) · [Release notes](Release-notes.txt) · [Checksums](downloads/SHA256SUMS.txt) · [RC4.6 source](FitLab-1.1.0-rc4.6-source.zip)

Take full control of Lucia and Jason’s appearance with Fit Lab, an advanced, real-time body customization mod designed to blend seamlessly into the game.

From subtle, realistic adjustments to extreme transformations, Fit Lab gives you the freedom to create your ideal character with an intuitive, controller-friendly interface accessible directly through the pause menu.

✨ Features
🧍 Full Body Customization
- 10 full-body presets combining body shape and muscle definition.
- 19 individual body shape presets.
- Independent customization for Lucia and Jason.
- Real-time adjustments with live character previews.
- Natural, athletic, curvy, heavyweight and extreme body types.

💪 Muscle & Body Composition
- 17 physique presets, including Extreme Bodybuilder.
- Adjustable overall muscle mass and body fat.
- Individual muscle adjustments for the torso, arms and legs.
- Body fat adjustments across 12 regions.
- Extreme skinny and heavyweight configurations.

🎚️ Advanced Body Sliders
- Glutes, hips, thighs and calves.
- Breast size, lift, fullness and cleavage.
- Waist, abdomen and upper torso.
- Shoulders, biceps, triceps and forearms.
- Additional character-specific adjustments.

🎨 Skin Definition
- Multiple native skin definition options.
- Smooth, Athletic, Six-Pack and Heavy textures.
- Additional Ripped and Bodybuilder options for Lucia.
- Independent texture selections for each character.
- Integrated Fit Lab Surface provider, with no standalone Modmee installation required.

👕 Clothing & Wardrobe Integration
- Modified body proportions supported in wardrobe previews.
- Optional clothing fit adjustments for supported garments.
- Individual garment fitting controls.
- Saved fitting configurations.

💃 Animation Studio
- 40 selectable animations across 10 categories for Lucia.
- Dance, club, fitness and experimental animations.
- Adjustable playback speed from 50% to 150%.
- Preview your character’s appearance and native physics in motion.

💾 Presets & Persistence
- Five custom save slots per character.
- Automatic saving of body adjustments.
- Independent character profiles.
- Character switching and respawn recovery.
- Restore your character’s native appearance at any time.

🎮 Designed for Controller
- Direct pause menu integration.
- Native-style button prompts.
- Full camera rotation and zoom.
- Hold-to-compare functionality.
- Individual slider resets, undo and quick minimum/maximum adjustments.
- Adjustable interface scale and opacity.

🛡️ Cosmetic Only
Fit Lab is designed to preserve your character’s natural progression.

Your actual fitness, muscle and weight statistics remain untouched. Returning to the native body restores the game's underlying appearance based on your current progression.


⚡ Performance
Designed with performance in mind, Fit Lab uses on-demand features, cached resources and reduced background processing.

Optional clothing adjustments are disabled by default, and animations only run when activated.

📋 Compatibility
- Lucia and Jason.
- Keyboard and controller.
- VISE with Luau (installed separately).
- Compatible with Wardrobe Studio.
- Standalone Surface provider.

⚠️ Known Limitations
- Extreme body proportions may cause clipping with certain clothing.
- Some skin textures may require an outfit change to become visible.
- Clothing fitting and experimental animations have varying results.
- Some customization options are character-specific.
Customize your shape. Define your physique. Create your look.

FIT LAB — Your character, your way.

Credits
- Modmee for the native texture pulling method


-discord
kzammm

