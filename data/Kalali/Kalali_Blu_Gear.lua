function character_user_job_setup()
    -- Options: Override default values
    state.OffenseMode:options('Normal', 'Acc', 'HighBuff')
    state.HybridMode:options('Normal', 'DT')
    state.WeaponskillMode:options('Match', 'Normal', 'Acc', 'FullAcc', 'HighBuff', 'HighBuffAcc')
    state.CastingMode:options('Normal', 'FullMacc')
    state.IdleMode:options('Normal', 'PDT')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.Weapons:options('Tizona', 'Naegling', 'None', 'Tizbron', 'Tiztongue', 'MeleeClubs', 'Naegbron', 'Naegtongue')
    state.WeaponSets:options('Default', 'Dual')
    weapon_sets = {
        ['Default'] = { 'Tizona', 'Naegling', 'None' },
        ['Dual'] = { 'Tizbron', 'Tiztongue', 'MeleeClubs', 'Naegbron', 'Naegtongue', 'None' },
    }
    default_weapons = 'Tizona'
    default_dual_weapons = 'Tizbron'

    gear.stp_jse_back = { name = "Rosmerta's Cape", augments = { 'DEX+20', 'Accuracy+20 Attack+20', 'DEX+10', '"Store TP"+10', 'Phys. dmg. taken-10%', } }
    gear.str_wsd_jse_back = { name = "Rosmerta's Cape", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'STR+10', 'Weapon skill damage +10%', } }
    gear.nuke_jse_back =
    "Cornflower Cape" --{ name = "Rosmerta's Cape", augments = { 'INT+20', 'Mag. Acc+20 /Mag. Dmg.+20', '"Mag.Atk.Bns."+10', } }
    gear.int_wsd_jse_back = gear.str_wsd_jse_back
    gear.carmine_mask_d = { name = "Carmine Mask +1", augments = { 'Accuracy+20', 'Mag. Acc.+12', '"Fast Cast"+4' } }

    gear.jse_neck = "Mirage Stole +2"
    gear.jse_ear2 = ""

    -- Artifact Gear
    gear.af1_head = ""
    gear.af1_body = "Assim. Jubbah +4"
    gear.af1_hands = "Magus Bazubands"
    gear.af1_legs = ""
    gear.af1_feet = ""

    -- Relic Gear
    gear.af2_head = ""
    gear.af2_body = ""
    gear.af2_hands = ""
    gear.af2_legs = "Luh. Shalwar +4"
    gear.af2_feet = ""

    -- Empy Gear
    gear.af3_head = "Hashishin Kavuk +3"
    gear.af3_body = "Hashishin Mintan +2"
    gear.af3_hands = "Hashi. Bazu. +2"
    gear.af3_legs = "Hashishin Tayt +2"
    gear.af3_feet = "Hashi. Basmak +2"

    gear.baetyl_pendant = ""
    gear.acuity_belt = ""
    gear.null_masque = ""
    gear.luminary_sash = "Null Belt"

    autows = 'Expiacion'

    -- Additional local binds
    send_command('bind ^` input /ja "Chain Affinity" <me>')
    send_command('bind @` input /ja "Efflux" <me>')
    send_command('bind !` input /ja "Burst Affinity" <me>')
    send_command('bind ^@!` gs c cycle SkillchainMode')
    send_command(
        'bind ^backspace input /ja "Unbridled Learning" <me>;wait 1;input /ja "Diffusion" <me>;wait 2;input /ma "Mighty Guard" <me>')
    send_command(
        'bind !backspace input /ja "Unbridled Learning" <me>;wait 1;input /ja "Diffusion" <me>;wait 2;input /ma "Carcharian Verve" <me>')
    send_command('bind @backspace input /ja "Convergence" <me>')
    send_command('bind @f10 gs c toggle LearningMode')
    send_command('bind ^@!` gs c cycle MagicBurstMode')
    send_command('bind @f8 gs c toggle AutoNukeMode')

    select_default_macro_book()
