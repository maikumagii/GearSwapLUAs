-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.RangedMode:options('Normal', 'Acc')
    state.WeaponskillMode:options('Match', 'Acc', 'Proc', 'HighBuff', 'HighBuffAcc')
    state.CastingMode:options('Normal', 'Fodder', 'Proc')
    state.IdleMode:options('Normal', 'PDT', 'Refresh')
    state.HybridMode:options('Normal', 'DT', 'AminonMNK')
    state.Weapons:options('Default', 'Ranged', 'Savage', 'DualWeapons',
        'DualSavageWeapons', 'DualLeadenRanged', 'DualLeadenMelee', 'DualAeolian')
    state.WeaponSets:options('Default', 'Dual')
    weapon_sets = {
        ['Default'] = { 'Default', 'Ranged', 'Savage' },
        ['Dual'] = { 'DualWeapons', 'DualSavageWeapons', 'DualLeadenRanged', 'DualLeadenMelee', 'DualAeolian' },
    }
    default_weapons = 'Default'
    default_dual_weapons = 'DualWeapons'
    autows_list = {
        ['Default'] = 'Savage Blade',
        ['Savage'] = 'Savage Blade',
        ['Ranged'] = 'Last Stand',
        ['DualWeapons'] = 'Savage Blade',
        ['DualSavageWeapons'] = 'Savage Blade',
        ['DualLeadenRanged'] = 'Leaden Salute',
        ['DualLeadenMelee'] = 'Leaden Salute',
        ['DualAeolian'] = 'Aeolian Edge',
    }

    state.CompensatorMode:options('Always', '300', '1000', 'Never')

    gear.RAbullet = "Chrono Bullet"
    gear.WSbullet = "Chrono Bullet"
    gear.MAbullet = "Living Bullet" --For MAB WS, do not put single-use bullets here.
    gear.QDbullet = "Living Bullet"
    options.ammo_warning_limit = 15
    --Ikenga_vest_bonus = 190  -- It is 190 at R20. Uncomment if you need to manually adjust because you are using below R20

    -- Ambuscade Capes
    gear.tp_ranger_jse_back = { name = "Camulus's Mantle", augments = { 'AGI+19', 'Rng.Acc.+20 Rng.Atk.+20', --[['Rng.Acc.+10',]] '"Store TP"+10', 'Phys. dmg. taken -10%' } }
    gear.snapshot_jse_back = { name = "Camulus's Mantle", augments = { '"Snapshot"+10', } }
    gear.tp_snapshot_jse_back = gear.snapshot_jse_back
    gear.tp_jse_back = { name = "Camulus's Mantle", augments = { 'DEX+20', 'Accuracy+20 Attack+20', 'DEX+1', '"Dbl.Atk."+10', 'Phys. dmg. taken-10%', } }
    --gear.tp_jse_back = { name = "Camulus's Mantle", augments = { 'DEX+20', 'Accuracy+20 Attack+20', 'Accuracy+10', '"Store TP"+10', } }
    gear.magic_wsd_jse_back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Mag. Acc+20 /Mag. Dmg.+20', 'AGI+10', 'Weapon skill damage +10%' } }
    gear.ranger_wsd_jse_back = gear.magic_wsd_jse_back
    --gear.ranger_wsd_jse_back = { name = "Camulus's Mantle", augments = { 'AGI+20', 'Rng.Acc.+20 Rng.Atk.+20', 'AGI+10', 'Weapon skill damage +10%', } }
    gear.str_wsd_jse_back = { name = "Camulus's Mantle", augments = { 'STR+20', 'Accuracy+20 Attack+20', 'STR+10', 'Weapon skill damage +10%', 'Phys. dmg. taken -10%' } }
    gear.carmine_mask_d = { name = "Carmine Mask +1", augments = { 'Accuracy+20', 'Mag. Acc.+12', '"Fast Cast"+4' } }

    -- JSE Weapon/Neck/Earring
    gear.jse_main_roll = { name = "Rostam", augments = { 'Path:C' } }
    gear.jse_main_ma = { name = "Rostam", augments = { 'Path:B' } }
    gear.jse_main_stp = { name = "Lanun Knife", augments = { 'Path:A' } }
    gear.jse_neck = "Comm. Charm +2"
    gear.jse_ear2 = "Chas. Earring +2"

    -- Artifact Gear
    --gear.af1_head = ""
    gear.af1_body = "Laksa. Frac +4"
    --gear.af1_hands = ""
    --gear.af1_legs = ""
    --gear.af1_feet = ""

    -- Relic Gear
    gear.af2_head = "Lanun Tricorne +4"
    gear.af2_body = "Lanun Frac +4"
    gear.af2_hands = "Lanun Gants +4"
    gear.af2_legs = "" -- "Lanun Trews +1"
    gear.af2_feet = "Lanun Bottes +4"

    -- Empy Gear
    gear.af3_head = "" --"Chass. Tricorne +1"
    gear.af3_body = "Chasseur's Frac +2"
    gear.af3_hands = "Chasseur's Gants +3"
    gear.af3_legs = "" --"Chas. Culottes +1"
    gear.af3_feet = "" --"Chass. Bottes +1"

    gear.yemaya_belt = "Yemaya Belt"
    gear.regal_ring = "Crepuscular Ring"
    gear.null_masque = "Nyame Helm"
    gear.genmei_earring = "Ethereal Earring"
    gear.iskur_gorget = "Null Loop"


    -- Additional local binds
    send_command('bind ^` gs c cycle ElementalMode')
    send_command('bind !` gs c elemental quickdraw')

    send_command('bind ^backspace input /ja "Double-up" <me>')
    send_command('bind @backspace input /ja "Snake Eye" <me>')
    send_command('bind !backspace input /ja "Fold" <me>')
    send_command('bind ^@!backspace input /ja "Crooked Cards" <me>')

    send_command('bind ^\\\\ input /ja "Random Deal" <me>')
    send_command('bind !\\\\ input /ja "Bolter\'s Roll" <me>')
    send_command('bind ^@!\\\\ gs c toggle LuzafRing')
    send_command('bind @!^f9 gs c toggle RngHelper')

    send_command('bind @pause roller roll')

    select_default_macro_book()
