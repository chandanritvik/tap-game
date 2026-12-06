# ROADMAP.md

Priorities are ordered. Keep changes small.

## 1. Confirm the layout fix (highest)
Launch the app, take a screenshot, tap a few times, screenshot again. Confirm:
- score is fully visible at the top and increases;
- TAP button always stays inside the screen;
- Reset button is visible and returns the score to 0.

If anything is still off-screen, adjust anchors/offsets in `main.gd` only.

## 2. Confirm the launcher icon and label
Check the home screen/app drawer: label should read "Tap the Target" with the bullseye icon. If the icon is cropped or blank, fix `launcher_icons/*` entries in `export_presets.cfg`.

## 3. Commit the project
First commit of the working project. Confirm `build/` and `.godot/` are ignored before committing.

## 4. Optional polish (only if requested)
- Brief press animation or tappable ripple on the TAP button.
- "Best score" stored with `ConfigFile` or `user://` (cross-platform).
- Keep the button from overlapping the score/reset zones more strictly.
- Slightly larger tap target / haptics (`Input.vibrate_handheld`, safe on iOS too).

## 5. Future iOS
- Verify an iOS preset builds on a Mac with Xcode; no game-code changes are expected because the UI uses only `Control` nodes.
- Do not introduce Android-only APIs into `main.gd`.

## Deliberately out of scope
Menus, audio, animations frameworks, ads, analytics, automated test suites, extra dependencies.
