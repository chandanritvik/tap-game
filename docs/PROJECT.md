# PROJECT.md

## Purpose

A deliberately minimal one-screen mobile game for learning/verification: tap a large button, score goes up, the button jumps somewhere else.

## Requirements

- Portrait orientation.
- Score visible from the start, beginning at 0.
- One large tap button.
- Each tap: score +1 and the button moves to a random position inside the visible play area.
- A reset button returns the score to 0.
- Runs on a real Android phone; must remain compatible with a future iOS export.

## Technology

- Godot 4.7.2 stable, GDScript.
- Standard (non-Gradle) Android export template, arm64-v8a only.
- No third-party libraries or plugins.

## Scope

In scope: single scene, single script, standard Android debug APK.

Out of scope (unless requested): menus/title screen, sound, persistence, animations, localization, ad monetization, automated tests, extra configuration files.

## Success criteria

- APK installs and launches on the test phone.
- Score, reset button and tap button are all fully visible in portrait.
- Taps increment the score; the button always stays within the screen; reset works.
- Android/iOS compatibility is preserved: only cross-platform Godot `Control` nodes and core APIs.
