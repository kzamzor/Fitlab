Fit Lab 1.1.0 RC4.5 (DETAIL LAB)
- NPC sliders and preset slots now request a player control lock to prevent
  D-pad presses from triggering gameplay actions while editing.
- Fit Lab skips redundant movement and combat input calls when the game
  confirms that player control is locked. D-pad and interaction guards remain.
- 69 mock checks passed. In-game verification on VISE 1.2.6 is pending.
  Close the game before updating. Install VISE with Luau separately.
