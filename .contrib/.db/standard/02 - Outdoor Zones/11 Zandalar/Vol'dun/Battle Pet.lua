---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local BEST_FOUND_AROUND_THE_COASTLINE_OF_VOLDUN_CAN_DESCRIPTION = createLocalizationString({
	readable = "Best found around the coastline of Vol'dun. Can also be found in Tiragarde, best spot i...",
	constant = "BEST_FOUND_AROUND_THE_COASTLINE_OF_VOLDUN_CAN_DESCRIPTION",
	export = true,
	text = {
		en = "Best found around the coastline of Vol'dun. Can also be found in Tiragarde, best spot is East-ish of Bridgeport.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "最容易在沃顿的海岸线一带找到。也可以在提拉加德海峡找到，最佳位置在桥港偏东一带。",
		-- TODO: tw = "",
	},
});
local THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION = createLocalizationString({
	readable = "These parts are found during the Vol'dun Assault/Incursion in the \"Loose Parts\" contain...",
	constant = "THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION",
	export = true,
	text = {
		en = "These parts are found during the Vol'dun Assault/Incursion in the \"Loose Parts\" container. To influence your robot to win you will want to hand in \"Alkalescent Salt\" which are also used for the World Quest \"Battle Bots\".",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些零件可在沃顿突袭/入侵期间的“散落零件”容器中找到。想让你的机器人获胜，需要上交“碱性盐”，它也可用于世界任务“战斗机器人”。",
		-- TODO: tw = "",
	},
});

maproot(ZANDALAR, VOLDUN, {
	timeline = { ADDED_8_0_1 },
	groups = {
		filter(BATTLE_PETS, {
			sym = {{"select","speciesID",
				2388,	-- Bloodfever Tarantula (PET!)
				2390,	-- Leafy Flutterwing (PET!)
				2392,	-- Young Sand Sifter (PET!)
			}},
			groups = {
				pet(2399, {	-- Hermit Crab (PET!)
					description = BEST_FOUND_AROUND_THE_COASTLINE_OF_VOLDUN_CAN_DESCRIPTION,
				}),
				o(311903, {	-- Loose Parts (A)
					icon = 1405815,
					timeline = { ADDED_8_1_0 },
					races = ALLIANCE_ONLY,
					coord = { 41.69, 42.54, VOLDUN },	-- Location chest spawns
					groups = {
						i(166734, {	-- Banana-Shaped Power Cell
							description = THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION,
							races = ALLIANCE_ONLY,
						}),
						i(166732, {	-- Bludgeoning-Resistant Chest Reinforcer
							description = THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION,
							races = ALLIANCE_ONLY,
						}),
						i(166733, {	-- Steel-Plated Primate Exoskeleton
							description = THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION,
						}),
						i(166715, {	-- Rebuilt Gorilla Bot (PET!)
							cost = {
								{ "i", 166734, 1 },	-- Banana-Shaped Power Cell
								{ "i", 166732, 1 },	-- Bludgeoning-Resistant Chest Reinforcer
								{ "i", 166733, 1 },	-- Steel-Plated Primate Exoskeleton
							},
						}),
					},
				}),
				o(311902, {	-- Loose Parts (H)
					icon = 1405815,
					timeline = { ADDED_8_1_0 },
					races = HORDE_ONLY,
					coord = { 41.69, 42.54, VOLDUN },	-- Location chest spawns
					groups = {
						i(166737, {	-- Handful of Glass Spider Eyes
							description = THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION,
							races = HORDE_ONLY,
						}),
						i(166735, {	-- Mecha-Spinneret
							description = THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION,
							races = HORDE_ONLY,
						}),
						i(166738, {	-- Steel-Plated Arachnid Exoskeleton
							description = THESE_PARTS_ARE_FOUND_DURING_THE_VOLDUN_ASSAULT_DESCRIPTION,
						}),
						i(166723, {	-- Rebuilt Mechanical Spider (PET!)
							cost = {
								{ "i", 166737, 1 },	-- Handful of Glass Spider Eyes
								{ "i", 166735, 1 },	-- Mecha-Spinneret
								{ "i", 166738, 1 },	-- Steel-Plated Arachnid Exoskeleton
							},
							-- Note!! The description we want to use will be on the parts because we don't want it written on the item!  See below.
						}),
					},
				}),
			},
		}),
	},
});
