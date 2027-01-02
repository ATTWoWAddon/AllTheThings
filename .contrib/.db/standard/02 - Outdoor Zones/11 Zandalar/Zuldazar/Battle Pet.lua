---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FOUND_COMMONLY_ON_THE_SHORELINES_OF_TUSK_ISLE_DESCRIPTION = createLocalizationString({
	readable = "Found commonly on the shorelines of Tusk Isle and Isle of Fang, islands south of Zuldazar.",
	constant = "FOUND_COMMONLY_ON_THE_SHORELINES_OF_TUSK_ISLE_DESCRIPTION",
	export = true,
	text = {
		en = "Found commonly on the shorelines of Tusk Isle and Isle of Fang, islands south of Zuldazar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "常见于祖达萨以南的獠牙岛和尖牙岛的海岸线上。",
		-- TODO: tw = "",
	},
});
local FOUND_AT_THE_COORD_IN_ATALDAZAR_AREA_AS_DESCRIPTION = createLocalizationString({
	readable = "Found at the coord in Atal'Dazar area, as well as alongside Barrier Hermits.",
	constant = "FOUND_AT_THE_COORD_IN_ATALDAZAR_AREA_AS_DESCRIPTION",
	export = true,
	text = {
		en = "Found at the coord in Atal'Dazar area, as well as alongside Barrier Hermits.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在阿塔达萨区域的坐标处找到，也可在屏障寄居蟹旁找到。",
		-- TODO: tw = "",
	},
});
local FOUND_MOSLY_ALONG_WALKWAYS_IN_EAST_ZULDAZAR_DESCRIPTION = createLocalizationString({
	readable = "Found mosly along walkways in east Zuldazar.",
	constant = "FOUND_MOSLY_ALONG_WALKWAYS_IN_EAST_ZULDAZAR_DESCRIPTION",
	export = true,
	text = {
		en = "Found mosly along walkways in east Zuldazar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "主要分布在祖达萨东部的步道沿线。",
		-- TODO: tw = "",
	},
});
local FOUND_ON_THE_SW_COASTS_OF_TUSK_ISLE_DESCRIPTION = createLocalizationString({
	readable = "Found on the SW coasts of Tusk Isle and Isle of Fang, may be easier to find as a backline.",
	constant = "FOUND_ON_THE_SW_COASTS_OF_TUSK_ISLE_DESCRIPTION",
	export = true,
	text = {
		en = "Found on the SW coasts of Tusk Isle and Isle of Fang, may be easier to find as a backline.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在獠牙岛和尖牙岛的西南海岸找到；在附近发起宠物对战时，可能更容易在敌方后排遇到它。",
		-- TODO: tw = "",
	},
});

maproot(ZANDALAR, ZULDAZAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			pet(2537, {	-- Baby Zandalari Raptor (PET!)
				coord = { 71.2, 41.2, ZULDAZAR },
				timeline = { ADDED_8_1_0 },
			}),
			pet(2385, {	-- Barrier Hermit (PET!)
				description = FOUND_COMMONLY_ON_THE_SHORELINES_OF_TUSK_ISLE_DESCRIPTION
			}),
			pet(2387, {	-- Golden Beetle (PET!)
				description = FOUND_AT_THE_COORD_IN_ATALDAZAR_AREA_AS_DESCRIPTION,
				coord = { 42.8, 39.2, ZULDAZAR },
			}),
			pet(2390, {	-- Leafy Flutterwing (PET!)
				description = FOUND_MOSLY_ALONG_WALKWAYS_IN_EAST_ZULDAZAR_DESCRIPTION,
				coords = {
					{ 77.0, 14.8, ZULDAZAR },
					{ 72.6, 20.2, ZULDAZAR },
					{ 71.6, 29.8, ZULDAZAR },
					{ 71.6, 39.0, ZULDAZAR },
					{ 79.6, 46.2, ZULDAZAR },
				},
			}),
			pet(2384, {	-- Shore Butterfly (PET!)
				description = FOUND_ON_THE_SW_COASTS_OF_TUSK_ISLE_DESCRIPTION,
				coords = {
					{ 60.2, 75.8, ZULDAZAR },
					{ 59.4, 79.6, ZULDAZAR },
					{ 54.6, 89.6, ZULDAZAR },
					{ 56.8, 95.4, ZULDAZAR },
				},
			}),
		})),
	},
});
