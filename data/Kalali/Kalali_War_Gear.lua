function character_user_job_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.WeaponskillMode:options('Normal', 'Acc', 'Proc', 'HighBuff', 'HighBuffAcc')
    state.HybridMode:options('Normal', 'DT')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal', 'PDT')
    state.Weapons:options('Chango', 'ShiningOne', 'Loxotic', 'Naegling', 'Dolichenus', 'Proc')

    autows_list = {
        Loxotic = 'Judgment',
        Chango = 'Upheaval',
        ShiningOne = 'Impulse Drive',
        Naegling = 'Savage Blade',
        Dolichenus = 'Decimation',
        Proc = 'Seraph Strike',
    }

    gear.str_wsd_jse_back = {
        name = "Cichol's Mantle",
        augments = { 'STR+20', 'Accuracy+20 Attack+20', 'STR+10', 'Weapon skill damage +10%', 'Phys. dmg. taken-10%', }
    }
    gear.vit_wsd_jse_back = {
        name = "Cichol's Mantle",
        augments = { 'VIT+20', 'Accuracy+20 Attack+20', 'VIT+10', 'Weapon skill damage +10%', }
    }
    gear.da_jse_back = {
        name = "Cichol's Mantle",
        augments = { 'DEX+20', 'Accuracy+20 Attack+20', 'Accuracy+10', '"Dbl.Atk."+10', 'Damage taken-5%', }
    }

    gear.jse_neck = "War. Beads +1"
    gear.jse_ear2 = "Boii Earring +1"

    -- Artifact gear.
    gear.af1_head = ""  -- "Pumm. Mask +4"
    gear.af1_body = "Pumm. Lorica +4"
    gear.af1_hands = "" -- "Pumm. Mufflers +4"
    gear.af1_legs = "Pumm. Cuisses +4"
    gear.af1_feet = "Pumm. Calligae +4"

    -- Relic gear.
    gear.af2_head = "Agoge Mask +4"
    gear.af2_body = "Agoge Lorica +3"
    gear.af2_hands = "Agoge Mufflers +1"
    gear.af2_legs = "" -- "Agoge Cuisses +3"
    gear.af2_feet = "Agoge Calligae +3"

    -- Empyrean gear.
    gear.af3_head = "Boii Mask +2"
    gear.af3_body = "Boii Lorica +2"
    gear.af3_hands = "Boii Mufflers +3"
    gear.af3_legs = "Boii Cuisses +3"
    gear.af3_feet = "" -- "Boii Calligae +3"

    gear.flamma_head = "Flam. Zucchetto +2"
    gear.flamma_body = "Flamma Korazin +2"
    gear.flamma_hands = "Flam. Manopolas +2"
    gear.flamma_legs = "Flamma Dirs +2"
    gear.flamma_feet = "Flam. Gambieras +2"
    gear.hjarrandi_head = "Hjarrandi Helm"
    gear.nyame_head = "Nyame Helm"
    gear.nyame_body = "Nyame Mail"
    gear.nyame_hands = "Nyame Gauntlets"
    gear.nyame_legs = "Nyame Flanchard"
    gear.nyame_feet = "Nyame Sollerets"

    -- Nyame Path B is only R15, so stronger WAR-specific WSD pieces win in these slots.
    gear.ws_wsd_head = gear.af2_head
    gear.ws_wsd_body = gear.af1_body
    gear.ws_wsd_hands = gear.af3_hands
    gear.tp_body = gear.af2_body
    gear.great_axe_tp_body = gear.af3_body

    -- List of gear I want, could be BiS. When I get the item, can replace it here.
    gear.null_masque = gear.hjarrandi_head   -- "Null Masque"
    gear.rep_plat_medal = gear.jse_neck      -- "Republican Platinum Medal"
    gear.niqmaddu_ring = "Niqmaddu Ring"
    gear.regal_ring = "Sroda Ring"           -- "Regal Ring"
    gear.tp_ammo = "Coiste Bodhar"           -- "Aurgelmir Orb +1"
    gear.ws_ammo = "Knobkierrie"

    send_command('bind ^` input /ja "Hasso" <me>')
    send_command('bind !` input /ja "Seigan" <me>')
    send_command('bind @` gs c cycle SkillchainMode')

    select_default_macro_book()
