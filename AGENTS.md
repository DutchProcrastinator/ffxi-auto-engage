# AGENTS.md

`ffxi-auto-engage`: a Windower 4 add-on (Lua) that attacks monsters that act on you.

## Cold start
Read `HANDOFF.md`, `TASKS.md` and `DECISIONS.md` before exploring or editing.

## Rules
- Never commit game files, Windower files, other add-ons, `data/` settings (they hold character names) or account details.
- Keep it one Lua file that uses only Windower's own libraries.
- Bump `_addon.version` on every change to the add-on.
- Mark what is not tested in-game as such in `README.md`.
- Keep this file under 60 lines.

## Verify
- `luajit tests/test_autoengage.lua`

## Wrap-up
Verify first. Keep `README.md`, `TASKS.md`, `DECISIONS.md` and `HANDOFF.md` current. Make small commits after verified changes and push to `main`.
