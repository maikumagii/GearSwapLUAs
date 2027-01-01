-- Starter sets rebuilt from OWNEDGEAR.md; job/slot flags and base stats verified
-- against Windower/Resources resources_data/items.lua and item_descriptions.lua.
-- No Totemic/Ankusa/Nukumi pieces, Artio's Mantle or Charmer's Merlin are owned yet:
-- the empty aliases below are acquisition hooks, and the substitution aliases point at owned gear.
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.HybridMode:options('Normal', 'DT', 'PetTank', 'BothDD')
    state.WeaponskillMode:options('Match', 'Normal', 'Acc')
    state.CastingMode:options('Normal')
    state.IdleMode:options('Normal', 'Refresh', 'Reraise')
    state.RestingMode:options('Normal')
    state.PhysicalDefenseMode:options('PetPDT', 'PDT')
    state.MagicalDefenseMode:options('PetMDT', 'MDT')
    state.ResistDefenseMode:options('PetMEVA', 'MEVA')
    state.Weapons:options('None', 'Ikenga', 'Dolichenus', 'Naegling', 'DualWeapons')
    state.WeaponSets:options('Default')
    weapon_sets = { Default = { 'None', 'Ikenga', 'Dolichenus', 'Naegling', 'DualWeapons' } }
    -- Ikenga's Axe is the pet weapon (Pet: TP Bonus by rank); Agwu's Axe / Pangu are future targets.
    default_weapons = 'Ikenga'
    autows_list = {
        Ikenga = 'Ruinator',
        Dolichenus = 'Decimation',
        Naegling = 'Savage Blade',
        DualWeapons = 'Decimation'
    }
    autows = 'Ruinator'

    -- Set up Jug Pet cycling and keybind Ctrl+F7
    -- INPUT PREFERRED JUG PETS HERE
    state.JugMode = M { ['description'] = 'Jug Mode', 'GenerousArthur', 'ScissorlegXerin', 'BlackbeardRandy', 'AttentiveIbuki', 'DroopyDortwin', 'WarlikePatrick', 'AcuexFamiliar' }
    send_command('bind !f7 gs c cycle JugMode')

    -- Set up Monster Correlation Modes and keybind Alt+F7
    state.CorrelationMode = M { ['description'] = 'Correlation Mode', 'Neutral', 'Favorable' }
    send_command('bind @!f7 gs c cycle CorrelationMode')

    -- Set up Pet Modes for Hybrid sets and keybind 'Windows Key'+F9
    state.PetMode = M { ['description'] = 'Pet Mode', 'Tank', 'DD' }
    send_command('bind @f9 gs c cycle PetMode')

    -- Set up Reward Modes and keybind Ctrl+Backspace
    state.RewardMode = M { ['description'] = 'Reward Mode', 'Theta', 'Zeta', 'Eta' }
    send_command('bind ^backspace gs c cycle RewardMode')

    send_command('bind @f8 gs c toggle AutoReadyMode')
    send_command('bind !` gs c ready default')

    --Example of how to change default ready moves.
    --ready_moves.default.WarlikePatrick = 'Tail Blow'

    --Ikenga_axe_bonus = 300  -- It is 300 at R25. Uncomment if you need to manually adjust because you are using below R25 or above

    -- Artifact Gear
    gear.af1_head = '' -- Totemic Helm +3: Tame.
    gear.af1_body = '' -- Totemic Jackcoat +3: Reward / Feral Howl.
    -- Relic Gear
    gear.af2_head = '' -- Ankusa Helm +3: Killer Instinct.
    gear.af2_hands = '' -- Ankusa Gloves +3: Bestial Loyalty / Call Beast.
    gear.af2_legs = '' -- Ankusa Trousers +3: Familiar.
    -- Empyrean Gear
    gear.af3_head = '' -- Nuk. Cabasset +3: Favorable correlation.
    gear.af3_body = '' -- Nukumi Gausape +3: Killer effects.
    gear.af3_hands = '' -- Nukumi Manoplas +3: Pet TP bonus.
    gear.af3_feet = '' -- Nukumi Ocreae +3: Spur.
    gear.jse_back = '' -- Artio's Mantle: Spur.

    -- Missing guide gear aliases. Each alias is named for the target and points at an owned substitute.
    gear.pet_back = "Moonlight Cape" -- Artio's Mantle (Pet: Acc+Atk / Pet: DA / Pet: DT)
    gear.reward_feet = { name = "Loyalist Sabatons", augments = { 'STR+10', 'Attack+15', 'Phys. dmg. taken -3%', 'Haste+3' } }
    --     Loyalist Sabatons: Reward+35 until Ankusa Gaiters +3 / Monster Gaiters are owned.

    select_default_macro_book()
