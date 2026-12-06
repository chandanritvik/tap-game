# ARCHITECTURE.md

## Files

| File | Responsibility |
| --- | --- |
| `project.godot` | App name ("Tap the Target"), entry scene `res://main.tscn`, viewport 720x1280, portrait (`window/handheld/orientation=1`), stretch `canvas_items` + aspect `expand`, renderer `mobile`, `import_etc2_astc=true` (required for Android export). |
| `main.tscn` | Single full-rect `Control` root ("Main") with `main.gd` attached. No child nodes; UI is built in code. |
| `main.gd` | Entire UI construction and game logic. |
| `export_presets.cfg` | Android preset "Android": non-Gradle, arm64-v8a, package `com.example.tapgame`, version 1.1 / code 2, launcher icon `res://icon.png`, output `build/tapgame.apk`. |
| `icon.png` | 192x192 custom launcher icon (procedural bullseye, dark navy + white rings + amber dot). |
| `icon.svg` (+ `.import`) | Default project/editor icon, still used for `config/icon`. |
| `build/tapgame.apk` | Latest debug build output (generated). |
| `docs/`, `AGENTS.md` | This documentation system. |

## UI construction (all in `main.gd` `_ready()`)

1. `ColorRect` background `#1e1e2e`, anchored full-rect.
2. `score_label: Label` — full width via anchors (`anchor_right = 1`), `offset_top = 40`, `offset_bottom = 160`, font size 96, horizontally and vertically centered. Uses no manual x math.
3. `tap_button: Button` — "TAP", 200x200, font 48; uses `position` only (no anchors), placed randomly.
4. `reset_button: Button` — "Reset", 220x80, font 32; bottom-center anchors (`anchor_left/right = 0.5`, `anchor_top/bottom = 1`), offsets `(-110, -104, 110, -24)`.

After building the tree, `_ready()` awaits `get_tree().process_frame` so the root `Control` has its final stretched size, then calls `_move_button()`.

## Game logic

- `score: int` starts at 0.
- `_on_tap()`: `score += 1`, updates label text, `_move_button()`.
- `_on_reset()`: `score = 0`, updates label text, `_move_button()`.
- `_move_button()`: random position inside `size` (root Control's visible rect) clamped by:
  - `x ∈ [MARGIN, max(MARGIN, size.x - 200 - MARGIN)]`
  - `y ∈ [TOP_SPACE, max(TOP_SPACE, size.y - 200 - BOTTOM_SPACE)]`
  - Constants: `MARGIN=24`, `BUTTON_SIZE=200`, `TOP_SPACE=180`, `BOTTOM_SPACE=140`.

## Technical decisions

- **Code-built UI** keeps the project to two source files and avoids scene-file churn; it is also platform-neutral for iOS.
- **Root `Control.size` is the single layout authority.** The earlier version used `get_viewport_rect().size` in `_ready()` and mixed `set_anchors_and_offsets_preset()` with manual `position`/`size`; on the phone that produced a wrong reference width (raw window 1220 px vs visible game width 720 units, scale ≈1.69 device px per unit), leaving the score clipped at the top-right and the reset button off-screen.
- **Anchors instead of coordinates** for score/reset make them independent of the resolved window size.
- **Stretch `canvas_items` + `expand`** uniformly scales the 720-wide canvas and grows virtual height (approx 720x1601 on the test device). `ensure` margins keep content inside.
- **Non-Gradle export** avoids a Gradle toolchain dependency; signing uses the editor's configured debug keystore.
- **ETC2/ASTC import** is required by the Android exporter and is enabled in project settings.

Verified/unverified: the code structure and preset are verified working (build + install). The corrected layout has been built and installed but not yet visually confirmed on the phone — see `KNOWN_ISSUES.md`.
