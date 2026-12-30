-- Copyright (C) 2026 DutchProcrastinator
-- SPDX-License-Identifier: GPL-3.0-or-later

_addon.name = 'AutoEngage'
_addon.author = 'DutchProcrastinator'
_addon.version = '1.1'
_addon.commands = {'autoengage', 'ae'}

local packets = require('packets')

local ENGAGE, DISENGAGE = 0x02, 0x04
local IDLE = 0
local MONSTER = 16      -- spawn_type
local RANGE = 29        -- yalms; the game refuses to engage from further away
local RETRY = 2         -- seconds between two attempts
local PAUSE = 30        -- seconds of doing nothing after you disengage yourself

local enabled = true
local debugging = false
local wait_until = 0

-- A mob claimed by strangers can't be attacked.
local function claim_allows(mob)
    if not mob.claim_id or mob.claim_id == 0 then return true end
    for _, member in pairs(windower.ffxi.get_party()) do
        if type(member) == 'table' and member.mob and member.mob.id == mob.claim_id then
            return true
        end
    end
    return false
end

local function say(text)
    windower.add_to_chat(207, 'AutoEngage: ' .. text)
end

-- With //ae debug on, tell why an action on you was not answered.
local function skip(reason)
    if debugging then say('ignored, ' .. reason) end
end

windower.register_event('action', function(act)
    local player = windower.ffxi.get_player()
    if not player then return end
    -- Only the first target: an area attack aimed at someone else doesn't count.
    local target = act.targets and act.targets[1]
    if not target or target.id ~= player.id then return end

    local mob = windower.ffxi.get_mob_by_id(act.actor_id)
    if not mob or mob.spawn_type ~= MONSTER then return end
    if not enabled then return skip('it is off') end
    if player.status ~= IDLE then return skip('your status is ' .. player.status) end
    if os.clock() < wait_until then return skip('waiting') end
    if not mob.valid_target or mob.hpp == 0 then return skip('it cannot be targeted') end
    if mob.distance > RANGE * RANGE then return skip('it is too far') end  -- distance is squared
    if not claim_allows(mob) then return skip('someone else claimed it') end
    if debugging then say('engaging ' .. tostring(mob.name)) end

    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id,
        ['Target Index'] = mob.index,
        ['Category'] = ENGAGE,
    }))
    wait_until = os.clock() + RETRY
end)

-- Disengaging by hand means you want to get away, so don't pull you back in.
windower.register_event('outgoing chunk', function(id, data, modified, injected)
    if id ~= 0x01A or injected then return end
    local action = packets.parse('outgoing', data)
    if action['Category'] ~= DISENGAGE then return end
    local mob = windower.ffxi.get_mob_by_index(action['Target Index'])
    if mob and mob.hpp == 0 then return end  -- the fight is over anyway
    wait_until = os.clock() + PAUSE
end)

windower.register_event('addon command', function(command)
    command = command and command:lower()
    if command == 'debug' then
        debugging = not debugging
        return say('debug ' .. (debugging and 'on' or 'off'))
    elseif command == 'on' then
        enabled = true
    elseif command == 'off' then
        enabled = false
    else
        enabled = not enabled
    end
    wait_until = 0
    say(enabled and 'on' or 'off')
end)

windower.register_event('load', function()
    say(_addon.version .. ' loaded')
end)
