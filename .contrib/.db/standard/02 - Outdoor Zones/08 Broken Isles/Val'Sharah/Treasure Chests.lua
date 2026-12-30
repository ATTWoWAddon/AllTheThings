---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local IN_THE_UNDERGORGE_CAVE_DESCRIPTION = createLocalizationString({
	readable = "In The Undergorge cave.",
	constant = "IN_THE_UNDERGORGE_CAVE_DESCRIPTION",
	export = true,
	text = {
		en = "In |cFFFFD700The Undergorge|r cave.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在|cFFFFD700地下峡谷|r的洞穴中。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, VALSHARAH, {
	timeline = { ADDED_7_0_3_LAUNCH },
	groups = {
		n(TREASURES, {
			o(243323, {	-- Balance Stone
				i(123869),	-- Relic of Elune
			}),
			o_repeated({	-- Elven Treasure Chest
				description = [[~L.THESE_REPEATABLE_CHESTS_SPAWN_ALL_OVER_THE_MAP_DESCRIPTION]],
				groups = {
					o(256789),	-- Elven Treasure Chest
					o(256790),	-- Elven Treasure Chest
					o(257289),	-- Elven Treasure Chest
				},
			}),
			o(243321, {	-- Feral Stone
				i(123868),	-- Relic of Shakama
			}),
			o(242671, {	-- Glimmering Treasure Chest
				questID = 39089,
				coord = { 61.0, 79.2, VALSHARAH },
			}),
			o(242668, {	-- Glimmering Treasure Chest
				questID = 39086,
				coord = { 51.9, 51.6, 642 },	-- Darkpens
			}),
			o(240655, {	-- Glimmering Treasure Chest
				questID = 38390,
				coords = {
					{ 52.4, 51.5, 642 },	-- Darkpens
					{ 53.9, 34.8, VALSHARAH },
				},
			}),
			o(240519, {	-- Small Treasure Chest
				questID = 38893,
				coord = { 46.6, 86.3, VALSHARAH },
				description = IN_THE_UNDERGORGE_CAVE_DESCRIPTION,
			}),
			o(254127, {	-- Small Treasure Chest
				questID = 44136,
				coord = { 62.7, 85.3, VALSHARAH },
			}),
			o(242250, {	-- Small Treasure Chest
				questID = 38864,
				coord = { 54.9, 80.6, VALSHARAH },
			}),
			o(240654, {	-- Small Treasure Chest
				questID = 38389,
				coord = { 63.4, 88.4, VALSHARAH },
			}),
			o(240651, {	-- Small Treasure Chest
				questID = 38386,
				coord = { 67.4, 53.4, VALSHARAH },
			}),
			o(254141, {	-- Small Treasure Chest
				questID = 44139,
				coord = { 63.9, 45.5, VALSHARAH },
			}),
			o(240614, {	-- Small Treasure Chest
				questID = 38369,
				coord = { 40.0, 54.6, VALSHARAH },
			}),
			o(240605, {	-- Small Treasure Chest
				questID = 38355,
				coord = { 64.7, 51.3, VALSHARAH },
			}),
			o(242328, {	-- Small Treasure Chest
				questID = 38886,
				coord = { 49.0, 86.1, VALSHARAH },
			}),
			o(242346, {	-- Small Treasure Chest
				coord = { 60.5, 82.2, VALSHARAH },
			}),
			o(240653, {	-- Small Treasure Chest
				questID = 38388,
				coord = { 51.5, 77.8, VALSHARAH },
			}),
			o(242643, {	-- Small Treasure Chest
				questID = 39070,
				coord = { 63.0, 77.0, VALSHARAH },
			}),
			o(268753, {	-- Small Treasure Chest
				questID = 38277,
				coord = { 46.5, 86.3, VALSHARAH },
			}),
			o(242645, {	-- Small Treasure Chest
				questID = 39072,
				coord = { 56.2, 57.3, VALSHARAH },
			}),
			o(242662, {	-- Small Treasure Chest
				questID = 39079,
				coord = { 38.6, 67.2, VALSHARAH },
			}),
			o(242663, {	-- Small Treasure Chest
				questID = 39080,
				coord = { 38.5, 65.3, VALSHARAH },
			}),
			o(242665, {	-- Small Treasure Chest
				questID = 39083,
				coord = { 45.1, 61.2, VALSHARAH },
			}),
			o(242667, {	-- Small Treasure Chest
				questID = 39085,
				coord = { 41.6, 86.5, 642 },	-- Darkpens
			}),
			o(242669, {	-- Small Treasure Chest
				questID = 39087,
				coord = { 61.6, 73.7, VALSHARAH },
			}),
			o(242642, {	-- Small Treasure Chest
				questID = 39069,
				coord = { 62.8, 70.3, VALSHARAH },
			}),
			o(242242, {	-- Small Treasure Chest
				questID = 38861,
				coord = { 56.0, 83.7, VALSHARAH },
			}),
			o(240608, {	-- Small Treasure Chest
				questID = 38359,
				coord = { 54.4, 74.2, VALSHARAH },
			}),
			o(240619, {	-- Small Treasure Chest
				questID = 38371,
				coord = { 73.8, 32.3, VALSHARAH },
			}),
			o(242646, {	-- Small Treasure Chest
				questID = 39073,
				coord = { 68.3, 40.5, VALSHARAH },
			}),
			o(242660, {	-- Small Treasure Chest
				questID = 39077,
				coord = { 42.6, 58.0, VALSHARAH },
			}),
			o(241773, {	-- Small Treasure Chest
				questID = 38783,
				coord = { 70.2, 57.0, VALSHARAH },
			}),
			o(240609, {	-- Small Treasure Chest
				questID = 38363,
				coord = { 43.4, 75.9, VALSHARAH },
			}),
			o(240612, {	-- Small Treasure Chest
				questID = 38366,
				coord = { 48.7, 73.8, VALSHARAH },
			}),
			o(242675, {	-- Small Treasure Chest
				questID = 39093,
				coord = { 54.2, 70.6, VALSHARAH },
			}),
			o(254126, {	-- Small Treasure Chest
				questID = 44135,
				coord = { 73.8, 54.4, VALSHARAH },
			}),
			o(240657, {	-- Small Treasure Chest
				questID = 38391,
				coord = { 65.8, 79.2, VALSHARAH },
			}),
			o(242446, {	-- Small Treasure Chest
				questID = 38943,
				coord = { 59.9, 72.3, VALSHARAH },
			}),
			o(269061, {	-- Small Treasure Chest
				coord = { 35.7, 65.8, VALSHARAH },
			}),
			o(242647, {	-- Treasure Chest
				questID = 39074,
				coord = { 65.4, 86.3, VALSHARAH },
			}),
			o(254128, {	-- Treasure Chest
				questID = 44138,
				coord = { 43.1, 88.2, VALSHARAH },
			}),
			o(242683, {	-- Treasure Chest
				questID = 39102,
				coord = { 63.3, 74.0, VALSHARAH },
			}),
			o(242678, {	-- Treasure Chest
				questID = 39097,
				coord = { 54.5, 60.5, VALSHARAH },
			}),
			o(242644, {	-- Treasure Chest
				questID = 39071,
				coord = { 62.0, 67.3, VALSHARAH },
			}),
			o(242350, {	-- Treasure Chest
				questID = 38900,
				-- #if AFTER 11.2.7
				isDaily = true,	-- Maybe only daily during remix, and thereafter
				-- #endif
				coord = { 64.5, 85.5, VALSHARAH },
			}),
			o(240652, {	-- Treasure Chest
				questID = 38387,
				coord = { 44.3, 82.6, VALSHARAH },
			}),
			o(242670, {	-- Treasure Chest
				questID = 39088,
				coord = { 61.1, 34.3, VALSHARAH },
			}),
			o(242959, {	-- Treasure Chest
				questID = 39108,
				coord = { 66.5, 41.0, VALSHARAH },
			}),
			o(241767, {	-- Treasure Chest
				questID = 38781,
				coord = { 69.4, 60.0, VALSHARAH },
			}),
			o(242666, {	-- Treasure Chest
				questID = 39084,
				coord = { 43.2, 54.9, VALSHARAH },
			}),
			o(242664, {	-- Treasure Chest
				questID = 39081,
				coord = { 33.8, 58.2, VALSHARAH },
			}),
			o(241772, {	-- Treasure Chest
				questID = 38782,
				coord = { 67.2, 59.3, VALSHARAH },
			}),
		}),
	},
});
