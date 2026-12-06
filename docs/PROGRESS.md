# PROGRESS.md

Last updated: after the on-device screenshot check, README and first commit.

## Verified working

- Project loads and imports headlessly with no script errors.
- Debug APK builds, aligns and signs with the standard Android template.
- APK installs on the phone (`adb install -r`) and the app launches; process stays alive and `GodotAppLauncher` gains focus.
- Tap flow works: an injected tap incremented the score and moved the button to a new random position.
- **Layout confirmed on device** (screenshot in `docs/screenshot.png`): score fully visible at the top, TAP button inside the screen, Reset visible at the bottom.
- Rename verified inside the APK via `aapt`: `application-label: 'Tap the Target'`, `versionCode=2`, `versionName=1.1`.
- Custom icon is packaged (`icon.png` present, `launcher_icons/main_192x192="res://icon.png"`).

## Implemented

- Portrait, code-built single screen: score label, large TAP button, Reset button.
- Tap increments score and repositions the button inside the visible area.
- Reset returns score to 0.
- Bottom-center anchored Reset, full-width anchored score label, deferred initial button placement.

## Not yet verified

- Whether the custom icon actually shows on the home screen (the APK contains Godot's adaptive icon XML; the custom bitmap is used inside it — assumed, not seen).
- No desktop-window visual check has been done.

## Not done

- No iOS export setup (project is only kept compatible).
- No sound, persistence, animations, or title screen (out of scope so far).

## Known state of the repo

- First commit made on `main`.
- Working tree contains `project.godot`, `main.tscn`, `main.gd`, `export_presets.cfg`, `icon.svg(+.import)`, `icon.png`, `docs/` (including `screenshot.png`), `README.md`, `AGENTS.md`.
- `build/` (APKs) and `.godot/` are git-ignored.
- `icon_src.png` was never created (image generation failed) — do not look for it.
- Pre-existing Godot skeleton files kept as-is: `.editorconfig`, `.gitattributes`.
