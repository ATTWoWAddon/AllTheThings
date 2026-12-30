---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THESE_ITEMS_ARE_NOT_GUARANTEED_BUT_HAVE_A_DESCRIPTION = createLocalizationString({
	readable = "These items are not guaranteed, but have a chance to appear among the vendors' goods.",
	constant = "THESE_ITEMS_ARE_NOT_GUARANTEED_BUT_HAVE_A_DESCRIPTION",
	export = true,
	text = {
		en = "These items are not guaranteed, but have a chance to appear among the vendors' goods.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些物品并非必定出现，但有一定几率出现在商人的货物中。",
		-- TODO: tw = "",
	},
});

local PHANTASMA = 1728;

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	m(TORGHAST, {
		n(VENDORS, {
			n(BROKER_VEKEN_BROKER_VENOTT, {
				description = THESE_ITEMS_ARE_NOT_GUARANTEED_BUT_HAVE_A_DESCRIPTION,
				crs = {
					152594,	-- Broker Ve'ken
					170257,	-- Broker Ve'nott
				},
				timeline = { ADDED_9_1_0 },
				groups = {
					n(176761, {	-- Adamant Vault
						i(187034, {	-- Gilded Agony Cage
							cost = { { "c", PHANTASMA, 1000 } },
						}),
						i(187083, {	-- Gilded Eye Crescent
							cost = { { "c", PHANTASMA, 1000 } },
						}),
						i(188753, {	-- Gilded Mawsworn Greatsword
							cost = { { "c", PHANTASMA, 300 } },
							timeline = { ADDED_9_2_0 },
						}),
						i(187082, {	-- Gilded Skull Crescent
							cost = { { "c", PHANTASMA, 1000 } },
						}),
					}),
					i(188752, {	-- Argent Mawsworn Greatsword
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188743, {	-- Ashen Mawsworn Crossbow
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188747, {	-- Ashen Mawsworn Halberd
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188745, {	-- Ashen Mawsworn Maul
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188749, {	-- Ashen Mawsworn Staff
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188750, {	-- Burnished Mawsworn Greatsword
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188690, {	-- Corrupted Skull Crescent
						cost = 1500000,
						timeline = { ADDED_9_2_0 },
					}),
					i(187086, {	-- Deathsworn's Sterling Shoulderguards
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(188737, {	-- Ebon Mawsworn Crossbow
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188746, {	-- Ebon Mawsworn Halberd
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188744, {	-- Ebon Mawsworn Maul
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(188748, {	-- Ebon Mawsworn Staff
						cost = { { "c", PHANTASMA, 300 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(186974, {	-- Experimental Anima Cell (TOY!)
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187089, {	-- Sterling Blade-Tipped Spaulders
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187087, {	-- Sterling Impaler's Mantle
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187100, {	-- Sterling Ornamental Mantle
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187085, {	-- Sterling Shoulder Skewers
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187101, {	-- Sterling Shoulder-Shields
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187088, {	-- Sterling Skullwing Shoulders
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187099, {	-- Sterling Spike Fortresses
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187095, {	-- Sterling Spiked Shoulderplates
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187098, {	-- Sterling Twin-Scythe Shoulders
						cost = { { "c", PHANTASMA, 300 } },
					}),
					i(187090, {	-- Sterling-Spike Shoulderguards
						cost = { { "c", PHANTASMA, 300 } },
					}),
					-- Powers
					i(186614),	-- Soul Jar
					i(186615),	-- Mirror of the Conjured Twin
					i(186636),	-- Cage of Mawrats
					i(186678),	-- Mawforged Weapons Cache
					i(186679),	-- Scroll of Domination
					-- Misc
					i(170540),	-- Ravenous Anima Cell
				},
			}),
		}),
	}),
}));
