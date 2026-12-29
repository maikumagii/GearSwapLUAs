-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.WeaponskillMode:options('Normal', 'Acc')
    state.CastingMode:options('Normal', 'Resistant')
    state.IdleMode:options('Normal', 'PDT')
    state.HybridMode:options('Normal', 'PDT')
    state.Weapons:options('None', 'Musa', 'Chatoyant', 'Telopanos', 'Bunzi', 'Maxentius')
    state.MusaMode:options('Always', '1000', 'Never')

    default_weapons = 'Telopanos'

    autows_list = {
        ['Maxentius'] = 'Black Halo',
        ['Telopanos'] = 'Omniscience',
    }

    gear.nuke_jse_back = { name = "Lugh's Cape", augments = { 'INT+20', 'Mag. Acc+20 /Mag. Dmg.+20', 'INT+10', '"Mag.Atk.Bns."+10', } }
    --gear.black_halo_jse_back = { name = "Lugh's Cape", augments = { 'MND+20', 'Accuracy+20 Attack+20', 'MND+10', 'Weapon skill damage +10%', } }
    -- WSD capes not owned: magical WS use the nuke cape, Black Halo uses Null Shawl.
    --gear.magic_wsd_jse_back = { name = "Lugh's Cape", augments = { 'INT+20', 'Mag. Acc+20 /Mag. Dmg.+20', 'INT+10', 'Weapon skill damage +10%', } }
    gear.magic_wsd_jse_back = gear.nuke_jse_back
    gear.black_halo_jse_back = "Null Shawl"
    gear.jse_neck = "Argute Stole +2"
    gear.jse_ear2 = "Arbatel Earring +1"

    -- Artifact Gear
    gear.af1_head = "Acad. Mortar. +3"
    gear.af1_body = "Acad. Gown +3"
    gear.af1_hands = "Acad. Bracers +3"
    gear.af1_legs = "Acad. Pants +3"
    gear.af1_feet = "Acad. Loafers +3"

    -- Relic Gear
    gear.af2_head = "Peda. Mortar. +4"
    gear.af2_body = "Pedagogy Gown +3"
    gear.af2_hands = "Pedagogy Bracers +3"
    gear.af2_legs = "Pedagogy Pants +3"
    gear.af2_feet = ""

    -- Empy Gear
    gear.af3_head = "Arbatel Bonnet +3"
    gear.af3_body = "Arbatel Gown +3"
    gear.af3_hands = "Arbatel Bracers +3"
    gear.af3_legs = "Arbatel Pants +3"
    gear.af3_feet = "Arbatel Loafers +3"


    gear.perimede_cape = "Null Shawl"
    gear.enhancing_duration_head = gear.telchine_enhancing_duration_head
    gear.enhancing_duration_back = gear.perimede_cape
    gear.luminary_sash = "Embla Sash"
    gear.orunmilas_torque = "Voltsurge Torque"
    gear.meili_earring = "Alabaster Earring"
    gear.hieros_mittens = gear.af1_hands
    gear.bishops_sash = "Embla Sash"
    gear.null_masque = gear.af3_head
    gear.homiliary = "Staunch Tathlum +1"
    gear.shadow_ring = "Shadow Ring"
    gear.shadow_mantle = "Null Shawl"

    -- Additional local binds
    send_command('bind @` gs c cycle ElementalMode')
    send_command('bind ^` gs c scholar dark')
    send_command('bind !` gs c scholar light')
    send_command('bind !backspace gs c scholar speed')
    send_command('bind ^backspace gs c scholar power')
    send_command('bind @backspace gs c scholar cost')
    send_command('bind ^\\\\ input /ma "Protect V" <t>')
    send_command('bind @\\\\ input /ma "Shell V" <t>')
    send_command('bind !\\\\ input /ma "Reraise III" <me>')
    send_command('bind @f8 gs c toggle AutoNukeMode')
    send_command('bind @f10 gs c cycle RecoverMode')
    send_command('bind !pause gs c toggle AutoSubMode') --Automatically uses sublimation and Myrkr.

    select_default_macro_book()
