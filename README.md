# ffxi-auto-engage

AutoEngage, a [Windower 4](https://www.windower.net/) add-on for Final Fantasy XI that attacks a monster that acts on you while you are not fighting. After a kill you carry on with the next monster, without selecting it yourself.

- It only engages: you still move into range and face the monster.
- It does nothing while you are resting, mounted, dead or already fighting.
- It ignores monsters claimed by players outside your party or alliance, and area attacks aimed at someone else.
- After you disengage by hand it waits 30 seconds, so it doesn't pull you back while you get away.
- It also engages when a monster attacks you while you are just standing around.

**Risk:** Square Enix forbids third-party tools. An add-on that acts without a button press is a bigger risk than one that only shows things. Use it at your own risk.

## Install
Copy the `autoengage` folder into `Windower4/addons`, then type in game:

    //lua load autoengage

To load it at every start, add `lua load autoengage` to `Windower4/scripts/init.txt`.

## Commands
- `//ae` turns it off and on; `//ae off` and `//ae on` do it directly.
- `//ae debug` tells in chat when it engages, or why it ignored a monster.

**Status:** works in-game. The separate cases above (such as the 30-second pause and the claim checks) are only tested with a stand-in Windower.

## Development
    luajit tests/test_autoengage.lua

Project notes: [AGENTS.md](AGENTS.md), [TASKS.md](TASKS.md), [DECISIONS.md](DECISIONS.md), [HANDOFF.md](HANDOFF.md).

## License
GPL-3.0-or-later, see [LICENSE](LICENSE).
