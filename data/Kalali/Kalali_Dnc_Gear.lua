-- Sets use OWNEDGEAR.md plus the newly acquired DNC pieces recorded below.
-- Only recorded augments are selected. Empty JSE aliases are acquisition hooks.
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder')
    state.WeaponskillMode:options('Match', 'Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder', 'HighBuff', 'Proc', 'HighBuffAcc')
    state.HybridMode:options('Normal', 'PDT', 'MDT')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal', 'PDT', 'Refresh')
    state.Weapons:options('DualPrimeTP', 'None', 'Tauret', 'RudraTPBonus', 'DualPrime')
    state.WeaponSets:options('Default')
    weapon_sets = { Default = { 'DualPrimeTP', 'None', 'Tauret', 'RudraTPBonus', 'DualPrime' } }
    -- DNC always dual wields; the library ignores default_dual_weapons for native DW jobs,
    -- so default_weapons also points at the dual set (used by `gs c weapons default`).
    default_weapons = 'DualPrimeTP'
    default_dual_weapons = 'DualPrimeTP'
    autows_list = { Tauret = 'Evisceration', RudraTPBonus = "Rudra's Storm" }
    -- Stage 3: Ruthless Stroke / Prime aftermath are available only in Sortie.
    autows_list.DualPrime = 'Ruthless Stroke'
    autows_list.DualPrimeTP = 'Ruthless Stroke'
    autows = 'Evisceration'
    state.ExtraMeleeMode = M {
        ['description'] = 'Extra Melee Mode',
        'None',
        'Suppa',
        'DWEarrings',
        'DWMax'
    }

    -- Sortie earring effects require the right ear. User-confirmed augments:
    -- Accuracy+13, Magic Accuracy+13, "Store TP"+4. Equipped by name: only one copy is owned.
    gear.jse_ear2 = "Macu. Earring +1"
    gear.jse_neck = "Etoile Gorget +2" -- Rank 25: fully augmented.

    -- Owned WSD cape; retain Null Shawl for TP rather than assuming a second cape.
    gear.jse_back = { name = "Senuna's Mantle", augments = { 'DEX+20', 'Accuracy+20 Attack+20', 'Weapon skill damage +10%', } }
    gear.reverse_flourish_back = 'Toetapper Mantle' -- Reverse Flourish augment amount is unrecorded.

    gear.af1_head = ''                   -- Maxixi Tiara: Samba.
    gear.af1_body = ''
    gear.af1_hands = ''
    gear.af1_legs = ''
    gear.af1_feet = ''              -- Maxixi Toe Shoes: Jig.

    gear.af2_head = 'Horos Tiara +2' -- Horos Tiara: Trance.
    gear.af2_body = 'Horos Casaque +1'   -- Horos Casaque: No Foot Rise.
    gear.af2_hands = ''
    gear.af2_legs = 'Horos Tights +4' -- Horos Tights: Jig / Saber Dance.
    gear.af2_feet = 'Horos T. Shoes +2'              -- Horos Toe Shoes: Step accuracy / TP cost.

    gear.af3_head = 'Maculele Tiara +3'                -- Maculele Tiara: Climactic Flourish.
    gear.af3_body = 'Maculele Casaque +1'              -- Maculele Casaque: Striking Flourish.
    gear.af3_hands = 'Maculele Bangles +3'             -- Maculele Bangles: Reverse Flourish / skillchain bonus.
    gear.af3_legs = 'Maculele Tights +1'
    gear.af3_feet = 'Maculele Toe Shoes +3'
    -- Aeneas / Taming Sari are future weapons, not owned entries.

    send_command('bind @` gs c step')
    send_command('bind ^!@` gs c toggle usealtstep')
    send_command('bind ^@` gs c cycle mainstep')
    send_command('bind !@` gs c cycle altstep')
    send_command('bind ^` input /ja "Saber Dance" <me>')
    send_command('bind !` input /ja "Fan Dance" <me>')
    send_command('bind ^\\\\ input /ja "Chocobo Jig II" <me>')
    send_command('bind !\\\\ input /ja "Spectral Jig" <me>')
    send_command('bind !backspace input /ja "Reverse Flourish" <me>')
    send_command('bind ^backspace input /ja "No Foot Rise" <me>')
    send_command('bind %~` gs c cycle SkillchainMode')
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
        neck = gear.jse_neck,
        ear1 = "Enchntr. Earring +1",
        ear2 = "Tuisto Earring",
        legs = "Dashing Subligar"
    })
    sets.precast.Waltz['Healing Waltz'] = {}

    -- Default physical WS foundation; specific multihit / critical sets follow.
    -- Maculele Tiara +3 beats R20 Nyame Helm: WSD 12 vs 8, Acc/Att 61/71 vs 40/55, DEX 38 vs 25.
    sets.precast.WS = {
        ammo = "Oshasha's Treatise",
        head = gear.af3_head,
        neck = gear.jse_neck,
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Ephramad's Ring",
        back = gear.jse_back,
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.precast.WS.SomeAcc = set_combine(sets.precast.WS, { neck = "Null Loop" })
    sets.precast.WS.Acc = set_combine(sets.precast.WS.SomeAcc, {})
    sets.precast.WS.FullAcc = set_combine(sets.precast.WS.Acc, { ear2 = "Telos Earring" })
    sets.precast.WS.Fodder = set_combine(sets.precast.WS, {})
    sets.precast.WS.Proc = set_combine(sets.idle.PDT, {})
    sets.MaxTP = { ear1 = "Telos Earring" }
    sets.AccMaxTP = { ear1 = "Cessance Earring" }
    -- Mpu Gandring stage 3: use another dagger WS outside Sortie.
    sets.weapons.DualPrime = { main = "Mpu Gandring", sub = "Gleti's Knife" }
    sets.weapons.DualPrimeTP = { main = "Mpu Gandring", sub = gear.tp_bonus_dagger }
    sets.weapons.Tauret = { main = "Tauret", sub = "Gleti's Knife" }
    -- Optional TP-bonus offhand: lower offhand accuracy and no Gleti Waltz bonus.
    sets.weapons.RudraTPBonus = { main = "Tauret", sub = gear.tp_bonus_dagger }
    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, { body = "Passion Jacket" })
    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, { body = "Passion Jacket" })

    -- Hybrid default: Maculele Tiara/Toe Shoes +3 with Malignance body, hands and
    -- legs keep 31% DT (feet -10% offsets the Chapeau's and Boots' -6/-4%) while
    -- adding STP +5, Acc +21 and Att +131, so neck and rings go to offense.
    -- Hybrid Mode PDT adds Null Loop, Murky and Moonlight back for the 50% cap.
    sets.engaged = {
        ammo = "Aurgelmir Orb +1",
        head = gear.af3_head,
        neck = gear.jse_neck,
        ear1 = "Telos Earring",
        ear2 = "Sherida Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Ilabrat Ring",
        ring2 = "Epona's Ring",
        back = "Null Shawl",
        waist = "Sailfi Belt +1",
        legs = "Malignance Tights",
        feet = gear.af3_feet
    }
    -- DNC's trait gives 35% DW; capped gear and magic haste need 36%, and Haste
    -- Samba's job ability haste covers the gap, so the default carries no DW gear.
    -- Add overlays as haste support falls; DWMax brings back Reiki Yotai.
    -- No Adhemar Jacket +1: no other job uses it, so it is not kept for one overlay.
    sets.Suppa = { ear1 = "Suppanomimi" }
    sets.DWEarrings = { ear1 = "Suppanomimi", ear2 = "Eabani Earring" }
    sets.DWMax = {
        ear1 = "Suppanomimi",
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai"
    }
    sets.engaged.SomeAcc = set_combine(sets.engaged, {})
    sets.engaged.Acc = set_combine(sets.engaged, {})
    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, { ammo = "Staunch Tathlum +1" })
    sets.engaged.Fodder = set_combine(sets.engaged, {})

    -- Ruthless Stroke: favor WSD for the high-fTP first hit, with DEX / AGI stats.
    -- Horos +4 beats R20 Nyame legs here: AGI 30 vs 34 is only -1 WSC at 25% AGI,
    -- against +3 WSD, +10 accuracy and +19 attack.
    -- Existing accuracy-variant generation below also covers this set.
    sets.precast.WS['Ruthless Stroke'] = set_combine(sets.precast.WS, {
        legs = gear.af2_legs,
        ring2 = "Ilabrat Ring"
    })
    sets.MaxTP['Ruthless Stroke'] = { ear1 = "Telos Earring" }
    sets.AccMaxTP['Ruthless Stroke'] = { ear1 = "Cessance Earring" }

    -- Horos +4 has 12 WSD, 50 accuracy and 74 attack versus R20 Nyame's
    -- 9 WSD, 40 accuracy and 55 attack.
    -- BG Wiki Community Dancer Guide: Maculele Earring in place of Ishvara.
    sets.precast.WS["Rudra's Storm"] = set_combine(sets.precast.WS, { legs = gear.af2_legs, ear2 = gear.jse_ear2 })
    sets.precast.WS['Shark Bite'] = set_combine(sets.precast.WS, { legs = gear.af2_legs })
    -- BG Wiki Community Dancer Guide sets, with pieces already carried for DNC or other jobs in
    -- place of ones that would need their own inventory slot. No Adhemar: no other job uses it.
    -- Evisceration: Maculele Tiara +3 for the guide's Adhemar Bonnet +1.
    sets.precast.WS['Evisceration'] = set_combine(sets.precast.WS, {
        ammo = "Aurgelmir Orb +1",
        head = gear.af3_head,
        neck = "Fotia Gorget",
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
        hands = "Gleti's Gauntlets",
        ring1 = "Ilabrat Ring",
        ring2 = "Epona's Ring",
        waist = "Fotia Belt",
        legs = "Gleti's Breeches"
    })
    -- Pyrrhic Kleos: Gleti's Gauntlets for the guide's Maxixi Bangles +4.
    sets.precast.WS['Pyrrhic Kleos'] = set_combine(sets.precast.WS['Evisceration'], {
        legs = "Nyame Flanchard"
    })
    sets.precast.WS['Dancing Edge'] = set_combine(sets.precast.WS['Pyrrhic Kleos'], {})
    sets.precast.WS['Aeolian Edge'] = set_combine(sets.precast.WS, {
        ammo = "Pemphredo Tathlum",
        head = "Nyame Helm", -- Magic Atk. Bonus +30; Maculele Tiara has none.
        neck = "Sibyl Scarf",
        ear1 = "Moonshade Earring",
        ear2 = "Friomisi Earring",
        ring1 = "Shiva Ring +1",
        ring2 = "Metamor. Ring +1",
        waist = "Orpheus's Sash"
    })
    sets.precast.WS['Aeolian Edge'].TH = set_combine(sets.precast.WS['Aeolian Edge'], sets.TreasureHunter)
    sets.MaxTP['Aeolian Edge'] = { ear1 = "Ishvara Earring" }
    sets.AccMaxTP['Aeolian Edge'] = { ear1 = "Ishvara Earring" }
    -- Do not replace Evisceration's TP earrings at 3000 TP: it does not use Moonshade.
    sets.MaxTP.Evisceration = {}
    sets.AccMaxTP.Evisceration = {}
    sets.MaxTP['Pyrrhic Kleos'] = {}
    sets.AccMaxTP['Pyrrhic Kleos'] = {}
    sets.MaxTP['Dancing Edge'] = {}
    sets.AccMaxTP['Dancing Edge'] = {}

    -- 51% Waltz potency (50% cap): head 13, body 13, neck 10, hands 10, back 5.
    -- Cap without Gleti's Knife, keeping Nyame's CHR and defenses in the leg slot.
    -- Do not swap weapons and lose TP to cure.
    sets.precast.Waltz = set_combine(sets.precast.Waltz, {
        head = gear.af2_head,
        body = "Passion Jacket",
        hands = "Gleti's Gauntlets",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets",
        back = gear.reverse_flourish_back,
        waist = "Chaac Belt"
    })
    sets.precast.Waltz['Healing Waltz'] = {}
    sets.Self_Waltz = {} -- Asklepian Ring is not owned.
    sets.precast.Step = set_combine(sets.engaged.Acc, { ammo = "Aurgelmir Orb +1", waist = "Null Belt" })
    sets.precast.Step = set_combine(sets.precast.Step, { feet = gear.af2_feet ~= '' and gear.af2_feet or nil })
    sets.precast.Step['Feather Step'] = set_combine(sets.precast.Step, { feet = gear.af3_feet })
    -- The shared job setup runs before these sets exist. Keep its conservative
    -- 100-TP Step budget: Feather Step uses Maculele shoes, without Horos's discount.
    step_feet_reduction = 0
    sets.Enmity = set_combine(sets.idle.PDT, {
        neck = "Unmoving Collar +1",
        ear1 = "Cryptic Earring",
        ear2 = "Friomisi Earring",
        body = "Passion Jacket"
    })
    sets.precast.JA.Provoke = sets.Enmity
    sets.precast.JA['No Foot Rise'] = { body = gear.af2_body }
    sets.precast.JA.Trance = { head = gear.af2_head }
    sets.precast.Samba = { head = gear.af1_head, back = gear.jse_back }
    sets.precast.Jig = { legs = gear.af2_legs, feet = gear.af1_feet }
    sets.precast.Flourish1 = {}
    sets.precast.Flourish1['Animated Flourish'] = sets.Enmity
    -- Violent Flourish needs both physical accuracy and magic accuracy for its stun.
    sets.precast.Flourish1['Violent Flourish'] = set_combine(sets.precast.Step, {
        ammo = "Pemphredo Tathlum",
        ear1 = "Enchntr. Earring +1",
        ear2 = "Crep. Earring",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.Flourish1['Desperate Flourish'] = set_combine(sets.precast.Step, {})
    sets.precast.Flourish2 = {}
    sets.precast.Flourish2['Reverse Flourish'] = { hands = gear.af3_hands, back = gear.reverse_flourish_back }
    sets.precast.Flourish3 = {}
    sets.precast.Flourish3['Striking Flourish'] = { body = gear.af3_body }
    sets.precast.Flourish3['Climactic Flourish'] = { head = gear.af3_head }
    sets.buff['Climactic Flourish'] = { head = gear.af3_head }
    sets.buff['Saber Dance'] = { legs = gear.af2_legs }
    sets.Skillchain = { hands = gear.af3_hands, ear2 = gear.jse_ear2 }
    sets.ExtraRegen = {
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        waist = "Null Belt"
    }
    -- Match each offense mode to a complete defensive overlay.
    for _, mode in ipairs({ 'Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder' }) do
        local melee = mode == 'Normal' and sets.engaged or sets.engaged[mode]
        -- Maculele Bangles/Toe Shoes +3 (-11/-10% DT) replace Malignance Gloves/Boots
        -- (-5/-4%): +12% DT for -9 STP; the Chapeau stays for its -6% DT.
        melee.PDT = set_combine(melee, {
            head = "Malignance Chapeau",
            body = "Malignance Tabard",
            hands = gear.af3_hands,
            legs = "Malignance Tights",
            feet = gear.af3_feet,
            ammo = "Staunch Tathlum +1",
            neck = "Null Loop",
            ear1 = "Alabaster Earring",
            ring1 = "Murky Ring",
            ring2 = "Moonlight Ring"
        })
        melee.MDT = set_combine(melee.PDT, { neck = "Warder's Charm +1", back = "Null Shawl" })
    end
    -- Build accuracy variants from each actual WS, preserving its damage-specific gear.
    for name, ws in pairs(sets.precast.WS) do
        if type(ws) == 'table' and ws.body and name ~= 'SomeAcc' and name ~= 'Acc'
            and name ~= 'FullAcc' and name ~= 'Fodder' and name ~= 'Proc' then
            local base = {}
            for _, slot in ipairs({ 'main', 'sub', 'range', 'ammo', 'head', 'body', 'hands', 'legs', 'feet', 'neck', 'waist', 'back', 'ear1', 'ear2', 'ring1', 'ring2' }) do
                base[slot] = ws[slot]
            end
            ws.SomeAcc = set_combine(base, { neck = "Null Loop" })
            ws.Acc = set_combine(ws.SomeAcc, {})
            ws.FullAcc = set_combine(ws.Acc, { ear2 = base.ear1 == "Telos Earring" and base.ear2 or "Telos Earring" })
            ws.Fodder = set_combine(base, {})
        end
    end
    sets.precast.WS['Aeolian Edge'].FullAcc = set_combine(sets.precast.WS['Aeolian Edge'].Acc, {
        ear2 = "Enchntr. Earring +1"
    })
    -- HighBuff: attack-capped physical WS; preserve WS stats, WSD and TP bonus.
    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Ruthless Stroke'].HighBuff = set_combine(sets.precast.WS['Ruthless Stroke'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
    })
    sets.precast.WS['Ruthless Stroke'].HighBuffAcc = set_combine(sets.precast.WS['Ruthless Stroke'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS["Rudra's Storm"].HighBuff = set_combine(sets.precast.WS["Rudra's Storm"], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
    })
    sets.precast.WS["Rudra's Storm"].HighBuffAcc = set_combine(sets.precast.WS["Rudra's Storm"].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Shark Bite'].HighBuff = set_combine(sets.precast.WS['Shark Bite'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ear2 = gear.jse_ear2,
        body = "Gleti's Cuirass",
    })
    sets.precast.WS['Shark Bite'].HighBuffAcc = set_combine(sets.precast.WS['Shark Bite'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Evisceration'].HighBuff = set_combine(sets.precast.WS['Evisceration'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        body = "Gleti's Cuirass",
        hands = "Gleti's Gauntlets",
        legs = "Gleti's Breeches",
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Evisceration'].HighBuffAcc = set_combine(sets.precast.WS['Evisceration'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Pyrrhic Kleos'].HighBuff = set_combine(sets.precast.WS['Pyrrhic Kleos'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        body = "Gleti's Cuirass",
        hands = "Gleti's Gauntlets",
        legs = "Gleti's Breeches",
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Pyrrhic Kleos'].HighBuffAcc = set_combine(sets.precast.WS['Pyrrhic Kleos'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Dancing Edge'].HighBuff = set_combine(sets.precast.WS['Dancing Edge'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        body = "Gleti's Cuirass",
        hands = "Gleti's Gauntlets",
        legs = "Gleti's Breeches",
        ear1 = "Sherida Earring",
        ear2 = gear.jse_ear2,
    })
    sets.precast.WS['Dancing Edge'].HighBuffAcc = set_combine(sets.precast.WS['Dancing Edge'].HighBuff, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    -- Magical/hybrid damage and debuff landing retain their dedicated gear.
    sets.precast.WS['Aeolian Edge'].HighBuff = set_combine(sets.precast.WS['Aeolian Edge'], {})
    sets.precast.WS['Aeolian Edge'].HighBuffAcc = set_combine(sets.precast.WS['Aeolian Edge'].Acc, {})

end

-- The shared DNC hook uses a >3200 effective-TP threshold. Replace Moonshade
-- only when TP still caps after removing its 250 bonus, including Fusetto +2.
function user_job_post_precast(spell, spellMap, eventArgs)
    if spell.type ~= 'WeaponSkill' or state.WeaponskillMode.value == 'Proc' then return end

    local ws = standardize_set(get_precast_set(spell, spellMap))
    local slot = ws.ear1 == 'Moonshade Earring' and 'ear1'
        or ws.ear2 == 'Moonshade Earring' and 'ear2'
    if not slot then return end

    if get_effective_player_tp(spell, ws) - 250 >= 3000 then
        local replacements = check_ws_acc():contains('Acc') and sets.AccMaxTP or sets.MaxTP
        if replacements then equip(replacements[spell.english] or replacements) end
    else
        equip({ [slot] = 'Moonshade Earring' })
    end
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    -- DNC uses book 12, page 1 for every subjob. set_macro_page(page, book).
    set_macro_page(1, 12)
end

function user_job_lockstyle()
    windower.chat.input('/lockstyleset 190')
end
