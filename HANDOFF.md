# HANDOFF.md

## Current State
- Version 1.1 works in-game (confirmed by the owner 2027-01-01); the separate cases are only tested with a stand-in Windower.
- Installed copy: `Windower4/addons/autoengage` in the Lumoria prefix (`/mnt/Games/Lumoria/pfx/drive_c/`). It is a plain copy: after a change, copy `autoengage/autoengage.lua` there and type `//lua reload autoengage`.
- Windower's own libraries and resources, for reference: `Windower4/addons/libs` and `Windower4/res`.
- The rest of the FFXI setup is in `~/Documents/Projects/ffxi/ffxi-on-linux`.

- `.github/workflows/test.yml` runs `tests/test_*.lua` in CI through `DutchProcrastinator/workflows` (`lua-test.yml@v1`).

## Next Step
- None.
