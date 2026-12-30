---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FARM_LAVASLURPERS_AND_BASALT_SHELLS_FOR_EMPTY_MAGMA_DESCRIPTION = createLocalizationString({
	readable = "Farm Lavaslurpers and Basalt Shells for Empty Magma Shell in the area around the first...",
	constant = "FARM_LAVASLURPERS_AND_BASALT_SHELLS_FOR_EMPTY_MAGMA_DESCRIPTION",
	export = true,
	text = {
		en = "Farm Lavaslurpers and Basalt Shells for Empty Magma Shell in the area around the first waypoint. Go to the second waypoint and click on the Empowered Snail to get the Magmashell mount. You will need to survive the lava.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在第一个路径点周围区域刷熔岩吞噬者和玄武岩壳，获取空岩浆壳。前往第二个路径点并点击强化蜗牛，即可获得岩浆壳坐骑。你需要能在岩浆中存活。",
		-- TODO: tw = "",
	},
});
local CAN_ONLY_BE_LOOTED_WHILE_DEAD_FOUND_WITHIN_DESCRIPTION = createLocalizationString({
	readable = "Can only be looted while dead. Found within bubbles of air underwater at the Hissing Gr...",
	constant = "CAN_ONLY_BE_LOOTED_WHILE_DEAD_FOUND_WITHIN_DESCRIPTION",
	export = true,
	text = {
		en = "Can only be looted while dead. Found within bubbles of air underwater at the Hissing Grotto north of the Obsidian Citadel in the Waking Shores.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只能在死亡状态下拾取。可在觉醒海岸黑曜石堡垒以北的嘶鸣石窟的水下气泡中找到。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THE_WAKING_SHORES, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(SPECIAL, {
			o(377899, {	-- Hidden Hornswog Hostage
				coord = { 64.9, 69.6, THE_WAKING_SHORES },
				questID = 67048,
				groups = {
					i(199916),	-- Roseate Hopper (PET!)
				},
			}),
			i(200063, {	-- Observant Riddle "Treat"
				cost = {
					{ "i", 200065, 1 },	-- 1x Adventurer's Lost Soap Bar
					{ "i", 200064, 1 },	-- 1x Marmoni's Prize
					{ "i", 200066, 1 },	-- 1x Well-Preserved Bone
				},
			}),
			n(192362, {	-- Possessive Hornswog
				coord = { 64.9, 69.6, THE_WAKING_SHORES },
				questID = 70864,
				cost = { { "i", 200063, 1 } },	-- 1x Observant Riddle "Treat"
			}),
			i(192777, {	-- Magmashell (MOUNT!)
				description = FARM_LAVASLURPERS_AND_BASALT_SHELLS_FOR_EMPTY_MAGMA_DESCRIPTION,
				cost = { { "i", 201883, 1 } },	-- 1x Empty Magma Shell
				crs = {
					193138,	-- Lavaslurper
					193139,	-- Basalt Shell
					199010,	-- Empowered Snail
				},
				coords = {
					{ 71.8, 25.1, THE_WAKING_SHORES },	-- farm spot
					{ 71.0, 25.0, THE_WAKING_SHORES },	-- Empowered Snail
				},
			}),
			n(191476, {	-- Searing Flame Harchek
				coord = { 32.2, 68.6, THE_WAKING_SHORES },
				groups = {
					i(195881),	-- Recipe: Charred Hornswog Steaks (RECIPE!)
				},
			}),
			i(198044, {	-- Whirlwind Wine
				crs = {
					187494,	-- Rampaging Wind
				},
				cost = { { "i", 198047, 1 } },	-- 1x Kul Tiran Red
			}),
			i(200638, {	-- Bubblefilled Flounder
				description = CAN_ONLY_BE_LOOTED_WHILE_DEAD_FOUND_WITHIN_DESCRIPTION,
				coord = { 19.4, 36.3, THE_WAKING_SHORES },
			}),
		}),
	},
});
