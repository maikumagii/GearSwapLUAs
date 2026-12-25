-- Sets use OWNEDGEAR.md, built from the 2026-12-21 gear export.
-- Empty JSE aliases are acquisition hooks: fill one in and every set that uses it picks it up.
function character_user_job_setup()
	-- Options: Override default values
	state.OffenseMode:options('Normal','Acc')
	state.HybridMode:options('Normal','DT')
	state.RangedMode:options('Normal','Acc')
	state.WeaponskillMode:options('Match','Normal','Acc','HighBuff','HighBuffAcc','Proc')
	state.IdleMode:options('Normal','Refresh')
	state.PhysicalDefenseMode:options('PDT')
	state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
	state.Weapons:options('Savage','MpuGandring','Ruthless','Evisceration','Aeolian','Throwing','SwordThrowing','Bow','ProcWeapons')
	state.WeaponSets:options('Default')
	weapon_sets = {
		['Default'] = {'Savage','MpuGandring','Ruthless','Evisceration','Aeolian','Throwing','SwordThrowing','Bow','ProcWeapons'},
	}
	default_weapons = 'Savage'
	default_dual_weapons = 'Savage'
	autows_list = {
		['Savage'] = 'Savage Blade',
		['MpuGandring'] = "Rudra's Storm",
		['Ruthless'] = 'Ruthless Stroke', -- Stage 3 Mpu Gandring: only usable in Sortie.
		['Evisceration'] = 'Evisceration',
		['Aeolian'] = 'Aeolian Edge',
		['Throwing'] = "Rudra's Storm",
		['SwordThrowing'] = 'Savage Blade',
		['Bow'] = 'Empyreal Arrow',
		['ProcWeapons'] = 'Wasp Sting',
	}
	rangedautows = 'Empyreal Arrow'

	state.ExtraMeleeMode = M{['description']='Extra Melee Mode','None','Suppa','DWEarrings','DWMax','Parry'}
	state.AmbushMode = M(false, 'Ambush Mode')

	-- JSE neck/earring/cape
	gear.jse_ear2 = "Skulk. Earring +1" -- Accuracy+11, Magic Accuracy+11, "Store TP"+3
	gear.jse_neck = "Anu Torque"
	--  Assassin's Gorget +2             TP and WS neck
	gear.jse_ws_neck = "Rep. Plat. Medal"
	--  Assassin's Gorget +2
	gear.tp_jse_back = "Null Shawl"
	--  Toutatis's Cape                  DEX+20, Acc+20/Att+20, Store TP+10, DT-5%
	gear.wsd_jse_back = "Null Shawl"
	--  Toutatis's Cape                  DEX+20, Acc+20/Att+20, Weapon skill damage+10%
	gear.str_wsd_jse_back = "Null Shawl"
	--  Toutatis's Cape                  STR+20, Acc+20/Att+20, Weapon skill damage+10% (Savage Blade)
	gear.magic_wsd_jse_back = "Null Shawl"
	--  Toutatis's Cape                  INT+20, Mag. Acc+20/Mag. Dmg.+20, Weapon skill damage+10% (Aeolian Edge)

	-- Artifact Gear
	gear.af1_body = ''               -- Pillager's Vest: Hide duration.
	gear.af1_hands = ''              -- Pillager's Armlets: Trick Attack.
	gear.af1_feet = ''               -- Pillager's Poulaines: Flee duration, Steal.

	-- Relic Gear
	gear.af2_body = ''               -- Plunderer's Vest: Ambush.
	gear.af2_hands = { name = "Plun. Armlets +1", augments = { 'Enhances "Perfect Dodge" effect' } }
	gear.af2_legs = ''               -- Plunderer's Culottes: Feint.

	-- Empyrean Gear
	gear.af3_head = ''               -- Skulker's Bonnet: Accomplice / Collaborator.
	gear.af3_body = ''               -- Skulker's Vest: Conspirator.
	gear.af3_hands = ''              -- Skulker's Armlets: Sneak Attack.
	gear.af3_legs = ''               -- Skulker's Culottes: Despoil.
	gear.af3_feet = "Skulk. Poulaines +2" -- Treasure Hunter+4, Despoil, DT-10%.

	-- Additional local binds
	send_command('bind ^` input /ja "Flee" <me>')
	send_command('bind !` input /ra <t>')
	send_command('bind @` gs c cycle SkillchainMode')
	send_command('bind @f10 gs c toggle AmbushMode')
	send_command('bind ^backspace input /item "Thief\'s Tools" <t>')
	send_command('bind !backspace input /ja "Hide" <me>')
	send_command('bind ^\\\\ input /ja "Despoil" <t>')
	send_command('bind !\\\\ input /ja "Mug" <t>')

	select_default_macro_book()
