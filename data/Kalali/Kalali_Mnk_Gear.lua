-- Every equipped item is listed for MNK in OWNEDGEAR.md (2026-12-20).
-- Aliases still set to nil are pieces not owned yet, so a slot that uses one is simply left out.
-- Fill in the alias when a piece is acquired.
--
-- Fastest TP gain:
--   gs c set OffenseMode TP     TP gain ahead of damage and accuracy. Set it to Normal to go back.
--
-- Aminon / Sortie:
--   gs c aminon                 Subtle Blow TP and WS sets (HybridMode Aminon), and back off again.
--   gs c toggle HoxneMode       Locks Hoxne Ampulla in the ammo slot. Use the item after it is on.
--
-- Kalali_Mnk_Extras.lua (settings are at the top of that file):
--   gs c toggle SchereMode      Schere Earring on or off in every set. Off to tank. Alt+Backspace.
--   gs c toggle PenanceCallout  Party messages before Penance wears off, and when it does.
include('Kalali_Mnk_Extras.lua')

function character_user_job_setup()
    state.OffenseMode:options('Normal', 'Acc', 'FullAcc', 'TP')
    state.WeaponskillMode:options('Match', 'Normal', 'Acc', 'FullAcc', 'HighBuff', 'HighBuffAcc')
    state.HybridMode:options('Normal', 'PDT', 'Aminon')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal', 'PDT')
    state.Weapons:options('Godhands', 'Staff', 'Barehanded')
    default_weapons = 'Godhands'
    autows_list = { Godhands = 'Howling Fist', Staff = 'Retribution' }
    autows = 'Howling Fist'

    state.ExtraMeleeMode = M { ['description'] = 'Extra Melee Mode', 'None' }

    gear.jse_neck = "Mnk. Nodowa +2" -- Rank 22 of 25 (2026-12-31). Rank 25 gives Physical damage limit +10%.
    gear.jse_ear2 = "Bhikku Earring +2"

    -- Artifact gear.
    gear.af1_head = nil  -- "Anchorite's Crown": Focus
    gear.af1_body = nil  -- "Anchorite's Cyclas": Chakra
    gear.af1_hands = nil -- "Anchorite's Gloves": Boost
    gear.af1_feet = "Anch. Gaiters +4" -- Dodge. TP feet, and kick WS feet while Footwork is up.

    -- Relic gear.
    gear.af2_head = "Hes. Crown +1" -- Penance (any tier with the augment)
    gear.af2_body = nil  -- "Hesychast's Cyclas": Formless Strikes
    gear.af2_hands = "Hes. Gloves +2" -- Chakra
    gear.af2_legs = "Hes. Hose +2" -- Hundred Fists
    gear.af2_feet = nil -- "Hesychast's Gaiters": Mantra, Counterstance

    -- Empyrean gear.
    gear.af3_head = "Bhikku Crown +3"  -- Perfect Counter. Subtle Blow +14.
    gear.af3_body = "Bhikku Cyclas +3" -- Impetus
    gear.af3_hands = "Bhikku Gloves +3"
    gear.af3_legs = "Bhikku Hose +3"
    gear.af3_feet = nil -- "Bhikku Gaiters +3": Footwork +16%. Shukuyu Sune-Ate (+15%) covers it.

    -- List of gear I want, could be BiS. When I get the item, can replace it here.
    -- Two capes, by choice. See "Extra capes" in AMINON_MNK_GEAR.md for where more would add damage.
    -- Double Attack: everyday TP (no Ampulla) and every weapon skill.
    gear.da_back = { name = "Segomo's Mantle", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'STR+10', '"Dbl.Atk."+10', 'Phys. dmg. taken-10%', } }
    -- Store TP: Aminon TP only. The Ampulla gives 100% Double Attack there, so a DA cape adds nothing.
    gear.stp_back = { name = "Segomo's Mantle", augments = { 'DEX+20', 'Accuracy+20 Attack+20', 'Accuracy+10', '"Store TP"+10', 'Phys. dmg. taken-10%', } }
    gear.ask_sash = nil             -- "Ask Sash": Regain +200 and WSD +5% while Boost is up


    -- Additional local binds
    send_command('bind ^` input /ja "Boost" <me>')
    send_command('bind !` input /ja "Perfect Counter" <me>')
    send_command('bind ^backspace input /ja "Mantra" <me>')
    send_command('bind !backspace gs c toggle SchereMode')
    send_command('bind @` gs c cycle SkillchainMode')

    select_default_macro_book()
end