end

-- Define sets and vars used by this job file.
function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------

    -- Weapons sets
    sets.weapons.Chatoyant = { main = "Chatoyant Staff", sub = "Khonsu" }
    sets.weapons.Musa = { main = "Musa", sub = "Khonsu" }
    sets.weapons.Telopanos = { main = "Telopanos Staff", sub = "Khonsu" }
    sets.weapons.Bunzi = { main = "Bunzi's Rod", sub = "Ammurapi Shield" }
    sets.weapons.Maxentius = { main = "Maxentius", sub = "Ammurapi Shield" }

    -- Precast Sets

    -- Precast Sets

    sets.precast.JA['Tabula Rasa'] = { legs = gear.af2_legs }
    sets.precast.JA['Enlightenment'] = { body = gear.af2_body }

    -- Fast cast sets for spells
    sets.precast.FC = {
        main = "Musa",
        sub = "Khonsu",
        ammo = "Impatiens",
        head = gear.af1_head,
        neck = "Voltsurge Torque",
        ear1 = "Malignance Earring",
        ear2 = "Loquac. Earring",
        body = "Vrikodara Jupon",
        hands = gear.af1_hands,
        ring1 = "Kishar Ring",
        ring2 = "Lebeche Ring",
        back = gear.perimede_cape,
        waist = "Witful Belt",
        legs = "Kaykaus Tights +1",
        feet = "Amalric Nails +1"
    }

    sets.precast.FC.DT = {
        main = "Musa",
        sub = "Khonsu",
        ammo = "Impatiens",
        head = gear.af1_head,
        neck = "Voltsurge Torque",
        ear1 = "Malignance Earring",
        ear2 = "Loquac. Earring",
        body = "Vrikodara Jupon",
        hands = gear.af1_hands,
        ring1 = "Kishar Ring",
        ring2 = "Lebeche Ring",
        back = gear.perimede_cape,
        waist = "Witful Belt",
        legs = "Kaykaus Tights +1",
        feet = "Amalric Nails +1"
    }

    sets.precast.FC.Arts = { head = gear.af2_head, feet = gear.af1_feet }
    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {})
    sets.precast.FC['Elemental Magic'] = set_combine(sets.precast.FC, {})
    sets.precast.FC.Impact = set_combine(sets.precast.FC, { head = empty, body = "Crepuscular Cloak" })
    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, { main = "Daybreak", sub = "Ammurapi Shield" })
    sets.precast.FC.Impact = set_combine(sets.precast.FC['Elemental Magic'], { head = empty, body = "Crepuscular Cloak" })
    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, { main = "Daybreak", sub = "Ammurapi Shield" })

    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined

    sets.precast.WS = {
        ammo = "Oshasha's Treatise",
        head = "Nyame Helm",
        neck = "Rep. Plat. Medal",
        ear1 = "Brutal Earring",
        ear2 = "Moonshade Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = gear.tvr_ring,
        back = "Null Shawl",
        waist = "Fotia Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS.Acc = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        waist = "Null Belt",
    })

    sets.precast.WS['Black Halo'] = set_combine(sets.precast.WS, {
        main = "Maxentius",
        sub = "Ammurapi Shield",
        back = gear.black_halo_jse_back,
    })
    sets.precast.WS['Black Halo'].Acc = set_combine(sets.precast.WS.Acc, {
        main = "Maxentius",
        sub = "Ammurapi Shield",
        back = gear.black_halo_jse_back,
    })

    sets.precast.WS.Magical = {
        ammo = "Ghastly Tathlum +1",
        head = "Nyame Helm",
        neck = "Sibyl Scarf",
        ear1 = "Malignance Earring",
        ear2 = "Moonshade Earring",
        body = "Nyame Mail",
        hands = "Jhakri Cuffs +2",
        ring1 = "Epaminondas's Ring",
        ring2 = "Metamor. Ring +1",
        back = gear.magic_wsd_jse_back,
        waist = "Orpheus's Sash",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.precast.WS.Magical.Acc = set_combine(sets.precast.WS.Magical, {
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
    })
    sets.precast.WS.DarkMagical = set_combine(sets.precast.WS.Magical, {
        head = "Pixie Hairpin +1",
    })
    sets.precast.WS.DarkMagical.Acc = set_combine(sets.precast.WS.Magical.Acc, {
        head = "Pixie Hairpin +1",
    })

    sets.precast.WS['Cataclysm'] = sets.precast.WS.DarkMagical
    sets.precast.WS['Cataclysm'].Acc = sets.precast.WS.DarkMagical.Acc
    sets.precast.WS['Omniscience'] = sets.precast.WS.DarkMagical
    sets.precast.WS['Omniscience'].Acc = sets.precast.WS.DarkMagical.Acc
    sets.precast.WS['Vidohunir'] = sets.precast.WS.DarkMagical
    sets.precast.WS['Vidohunir'].Acc = sets.precast.WS.DarkMagical.Acc

    sets.precast.WS['Earth Crusher'] = sets.precast.WS.Magical
    sets.precast.WS['Earth Crusher'].Acc = sets.precast.WS.Magical.Acc
    sets.precast.WS['Rock Crusher'] = sets.precast.WS.Magical
    sets.precast.WS['Rock Crusher'].Acc = sets.precast.WS.Magical.Acc
    sets.precast.WS['Shell Crusher'] = sets.precast.WS.Magical
    sets.precast.WS['Shell Crusher'].Acc = sets.precast.WS.Magical.Acc
    sets.precast.WS['Starburst'] = sets.precast.WS.Magical
    sets.precast.WS['Starburst'].Acc = sets.precast.WS.Magical.Acc
    sets.precast.WS['Sunburst'] = sets.precast.WS.Magical
    sets.precast.WS['Sunburst'].Acc = sets.precast.WS.Magical.Acc

    sets.precast.WS['Myrkr'] = {
        ammo = "Ghastly Tathlum +1",
        head = "Pixie Hairpin +1",
        neck = gear.jse_neck,
        ear1 = "Etiolation Earring",
        ear2 = "Moonshade Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = gear.luminary_sash,
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.MaxTP = { ear2 = "Ishvara Earring" }
    sets.MaxTP['Black Halo'] = { ear2 = "Ishvara Earring" }
    sets.MaxTP['Cataclysm'] = { ear2 = "Friomisi Earring" }
    sets.MaxTP['Omniscience'] = { ear2 = "Friomisi Earring" }
    sets.MaxTP['Vidohunir'] = { ear2 = "Friomisi Earring" }
    sets.MaxTP['Myrkr'] = { ear2 = gear.jse_ear2 }

    -- Midcast Sets

    sets.midcast.FastRecast = {
        main = "Musa",
        sub = "Khonsu",
        ammo = "Pemphredo Tathlum",
        head = "Amalric Coif +1",
        neck = gear.orunmilas_torque,
        ear1 = "Malignance Earring",
        ear2 = "Loquac. Earring",
        body = gear.af1_body,
        hands = gear.af1_hands,
        ring1 = "Kishar Ring",
        ring2 = "Lebeche Ring",
        back = gear.perimede_cape,
        waist = "Witful Belt",
        legs = gear.af1_legs,
        feet = gear.af1_feet
    }

    sets.midcast.Cure = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        range = empty,
        ammo = "Pemphredo Tathlum",
        head = "Kaykaus Mitra +1",
        neck = "Hoxne Torque",
        ear1 = gear.meili_earring,
        ear2 = "Mendi. Earring",
        body = "Kaykaus Bliaut +1",
        hands = "Kaykaus Cuffs +1",
        ring1 = "Naji's Loop",
        ring2 = "Menelaus's Ring",
        back = gear.perimede_cape,
        waist = gear.luminary_sash,
        legs = "Kaykaus Tights +1",
        feet = "Kaykaus Boots +1"
    }

    sets.midcast.LightWeatherCure = {
        main = "Chatoyant Staff",
        sub = "Khonsu",
        range = empty,
        ammo = "Pemphredo Tathlum",
        head = "Kaykaus Mitra +1",
        neck = "Hoxne Torque",
        ear1 = gear.meili_earring,
        ear2 = "Mendi. Earring",
        body = "Kaykaus Bliaut +1",
        hands = "Kaykaus Cuffs +1",
        ring1 = "Naji's Loop",
        ring2 = "Menelaus's Ring",
        back = "Twilight Cape",
        waist = "Hachirin-no-Obi",
        legs = "Kaykaus Tights +1",
        feet = "Kaykaus Boots +1"
    }

    sets.midcast.LightDayCure = {
        main = "Chatoyant Staff",
        sub = "Khonsu",
        range = empty,
        ammo = "Pemphredo Tathlum",
        head = "Kaykaus Mitra +1",
        neck = "Hoxne Torque",
        ear1 = gear.meili_earring,
        ear2 = "Mendi. Earring",
        body = "Kaykaus Bliaut +1",
        hands = "Kaykaus Cuffs +1",
        ring1 = "Naji's Loop",
        ring2 = "Menelaus's Ring",
        back = "Twilight Cape",
        waist = "Hachirin-no-Obi",
        legs = "Kaykaus Tights +1",
        feet = "Kaykaus Boots +1"
    }

    sets.midcast.Curaga = sets.midcast.Cure

    sets.Self_Healing = { waist = "Gishdubar Sash" }
    sets.Cure_Received = { waist = "Gishdubar Sash" }
    sets.Self_Refresh = { waist = "Gishdubar Sash" }

    sets.midcast.Cursna = {
        main = "Musa",
        sub = "Khonsu",
        range = empty,
        ammo = "Pemphredo Tathlum",
        head = "Kaykaus Mitra +1",
        neck = "Debilis Medallion",
        ear1 = "Malignance Earring",
        ear2 = gear.meili_earring,
        body = "Kaykaus Bliaut +1",
        hands = gear.hieros_mittens,
        ring1 = "Haoma's Ring",
        ring2 = "Menelaus's Ring",
        back = "Oretan. Cape +1",
        waist = gear.bishops_sash,
        legs = "Kaykaus Tights +1",
        feet = "Vanya Clogs"
    }

    sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {
        main = "Musa",
        sub = "Khonsu"
    })

    sets.midcast['Enhancing Magic'] = {
        ammo = "Pemphredo Tathlum",
        head = gear.enhancing_duration_head,
        neck = "Hoxne Torque",
        ear1 = "Mimir Earring",
        ear2 = "Andoaa Earring",
        body = gear.af2_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = gear.enhancing_duration_back,
        waist = "Embla Sash",
        legs = "Shedir Seraweels",
        feet = "Kaykaus Boots +1"
    }
    -- Skill check using base 434 in Light Arts / 364 in Dark Arts:
    -- Hoxne Torque +30, Kaykaus Boots +1 +21, Pedagogy Gown +3 +19, two Stikini Ring +1s +16,
    -- Shedir Seraweels +15, Mimir Earring +10 and Andoaa Earring +5 = +116.
    -- This gives 550 in Light Arts and 480 in Dark Arts.

    sets.midcast.Regen = set_combine(sets.midcast['Enhancing Magic'], {
        main = "Musa",
        head = gear.af3_head,
        -- body = { name = "Telchine Chas.", augments = { 'Enh. Mag. eff. dur. +10' } },
        back = "Bookworm's Cape",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })


    sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], {
        head = "Amalric Coif +1",
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    -- If Refresh potency is not needed, uncomment duration pieces here.

    sets.midcast.Haste = set_combine(sets.midcast['Enhancing Magic'], {
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })

    sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'], {
        head = "Amalric Coif +1",
        hands = "Regal Cuffs",
        waist = "Emphatikos Rope",
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    -- After interrupt-down needs are capped, uncomment duration pieces here.

    sets.midcast.BarElement = set_combine(sets.precast.FC['Enhancing Magic'], {
        main = "Musa",
        head = gear.enhancing_duration_head,
        neck = "Hoxne Torque",
        ear1 = "Mimir Earring",
        body = gear.af2_body,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        waist = "Embla Sash",
        legs = "Shedir Seraweels",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    -- This reaches 524 in Light Arts and 454 in Dark Arts.

    sets.midcast.Storm = set_combine(sets.midcast['Enhancing Magic'], {
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    -- Keep Pedagogy Gown +3 over Telchine body for non-Regen enhancing duration.
    sets.midcast.Adloquium = set_combine(sets.midcast['Enhancing Magic'], {
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    sets.midcast.Phalanx = set_combine(sets.midcast['Enhancing Magic'], {
        ear1 = "Mimir Earring",
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    -- This reaches 550 in Light Arts and 480 in Dark Arts.
    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {
        neck = "Nodens Gorget",
        waist = "Siegel Sash",
        ear1 = "Mimir Earring",
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    -- Nodens replaces Hoxne, so this is 520 in Light Arts and 450 in Dark Arts.

    sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], {
        ring2 = "Sheltered Ring",
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    sets.midcast.Protectra = sets.midcast.Protect

    sets.midcast.Shell = set_combine(sets.midcast['Enhancing Magic'], {
        ring2 = "Sheltered Ring",
        main = "Musa",
        -- legs = { name = "Telchine Braconi", augments = { 'Enh. Mag. eff. dur. +10' } },
        -- feet = { name = "Telchine Pigaches", augments = { 'Enh. Mag. eff. dur. +10' } },
    })
    sets.midcast.Shellra = sets.midcast.Shell


    -- Custom spell classes

    sets.midcast['Enfeebling Magic'] = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Kishar Ring",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast['Enfeebling Magic'].Resistant = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.ElementalEnfeeble = set_combine(sets.midcast['Enfeebling Magic'], {})
    sets.midcast.ElementalEnfeeble.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

    sets.TreasureHunter = set_combine(sets.TreasureHunter, {})
    sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
    sets.midcast.Diaga = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
    sets.midcast['Dia II'] = sets.midcast['Enfeebling Magic']
    sets.midcast.Bio = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
    sets.midcast['Bio II'] = sets.midcast['Enfeebling Magic']

    sets.midcast['Divine Magic'] = set_combine(sets.midcast['Enfeebling Magic'],
        { ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" }, })

    sets.midcast['Dark Magic'] = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.Kaustra = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = "Pixie Hairpin +1",
        neck = "Sibyl Scarf",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Freke Ring",
        ring2 = "Metamor. Ring +1",
        back = gear.nuke_jse_back,
        waist = "Acuity Belt +1",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.Kaustra.Resistant = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.Drain = {
        ammo = "Pemphredo Tathlum",
        head = "Pixie Hairpin +1",
        neck = "Erra Pendant",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Evanescence Ring",
        ring2 = "Archon Ring",
        back = "Null Shawl",
        waist = "Fucho-no-Obi",
        legs = gear.af2_legs,
        feet = gear.af3_feet --feet = "Agwu's Pigaches"
    }

    sets.midcast.Drain.Resistant = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.Aspir = sets.midcast.Drain
    sets.midcast.Aspir.Resistant = sets.midcast.Drain.Resistant

    sets.midcast.Stun = {
        main = "Musa",
        sub = "Khonsu",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.Stun.Resistant = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast['Absorb-TP'] = set_combine(sets.midcast.Stun.Resistant, {})
    sets.midcast['Absorb-TP'].Resistant = set_combine(sets.midcast.Stun.Resistant, {})

    -- Elemental Magic sets are default for handling low-tier nukes.
    sets.midcast['Elemental Magic'] = {
        main = "Bunzi's Rod",
        sub = "Culminus",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Sibyl Scarf",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Freke Ring",
        ring2 = "Metamor. Ring +1",
        back = gear.nuke_jse_back,
        waist = "Sacro Cord",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast['Elemental Magic'].Resistant = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    -- Custom refinements for certain nuke tiers
    sets.midcast['Elemental Magic'].HighTierNuke = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Sibyl Scarf",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Freke Ring",
        ring2 = "Metamor. Ring +1",
        back = gear.nuke_jse_back,
        waist = "Acuity Belt +1",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast['Elemental Magic'].HighTierNuke.Resistant = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    -- Helix duration matters more than damage (each tic is capped at 9999). The owned Bookworm's Cape has
    -- Regen potency +10 and no Helix duration, so once a second cape has the
    -- Helix duration augment, put that one in the back slot here.
    sets.midcast.Helix = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Sibyl Scarf",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Freke Ring",
        ring2 = "Metamor. Ring +1",
        back = gear.nuke_jse_back,
        waist = "Acuity Belt +1",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.Helix.Resistant = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast.Impact = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        ammo = "Pemphredo Tathlum",
        head = empty,
        neck = "Null Loop",
        ear1 = "Malignance Earring",
        ear2 = gear.jse_ear2,
        body = "Crepuscular Cloak",
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }


    -- Gear for Magic Burst mode.
    sets.MagicBurst = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        head = gear.af2_head,
        neck = "Mizukage-no-Kubikazari",
        ring2 = "Mujin Band"
    }
    sets.HelixBurst = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        neck = "Mizukage-no-Kubikazari",
        ring2 = "Mujin Band"
    }
    sets.ResistantHelixBurst = {
        main = "Bunzi's Rod",
        sub = "Ammurapi Shield",
        neck = "Mizukage-no-Kubikazari",
        ring2 = "Mujin Band"
    }

    -- Gear that converts elemental damage done to recover MP.
    sets.RecoverMP = {}

    -- Gear for specific elemental nukes.
    sets.element.Dark = { head = "Pixie Hairpin +1" }

    -- Sets to return to when not performing an action.

    -- Resting sets
    sets.resting = {
        main = "Telopanos Staff",
        sub = "Khonsu",
        ammo = gear.homiliary,
        head = gear.null_masque,
        neck = "Sibyl Scarf",
        ear1 = "Etiolation Earring",
        ear2 = "Ethereal Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = "Nyame Sollerets"
    }

    -- Idle sets (default idle set not needed since the other three are defined, but leaving for testing purposes)

    sets.idle = {
        main = "Telopanos Staff",
        sub = "Khonsu",
        ammo = gear.homiliary,
        head = gear.null_masque,
        neck = "Sibyl Scarf",
        ear1 = "Etiolation Earring",
        ear2 = "Ethereal Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = "Nyame Sollerets"
    }

    sets.idle.PDT = {
        main = "Daybreak",
        sub = "Genmei Shield",
        ammo = "Staunch Tathlum +1",
        head = "Kaykaus Mitra +1",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Ethereal Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = gear.shadow_mantle,
        waist = "Plat. Mog. Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.idle.MDT = {
        main = "Daybreak",
        sub = "Regis",
        range = empty,
        ammo = "Staunch Tathlum +1",
        head = gear.af3_head,
        neck = "Warder's Charm +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.idle.MEVA = {
        main = "Daybreak",
        sub = "Regis",
        range = empty,
        ammo = "Staunch Tathlum +1",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    -- Defense sets

    sets.defense.PDT = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Ethereal Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = gear.shadow_mantle,
        waist = "Plat. Mog. Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.defense.MDT = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        range = empty,
        ammo = "Staunch Tathlum +1",
        head = gear.af3_head,
        neck = "Warder's Charm +1",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.defense.MEVA = {
        main = "Daybreak",
        sub = "Ammurapi Shield",
        range = empty,
        ammo = "Staunch Tathlum +1",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Etiolation Earring",
        ear2 = "Sanare Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Murky Ring",
        ring2 = gear.shadow_ring,
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.Kiting = { ring2 = "Shneddick Ring" }
    sets.latent_refresh = { waist = "Fucho-no-Obi" }
    sets.latent_refresh_grip = { sub = "Khonsu" }

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion

    -- Normal melee group
    sets.engaged = {
        main = "Maxentius",
        sub = "Ammurapi Shield",
        ammo = "Crepuscular Pebble",
        head = "Nyame Helm",
        neck = "Null Loop",
        ear1 = "Brutal Earring",
        ear2 = "Dedition Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.engaged.Acc = {
        main = "Maxentius",
        sub = "Ammurapi Shield",
        ammo = "Crepuscular Pebble",
        head = "Nyame Helm",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = "Telos Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.engaged.Maxentius = set_combine(sets.engaged, sets.weapons.Maxentius)
    sets.engaged.Maxentius.Acc = set_combine(sets.engaged.Acc, sets.weapons.Maxentius)

    sets.engaged.Bunzi = set_combine(sets.engaged, sets.weapons.Bunzi)
    sets.engaged.Bunzi.Acc = set_combine(sets.engaged.Acc, sets.weapons.Bunzi)

    sets.engaged.Telopanos = set_combine(sets.engaged, sets.weapons.Telopanos, {
        ear1 = "Crep. Earring",
        ear2 = "Telos Earring",
    })
    sets.engaged.Telopanos.Acc = set_combine(sets.engaged.Acc, sets.weapons.Telopanos)

    sets.engaged.Musa = set_combine(sets.engaged.Telopanos, sets.weapons.Musa)
    sets.engaged.Musa.Acc = set_combine(sets.engaged.Telopanos.Acc, sets.weapons.Musa)

    sets.engaged.Chatoyant = set_combine(sets.engaged.Telopanos, sets.weapons.Chatoyant)
    sets.engaged.Chatoyant.Acc = set_combine(sets.engaged.Telopanos.Acc, sets.weapons.Chatoyant)

    -- Buff sets: Gear that needs to be worn to actively enhance a current player buff.
    sets.buff['Ebullience'] = { head = gear.af3_head }
    sets.buff['Rapture'] = { head = gear.af3_head }
    sets.buff['Perpetuance'] = { hands = gear.af3_hands }
    sets.buff['Immanence'] = { hands = gear.af3_hands }
    sets.buff['Penury'] = { legs = gear.af3_legs }
    sets.buff['Parsimony'] = { legs = gear.af3_legs }
    sets.buff['Focalization'] = {}
    sets.buff['Celerity'] = {}
    sets.buff['Alacrity'] = {}
    sets.buff['Klimaform'] = { feet = gear.af3_feet }
    sets.buff.Doom = set_combine(sets.buff.Doom, {})
    sets.buff['Light Arts'] = { legs = gear.af1_legs }
    sets.buff['Dark Arts'] = { body = gear.af1_body }
    sets.buff.Sublimation = { waist = "Embla Sash" --[[, ear1 = "Savant's Earring"]] }
    sets.buff.DTSublimation = { waist = "Embla Sash" --[[, ear1 = "Savant's Earring" ]] }
end

-- Select default macro book on initial load or subjob change.
-- Default macro set/book
function select_default_macro_book()
    set_macro_page(1, 5)
end
