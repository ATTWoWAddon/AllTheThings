---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THE_ONLY_WAY_TO_LOOT_THIS_TREASURE_IS_DESCRIPTION = createLocalizationString({
	readable = "The only way to loot this treasure is if you jump from the balcony above and loot it be...",
	constant = "THE_ONLY_WAY_TO_LOOT_THIS_TREASURE_IS_DESCRIPTION",
	export = true,
	text = {
		en = "The only way to loot this treasure is if you jump from the balcony above and loot it before Squallfins kill you.\nYou WILL die in the process.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "拾取此宝藏的唯一方法是，从上方阳台跳下，并在被狂风鳍鱼人杀死之前拾取它。\n在此过程中你必死无疑。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.ISLE_OF_QUELDANAS, {
	n(TREASURES, bubbleDownSelf({
		sourceQuest = 86806,	-- Luminous Wings
		-- Exo Note: Treasures become visible after accepting 'The Gate' (86807).
		lockCriteria = { 1, "questID", 86852 },	-- Light's Last Stand
	}, {
		o(555178, {	-- Artisan's Cache
			coord = { 38.4, 33.0, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			questID = 92620,
		}),
		o(577796, {	-- Artisan's Cache
			coord = { 54.2, 23.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			questID = 92621,
		}),
		o(577797, {	-- Artisan's Cache
			coord = { 35.5, 29.3, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			questID = 92622,
		}),
		o(577798, {	-- Artisan's Cache
			coord = { 58.8, 35.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			questID = 92623,
		}),
		o(577799, {	-- Artisan's Cache
			description = THE_ONLY_WAY_TO_LOOT_THIS_TREASURE_IS_DESCRIPTION,
			coord = { 63.8, 34.5, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			questID = 92624,
		}),
		o(577800, {	-- Artisan's Cache
			coord = { 38.5, 22.9, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			questID = 92625,
		}),
		o(621669, {	-- Artisan's Cache
			coord = { 48.9, 21.8, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			questID = 94830,
		}),
	})),
});