end

function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------

    sets.buff['Burst Affinity'] = { --[[legs = gear.af1_legs,]] feet = gear.af3_feet, ring2 = "Mujin Band" }
    sets.buff['Chain Affinity'] = {} --feet = gear.af1_feet }
    sets.buff.Convergence = {}       -- head = gear.af2_head }
    sets.buff.Diffusion = {}         --feet = gear.af2_feet }
    sets.buff.Enchainment = {}
    sets.buff.Efflux = { --[[back = gear.stp_jse_back,]] legs = gear.af3_legs }
    sets.buff.Doom = set_combine(sets.buff.Doom, {})

    -- Precast Sets

    -- Precast sets to enhance JAs
    sets.precast.JA['Azure Lore'] = {} --hands = gear.af2_hands }

    -- Waltz set (chr and vit)
    sets.precast.Waltz = {
        body = "Passion Jacket",
        legs = "Dashing Subligar"
    }
    sets.precast.Waltz['Healing Waltz'] = {}

    -- Fast cast sets for spells

    sets.precast.FC = {
        main = "Sakpata's Sword",
        ammo = "Impatiens",
        head = gear.carmine_mask_d,
        neck = "Voltsurge Torque",
        ear1 = "Enchntr. Earring +1",
        ear2 = "Loquac. Earring",
        body = "Sworn Platemail",
        hands = "Leyline Gloves",
        ring1 = "Kishar Ring",
        ring2 = "Prolix Ring",
        --back = "Perimede Cape", OR BLU Fast Cast cape?
        waist = "Witful Belt",
        legs = "Sworn Brais",
        feet = "Sworn Sabatons",
    }

    sets.precast.FC.Cure = set_combine(sets.precast.FC, { ring2 = "Lebeche Ring" })

    sets.precast.FC['Blue Magic'] = set_combine(sets.precast.FC, { body = gear.af3_body, hands = gear.af3_hands })


    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {
        ammo = "Oshasha's Treatise",
        head = gear.af3_head,
        neck = gear.jse_neck,
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = gear.af1_body,
        hands = "Jhakri Cuffs +2",
        ring1 = "Epaminondas's Ring",
        ring2 = gear.tvr_ring,
        back = gear.str_wsd_jse_back,
        waist = "Sailfi Belt +1",
        legs = gear.af2_legs,
        feet = "Nyame Sollerets"
    }

    sets.precast.WS.Acc = set_combine(sets.precast.WS, {})

    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        hands = "Gleti's Gauntlets",
        ring1 = "Sroda Ring",
        ring2 = gear.tvr_ring
    })

    sets.precast.WS.DT = set_combine(sets.precast.WS, {})

    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
    sets.precast.WS['Requiescat'] = set_combine(sets.precast.WS, {
        neck = "Fotia Gorget",
        ear2 = "Regal Earring",
        ring1 = "Metamor. Ring +1",
        ring2 = "Epona's Ring",
        waist = "Fotia Belt"
    })

    sets.precast.WS['Requiescat'].Acc = set_combine(sets.precast.WS.Acc, {
        neck = "Fotia Gorget",
        ear2 = "Regal Earring",
        ring1 = "Metamor. Ring +1",
        ring2 = "Epona's Ring",
        waist = "Fotia Belt"
    })

    sets.precast.WS['Requiescat'].HighBuff = set_combine(sets.precast.WS.HighBuff, {
        head = "Nyame Helm",
        neck = "Fotia Gorget",
        ear1 = "Brutal Earring",
        ear2 = "Regal Earring",
        body = "Gleti's Cuirass",
        ring1 = "Metamor. Ring +1",
        ring2 = gear.tvr_ring,
        waist = "Fotia Belt",
        legs = "Gleti's Breeches"
    })

    sets.precast.WS['Requiescat'].DT = set_combine(sets.precast.WS.DT, {})

    sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Savage Blade'].HighBuff = set_combine(sets.precast.WS.HighBuff, {})
    sets.precast.WS['Savage Blade'].DT = set_combine(sets.precast.WS.DT, {})

    sets.precast.WS['Expiacion'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Expiacion'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Expiacion'].HighBuff = set_combine(sets.precast.WS.HighBuff, {})
    sets.precast.WS['Expiacion'].DT = set_combine(sets.precast.WS.DT, {})

    sets.precast.WS['Sanguine Blade'] = {
        ammo = "Ghastly Tathlum +1",
        head = "Pixie Hairpin +1",
        neck = "Sibyl Scarf",
        ear1 = "Regal Earring",
        ear2 = "Friomisi Earring",
        body = gear.af3_body,
        hands = "Jhakri Cuffs +2",
        ring1 = "Epaminondas's Ring",
        ring2 = "Archon Ring",
        back = gear.int_wsd_jse_back,
        waist = "Orpheus's Sash",
        legs = gear.af2_legs,
        feet = gear.af3_feet
    }
    sets.precast.WS['Sanguine Blade'].DT = set_combine(sets.precast.WS.DT, { back = gear.int_wsd_jse_back })

    -- Accuracy overlays retain the selected HighBuff armor and damage gear.
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {
        neck = "Null Loop",
        ear2 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Requiescat'].HighBuffAcc = set_combine(sets.precast.WS['Requiescat'].HighBuff, {
        neck = "Null Loop",
        ear2 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Savage Blade'].HighBuffAcc = set_combine(sets.precast.WS['Savage Blade'].HighBuff, {
        neck = "Null Loop",
        ear2 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Expiacion'].HighBuffAcc = set_combine(sets.precast.WS['Expiacion'].HighBuff, {
        neck = "Null Loop",
        ear2 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        waist = "Null Belt",
    })
    sets.precast.WS['Sanguine Blade'].HighBuff = set_combine(sets.precast.WS['Sanguine Blade'], {})
    sets.precast.WS['Sanguine Blade'].HighBuffAcc = set_combine(sets.precast.WS['Sanguine Blade'], {})

    -- Swap to these on Moonshade using WS if at 3000 TP
    sets.MaxTP = { ear1 = "Cessance Earring", ear2 = "Brutal Earring" }
    sets.AccMaxTP = { ear1 = "Regal Earring", ear2 = "Telos Earring" }

    -- Midcast Sets
    sets.midcast.FastRecast = set_combine(sets.precast.FC, {})
    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {
        body = "Passion Jacket"
    })

    sets.midcast['Blue Magic'] = {}

    -- Physical Spells --

    sets.midcast['Blue Magic'].Physical = {
        ammo = "Aurgelmir Orb +1",
        head = gear.af3_head,
        neck = gear.jse_neck,
        ear1 = "Crep. Earring",
        ear2 = "Telos Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Ilabrat Ring",
        ring2 = gear.tvr_ring,
        back = gear.str_wsd_jse_back,
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast['Blue Magic'].PhysicalAcc = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalStr = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalDex = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalVit = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalAgi = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalInt = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalMnd = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalChr = set_combine(sets.midcast['Blue Magic'].Physical, {})
    sets.midcast['Blue Magic'].PhysicalHP = set_combine(sets.midcast['Blue Magic'].Physical, {})

    -- Magical Spells --

    sets.midcast['Blue Magic'].Magical = {
        main = "Telopanos Saber",
        sub = "Bunzi's Rod",
        ammo = "Ghastly Tathlum +1",
        head = gear.af3_head,
        neck = "Sibyl Scarf",
        ear1 = "Regal Earring",
        ear2 = "Friomisi Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = "Metamor. Ring +1",
        ring2 = "Shiva Ring +1",
        back = gear.nuke_jse_back,
        waist = "Orpheus's Sash",
        legs = gear.af2_legs,
        feet = gear.af3_feet
    }


    sets.midcast['Blue Magic'].MagicalMnd = set_combine(sets.midcast['Blue Magic'].Magical,
        { ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" } })
    sets.midcast['Blue Magic'].MagicalChr = set_combine(sets.midcast['Blue Magic'].Magical, {})
    sets.midcast['Blue Magic'].MagicalVit = set_combine(sets.midcast['Blue Magic'].Magical, {})
    sets.midcast['Blue Magic'].MagicalDex = set_combine(sets.midcast['Blue Magic'].Magical, {})
    sets.midcast['Blue Magic'].MagicalAgi = set_combine(sets.midcast['Blue Magic'].Magical, {})

    sets.midcast['Blue Magic'].MagicAccuracy = {
        main = "Tizona",
        sub = "Telopanos Saber",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Mirage Stole +2",
        ear1 = "Regal Earring",
        ear2 = "Crep. Earring",
        body = gear.af3_body,
        hands = gear.af3_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast['Blue Magic'].Magical.FullMacc = sets.midcast['Blue Magic'].MagicAccuracy

    sets.midcast['Enfeebling Magic'] = {
        main = "Tizona",
        sub = "Sakpata's Sword",
        ammo = "Pemphredo Tathlum",
        head = gear.af3_head,
        neck = "Null Loop",
        ear1 = "Regal Earring",
        ear2 = "Crep. Earring",
        body = gear.af3_body,
        hands = "Regal Cuffs",
        ring1 = "Metamor. Ring +1",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = gear.af3_legs,
        feet = gear.af3_feet
    }

    sets.midcast['Dark Magic'] = set_combine(sets.midcast['Enfeebling Magic'], {})
    sets.midcast['Absorb-TP'] = set_combine(sets.midcast['Dark Magic'], {})
    sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {})

    sets.midcast['Enhancing Magic'] = {
        main = "Pukulatmuj +1",
        sub = "Sakpata's Sword",
        head = gear.carmine_mask_d,
        neck = "Hoxne Torque",
        ear1 = "Andoaa Earring",
        ear2 = "Mimir Earring",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        --back = "Perimede Cape",
        waist = "Olympus Sash",
        legs = "Shedir Seraweels"
    }

    sets.midcast['Phalanx'] = set_combine(sets.midcast['Enhancing Magic'], {})

    sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], { head = "Amalric Coif +1" })

    sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'],
        { head = "Amalric Coif +1", hands = "Regal Cuffs", waist = "Emphatikos Rope", legs = "Shedir Seraweels" })

    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'],
        { waist = "Siegel Sash", legs = "Shedir Seraweels" })

    sets.midcast.BarElement = set_combine(sets.midcast['Enhancing Magic'], { legs = "Shedir Seraweels" })

    sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], { ring2 = "Sheltered Ring" })
    sets.midcast.Protectra = set_combine(sets.midcast['Enhancing Magic'], { ring2 = "Sheltered Ring" })
    sets.midcast.Shell = set_combine(sets.midcast['Enhancing Magic'], { ring2 = "Sheltered Ring" })
    sets.midcast.Shellra = set_combine(sets.midcast['Enhancing Magic'], { ring2 = "Sheltered Ring" })

    sets.element.Dark = { head = "Pixie Hairpin +1", --[[ring2 = "Archon Ring"]] }
    sets.element.Light = {} --ring2="Weatherspoon Ring"

    sets.midcast.Cure = {
        main = "Bunzi's Rod",
        sub = "Sakpata's Sword",
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Regal Earring",
        ear2 = "Mendi. Earring",
        body = "Vrikodara Jupon",
        hands = "Nyame Gauntlets",
        ring1 = "Naji's Loop",
        ring2 = "Menelaus's Ring",
        back = "Oretan. Cape +1",
        waist = gear.luminary_sash,
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.midcast.UnlockedCure = sets.midcast.Cure

    sets.midcast.Cursna = set_combine(sets.midcast.Cure, {
        neck = "Debilis Medallion",
        ring1 = "Haoma's Ring"
    })

    -- Physical Added Effect Spells most notably "Stun" spells --

    sets.midcast['Blue Magic'].Stun = {
        main = "Tizona",
        sub = "Sakpata's Sword",
        ammo = "Pemphredo Tathlum",
        head = "Malignance Chapeau",
        neck = "Mirage Stole +2",
        ear1 = "Regal Earring",
        ear2 = "Crep. Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Metamor. Ring +1",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.midcast['Blue Magic'].Healing = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Regal Earring",
        ear2 = "Mendi. Earring",
        body = "Vrikodara Jupon",
        hands = "Nyame Gauntlets",
        ring1 = "Naji's Loop",
        ring2 = "Menelaus's Ring",
        back = "Oretan. Cape +1",
        waist = gear.luminary_sash,
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.midcast['Blue Magic'].UnlockedHealing = set_combine(sets.midcast['Blue Magic'].Healing, {
        main = "Bunzi's Rod",
        sub = "Sakpata's Sword"
    })

    sets.midcast['Blue Magic'].SkillBasedBuff = {
        --head = gear.af2_head,
        neck = "Hoxne Torque",
        body = gear.af1_body,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Cornflower Cape",
        legs = gear.af3_legs,
        --feet = gear.af2_feet
    }

    sets.midcast['Blue Magic'].Buff = sets.midcast['Blue Magic'].SkillBasedBuff

    sets.midcast['Blue Magic']['Battery Charge'] = set_combine(sets.midcast['Blue Magic'].Buff,
        { head = "Amalric Coif +1", --[[back = "Grapevine Cape",]] waist = "Gishdubar Sash" })

    sets.midcast['Blue Magic']['Carcharian Verve'] = set_combine(sets.midcast['Blue Magic'].Buff,
        { head = "Amalric Coif +1", hands = "Regal Cuffs", --[[waist = "Emphatikos Rope",]] legs = "Shedir Seraweels" })

    -- Gear for learning spells: +skill and AF hands.
    sets.Learning = { hands = gear.af1_hands }

    -- Idle sets
    sets.idle = {
        main = "Sakpata's Sword",
        sub = "Genmei Shield",
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Alabaster Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.idle.PDT = {
        main = "Sakpata's Sword",
        sub = "Genmei Shield",
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Alabaster Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Flume Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    -- Defense sets
    sets.defense.PDT = {
        main = "Sakpata's Sword",
        sub = "Genmei Shield",
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = "Etiolation Earring",
        ear2 = "Alabaster Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Flume Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.defense.MDT = {
        main = "Sakpata's Sword",
        sub = "Genmei Shield",
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Warder's Charm +1",
        ear1 = "Etiolation Earring",
        ear2 = "Alabaster Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.defense.MEVA = {
        main = "Sakpata's Sword",
        sub = "Genmei Shield",
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Warder's Charm +1",
        ear1 = "Etiolation Earring",
        ear2 = "Alabaster Earring",
        body = gear.af3_body,
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.defense.NukeLock = sets.midcast['Blue Magic'].Magical

    sets.Kiting = { ring2 = "Shneddick Ring" }
    sets.latent_refresh = { waist = "Fucho-no-Obi" }

    -- Weapons sets
    sets.weapons.Tizona = { main = "Tizona", sub = empty }
    sets.weapons.Naegling = { main = "Naegling", sub = empty }
    sets.weapons.Tizbron = { main = "Tizona", sub = gear.tp_bonus_sword }
    sets.weapons.Tiztongue = { main = "Tizona", sub = "Flametongue" }
    sets.weapons.MeleeClubs = { main = "Maxentius", sub = "Bunzi's Rod" }
    sets.weapons.Naegbron = { main = "Naegling", sub = gear.tp_bonus_sword }
    sets.weapons.Naegtongue = { main = "Naegling", sub = "Flametongue" }

    -- Engaged sets

    sets.engaged = {
        ammo = "Aurgelmir Orb +1",
        head = "Malignance Chapeau",
        neck = "Mirage Stole +2",
        ear1 = "Dedition Earring",
        ear2 = "Telos Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Sailfi Belt +1",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.engaged.AM = set_combine(sets.engaged, {
        head = "Malignance Chapeau",
        ear2 = "Telos Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        back = gear.stp_jse_back,
        waist = "Sailfi Belt +1",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    })

    sets.engaged.Acc = set_combine(sets.engaged, {
        head = "Malignance Chapeau",
        ear2 = "Telos Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
    })


    sets.engaged.Acc.AM = set_combine(sets.engaged.Acc, {
        back = gear.stp_jse_back,
    })

    sets.engaged.FullAcc = set_combine(sets.engaged.Acc, {
        ammo = "Aurgelmir Orb +1",
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Telos Earring",
        ear2 = "Crep. Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    })

    sets.engaged.FullAcc.AM = set_combine(sets.engaged.FullAcc, {
        back = gear.stp_jse_back,
    })

    sets.engaged.DT = set_combine(sets.engaged, {
        ammo = "Aurgelmir Orb +1",
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Alabaster Earring",
        ear2 = "Telos Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Murky Ring",
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Sailfi Belt +1",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    })

    sets.engaged.DT.AM = set_combine(sets.engaged.DT, {
        back = gear.stp_jse_back,
    })

    sets.engaged.Acc.DT = set_combine(sets.engaged.DT, {
        waist = "Null Belt",
    })

    sets.engaged.Acc.DT.AM = set_combine(sets.engaged.Acc.DT, {
        back = gear.stp_jse_back,
    })

    sets.engaged.FullAcc.DT = set_combine(sets.engaged.Acc.DT, {
        neck = "Null Loop",
    })

    sets.engaged.FullAcc.DT.AM = sets.engaged.FullAcc.DT

    sets.engaged.DW = set_combine(sets.engaged, {
        ear2 = "Suppanomimi",
    })

    sets.engaged.DW.AM = set_combine(sets.engaged.AM, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.Acc = set_combine(sets.engaged.Acc, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.Acc.AM = set_combine(sets.engaged.Acc.AM, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.FullAcc = set_combine(sets.engaged.FullAcc, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.FullAcc.AM = set_combine(sets.engaged.FullAcc.AM, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.DT = set_combine(sets.engaged.DT, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.DT.AM = set_combine(sets.engaged.DT.AM, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.Acc.DT = set_combine(sets.engaged.Acc.DT, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.Acc.DT.AM = set_combine(sets.engaged.Acc.DT.AM, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.FullAcc.DT = set_combine(sets.engaged.FullAcc.DT, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai",
    })
    sets.engaged.DW.FullAcc.DT.AM = sets.engaged.DW.FullAcc.DT

    sets.Self_Healing = { waist = "Gishdubar Sash" }
    sets.Self_Refresh = { head = "Amalric Coif +1", waist = "Gishdubar Sash" }
    -- Phalanx received +13: Sworn Platemail (rank 27) 4, Taeon 3 each.
    sets.Phalanx_Received = {
        body = "Sworn Platemail",
        hands = gear.taeon_phalanx_hands,
        legs = gear.taeon_phalanx_legs,
        feet = gear.taeon_phalanx_feet
    }
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    set_macro_page(1, 1)
end

autows_list = {
    ['Tizona'] = 'Expiacion',
    ['Naegling'] = 'Savage Blade',
    ['Tizbron'] = 'Expiacion',
    ['Tiztongue'] = 'Expiacion',
    ['MeleeClubs'] = 'Black Halo',
    ['Naegbron'] = 'Savage Blade',
    ['Naegtongue'] = 'Savage Blade'
}
