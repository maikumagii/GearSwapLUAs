function character_user_job_setup()
    -- Options: Override default values
    state.OffenseMode:options('Normal', 'Acc')
    state.WeaponskillMode:options('Match', 'Acc', 'HighBuff', 'HighBuffAcc', 'Proc')
    state.HybridMode:options('Normal', 'DT', 'AminonMNK')
    state.CastingMode:options('Normal', 'Resistant', 'AoE')
    state.IdleMode:options('Normal', 'NoRefresh', 'DT')
    state.Weapons:options('None', 'Naegling', 'Prime', 'DualPrime', 'DualPrimeTP', --[[ 'Aeneas', 'DualWeapons',]] 'DualNaegling',
        'DualCarn' --[[,'DualTauret', 'DualAeolian']])
    state.WeaponSets:options('Default', 'Dual')
    weapon_sets = {
        ['Default'] = { 'None', 'Naegling', 'Prime' },
        ['Dual'] = { 'DualNaegling', 'DualCarn', 'DualPrime', 'DualPrimeTP' },
    }
    default_weapons = 'Naegling'
    default_dual_weapons = 'DualNaegling'

    gear.melee_dw_back = {}
    gear.melee_str_wsd_back = { name = "Intarabus's Cape", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'STR+10', 'Weapon skill damage +10%', } }
    gear.melee_chr_wsd_back = gear.melee_str_wsd_back
    gear.melee_dex_wsd_back = gear.melee_str_wsd_back
    gear.melee_int_wsd_back = gear.melee_str_wsd_back
    gear.magic_jse_back = { name = "Intarabus's Cape", augments = { 'CHR+20', 'Mag. Acc.+10', '"Fast Cast"+10%', 'Mag. Acc.+20/Mag. Dmg.+20', } }

    gear.linos_str_wsd = { name = "Linos", augments = { 'STR+8', 'Attack+15', 'Weapon skill damage +2%' } } -- Savage Blade
    gear.linos_chr_wsd = { name = "Linos", augments = { 'CHR+8', 'Attack+20', 'Weapon skill damage +3%' } } -- Mordant Rime
    gear.linos_dex_wsd = gear.linos_chr_wsd                                                                                      -- Rudra's Storm
    gear.linos_int_wsd = gear.linos_chr_wsd                                                                                      -- Aeolian Edge
    gear.linos_fc = gear.linos_chr_wsd
    -- BRD DD TP augment targets.
    -- Linos: Snowslit Acc/Atk+15 or Acc+20, Dusktip QA+3, Leafslit/Leaftip Store TP+4 or DA+3.
    gear.linos_tp = { name = "Linos", augments = { 'Accuracy+19', '"Store TP"+4', 'Quadruple Attack +3%' } }
    gear.telchine_tp_legs = "Volte Tights"
    --  1  Telchine Braconi              Acc+20 or Acc/Atk+15, Store TP+6, DEX+10; base Double Attack+3%.
    gear.telchine_tp_feet = "Nyame Sollerets"
    --  2  Telchine Pigaches             Acc+10, Store TP+6, DEX+10; pure TP option over Nyame when defense is safe.
    gear.chironic_tp_head = "Aya. Zucchetto +2"
    --  3  Chironic Hat                  Domain/Reisenjima target; chase Acc/Atk plus TA/STP/QA/Haste rolls.
    gear.chironic_tp_hands = "Bunzi's Gloves"
    --  5  Chironic Gloves               Domain/Reisenjima target; only beats Bunzi with excellent multiattack/STP.
    gear.chironic_tp_feet = "Nyame Sollerets"
    --  4  Chironic Slippers             Domain/Reisenjima target; best first Chironic DD TP augment chase.
    -- JSE Weapon/Neck/Earring
    gear.jse_ear2 = "Fili Earring +1"
    gear.jse_neck = "Bard's Charm +2"

    -- Artifact Gear
    gear.af1_head = "Brioso Roundlet +4"
    gear.af1_body = "Brioso Justau. +3"
    gear.af1_hands = "Brioso Cuffs +3"
    gear.af1_legs = "Brioso Cannions +3"
    gear.af1_feet = "Brioso Slippers +4"

    -- Relic Gear
    gear.af2_head = {}
    gear.af2_body = "Bihu Just. +4"
    gear.af2_hands = {}
    gear.af2_legs = {}
    gear.af2_feet = "Bihu Slippers +1" --"Bihu Slippers +3"

    -- Empy Gear
    gear.af3_head = "Fili Calot +2"
    gear.af3_body = "Fili Hongreline +2"
    gear.af3_hands = "Fili Manchettes +2"
    gear.af3_legs = "Fili Rhingrave +2"
    gear.af3_feet = "Fili Cothurnes +2"

    -- List of gear I want, could be BiS. When I get the item, can replace it here
    -- Actually important
    gear.aeneas = "Naegling"
    gear.linos_fc = "Daurdabla"
    gear.baetyl_pendant = gear.jse_neck
    --  3  Baetyl Pendant                FC +4%, MAB +13
    gear.hieros_mittens = "Inyan. Dastanas +2"
    --  1  Hieros Mittens                Cursna Set
    gear.shadow_ring = "Shadow Ring"
    --  7  Shadow Ring                   Death protection, MDB
    gear.shadow_mantle = "Null Shawl"
    --  2  Shadow Mantle                 Phys Annul
    gear.engulfer_cape = "Null Shawl"
    --  2  Engulfer Cape +1              -4% MDT, Magic Absorb
    gear.luminary_sash = "Embla Sash"
    --  1  Luminary Sash                 Conserve MP / MND
    gear.fuchonoobi = "Eschan Stone"
    --  2  Fucho-no-obi                  +8 Drain/Aspirt Potency
    gear.kentarch_belt = "Sailfi Belt +1" -- DEX



    info.ExtraSongInstrument = 'Daurdabla'
    -- How many extra songs we can keep from Daurdabla/Terpander
    info.ExtraSongs = 2

    -- Set this to false if you don't want to use custom timers.
    state.UseCustomTimers = M(false, 'Use Custom Timers')

    -- Additional local binds
    send_command('bind ^` gs c cycle ExtraSongsMode')
    send_command('bind !` input /ma "Chocobo Mazurka" <me>')
    send_command('bind @` gs c cycle MagicBurstMode')
    send_command('bind @f10 gs c cycle RecoverMode')
    send_command('bind @f8 gs c toggle AutoNukeMode')
    send_command('bind !f7 gs c cycle CarnMode')

    select_default_macro_book()
