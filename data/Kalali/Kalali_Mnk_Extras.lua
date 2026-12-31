-- MNK extras for Kalali: the Schere Earring toggle and the Penance callout.
-- Kalali_Mnk_Gear.lua includes this file, so data/MNK.lua and libs/ stay untouched.

--------------------------------------
-- Settings
--------------------------------------

-- Schere Earring: each melee hit costs 20 MP and lowers your enmity by 20.
-- Turn it off to tank. Every set that names Schere then wears schere_swap in its place.
state.SchereMode = M(true, 'Schere Mode')
schere_swap = "Digni. Earring" -- Subtle Blow +5 to Schere's +3, so the Aminon TP set stays capped.

state.PenanceCallout = M(true, 'Penance Callout')
penance_duration = 100               -- 20 seconds per Penance merit: 100 at 5/5.
penance_warn_at = { 30, 20, 10, 5 }  -- Seconds left for each party message. One number also works.
penance_message = 'Penance wears off in %d seconds!' -- %d is the seconds left.
penance_worn_message = 'Penance has worn off! <call21>' -- Set to false for no message.

--------------------------------------
-- Schere Earring toggle
--------------------------------------

local function without_schere(set)
    if type(set) ~= 'table' then return set end
    for _, slot in ipairs({ 'ear1', 'ear2', 'left_ear', 'right_ear', 'lear', 'rear' }) do
        local item = set[slot]
        local name = type(item) == 'table' and item.name or item
        if type(name) == 'string' and name:lower() == 'schere earring' then
            set = set_combine(set, { [slot] = schere_swap })
        end
    end
    return set
end

-- Sel equips gear from many places (TP, WS, the Impetus and 3000 TP swaps), and all of them call
-- equip. Changing the earring here covers every one, and leaves the sets themselves alone.
local base_equip = equip
function equip(...)
    if state.SchereMode.value then
        return base_equip(...)
    end
    local swapped = {}
    for i = 1, select('#', ...) do
        swapped[i] = without_schere((select(i, ...)))
    end
    return base_equip(unpack(swapped, 1, select('#', ...)))
end

--------------------------------------
-- Penance callout
--------------------------------------

-- The game does not show how long a debuff on a mob has left, so this is timed from your own
-- Chi Blast. Using Chi Blast again restarts it.
local penance_target = nil
local penance_ends = 0
local penance_warnings = {} -- Warnings still to come, longest first.

local function start_penance(target_id)
    penance_target = target_id
    penance_ends = os.clock() + penance_duration
    penance_warnings = {}
    local warn_at = penance_warn_at or {}
    if type(warn_at) ~= 'table' then warn_at = { warn_at } end
    for _, seconds in ipairs(warn_at) do
        if seconds > 0 and seconds < penance_duration then
            penance_warnings[#penance_warnings + 1] = seconds
        end
    end
    table.sort(penance_warnings, function(a, b) return a > b end)
end

-- Party chat, or only your own chat log when solo.
local function penance_say(message)
    if not state.PenanceCallout.value then return end
    local party = windower.ffxi.get_party()
    if party and party.p1 then
        windower.chat.input('/p ' .. message)
    else
        add_to_chat(122, (message:gsub('%s*<call%d*>', ''))) -- Calls only work in party chat.
    end
end

local base_user_job_aftercast = user_job_aftercast
function user_job_aftercast(spell, spellMap, eventArgs)
    if base_user_job_aftercast then
        base_user_job_aftercast(spell, spellMap, eventArgs)
    end
    if spell.english == 'Chi Blast' and not spell.interrupted then
        start_penance(spell.target.id)
    end
end

windower.raw_register_event('prerender', function()
    if not penance_target then return end

    local left = penance_ends - os.clock()
    local worn = left <= 0
    local warning
    -- After a lag spike more than one warning can be due. Only the latest one is sent.
    while penance_warnings[1] and left <= penance_warnings[1] do
        warning = table.remove(penance_warnings, 1)
    end
    if not worn and not warning then return end

    local mob = windower.ffxi.get_mob_by_id(penance_target)
    if not mob or mob.hpp == 0 then
        penance_target = nil
    elseif worn then
        penance_target = nil
        if penance_worn_message then penance_say(penance_worn_message) end
    else
        penance_say(penance_message:format(warning))
    end
end)
