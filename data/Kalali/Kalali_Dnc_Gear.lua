-- Sets use OWNEDGEAR.md plus the newly acquired DNC pieces recorded below.
-- Only recorded augments are selected. Empty JSE aliases are acquisition hooks.
--
-- Aminon / Sortie (TP denial, nobody auto-attacks):
--   gs c aminon                 Regain sets (IdleMode and HybridMode Aminon) with accuracy WS sets, and back off again.
--   gs c set HybridMode Aminon  Only the engaged Regain set.
-- The rotation window shows while HybridMode is Aminon. Drag it with the mouse; set its starting
-- place in aminon_window_pos. It follows your actions; correct it with:
--   gs c rotation next | back | reset | opener | jumps | items | deal
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder')
    state.WeaponskillMode:options('Match', 'Normal', 'SomeAcc', 'Acc', 'FullAcc', 'Fodder', 'HighBuff', 'Proc', 'HighBuffAcc')
    state.HybridMode:options('Normal', 'PDT', 'MDT', 'Aminon')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal', 'PDT', 'Refresh', 'Aminon')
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
    update_aminon_window()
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
    -- Aminon, TP denial: nobody swings, so Regain replaces Store TP. Four Gleti's pieces give Regain +10
    -- with Magic Def. Bonus +55 and Magic Evasion +412; the medal adds Regain +2 for Bastok citizens.
    -- The other slots are magic evasion, Magic Def. Bonus and DT.
    -- ring1 becomes Roller's Ring (Regain +10) while a roll of 11 is up: see customize_aminon_regain.
    -- Not owned: Turms Cap +1 (Regain +5, Gleti's Mask has +2).
    sets.idle.Aminon = {
        ammo = "Staunch Tathlum +1",
        head = "Gleti's Mask",
        neck = "Rep. Plat. Medal",
        ear1 = "Eabani Earring",
        ear2 = "Sanare Earring",
        body = "Gleti's Cuirass",
        hands = "Regal Gloves", -- Converts damage taken to TP +20: his AoE feeds TP. Costs Damage taken +20%.
        ring1 = "Moonlight Ring",
        ring2 = "Murky Ring",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Gleti's Breeches",
        feet = "Gleti's Boots"
    }
    sets.idle.Weak.Aminon = sets.idle.Aminon
    sets.AminonRollerRing = { ring1 = "Roller's Ring" }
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
        ring1 = "Gere Ring",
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
    -- Ilabrat Ring's DEX adds accuracy. Steps use this set too.
    sets.engaged.Acc = set_combine(sets.engaged, { ring1 = "Ilabrat Ring" })
    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, { ammo = "Staunch Tathlum +1" })
    sets.engaged.Fodder = set_combine(sets.engaged, {})

    -- Ruthless Stroke: favor WSD for the high-fTP first hit, with DEX / AGI stats.
    -- Horos +4 beats R20 Nyame legs here: AGI 30 vs 34 is only -1 WSC at 25% AGI,
    -- against +3 WSD, +10 accuracy and +19 attack.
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
        ring2 = "Gere Ring",
        waist = "Fotia Belt",
        legs = "Gleti's Breeches"
    })
    -- Pyrrhic Kleos: Gleti's Gauntlets for the guide's Maxixi Bangles +4.
    sets.precast.WS['Pyrrhic Kleos'] = set_combine(sets.precast.WS['Evisceration'], {
        ring1 = "Gere Ring",
        ring2 = "Epona's Ring",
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
    -- /DRG. Jumps give the target no TP, so these are for Store TP and accuracy.
    sets.precast.JA['Jump'] = set_combine(sets.engaged, {
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.JA['High Jump'] = sets.precast.JA['Jump']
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
    -- Engaged sets for HybridMode PDT, MDT and Aminon.
    -- Maculele Bangles/Toe Shoes +3 (-11/-10% DT) replace Malignance Gloves/Boots
    -- (-5/-4%): +12% DT for -9 STP; the Chapeau stays for its -6% DT.
    sets.engaged.PDT = {
        ammo = "Staunch Tathlum +1",
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Alabaster Earring",
        ear2 = "Sherida Earring",
        body = "Malignance Tabard",
        hands = gear.af3_hands,
        ring1 = "Murky Ring",
        ring2 = "Moonlight Ring",
        back = "Null Shawl",
        waist = "Sailfi Belt +1",
        legs = "Malignance Tights",
        feet = gear.af3_feet
    }
    sets.engaged.MDT = set_combine(sets.engaged.PDT, { neck = "Warder's Charm +1" })
    -- A drawn weapon counts as engaged, so the Regain set is needed here too.
    sets.engaged.Aminon = sets.idle.Aminon

    -- Every OffenseMode uses the same three sets.
    sets.engaged.SomeAcc.PDT = sets.engaged.PDT
    sets.engaged.SomeAcc.MDT = sets.engaged.MDT
    sets.engaged.SomeAcc.Aminon = sets.engaged.Aminon

    sets.engaged.Acc.PDT = sets.engaged.PDT
    sets.engaged.Acc.MDT = sets.engaged.MDT
    sets.engaged.Acc.Aminon = sets.engaged.Aminon

    sets.engaged.FullAcc.PDT = sets.engaged.PDT
    sets.engaged.FullAcc.MDT = sets.engaged.MDT
    sets.engaged.FullAcc.Aminon = sets.engaged.Aminon

    sets.engaged.Fodder.PDT = sets.engaged.PDT
    sets.engaged.Fodder.MDT = sets.engaged.MDT
    sets.engaged.Fodder.Aminon = sets.engaged.Aminon

    -- Accuracy versions of each weaponskill. Each one starts from the set above it and lists only
    -- what changes. Fodder is not listed: it uses the normal weaponskill set.
    sets.precast.WS['Ruthless Stroke'].SomeAcc = set_combine(sets.precast.WS['Ruthless Stroke'], { neck = "Null Loop" })
    sets.precast.WS['Ruthless Stroke'].Acc = set_combine(sets.precast.WS['Ruthless Stroke'].SomeAcc, {})
    sets.precast.WS['Ruthless Stroke'].FullAcc = set_combine(sets.precast.WS['Ruthless Stroke'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS["Rudra's Storm"].SomeAcc = set_combine(sets.precast.WS["Rudra's Storm"], { neck = "Null Loop" })
    sets.precast.WS["Rudra's Storm"].Acc = set_combine(sets.precast.WS["Rudra's Storm"].SomeAcc, {})
    sets.precast.WS["Rudra's Storm"].FullAcc = set_combine(sets.precast.WS["Rudra's Storm"].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Shark Bite'].SomeAcc = set_combine(sets.precast.WS['Shark Bite'], { neck = "Null Loop" })
    sets.precast.WS['Shark Bite'].Acc = set_combine(sets.precast.WS['Shark Bite'].SomeAcc, {})
    sets.precast.WS['Shark Bite'].FullAcc = set_combine(sets.precast.WS['Shark Bite'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Evisceration'].SomeAcc = set_combine(sets.precast.WS['Evisceration'], { neck = "Null Loop" })
    sets.precast.WS['Evisceration'].Acc = set_combine(sets.precast.WS['Evisceration'].SomeAcc, {})
    sets.precast.WS['Evisceration'].FullAcc = set_combine(sets.precast.WS['Evisceration'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Pyrrhic Kleos'].SomeAcc = set_combine(sets.precast.WS['Pyrrhic Kleos'], { neck = "Null Loop" })
    sets.precast.WS['Pyrrhic Kleos'].Acc = set_combine(sets.precast.WS['Pyrrhic Kleos'].SomeAcc, {})
    sets.precast.WS['Pyrrhic Kleos'].FullAcc = set_combine(sets.precast.WS['Pyrrhic Kleos'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Dancing Edge'].SomeAcc = set_combine(sets.precast.WS['Dancing Edge'], { neck = "Null Loop" })
    sets.precast.WS['Dancing Edge'].Acc = set_combine(sets.precast.WS['Dancing Edge'].SomeAcc, {})
    sets.precast.WS['Dancing Edge'].FullAcc = set_combine(sets.precast.WS['Dancing Edge'].Acc, { ear2 = "Telos Earring" })

    sets.precast.WS['Aeolian Edge'].SomeAcc = set_combine(sets.precast.WS['Aeolian Edge'], { neck = "Null Loop" })
    sets.precast.WS['Aeolian Edge'].Acc = set_combine(sets.precast.WS['Aeolian Edge'].SomeAcc, {})
    sets.precast.WS['Aeolian Edge'].FullAcc = set_combine(sets.precast.WS['Aeolian Edge'].Acc, { ear2 = "Enchntr. Earring +1" })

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

-- Roller's Ring only has Regain while a Phantom Roll of 11 is active. Without an 11, the Aminon
-- sets keep their own ring.
local function customize_aminon_regain(set, mode)
    if mode == 'Aminon' and rolled_eleven[1] and item_equippable("Roller's Ring") then
        return set_combine(set, sets.AminonRollerRing)
    end
    return set
end

function user_job_customize_idle_set(idleSet)
    return customize_aminon_regain(idleSet, state.IdleMode.value)
end

function user_job_customize_melee_set(meleeSet)
    return customize_aminon_regain(meleeSet, state.HybridMode.value)
end

-- Aminon rotation window. The order is from the Sortie: Aminon Community Guide:
-- https://forum.square-enix.com/ffxi/threads/63419-Sortie-Aminon-Community-Guide
local aminon_window_pos = { x = 20, y = 300 }
local aminon_window
-- Each word is a step in aminon_actions. The window highlights the next step and follows what you use.
local aminon_rotation = {
    { key = 'opener', title = 'OPENER (again after Wild Card 6)', lines = {
        { 'Box Step', 'Box Step', 'Climactic', 'Ruthless' },
        { 'Reverse', 'Grand Pas', 'Rudra' },
        { 'Reverse', 'Ruthless' },
        { 'Trance', 'Rudra' },
        { 'Reverse', 'Ruthless' },
        { 'Reverse', 'Rudra' },
    } },
    { key = 'jumps', title = 'JUMPS', lines = {
        { 'Super Jump', 'Jump', 'High Jump' },
        { 'Climactic', 'No Foot Rise', 'Ruthless' },
        { 'Reverse', 'Rudra' },
    } },
    { key = 'items', title = 'ITEMS', lines = {
        { 'Icarus Wing', 'Ruthless' },
        { 'Tincture', 'Rudra' },
    } },
    { key = 'deal', title = 'AFTER RANDOM DEAL', lines = {
        { 'Box Step', 'Box Step', 'Climactic', 'Ruthless' },
        { 'Reverse', 'Rudra' },
        { 'Jump', 'High Jump', 'Ruthless' },
        { 'No Foot Rise', 'Rudra' },
    } },
}
local aminon_notes = { 'Stand at 5.2-5.3 yalms', 'Jump before Climactic' }
local aminon_actions = {
    ['Box Step'] = 'Box Step',
    ['Climactic Flourish'] = 'Climactic',
    ['Reverse Flourish'] = 'Reverse',
    ['Grand Pas'] = 'Grand Pas',
    ['Trance'] = 'Trance',
    ['No Foot Rise'] = 'No Foot Rise',
    ['Super Jump'] = 'Super Jump',
    ['Jump'] = 'Jump',
    ['High Jump'] = 'High Jump',
    ['Icarus Wing'] = 'Icarus Wing',
    ['Ruthless Stroke'] = 'Ruthless',
    ["Rudra's Storm"] = 'Rudra',
}
local aminon_ws = { Ruthless = true, Rudra = true }

-- Flat step list, and the first step of each section.
local aminon_steps, aminon_section_start = {}, {}
for _, section in ipairs(aminon_rotation) do
    aminon_section_start[section.key] = #aminon_steps + 1
    for _, line in ipairs(section.lines) do
        for _, step in ipairs(line) do
            aminon_steps[#aminon_steps + 1] = step
        end
    end
end
local aminon_step = 1

local function aminon_window_text()
    local lines, index = {}, 0
    for _, section in ipairs(aminon_rotation) do
        lines[#lines + 1] = '\\cs(255,192,0)' .. section.title .. '\\cr'
        for _, line in ipairs(section.lines) do
            local words = {}
            for _, step in ipairs(line) do
                index = index + 1
                local color = index == aminon_step and '110,255,110' or index < aminon_step and '110,110,110' or '255,255,255'
                local word = index == aminon_step and '[' .. step .. ']' or step
                words[#words + 1] = '\\cs(' .. color .. ')' .. word .. '\\cr'
            end
            lines[#lines + 1] = '  ' .. table.concat(words, ' > ')
        end
    end
    lines[#lines + 1] = '\\cs(255,192,0)REMEMBER\\cr'
    for _, note in ipairs(aminon_notes) do
        lines[#lines + 1] = '  ' .. note
    end
    return table.concat(lines, '\n')
end

local function set_aminon_step(index)
    -- The Random Deal cycle repeats once the list runs out.
    if index > #aminon_steps then index = aminon_section_start.deal end
    aminon_step = math.max(index, 1)
    if aminon_window then aminon_window:text(aminon_window_text()) end
end

local function advance_aminon_rotation(name)
    local used = aminon_actions[name] or (name:find('^Frost.*Tincture') and 'Tincture')
    if not used then return end

    -- Either weapon skill completes a weapon skill step.
    if aminon_ws[used] and aminon_ws[aminon_steps[aminon_step]] then
        set_aminon_step(aminon_step + 1)
        return
    end
    -- Allow up to two skipped steps. Anything further away is an off-rotation use, so stay put.
    for index = aminon_step, math.min(aminon_step + 2, #aminon_steps) do
        if aminon_steps[index] == used then
            set_aminon_step(index + 1)
            return
        end
    end
end

function user_job_aftercast(spell, spellMap, eventArgs)
    if state.HybridMode.value == 'Aminon' and not spell.interrupted then
        advance_aminon_rotation(spell.english)
    end
end

-- Random Deal landing on you starts its cycle, unless the opener is still going.
windower.raw_register_event('action', function(act)
    if act.category ~= 6 or state.HybridMode.value ~= 'Aminon' or aminon_step < aminon_section_start.jumps then return end
    local ability = res.job_abilities[act.param]
    if not ability or ability.en ~= 'Random Deal' then return end
    for _, target in pairs(act.targets) do
        if target.id == player.id then
            set_aminon_step(aminon_section_start.deal)
            return
        end
    end
end)

-- gs c rotation next | back | reset | opener | jumps | items | deal
function user_job_self_command(commandArgs, eventArgs)
    if commandArgs[1] ~= 'rotation' then return end
    eventArgs.handled = true
    local where = commandArgs[2] or 'next'
    if where == 'next' then
        set_aminon_step(aminon_step + 1)
    elseif where == 'back' then
        set_aminon_step(aminon_step - 1)
    elseif where == 'reset' then
        set_aminon_step(1)
    elseif aminon_section_start[where] then
        set_aminon_step(aminon_section_start[where])
    else
        add_to_chat(123, 'Rotation: use next, back, reset, opener, jumps, items or deal.')
    end
end

function update_aminon_window()
    if state.HybridMode.value ~= 'Aminon' then
        if aminon_window then aminon_window:hide() end
        set_aminon_step(1)
        return
    end

    if not aminon_window then
        aminon_window = texts.new()
        aminon_window:pos(aminon_window_pos.x, aminon_window_pos.y)
        aminon_window:font('Arial')
        aminon_window:size(11)
        aminon_window:bg_alpha(160)
        aminon_window:stroke_width(1)
        aminon_window:text(aminon_window_text())
    end
    aminon_window:show()
end

function user_job_state_change(stateField, newValue, oldValue)
    update_aminon_window()
end

function user_job_unload()
    if aminon_window then
        aminon_window:destroy()
        aminon_window = nil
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
