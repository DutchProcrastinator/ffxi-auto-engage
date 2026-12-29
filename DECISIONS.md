# DECISIONS.md

- [2026-12-29] Own add-on, because no ready one was found.
- [2026-12-29] It engages by injecting the game's engage packet (`0x01A`) — `/attack` needs a selected target.
- [2026-12-29] Only the first target of an action counts, so another player's area attack doesn't pull you into a fight.
- [2026-12-29] It pauses after a manual disengage, so it doesn't undo fleeing.
- [2026-12-29] Not loaded at startup until tested in-game.
- [2026-12-29] Its own project, at the owner's request.