end

function init_gear_sets()
    --------------------------------------
    -- Weapons sets
    --------------------------------------

    sets.weapons.Chango = { main = "Chango", sub = "Utu Grip" }
    sets.weapons.ShiningOne = { main = "Shining One", sub = "Utu Grip" }
    sets.weapons.Loxotic = { main = "Loxotic Mace +1", sub = "Blurred Shield +1" }
    sets.weapons.Naegling = { main = "Naegling", sub = "Blurred Shield +1" }
    -- Dolichenus: Decimation damage +120% (main hand), grants Decimation without the axe quest.
    sets.weapons.Dolichenus = { main = "Dolichenus", sub = "Blurred Shield +1" }
    sets.weapons.Proc = { main = "Loxotic Mace +1", sub = "Blurred Shield +1" }

    --------------------------------------
    -- Precast Sets
    --------------------------------------

    sets.Enmity = {}
    sets.Knockback = {}

    sets.precast.JA['Berserk'] = {
        body = gear.af1_body, -- Berserk duration +18.
        feet = gear.af2_feet,
    }
    sets.precast.JA['Warcry'] = {
        head = gear.af2_head, -- Warcry duration +30.
    }
    sets.precast.JA['Defender'] = {
        -- hands = gear.af1_hands,
    }
    sets.precast.JA['Aggressor'] = {
        head = gear.af2_head,
        body = gear.af2_body,
    }
    sets.precast.JA['Mighty Strikes'] = {
        hands = gear.af2_hands,
    }
    sets.precast.JA["Warrior's Charge"] = {
        legs = gear.af1_legs,
    }
    sets.precast.JA['Tomahawk'] = {
        feet = gear.af2_feet,
    }
    sets.precast.JA['Retaliation'] = {
        hands = gear.af3_hands,
        feet = gear.af1_feet,
    }
    sets.precast.JA['Restraint'] = {
        hands = gear.af3_hands,
    }
    sets.precast.JA['Blood Rage'] = {
        body = gear.af3_body,
    }
    sets.precast.JA['Brazen Rush'] = {}
    sets.precast.JA['Provoke'] = set_combine(sets.Enmity, {})

    sets.precast.Waltz = {
        legs = "Dashing Subligar"
    }
    sets.precast.Waltz['Healing Waltz'] = {}
    sets.precast.Step = {}
    sets.precast.Flourish1 = {}

    sets.precast.FC = { ear1 = "Enchntr. Earring +1" }
    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {})

    sets.midcast.FastRecast = {}
    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})
    sets.midcast.Cure = {}
    sets.midcast['Dark Magic'] = {
        ammo = "Pemphredo Tathlum",
        head = gear.nyame_head,
        neck = "Null Loop",
        body = gear.nyame_body,
        hands = gear.nyame_hands,
        ring1 = "Metamorph Ring +1",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.nyame_legs,
        feet = gear.nyame_feet
    }
    sets.midcast['Absorb-TP'] = set_combine(sets.midcast['Dark Magic'], {})
    sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {})
    sets.midcast['Enhancing Magic'] = set_combine(sets.midcast.FastRecast, {
        neck = "Hoxne Torque",
        ear1 = "Andoaa Earring",
        ear2 = "Mimir Earring",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        -- back = "Perimede Cape",  Enhancing magic skill +7; not owned.
        waist = "Olympus Sash"
    })
    sets.midcast.Phalanx = set_combine(sets.midcast['Enhancing Magic'], {})
    sets.Self_Healing = {}
    sets.Cure_Received = { waist = "Gishdubar Sash" }

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------

    sets.precast.WS = {
        ammo = gear.ws_ammo,
        head = gear.ws_wsd_head,
        neck = gear.jse_neck,
        ear1 = "Moonshade Earring",
        ear2 = "Thrud Earring",
        body = gear.ws_wsd_body,
        hands = gear.ws_wsd_hands,
        ring1 = "Sroda Ring",
        ring2 = gear.tvr_ring,
        back = gear.str_wsd_jse_back,
        waist = "Sailfi Belt +1",
        legs = gear.nyame_legs,
        feet = gear.nyame_feet
    }
    local ws_acc_overrides = {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        waist = "Null Belt",
    }
    sets.precast.WS.Acc = set_combine(sets.precast.WS, ws_acc_overrides)
    sets.precast.WS.Proc = {
        ammo = gear.ws_ammo,
        head = gear.flamma_head,
        neck = "Null Loop",
        ear1 = "Telos Earring",
        ear2 = gear.jse_ear2,
        body = gear.flamma_body,
        hands = gear.flamma_hands,
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = gear.da_jse_back,
        waist = "Null Belt",
        legs = gear.flamma_legs,
        feet = gear.flamma_feet
    }

    sets.precast.WS['Upheaval'] = set_combine(sets.precast.WS, {
        head = gear.af3_head,
        body = gear.ws_wsd_body,
        hands = gear.af3_hands,
        back = gear.vit_wsd_jse_back,
        legs = gear.af3_legs,
        feet = gear.af1_feet,
    })
    sets.precast.WS['Upheaval'].Acc = set_combine(sets.precast.WS['Upheaval'], ws_acc_overrides)
    sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS['Savage Blade'], ws_acc_overrides)
    sets.precast.WS['Impulse Drive'] = set_combine(sets.precast.WS, {
        head = gear.af3_head,
        hands = gear.af3_hands,
    })
    sets.precast.WS['Impulse Drive'].Acc = set_combine(sets.precast.WS['Impulse Drive'], ws_acc_overrides)
    sets.precast.WS['Black Halo'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Black Halo'].Acc = set_combine(sets.precast.WS['Black Halo'], ws_acc_overrides)
    sets.precast.WS['Judgment'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Judgment'].Acc = set_combine(sets.precast.WS['Judgment'], ws_acc_overrides)
    sets.precast.WS['Resolution'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Resolution'].Acc = set_combine(sets.precast.WS['Resolution'], ws_acc_overrides)
    sets.precast.WS["Ukko's Fury"] = set_combine(sets.precast.WS, {
        body = "Hjarrandi Breastplate", -- Crit +13% over Pumm. Lorica +4 WSD on this crit WS.
        back = gear.da_jse_back,
        ear2 = gear.jse_ear2,
        ring1 = gear.niqmaddu_ring,
    })
    sets.precast.WS["Ukko's Fury"].Acc = set_combine(sets.precast.WS["Ukko's Fury"], ws_acc_overrides)
    -- Decimation: 3 hits, 50% STR, flat fTP (TP only affects accuracy), so Moonshade is wasted.
    -- WSD only boosts the first hit; favor multi-attack for the extra hits.
    sets.precast.WS['Decimation'] = set_combine(sets.precast.WS, {
        ear1 = "Schere Earring",
        ear2 = gear.jse_ear2,
        ring1 = gear.niqmaddu_ring,
        back = gear.da_jse_back,
    })
    sets.precast.WS['Decimation'].Acc = set_combine(sets.precast.WS['Decimation'], ws_acc_overrides)

    -- HighBuff: attack-capped physical WS; preserve WS stats, WSD and TP bonus.
    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        legs = gear.af3_legs,
    })
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Upheaval'].HighBuff = set_combine(sets.precast.WS['Upheaval'], {
        ammo = "Crepuscular Pebble",
        ear2 = gear.jse_ear2,
        ring1 = "Niqmaddu Ring",
    })
    sets.precast.WS['Upheaval'].HighBuffAcc = set_combine(sets.precast.WS['Upheaval'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Savage Blade'].HighBuff = set_combine(sets.precast.WS['Savage Blade'], {
        ammo = "Crepuscular Pebble",
        legs = gear.af3_legs,
    })
    sets.precast.WS['Savage Blade'].HighBuffAcc = set_combine(sets.precast.WS['Savage Blade'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Impulse Drive'].HighBuff = set_combine(sets.precast.WS['Impulse Drive'], {
        ammo = "Crepuscular Pebble",
        legs = gear.af3_legs,
    })
    sets.precast.WS['Impulse Drive'].HighBuffAcc = set_combine(sets.precast.WS['Impulse Drive'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Black Halo'].HighBuff = set_combine(sets.precast.WS['Black Halo'], {
        ammo = "Crepuscular Pebble",
        legs = gear.af3_legs,
    })
    sets.precast.WS['Black Halo'].HighBuffAcc = set_combine(sets.precast.WS['Black Halo'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Judgment'].HighBuff = set_combine(sets.precast.WS['Judgment'], {
        ammo = "Crepuscular Pebble",
        legs = gear.af3_legs,
    })
    sets.precast.WS['Judgment'].HighBuffAcc = set_combine(sets.precast.WS['Judgment'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    -- Attack-capped multi-hit: damage limit and Double Attack apply to every hit, WSD only to the first.
    sets.precast.WS['Resolution'].HighBuff = set_combine(sets.precast.WS['Resolution'], {
        ammo = "Crepuscular Pebble",
        head = "Sakpata's Helm",
        body = "Sakpata's Plate",
        hands = "Sakpata's Gauntlets",
        legs = gear.af3_legs,
        feet = "Sakpata's Leggings",
    })
    sets.precast.WS['Resolution'].HighBuffAcc = set_combine(sets.precast.WS['Resolution'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS["Ukko's Fury"].HighBuff = set_combine(sets.precast.WS["Ukko's Fury"], {
        ammo = "Crepuscular Pebble",
        legs = gear.af3_legs,
        hands = "Sakpata's Gauntlets",
    })
    sets.precast.WS["Ukko's Fury"].HighBuffAcc = set_combine(sets.precast.WS["Ukko's Fury"].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Decimation'].HighBuff = set_combine(sets.precast.WS['Decimation'], {
        ammo = "Crepuscular Pebble",
        head = "Sakpata's Helm",
        body = "Sakpata's Plate",
        hands = "Sakpata's Gauntlets",
        legs = gear.af3_legs,
        feet = "Sakpata's Leggings",
    })
    sets.precast.WS['Decimation'].HighBuffAcc = set_combine(sets.precast.WS['Decimation'].HighBuff, {
        neck = "Null Loop",
        waist = "Null Belt",
    })

    sets.MaxTP = { ear1 = "Schere Earring", ear2 = gear.jse_ear2 }
    sets.AccMaxTP = { ear1 = "Telos Earring", ear2 = gear.jse_ear2 }
    sets.AccDayMaxTPWSEars = sets.AccMaxTP
    sets.DayMaxTPWSEars = sets.MaxTP
    sets.AccDayWSEars = sets.AccMaxTP
    sets.DayWSEars = sets.MaxTP

    sets.AccWSMightyCharge = {}
    sets.AccWSCharge = {}
    sets.WSMightyCharge = {}
    sets.WSCharge = {}
    sets.WSMighty = {}

    --------------------------------------
    -- Idle / Defense
    --------------------------------------

    sets.resting = {}

    sets.idle = {
        ammo = "Staunch Tathlum +1",
        head = "Sakpata's Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = "Sakpata's Plate",
        hands = "Sakpata's Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Sakpata's Cuisses",
        feet = "Sakpata's Leggings"
    }

    sets.defense.PDT = {
        ammo = "Staunch Tathlum +1",
        head = "Sakpata's Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = "Sakpata's Plate",
        hands = "Sakpata's Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = gear.str_wsd_jse_back,
        waist = "Null Belt",
        legs = "Sakpata's Cuisses",
        feet = "Sakpata's Leggings"
    }

    sets.defense.MDT = set_combine(sets.defense.PDT, {
        neck = "Warder's Charm +1",
        back = "Null Shawl",
    })

    sets.defense.MEVA = set_combine(sets.defense.MDT, {
        neck = "Null Loop",
    })

    sets.idle.PDT = sets.defense.PDT
    sets.Kiting = { ring2 = "Shneddick Ring" }
    sets.Reraise = {}
    sets.buff.Doom = set_combine(sets.buff.Doom, {})
    sets.buff.Sleep = {}

    --------------------------------------
    -- Engaged sets
    --------------------------------------

    sets.engaged = {
        ammo = gear.tp_ammo,
        head = gear.hjarrandi_head,
        neck = gear.jse_neck,
        ear1 = "Schere Earring",
        ear2 = gear.jse_ear2,
        body = gear.tp_body,
        hands = "Sakpata's Gauntlets",
        ring1 = gear.niqmaddu_ring,
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = gear.da_jse_back,
        waist = "Ioskeha Belt +1",
        legs = gear.af1_legs,
        feet = gear.af1_feet
    }

    sets.engaged.Acc = set_combine(sets.engaged, {
        neck = gear.jse_neck,
        ear1 = "Telos Earring",
        waist = "Null Belt",
    })

    -- Full Sakpata's, the Double Attack cape and Moonlight Ring reach DT -50% for physical and magic.
    sets.engaged.DT = set_combine(sets.engaged, {
        head = "Sakpata's Helm",
        body = "Sakpata's Plate",
        hands = "Sakpata's Gauntlets",
        legs = "Sakpata's Cuisses",
        feet = "Sakpata's Leggings",
    })
    sets.engaged.Acc.DT = set_combine(sets.engaged.Acc, {
        head = "Sakpata's Helm",
        body = "Sakpata's Plate",
        hands = "Sakpata's Gauntlets",
        legs = "Sakpata's Cuisses",
        feet = "Sakpata's Leggings",
    })

    local base_engaged = set_combine(sets.engaged, {})
    local base_engaged_acc = sets.engaged.Acc
    local base_engaged_dt = sets.engaged.DT
    local base_engaged_acc_dt = sets.engaged.Acc.DT

    local function make_weapon_engaged_set(overrides)
        overrides = overrides or {}
        local weapon_set = set_combine(base_engaged, overrides)
        weapon_set.Acc = set_combine(base_engaged_acc, overrides)
        weapon_set.DT = set_combine(base_engaged_dt, overrides)
        weapon_set.Acc.DT = set_combine(base_engaged_acc_dt, overrides)
        return weapon_set
    end

    sets.engaged.Chango = make_weapon_engaged_set({
        body = gear.great_axe_tp_body,
    })
    sets.engaged.ShiningOne = make_weapon_engaged_set()
    sets.engaged.Loxotic = make_weapon_engaged_set({
        legs = gear.af3_legs,
    })
    sets.engaged.Naegling = make_weapon_engaged_set({
        legs = gear.af3_legs,
    })
    sets.engaged.Dolichenus = make_weapon_engaged_set({
        legs = gear.af3_legs,
    })
    sets.engaged.Proc = make_weapon_engaged_set()

    -- One-handed DT keeps Boii Cuisses for Fencer and TP Bonus; a second Moonlight Ring brings DT to -46%.
    local one_handed_dt = { ring1 = { name = "Moonlight Ring", bag = "Wardrobe" } }
    sets.engaged.Loxotic.DT = set_combine(sets.engaged.Loxotic.DT, one_handed_dt)
    sets.engaged.Loxotic.Acc.DT = set_combine(sets.engaged.Loxotic.Acc.DT, one_handed_dt)
    sets.engaged.Naegling.DT = set_combine(sets.engaged.Naegling.DT, one_handed_dt)
    sets.engaged.Naegling.Acc.DT = set_combine(sets.engaged.Naegling.Acc.DT, one_handed_dt)
    sets.engaged.Dolichenus.DT = set_combine(sets.engaged.Dolichenus.DT, one_handed_dt)
    sets.engaged.Dolichenus.Acc.DT = set_combine(sets.engaged.Dolichenus.Acc.DT, one_handed_dt)
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    --set_macro_page(1, 1)
end

function user_job_lockstyle()
    windower.chat.input('/lockstyleset 017')
end
