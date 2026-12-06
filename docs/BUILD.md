# BUILD.md

Run everything from the project root.

## Build a debug APK

```sh
# Refresh resources (only needed after asset changes)
godot --headless --path . --import

# Optional quick smoke test (no script errors expected)
godot --headless --path . --quit-after 60

# Export signed debug APK (preset name is "Android")
mkdir -p build
godot --headless --path . --export-debug "Android" build/tapgame.apk
```

Signing uses the editor-configured debug keystore automatically. Output: `build/tapgame.apk` (~27 MB).

## Install and launch

```sh
# adb server may report "no devices" right after starting; retry once
adb devices

adb install -r build/tapgame.apk
adb shell monkey -p com.example.tapgame -c android.intent.category.LAUNCHER 1
```

Do **not** use `adb shell am start -n com.example.tapgame/com.godot.game.GodotApp`; the activity is not exported and Android denies it.

## Verify

```sh
adb shell dumpsys window | grep -m1 mCurrentFocus
# expected: com.example.tapgame/com.godot.game.GodotAppLauncher

adb exec-out screencap -p > /tmp/tapgame.png
```

## Inspect the APK without installing

```sh
AAPT=$(ls "$ANDROID_HOME"/build-tools/*/aapt | tail -1)
"$AAPT" dump badging build/tapgame.apk | grep -E "package:|application-label:|application-icon"
```

## Desktop run (visual check)

```sh
godot --path .
```

## Notes

- Package name is unchanged (`com.example.tapgame`), so installing replaces/updates the existing app instead of adding a second icon.
- Only arm64-v8a is built. Add more architectures in `export_presets.cfg` only if a device needs them.
