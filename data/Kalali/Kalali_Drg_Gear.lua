-- Starter sets rebuilt from OWNEDGEAR.md; job/slot flags and base stats verified
-- against Windower/Resources resources_data/items.lua and item_descriptions.lua.
-- Only recorded augments are selected. Empty JSE aliases are acquisition hooks.
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder')
    state.WeaponskillMode:options('Match', 'Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder', 'HighBuff', 'Proc', 'HighBuffAcc')
    state.HybridMode:options('Normal', 'PDT', 'MDT')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal', 'PDT', 'Refresh')
    state.Weapons:options('None', 'ShiningOne', 'Naegling')
    state.WeaponSets:options('Default')
    weapon_sets = { Default = { 'None', 'ShiningOne', 'Naegling' } }
    default_weapons = 'ShiningOne'
    autows_list = { ShiningOne = 'Impulse Drive', Naegling = 'Savage Blade' }
    autows = 'Impulse Drive'
    state.ExtraMeleeMode = M { ['description'] = 'Extra Melee Mode', 'None' }
    state.Passive = M { ['description'] = 'Passive Mode', 'None', 'MP' }

    -- Sortie earring effects require the right ear. Random augment rolls are unrecorded.
    gear.jse_ear2 = "Pel. Earring +1"

    -- Missing JSE: fill these only with the actual owned job piece.
    gear.af1_head = '' -- Vishap Armet: Spirit Link and healing-breath trigger.
    gear.af1_legs = '' -- Vishap Brais: Ancient Circle.
    gear.af1_feet = '' -- Vishap Greaves: Jump.
    gear.af2_head = '' -- Pteroslaver Armet: Deep Breathing / breath potency.
    gear.af2_body = '' -- Pteroslaver Mail: Call Wyvern / Spirit Surge.
    gear.af2_hands = '' -- Pteroslaver Finger Gauntlets: Angon.
    gear.af3_head = '' -- Peltast's Mezail: wyvern breath.
    gear.af3_body = '' -- Peltast's Plackart: Spirit Jump.
    gear.af3_hands = '' -- Peltast's Vambraces: Spirit Link.
    gear.af3_feet = '' -- Peltast's Schynbalds: Soul Jump.
    gear.jse_back = '' -- Brigantia's Mantle: wyvern HP / breath potency.
    -- Trishula is a future weapon; it is not in OWNEDGEAR.

    send_command('bind ^` input /ja "Hasso" <me>')
    send_command('bind !` input /ja "Seigan" <me>')
    send_command('bind ^f11 gs c cycle MagicalDefenseMode')
    send_command('bind !f7 gs c toggle AutoJumpMode')
    send_command('bind @` gs c cycle SkillchainMode')
    select_default_macro_book()
end

