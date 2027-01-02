-- Starter sets rebuilt from OWNEDGEAR.md; job/slot flags and base stats verified
-- against Windower/Resources resources_data/items.lua and item_descriptions.lua.
-- RUN is for Odyssey Gaol and magic parties (Gambit / Rayke); PLD covers melee tanking.
-- Used: Erilaz Galea, Leg Guards and Greaves +3, Futhark Bandeau, Coat and Trousers +1, Futhark Boots,
-- Runeist Coat +1 and Mitons +1, the Enmity Ogma's Cape and Epeolatry.
-- The empty aliases below are acquisition hooks, and the substitution aliases point at owned gear.
-- RUN is mastered, so Sworn (Superior Level 5) and Turms +1 (Superior Level 3) are usable.
-- Sworn Platemail is Path A rank 27 (Triple Attack); the other Sworn pieces are used for defense and Fast Cast.
function character_user_job_setup()
    state.OffenseMode:options('Normal', 'Acc')
    state.HybridMode:options('Tank', 'TankMEVA', 'DTLite', 'Normal', 'Leveling')
    state.WeaponskillMode:options('Match', 'Normal', 'Acc')
    state.CastingMode:options('SIRD', 'Normal')
    state.PhysicalDefenseMode:options('PDT')
    state.MagicalDefenseMode:options('MDT')
    state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Tank', 'KiteTank', 'Normal')
    state.Weapons:options('Epeolatry', 'Lycurgos', 'Naegling', 'Loxotic', 'None')
    state.WeaponSets:options('Default')
    weapon_sets = { Default = { 'Epeolatry', 'Lycurgos', 'Naegling', 'Loxotic', 'None' } }
    -- Epeolatry is the default great sword; it is also first in the list because RUN loads with the first entry.
    default_weapons = 'Epeolatry'
    autows_list = {
        Epeolatry = 'Dimidiation',
        Lycurgos = 'Steel Cyclone',
        Naegling = 'Savage Blade',
        Loxotic = 'Judgment'
    }
    autows = 'Dimidiation'

    state.ExtraDefenseMode = M { ['description'] = 'Extra Defense Mode', 'None', 'MP' }

    -- Artifact Gear
    gear.af1_head = '' -- Runeist Bandeau +3: Regen duration. The +1 is owned but not worth its slot.
    gear.af1_body = "Runeist Coat +1" -- Vallation / Valiance duration. Goal: +4, then also the TankMEVA body.
    gear.af1_hands = "Runeist Mitons +1" -- Gambit duration, Enhancing skill +15. Goal: +3.
    gear.af1_legs = '' -- Runeist Trousers +3: Vivacious Pulse (Divine skill). The +1 is owned but not worth its slot.
    gear.af1_feet = '' -- Runeist's Boots +3: Pflug.
    -- Relic Gear
    gear.af2_head = { name = "Fu. Bandeau +3", augments = { 'Enhances "Battuta" effect' } } -- Battuta / Phalanx received +7.
    gear.af2_body = { name = "Futhark Coat +1", augments = { 'Enhances "Elemental Sforzo" effect' } } -- Liement duration +3 / Elemental Sforzo. Goal: +3.
    gear.af2_hands = '' -- Futhark Mitons +3: Swordplay.
    gear.af2_legs = { name = "Futhark Trousers +1", augments = { 'Enhances "Inspire" effect' } } -- Inspiration / Enhancing duration +20%. Goal: +3.
    gear.af2_feet = { name = "Futhark Boots", augments = { 'Enhances "Rayke" effect' } } -- Rayke duration. No upgrade needed.
    -- Empyrean Gear
    gear.af3_head = "Erilaz Galea +3" -- Vivacious Pulse / Enhancing duration +25% / Refresh potency +4 / SIRD 20.

    -- Missing guide gear aliases. Each alias is named for the target and points at an owned substitute.
    gear.enmity_jse_back = { name = "Ogma's Cape", augments = { 'HP+60', 'Eva.+20 /Mag. Eva.+20', 'Enmity+10', 'Damage taken-5%' } }
    gear.tp_jse_back = "Null Shawl"                     -- Ogma's Cape (DEX / Acc+Atk / Store TP)
    gear.ws_jse_back = "Null Shawl"                     -- Ogma's Cape (STR / Acc+Atk / WSD)
    gear.embolden_back = { name = "Evasionist's Cape", augments = { 'Enmity+1', '"Embolden"+15', '"Dbl.Atk."+3', 'Damage taken-4%' } }
    gear.tank_back = "Moonlight Cape"                   -- Ogma's Cape (HP / Eva. / Parry / DT)
    gear.emet_harness = "Passion Jacket"                -- Emet Harness +1: Enmity+10, PDT-6%
    gear.trux_earring = "Cryptic Earring"               -- Trux Earring: Enmity+5
    gear.eiwaz_ring = "Petrov Ring"                     -- Eiwaz Ring: Enmity+7

    -- Additional local binds
    send_command('bind !` gs c SubJobEnmity')
    send_command('bind @` gs c cycle RuneElement')
    send_command('bind ^` gs c RuneElement')
    send_command('bind @pause gs c toggle AutoRuneMode')
    send_command('bind ^delete input /ja "Provoke" <stnpc>')
    send_command('bind !delete input /ma "Cure IV" <stal>')
    send_command('bind @delete input /ma "Flash" <stnpc>')
    send_command('bind ^\\\\ input /ma "Protect IV" <t>')
    send_command('bind @\\\\ input /ma "Shell V" <t>')
    send_command('bind !\\\\ input /ma "Crusade" <me>')
    send_command('bind ^backspace input /ja "Lunge" <t>')
    send_command('bind @backspace input /ja "Gambit" <t>')
    send_command('bind !backspace input /ja "Rayke" <t>')
    send_command('bind @f8 gs c toggle AutoTankMode')
    send_command('bind @f10 gs c toggle TankAutoDefense')
    send_command('bind ^@!` gs c cycle SkillchainMode')

    select_default_macro_book()