end

-- BST gearsets
function init_gear_sets()
    sets.weapons.None = {}

    -- PRECAST SETS
    -- Job ability sets only swap the exact enhancing piece; empty aliases leave the slot alone.
    sets.precast.JA['Killer Instinct'] = { head = gear.af2_head ~= '' and gear.af2_head or nil }
    -- Mirke Wardecors (Bestial Loyalty body) is not owned.
    sets.precast.JA['Bestial Loyalty'] = { hands = gear.af2_hands ~= '' and gear.af2_hands or nil }
    sets.precast.JA['Call Beast'] = sets.precast.JA['Bestial Loyalty']
    sets.precast.JA.Familiar = { legs = gear.af2_legs ~= '' and gear.af2_legs or nil }
    sets.precast.JA.Tame = { head = gear.af1_head ~= '' and gear.af1_head or nil }
    sets.precast.JA.Spur = {
        back = gear.jse_back ~= '' and gear.jse_back or nil,
        feet = gear.af3_feet ~= '' and gear.af3_feet or nil
    }
    -- Skullrender is not owned; leave the Spur axe swaps empty so TP is not lost.
    sets.SpurAxe = {}
    sets.SpurAxesDW = {}

    sets.precast.JA['Feral Howl'] = { body = gear.af1_body ~= '' and gear.af1_body or nil }

    -- Reward: Reward+ first, then MND. No weapon swaps (Pallas's Shield would reset TP).
    sets.precast.JA.Reward = {
        head = "Nyame Helm",
        neck = "Null Loop",
        ear1 = "Ferine Earring",
        -- Upgrade: ear2 Pratik Earring ("Reward"+10), stored.
        body = gear.af1_body ~= '' and gear.af1_body or "Nyame Mail",
        hands = "Malignance Gloves",
        ring1 = "Metamor. Ring +1",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = gear.pet_back,
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = gear.reward_feet
    }
    sets.precast.JA.Reward.DW = {}

    sets.precast.JA.Reward.Theta = set_combine(sets.precast.JA.Reward, { ammo = "Pet Food Theta" })
    sets.precast.JA.Reward.Zeta = set_combine(sets.precast.JA.Reward, { ammo = "Pet Food Zeta" })
    sets.precast.JA.Reward.Eta = set_combine(sets.precast.JA.Reward, { ammo = "Pet Food Eta" })

    sets.precast.JA.Charm = {}

    -- Master DT foundation shared by casting, idle and defense.
    sets.idle = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Null Loop",
        ear1 = "Alabaster Earring",
        ear2 = "Sanare Earring",
        body = "Nyame Mail",
        hands = "Gleti's Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Moonlight Cape",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    -- CURING WALTZ
    sets.precast.Waltz = set_combine(sets.idle, {
        neck = "Unmoving Collar +1",
        body = "Gleti's Cuirass",
        legs = "Dashing Subligar"
    })

    -- HEALING WALTZ
    sets.precast.Waltz['Healing Waltz'] = {}

    -- STEPS
    sets.precast.Step = {}

    -- VIOLENT FLOURISH
    sets.precast.Flourish1 = {}
    sets.precast.Flourish1['Violent Flourish'] = {}

    sets.precast.FC = set_combine(sets.idle, {
        ammo = "Impatiens",
        neck = "Voltsurge Torque",
        ear1 = "Etiolation Earring",
        ear2 = "Loquac. Earring",
        hands = { name = "Leyline Gloves", augments = { 'Accuracy+1', 'Mag. Acc.+5', '"Mag.Atk.Bns."+5', '"Fast Cast"+1' } },
        ring1 = "Prolix Ring"
    })

    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {})

    -- MIDCAST SETS
    sets.midcast.FastRecast = set_combine(sets.precast.FC, { ammo = "Staunch Tathlum +1" })

    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {})

    sets.midcast.Cure = set_combine(sets.idle, {
        ear2 = "Mendi. Earring",
        ring1 = "Lebeche Ring"
    })

    sets.midcast.Curaga = sets.midcast.Cure

    sets.Self_Healing = { waist = "Gishdubar Sash" }
    sets.Cure_Received = { waist = "Gishdubar Sash" }
    sets.Self_Refresh = { waist = "Gishdubar Sash" }

    sets.midcast.Stoneskin = sets.midcast.FastRecast

    sets.midcast.Cursna = set_combine(sets.midcast.FastRecast, { neck = "Debilis Medallion", ring1 = "Haoma's Ring", ring2 = "Menelaus's Ring" })

    sets.midcast.Protect = set_combine(sets.midcast.FastRecast, { ring2 = "Sheltered Ring" })
    sets.midcast.Protectra = sets.midcast.Protect

    sets.midcast.Shell = set_combine(sets.midcast.FastRecast, { ring2 = "Sheltered Ring" })
    sets.midcast.Shellra = sets.midcast.Shell

    sets.midcast['Enfeebling Magic'] = sets.midcast.FastRecast

    sets.midcast['Elemental Magic'] = sets.midcast.FastRecast

    sets.midcast.Helix = sets.midcast['Elemental Magic']
    sets.midcast.Helix.Resistant = sets.midcast['Elemental Magic']

    -- WEAPONSKILLS
    -- Single-hit WSD foundation: Savage Blade, Mistral Axe.
    sets.precast.WS = {
        ammo = "Oshasha's Treatise",
        head = "Nyame Helm",
        neck = "Rep. Plat. Medal",
        ear1 = "Moonshade Earring",
        ear2 = "Thrud Earring",
        body = "Nyame Mail",
        hands = "Meg. Gloves +2",
        ring1 = "Epaminondas's Ring",
        ring2 = "Ephramad's Ring",
        back = "Null Shawl",
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS.Acc = set_combine(sets.precast.WS, { neck = "Null Loop", ear2 = "Telos Earring" })

    -- Ruinator / Decimation: 4 / 3 hits, STR, flat fTP (TP only adds accuracy).
    -- Multi-attack and the Gleti's critical/PDL set over Moonshade.
    sets.precast.WS['Ruinator'] = {
        ammo = "Coiste Bodhar",
        head = "Gleti's Mask",
        neck = "Fotia Gorget",
        ear1 = "Sherida Earring",
        ear2 = "Brutal Earring",
        body = "Gleti's Cuirass",
        hands = "Gleti's Gauntlets",
        ring1 = "Gere Ring",
        ring2 = "Ephramad's Ring",
        back = "Null Shawl",
        waist = "Fotia Belt",
        legs = "Gleti's Breeches",
        feet = "Gleti's Boots"
    }
    sets.precast.WS['Ruinator'].Acc = set_combine(sets.precast.WS['Ruinator'], { ear2 = "Telos Earring" })
    sets.precast.WS['Decimation'] = set_combine(sets.precast.WS['Ruinator'], {})
    sets.precast.WS['Decimation'].Acc = set_combine(sets.precast.WS['Ruinator'].Acc, {})

    sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Mistral Axe'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Mistral Axe'].Acc = set_combine(sets.precast.WS.Acc, {})

    -- Magical axe WS: Primal Rend (CHR) and Cloudsplitter (STR/MND).
    sets.precast.WS['Primal Rend'] = set_combine(sets.precast.WS, {
        ammo = "Ghastly Tathlum +1",
        neck = "Sibyl Scarf",
        ear2 = "Friomisi Earring",
        hands = "Nyame Gauntlets",
        ring2 = "Metamor. Ring +1",
        waist = "Orpheus's Sash"
    })
    sets.precast.WS['Cloudsplitter'] = set_combine(sets.precast.WS['Primal Rend'], {})

    -- Swap to these on Moonshade using WS if at 3000 TP
    sets.MaxTP = { ear1 = "Ishvara Earring" }
    sets.AccMaxTP = { ear1 = "Telos Earring" }

    -- PET SIC & READY MOVES
    -- Physical Ready: pet accuracy / attack. Gleti's carries most of it.
    sets.midcast.Pet.WS = {
        ammo = "Staunch Tathlum +1",
        head = "Gleti's Mask",
        neck = "Null Loop",
        ear1 = "Kyrene's Earring",
        ear2 = "Sroda Earring",
        body = "Gleti's Cuirass",
        hands = "Gleti's Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Varar Ring +1", bag = "Wardrobe 2" },
        back = gear.pet_back,
        waist = "Incarnation Sash",
        legs = "Gleti's Breeches",
        feet = "Gleti's Boots"
    }

    sets.midcast.Pet.Acc = set_combine(sets.midcast.Pet.WS, {
        ear2 = "Crep. Earring",
        ring1 = { name = "Varar Ring +1", bag = "Wardrobe" }
    })

    sets.midcast.Pet.MagicReady = set_combine(sets.midcast.Pet.WS, {
        -- Upgrade: neck Adad Amulet (pet Magic Accuracy+20, Magic Atk.+10), stored.
        ear2 = "Crep. Earring"
    })

    sets.midcast.Pet.DebuffReady = set_combine(sets.midcast.Pet.MagicReady, {
        ear1 = "Kyrene's Earring",
        ring1 = { name = "Varar Ring +1", bag = "Wardrobe" }
    })

    sets.midcast.Pet.PhysicalDebuffReady = set_combine(sets.midcast.Pet.Acc, {})

    -- Charmer's Merlin is not owned; Gleti's Breeches give the -5 Ready recast.
    sets.midcast.Pet.ReadyRecast = { legs = "Gleti's Breeches" }
    sets.midcast.Pet.ReadyRecastDW = { legs = "Gleti's Breeches" }
    sets.midcast.Pet.Neutral = {}
    sets.midcast.Pet.Favorable = { head = gear.af3_head ~= '' and gear.af3_head or nil }
    sets.midcast.Pet.TPBonus = { hands = gear.af3_hands ~= '' and gear.af3_hands or nil }

    -- RESTING
    sets.resting = {}

    sets.idle.Refresh = set_combine(sets.idle, {
        head = { name = "Jumalik Helm", augments = { 'MND+10', '"Mag.Atk.Bns."+15', 'Magic burst dmg.+10%', '"Refresh"+1' } },
        body = { name = "Jumalik Mail", augments = { 'HP+50', 'Attack+13', 'Enmity+7', '"Refresh"+1' } },
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" }
    })

    sets.idle.Reraise = set_combine(sets.idle, { head = "Twilight Helm", body = "Twilight Mail" })

    -- Pet idle: master DT with as much pet accuracy as the DT pieces allow.
    sets.idle.Pet = set_combine(sets.idle, {
        head = "Gleti's Mask",
        body = "Gleti's Cuirass",
        legs = "Gleti's Breeches",
        feet = "Gleti's Boots",
        back = gear.pet_back
    })

    -- Pet DW weapon swaps are left empty so an idle refresh never changes weapons or TP.
    sets.idle.Pet.DW = {}

    sets.idle.Pet.Engaged = set_combine(sets.idle.Pet, {
        ear2 = "Sroda Earring",
        ring2 = { name = "Varar Ring +1", bag = "Wardrobe 2" },
        waist = "Incarnation Sash"
    })

    sets.idle.Pet.Engaged.DW = {}

    -- DEFENSE SETS
    sets.defense.PDT = set_combine(sets.idle, {})

    sets.defense.PetPDT = set_combine(sets.idle.Pet, {})

    sets.defense.PetMDT = set_combine(sets.idle.Pet, { neck = "Warder's Charm +1" })

    sets.defense.PetMEVA = sets.defense.PetMDT

    sets.defense.PKiller = set_combine(sets.defense.PDT, { body = gear.af3_body ~= '' and gear.af3_body or nil })
    sets.defense.Reraise = set_combine(sets.defense.PDT, { head = "Twilight Helm", body = "Twilight Mail" })

    sets.defense.MDT = set_combine(sets.idle, {
        neck = "Warder's Charm +1",
        ring1 = "Purity Ring",
        ring2 = "Shadow Ring"
    })

    sets.defense.MKiller = set_combine(sets.defense.MDT, { body = gear.af3_body ~= '' and gear.af3_body or nil })

    sets.defense.MEVA = set_combine(sets.defense.MDT, { back = "Null Shawl" })

    sets.Kiting = { ring2 = "Shneddick Ring" }
    sets.DayIdle = {}
    sets.NightIdle = {}

    -- MELEE (SINGLE-WIELD) SETS
    -- Sel looks up engaged[DW][OffenseMode][HybridMode], so Acc variants are engaged.Acc.<Hybrid>.
    -- Hybrid default: Malignance + Gleti's Cuirass + Moonlight Ring is roughly 36% DT.
    sets.engaged = {
        ammo = "Coiste Bodhar",
        head = "Malignance Chapeau",
        neck = "Anu Torque",
        ear1 = "Sherida Earring",
        ear2 = "Telos Earring",
        body = "Gleti's Cuirass",
        hands = "Malignance Gloves",
        ring1 = "Gere Ring",
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Sailfi Belt +1",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.engaged.Acc = set_combine(sets.engaged, {
        neck = "Null Loop",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" }
    })

    -- MELEE (SINGLE-WIELD) HYBRID SETS
    sets.engaged.DT = set_combine(sets.engaged, {
        neck = "Null Loop",
        ear2 = "Alabaster Earring",
        ring1 = "Murky Ring"
    })

    sets.engaged.Acc.DT = set_combine(sets.engaged.DT, { ear1 = "Telos Earring" })

    -- MELEE (DUAL-WIELD) SETS FOR DNC AND NIN SUBJOB
    sets.engaged.DW = set_combine(sets.engaged, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai"
    })

    sets.engaged.DW.DT = set_combine(sets.engaged.DT, {
        ear1 = "Eabani Earring",
        waist = "Reiki Yotai"
    })

    sets.engaged.DW.Acc = set_combine(sets.engaged.Acc, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai"
    })

    sets.engaged.DW.Acc.DT = set_combine(sets.engaged.Acc.DT, {
        ear2 = "Eabani Earring",
        waist = "Reiki Yotai"
    })

    -- GEARSETS FOR MASTER ENGAGED (SINGLE-WIELD) & PET ENGAGED
    -- Gleti's adds pet accuracy without giving up the master's DT.
    sets.engaged.BothDD = set_combine(sets.engaged, {
        head = "Gleti's Mask",
        ear2 = "Sroda Earring",
        hands = "Gleti's Gauntlets",
        legs = "Gleti's Breeches",
        feet = "Gleti's Boots",
        waist = "Incarnation Sash"
    })
    sets.engaged.Acc.BothDD = set_combine(sets.engaged.BothDD, { neck = "Null Loop" })

    -- GEARSETS FOR MASTER ENGAGED (SINGLE-WIELD) & PET TANKING
    -- No pet DT gear is owned (Isa Belt, Empath Necklace, Artio's): keep the master safe.
    sets.engaged.PetTank = set_combine(sets.engaged.DT, {})
    sets.engaged.Acc.PetTank = set_combine(sets.engaged.Acc.DT, {})

    -- GEARSETS FOR MASTER ENGAGED (DUAL-WIELD) & PET ENGAGED
    sets.engaged.DW.BothDD = set_combine(sets.engaged.BothDD, { ear1 = "Eabani Earring", waist = "Reiki Yotai" })
    sets.engaged.DW.Acc.BothDD = set_combine(sets.engaged.Acc.BothDD, { ear1 = "Eabani Earring", waist = "Reiki Yotai" })

    -- GEARSETS FOR MASTER ENGAGED (DUAL-WIELD) & PET TANKING
    sets.engaged.DW.PetTank = set_combine(sets.engaged.DW.DT, {})
    sets.engaged.DW.Acc.PetTank = set_combine(sets.engaged.DW.Acc.DT, {})

    sets.buff['Killer Instinct'] = { body = gear.af3_body ~= '' and gear.af3_body or nil }
    sets.buff.Doom = { neck = "Nicander's Necklace", ring1 = "Purity Ring", waist = "Gishdubar Sash" }
    sets.buff.Sleep = {} -- Frenzy Sallet is not owned.
    -- Perfect Lucky Egg cannot be equipped by BST.
    sets.TreasureHunter = { head = "Wh. Rarab Cap +1", ring1 = "Hoxne Ring", waist = "Chaac Belt" }

    -- Weapons sets
    sets.weapons.Ikenga = { main = "Ikenga's Axe", sub = "Sacro Bulwark" }
    -- Dolichenus: Decimation damage +120% (main hand), grants Decimation without the axe quest.
    sets.weapons.Dolichenus = { main = "Dolichenus", sub = "Sacro Bulwark" }
    sets.weapons.Naegling = { main = "Naegling", sub = "Sacro Bulwark" }
    sets.weapons.DualWeapons = { main = "Dolichenus", sub = "Ikenga's Axe" }

    -------------------------------------------------------------------------------------------------------------------
    -- Complete Lvl 76-99 Jug Pet Precast List +Funguar +Courier +Amigo
    -------------------------------------------------------------------------------------------------------------------

    sets.precast.JA['Bestial Loyalty'].FunguarFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Seedbed Soil"})
    sets.precast.JA['Bestial Loyalty'].CourierCarrie = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Fish Oil Broth"})
    sets.precast.JA['Bestial Loyalty'].AmigoSabotender = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Sun Water"})
    sets.precast.JA['Bestial Loyalty'].NurseryNazuna = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="D. Herbal Broth"})
    sets.precast.JA['Bestial Loyalty'].CraftyClyvonne = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Cng. Brain Broth"})
    sets.precast.JA['Bestial Loyalty'].PrestoJulio = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="C. Grass. Broth"})
    sets.precast.JA['Bestial Loyalty'].SwiftSieghard = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Mlw. Bird Broth"})
    sets.precast.JA['Bestial Loyalty'].MailbusterCetas = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Gob. Bug Broth"})
    sets.precast.JA['Bestial Loyalty'].AudaciousAnna = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="B. Carrion Broth"})
    sets.precast.JA['Bestial Loyalty'].TurbidToloi = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Auroral Broth"})
    sets.precast.JA['Bestial Loyalty'].LuckyLulush = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="L. Carrot Broth"})
    sets.precast.JA['Bestial Loyalty'].DipperYuly = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Wool Grease"})
    sets.precast.JA['Bestial Loyalty'].FlowerpotMerle = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Vermihumus"})
    sets.precast.JA['Bestial Loyalty'].DapperMac = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Briny Broth"})
    sets.precast.JA['Bestial Loyalty'].DiscreetLouise = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Deepbed Soil"})
    sets.precast.JA['Bestial Loyalty'].FatsoFargann = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="C. Plasma Broth"})
    sets.precast.JA['Bestial Loyalty'].FaithfulFalcorr = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Lucky Broth"})
    sets.precast.JA['Bestial Loyalty'].BugeyedBroncha = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Svg. Mole Broth"})
    sets.precast.JA['Bestial Loyalty'].BloodclawShasra = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Rzr. Brain Broth"})
    sets.precast.JA['Bestial Loyalty'].GorefangHobs = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="B. Carrion Broth"})
    sets.precast.JA['Bestial Loyalty'].GooeyGerard = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Cl. Wheat Broth"})
    sets.precast.JA['Bestial Loyalty'].CrudeRaphie = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Shadowy Broth"})

    -------------------------------------------------------------------------------------------------------------------
    -- Complete iLvl Jug Pet Precast List
    -------------------------------------------------------------------------------------------------------------------

    sets.precast.JA['Bestial Loyalty'].DroopyDortwin = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Swirling Broth"})
    sets.precast.JA['Bestial Loyalty'].PonderingPeter = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Vis. Broth"})
    sets.precast.JA['Bestial Loyalty'].SunburstMalfik = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Shimmering Broth"})
    sets.precast.JA['Bestial Loyalty'].AgedAngus = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Ferm. Broth"})
    sets.precast.JA['Bestial Loyalty'].WarlikePatrick = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Livid Broth"})
    sets.precast.JA['Bestial Loyalty'].ScissorlegXerin = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Spicy Broth"})
    sets.precast.JA['Bestial Loyalty'].BouncingBertha = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Bubbly Broth"})
    sets.precast.JA['Bestial Loyalty'].RhymingShizuna = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Lyrical Broth"})
    sets.precast.JA['Bestial Loyalty'].AttentiveIbuki = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Salubrious Broth"})
    sets.precast.JA['Bestial Loyalty'].SwoopingZhivago = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Windy Greens"})
    sets.precast.JA['Bestial Loyalty'].AmiableRoche = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Airy Broth"})
    sets.precast.JA['Bestial Loyalty'].HeraldHenry = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Trans. Broth"})
    sets.precast.JA['Bestial Loyalty'].BrainyWaluis = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Crumbly Soil"})
    sets.precast.JA['Bestial Loyalty'].HeadbreakerKen = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Blackwater Broth"})
    sets.precast.JA['Bestial Loyalty'].SuspiciousAlice = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Furious Broth"})
    sets.precast.JA['Bestial Loyalty'].AnklebiterJedd = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Crackling Broth"})
    sets.precast.JA['Bestial Loyalty'].FleetReinhard = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Rapid Broth"})
    sets.precast.JA['Bestial Loyalty'].CursedAnnabelle = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Creepy Broth"})
    sets.precast.JA['Bestial Loyalty'].SurgingStorm = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Insipid Broth"})
    sets.precast.JA['Bestial Loyalty'].SubmergedIyo = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Deepwater Broth"})
    sets.precast.JA['Bestial Loyalty'].RedolentCandi = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Electrified Broth"})
    sets.precast.JA['Bestial Loyalty'].AlluringHoney = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Bug-Ridden Broth"})
    sets.precast.JA['Bestial Loyalty'].CaringKiyomaro = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Fizzy Broth"})
    sets.precast.JA['Bestial Loyalty'].VivaciousVickie = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Tant. Broth"})
    sets.precast.JA['Bestial Loyalty'].HurlerPercival = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Pale Sap"})
    sets.precast.JA['Bestial Loyalty'].BlackbeardRandy = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Meaty Broth"})
    sets.precast.JA['Bestial Loyalty'].GenerousArthur = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Dire Broth"})
    sets.precast.JA['Bestial Loyalty'].ThreestarLynn = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Muddy Broth"})
    sets.precast.JA['Bestial Loyalty'].MosquitoFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Wetlands Broth"})
    sets.precast.JA['Bestial Loyalty']['Left-HandedYoko'] = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Heavenly Broth"})
    sets.precast.JA['Bestial Loyalty'].BraveHeroGlenn = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Wispy Broth"})
    sets.precast.JA['Bestial Loyalty'].SharpwitHermes = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Saline Broth"})
    sets.precast.JA['Bestial Loyalty'].ColibriFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Sugary Broth"})
    sets.precast.JA['Bestial Loyalty'].ChoralLeera = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Glazed Broth"})
    sets.precast.JA['Bestial Loyalty'].SpiderFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Sticky Webbing"})
    sets.precast.JA['Bestial Loyalty'].GussyHachirobe = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Slimy Webbing"})
    sets.precast.JA['Bestial Loyalty'].AcuexFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Poisonous Broth"})
    sets.precast.JA['Bestial Loyalty'].FluffyBredo = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Venomous Broth"})
    sets.precast.JA['Bestial Loyalty'].WeevilFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Pristine Sap"})
    sets.precast.JA['Bestial Loyalty'].StalwartAngelina = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="T. Pristine Sap"})
    sets.precast.JA['Bestial Loyalty'].SweetCaroline = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Aged Humus"})
    sets.precast.JA['Bestial Loyalty']['P.CrabFamiliar'] = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Rancid Broth"})
    sets.precast.JA['Bestial Loyalty'].JovialEdwin = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Pungent Broth"})
    sets.precast.JA['Bestial Loyalty']['Y.BeetleFamiliar'] = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Zestful Sap"})
    sets.precast.JA['Bestial Loyalty'].EnergizedSefina = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Gassy Sap"})
    sets.precast.JA['Bestial Loyalty'].LynxFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Frizzante Broth"})
    sets.precast.JA['Bestial Loyalty'].VivaciousGaston = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Spumante Broth"})
    sets.precast.JA['Bestial Loyalty']['Hip.Familiar'] = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Turpid Broth"})
    sets.precast.JA['Bestial Loyalty'].DaringRoland = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Feculent Broth"})
    sets.precast.JA['Bestial Loyalty'].SlimeFamiliar = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Decaying Broth"})
    sets.precast.JA['Bestial Loyalty'].SultryPatrice = set_combine(sets.precast.JA['Bestial Loyalty'], {ammo="Putrescent Broth"})
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'DNC' then
		set_macro_page(6, 16)
	elseif player.sub_job == 'NIN' then
		set_macro_page(4, 16)
	elseif player.sub_job == 'THF' then
		set_macro_page(6, 16)
	elseif player.sub_job == 'RUN' then
		set_macro_page(6, 16)
	else
		set_macro_page(6, 16)
	end
end