function init_gear_sets()
    sets.weapons.None = {}
    -- Nyame is user-confirmed Path B, rank 20.
    -- Use the owned pieces without claiming fully ranked bonuses.
    sets.idle = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Alabaster Earring",
        ear2 = "Sanare Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Moonlight Cape",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.idle.PDT = set_combine(sets.idle, { ring1 = "Murky Ring", ring2 = "Moonlight Ring" })
    sets.idle.Refresh = set_combine(sets.idle, {
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" }
    })
    sets.idle.Weak = set_combine(sets.idle.PDT, {})
    sets.resting = set_combine(sets.idle.Refresh, {})
    sets.defense.PDT = set_combine(sets.idle.PDT, {})
    sets.defense.MDT = set_combine(sets.idle.PDT, { neck = "Warder's Charm +1" })
    sets.defense.MEVA = set_combine(sets.defense.MDT, { back = "Null Shawl" })
    sets.Kiting = { ring2 = "Shneddick Ring" }
    -- Twilight Helm/Mail and Frenzy Sallet are not owned: no automatic swaps.
    sets.Reraise = {}
    sets.buff.Sleep = {}
    sets.buff.Doom = { neck = "Nicander's Necklace", ring1 = "Purity Ring", waist = "Gishdubar Sash" }
    -- Perfect Lucky Egg cannot be equipped by these jobs.
    sets.TreasureHunter = { head = "Wh. Rarab Cap +1", ring1 = "Hoxne Ring", waist = "Chaac Belt" }
    sets.Self_Healing = { waist = "Gishdubar Sash" }
    sets.Cure_Received = { waist = "Gishdubar Sash" }
    sets.Self_Refresh = { waist = "Gishdubar Sash" }

    -- Casting gear: retain defensive armor where no owned Fast Cast piece exists.
    sets.precast.FC = set_combine(sets.idle.PDT, {
        ammo = "Impatiens",
        neck = "Voltsurge Torque",
        ear1 = "Enchntr. Earring +1",
        ear2 = "Loquac. Earring",
        ring1 = "Lebeche Ring",
        ring2 = "Prolix Ring"
    })
    sets.midcast.FastRecast = set_combine(sets.precast.FC, { ammo = "Staunch Tathlum +1" })
    sets.midcast.Cure = set_combine(sets.idle.PDT, {
        ear1 = "Mendi. Earring",
        ear2 = "Enchntr. Earring +1",
        ring1 = "Menelaus's Ring",
        ring2 = "Lebeche Ring"
    })
    sets.midcast.Curaga = set_combine(sets.midcast.Cure, {})
    sets.precast.Waltz = set_combine(sets.idle.PDT, {
        neck = "Unmoving Collar +1",
        ear1 = "Enchntr. Earring +1",
        ear2 = "Tuisto Earring",
        legs = "Dashing Subligar"
    })
    sets.precast.Waltz['Healing Waltz'] = {}

    -- Default physical WS foundation; specific multihit / critical sets follow.
    sets.precast.WS = {
        ammo = "Knobkierrie",
        head = "Nyame Helm",
        neck = "Rep. Plat. Medal",
        ear1 = "Moonshade Earring",
        ear2 = "Thrud Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Ephramad's Ring",
        back = "Null Shawl",
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.precast.WS.SomeAcc = set_combine(sets.precast.WS, { neck = "Null Loop" })
    sets.precast.WS.Acc = set_combine(sets.precast.WS.SomeAcc, {})
    sets.precast.WS.FullAcc = set_combine(sets.precast.WS.Acc, { ear2 = "Telos Earring" })
    sets.precast.WS.Fodder = set_combine(sets.precast.WS, {})
    sets.precast.WS.Proc = set_combine(sets.idle.PDT, {})
    sets.MaxTP = { ear1 = "Ishvara Earring" }
    sets.AccMaxTP = { ear1 = "Cessance Earring" }
    -- Weapons: Shining One supplies Impulse Drive even before the quest WS is learned.
    sets.weapons.ShiningOne = { main = "Shining One", sub = "Utu Grip" }
    sets.weapons.Naegling = { main = "Naegling", sub = "Regis" }
    sets.passive.MP = { ear2 = "Ethereal Earring", waist = "Flume Belt +1" }

    sets.precast.FC = set_combine(sets.precast.FC, { head = { name = "Carmine Mask +1", augments = { 'Accuracy+20', 'Mag. Acc.+12', '"Fast Cast"+4' } } })
    sets.midcast.FastRecast = set_combine(sets.precast.FC, { ammo = "Staunch Tathlum +1" })
    -- HP increases help the trigger. The empty AF alias does not claim an enhanced threshold.
    sets.midcast.HB_Trigger = set_combine(sets.midcast.FastRecast, {
        head = gear.af1_head ~= '' and gear.af1_head or nil,
        body = "Adamantite Armor",
        ear1 = "Alabaster Earring",
        ear2 = "Tuisto Earring",
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Moonlight Cape",
        waist = "Plat. Mog. Belt"
    })
    sets.Self_Healing.legs = "Flamma Dirs +2"
    sets.Cure_Received.legs = "Flamma Dirs +2"

    -- Offensive starter TP set: Flamma +2 with Hjarrandi body; 37% DT (25% accessories + Hjarrandi 12%).
    -- Alabaster fills the armor-haste gap; Nyame is reserved for PDT/MDT variants.
    sets.engaged = {
        ammo = "Aurgelmir Orb +1",
        head = "Flam. Zucchetto +2",
        neck = "Null Loop",
        ear1 = "Alabaster Earring",
        ear2 = gear.jse_ear2,
        body = "Hjarrandi Breastplate", -- DT -12%, Store TP +10, Crit +13% (no Haste)
        hands = "Flam. Manopolas +2",
        ring1 = "Murky Ring",
        ring2 = "Moonlight Ring",
        back = "Null Shawl",
        waist = "Ioskeha Belt +1",
        legs = "Flamma Dirs +2",
        feet = "Flam. Gambieras +2"
    }
    sets.engaged.SomeAcc = set_combine(sets.engaged, {})
    sets.engaged.Acc = set_combine(sets.engaged, {}) -- Retain Alabaster haste and wyvern level.
    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, { ammo = "Staunch Tathlum +1" })
    -- Explicit offensive option: Flamma Store TP / multiattack with Gleti critical rate.
    sets.engaged.Fodder = set_combine(sets.engaged, {
        body = "Gleti's Cuirass",
        hands = "Flam. Manopolas +2",
        legs = "Flamma Dirs +2",
        ring1 = "Niqmaddu Ring",
        ring2 = "Ephramad's Ring"
    })

    sets.precast.WS['Impulse Drive'] = set_combine(sets.precast.WS, { ring2 = "Niqmaddu Ring" })
    sets.precast.WS['Stardiver'] = set_combine(sets.precast.WS, {
        head = "Flam. Zucchetto +2",
        neck = "Fotia Gorget",
        ear2 = "Sherida Earring",
        body = "Flamma Korazin +2",
        hands = "Flam. Manopolas +2",
        ring1 = "Niqmaddu Ring",
        legs = "Flamma Dirs +2",
        feet = "Flam. Gambieras +2",
        waist = "Fotia Belt"
    })
    sets.precast.WS['Drakesbane'] = set_combine(sets.precast.WS['Stardiver'], {
        body = "Hjarrandi Breastplate",
        legs = "Gleti's Breeches"
    })
    sets.precast.WS['Sonic Thrust'] = set_combine(sets.precast.WS['Impulse Drive'], {})
    sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
    -- Stat-based Jump sets may use normal owned TP gear; JSE overlays remain empty.
    sets.precast.JA.Jump = set_combine(sets.engaged.Fodder, { ear1 = "Telos Earring" })
    sets.precast.JA.Jump = set_combine(sets.precast.JA.Jump, { feet = gear.af1_feet ~= '' and gear.af1_feet or nil })
    sets.precast.JA['High Jump'] = set_combine(sets.engaged.Fodder, { ear1 = "Telos Earring" })
    sets.precast.JA['Spirit Jump'] = set_combine(sets.precast.JA['High Jump'], { body = gear.af3_body ~= '' and gear.af3_body or nil })
    sets.precast.JA['Soul Jump'] = set_combine(sets.precast.JA['High Jump'], { feet = gear.af3_feet ~= '' and gear.af3_feet or nil })
    sets.precast.JA['Super Jump'] = {}
    -- Angon consumables are not in OWNEDGEAR. Add ammo="Angon" after obtaining them.
    sets.precast.JA.Angon = { hands = gear.af2_hands }
    sets.precast.JA['Ancient Circle'] = { legs = gear.af1_legs }
    sets.precast.JA['Spirit Link'] = { head = gear.af1_head, hands = gear.af3_hands } -- Upgrade: ear1 Pratik Earring ("Spirit Link"+50), stored.
    sets.precast.JA['Call Wyvern'] = { body = gear.af2_body }
    sets.precast.JA['Deep Breathing'] = { head = gear.af2_head }
    sets.precast.JA['Spirit Surge'] = { body = gear.af2_body }
    sets.precast.JA['Steady Wing'] = { back = gear.jse_back }
    sets.precast.JA['Restoring Breath'] = { back = gear.jse_back }
    sets.precast.JA['Smiting Breath'] = { back = gear.jse_back }
    -- Healing-breath potency gear is missing. Gleti hands protect the wyvern.
    sets.HealingBreath = { head = gear.af3_head, hands = "Gleti's Gauntlets", back = gear.jse_back, ear2 = gear.jse_ear2 }
    sets.SmitingBreath = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        body = "Nyame Mail",
        hands = "Gleti's Gauntlets",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets",
        neck = "Loricate Torque +1", -- Upgrade: Adad Amulet (wyvern Magic Accuracy+20, Magic Atk.+10), stored.
        ear1 = "Alabaster Earring",
        ear2 = gear.jse_ear2,
        ring1 = "Murky Ring",
        back = gear.jse_back,
        waist = "Incarnation Sash"
    }
    -- Engaged sets for HybridMode PDT and MDT.
    sets.engaged.PDT = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Null Loop",
        ear1 = "Alabaster Earring",
        ear2 = gear.jse_ear2,
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = "Moonlight Ring",
        back = "Null Shawl",
        waist = "Ioskeha Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.engaged.MDT = set_combine(sets.engaged.PDT, { neck = "Warder's Charm +1" })

    -- Every OffenseMode uses the same two sets.
    sets.engaged.SomeAcc.PDT = sets.engaged.PDT
    sets.engaged.SomeAcc.MDT = sets.engaged.MDT

    sets.engaged.Acc.PDT = sets.engaged.PDT
    sets.engaged.Acc.MDT = sets.engaged.MDT

    sets.engaged.FullAcc.PDT = sets.engaged.PDT
    sets.engaged.FullAcc.MDT = sets.engaged.MDT

    sets.engaged.Fodder.PDT = sets.engaged.PDT
    sets.engaged.Fodder.MDT = sets.engaged.MDT

    -- Accuracy versions of each weaponskill. Each one starts from the set above it and lists only
    -- what changes. Fodder is not listed: it uses the normal weaponskill set.
    sets.precast.WS['Impulse Drive'].SomeAcc = set_combine(sets.precast.WS['Impulse Drive'], { neck = "Null Loop" })
    sets.precast.WS['Impulse Drive'].Acc = set_combine(sets.precast.WS['Impulse Drive'].SomeAcc, {})
    sets.precast.WS['Impulse Drive'].FullAcc = set_combine(sets.precast.WS['Impulse Drive'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Stardiver'].SomeAcc = set_combine(sets.precast.WS['Stardiver'], { neck = "Null Loop" })
    sets.precast.WS['Stardiver'].Acc = set_combine(sets.precast.WS['Stardiver'].SomeAcc, {})
    sets.precast.WS['Stardiver'].FullAcc = set_combine(sets.precast.WS['Stardiver'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Drakesbane'].SomeAcc = set_combine(sets.precast.WS['Drakesbane'], { neck = "Null Loop" })
    sets.precast.WS['Drakesbane'].Acc = set_combine(sets.precast.WS['Drakesbane'].SomeAcc, {})
    sets.precast.WS['Drakesbane'].FullAcc = set_combine(sets.precast.WS['Drakesbane'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Sonic Thrust'].SomeAcc = set_combine(sets.precast.WS['Sonic Thrust'], { neck = "Null Loop" })
    sets.precast.WS['Sonic Thrust'].Acc = set_combine(sets.precast.WS['Sonic Thrust'].SomeAcc, {})
    sets.precast.WS['Sonic Thrust'].FullAcc = set_combine(sets.precast.WS['Sonic Thrust'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Savage Blade'].SomeAcc = set_combine(sets.precast.WS['Savage Blade'], { neck = "Null Loop" })
    sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS['Savage Blade'].SomeAcc, {})
    sets.precast.WS['Savage Blade'].FullAcc = set_combine(sets.precast.WS['Savage Blade'].Acc, { ear2 = "Telos Earring" })

    -- HighBuff: attack-capped physical WS; preserve WS stats, WSD and TP bonus.
    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
    })
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Impulse Drive'].HighBuff = set_combine(sets.precast.WS['Impulse Drive'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
    })
    sets.precast.WS['Impulse Drive'].HighBuffAcc = set_combine(sets.precast.WS['Impulse Drive'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Stardiver'].HighBuff = set_combine(sets.precast.WS['Stardiver'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Niqmaddu Ring",
        body = "Gleti's Cuirass",
        hands = "Gleti's Gauntlets",
        legs = "Gleti's Breeches",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Stardiver'].HighBuffAcc = set_combine(sets.precast.WS['Stardiver'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Drakesbane'].HighBuff = set_combine(sets.precast.WS['Drakesbane'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Niqmaddu Ring",
        body = "Hjarrandi Breastplate",
        hands = "Gleti's Gauntlets",
        legs = "Gleti's Breeches",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Drakesbane'].HighBuffAcc = set_combine(sets.precast.WS['Drakesbane'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Sonic Thrust'].HighBuff = set_combine(sets.precast.WS['Sonic Thrust'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
    })
    sets.precast.WS['Sonic Thrust'].HighBuffAcc = set_combine(sets.precast.WS['Sonic Thrust'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Savage Blade'].HighBuff = set_combine(sets.precast.WS['Savage Blade'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
    })
    sets.precast.WS['Savage Blade'].HighBuffAcc = set_combine(sets.precast.WS['Savage Blade'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })

end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    -- Default macro set/book
    if player.sub_job == 'WAR' then
        set_macro_page(5, 13)
    elseif player.sub_job == 'SAM' then
        set_macro_page(3, 13)
    elseif player.sub_job == 'BLU' then
        set_macro_page(2, 13)
    else
        set_macro_page(5, 13)
    end
end