end

function init_gear_sets()
    sets.weapons.None = {}

    --------------------------------------
    -- Enmity sets
    --------------------------------------

    sets.Enmity = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Moonlight Necklace",
        ear1 = gear.trux_earring,
        ear2 = "Odnowa Earring +1",
        body = gear.emet_harness,
        hands = "Kurys Gloves",
        ring1 = gear.eiwaz_ring,
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = gear.enmity_jse_back,
        waist = "Plat. Mog. Belt",
        legs = "Eri. Leg Guards +3",
        feet = "Erilaz Greaves +3"
    }

    -- SIRD: Staunch 11 + Erilaz Galea 20 + Moonlight Necklace 15 + Halasz 5 + Murky 3
    -- + Evanescence 5 + Audumbla 10 + Carmine Cuisses 20 = 89%, plus 10% from merits. 102% is the goal;
    -- Regal Gauntlets (10) would reach it.
    sets.Enmity.SIRD = set_combine(sets.Enmity, {
        head = gear.af3_head,
        ear2 = "Halasz Earring",
        body = "Nyame Mail",
        ring1 = "Murky Ring",
        ring2 = "Evanescence Ring",
        waist = "Audumbla Sash",
        legs = "Carmine Cuisses +1"
    })

    sets.Enmity.DT = {
        ammo = "Staunch Tathlum +1",
        head = "Nyame Helm",
        neck = "Unmoving Collar +1",
        ear1 = "Odnowa Earring +1",
        ear2 = "Tuisto Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Gelatinous Ring +1",
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = gear.tank_back,
        waist = "Plat. Mog. Belt",
        legs = "Eri. Leg Guards +3",
        feet = "Erilaz Greaves +3"
    }

    --------------------------------------
    -- Precast sets
    --------------------------------------

    -- Job ability sets only swap the exact enhancing piece; empty aliases fall back to the Enmity set.
    sets.precast.JA['Vallation'] = set_combine(sets.Enmity, {
        body = gear.af1_body ~= '' and gear.af1_body or nil,
        legs = gear.af2_legs ~= '' and gear.af2_legs or nil
    })
    sets.precast.JA['Valiance'] = sets.precast.JA['Vallation']
    sets.precast.JA['Pflug'] = set_combine(sets.Enmity, { feet = gear.af1_feet ~= '' and gear.af1_feet or nil })
    sets.precast.JA['Battuta'] = set_combine(sets.Enmity, { head = gear.af2_head ~= '' and gear.af2_head or nil })
    sets.precast.JA['Liement'] = set_combine(sets.Enmity, { body = gear.af2_body ~= '' and gear.af2_body or nil })
    sets.precast.JA['Gambit'] = set_combine(sets.Enmity, { hands = gear.af1_hands ~= '' and gear.af1_hands or nil })
    sets.precast.JA['Rayke'] = set_combine(sets.Enmity, { feet = gear.af2_feet ~= '' and gear.af2_feet or nil })
    sets.precast.JA['Elemental Sforzo'] = set_combine(sets.Enmity, { body = gear.af2_body ~= '' and gear.af2_body or nil })
    sets.precast.JA['Swordplay'] = set_combine(sets.Enmity, { hands = gear.af2_hands ~= '' and gear.af2_hands or nil })
    sets.precast.JA['Embolden'] = set_combine(sets.Enmity, {})
    sets.precast.JA['One for All'] = set_combine(sets.Enmity, {})
    sets.precast.JA['Provoke'] = set_combine(sets.Enmity, {})
    sets.precast.JA['Warcry'] = set_combine(sets.Enmity, {})
    sets.precast.JA['Defender'] = set_combine(sets.Enmity, {})
    sets.precast.JA['Berserk'] = set_combine(sets.Enmity, {})
    sets.precast.JA['Last Resort'] = set_combine(sets.Enmity, {})
    sets.precast.JA['Aggressor'] = set_combine(sets.Enmity, {})
    sets.precast.JA['Animated Flourish'] = set_combine(sets.Enmity, {})

    sets.precast.JA['Vallation'].DT = set_combine(sets.Enmity.DT, {
        body = gear.af1_body ~= '' and gear.af1_body or nil,
        back = gear.enmity_jse_back, -- Ogma's Cape: Vallation / Valiance duration +15.
        legs = gear.af2_legs ~= '' and gear.af2_legs or nil
    })
    sets.precast.JA['Valiance'].DT = sets.precast.JA['Vallation'].DT
    sets.precast.JA['Pflug'].DT = set_combine(sets.Enmity.DT, { feet = gear.af1_feet ~= '' and gear.af1_feet or nil })
    sets.precast.JA['Battuta'].DT = set_combine(sets.Enmity.DT, { head = gear.af2_head ~= '' and gear.af2_head or nil })
    sets.precast.JA['Liement'].DT = set_combine(sets.Enmity.DT, { body = gear.af2_body ~= '' and gear.af2_body or nil })
    sets.precast.JA['Gambit'].DT = set_combine(sets.Enmity.DT, { hands = gear.af1_hands ~= '' and gear.af1_hands or nil })
    sets.precast.JA['Rayke'].DT = set_combine(sets.Enmity.DT, { feet = gear.af2_feet ~= '' and gear.af2_feet or nil })
    sets.precast.JA['Elemental Sforzo'].DT = set_combine(sets.Enmity.DT, { body = gear.af2_body ~= '' and gear.af2_body or nil })
    sets.precast.JA['Swordplay'].DT = set_combine(sets.Enmity.DT, { hands = gear.af2_hands ~= '' and gear.af2_hands or nil })
    sets.precast.JA['Embolden'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['One for All'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['Provoke'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['Warcry'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['Defender'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['Berserk'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['Last Resort'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['Aggressor'].DT = set_combine(sets.Enmity.DT, {})
    sets.precast.JA['Animated Flourish'].DT = set_combine(sets.Enmity.DT, {})

    -- Lunge / Swipe: magic attack, then INT.
    sets.precast.JA['Lunge'] = {
        ammo = "Ghastly Tathlum +1",
        head = "Nyame Helm",
        neck = "Sibyl Scarf",
        ear1 = "Friomisi Earring",
        ear2 = "Moonshade Earring",
        body = { name = "Samnuha Coat", augments = { 'Mag. Acc.+13', '"Mag.Atk.Bns."+14', '"Fast Cast"+3', '"Dual Wield"+4' } },
        hands = { name = "Leyline Gloves", augments = { 'Accuracy+1', 'Mag. Acc.+5', '"Mag.Atk.Bns."+5', '"Fast Cast"+1' } },
        ring1 = "Shiva Ring +1",
        ring2 = "Metamor. Ring +1",
        back = "Null Shawl", -- Magic Accuracy +50
        waist = "Orpheus's Sash",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.precast.JA['Swipe'] = sets.precast.JA['Lunge']

    -- Gear for specific elemental nukes.
    sets.element.Dark = { head = "Pixie Hairpin +1", ring1 = "Archon Ring" }

    -- Vivacious Pulse scales with Divine Magic skill; the Stikini rings add it.
    sets.precast.JA['Vivacious Pulse'] = {
        head = gear.af3_head ~= '' and gear.af3_head or nil,
        legs = gear.af1_legs ~= '' and gear.af1_legs or nil,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" }
    }
    sets.precast.JA['Vivacious Pulse']['Ignis'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
    sets.precast.JA['Vivacious Pulse']['Gelus'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
    sets.precast.JA['Vivacious Pulse']['Flabra'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
    sets.precast.JA['Vivacious Pulse']['Tellus'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
    sets.precast.JA['Vivacious Pulse']['Sulpor'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
    sets.precast.JA['Vivacious Pulse']['Unda'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
    sets.precast.JA['Vivacious Pulse']['Lux'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
    sets.precast.JA['Vivacious Pulse']['Tenebrae'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})

    -- Waltz set (CHR and VIT)
    sets.precast.Waltz = set_combine(sets.Enmity.DT, {
        head = { name = "Carmine Mask +1", augments = { 'Accuracy+20', 'Mag. Acc.+12', '"Fast Cast"+4' } },
        ear1 = "Enchntr. Earring +1",
        body = "Passion Jacket",
        legs = "Dashing Subligar"
    })
    sets.precast.Waltz['Healing Waltz'] = {}
    sets.precast.Step = {}
    sets.precast.JA['Violent Flourish'] = {}

    -- Fast cast sets for spells
    sets.precast.FC = {
        ammo = "Impatiens",
        head = { name = "Carmine Mask +1", augments = { 'Accuracy+20', 'Mag. Acc.+12', '"Fast Cast"+4' } },
        neck = "Voltsurge Torque",
        ear1 = "Etiolation Earring",
        ear2 = "Loquac. Earring",
        body = "Sworn Platemail",
        hands = { name = "Leyline Gloves", augments = { 'Accuracy+1', 'Mag. Acc.+5', '"Mag.Atk.Bns."+5', '"Fast Cast"+1' } },
        ring1 = "Kishar Ring",
        ring2 = "Prolix Ring",
        back = gear.tank_back,
        waist = "Plat. Mog. Belt",
        legs = "Sworn Brais",
        feet = "Sworn Sabatons"
    }

    -- Inspiration Fast Cast comes from wearing Futhark Trousers for Vallation / Valiance, so nothing is needed here.
    sets.precast.FC.Inspiration = {}

    sets.precast.FC.DT = set_combine(sets.precast.FC, {
        neck = "Unmoving Collar +1",
        ear1 = "Odnowa Earring +1",
        ear2 = "Tuisto Earring",
        body = "Adamantite Armor",
        ring1 = "Gelatinous Ring +1",
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        legs = "Nyame Flanchard"
    })

    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, { waist = "Siegel Sash", legs = gear.af2_legs })
    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, { body = "Passion Jacket" })
    sets.precast.FC.Cure = set_combine(sets.precast.FC, {})

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------

    -- Single-hit WSD foundation: Dimidiation, Savage Blade, Steel Cyclone, Judgment.
    sets.precast.WS = {
        ammo = "Knobkierrie",
        head = "Nyame Helm",
        neck = "Rep. Plat. Medal",
        ear1 = "Moonshade Earring",
        ear2 = "Ishvara Earring",
        body = "Nyame Mail",
        hands = "Nyame Gauntlets",
        ring1 = "Epaminondas's Ring",
        ring2 = "Ephramad's Ring",
        back = gear.ws_jse_back,
        waist = "Sailfi Belt +1",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    }
    sets.precast.WS.Acc = set_combine(sets.precast.WS, { neck = "Null Loop", ear2 = "Telos Earring" })

    -- Resolution: 5 hits, STR, fTP carries to every hit; multi-attack over WSD.
    sets.precast.WS['Resolution'] = {
        ammo = "Coiste Bodhar",
        head = { name = "Adhemar Bonnet +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
        neck = "Fotia Gorget",
        ear1 = "Moonshade Earring",
        ear2 = "Sherida Earring",
        body = { name = "Adhemar Jacket +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
        hands = { name = "Adhemar Wrist. +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
        ring1 = "Niqmaddu Ring",
        ring2 = "Ephramad's Ring",
        back = gear.ws_jse_back,
        waist = "Fotia Belt",
        legs = { name = "Samnuha Tights", augments = { 'STR+10', 'DEX+10', '"Dbl.Atk."+3', '"Triple Atk."+3' } },
        feet = { name = "Herculean Boots", augments = { 'Attack+27', '"Triple Atk."+4', 'AGI+6', 'Accuracy+12' } }
    }
    sets.precast.WS['Resolution'].Acc = set_combine(sets.precast.WS['Resolution'], {
        neck = "Null Loop",
        body = "Ayanmo Corazza +2",
        legs = { name = "Herculean Trousers", augments = { 'Accuracy+29', '"Triple Atk."+4', 'AGI+5', 'Attack+11' } }
    })

    sets.precast.WS['Dimidiation'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Dimidiation'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Ground Strike'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Ground Strike'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Steel Cyclone'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Steel Cyclone'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS.Acc, {})
    sets.precast.WS['Judgment'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Judgment'].Acc = set_combine(sets.precast.WS.Acc, {})

    -- Swap to these on Moonshade using WS if at 3000 TP
    sets.MaxTP = { ear1 = "Brutal Earring" }
    sets.AccMaxTP = { ear1 = "Telos Earring" }

    -- Lycurgos debuff WS: favor accuracy / magic accuracy over damage.
    sets.precast.WS['Armor Break'] = set_combine(sets.precast.WS, {
        neck = "Null Loop",
        ear2 = "Telos Earring",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = "Null Shawl",
        waist = "Null Belt"
    })
    sets.precast.WS['Full Break'] = set_combine(sets.precast.WS['Armor Break'], {})
    sets.MaxTP['Armor Break'] = { ear1 = "Enchntr. Earring +1" }
    sets.AccMaxTP['Armor Break'] = { ear1 = "Enchntr. Earring +1" }
    sets.MaxTP['Full Break'] = { ear1 = "Enchntr. Earring +1" }
    sets.AccMaxTP['Full Break'] = { ear1 = "Enchntr. Earring +1" }

    -- Magical weapon skills reuse the Lunge build.
    sets.precast.WS['Herculean Slash'] = set_combine(sets.precast.JA['Lunge'], {})
    sets.precast.WS['Sanguine Blade'] = set_combine(sets.precast.JA['Lunge'], { head = "Pixie Hairpin +1", ring1 = "Archon Ring" })

    sets.MaxTP['Herculean Slash'] = {}
    sets.AccMaxTP['Herculean Slash'] = {}
    sets.MaxTP['Sanguine Blade'] = {}
    sets.AccMaxTP['Sanguine Blade'] = {}

    --------------------------------------
    -- Midcast sets
    --------------------------------------

    sets.midcast.FastRecast = set_combine(sets.precast.FC.DT, { ammo = "Staunch Tathlum +1" })
    sets.midcast.FastRecast.DT = set_combine(sets.Enmity.DT, {})
    sets.midcast.FastRecast.SIRD = set_combine(sets.Enmity.SIRD, {})

    -- Duration +45% from Erilaz Galea and Futhark Trousers; the other slots build skill. Embla Sash is not owned.
    sets.midcast['Enhancing Magic'] = set_combine(sets.midcast.FastRecast, {
        main = "Pukulatmuj +1",
        head = gear.af3_head,
        ear1 = "Andoaa Earring",
        ear2 = "Mimir Earring",
        hands = gear.af1_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        waist = "Olympus Sash",
        legs = gear.af2_legs
    })
    sets.midcast['Enhancing Magic'].SIRD = set_combine(sets.midcast.FastRecast.SIRD, {})

    -- Temper: Double Attack = floor((Enhancing skill - 300) / 10)% at 360+ skill, so every 10 skill is +1%.
    -- Skill only counts at cast time. No .SIRD child, so it keeps the skill gear in combat too.
    -- Pukulatmuj +1 (+11 skill) is left off for now so casting never swaps weapons.
    sets.midcast.Temper = {
        ammo = "Staunch Tathlum +1",
        head = { name = "Carmine Mask +1", augments = { 'Accuracy+20', 'Mag. Acc.+12', '"Fast Cast"+4' } },
        neck = "Hoxne Torque",
        ear1 = "Andoaa Earring",
        ear2 = "Mimir Earring",
        body = "Adamantite Armor",
        hands = gear.af1_hands,
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        back = gear.tank_back,
        waist = "Olympus Sash",
        legs = "Carmine Cuisses +1",
        feet = "Sworn Sabatons"
    }

    -- Phalanx received +17: Futhark Bandeau 7, Sworn Platemail (rank 27) 4, Taeon Gloves 3, Taeon Boots 3.
    -- Taeon Tights would add 3 more, but Futhark Trousers give Enhancing duration +20%.
    sets.midcast['Phalanx'] = set_combine(sets.midcast['Enhancing Magic'], {
        head = gear.af2_head,
        body = "Sworn Platemail",
        hands = gear.taeon_phalanx_hands,
        feet = gear.taeon_phalanx_feet
    })
    -- SIRD 95%: gives up Erilaz Galea's 20% for the Bandeau, and the Taeon pieces give back 16%.
    -- Carmine Cuisses +1 stay on for their 20%.
    sets.midcast['Phalanx'].SIRD = set_combine(sets.midcast.FastRecast.SIRD, {
        head = gear.af2_head,
        body = "Sworn Platemail",
        hands = gear.taeon_phalanx_hands,
        feet = gear.taeon_phalanx_feet
    })

    sets.midcast['Regen'] = set_combine(sets.midcast['Enhancing Magic'], {
        head = gear.af1_head ~= '' and gear.af1_head or nil,
        neck = "Sacro Gorget",
        waist = "Sroda Belt" -- Regen potency +20%, duration +15. MP cost +25%.
    })
    sets.midcast['Refresh'] = set_combine(sets.midcast['Enhancing Magic'], {})
    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], { waist = "Siegel Sash" })
    sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], { ring2 = "Sheltered Ring" })
    sets.midcast.Shell = set_combine(sets.midcast['Enhancing Magic'], { ring2 = "Sheltered Ring" })

    sets.midcast.Flash = set_combine(sets.Enmity, {})
    sets.midcast.Flash.DT = set_combine(sets.Enmity.DT, {})
    sets.midcast.Flash.SIRD = set_combine(sets.Enmity.SIRD, {})
    sets.midcast.Foil = set_combine(sets.Enmity, {})
    sets.midcast.Foil.DT = set_combine(sets.Enmity.DT, {})
    sets.midcast.Foil.SIRD = set_combine(sets.Enmity.SIRD, {})
    sets.midcast.Stun = set_combine(sets.Enmity, {})
    sets.midcast.Stun.DT = set_combine(sets.Enmity.DT, {})
    sets.midcast.Stun.SIRD = set_combine(sets.Enmity.SIRD, {})
    sets.midcast.Jettatura = set_combine(sets.Enmity, {})
    sets.midcast.Jettatura.DT = set_combine(sets.Enmity.DT, {})
    sets.midcast['Blue Magic'] = set_combine(sets.Enmity, {})
    sets.midcast['Blue Magic'].DT = set_combine(sets.Enmity.DT, {})
    sets.midcast['Blue Magic'].SIRD = set_combine(sets.Enmity.SIRD, {})

    sets.midcast.Cure = set_combine(sets.Enmity.DT, {
        neck = "Sacro Gorget",
        ear1 = "Mendi. Earring",
        body = "Vrikodara Jupon",
        ring1 = "Lebeche Ring",
        waist = "Sroda Belt", -- Cure potency +35%, reaching the 50% cap. MP cost +25%.
        legs = "Carmine Cuisses +1"
    })
    sets.midcast['Wild Carrot'] = set_combine(sets.midcast.Cure, {})

    sets.Self_Healing = { waist = "Sroda Belt" } -- Beats Gishdubar Sash (received +10%) on your own cures.
    sets.Cure_Received = { waist = "Gishdubar Sash" }
    sets.Self_Refresh = { waist = "Gishdubar Sash" }
    -- Phalanx received +20: Futhark Bandeau 7, Sworn Platemail (rank 27) 4, Taeon 3 each.
    sets.Phalanx_Received = {
        head = gear.af2_head,
        body = "Sworn Platemail",
        hands = gear.taeon_phalanx_hands,
        legs = gear.taeon_phalanx_legs,
        feet = gear.taeon_phalanx_feet
    }

    --------------------------------------
    -- Idle/resting/defense/etc sets
    --------------------------------------

    sets.resting = {}

    local tank_idle = {
        ammo = "Staunch Tathlum +1",
        head = "Sworn Crown",
        neck = "Loricate Torque +1",
        ear1 = "Odnowa Earring +1",
        ear2 = "Tuisto Earring",
        body = "Adamantite Armor",
        hands = "Nyame Gauntlets",
        ring1 = "Murky Ring",
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = gear.tank_back,
        waist = "Plat. Mog. Belt",
        legs = "Sworn Brais",
        feet = "Sworn Sabatons"
    }
    sets.idle = set_combine(tank_idle, {
        ear2 = "Ethereal Earring",
        ring1 = { name = "Stikini Ring +1", bag = "Wardrobe" },
        ring2 = { name = "Stikini Ring +1", bag = "Wardrobe 2" },
        waist = "Null Belt"
    })
    sets.idle.Tank = tank_idle
    sets.idle.KiteTank = set_combine(sets.idle.Tank, { legs = "Carmine Cuisses +1" })

    sets.Kiting = { ring2 = "Shneddick Ring" }

    sets.latent_refresh = { waist = "Fucho-no-Obi" }
    sets.latent_refresh_grip = {} -- Oneiros Grip is not owned.
    sets.DayIdle = {}
    sets.NightIdle = {}

    -- Extra defense sets.  Apply these on top of melee or defense sets.
    sets.Knockback = {}
    sets.MP = { ear2 = "Ethereal Earring", waist = "Flume Belt +1" }
    -- Perfect Lucky Egg cannot be equipped by RUN.
    sets.TreasureHunter = { head = "Wh. Rarab Cap +1", ring1 = "Hoxne Ring", waist = "Chaac Belt" }

    -- Weapons sets
    sets.weapons.Epeolatry = { main = "Epeolatry", sub = "Utu Grip" }
    sets.weapons.Lycurgos = { main = "Lycurgos", sub = "Utu Grip" }
    sets.weapons.Naegling = { main = "Naegling", sub = empty }
    sets.weapons.Loxotic = { main = "Loxotic Mace +1", sub = empty }

    -- Defense Sets
    sets.defense.PDT = set_combine(sets.idle.Tank, {
        hands = "Turms Mittens +1",
        legs = "Eri. Leg Guards +3",
        feet = "Turms Leggings +1"
    })
    sets.defense.MDT = set_combine(sets.idle.Tank, {
        neck = "Warder's Charm +1",
        ring1 = "Purity Ring",
        waist = "Carrier's Sash"
    })
    sets.defense.MEVA = set_combine(sets.defense.MDT, {
        body = "Sworn Platemail", -- Goal: Runeist Coat +4.
        ring1 = "Murky Ring",
        back = "Null Shawl",
        waist = "Null Belt",
        feet = "Erilaz Greaves +3" -- Also All resistances +35.
    })

    --------------------------------------
    -- Engaged sets
    --------------------------------------

    -- Hybrid DD default: Sworn Platemail (rank 27: Triple Attack), Alabaster and Moonlight Ring keep some DT on.
    sets.engaged = {
        ammo = "Coiste Bodhar",
        head = { name = "Adhemar Bonnet +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
        neck = "Anu Torque",
        ear1 = "Alabaster Earring",
        ear2 = "Sherida Earring",
        body = "Sworn Platemail",
        hands = { name = "Adhemar Wrist. +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
        ring1 = "Epona's Ring",
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = gear.tp_jse_back,
        waist = "Ioskeha Belt +1",
        legs = { name = "Samnuha Tights", augments = { 'STR+10', 'DEX+10', '"Dbl.Atk."+3', '"Triple Atk."+3' } },
        feet = { name = "Herculean Boots", augments = { 'Attack+27', '"Triple Atk."+4', 'AGI+6', 'Accuracy+12' } }
    }
    sets.engaged.Acc = set_combine(sets.engaged, {
        neck = "Null Loop",
        ear2 = "Telos Earring",
        ring1 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        legs = { name = "Herculean Trousers", augments = { 'Accuracy+29', '"Triple Atk."+4', 'AGI+5', 'Attack+11' } }
    })

    -- Damage taken -53% (cap -50%), so ring1 stays Epona's Ring for multi-attack.
    sets.engaged.DTLite = set_combine(sets.engaged, {
        head = "Nyame Helm",
        neck = "Null Loop",
        hands = "Nyame Gauntlets",
        legs = "Nyame Flanchard",
        feet = "Nyame Sollerets"
    })
    sets.engaged.Acc.DTLite = set_combine(sets.engaged.DTLite, { ear2 = "Telos Earring" })

    -- Parry set. Turms: parry recovers 100 HP, Inquartata+5, Regen+11. Erilaz Leg Guards: Inquartata+4, Enmity+13.
    -- DT stays over the 50% cap without DT pieces on hands and feet.
    sets.engaged.Tank = {
        ammo = "Staunch Tathlum +1",
        head = "Sworn Crown",
        neck = "Null Loop",
        ear1 = "Odnowa Earring +1",
        ear2 = "Tuisto Earring",
        body = "Adamantite Armor",
        hands = "Turms Mittens +1",
        ring1 = "Murky Ring",
        ring2 = { name = "Moonlight Ring", bag = "Wardrobe 2" },
        back = gear.enmity_jse_back,
        waist = "Ioskeha Belt +1",
        legs = "Eri. Leg Guards +3",
        feet = "Turms Leggings +1"
    }
    sets.engaged.Acc.Tank = sets.engaged.Tank

    -- Magic Evasion tanking: the same gear as the MEVA defense mode.
    sets.engaged.TankMEVA = set_combine(sets.defense.MEVA, {})
    sets.engaged.Acc.TankMEVA = sets.engaged.TankMEVA

    -- Leveling: full offense for fast kills on easy mobs (built around Lycurgos).
    -- Pair with 'gs c toggle Capacity' for the Mecisto. Mantle and CP rings.
    sets.engaged.Leveling = {
        ammo = "Coiste Bodhar",
        head = { name = "Adhemar Bonnet +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
        neck = "Anu Torque",
        ear1 = "Telos Earring",
        ear2 = "Sherida Earring",
        body = "Sworn Platemail", -- Rank 27: Triple Attack +7%, Adhemar Jacket +1 has +4%.
        hands = { name = "Adhemar Wrist. +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
        ring1 = "Niqmaddu Ring",
        ring2 = "Epona's Ring",
        back = "Null Shawl",
        waist = "Windbuffet Belt +1",
        legs = { name = "Samnuha Tights", augments = { 'STR+10', 'DEX+10', '"Dbl.Atk."+3', '"Triple Atk."+3' } },
        feet = { name = "Herculean Boots", augments = { 'Attack+27', '"Triple Atk."+4', 'AGI+6', 'Accuracy+12' } }
    }
    sets.engaged.Acc.Leveling = set_combine(sets.engaged.Leveling, {
        neck = "Null Loop",
        ring2 = { name = "Chirich Ring +1", bag = "Wardrobe" },
        legs = { name = "Herculean Trousers", augments = { 'Accuracy+29', '"Triple Atk."+4', 'AGI+5', 'Attack+11' } }
    })

    --------------------------------------
    -- Custom buff sets
    --------------------------------------
    sets.buff.Doom = { neck = "Nicander's Necklace", ring1 = "Purity Ring", waist = "Gishdubar Sash" }
    sets.buff.Sleep = {} -- Frenzy Sallet is not owned.
    sets.buff.Battuta = { hands = "Turms Mittens +1", feet = "Turms Leggings +1" }
    sets.buff.Embolden = { back = gear.embolden_back } -- Embolden +15: duration penalty 30% -> 15%. Locked on until Embolden is used.
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'DNC' then
		set_macro_page(4, 19)
	elseif player.sub_job == 'RDM' then
		set_macro_page(5, 19)
	elseif player.sub_job == 'SCH' then
		set_macro_page(5, 19)
	elseif player.sub_job == 'BLU' then
		set_macro_page(6, 19)
	elseif player.sub_job == 'WAR' then
		set_macro_page(7, 19)
	elseif player.sub_job == 'SAM' then
		set_macro_page(8, 19)
	elseif player.sub_job == 'DRK' then
		set_macro_page(9, 19)
	elseif player.sub_job == 'NIN' then
		set_macro_page(10, 19)
	else
		set_macro_page(5, 19)
	end
end

function user_job_lockstyle()
	windower.chat.input('/lockstyleset 017')
end
