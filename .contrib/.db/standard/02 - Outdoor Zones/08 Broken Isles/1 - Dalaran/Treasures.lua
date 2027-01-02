---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local USED_TO_MOVE_DOG_FROM_YOUR_GARRISON_INTO_DESCRIPTION = createLocalizationString({
	readable = "Used to move Dog from your Garrison into Dalaran.",
	constant = "USED_TO_MOVE_DOG_FROM_YOUR_GARRISON_INTO_DESCRIPTION",
	export = true,
	text = {
		en = "Used to move Dog from your Garrison into Dalaran.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "用于将“小狗”从你的要塞转移到达拉然。",
		-- TODO: tw = "",
	},
});
local ITEM_SPAWNS_SHORTLY_AFTER_MIDNIGHT_ON_SATURDAY_AND_DESCRIPTION = createLocalizationString({
	readable = "Item spawns shortly after midnight on Saturday and stays up for 2 hours (during the Sat...",
	constant = "ITEM_SPAWNS_SHORTLY_AFTER_MIDNIGHT_ON_SATURDAY_AND_DESCRIPTION",
	export = true,
	text = {
		en = "Item spawns shortly after midnight on Saturday and stays up for 2 hours (during the Saturday to Sunday transition). To find this chest you go to the upper level of the |cFFFFD700Photonic Playground|r, which is connected to the toy shop (you will know it's the right area if you see |cFFFFD700Shandy Glossgleam|r there with his pool). You will either want to fly past |cFFFFD700Shandy Glossgleam|r or go up the stairs to reach the area. Once you walk in you will see the chest in between a white chair and a brown chair.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品会在周六午夜过后不久刷新，并持续存在2小时（周六到周日的过渡期间）。要找到这个宝箱，请前往|cFFFFD700光子游乐场|r的上层，那里与玩具店相连（如果你在那里看到带着水池的|cFFFFD700珊迪·亮闪闪|r，就说明找对地方了）。你需要飞过|cFFFFD700珊迪·亮闪闪|r，或者走上楼梯才能到达该区域。走进去后，你会看到宝箱位于一把白色椅子和一把棕色椅子之间。",
		-- TODO: tw = "",
	},
});
local ITEM_IS_SITTING_ON_A_TABLE_UPSTAIRS_IN_DESCRIPTION = createLocalizationString({
	readable = "Item is sitting on a table upstairs in The Legerdemain Lounge.",
	constant = "ITEM_IS_SITTING_ON_A_TABLE_UPSTAIRS_IN_DESCRIPTION",
	export = true,
	text = {
		en = "Item is sitting on a table upstairs in The Legerdemain Lounge.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "物品放在诡术酒廊楼上的一张桌子上。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, LEGION_DALARAN, {
	n(TREASURES, {
		o(248854, {	-- Desmond's Lockbox
			questID = 41929,
			coord = { 28.7, 64.4, LEGION_DALARAN },
			classes = { ROGUE },
		}),
		o(269037, {	-- Loose Pebble
			description = USED_TO_MOVE_DOG_FROM_YOUR_GARRISON_INTO_DESCRIPTION,
			coords = {
				{ 37.9, 29.0, LEGION_DALARAN },
				{ 41.1, 54.3, LEGION_DALARAN },
				{ 42.9, 43.2, LEGION_DALARAN },	-- unconf.
				{ 44.0, 17.4, LEGION_DALARAN },
				{ 46.5, 53.5, LEGION_DALARAN },
				{ 47.6, 28.9, LEGION_DALARAN },	-- unconf.
				{ 49.0, 70.3, LEGION_DALARAN },	-- unconf.
				{ 52.0, 61.8, LEGION_DALARAN },
				{ 54.2, 40.5, LEGION_DALARAN },
				{ 54.9, 52.5, LEGION_DALARAN },
			},
			groups = {
				i(147420),	-- Pebble
			},
		}),
		o(247797, {	-- Lost Mail
			coord = { 38.6, 48.6, LEGION_DALARAN },
			maps = { LEGION_THE_UNDERBELLY, AEGWYNNS_GALLERY },
			timeline = { ADDED_7_2_5 },
			groups = {
				i(134859),	-- Lost Mail (QS!)
			},
		}),
		o(244965, {	-- Sheddle's Chest
			description = ITEM_SPAWNS_SHORTLY_AFTER_MIDNIGHT_ON_SATURDAY_AND_DESCRIPTION,
			coord = { 45.1, 46.9, LEGION_DALARAN },
			icon = 1001980,
			groups = {
				i(129055),	-- Shoe Shine Kit (TOY!)
			},
		}),
		o(257999, {	-- Technique: Tome of the Tranquil Mind
			requireSkill = INSCRIPTION,
			coord = { 41.34, 36.05, 625 },
			groups = {
				i(141447),	-- Technique: Tome of the Tranquil Mind (RECIPE!)
			},
		}),
		o(252331, {	-- Traveler Pepe
			coords = {
				{ 34.1, 49.4, LEGION_DALARAN },
				{ 42.3, 57.5, LEGION_DALARAN },	-- Near Fruit Vendor
				{ 48.0, 58.0, LEGION_DALARAN },	-- Stairs to Curiositiese & Moore
				{ 47.7, 32.3, LEGION_DALARAN },	-- Magus Commerce Exchange well
				{ 47.3, 37.6, LEGION_DALARAN },	-- Legerdemain Lounge
				{ 40.0, 28.0, LEGION_DALARAN },	-- Things of the Past
				{ 42.0, 19.0, LEGION_DALARAN },	-- Antonidas Memoria
				{ 36.0, 37.0, LEGION_DALARAN },	-- Angelique Butler (First Aid Shop)
				{ 72.7, 52.2, LEGION_DALARAN },	-- Rock by Flightmaster
			},
			groups = {
				i(139632),	-- A Tiny Pair of Goggles (Pepe!)
				ach(10770),	-- The Tangerine Traveler
			},
		}),
		o(266851, {	-- Wand of Simulated Life
			description = ITEM_IS_SITTING_ON_A_TABLE_UPSTAIRS_IN_DESCRIPTION,
			icon = 133836,
			coord = { 47.8, 41.5, LEGION_DALARAN },
			timeline = { ADDED_7_1_0 },
			groups = { i(143534) },	-- Wand of Simulated Life (TOY!)
		}),
	}),
});
