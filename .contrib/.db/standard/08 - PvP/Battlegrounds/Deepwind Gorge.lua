-----------------------------------------------
--      P L A Y E R   V S   P L A Y E R      --
-----------------------------------------------

-- Descriptions used by this file.
local POST_REWORK_THIS_IS_ONLY_OBTAINABLE_IN_THE_DESCRIPTION = createLocalizationString({
	readable = "Post-rework, this is only obtainable in the Deepwind Dunk brawl.",
	constant = "POST_REWORK_THIS_IS_ONLY_OBTAINABLE_IN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Post-rework, this is only obtainable in the Deepwind Dunk brawl.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "重做后，该成就只能在“PvP乱斗：深风大灌篮”中完成。",
		-- TODO: tw = "",
	},
});

battleground(519, {	-- Deepwind Gorge
	icon = 879931,
	timeline = { ADDED_5_3_0 },
	maps = {
		1576,	-- Deepwind Gorge (revamped)
	},
	groups = {
		n(ACHIEVEMENTS, {
			ach(8360, {		-- Master of Deepwind Gorge
				-- Meta Achievement
				sym = {{"meta_achievement",
					8331,	-- Deepwind Gorge Victory
					8332,	-- Deepwind Gorge Veteran
					8333,	-- Deepwind Gorge Perfection
					8350,	-- Mine! Mine! Mine!
					8351,	-- Other People's Property
					8354,	-- Puddle Jumper
					8355,	-- Weighed Down
					8359,	-- Capping Spree
					8358,	-- Deepwind Gorge All-Star
				}},
				timeline = { REMOVED_8_3_0 },
				groups = {
					title(229, {	-- Gorgeous
						timeline = { ADDED_5_3_0, REMOVED_8_3_0 },
					}),
				},
			}),
			ach(14175, {	-- Master of Deepwind Gorge
				timeline = { ADDED_8_3_0 },
				-- Meta Achievement
				sym = {{"meta_achievement",
					8331,	-- Deepwind Gorge Victory
					8332,	-- Deepwind Gorge Veteran
					8333,	-- Deepwind Gorge Perfection
					14187,	-- Cruisin' for a Brewsin'
					14186,	-- Market Dominance
					14188,	-- Well Gorged
				}},
				groups = {
					title(229),	-- Gorgeous
				},
			}),
			ach(8359, {		-- Capping Spree
				timeline = { REMOVED_8_3_0 },
			}),
			ach(14187, {	-- Cruisin' for a Brewsin'
				timeline = { ADDED_8_3_0 },
			}),
			ach(8358, {	-- Deepwind Gorge All-Star
				timeline = { REMOVED_8_3_0 },
				groups = {
					crit(23425),	-- Assault 1 mine
					crit(23426),	-- Defend 1 mine
					crit(23427),	-- Capture 1 mine cart
					crit(23428),	-- Return 1 mine cart
				},
			}),
			ach(8333),	-- Deepwind Gorge Perfection
			ach(8332),	-- Deepwind Gorge Veteran
			ach(8331),	-- Deepwind Gorge Victory
			ach(14186, {	-- Market Dominance
				timeline = { ADDED_8_3_0 },
			}),
			ach(8350, {		-- Mine! Mine! Mine!
				timeline = { REMOVED_8_3_0 },
			}),
			ach(8351, {		-- Other People's Property
				timeline = { REMOVED_8_3_0 },
			}),
			ach(8354, {		-- Puddle Jumper
				-- #if AFTER 8.3.0
				description = POST_REWORK_THIS_IS_ONLY_OBTAINABLE_IN_THE_DESCRIPTION,
				-- #endif
				maps = { 935 },	-- Deepwind Dunk
			}),
			ach(8355, {		-- Weighed Down
				timeline = { REMOVED_8_3_0 },
			}),
			ach(14188, {	-- Well Gorged
				timeline = { ADDED_8_3_0 },
			}),
		}),
	},
});
