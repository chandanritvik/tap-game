# AGENTS.md

Minimal Godot 4.7.2 / GDScript tap game targeting Android, planned for iOS later.
Read only the docs relevant to the current task. Do not load everything.

## Doc index

| When you need... | Read |
| --- | --- |
| Goals, requirements, scope | `docs/PROJECT.md` |
| How the game works, files, layout decisions | `docs/ARCHITECTURE.md` |
| Tool versions, paths, configs (rarely needed) | `docs/ENVIRONMENT.md` |
| Build/export/install/launch commands | `docs/BUILD.md` |
| What already works / what is pending | `docs/PROGRESS.md` |
| Open bugs, past errors, failed attempts | `docs/KNOWN_ISSUES.md` |
| What to do next | `docs/ROADMAP.md` |
| User rules and preferences | `docs/USER_PREFERENCES.md` |

## Hard rules

- Environment is already configured: never re-run broad environment checks.
- Prefer small targeted edits over rewrites; no new dependencies or paid services.
- Keep game code platform-neutral (Android now, iOS later).
- Verify only what the change affects; batch independent shell commands.
- Check `docs/KNOWN_ISSUES.md` before retrying anything that previously failed.
- Update only the doc files affected by your change (usually `PROGRESS.md` and/or `KNOWN_ISSUES.md`).
- The user is a beginner: explain briefly and plainly.

## Fast facts

- Godot: `godot` (4.7.2).
- Game entry: `res://main.tscn` → `main.gd`.
- Android package: `com.example.tapgame`, app name "Tap the Target".
- Build output: `build/tapgame.apk`.
- Launch with `adb shell monkey ...` (explicit `am start` is blocked).
