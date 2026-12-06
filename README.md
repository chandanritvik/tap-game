# Tap the Target

A minimal one-screen tap game for Android, built with **Godot 4.7** and GDScript.

<p align="center">
  <img src="docs/screenshot.png" alt="Tap the Target running on an Android phone" width="300">
</p>

Tap the **TAP** button to score a point. The button jumps to a new spot after
every tap, so you have to chase it. **Reset** puts the score back to zero.

## Features

- Single-screen, portrait game with a code-built UI (no scene editor needed)
- Large 200×200 tap target that repositions randomly inside the play area
- Score, TAP button, and Reset always stay on screen
- Standard Android export (arm64-v8a), no plugins or third-party libraries
- Uses only cross-platform Godot `Control` nodes, so an iOS export stays possible

## Run

Open the project in Godot 4.7, or launch it from a terminal. The commands below
assume `godot` and `adb` are on your `PATH`.

```sh
godot --path .
```

## Build for Android

```sh
# Import resources (only needed after asset changes)
godot --headless --path . --import

# Export a signed debug APK
godot --headless --path . --export-debug "Android" build/tapgame.apk

# Install and launch on a connected phone
adb install -r build/tapgame.apk
adb shell monkey -p com.example.tapgame -c android.intent.category.LAUNCHER 1
```

See [docs/BUILD.md](docs/BUILD.md) for the full workflow, including screenshots
and APK inspection.

## Project layout

```
project.godot          Godot project settings
main.tscn              Main scene (a single Control node)
main.gd                Game logic and UI construction
export_presets.cfg     Android export preset
icon.svg / icon.png    App icon
docs/                  Project notes, build steps, and this screenshot
```

## Status

Verified on a physical Android device running Android 17: the APK installs,
launches, and the tap / reset flow works.

## Docs

- [Project goals](docs/PROJECT.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Build steps](docs/BUILD.md)
- [Progress](docs/PROGRESS.md)
- [Roadmap](docs/ROADMAP.md)
- [Known issues](docs/KNOWN_ISSUES.md)

## License

MIT — see [LICENSE](LICENSE).
