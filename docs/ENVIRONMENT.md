# ENVIRONMENT.md

Reference for the tools this project was developed with. Paths are examples;
adjust them to your own machine.

| Item | Value |
| --- | --- |
| OS | macOS (Apple Silicon) |
| Godot | 4.7.2 stable, `godot` on `PATH` |
| Export templates | Godot 4.7.2 stable Android templates |
| Java | Temurin 17 |
| Android SDK | `$ANDROID_HOME` (build-tools include `aapt`) |
| Debug keystore | Godot's default debug keystore, password `android` (auto-used by export) |
| Test device | a physical Android phone (Android 17), portrait 1220x2712 |

Assumptions:
- `godot` and `adb` are available on `PATH`.
- The project root is a Git repository.

Environment quirks:
- macOS has no `timeout`; use Godot's `--quit-after <frames>`.
- The adb server sometimes restarts between shell invocations ("daemon not running"), which briefly reports "no devices". Wait/retry once instead of treating it as a missing device.
- Image generation via the provided tool fails ("Insufficient credits"); do not retry. The icon was drawn procedurally in Godot instead.