end

function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------

    -- Weapons sets
    -- Stage 3: Ruthless Stroke and Prime aftermath are available only in Sortie.
    sets.weapons.Prime = { main = "Mpu Gandring", sub = "Genmei Shield" }
    sets.weapons.DualPrime = { main = "Mpu Gandring", sub = "Gleti's Knife" }
    sets.weapons.DualPrimeTP = { main = "Mpu Gandring", sub = gear.tp_bonus_dagger }
    --sets.weapons.Aeneas = { main = "Aeneas", sub = "Genmei Shield" }
    --sets.weapons.DualWeapons = { main = "Aeneas", sub = gear.tp_bonus_dagger }
    sets.weapons.DualNaegling = { main = "Naegling", sub = gear.tp_bonus_dagger }
    sets.weapons.DualCarn = { main = "Carnwenhan", sub = "Gleti's Knife" }
    sets.weapons.Naegling = { main = "Naegling", sub = "Genmei Shield" }
    --sets.weapons.DualTauret = { main = "Tauret", sub = "Gleti's Knife" }
    --sets.weapons.DualAeolian = { main = "Tauret", sub = "Malevolence" }

    sets.buff.Sublimation = { waist = "Embla Sash" }
    sets.buff.DTSublimation = { waist = "Embla Sash" }
    -- Precast Sets

    -- Fast cast sets for spells
    -- Fast Cast cap is 80%. Kali 7, Bunzi 10, Voltsurge 4, earrings 4, Inyanga 14, Leyline 6,
    -- Kishar 4, Prolix 2, cape 10, Witful 3, Kaykaus Tights 7, Fili Cothurnes 10 = 81%.
    sets.precast.FC = {
        main = "Kali",
        sub = "Ammurapi Shield",
        ammo = "Impatiens",
        head = "Bunzi's Hat",
        neck = "Voltsurge Torque",
        ear1 = "Enchntr. Earring +1",
        ear2 = "Loquac. Earring",
        body = "Inyanga Jubbah +2",
        hands = "Leyline Gloves",
        ring1 = "Kishar Ring",
        ring2 = "Prolix Ring",
        back = gear.magic_jse_back,
        waist = "Witful Belt",
        legs = "Kaykaus Tights +1",
        feet = gear.af3_feet
    }

    sets.precast.FC.DT = set_combine(sets.precast.FC, {
        sub = "Genmei Shield",
    })

    -- Cure spellcasting time stacks with Fast Cast under the same 80% cap: 73% FC + 7% Cure.
    sets.precast.FC.Cure = set_combine(sets.precast.FC, {
        waist = "Embla Sash",
        feet = "Kaykaus Boots +1"
    })

    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {
        main = "Daybreak",
        sub = "Genmei Shield",
    })

    -- 65% FC + Fili Calot 15% song spellcasting time = 80%.
    sets.precast.FC.BardSong = {
        main = "Kali",
        sub = "Genmei Shield",
        range = gear.linos_fc,
        ammo = empty,
        head = gear.af3_head,
        neck = "Loricate Torque +1",
        ear1 = "Loquac. Earring",
        ear2 = gear.jse_ear2,
        body = "Inyanga Jubbah +2",
        hands = "Leyline Gloves",
        ring1 = "Kishar Ring",
        ring2 = "Prolix Ring",
        back = gear.magic_jse_back,
        waist = "Witful Belt",
        legs = "Kaykaus Tights +1",
        feet = gear.af3_feet
    }

    sets.precast.FC.SongDebuff = set_combine(sets.precast.FC.BardSong, { range = "Marsyas" })
    sets.precast.FC.SongDebuff.Resistant = set_combine(sets.precast.FC.BardSong, { range = "Daurdabla" })
    sets.precast.FC.Lullaby = { range = "Marsyas" }
    sets.precast.FC.Lullaby.Resistant = { range = "Daurdabla" }
    sets.precast.FC['Horde Lullaby'] = { range = "Marsyas" }
    sets.precast.FC['Horde Lullaby'].Resistant = { range = "Daurdabla" }
    sets.precast.FC['Horde Lullaby'].AoE = { range = "Daurdabla" }
    sets.precast.FC['Horde Lullaby II'] = { range = "Marsyas" }
    sets.precast.FC['Horde Lullaby II'].Resistant = { range = "Daurdabla" }
    sets.precast.FC['Horde Lullaby II'].AoE = { range = "Daurdabla" }

    sets.precast.FC.Mazurka = set_combine(sets.precast.FC.BardSong, { range = "Marsyas" })
    sets.precast.FC['Honor March'] = set_combine(sets.precast.FC.BardSong, { range = "Marsyas" })

    sets.precast.FC.Daurdabla = set_combine(sets.precast.FC.BardSong, { range = info.ExtraSongInstrument })
    sets.precast.DaurdablaDummy = sets.precast.FC.Daurdabla

    -- Precast sets to enhance JAs

    sets.precast.JA.Nightingale = { feet = gear.af2_feet }
    sets.precast.JA.Troubadour = { body = gear.af2_body }
    sets.precast.JA['Soul Voice'] = { --[[legs = gear.af2_legs]] }

    -- Waltz set (chr and vit)
    sets.precast.Waltz = {
        legs = "Dashing Subligar"
    }
    sets.precast.Waltz['Healing Waltz'] = {}

    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {
        range = gear.linos_str_wsd,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = gear.tvr_ring,
        back = gear.melee_str_wsd_back,
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS.Acc = {
        range = gear.linos_str_wsd,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = gear.tvr_ring,
        back = gear.melee_str_wsd_back,
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS['Savage Blade'] = {
        range = gear.linos_str_wsd,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = gear.tvr_ring,
        back = gear.melee_str_wsd_back,
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS["Rudra's Storm"] = {
        range = gear.linos_dex_wsd,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Ilabrat Ring",
        back = gear.melee_str_wsd_back,
        waist = gear.kentarch_belt,
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    -- Four hits, 25% DEX / 25% AGI; WSD favors the high-fTP first hit.
    -- Reuse the owned STR cape and Linos until dedicated DEX pieces are available.
    sets.precast.WS['Ruthless Stroke'] = set_combine(sets.precast.WS["Rudra's Storm"], {
        range = gear.linos_str_wsd,
        body = "Nyame Mail",
        back = gear.melee_dex_wsd_back
    })
    sets.precast.WS['Ruthless Stroke'].Acc = set_combine(sets.precast.WS['Ruthless Stroke'], {
        ear2 = "Telos Earring",
        waist = "Null Belt"
    })

    sets.precast.WS['Mordant Rime'] = {
        range = gear.linos_chr_wsd,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Regal Earring",
        ear2 = "Ishvara Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Metamorph Ring +1",
        back = gear.melee_str_wsd_back,
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS['Aeolian Edge'] = {
        range = gear.linos_str_wsd,
        head = "Nyame Helm",
        neck = gear.baetyl_pendant,
        ear1 = "Moonshade Earring",
        ear2 = "Friomisi Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Shiva Ring +1",
        back = gear.melee_int_wsd_back,
        waist = "Orpheus's Sash",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }



    -- HighBuff: attack-capped physical WS; preserve WS stats, WSD and TP bonus.
    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
    })
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Savage Blade'].HighBuff = set_combine(sets.precast.WS['Savage Blade'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
    })
    sets.precast.WS['Savage Blade'].HighBuffAcc = set_combine(sets.precast.WS['Savage Blade'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS["Rudra's Storm"].HighBuff = set_combine(sets.precast.WS["Rudra's Storm"], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
    })
    sets.precast.WS["Rudra's Storm"].HighBuffAcc = set_combine(sets.precast.WS["Rudra's Storm"].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Ruthless Stroke'].HighBuff = set_combine(sets.precast.WS['Ruthless Stroke'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
    })
    sets.precast.WS['Ruthless Stroke'].HighBuffAcc = set_combine(sets.precast.WS['Ruthless Stroke'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Mordant Rime'].HighBuff = set_combine(sets.precast.WS['Mordant Rime'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
    })
    sets.precast.WS['Mordant Rime'].HighBuffAcc = set_combine(sets.precast.WS['Mordant Rime'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    -- Magical/hybrid damage and debuff landing retain their dedicated gear.
    sets.precast.WS['Aeolian Edge'].HighBuff = set_combine(sets.precast.WS['Aeolian Edge'], {})
    sets.precast.WS['Aeolian Edge'].HighBuffAcc = set_combine(sets.precast.WS['Aeolian Edge'], {})

    -- AminonMNK (Aminon with the MNK strat): used for every WS while HybridMode is AminonMNK, whatever the WeaponskillMode.
    -- Subtle Blow 25: Chirich Ring +1 x2 (20), Digni. Earring (5). Keep all three to stay at 21 or more.
    sets.precast.WS.AminonMNK = set_combine(sets.precast.WS.HighBuffAcc, {
        ear2 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Savage Blade'].AminonMNK = set_combine(sets.precast.WS['Savage Blade'].HighBuffAcc, {
        ear2 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS["Rudra's Storm"].AminonMNK = set_combine(sets.precast.WS["Rudra's Storm"].HighBuffAcc, {
        ear2 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Ruthless Stroke'].AminonMNK = set_combine(sets.precast.WS['Ruthless Stroke'].HighBuffAcc, {
        ear2 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Mordant Rime'].AminonMNK = set_combine(sets.precast.WS['Mordant Rime'].HighBuffAcc, {
        ear2 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Aeolian Edge'].AminonMNK = set_combine(sets.precast.WS['Aeolian Edge'].HighBuffAcc, {
        ear2 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })

    -- Swap to these on Moonshade using WS if at 3000 TP
    sets.MaxTP = {
        ear1 = "Ishvara Earring",
        ear2 = "Telos Earring",
    }
    sets.AccMaxTP = {
        ear1 = "Cessance Earring",
        ear2 = "Telos Earring",
    }

    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.

    -- Midcast Sets

    -- General set for recast times.
    sets.midcast.FastRecast = {
        main = "Kali",
        sub = "Ammurapi Shield",
        range = gear.linos_fc,
        head = "Bunzi's Hat",
        neck = "Voltsurge Torque",
        ear1 = "Etiolation Earring",
        ear2 = "Loquac. Earring",
        body = "Inyanga Jubbah +2",
        hands = "Leyline Gloves",
        ring1 = "Kishar Ring",
        ring2 = "Prolix Ring",
        back = gear.magic_jse_back,
        waist = "Witful Belt",
        legs = "Kaykaus Tights +1",
        feet = gear.af3_feet
    }

    -- Gear to enhance certain classes of songs
    sets.midcast.Ballad = { legs = gear.af3_legs }
    sets.midcast.Lullaby = { hands = gear.af1_hands }
    sets.midcast.Lullaby.Resistant = set_combine(sets.midcast.Lullaby, {})
    sets.midcast.Lullaby.AoE = set_combine(sets.midcast.Lullaby, { range = "Daurdabla" })
    sets.midcast['Horde Lullaby'] = sets.midcast.Lullaby
    sets.midcast['Horde Lullaby'].Resistant = sets.midcast.Lullaby.Resistant
    sets.midcast['Horde Lullaby'].AoE = sets.midcast.Lullaby.AoE
    sets.midcast['Horde Lullaby II'] = sets.midcast.Lullaby
    sets.midcast['Horde Lullaby II'].Resistant = sets.midcast.Lullaby.Resistant
    sets.midcast['Horde Lullaby II'].AoE = sets.midcast.Lullaby.AoE
    sets.midcast.Madrigal = { head = gear.af3_head }
    sets.midcast.Paeon = {}
    sets.midcast.March = { hands = gear.af3_hands, }
    sets.midcast['Honor March'] = set_combine(sets.midcast.March, { range = "Marsyas" })
    sets.midcast.Minuet = { body = gear.af3_body }
    sets.midcast.Minne = {}
    sets.midcast.Threnody = { body = "Mou. Manteel +1" --[[neck = "Elite Royal Collar"]] }
    sets.midcast.Threnody.Resistant = set_combine(sets.midcast.Threnody, {})
    sets.midcast.Carol = { hands = "Mousai Gages +1" }
    sets.midcast["Sentinel's Scherzo"] = { feet = gear.af3_feet }
    sets.midcast['Magic Finale'] = {}
    sets.midcast.Mazurka = { range = "Marsyas" }

    -- For song buffs (duration and AF3 set bonus)
    sets.midcast.SongEffect = {
        main = "Carnwenhan",
        sub = "Genmei Shield",
        range = "Gjallarhorn",
        ammo = empty,
        head = gear.af3_head,
        neck = "Mnbw. Whistle +1",
        ear1 = "Etiolation Earring",
        ear2 = "Loquac. Earring",
        body = gear.af3_body,
        hands = "Inyan. Dastanas +2",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = gear.magic_jse_back,
        waist = "Embla Sash",
        legs = "Inyanga Shalwar +2",
        feet = gear.af1_feet
    }

    sets.midcast.SongEffect.DW = {
        main = "Carnwenhan",
        sub = "Kali",
    } --Only weapons in this set. This set is overlayed onto  SongEffect

    -- For song debuffs. Accuracy comes from MAcc, CHR, Singing, and the skill matching the equipped instrument.
    sets.midcast.SongDebuff = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        range = "Gjallarhorn",
        ammo = empty,
        head = gear.af1_head,
        neck = "Mnbw. Whistle +1",
        ear1 = "Regal Earring",
        ear2 = gear.jse_ear2,
        body = gear.af1_body,
        hands = gear.af1_hands,
        ring1 = "Metamorph Ring +1",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af1_legs,
        feet = gear.af1_feet
    }

    sets.midcast.SongDebuff.DW = {} -- Keep Ammurapi Shield for landing songs.
    sets.midcast.SongDebuff.Resistant = set_combine(sets.midcast.SongDebuff, {})
    sets.midcast.SongDebuff.AoE = set_combine(sets.midcast.SongDebuff, { range = "Daurdabla" })

    sets.midcast['Dark Magic'] = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        range = empty,
        ammo = "Pemphredo Tathlum",
        head = "Inyanga Tiara +2",
        neck = "Null Loop",
        ear1 = "Regal Earring",
        ear2 = gear.jse_ear2,
        body = "Inyanga Jubbah +2",
        hands = "Inyan. Dastanas +2",
        ring1 = "Metamorph Ring +1",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = gear.magic_jse_back,
        waist = "Acuity Belt +1",
        legs = "Inyanga Shalwar +2",
        feet = gear.af1_feet
    }
    -- Absorb-TP: built for the shortest recast (60s base, 12s at the 80% recast cap).
    -- Recast = 60 x (1 - haste) x (1 - floor(FC / 2)%). Assumes 43.75% magic haste, so
    -- 25% gear haste needs FC >= 72% to cap: 0.3125 x 0.63 = 0.197.
    -- Gear haste 28% (Bunzi 6, Inyanga 2, Leyline 5, Witful 3, Aya legs 9, Fili feet 3).
    -- FC 74% (Kali 7, Bunzi 10, Voltsurge 4, Inyanga 14, Leyline 6, Kishar 4, cape 10,
    -- Witful 3, Aya legs 6, Fili feet 10). The spare FC goes to Mag. Acc. ears and ring.
    sets.midcast['Absorb-TP'] = {
        main = "Kali",
        sub = "Ammurapi Shield",
        range = empty,
        ammo = "Pemphredo Tathlum",
        head = "Bunzi's Hat",
        neck = "Voltsurge Torque",
        ear1 = "Regal Earring",
        ear2 = gear.jse_ear2,
        body = "Inyanga Jubbah +2",
        hands = "Leyline Gloves",
        ring1 = "Kishar Ring",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = gear.magic_jse_back,
        waist = "Witful Belt",
        legs = "Aya. Cosciales +2",
        feet = gear.af3_feet
    }
    sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {})

    sets.midcast['Enhancing Magic'] = set_combine(sets.midcast.FastRecast, {
        neck = "Hoxne Torque",
        ear1 = "Andoaa Earring",
        ear2 = "Mimir Earring",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        -- back = "Perimede Cape",  Enhancing magic skill +7; not owned.
        waist = "Embla Sash"
    })
    sets.midcast.Phalanx = set_combine(sets.midcast['Enhancing Magic'], {})
    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], { neck = "Nodens Gorget" })

    -- Song-specific recast reduction
    sets.midcast.SongRecast = {
        main = "Kali",
        sub = "Ammurapi Shield",
        range = "Daurdabla",
        ammo = empty,
        head = "Bunzi's Hat",
        neck = "Voltsurge Torque",
        ear1 = "Etiolation Earring",
        ear2 = "Loquac. Earring",
        body = "Inyanga Jubbah +2",
        hands = gear.af3_hands,
        ring1 = "Kishar Ring",
        ring2 = "Prolix Ring",
        back = gear.magic_jse_back,
        waist = "Witful Belt",
        legs = gear.af3_legs,
        feet = gear.af1_feet
    }

    -- Cast spell with normal gear, except using Daurdabla instead
    sets.midcast.Daurdabla = { range = info.ExtraSongInstrument }

    -- Dummy song with Daurdabla; minimize duration to make it easy to overwrite.
    sets.midcast.DaurdablaDummy = set_combine(sets.midcast.SongRecast, { range = info.ExtraSongInstrument })

    -- Other general spells and classes.
    sets.midcast.Cure = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = "Kaykaus Mitra +1",
        neck = "Hoxne Torque",
        ear1 = "Mendi. Earring",
        ear2 = "Fili Earring +1",
        body = "Kaykaus Bliaut +1",
        hands = "Kaykaus Cuffs +1",
        ring1 = "Naji's Loop",
        ring2 = "Menelaus's Ring",
        back = gear.magic_jse_back,
        waist = gear.luminary_sash,
        legs = "Kaykaus tights +1",
        feet = "Kaykaus Boots +1"
    }

    sets.midcast.Curaga = sets.midcast.Cure

    sets.Self_Healing = {
        waist = "Gishdubar Sash"
    }
    sets.Cure_Received = {
        waist = "Gishdubar Sash"
    }

    sets.midcast.Cursna = set_combine(sets.midcast.Cure, {
        neck = "Debilis Medallion",
        hands = gear.hieros_mittens,
        back = "Oretan. Cape +1",
        ring1 = "Haoma's Ring",
        ring2 = "Menelaus's Ring",
        waist = "Witful Belt",
        feet = "Vanya Clogs",
    })

    sets.idle = {
        range = gear.linos_tp,
        ammo = empty,
        head = gear.af3_head,
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Alabaster Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Flume Belt +1",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.idle.NoRefresh = {
        range = gear.linos_tp,
        ammo = empty,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = gear.magic_jse_cape,
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = gear.af3_feet
    }

    sets.idle.DT = {
        range = gear.linos_tp,
        ammo = empty,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = gear.magic_jse_cape,
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    -- Defense sets

    sets.defense.PDT = {
        range = gear.linos_tp,
        ammo = empty,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = gear.magic_jse_cape,
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.defense.MDT = {
        range = gear.linos_tp,
        ammo = empty,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = gear.magic_jse_cape,
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.Kiting = { feet = gear.af3_feet }

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion

    sets.engaged = {
        range = gear.linos_tp,
        head = gear.chironic_tp_head,
        neck = "Bard's Charm +2",
        ear1 = "Cessance Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = gear.chironic_tp_hands,
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Windbuffet Belt +1",
        legs = gear.telchine_tp_legs,
        feet = gear.telchine_tp_feet
    }

    sets.engaged = {
        range = gear.linos_tp,
        head = gear.chironic_tp_head,
        neck = "Bard's Charm +2",
        ear1 = "Cessance Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = gear.chironic_tp_hands,
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.telchine_tp_legs,
        feet = gear.telchine_tp_feet
    }

    sets.engaged.Acc = {
        range = gear.linos_tp,
        head = gear.chironic_tp_head,
        neck = "Bard's Charm +2",
        ear1 = "Cessance Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = gear.chironic_tp_hands,
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.telchine_tp_legs,
        feet = gear.telchine_tp_feet
    }

    sets.engaged.DW = {
        range = gear.linos_tp,
        head = gear.chironic_tp_head,
        neck = "Bard's Charm +2",
        ear1 = "Eabani Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = gear.chironic_tp_hands,
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Reiki Yotai",
        legs = gear.telchine_tp_legs,
        feet = gear.telchine_tp_feet
    }

    sets.engaged.DW.DT = {
        range = gear.linos_tp,
        head = gear.chironic_tp_head,
        neck = "Bard's Charm +2",
        ear1 = "Cessance Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = gear.chironic_tp_hands,
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.telchine_tp_legs,
        feet = gear.telchine_tp_feet
    }

    sets.engaged.DW.Acc = {
        range = gear.linos_tp,
        head = gear.chironic_tp_head,
        neck = "Bard's Charm +2",
        ear1 = "Cessance Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = gear.chironic_tp_hands,
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.telchine_tp_legs,
        feet = gear.telchine_tp_feet
    }

    sets.engaged.DW.Acc.DT = {
        range = gear.linos_tp,
        head = gear.chironic_tp_head,
        neck = "Bard's Charm +2",
        ear1 = "Cessance Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = gear.chironic_tp_hands,
        ring1 = { name = "Moonlight Ring", bag = "Wardrobe" },
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.telchine_tp_legs,
        feet = gear.telchine_tp_feet
    }

    -- AminonMNK (gs c aminon mnk): Subtle Blow 28 from Chirich Ring +1 x2 (20) and Volte Tights (8).
    -- Volte Tights come from the base set. If gear.telchine_tp_legs changes, this drops to 20.
    sets.engaged.Acc.AminonMNK = set_combine(sets.engaged.Acc, {
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.engaged.AminonMNK = sets.engaged.Acc.AminonMNK
    sets.engaged.DW.Acc.AminonMNK = set_combine(sets.engaged.DW.Acc, {
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.engaged.DW.AminonMNK = sets.engaged.DW.Acc.AminonMNK
end

-- HybridMode AminonMNK forces the Subtle Blow WS sets, so TP and WS gear cannot get out of step.
function get_custom_wsmode(spell, spellMap, ws_mode)
    if state.HybridMode.value == 'AminonMNK' then
        return 'AminonMNK'
    end
end

-- At 3000 TP the MaxTP sets replace both earrings. Put Digni. Earring back to keep Subtle Blow at 25.
function user_job_post_precast(spell, spellMap, eventArgs)
    if spell.type == 'WeaponSkill' and state.HybridMode.value == 'AminonMNK' then
        equip({ ear2 = "Digni. Earring" })
    end
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    set_macro_page(1, 2)
end

autows_list = {
    -- Stage 3: use these AutoWS selections in Sortie only.
    ['Prime'] = 'Ruthless Stroke',
    ['DualPrime'] = 'Ruthless Stroke',
    ['DualPrimeTP'] = 'Ruthless Stroke',
    ['Naegling'] = 'Savage Blade',
    ['Aeneas'] = "Rudra's Storm",
    ['DualWeapons'] = "Rudra's Storm",
    ['DualNaegling'] = 'Savage Blade',
    ['DualCarn'] = 'Mordant Rime',
    ['DualTauret'] = 'Evisceration',
    ['DualAeolian'] = 'Aeolian Edge'
}