end

-- Define sets and vars used by this job file.
function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------

    -- Precast Sets

    -- Precast sets to enhance JAs

    sets.precast.JA['Triple Shot'] = { body = gear.af3_body }
    sets.precast.JA['Snake Eye'] = {} --legs="Lanun Trews +3" (+1 is fine)
    sets.precast.JA['Wild Card'] = { feet = gear.af2_feet }
    sets.precast.JA['Random Deal'] = { body = gear.af2_body }
    sets.precast.JA['Double Up'] = {}
    sets.precast.FoldDoubleBust = { hands = gear.af2_hands }

    local roll_neck = item_available("Regal Necklace") and "Regal Necklace" or gear.jse_neck

    sets.precast.CorsairRoll = {
        main = gear.jse_main_roll,
        range = "Compensator",
        head = gear.af2_head,
        neck = roll_neck,
        hands = gear.af3_hands,
        back = gear.ranger_wsd_jse_back
    }

    sets.precast.LuzafRing = { ring2 = "Luzaf's Ring" }

    sets.precast.CorsairRoll["Caster's Roll"] = set_combine(sets.precast.CorsairRoll, {})  --legs="Chas. Culottes +3"
    sets.precast.CorsairRoll["Courser's Roll"] = set_combine(sets.precast.CorsairRoll, {}) --feet="Chass. Bottes +3"
    sets.precast.CorsairRoll["Blitzer's Roll"] = set_combine(sets.precast.CorsairRoll, {}) --head="Chass. Tricorne +3"
    sets.precast.CorsairRoll["Tactician's Roll"] = set_combine(sets.precast.CorsairRoll, { body = gear.af3_body })
    sets.precast.CorsairRoll["Allies' Roll"] = set_combine(sets.precast.CorsairRoll, { hands = gear.af3_hands })
    sets.precast.CorsairRoll["Bolter's Roll"] = set_combine(sets.precast.CorsairRoll, {})
    local roll_recast_gear = {}

    if item_available("Desultor Tassets") then
        roll_recast_gear.legs = "Desultor Tassets"
    end

    if item_available("Gunslinger's Cape") then
        roll_recast_gear.back = "Gunslinger's Cape"
    end

    sets.precast.CorsairRoll.Recast = set_combine(sets.precast.CorsairRoll, roll_recast_gear)
    sets.precast.CorsairRoll.Weak = roll_recast_gear

    --Standard TP Generating Shot
    sets.precast.CorsairShot = {
        ammo = gear.QDbullet,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Friomisi Earring",
        --ear2 = "Crematio Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Crepuscular Ring",
        ring2 = "Dingir Ring",
        back = gear.ranger_wsd_jse_back,
        waist = "Eschan Stone",
        legs = "Malignance Tights",
        feet = gear.af2_feet
    }

    --Damage shot for use with CastingMode: Fodder
    sets.precast.CorsairShot.Damage = {
        ammo = gear.QDbullet,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Friomisi Earring",
        --ear2 = "Crematio Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Crepuscular Ring",
        ring2 = "Dingir Ring",
        back = gear.ranger_wsd_jse_back,
        waist = "Eschan Stone",
        legs = "Malignance Tights",
        feet = gear.af2_feet
    }

    --Macc Shot for Sleep/Dispel
    sets.precast.CorsairShot['Light Shot'] = {
        ammo = gear.QDbullet,
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Metamor. Ring +1",
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.precast.CorsairShot['Dark Shot'] = set_combine(sets.precast.CorsairShot['Light Shot'], {})

    sets.precast.Step = {
        ammo = gear.QDbullet,
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.precast.JA['Violent Flourish'] = {
        ammo = gear.QDbullet,
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Metamor. Ring +1",
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    -- Waltz set (chr and vit)
    sets.precast.Waltz = {
        body = "Passion Jacket",
        legs = "Dashing Subligar"
    }
    sets.precast.Waltz['Healing Waltz'] = {}

    -- Fast cast sets for spells

    sets.precast.FC = { head = gear.carmine_mask_d, ear1 = "Enchntr. Earring +1" }
    sets.precast.FC['Absorb-TP'] = set_combine(sets.precast.FC, {})

    sets.precast.FC.Cure = set_combine(sets.precast.FC, { ear2 = "Mendi. Earring" })

    -- Preshot: cap Snapshot at 70 (including 10 from job gifts), then add Rapid Shot.
    -- Sel picks Flurry (+15) or Flurry2 (+30) from the last Flurry spell that landed.
    -- NEED marks unowned upgrades, in priority order:
    --   1. Chass. Tricorne +3: all sets, Rapid Shot +18 (+2 has 16, +1 has 14)
    --   2. Carmine Fin. Ga. +1: all sets, Rapid Shot +11, Snapshot +8
    --   3. Impulse Belt: no Flurry only, Snapshot +3; use only with the Carmine gloves
    --   4. Pursuer's Gaiters (Path D): Flurry II only, Rapid Shot
    -- Guide sets: ffxiah.com/item-sets/356857 (none), 356858 (Flurry I), 356859 (Flurry II)

    -- No Flurry: 74 Snapshot
    sets.precast.RA = {
        ammo = gear.RAbullet,
        head = gear.carmine_mask_d, -- NEED: Chass. Tricorne +3
        neck = gear.jse_neck,
        body = "Oshosi Vest +1",
        hands = gear.af2_hands, -- NEED: Carmine Fin. Ga. +1
        ring1 = "Crepuscular Ring",
        back = gear.snapshot_jse_back,
        waist = "Yemaya Belt", -- NEED: Impulse Belt (with Carmine gloves)
        legs = "Adhemar Kecks +1",
        feet = "Meg. Jam. +2"
    }

    -- Flurry I: 75 Snapshot, so use Laksamana's Rapid Shot over the vest.
    sets.precast.RA.Flurry = set_combine(sets.precast.RA, {
        -- head NEED: Chass. Tricorne +3
        body = gear.af1_body,
        -- hands NEED: Carmine Fin. Ga. +1
        waist = "Yemaya Belt"
    })

    -- Flurry II: 90 Snapshot
    sets.precast.RA.Flurry2 = set_combine(sets.precast.RA, {
        -- head NEED: Chass. Tricorne +3
        body = gear.af1_body,
        -- hands NEED: Carmine Fin. Ga. +1
        waist = "Yemaya Belt",
        -- feet NEED: Pursuer's Gaiters (Path D)
    })


    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {
        head = "Nyame Helm",
        neck = "Fotia Gorget",
        ear1 = "Moonshade Earring",
        ear2 = "Telos Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = gear.regal_ring,
        ring2 = gear.tvr_ring,
        back = gear.str_wsd_jse_back,
        waist = "Fotia Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }


    sets.precast.WS.Acc = {
        head = "Nyame Helm",
        neck = "Null Loop",
        ear1 = "Moonshade Earring",
        ear2 = "Telos Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = gear.regal_ring,
        ring2 = gear.tvr_ring,
        back = gear.str_wsd_jse_back,
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS.Proc = {
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = gear.jse_ear2,
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.precast.WS['Savage Blade'] = {
        head = "Nyame Helm",
        neck = "Rep. Plat. Medal",
        ear1 = "Ishvara Earring",
        ear2 = "Moonshade Earring",
        body = "Nyame Mail",
        hands = gear.af3_hands,
        ring1 = "Sroda Ring",
        ring2 = "Epaminondas's Ring",
        back = gear.str_wsd_jse_back,
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS['Savage Blade'], {
        neck = "Null Loop",
        ear1 = "Telos Earring",
        ring1 = gear.regal_ring,
        ring2 = "Ilabrat Ring",
        waist = "Null Belt"
    })

    sets.precast.WS['Aeolian Edge'] = {
        head = "Nyame Helm",
        neck = "Sibyl Scarf",
        ear1 = "Friomisi Earring",
        ear2 = "Moonshade Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Dingir Ring",
        back = gear.magic_wsd_jse_back,
        waist = "Orpheus's Sash",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets" -- Chass. Bottes +1
    }

    sets.precast.WS['Leaden Salute'] = {
        ammo = gear.MAbullet,
        head = "Pixie Hairpin +1",
        neck = gear.jse_neck,
        ear1 = "Friomisi Earring",
        ear2 = "Moonshade Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Archon Ring",
        ring2 = "Dingir Ring",
        back = gear.magic_wsd_jse_back,
        waist = "Eschan Stone",
        legs = "Nyame Flanchard",
        feet = gear.af2_feet
    }

    sets.precast.WS['Leaden Salute'].Acc = set_combine(sets.precast.WS['Leaden Salute'], {
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = gear.jse_ear2,
        ring1 = "Metamor. Ring +1",
        waist = "Null Belt"
    })

    sets.precast.WS['Last Stand'] = {
        ammo = gear.RAbullet,
        head = gear.af2_head,
        neck = "Fotia Gorget",
        ear1 = "Ishvara Earring",
        ear2 = "Moonshade Earring",
        body = "Ikenga's Vest",
        hands = gear.af3_hands,
        ring1 = "Dingir Ring",
        ring2 = "Epaminondas's Ring",
        back = gear.ranger_wsd_jse_back,
        waist = "Fotia Belt",
        legs = "Nyame Flanchard",
        feet = gear.af2_feet
    }

    sets.precast.WS['Last Stand'].Acc = set_combine(sets.precast.WS['Last Stand'], {
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ring1 = gear.regal_ring,
        ring2 = "Ilabrat Ring",
        waist = "Null Belt"
    })

    sets.precast.WS['Wildfire'] = {
        ammo = gear.MAbullet,
        head = "Nyame Helm",
        neck = gear.jse_neck,
        ear1 = "Friomisi Earring",
        ear2 = "Moonshade Earring",
        body = gear.af2_body,
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Dingir Ring",
        back = gear.magic_wsd_jse_back,
        waist = "Eschan Stone",
        legs = "Nyame Flanchard",
        feet = gear.af2_feet
    }

    sets.precast.WS['Wildfire'].Acc = set_combine(sets.precast.WS['Wildfire'], {
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = gear.jse_ear2,
        ring1 = "Metamor. Ring +1",
        waist = "Null Belt"
    })

    sets.precast.WS['Hot Shot'] = {
        ammo = gear.MAbullet,
        head = "Nyame Helm",
        neck = "Fotia Gorget",
        ear1 = "Friomisi Earring",
        ear2 = "Moonshade Earring",
        body = gear.af1_body,
        hands = gear.af3_hands,
        ring1 = "Dingir Ring",
        ring2 = "Epaminondas's Ring",
        back = gear.ranger_wsd_jse_back,
        waist = "Fotia Belt", -- Orpheus's Sash is applied dynamically when in range by the elemental WS helper.
        legs = "Nyame Flanchard",
        feet = gear.af2_feet
    }

    sets.precast.WS['Hot Shot'].Acc = set_combine(sets.precast.WS['Hot Shot'], {
        head = "Malignance Chapeau",
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ear2 = gear.jse_ear2,
        ring1 = "Metamor. Ring +1",
        ring2 = "Ilabrat Ring",
        waist = "Null Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    })

    -- HighBuff: attack-capped physical WS; preserve WS stats, WSD and TP bonus.
    sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
        neck = "Rep. Plat. Medal",
        waist = "Sailfi Belt +1",
    })
    sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ring1 = gear.regal_ring,
        waist = "Null Belt",
    })
    sets.precast.WS['Savage Blade'].HighBuff = set_combine(sets.precast.WS['Savage Blade'], {
        ammo = "Crepuscular Pebble",
        ring2 = "Ephramad's Ring",
        ring1 = "Sroda Ring",
        neck = "Rep. Plat. Medal",
    })
    sets.precast.WS['Savage Blade'].HighBuffAcc = set_combine(sets.precast.WS['Savage Blade'].HighBuff, {
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ring1 = gear.regal_ring,
        waist = "Null Belt",
    })
    -- Keep Last Stand's bullet and fTP bonuses; replace WSD ring with owned PDL.
    sets.precast.WS['Last Stand'].HighBuff = set_combine(sets.precast.WS['Last Stand'], {
        ring2 = "Ephramad's Ring",
    })
    sets.precast.WS['Last Stand'].HighBuffAcc = set_combine(sets.precast.WS['Last Stand'].HighBuff, {
        neck = "Null Loop",
        ear1 = "Crep. Earring",
        ring1 = gear.regal_ring,
        waist = "Null Belt",
    })
    -- Magical/hybrid damage and debuff landing retain their dedicated gear.
    sets.precast.WS['Aeolian Edge'].HighBuff = set_combine(sets.precast.WS['Aeolian Edge'], {})
    sets.precast.WS['Aeolian Edge'].HighBuffAcc = set_combine(sets.precast.WS['Aeolian Edge'], {})
    sets.precast.WS['Leaden Salute'].HighBuff = set_combine(sets.precast.WS['Leaden Salute'], {})
    sets.precast.WS['Leaden Salute'].HighBuffAcc = set_combine(sets.precast.WS['Leaden Salute'].Acc, {})
    sets.precast.WS['Wildfire'].HighBuff = set_combine(sets.precast.WS['Wildfire'], {})
    sets.precast.WS['Wildfire'].HighBuffAcc = set_combine(sets.precast.WS['Wildfire'].Acc, {})
    sets.precast.WS['Hot Shot'].HighBuff = set_combine(sets.precast.WS['Hot Shot'], {})
    sets.precast.WS['Hot Shot'].HighBuffAcc = set_combine(sets.precast.WS['Hot Shot'].Acc, {})

    -- AminonMNK (Aminon with the MNK strat): used for every WS while HybridMode is AminonMNK, whatever the WeaponskillMode.
    -- Subtle Blow 25: Chirich Ring +1 x2 (20), Digni. Earring (5). Keep all three to stay at 21 or more.
    sets.precast.WS.AminonMNK = set_combine(sets.precast.WS.HighBuffAcc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Savage Blade'].AminonMNK = set_combine(sets.precast.WS['Savage Blade'].HighBuffAcc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Aeolian Edge'].AminonMNK = set_combine(sets.precast.WS['Aeolian Edge'].HighBuffAcc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Leaden Salute'].AminonMNK = set_combine(sets.precast.WS['Leaden Salute'].HighBuffAcc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Last Stand'].AminonMNK = set_combine(sets.precast.WS['Last Stand'].HighBuffAcc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Wildfire'].AminonMNK = set_combine(sets.precast.WS['Wildfire'].HighBuffAcc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.precast.WS['Hot Shot'].AminonMNK = set_combine(sets.precast.WS['Hot Shot'].HighBuffAcc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })

    -- Swap to these on Moonshade using WS if at 3000 TP
    sets.MaxTP = {}
    sets.AccMaxTP = {}

    -- Midcast Sets
    sets.midcast.FastRecast = {}

    -- Specific spells

    sets.midcast.Cure = {}
    sets.midcast['Dark Magic'] = set_combine(sets.precast.CorsairShot['Light Shot'], {
        ammo = "Pemphredo Tathlum",
    })
    sets.midcast['Absorb-TP'] = set_combine(sets.midcast['Dark Magic'], {
        head = gear.carmine_mask_d
    })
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

    sets.Self_Healing = { waist = "Gishdubar Sash" }
    sets.Cure_Received = { waist = "Gishdubar Sash" }
    sets.Self_Refresh = { waist = "Gishdubar Sash" }

    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {
        body = "Passion Jacket"
    })

    -- Ranged gear
    sets.midcast.RA = { --ADD
        ammo = gear.RAbullet,
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
        ear1 = "Crep. Earring",
        ear2 = "Telos Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = "Crepuscular Ring",
        ring2 = "Ilabrat Ring",
        back = gear.tp_ranger_jse_back,
        waist = "Yemaya Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.midcast.RA.Acc = {
        ammo = gear.RAbullet,
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
        ear1 = "Crep. Earring",
        ear2 = "Telos Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = gear.regal_ring,
        ring2 = "Ilabrat Ring",
        back = gear.tp_ranger_jse_back,
        waist = "Yemaya Belt",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    -- AminonMNK: goes on over whichever ranged set is in use. Subtle Blow 25, same pieces as the TP set.
    sets.midcast.RA.AminonMNK = {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    }

    sets.buff['Triple Shot'] = {
        --head = "Oshosi Mask +1",
        body = gear.af3_body,
        hands = gear.af2_hands,
        --legs = "Osh. Trousers +1",
        --feet = "Osh. Leggings +1"
    }

    sets.buff['Triple Shot'].Acc = {
        body = gear.af3_body
    }

    -- Sets to return to when not performing an action.

    sets.DayIdle = {}
    sets.NightIdle = {}

    sets.buff.Doom = set_combine(sets.buff.Doom, {})

    -- Resting sets
    sets.resting = {}

    -- Idle sets
    sets.idle = {
        ammo = gear.RAbullet,
        head = gear.null_masque,
        neck = "Loricate Torque +1",
        ear1 = gear.genmei_earring,
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = "Shneddick Ring",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }


    sets.idle.PDT = {
        ammo = gear.RAbullet,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = gear.genmei_earring,
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = "Shneddick Ring",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.idle.Refresh = {
        ammo = gear.RAbullet,
        head = gear.null_masque,
        neck = "Loricate Torque +1",
        ear1 = gear.genmei_earring,
        ear2 = "Ethereal Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    -- Defense sets
    sets.defense.PDT = {
        ammo = gear.RAbullet,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = gear.genmei_earring,
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = "Shneddick Ring",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.defense.MDT = {
        ammo = gear.RAbullet,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = gear.genmei_earring,
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = "Shneddick Ring",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.defense.MEVA = {
        ammo = gear.RAbullet,
        head = "Nyame Helm",
        neck = "Loricate Torque +1",
        ear1 = gear.genmei_earring,
        ear2 = "Sanare Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = "Shneddick Ring",
        back = "Null Shawl",
        waist = "Null Belt",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }

    sets.Kiting = { ring2 = "Shneddick Ring" }
    sets.TreasureHunter = set_combine(sets.TreasureHunter, {})

    -- Weapons sets
    sets.weapons.Default = { main = "Naegling", sub = "Nusku Shield", range = "Fomalhaut" }
    sets.weapons.DualWeapons = { main = "Naegling", sub = "Gleti's Knife", range = "Fomalhaut" }
    sets.weapons.Ranged = { main = gear.jse_main_stp, sub = "Nusku Shield", range = "Fomalhaut" }
    sets.weapons.Savage = { main = "Naegling", sub = "Nusku Shield", range = gear.tp_bonus_gun }
    sets.weapons.DualSavageWeapons = { main = "Naegling", sub = "Gleti's Knife", range = gear.tp_bonus_gun }
    sets.weapons.DualLeadenRanged = { main = gear.jse_main_stp, sub = "Telopanos Saber", range = "Death Penalty" }
    sets.weapons.DualLeadenMelee = { main = gear.jse_main_ma, sub = "Telopanos Saber", range = "Death Penalty" }
    sets.weapons.DualAeolian = { main = gear.jse_main_ma, sub = "Telopanos Saber", range = gear.tp_bonus_gun }

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion

    -- Normal melee group
    sets.engaged = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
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

    sets.engaged.Acc = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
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

    sets.engaged.DT = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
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

    sets.engaged.Acc.DT = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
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

    sets.engaged.DW = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
        ear1 = "Suppanomimi",
        ear2 = "Eabani Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Reiki Yotai",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.engaged.DW.Acc = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
        ear1 = "Suppanomimi",
        ear2 = "Eabani Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Reiki Yotai",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.engaged.DW.DT = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
        ear1 = "Suppanomimi",
        ear2 = "Eabani Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Reiki Yotai",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    sets.engaged.DW.Acc.DT = {
        head = "Malignance Chapeau",
        neck = gear.iskur_gorget,
        ear1 = "Suppanomimi",
        ear2 = "Eabani Earring",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Reiki Yotai",
        legs = "Malignance Tights",
        feet = "Malignance Boots"
    }

    -- AminonMNK (gs c aminon mnk): Subtle Blow 25 from Chirich Ring +1 x2 (20) and Digni. Earring (5).
    -- The two rings alone are 20, one short of the 21 wanted here.
    sets.engaged.Acc.AminonMNK = set_combine(sets.engaged.Acc, {
        ear1 = "Digni. Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe 2" }
    })
    sets.engaged.AminonMNK = sets.engaged.Acc.AminonMNK
    sets.engaged.DW.Acc.AminonMNK = set_combine(sets.engaged.DW.Acc, {
        ear2 = "Digni. Earring",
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

-- Ranged attacks have no HybridMode sets, so the Subtle Blow pieces are added here.
function user_job_post_midcast(spell, spellMap, eventArgs)
    if spell.action_type == 'Ranged Attack' and state.HybridMode.value == 'AminonMNK' then
        equip(sets.midcast.RA.AminonMNK)
    end
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    set_macro_page(1, 3)
end

function user_job_lockstyle()
    windower.chat.input('/lockstyleset 017')
end