end

-- Define sets and vars used by this job file.
function init_gear_sets()
	--------------------------------------
	-- Special sets (required by rules)
	--------------------------------------

	-- THF caps at Treasure Hunter 8 on the first hit: trait 3 + feet 4 + belt 1.
	-- Plunderer's Armlets +1 (+3) would only be wasted on top of this.
	sets.TreasureHunter = {waist="Chaac Belt",feet=gear.af3_feet}
	sets.Kiting = {ring2="Shneddick Ring"}

	sets.buff.Doom = set_combine(sets.buff.Doom, {})
	sets.buff.Sleep = {}

	-- Overlays for the Sneak/Trick Attack swing. Malignance already leads the other slots in DEX/AGI.
	sets.buff['Sneak Attack'] = {
		head={ name = "Adhemar Bonnet +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } }, -- DEX, critical hit damage
		hands=gear.af3_hands ~= '' and gear.af3_hands or nil,
		ring1="Ilabrat Ring",ring2="Ephramad's Ring"}
	sets.buff['Trick Attack'] = {
		hands=gear.af1_hands ~= '' and gear.af1_hands or nil,
		ring1="Ilabrat Ring",ring2="Ephramad's Ring"}

	-- Extra Melee sets.  Apply these on top of melee sets.
	sets.Knockback = {}
	sets.Suppa = {ear1="Suppanomimi"}
	sets.DWEarrings = {ear1="Suppanomimi",ear2="Eabani Earring"}
	sets.DWMax = {ear1="Suppanomimi",ear2="Eabani Earring",
		body={ name = "Adhemar Jacket +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
		waist="Reiki Yotai"}
	sets.Parry = {hands="Turms Mittens +1",feet="Turms Leggings +1"}
	sets.Ambush = {body=gear.af2_body ~= '' and gear.af2_body or nil}

	-- Weapons sets
	sets.weapons.Savage = {main="Naegling",sub=gear.tp_bonus_dagger}
	sets.weapons.MpuGandring = {main="Mpu Gandring",sub=gear.tp_bonus_dagger}
	sets.weapons.Ruthless = {main="Mpu Gandring",sub="Gleti's Knife"}
	sets.weapons.Evisceration = {main="Tauret",sub="Gleti's Knife"}
	sets.weapons.Aeolian = {main="Tauret",sub=gear.tp_bonus_dagger} -- Tauret: Magic Damage+217
	sets.weapons.Throwing = {main="Mpu Gandring",sub=gear.tp_bonus_dagger,range="Raider's Bmrng.",ammo=empty}
	sets.weapons.SwordThrowing = {main="Naegling",sub=gear.tp_bonus_dagger,range="Raider's Bmrng.",ammo=empty}
	sets.weapons.Bow = {main="Mpu Gandring",sub="Gleti's Knife",range="Ullr",ammo="Chapuli Arrow"}
	sets.weapons.ProcWeapons = {main="Pukulatmuj +1",sub="Twilight Knife"}

	--------------------------------------
	-- Idle/resting/defense sets
	--------------------------------------

	-- DT-56%: Malignance 27, Poulaines 10, Murky Ring 10, Loricate 6, Staunch 3.
	sets.idle = {ammo="Staunch Tathlum +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Etiolation Earring",ear2="Sanare Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Shadow Ring",
		back="Null Shawl",waist="Null Belt",legs="Malignance Tights",feet=gear.af3_feet}

	sets.idle.Refresh = set_combine(sets.idle, {
		neck="Sibyl Scarf",
		ring1={ name = "Stikini Ring +1", bag = "Wardrobe" },
		ring2={ name = "Stikini Ring +1", bag = "Wardrobe 2" }})

	sets.idle.Weak = set_combine(sets.idle, {})

	sets.resting = set_combine(sets.idle.Refresh, {})

	sets.HPDown = {ammo="Staunch Tathlum +1",
		head="Pixie Hairpin +1",neck="Loricate Torque +1",ear1="Ethereal Earring",ear2="Sanare Earring",
		body=empty,hands=empty,ring1="Metamor. Ring +1",ring2="Mephitas's Ring +1",
		back="Null Shawl",waist="Cornelia's Belt",legs=empty,feet=empty}

	sets.HPMax = {ammo="Staunch Tathlum +1",
		head="Nyame Helm",neck="Unmoving Collar +1",ear1="Tuisto Earring",ear2="Odnowa Earring +1",
		body="Nyame Mail",hands="Nyame Gauntlets",ring1="Gelatinous Ring +1",ring2="Ilabrat Ring",
		back="Moonlight Cape",waist="Plat. Mog. Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	-- Defense sets
	sets.defense.PDT = {ammo="Staunch Tathlum +1",
		head="Nyame Helm",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Sanare Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Gelatinous Ring +1",
		back="Moonlight Cape",waist="Plat. Mog. Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	sets.defense.MDT = {ammo="Staunch Tathlum +1",
		head="Malignance Chapeau",neck="Warder's Charm +1",ear1="Etiolation Earring",ear2="Sanare Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Shadow Ring",
		back="Null Shawl",waist="Null Belt",legs="Malignance Tights",feet=gear.af3_feet}

	-- Malignance Boots: Magic Evasion+150 against the Poulaines' 115.
	sets.defense.MEVA = set_combine(sets.defense.MDT, {neck="Null Loop",ear1="Eabani Earring",feet="Malignance Boots"})

	--------------------------------------
	-- Melee sets
	--------------------------------------

	-- Hybrid default, DT-37% and 27% gear haste (cap 26%): the Poulaines give up Malignance
	-- Boots' Store TP+9 for DT-10% and Triple Attack damage.
	-- With capped haste THF still wants 6% Dual Wield (11% before 550 job points): Reiki Yotai is 7%.
	-- Without capped haste, layer Suppa / DWEarrings / DWMax (ExtraMeleeMode).
	sets.engaged = {ammo="Coiste Bodhar",
		head="Malignance Chapeau",neck=gear.jse_neck,ear1="Sherida Earring",ear2=gear.jse_ear2,
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Ilabrat Ring",ring2="Epona's Ring",
		back=gear.tp_jse_back,waist="Reiki Yotai",legs="Malignance Tights",feet=gear.af3_feet}
	--  Gere Ring                        TP and WS ring, in place of Ilabrat Ring

	sets.engaged.Acc = set_combine(sets.engaged, {
		neck="Null Loop",ear1="Telos Earring",
		ring1={ name = "Chirich Ring +1", bag = "Wardrobe" },
		ring2={ name = "Chirich Ring +1", bag = "Wardrobe 2" }})

	-- Staunch 3 and Murky Ring 10 take the default from DT-37% to the 50% cap.
	sets.engaged.DT = set_combine(sets.engaged, {ammo="Staunch Tathlum +1",ring1="Murky Ring"})

	-- Null Loop is another DT-5%.
	sets.engaged.Acc.DT = set_combine(sets.engaged.Acc, {ammo="Staunch Tathlum +1",ring1="Murky Ring"})

	--------------------------------------
	-- Precast sets
	--------------------------------------

	sets.precast.Step = set_combine(sets.engaged.Acc, {waist="Null Belt",feet="Malignance Boots"})

	sets.precast.JA['Violent Flourish'] = set_combine(sets.precast.Step, {
		ear1="Crep. Earring",
		ring1={ name = "Stikini Ring +1", bag = "Wardrobe" },
		ring2={ name = "Stikini Ring +1", bag = "Wardrobe 2" }})

	sets.precast.JA['Animated Flourish'] = sets.TreasureHunter
	sets.precast.JA.Provoke = sets.TreasureHunter

	-- Precast sets to enhance JAs. Only the exact enhancing pieces belong here.
	sets.precast.JA['Collaborator'] = {head=gear.af3_head}
	sets.precast.JA['Accomplice'] = {head=gear.af3_head}
	sets.precast.JA['Flee'] = {feet=gear.af1_feet}
	sets.precast.JA['Hide'] = {body=gear.af1_body}
	sets.precast.JA['Conspirator'] = {body=gear.af3_body}
	sets.precast.JA['Steal'] = {feet=gear.af1_feet}
	--  Barathrum                        Steal / Despoil ammo
	sets.precast.JA['Mug'] = {}
	sets.precast.JA['Despoil'] = {legs=gear.af3_legs,feet=gear.af3_feet}
	sets.precast.JA['Perfect Dodge'] = {hands=gear.af2_hands}
	sets.precast.JA['Feint'] = {legs=gear.af2_legs}

	sets.precast.JA['Sneak Attack'] = sets.buff['Sneak Attack']
	sets.precast.JA['Trick Attack'] = sets.buff['Trick Attack']

	-- Waltz potency: Passion Jacket 13, Gleti's Gauntlets 10.
	sets.precast.Waltz = set_combine(sets.idle, {
		body="Passion Jacket",hands="Gleti's Gauntlets",waist="Chaac Belt",legs="Dashing Subligar"})

	sets.Self_Waltz = {}

	-- Don't need any special gear for Healing Waltz.
	sets.precast.Waltz['Healing Waltz'] = {}

	-- Fast cast sets for spells
	sets.precast.FC = set_combine(sets.idle, {ammo="Impatiens",
		neck="Voltsurge Torque",ear1="Enchntr. Earring +1",ear2="Loquac. Earring",
		body={ name = "Samnuha Coat", augments = { 'Mag. Acc.+13', '"Mag.Atk.Bns."+14', '"Fast Cast"+3', '"Dual Wield"+4' } },
		hands={ name = "Leyline Gloves", augments = { 'Accuracy+1', 'Mag. Acc.+5', '"Mag.Atk.Bns."+5', '"Fast Cast"+1' } },
		ring1="Lebeche Ring",ring2="Prolix Ring"})

	sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {body="Passion Jacket"})

	-- Ranged snapshot gear
	sets.precast.RA = {
		legs={ name = "Adhemar Kecks +1", augments = { 'AGI+12', '"Rapid Shot"+13', 'Enmity-6' } },
		feet="Meg. Jam. +2"}

	--------------------------------------
	-- Weaponskill sets
	--------------------------------------

	-- Default set for any weaponskill that isn't any more specifically defined
	sets.precast.WS = {ammo="Oshasha's Treatise",
		head="Nyame Helm",neck=gear.jse_ws_neck,ear1="Moonshade Earring",ear2="Ishvara Earring",
		body="Nyame Mail",hands="Nyame Gauntlets",ring1="Epaminondas's Ring",ring2="Ephramad's Ring",
		back=gear.wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}
	sets.precast.WS.Acc = set_combine(sets.precast.WS, {neck="Null Loop",waist="Null Belt"})
	-- Attack-capped: physical damage limit in place of attack. Select manually.
	sets.precast.WS.HighBuff = set_combine(sets.precast.WS, {ammo="Crepuscular Pebble",
		neck="Fotia Gorget",ear2=gear.jse_ear2,body="Gleti's Cuirass"})
	sets.precast.WS.HighBuffAcc = set_combine(sets.precast.WS.HighBuff, {neck="Null Loop",waist="Null Belt"})

	sets.precast.WS.Proc = set_combine(sets.idle, {
		neck="Null Loop",ear1="Telos Earring",ear2=gear.jse_ear2,
		ring1={ name = "Chirich Ring +1", bag = "Wardrobe" },
		ring2={ name = "Chirich Ring +1", bag = "Wardrobe 2" }})

	-- With Sneak/Trick Attack up, the base job file asks for SA/TA/SATA instead of the WeaponskillMode.
	sets.precast.WS["Rudra's Storm"] = set_combine(sets.precast.WS, {})
	sets.precast.WS["Rudra's Storm"].Acc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS["Rudra's Storm"].HighBuff = set_combine(sets.precast.WS.HighBuff, {})
	sets.precast.WS["Rudra's Storm"].HighBuffAcc = set_combine(sets.precast.WS.HighBuffAcc, {})
	sets.precast.WS["Rudra's Storm"].SA = set_combine(sets.precast.WS["Rudra's Storm"], {})
	--  Yetshila +1                      Critical hit damage ammo for stacked weaponskills
	sets.precast.WS["Rudra's Storm"].TA = sets.precast.WS["Rudra's Storm"].SA
	sets.precast.WS["Rudra's Storm"].SATA = sets.precast.WS["Rudra's Storm"].SA

	sets.precast.WS['Mandalic Stab'] = sets.precast.WS["Rudra's Storm"]
	sets.precast.WS['Shark Bite'] = sets.precast.WS["Rudra's Storm"]

	-- Ruthless Stroke: DEX/AGI and WSD.
	sets.precast.WS['Ruthless Stroke'] = sets.precast.WS["Rudra's Storm"]

	-- Savage Blade: STR/MND.
	sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {ear2="Sherida Earring",back=gear.str_wsd_jse_back})
	sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS['Savage Blade'], {neck="Null Loop",waist="Null Belt"})
	sets.precast.WS['Savage Blade'].HighBuff = set_combine(sets.precast.WS['Savage Blade'], {ammo="Crepuscular Pebble",
		body="Gleti's Cuirass"})
	sets.precast.WS['Savage Blade'].HighBuffAcc = set_combine(sets.precast.WS['Savage Blade'].HighBuff, {neck="Null Loop",waist="Null Belt"})

	-- Evisceration: critical hits, with Fotia for the fTP carried on every hit. TP only adds
	-- critical hit rate, so there is no Moonshade Earring.
	sets.precast.WS["Evisceration"] = {ammo="Coiste Bodhar",
		head={ name = "Adhemar Bonnet +1", augments = { 'DEX+12', 'AGI+12', 'Accuracy+20' } },
		neck="Fotia Gorget",ear1="Sherida Earring",ear2=gear.jse_ear2,
		body="Gleti's Cuirass",hands="Gleti's Gauntlets",ring1="Epona's Ring",ring2="Ephramad's Ring",
		back=gear.wsd_jse_back,waist="Fotia Belt",legs="Gleti's Breeches",feet="Mummu Gamash. +2"}
	--  Yetshila +1 / Odr Earring        Critical hit pieces
	sets.precast.WS["Evisceration"].Acc = set_combine(sets.precast.WS["Evisceration"], {neck="Null Loop",ear1="Telos Earring"})
	sets.precast.WS["Evisceration"].HighBuff = set_combine(sets.precast.WS["Evisceration"], {ammo="Crepuscular Pebble"})
	sets.precast.WS["Evisceration"].HighBuffAcc = set_combine(sets.precast.WS["Evisceration"].HighBuff, {neck="Null Loop",ear1="Telos Earring"})

	-- Exenterator / Dancing Edge: multi-hit without critical hits.
	sets.precast.WS['Exenterator'] = set_combine(sets.precast.WS["Evisceration"], {
		head="Nyame Helm",legs="Nyame Flanchard",feet=gear.af3_feet})
	sets.precast.WS['Exenterator'].Acc = set_combine(sets.precast.WS['Exenterator'], {neck="Null Loop",ear1="Telos Earring"})
	sets.precast.WS['Exenterator'].HighBuff = set_combine(sets.precast.WS['Exenterator'], {ammo="Crepuscular Pebble",legs="Gleti's Breeches"})
	sets.precast.WS['Exenterator'].HighBuffAcc = set_combine(sets.precast.WS['Exenterator'].HighBuff, {neck="Null Loop",ear1="Telos Earring"})
	sets.precast.WS['Dancing Edge'] = sets.precast.WS['Exenterator']

	sets.precast.WS['Aeolian Edge'] = set_combine(sets.precast.WS, {ammo="Ghastly Tathlum +1",
		neck="Sibyl Scarf",ear1="Moonshade Earring",ear2="Friomisi Earring",
		ring1="Dingir Ring",ring2="Metamor. Ring +1",
		back=gear.magic_wsd_jse_back,waist="Orpheus's Sash"})
	sets.precast.WS['Aeolian Edge'].TH = set_combine(sets.precast.WS['Aeolian Edge'], sets.TreasureHunter)
	sets.precast.WS['Cyclone'] = sets.precast.WS['Aeolian Edge']

	-- The Bow weapon set locks range and ammo, so Oshasha's Treatise never replaces the arrows.
	sets.precast.WS['Empyreal Arrow'] = set_combine(sets.precast.WS, {
		neck="Fotia Gorget",ear2="Ishvara Earring",waist="Fotia Belt"})
	sets.precast.WS['Empyreal Arrow'].Acc = set_combine(sets.precast.WS['Empyreal Arrow'], {neck="Null Loop",waist="Null Belt"})

	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {ear1="Sherida Earring"}
	sets.MaxTP['Savage Blade'] = {ear1="Ishvara Earring"}
	sets.MaxTP['Aeolian Edge'] = {ear1="Ishvara Earring"}
	sets.MaxTP['Cyclone'] = sets.MaxTP['Aeolian Edge']
	sets.MaxTP['Empyreal Arrow'] = {ear1="Telos Earring"}
	sets.AccMaxTP = {ear1="Telos Earring"}
	sets.AccMaxTP['Aeolian Edge'] = sets.MaxTP['Aeolian Edge']
	sets.AccMaxTP['Cyclone'] = sets.MaxTP['Aeolian Edge']

	--------------------------------------
	-- Midcast sets
	--------------------------------------

	sets.midcast.FastRecast = set_combine(sets.precast.FC, {ammo="Staunch Tathlum +1"})

	-- Specific spells
	sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {body="Passion Jacket"})

	sets.midcast.Dia = set_combine(sets.midcast.FastRecast, sets.TreasureHunter)
	sets.midcast.Diaga = set_combine(sets.midcast.FastRecast, sets.TreasureHunter)
	sets.midcast['Dia II'] = set_combine(sets.midcast.FastRecast, sets.TreasureHunter)
	sets.midcast.Bio = set_combine(sets.midcast.FastRecast, sets.TreasureHunter)
	sets.midcast['Bio II'] = set_combine(sets.midcast.FastRecast, sets.TreasureHunter)

	-- Ranged gear
	sets.midcast.RA = {
		head="Malignance Chapeau",neck=gear.jse_neck,ear1="Telos Earring",ear2="Crep. Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Ilabrat Ring",ring2="Dingir Ring",
		back="Null Shawl",waist="Yemaya Belt",legs="Malignance Tights",feet="Malignance Boots"}

	sets.midcast.RA.Acc = set_combine(sets.midcast.RA, {neck="Null Loop",ring2="Ephramad's Ring",waist="Null Belt"})
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'DNC' then
		set_macro_page(1, 5)
	elseif player.sub_job == 'WHM' then
		set_macro_page(5, 5)
	end
end

function user_job_lockstyle()
	if player.equipment.main == nil or player.equipment.main == 'empty' then
		windower.chat.input('/lockstyleset 017')
	elseif res.items[get_item_id_by_name(player.equipment.main)].skill == 3 then --Sword in main hand.
		if player.equipment.sub == nil or player.equipment.sub == 'empty' then --Sword/Nothing.
				windower.chat.input('/lockstyleset 017')
		elseif res.items[get_item_id_by_name(player.equipment.sub)].skill == 2 then --Sword/Dagger.
			windower.chat.input('/lockstyleset 017')
		else
			windower.chat.input('/lockstyleset 017') --Catchall just in case something's weird.
		end
	elseif res.items[get_item_id_by_name(player.equipment.main)].skill == 2 then --Dagger in main hand.
		if player.equipment.sub == nil or player.equipment.sub == 'empty' then --Dagger/Nothing.
			windower.chat.input('/lockstyleset 017')
		elseif res.items[get_item_id_by_name(player.equipment.sub)].skill == 2 then --Dagger/Dagger.
			windower.chat.input('/lockstyleset 017')
		else
			windower.chat.input('/lockstyleset 017') --Catchall just in case something's weird.
		end
	end
end
