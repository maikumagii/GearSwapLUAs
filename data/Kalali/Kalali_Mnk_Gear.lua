-- Every equipped item is listed for MNK in OWNEDGEAR.md (2026-12-13), except these, which the user
-- reported owning on 2026-12-17 and are not in OWNEDGEAR.md yet: Hes. Crown +1, Hes. Gloves +2,
-- Hes. Hose +2, Bhikku Cyclas +1, Mpaca's Cap, Mpaca's Hose, Mpaca's Boots,
-- Ken. Samue +1 (2026-12-17).
-- Aliases still set to nil are pieces not owned yet, so a slot that uses one is simply left out.
-- Fill in the alias when a piece is acquired.
--
-- Aminon / Sortie:
--   gs c aminon                 Subtle Blow TP and WS sets (HybridMode Aminon), and back off again.
--   gs c toggle HoxneMode       Locks Hoxne Ampulla in the ammo slot. Use the item after it is on.
--   gs c toggle PenanceCallout  Party message before Penance wears off.
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'Acc', 'FullAcc')
    state.WeaponskillMode:options('Match', 'Normal', 'Acc', 'FullAcc', 'HighBuff', 'HighBuffAcc')
    state.HybridMode:options('Normal', 'PDT', 'Aminon')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal', 'PDT')
    -- Add 'Godhands' to the front of this list, and to default_weapons, once it is made.
    state.Weapons:options('Karambit', 'Staff', 'Barehanded')
    default_weapons = 'Karambit'
    autows_list = { Karambit = 'Asuran Fists', Godhands = 'Howling Fist', Staff = 'Retribution' }
    autows = 'Asuran Fists'

    state.ExtraMeleeMode = M { ['description'] = 'Extra Melee Mode', 'None' }

    state.PenanceCallout = M(true, 'Penance Callout')
    penance_duration = 100 -- 20 seconds per Penance merit: 100 at 5/5.
    penance_warn_at = 5    -- Seconds left when the party message goes out.

    gear.jse_neck = "Mnk. Nodowa +2" -- Not augmented yet. Rank 25 adds Physical damage limit +10%.
    gear.jse_ear2 = "Bhikku Earring +2"

    -- Artifact gear.
    gear.af1_head = nil  -- "Anchorite's Crown": Focus
    gear.af1_body = nil  -- "Anchorite's Cyclas": Chakra
    gear.af1_hands = nil -- "Anchorite's Gloves": Boost
    gear.af1_feet = nil  -- "Anch. Gaiters +3": Dodge, kick attack +120. High priority for Aminon.

    -- Relic gear.
    gear.af2_head = "Hes. Crown +1" -- Penance (any tier with the augment)
    gear.af2_body = nil  -- "Hesychast's Cyclas": Formless Strikes
    gear.af2_hands = "Hes. Gloves +2" -- Chakra
    gear.af2_legs = "Hes. Hose +2" -- Hundred Fists
    gear.af2_feet = nil -- "Hesychast's Gaiters": Mantra, Counterstance

    -- Empyrean gear.
    gear.af3_head = nil -- "Bhikku Crown +2": Subtle Blow +13. High priority for Aminon.
    gear.af3_body = "Bhikku Cyclas +1" -- Impetus. "Bhikku Cyclas +3" is the Aminon TP body.

    -- List of gear I want, could be BiS. When I get the item, can replace it here.
    gear.gere_ring = "Epona's Ring" -- "Gere Ring"
    gear.tp_jse_back = "Null Shawl" -- "Segomo's Mantle": DEX, Accuracy/Attack, Store TP or Dbl. Atk.
    gear.ws_jse_back = "Null Shawl" -- "Segomo's Mantle": STR, Accuracy/Attack, Dbl. Atk. or WSD
    gear.ask_sash = nil             -- "Ask Sash": Regain +200 and WSD +5% while Boost is up

    -- The guide's Aminon TP pieces. Each stand-in is owned and keeps Subtle Blow at the cap.
    gear.aminon_tp_head = "Adhemar Bonnet +1" -- "Bhikku Crown +3": Subtle Blow +14, DT -11%
    gear.aminon_tp_body = "Malignance Tabard" -- "Bhikku Cyclas +3"
    gear.aminon_tp_legs = "Hes. Hose +2"      -- "Bhikku Hose +3": Store TP +10, DT -14%
    gear.aminon_tp_feet = "Malignance Boots"  -- "Anch. Gaiters +4"

    -- Additional local binds
    send_command('bind ^` input /ja "Boost" <me>')
    send_command('bind !` input /ja "Perfect Counter" <me>')
    send_command('bind ^backspace input /ja "Mantra" <me>')
    send_command('bind @` gs c cycle SkillchainMode')

    select_default_macro_book()
