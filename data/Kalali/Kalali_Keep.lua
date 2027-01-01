-- Gear to keep that no set uses right now. Bagsync reads organizer_items and marks each piece "In GearSwap",
-- so it is not mistaken for something to discard. Nothing here is ever equipped.
-- Only User-NIN.lua includes this file, so the pieces show as NIN in Bagsync and no played job asks for them.
-- (GearSwap's own organizer would fetch them if you ran it on NIN.)
-- When a piece goes back into a set, take it off this list.
organizer_items = {
    "Adad Amulet",      -- DRG, BST, SMN, PUP: pet Magic Accuracy+20, Magic Atk.+10
    "Agwu's Slops",     -- GEO: Fast Cast +7%
    "Levante Dagger",   -- PLD: Aeolian Edge
    "Mummu Gamash. +2", -- THF: Evisceration, critical hit rate +5%
    "Pratik Earring",   -- DRG Spirit Link, BST Reward, PUP Repair
    "Raider's Bmrng.",  -- THF: Dual Wield
    "Rumination Sash",  -- MNK: Chi Blast MND
    "Twilight Knife"    -- THF: proc weapon
}
