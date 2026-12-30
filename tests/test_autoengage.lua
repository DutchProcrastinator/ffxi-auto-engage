-- Runs the add-on against a stand-in Windower: luajit tests/test_autoengage.lua
local ev, sent, now = {}, {}, 100
os.clock = function() return now end
local player, mob, party
windower = {
    register_event = function(name, f) ev[name] = f end,
    add_to_chat = function(_, text) said = text end,
    ffxi = {
        get_player = function() return player end,
        get_party = function() return party end,
        get_mob_by_id = function() return mob end,
        get_mob_by_index = function() return mob end,
    },
}
package.loaded.packets = {
    new = function(_, id, fields) fields.id = id return fields end,
    inject = function(packet) sent[#sent + 1] = packet end,
    parse = function(_, data) return data end,
}
_addon = {}
dofile((arg[0]:match('^(.*)/') or '.') .. '/../autoengage/autoengage.lua')

local function reset()
    sent, now = {}, now + 100
    player = {id = 1, status = 0}
    party = {p0 = {mob = {id = 1}}, p1 = {mob = {id = 2}}, p1_count = 1}
    mob = {id = 50, index = 7, spawn_type = 16, valid_target = true, hpp = 100, distance = 25, claim_id = 0}
end
local function hit(first)
    ev.action({actor_id = 50, targets = {{id = first or 1}}})
    return #sent
end
local function disengage()
    ev['outgoing chunk'](0x01A, {Category = 4, ['Target Index'] = 7}, nil, false)
end
local failed = false
local function check(name, got, want)
    print((got == want and 'ok   ' or 'FAIL ') .. name)
    failed = failed or got ~= want
end

reset() check('engages the attacker', hit(), 1)
check('sends engage for that mob', sent[1].Category == 2 and sent[1].Target == 50 and sent[1]['Target Index'] == 7, true)
check('no repeat within 2s', hit(), 1)
now = now + 3 check('retries later', hit(), 2)
reset() player.status = 1 check('already engaged', hit(), 0)
reset() player.status = 33 check('resting', hit(), 0)
reset() player.status = 85 check('mounted', hit(), 0)
reset() check('area attack on someone else', hit(2), 0)
reset() mob.spawn_type = 13 check('not a monster', hit(), 0)
reset() mob.hpp = 0 check('dead mob', hit(), 0)
reset() mob.distance = 900 check('too far', hit(), 0)
reset() mob.claim_id = 99 check('claimed by a stranger', hit(), 0)
reset() mob.claim_id = 2 check('claimed by party', hit(), 1)
reset() disengage() check('paused after disengaging', hit(), 0)
now = now + 31 check('resumes after the pause', hit(), 1)
reset() mob.hpp = 0 disengage() mob.hpp = 100 check('no pause when the mob is dead', hit(), 1)
reset() ev['addon command']('off') check('off', hit(), 0)
ev['addon command']('on') check('on', hit(), 1)
reset() ev['addon command']('debug') mob.distance = 900 hit()
check('debug tells why', said, 'AutoEngage: ignored, it is too far')
check('debug does not engage', #sent, 0)
os.exit(failed and 1 or 0)
