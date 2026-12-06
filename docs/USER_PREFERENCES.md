# USER_PREFERENCES.md

## Communication
- The user is a **beginner**: explain simply, avoid jargon, keep answers short.
- Report blockers directly instead of looping on retries.

## Efficiency (strong preference)
- Minimize input tokens, output tokens and API requests.
- Read only the docs/source files relevant to the task; never load all docs by default.
- Skip redundant environment checks — the setup is already configured.
- No unnecessary tests, linting, research, code reviews or refactors.
- Verify only what the change actually affects.
- Batch independent shell commands; avoid re-reading unchanged files.
- Update only the docs affected by the change.

## Engineering
- Keep it simple; no overengineering.
- Prefer small, targeted edits over full rewrites.
- No new dependencies, no paid services, no extra config files.
- **Ask before installing software** or using paid services.
- Maintain Android compatibility and keep future iOS exports possible.
- Do not repeat approaches that already failed (see `KNOWN_ISSUES.md`) without a new reason.

## Product preferences observed
- Wants the game to look intentional: custom icon, real app name ("Tap the Target").
- Prefers visual confirmation on the phone (screenshots) over assumptions.
- Cares about content staying inside the visible screen.

## Clarifications already given
- Changing the app name/icon with the same package ID updates the existing app; it does **not** create a second installed app. A separate app would require a different package name (not requested).