function init_gear_sets()
    --------------------------------------
    -- Weapons sets
    --------------------------------------

    sets.weapons.Godhands = { main = "Godhands" }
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

    -- The BG Wiki Community Monk Guide TP set. Missing pieces are aliases with stand-ins.
    -- DT -40% (Bhikku Crown 11, Mpaca's Doublet 10, Malignance Gloves 5, Bhikku Hose 14). The Double
    -- Attack Segomo's Mantle adds PDT -10%.
    sets.engaged = {
        ammo = "Coiste Bodhar",
        head = gear.af3_head,
        neck = gear.jse_neck,
        ear1 = "Sherida Earring",
        ear2 = "Schere Earring",
        body = "Mpaca's Doublet",
        hands = "Malignance Gloves",
        ring1 = "Niqmaddu Ring",
        ring2 = "Gere Ring",
        back = gear.da_back,
        waist = "Moonbow Belt +1",
        legs = gear.af3_legs,
        feet = gear.af1_feet
    }
    -- Store TP cape: about +32 accuracy over the DA cape (Acc +10, DEX +30), with the same
    -- Kick Attacks +10 and PDT -10%. It also beats Null Shawl here: similar accuracy, plus kicks.
    sets.engaged.Acc = set_combine(sets.engaged, {
        ammo = "Aurgelmir Orb +1",
        ring2 = gear.tvr_ring,
        back = gear.stp_back
    })
    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, {
        neck = "Null Loop",
        ear1 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt"
    })

    -- OffenseMode TP: the most TP per attack round, ahead of damage and accuracy. Store TP and
    -- multi-attack, with gear haste still capped (26%). Less accuracy than the default set.
    -- The Store TP cape beats the Double Attack one here, and keeps Kick Attacks +10.
    sets.engaged.TP = {
        ammo = "Coiste Bodhar",
        head = "Malignance Chapeau",
        neck = gear.jse_neck, -- Kick Attacks +25. Kicks give TP too.
        ear1 = "Sherida Earring",
        ear2 = "Dedition Earring",
        body = "Malignance Tabard", -- Stays on during Impetus. See user_job_customize_melee_set.
        hands = "Adhemar Wrist. +1",
        ring1 = "Epona's Ring",
        ring2 = "Gere Ring",
        back = gear.stp_back,
        waist = "Moonbow Belt +1",
        legs = gear.af3_legs,
        feet = "Herculean Boots"
    }

    -- Null Loop and Murky Ring take the default over the 50% DT cap.
    sets.engaged.PDT = set_combine(sets.engaged, { neck = "Null Loop", ring2 = "Murky Ring" })
    sets.engaged.Acc.PDT = set_combine(sets.engaged.Acc, { neck = "Null Loop", ring2 = "Murky Ring" })
    sets.engaged.FullAcc.PDT = set_combine(sets.engaged.FullAcc, { ring2 = "Murky Ring", waist = "Moonbow Belt +1" })
    sets.engaged.TP.PDT = set_combine(sets.engaged.TP, { neck = "Null Loop", ring2 = "Murky Ring" })

    -- The "How to Punch Aminon" TP set, in its slot order. Missing pieces are aliases with stand-ins.
    -- Subtle Blow 17 here (Bhikku Crown 14, Schere 3) + 35 from traits (2100 JP) = capped 50.
    -- Subtle Blow II 25 (Moonbow 15, Sherida 5, Niqmaddu 5). Total 75, the cap.
    -- Schere Earring uses 20 MP and sheds 20 enmity per hit. Turn SchereMode off to tank: Dignitary's
    -- Earring takes its place (Subtle Blow 19 here, still capped).
    -- HoxneMode puts Hoxne Ampulla in the ammo slot.
    sets.engaged.Aminon = {
        ammo = "Coiste Bodhar",
        head = gear.af3_head,
        neck = gear.jse_neck,
        ear1 = "Sherida Earring",
        ear2 = "Schere Earring",
        body = gear.af3_body,
        hands = "Malignance Gloves",
        ring1 = "Niqmaddu Ring",
        ring2 = "Gere Ring",
        back = gear.stp_back,
        waist = "Moonbow Belt +1",
        legs = gear.af3_legs,
        feet = gear.af1_feet
    }
    sets.engaged.Acc.Aminon = sets.engaged.Aminon
    sets.engaged.FullAcc.Aminon = sets.engaged.Aminon
    sets.engaged.TP.Aminon = sets.engaged.Aminon

    -- No Footwork TP set: Anch. Gaiters +4 are already the TP feet. Shukuyu Sune-Ate only matter
    -- when Footwork is used (sets.precast.JA['Footwork']).

    --------------------------------------
    -- Buff sets
    --------------------------------------

    sets.buff.Doom = set_combine(sets.buff.Doom, {})
    sets.buff.Sleep = {} -- head = "Frenzy Sallet"
    sets.buff.Impetus = { body = gear.af3_body }
    sets.buff.Footwork = {} -- Anch. Gaiters +4 are already the TP feet.
    sets.buff.FootworkWS = { feet = gear.af1_feet } -- Dragon Kick and Tornado Kick while Footwork is up.
    -- Victory Smite and Ascetic's Fury while Impetus is up (BG Wiki "Impetus UP" set).
    sets.buff.ImpetusWS = { ammo = "Coiste Bodhar", ear2 = "Schere Earring", body = gear.af3_body }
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
        -- waist: Rumination Sash (MND+4) is stored; a belt with more MND would be the upgrade.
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

    -- The BG Wiki Community Monk Guide sets. No Nyame on multi-hit WS: Weapon skill damage only adds
    -- to the first hit, so it is for one-hit WS (Retribution, Cataclysm) only.
    -- Kept in place of the guide's Ken. Jinpachi +1, Tatena. Harama. +1, Odr Earring and Mache Earring +1:
    -- Mpaca's Cap, Schere Earring and Bhikku Earring +2. Ken. Samue +1 and Mpaca's Cap also take
    -- the guide's Adhemar Jacket +1 and Adhemar Bonnet +1 slots.
    -- Default set for any weaponskill that isn't more specifically defined: BG Wiki Raging Fists.
    sets.precast.WS = {
        ammo = "Knobkierrie",
        head = "Mpaca's Cap",
        neck = "Fotia Gorget",
        ear1 = "Sherida Earring",
        ear2 = "Moonshade Earring",
        body = "Ken. Samue +1",
        hands = gear.af3_hands,
        ring1 = "Niqmaddu Ring",
        ring2 = "Gere Ring",
        back = gear.da_back,
        waist = "Moonbow Belt +1",
        legs = "Mpaca's Hose",
        feet = "Herculean Boots"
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
    -- HighBuff (attack capped): BG Wiki swaps Fotia Gorget for Mnk. Nodowa +2 at the attack cap.
    sets.precast.WSHighBuff = { neck = gear.jse_neck }
    sets.precast.WS.Acc = set_combine(sets.precast.WS, sets.precast.WSAcc)
    sets.precast.WS.FullAcc = set_combine(sets.precast.WS, sets.precast.WSFullAcc)

    -- Specific weaponskill sets.
    sets.precast.WS['Raging Fists'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Howling Fist'] = set_combine(sets.precast.WS, {
        ear1 = "Schere Earring"
    })
    -- Kick WS: BG Wiki Tornado Kick. sets.buff.FootworkWS adds the feet while Footwork is up.
    sets.precast.WS['Tornado Kick'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Dragon Kick'] = set_combine(sets.precast.WS['Tornado Kick'], {})
    sets.precast.WS['Spinning Attack'] = set_combine(sets.precast.WS, {})

    -- Asuran Fists: not in the BG Wiki guide. It always lands the 8 hit
    -- maximum, so multi-attack is wasted, and TP only adds accuracy, so there is no Moonshade.
    sets.precast.WS['Asuran Fists'] = set_combine(sets.precast.WS, {
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
        waist = "Fotia Belt"
    })

    -- DEX, 5 hits. BG Wiki "Max Damage" set. TP does not add damage, so there is no Moonshade.
    sets.precast.WS['Shijin Spiral'] = set_combine(sets.precast.WS, {
        ammo = "Aurgelmir Orb +1",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard"
    })

    -- Critical hits. BG Wiki "Impetus DOWN" set; sets.buff.ImpetusWS swaps in the Impetus UP pieces.
    sets.precast.WS['Victory Smite'] = set_combine(sets.precast.WS, {
        ear2 = "Schere Earring"
    })
    sets.precast.WS["Ascetic's Fury"] = set_combine(sets.precast.WS['Victory Smite'], {})

    -- Staff. Magic accuracy, to land Defense Down. BG Wiki set; Bhikku Gaiters +3 not owned.
    sets.precast.WS['Shell Crusher'] = {
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Moonlight Necklace",
        ear1 = "Crep. Earring",
        ear2 = "Digni. Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = gear.da_back,
        waist = "Acuity Belt +1",
        legs = gear.af3_legs,
        feet = gear.af3_feet or "Malignance Boots"
    }
    -- One hit, MND / STR. Weapon skill damage counts here.
    sets.precast.WS['Retribution'] = {
        ammo = "Knobkierrie",
        head = "Nyame Helm",
        neck = "Rep. Plat. Medal",
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = gear.tvr_ring,
        back = gear.da_back,
        waist = "Moonbow Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    -- BG Wiki set.
    sets.precast.WS['Cataclysm'] = {
        ammo = "Pemphredo Tathlum",
        head = "Pixie Hairpin +1",
        neck = "Sibyl Scarf",
        ear1 = "Moonshade Earring",
        ear2 = "Friomisi Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Archon Ring",
        ring2 = "Metamor. Ring +1",
        back = gear.da_back,
        waist = "Orpheus's Sash",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, sets.precast.WSHighBuff)
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    -- Accuracy and HighBuff versions of each weaponskill. The gear they add is listed above in
    -- sets.precast.WSAcc, sets.precast.WSFullAcc and sets.precast.WSHighBuff.
    sets.precast.WS['Raging Fists'].Acc = set_combine(sets.precast.WS['Raging Fists'], sets.precast.WSAcc)
    sets.precast.WS['Raging Fists'].FullAcc = set_combine(sets.precast.WS['Raging Fists'], sets.precast.WSFullAcc)
    sets.precast.WS['Raging Fists'].HighBuff = set_combine(sets.precast.WS['Raging Fists'], sets.precast.WSHighBuff)
    sets.precast.WS['Raging Fists'].HighBuffAcc = set_combine(sets.precast.WS['Raging Fists'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Howling Fist'].Acc = set_combine(sets.precast.WS['Howling Fist'], sets.precast.WSAcc)
    sets.precast.WS['Howling Fist'].FullAcc = set_combine(sets.precast.WS['Howling Fist'], sets.precast.WSFullAcc)
    sets.precast.WS['Howling Fist'].HighBuff = set_combine(sets.precast.WS['Howling Fist'], sets.precast.WSHighBuff)
    sets.precast.WS['Howling Fist'].HighBuffAcc = set_combine(sets.precast.WS['Howling Fist'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Dragon Kick'].Acc = set_combine(sets.precast.WS['Dragon Kick'], sets.precast.WSAcc)
    sets.precast.WS['Dragon Kick'].FullAcc = set_combine(sets.precast.WS['Dragon Kick'], sets.precast.WSFullAcc)
    sets.precast.WS['Dragon Kick'].HighBuff = set_combine(sets.precast.WS['Dragon Kick'], sets.precast.WSHighBuff)
    sets.precast.WS['Dragon Kick'].HighBuffAcc = set_combine(sets.precast.WS['Dragon Kick'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Tornado Kick'].Acc = set_combine(sets.precast.WS['Tornado Kick'], sets.precast.WSAcc)
    sets.precast.WS['Tornado Kick'].FullAcc = set_combine(sets.precast.WS['Tornado Kick'], sets.precast.WSFullAcc)
    sets.precast.WS['Tornado Kick'].HighBuff = set_combine(sets.precast.WS['Tornado Kick'], sets.precast.WSHighBuff)
    sets.precast.WS['Tornado Kick'].HighBuffAcc = set_combine(sets.precast.WS['Tornado Kick'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Spinning Attack'].Acc = set_combine(sets.precast.WS['Spinning Attack'], sets.precast.WSAcc)
    sets.precast.WS['Spinning Attack'].FullAcc = set_combine(sets.precast.WS['Spinning Attack'], sets.precast.WSFullAcc)
    sets.precast.WS['Spinning Attack'].HighBuff = set_combine(sets.precast.WS['Spinning Attack'], sets.precast.WSHighBuff)
    sets.precast.WS['Spinning Attack'].HighBuffAcc = set_combine(sets.precast.WS['Spinning Attack'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Asuran Fists'].Acc = set_combine(sets.precast.WS['Asuran Fists'], sets.precast.WSAcc)
    sets.precast.WS['Asuran Fists'].FullAcc = set_combine(sets.precast.WS['Asuran Fists'], sets.precast.WSFullAcc)
    sets.precast.WS['Asuran Fists'].HighBuff = set_combine(sets.precast.WS['Asuran Fists'], sets.precast.WSHighBuff)
    sets.precast.WS['Asuran Fists'].HighBuffAcc = set_combine(sets.precast.WS['Asuran Fists'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Shijin Spiral'].Acc = set_combine(sets.precast.WS['Shijin Spiral'], sets.precast.WSAcc)
    sets.precast.WS['Shijin Spiral'].FullAcc = set_combine(sets.precast.WS['Shijin Spiral'], sets.precast.WSFullAcc)
    sets.precast.WS['Shijin Spiral'].HighBuff = set_combine(sets.precast.WS['Shijin Spiral'], sets.precast.WSHighBuff)
    sets.precast.WS['Shijin Spiral'].HighBuffAcc = set_combine(sets.precast.WS['Shijin Spiral'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Victory Smite'].Acc = set_combine(sets.precast.WS['Victory Smite'], sets.precast.WSAcc)
    sets.precast.WS['Victory Smite'].FullAcc = set_combine(sets.precast.WS['Victory Smite'], sets.precast.WSFullAcc)
    sets.precast.WS['Victory Smite'].HighBuff = set_combine(sets.precast.WS['Victory Smite'], sets.precast.WSHighBuff)
    sets.precast.WS['Victory Smite'].HighBuffAcc = set_combine(sets.precast.WS['Victory Smite'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS["Ascetic's Fury"].Acc = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WSAcc)
    sets.precast.WS["Ascetic's Fury"].FullAcc = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WSFullAcc)
    sets.precast.WS["Ascetic's Fury"].HighBuff = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WSHighBuff)
    sets.precast.WS["Ascetic's Fury"].HighBuffAcc = set_combine(sets.precast.WS["Ascetic's Fury"].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    sets.precast.WS['Retribution'].Acc = set_combine(sets.precast.WS['Retribution'], sets.precast.WSAcc)
    sets.precast.WS['Retribution'].FullAcc = set_combine(sets.precast.WS['Retribution'], sets.precast.WSFullAcc)
    sets.precast.WS['Retribution'].HighBuff = set_combine(sets.precast.WS['Retribution'], sets.precast.WSHighBuff)
    sets.precast.WS['Retribution'].HighBuffAcc = set_combine(sets.precast.WS['Retribution'].HighBuff, { neck = "Null Loop", ear2 = gear.jse_ear2 })

    -- Asuran Fists: multi-attack is wasted at 8 hits, so the body is free for Physical damage limit +6%.
    sets.precast.WS['Asuran Fists'].HighBuff.body = "Malignance Tabard"
    sets.precast.WS['Asuran Fists'].HighBuffAcc.body = "Malignance Tabard"
    sets.precast.WS['Asuran Fists'].HighBuffAcc.waist = "Null Belt"
    sets.precast.WS['Retribution'].HighBuff.neck = "Rep. Plat. Medal"

    -- Aminon: used for every WS while HybridMode is Aminon, whatever the WeaponskillMode.
    -- The guide's set.
    -- Subtle Blow 12 here (Ken. Samue) + 35 from traits (2100 JP) = 47.
    -- Subtle Blow II 30 (Moonbow 15, Sherida 5, Niqmaddu 5, Mpaca's Hose 5). Total 77, over the 75 cap.
    -- Keep Ken. Samue +1 in every Aminon WS: without it Subtle Blow drops to 65.
    sets.precast.WS.Aminon = set_combine(sets.precast.WS.HighBuff, {
        head = "Mpaca's Cap",
        neck = gear.jse_neck,
        body = "Ken. Samue +1",
        hands = gear.af3_hands,
        ring2 = gear.tvr_ring,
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
    -- These have to land in the slot Moonshade is in: ear2 for most weapon skills, ear1 for the two staff ones.
    sets.MaxTP = { ear2 = "Schere Earring" }
    sets.MaxTP['Howling Fist'] = { ear1 = "Schere Earring", ear2 = "Sherida Earring" } -- Already has Schere in ear1.
    sets.MaxTP['Retribution'] = { ear1 = "Schere Earring" }
    sets.MaxTP['Cataclysm'] = { ear1 = "Schere Earring" }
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

-- Impetus normally swaps in Bhikku Cyclas +3, for damage. OffenseMode TP keeps its own body instead.
function user_job_customize_melee_set(meleeSet)
    if state.OffenseMode.value == 'TP' and state.HybridMode.value == 'Normal' and state.Buff['Impetus'] then
        meleeSet = set_combine(meleeSet, { body = sets.engaged.TP.body })
    end
    return meleeSet
end

-- HybridMode Aminon forces the Subtle Blow WS sets, so TP and WS gear cannot get out of step.
function get_custom_wsmode(spell, spellMap, ws_mode)
    if state.HybridMode.value == 'Aminon' then
        return 'Aminon'
    end
end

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