end

function init_gear_sets()
    --------------------------------------
    -- Weapons sets
    --------------------------------------

    sets.weapons.Karambit = { main = "Karambit" }
    --sets.weapons.Godhands = { main = "Godhands" }
    sets.weapons.Staff = { main = "Kaja Staff", sub = "Umbra Strap" } -- "Xoanon": the next upgrade step
    sets.weapons.Barehanded = { main = empty }

    --------------------------------------
    -- Idle and defense sets
    --------------------------------------

    -- 57% DT from ammo, armor and earring, so the other slots are free for Regen.
    sets.idle = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Bathy Choker",
        ear1 = "Alabaster Earring",
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.idle.PDT = set_combine(sets.idle, {
        neck = "Loricate Torque +1",
        ring1 = "Murky Ring",
        back = "Moonlight Cape"
    })
    sets.idle.Weak = set_combine(sets.idle.PDT, {})
    sets.resting = {}
    sets.DayIdle = {}
    sets.NightIdle = {}

    sets.defense.PDT = set_combine(sets.idle.PDT, {})
    sets.defense.MDT = set_combine(sets.idle.PDT, {
        neck = "Warder's Charm +1",
        ear1 = "Etiolation Earring",
        back = "Null Shawl"
    })
    sets.defense.MEVA = set_combine(sets.defense.MDT, {})

    sets.Kiting = { ring2 = "Shneddick Ring" }
    sets.Knockback = {}

    --------------------------------------
    -- Engaged sets
    --------------------------------------

    -- Hybrid default: 37% DT and capped gear haste (26%).
    sets.engaged = {
        ammo = "Coiste Bodhar",
        head = "Malignance Chapeau",
        neck = "Anu Torque",
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Niqmaddu Ring",
        ring2 = gear.gere_ring,
        back = gear.tp_jse_back,
        waist = "Moonbow Belt +1",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }
    sets.engaged.Acc = set_combine(sets.engaged, {
        ammo = "Aurgelmir Orb +1",
        neck = gear.jse_neck,
        ring2 = gear.tvr_ring
    })
    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, {
        neck = "Null Loop",
        ear1 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt"
    })

    -- Null Loop and Murky Ring take the default over the 50% DT cap.
    sets.engaged.PDT = set_combine(sets.engaged, { neck = "Null Loop", ring2 = "Murky Ring" })
    sets.engaged.Acc.PDT = set_combine(sets.engaged.Acc, { neck = "Null Loop", ring2 = "Murky Ring" })
    sets.engaged.FullAcc.PDT = set_combine(sets.engaged.FullAcc, { ring2 = "Murky Ring", waist = "Moonbow Belt +1" })

    -- The "How to Punch Aminon" TP set, in its slot order. Missing pieces are aliases with stand-ins.
    -- Subtle Blow 20 here (Adhemar 8, Schere 3, Hes. Hose 9) + 35 from traits (2100 JP) = capped 50.
    -- Subtle Blow II 25 (Moonbow 15, Sherida 5, Niqmaddu 5). Total 75, the cap.
    -- The guide's pieces give 17 (Bhikku Crown 14, Schere 3). Replace the head stand-in before the
    -- legs one: Bhikku Hose +3 without the Crown leaves Subtle Blow at 71.
    -- Schere Earring uses 20 MP per hit, so keep an eye on MP for Flash and Foil.
    -- HoxneMode puts Hoxne Ampulla in the ammo slot.
    sets.engaged.Aminon = {
        ammo = "Coiste Bodhar",
        head = gear.aminon_tp_head,
        neck = gear.jse_neck,
        ear1 = "Sherida Earring",
        ear2 = "Schere Earring",
        body = gear.aminon_tp_body,
        hands = "Malignance Gloves",
        ring1 = "Niqmaddu Ring",
        ring2 = gear.gere_ring,
        back = gear.tp_jse_back,
        waist = "Moonbow Belt +1",
        legs = gear.aminon_tp_legs,
        feet = gear.aminon_tp_feet
    }
    sets.engaged.Acc.Aminon = sets.engaged.Aminon
    sets.engaged.FullAcc.Aminon = sets.engaged.Aminon

    -- Kick attack +100. Only the Normal / Normal modes wear it, so the others keep
    -- the accuracy, DT and Store TP on Malignance Boots.
    sets.engaged.Footwork = set_combine(sets.engaged, { feet = "Shukuyu Sune-Ate" })

    --------------------------------------
    -- Buff sets
    --------------------------------------

    sets.buff.Doom = set_combine(sets.buff.Doom, {})
    sets.buff.Sleep = {} -- head = "Frenzy Sallet"
    sets.buff.Impetus = { body = gear.af3_body }
    sets.buff.Footwork = {} -- TP feet are in sets.engaged.Footwork.
    sets.buff.FootworkWS = { feet = "Shukuyu Sune-Ate" }
    sets.buff.Boost = { waist = gear.ask_sash }

    -- Worn when Phalanx II is cast on you. Nothing owned for MNK has a Phalanx augment:
    -- Taeon goes up to +3 a piece and Herculean up to +5 a piece.
    --sets.Phalanx_Received = {}

    sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
    sets.Skillchain = { ring2 = "Mujin Band" }

    --------------------------------------
    -- Precast sets
    --------------------------------------

    sets.Enmity = set_combine(sets.idle.PDT, {
        neck = "Moonlight Necklace",
        ear1 = "Cryptic Earring",
        ear2 = "Friomisi Earring",
        body = "Passion Jacket",
        ring2 = "Petrov Ring"
    })

    -- Precast sets to enhance JAs
    sets.precast.JA['Hundred Fists'] = { legs = gear.af2_legs }
    sets.precast.JA['Boost'] = { hands = gear.af1_hands, waist = gear.ask_sash }
    sets.precast.JA['Boost'].OutOfCombat = { hands = gear.af1_hands, waist = gear.ask_sash }
    sets.precast.JA['Dodge'] = { feet = gear.af1_feet }
    sets.precast.JA['Focus'] = { head = gear.af1_head }
    sets.precast.JA['Counterstance'] = { feet = gear.af2_feet }
    sets.precast.JA['Footwork'] = { feet = "Shukuyu Sune-Ate" } -- Only counts at activation.
    sets.precast.JA['Formless Strikes'] = { body = gear.af2_body }
    sets.precast.JA['Mantra'] = { feet = gear.af2_feet }
    sets.precast.JA['Perfect Counter'] = { head = gear.af3_head }

    -- MND for damage. Hesychast's Crown strengthens Penance, so it wins the head slot once owned.
    sets.precast.JA['Chi Blast'] = {
        ammo = "Hydrocera",
        head = gear.af2_head or "Nyame Helm",
        body = "Adamantite Armor",
        hands = "Malignance Gloves",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        waist = "Rumination Sash",
        legs = "Nyame Flanchard",
        feet = "Shukuyu Sune-Ate"
    }

    -- VIT
    sets.precast.JA['Chakra'] = {
        ammo = "Aurgelmir Orb +1",
        head = "Nyame Helm",
        neck = "Elite Royal Collar",
        ear1 = "Tuisto Earring",
        ear2 = "Odnowa Earring +1",
        body = gear.af1_body or "Adamantite Armor",
        hands = gear.af2_hands or "Nyame Gauntlets",
        ring1 = "Niqmaddu Ring",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    -- /DRG. Jumps do not feed TP, so these are for Store TP and accuracy.
    sets.precast.JA['Jump'] = set_combine(sets.engaged, {
        ammo = "Aurgelmir Orb +1",
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.JA['High Jump'] = sets.precast.JA['Jump']

    -- /RUN
    sets.precast.JA['Vallation'] = sets.Enmity
    sets.precast.JA['Valiance'] = sets.Enmity
    sets.precast.JA['Pflug'] = sets.Enmity
    sets.precast.JA['Swordplay'] = sets.Enmity

    -- /WAR
    sets.precast.JA['Provoke'] = sets.Enmity

    -- /DNC
    sets.precast.Waltz = { body = "Passion Jacket", legs = "Dashing Subligar" }
    sets.precast.Waltz['Healing Waltz'] = {}
    sets.precast.Step = set_combine(sets.engaged.FullAcc, {})
    sets.precast.Flourish1 = set_combine(sets.engaged.FullAcc, {})
    sets.precast.Flourish1['Animated Flourish'] = sets.Enmity

    -- Fast cast sets for spells
    sets.precast.FC = set_combine(sets.idle.PDT, {
        ammo = "Impatiens",
        head = "Herculean Helm",
        neck = "Voltsurge Torque",
        ear1 = "Enchntr. Earring +1",
        ear2 = "Loquac. Earring",
        hands = "Leyline Gloves",
        ring1 = "Lebeche Ring",
        ring2 = "Prolix Ring"
    })
    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, { body = "Passion Jacket" })

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------

    -- Default set for any weaponskill that isn't any more specifically defined.
    sets.precast.WS = {
        ammo = "Knobkierrie",
        head = "Nyame Helm",
        neck = "Fotia Gorget",
        ear1 = "Moonshade Earring",
        ear2 = "Sherida Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Niqmaddu Ring",
        ring2 = gear.tvr_ring,
        back = gear.ws_jse_back,
        waist = "Moonbow Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.precast.WSAcc = { neck = "Null Loop", ear2 = gear.jse_ear2 }
    sets.precast.WSFullAcc = {
        ammo = "Aurgelmir Orb +1",
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Telos Earring",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }
    sets.precast.WS.Acc = set_combine(sets.precast.WS, sets.precast.WSAcc)
    sets.precast.WS.FullAcc = set_combine(sets.precast.WS, sets.precast.WSFullAcc)

    -- Specific weaponskill sets.
    sets.precast.WS['Raging Fists'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Howling Fist'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Dragon Kick'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tornado Kick'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Spinning Attack'] = set_combine(sets.precast.WS, {})

    -- Karambit: Asuran Fists damage +50%. It always lands the 8 hit maximum, so multi-attack is
    -- wasted, and TP only adds accuracy, so there is no Moonshade.
    sets.precast.WS['Asuran Fists'] = set_combine(sets.precast.WS, {
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
        waist = "Fotia Belt"
    })

    -- DEX, 5 hits. TP does not add damage, so there is no Moonshade.
    sets.precast.WS['Shijin Spiral'] = set_combine(sets.precast.WS, {
        ammo = "Coiste Bodhar",
        head = "Malignance Chapeau",
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        legs = "Samnuha Tights",
        feet = "Malignance Boots"
    })

    -- Critical hits.
    sets.precast.WS['Victory Smite'] = set_combine(sets.precast.WS, {
        ammo = "Coiste Bodhar",
        head = "Adhemar Bonnet +1",
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
        hands = "Mummu Wrists +2"
    })
    sets.precast.WS["Ascetic's Fury"] = set_combine(sets.precast.WS['Victory Smite'], {})

    -- Staff. Magic accuracy, to land Defense Down.
    sets.precast.WS['Shell Crusher'] = {
        ammo = "Pemphredo Tathlum",
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = "Digni. Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }
    -- One hit, MND / STR.
    sets.precast.WS['Retribution'] = set_combine(sets.precast.WS, {
        neck = "Rep. Plat. Medal",
        ear2 = "Ishvara Earring",
        ring1 = "Epaminondas's Ring"
    })
    sets.precast.WS['Cataclysm'] = set_combine(sets.precast.WS, {
        ammo = "Pemphredo Tathlum",
        head = "Pixie Hairpin +1",
        neck = "Sibyl Scarf",
        ear2 = "Friomisi Earring",
        ring1 = "Archon Ring",
        ring2 = "Shiva Ring +1",
        waist = "Orpheus's Sash"
    })

    sets.precast.WS['Raging Fists'].Acc = set_combine(sets.precast.WS['Raging Fists'], sets.precast.WSAcc)
    sets.precast.WS['Howling Fist'].Acc = set_combine(sets.precast.WS['Howling Fist'], sets.precast.WSAcc)
    sets.precast.WS['Dragon Kick'].Acc = set_combine(sets.precast.WS['Dragon Kick'], sets.precast.WSAcc)
    sets.precast.WS['Tornado Kick'].Acc = set_combine(sets.precast.WS['Tornado Kick'], sets.precast.WSAcc)
    sets.precast.WS['Spinning Attack'].Acc = set_combine(sets.precast.WS['Spinning Attack'], sets.precast.WSAcc)
    sets.precast.WS['Asuran Fists'].Acc = set_combine(sets.precast.WS['Asuran Fists'], sets.precast.WSAcc)
    sets.precast.WS['Shijin Spiral'].Acc = set_combine(sets.precast.WS['Shijin Spiral'], sets.precast.WSAcc)
    sets.precast.WS['Victory Smite'].Acc = set_combine(sets.precast.WS['Victory Smite'], sets.precast.WSAcc)
    sets.precast.WS["Ascetic's Fury"].Acc = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WSAcc)
    sets.precast.WS['Retribution'].Acc = set_combine(sets.precast.WS['Retribution'], sets.precast.WSAcc)

    sets.precast.WS['Raging Fists'].FullAcc = set_combine(sets.precast.WS['Raging Fists'], sets.precast.WSFullAcc)
    sets.precast.WS['Howling Fist'].FullAcc = set_combine(sets.precast.WS['Howling Fist'], sets.precast.WSFullAcc)
    sets.precast.WS['Dragon Kick'].FullAcc = set_combine(sets.precast.WS['Dragon Kick'], sets.precast.WSFullAcc)
    sets.precast.WS['Tornado Kick'].FullAcc = set_combine(sets.precast.WS['Tornado Kick'], sets.precast.WSFullAcc)
    sets.precast.WS['Spinning Attack'].FullAcc = set_combine(sets.precast.WS['Spinning Attack'], sets.precast.WSFullAcc)
    sets.precast.WS['Asuran Fists'].FullAcc = set_combine(sets.precast.WS['Asuran Fists'], sets.precast.WSFullAcc)
    sets.precast.WS['Shijin Spiral'].FullAcc = set_combine(sets.precast.WS['Shijin Spiral'], sets.precast.WSFullAcc)
    sets.precast.WS['Victory Smite'].FullAcc = set_combine(sets.precast.WS['Victory Smite'], sets.precast.WSFullAcc)
    sets.precast.WS["Ascetic's Fury"].FullAcc = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WSFullAcc)
    sets.precast.WS['Retribution'].FullAcc = set_combine(sets.precast.WS['Retribution'], sets.precast.WSFullAcc)

    -- HighBuff: attack-capped physical WS; preserve WS stats, WSD and TP bonus.
    -- Once the Nodowa is rank 25, use gear.jse_neck here in place of Fotia Gorget.
    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        hands = "Malignance Gloves",
    })
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Raging Fists'].HighBuff = set_combine(sets.precast.WS['Raging Fists'], {
        ammo = "Crepuscular Pebble",
        hands = "Malignance Gloves",
    })
    sets.precast.WS['Raging Fists'].HighBuffAcc = set_combine(sets.precast.WS['Raging Fists'].HighBuff, {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Howling Fist'].HighBuff = set_combine(sets.precast.WS['Howling Fist'], {
        ammo = "Crepuscular Pebble",
        hands = "Malignance Gloves",
    })
    sets.precast.WS['Howling Fist'].HighBuffAcc = set_combine(sets.precast.WS['Howling Fist'].HighBuff, {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Dragon Kick'].HighBuff = set_combine(sets.precast.WS['Dragon Kick'], {
        ammo = "Crepuscular Pebble",
        hands = "Malignance Gloves",
    })
    sets.precast.WS['Dragon Kick'].HighBuffAcc = set_combine(sets.precast.WS['Dragon Kick'].HighBuff, {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Tornado Kick'].HighBuff = set_combine(sets.precast.WS['Tornado Kick'], {
        ammo = "Crepuscular Pebble",
        hands = "Malignance Gloves",
    })
    sets.precast.WS['Tornado Kick'].HighBuffAcc = set_combine(sets.precast.WS['Tornado Kick'].HighBuff, {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Spinning Attack'].HighBuff = set_combine(sets.precast.WS['Spinning Attack'], {
        ammo = "Crepuscular Pebble",
        hands = "Malignance Gloves",
    })
    sets.precast.WS['Spinning Attack'].HighBuffAcc = set_combine(sets.precast.WS['Spinning Attack'].HighBuff, {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
    })
    -- Multi-attack is wasted at 8 hits, so the body is free for Physical damage limit +6%.
    sets.precast.WS['Asuran Fists'].HighBuff = set_combine(sets.precast.WS['Asuran Fists'], {
        ammo = "Crepuscular Pebble",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
    })
    sets.precast.WS['Asuran Fists'].HighBuffAcc = set_combine(sets.precast.WS['Asuran Fists'].HighBuff, {
        neck = "Null Loop",
        waist = "Null Belt",
    })
    sets.precast.WS['Shijin Spiral'].HighBuff = set_combine(sets.precast.WS['Shijin Spiral'], {
        ammo = "Crepuscular Pebble",
    })
    sets.precast.WS['Shijin Spiral'].HighBuffAcc = set_combine(sets.precast.WS['Shijin Spiral'].HighBuff, {
        neck = "Null Loop",
        legs = "Malignance Tights",
    })
    sets.precast.WS['Victory Smite'].HighBuff = set_combine(sets.precast.WS['Victory Smite'], {
        ammo = "Crepuscular Pebble",
    })
    sets.precast.WS['Victory Smite'].HighBuffAcc = set_combine(sets.precast.WS['Victory Smite'].HighBuff, {
        neck = "Null Loop",
        hands = "Malignance Gloves",
    })
    sets.precast.WS["Ascetic's Fury"].HighBuff = set_combine(sets.precast.WS["Ascetic's Fury"], {
        ammo = "Crepuscular Pebble",
    })
    sets.precast.WS["Ascetic's Fury"].HighBuffAcc = set_combine(sets.precast.WS["Ascetic's Fury"].HighBuff, {
        neck = "Null Loop",
        hands = "Malignance Gloves",
    })
    sets.precast.WS['Retribution'].HighBuff = set_combine(sets.precast.WS['Retribution'], {
        ammo = "Crepuscular Pebble",
    })
    sets.precast.WS['Retribution'].HighBuffAcc = set_combine(sets.precast.WS['Retribution'].HighBuff, {
        neck = "Null Loop",
        ear2 = gear.jse_ear2,
    })

    -- Aminon: used for every WS while HybridMode is Aminon, whatever the WeaponskillMode.
    -- The guide's set except the hands: "Bhikku Gloves +3" still to get (Malignance Gloves for now).
    -- Subtle Blow 12 here (Ken. Samue) + 35 from traits (2100 JP) = 47.
    -- Subtle Blow II 30 (Moonbow 15, Sherida 5, Niqmaddu 5, Mpaca's Hose 5). Total 77, over the 75 cap.
    -- Keep Ken. Samue +1 in every Aminon WS: without it Subtle Blow drops to 65.
    sets.precast.WS.Aminon = set_combine(sets.precast.WS.HighBuff, {
        head = "Mpaca's Cap",
        neck = gear.jse_neck,
        body = "Ken. Samue +1",
        legs = "Mpaca's Hose",
        feet = "Mpaca's Boots",
    })
    sets.precast.WS['Raging Fists'].Aminon = set_combine(sets.precast.WS.Aminon, {})
    sets.precast.WS['Howling Fist'].Aminon = set_combine(sets.precast.WS.Aminon, {})
    sets.precast.WS['Dragon Kick'].Aminon = set_combine(sets.precast.WS.Aminon, {})
    sets.precast.WS['Tornado Kick'].Aminon = set_combine(sets.precast.WS.Aminon, {})
    sets.precast.WS['Spinning Attack'].Aminon = set_combine(sets.precast.WS.Aminon, {})
    sets.precast.WS['Asuran Fists'].Aminon = set_combine(sets.precast.WS.Aminon, {
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Shijin Spiral'].Aminon = set_combine(sets.precast.WS.Aminon, {
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
        feet = "Malignance Boots",
    })
    sets.precast.WS['Victory Smite'].Aminon = set_combine(sets.precast.WS.Aminon, {
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS["Ascetic's Fury"].Aminon = set_combine(sets.precast.WS.Aminon, {
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
    })

    -- Swap to these on Moonshade using WS if at 3000 TP
    sets.MaxTP = { ear1 = "Schere Earring" }
    sets.AccMaxTP = { ear1 = "Telos Earring" }

    --------------------------------------
    -- Midcast sets
    --------------------------------------

    sets.midcast.FastRecast = set_combine(sets.precast.FC, { ammo = "Staunch Tathlum +1" })
    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, { body = "Passion Jacket" })

    -- /RUN
    sets.midcast.Flash = sets.Enmity
    sets.midcast.Foil = sets.Enmity

    -- /DRK. Magic accuracy, with capped gear haste (26%) for recast.
    sets.midcast['Dark Magic'] = {
        ammo = "Pemphredo Tathlum",
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = "Digni. Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }
    sets.midcast.Absorb = set_combine(sets.midcast['Dark Magic'], {})
    sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {})
end

-- HybridMode Aminon forces the Subtle Blow WS sets, so TP and WS gear cannot get out of step.
function get_custom_wsmode(spell, spellMap, ws_mode)
    if state.HybridMode.value == 'Aminon' then
        return 'Aminon'
    end
end

-- Penance callout. The game does not show how long a debuff on a mob has left, so this is
-- timed from your own Chi Blast. Using Chi Blast again restarts it.
local penance_target = nil
local penance_warn_time = 0

function user_job_aftercast(spell, spellMap, eventArgs)
    if spell.english == 'Chi Blast' and not spell.interrupted then
        penance_target = spell.target.id
        penance_warn_time = os.clock() + penance_duration - penance_warn_at
    end
end

windower.raw_register_event('prerender', function()
    if not penance_target or os.clock() < penance_warn_time then return end

    local mob = windower.ffxi.get_mob_by_id(penance_target)
    penance_target = nil
    if not state.PenanceCallout.value or not mob or mob.hpp == 0 then return end

    local message = 'Penance wears off in ' .. penance_warn_at .. ' seconds!'
    local party = windower.ffxi.get_party()
    if party and party.p1 then
        windower.chat.input('/p ' .. message)
    else
        add_to_chat(122, message)
    end
end)

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    if player.sub_job == 'DNC' then
        set_macro_page(5, 20)
    elseif player.sub_job == 'NIN' then
        set_macro_page(4, 20)
    elseif player.sub_job == 'THF' then
        set_macro_page(6, 20)
    elseif player.sub_job == 'RUN' then
        set_macro_page(7, 20)
    else
        set_macro_page(6, 20)
    end
end
