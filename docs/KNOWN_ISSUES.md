# KNOWN_ISSUES.md

## Open

### 1. Custom launcher icon unconfirmed
`icon.png` is in the APK and the preset points at it, but the home screen has not been inspected. Godot wraps icons in an adaptive icon; if the bitmap looks wrong, adjust `launcher_icons/main_192x192` (e.g. add adaptive foreground/background) rather than rewriting code.

## Resolved / do not repeat

### Layout clipping (score / Reset off-screen)
The score was previously clipped at the top-right and the Reset button was off-screen. The cause was a wrong layout reference width (raw window size instead of the stretched game viewport) plus mixing anchors with manual `position`/`size`.

Fixed in `main.gd`:
- score label spans full width via anchors, text centered;
- Reset button uses bottom-center anchors;
- initial button placement deferred with `await get_tree().process_frame`;
- `_move_button()` uses the root `Control.size` and `maxf()` clamps.

Confirmed on device via `docs/screenshot.png`: score, TAP button, and Reset are all fully visible.

### ETC2/ASTC export error
`Cannot export project ... ETC2/ASTC texture compression is required for Android export.`
Fixed by `rendering/textures/vram_compression/import_etc2_astc=true` in `project.godot`. Keep it.

### `timeout` command missing
macOS has no `timeout`. Use `--quit-after <frames>` with Godot instead. Do not install coreutils.

### `adb` reports no devices after daemon start
The adb server restarts between commands. `adb devices` then shows nothing once. Wait/retry once (or `adb reconnect offline`). Not a real disconnect.

### `am start` permission denial
`SecurityException: Permission Denial ... not exported from uid ...`
Godot's launcher activity is not exported. Use `adb shell monkey -p com.example.tapgame -c android.intent.category.LAUNCHER 1`. Do not retry `am start`.

### Image generation tool failed
`Insufficient credits. This account never purchased credits.`
Do not retry. The icon was generated procedurally with a temporary Godot script (`Image` + `set_pixel`, saved to `icon.png`), then the script was deleted. Reuse that approach if a new icon is needed.

### Export preset had to be hand-written
There is no headless way to create presets, so `export_presets.cfg` is maintained by hand. It is verified working; unknown option keys just fall back to defaults.

## Failed approaches (do not repeat)

- `am start` with an explicit component.
- Reading `get_viewport_rect().size` inside `_ready()` for layout.
- `set_anchors_and_offsets_preset()` immediately followed by overwriting `position`/`size` on the same control.
- Using `timeout` around Godot commands.
