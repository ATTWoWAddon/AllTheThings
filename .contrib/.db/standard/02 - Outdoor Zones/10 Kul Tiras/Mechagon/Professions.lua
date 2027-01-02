---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CAN_BE_CAUGHT_NEAR_DANIELLE_THOUGH_ITS_LIKELY_DESCRIPTION = createLocalizationString({
	readable = "Can be caught near Danielle, though it's likely they can be caught anywhere along the c...",
	constant = "CAN_BE_CAUGHT_NEAR_DANIELLE_THOUGH_ITS_LIKELY_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught near Danielle, though it's likely they can be caught anywhere along the coast of the island.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在丹妮尔附近捕获，不过它们很可能在该岛海岸线的任何地方都能捕获到。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_ANYWHERE_ON_THE_ISLAND_DESCRIPTION = createLocalizationString({
	readable = "Can be caught anywhere on the island.",
	constant = "CAN_BE_CAUGHT_ANYWHERE_ON_THE_ISLAND_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught anywhere on the island.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在岛上的任何地方捕获。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_AT_THE_WATERFALL_DESCRIPTION = createLocalizationString({
	readable = "Can be caught at the waterfall - 47.37.",
	constant = "CAN_BE_CAUGHT_AT_THE_WATERFALL_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught at the waterfall - 47.37.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在瀑布处捕获——47.37。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_SOUTH_OF_RUSTBOLT_DESCRIPTION = createLocalizationString({
	readable = "Can be caught south of Rustbolt - 79.49",
	constant = "CAN_BE_CAUGHT_SOUTH_OF_RUSTBOLT_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught south of Rustbolt - 79.49",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在锈栓镇以南捕获——79.49。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_AT_THE_POND_NEAR_THE_DESCRIPTION = createLocalizationString({
	readable = "Can be caught at the pond near the waterfall - 56.32",
	constant = "CAN_BE_CAUGHT_AT_THE_POND_NEAR_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught at the pond near the waterfall - 56.32",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在瀑布附近的池塘捕获——56.32。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_IN_THE_CAVE_NEAR_THE_DESCRIPTION = createLocalizationString({
	readable = "Can be caught in the cave near the waterfall - 59.24",
	constant = "CAN_BE_CAUGHT_IN_THE_CAVE_NEAR_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught in the cave near the waterfall - 59.24",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在瀑布附近的洞穴捕获——59.24。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_IN_THE_OIL_POND_IN_DESCRIPTION = createLocalizationString({
	readable = "Can be caught in the oil pond in the middle - 66.52",
	constant = "CAN_BE_CAUGHT_IN_THE_OIL_POND_IN_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught in the oil pond in the middle - 66.52",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在中间的油池捕获——66.52。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_IN_THE_FAR_SOUTHEAST_DESCRIPTION = createLocalizationString({
	readable = "Can be caught in the far southeast - 83.74",
	constant = "CAN_BE_CAUGHT_IN_THE_FAR_SOUTHEAST_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught in the far southeast - 83.74",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在最东南部捕获——83.74。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_IN_THE_FAR_SOUTHWEST_DESCRIPTION = createLocalizationString({
	readable = "Can be caught in the far southwest - 25.77",
	constant = "CAN_BE_CAUGHT_IN_THE_FAR_SOUTHWEST_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught in the far southwest - 25.77",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以在最西南部捕获——25.77。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, MECHAGON, {
	timeline = { ADDED_8_2_0 },
	groups = {
		n(PROFESSIONS, {
			prof(FISHING, {
				n(QUESTS, sharedData({
					isDaily = true,
				},{
					q(55311, {	-- Energized Lightning Cod
						qs = 167661,	-- Energized Lightning Cod (QS!)
					}),
					q(55312, {	-- Solarsprocket Barbel
						qs = 167662,	-- Solarsprocket Barbel (QS!)
					}),
					q(55305, {	-- Bolted Steelhead
						qs = 167655,	-- Bolted Steelhead (QS!)
					}),
					q(55313, {	-- Tasty Steelfin
						qs = 167663,	-- Tasty Steelfin (QS!)
					}),
					q(55299, {	-- Bottom Feeding Stinkfish
						qs = 167654,	-- Bottom Feeding Stinkfish (QS!)
					}),
					q(55306, {	-- Pond Hopping Springfish
						qs = 167656,	-- Pond Hopping Springfish (QS!)
					}),
					q(55307, {	-- Shadowy Cave Eel
						qs = 167657,	-- Shadowy Cave Eel (QS!)
					}),
					q(55310, {	-- Sludge-fouled Carp
						qs = 167660,	-- Sludge-fouled Carp (QS!)
					}),
					q(55309, {	-- Spitting Clownfish
						qs = 167659,	-- Spitting Clownfish (QS!)
					}),
					q(55308, {	-- Mechanical Blowfish
						qs = 167658,	-- Mechanical Blowfish (QS!)
					}),
				})),
				n(ZONE_DROPS, {
					i(167661, {	-- Energized Lightning Cod
						description = CAN_BE_CAUGHT_NEAR_DANIELLE_THOUGH_ITS_LIKELY_DESCRIPTION,
					}),
					i(167562),	-- Ionized Minnow
					i(168262),	-- Sentry Fish
					i(167662, {	-- Solarsprocket Barbel
						description = CAN_BE_CAUGHT_ANYWHERE_ON_THE_ISLAND_DESCRIPTION,
					}),
					i(167655, {	-- Bolted Steelhead
						description = CAN_BE_CAUGHT_ANYWHERE_ON_THE_ISLAND_DESCRIPTION,
					}),
					i(167663, {	-- Tasty Steelfin
						description = CAN_BE_CAUGHT_AT_THE_WATERFALL_DESCRIPTION,
						coord = { 47.0, 37.0, MECHAGON },
					}),
					i(167654, {	-- Bottom Feeding Stinkfish
						description = CAN_BE_CAUGHT_SOUTH_OF_RUSTBOLT_DESCRIPTION,
						coord = { 79.0, 49.0, MECHAGON },
					}),
					i(167656, {	-- Pond Hopping Springfish
						description = CAN_BE_CAUGHT_AT_THE_POND_NEAR_THE_DESCRIPTION,
						coord = { 56.0, 32.0, MECHAGON },
					}),
					i(167657, {	-- Shadowy Cave Eel
						description = CAN_BE_CAUGHT_IN_THE_CAVE_NEAR_THE_DESCRIPTION,
						coord = { 59.0, 24.0, MECHAGON },
					}),
					i(167660, {	-- Sludge-fouled Carp
						description = CAN_BE_CAUGHT_IN_THE_OIL_POND_IN_DESCRIPTION,
						coord = { 66.0, 52.0, MECHAGON },
					}),
					i(167659, {	-- Spitting Clownfish
						description = CAN_BE_CAUGHT_IN_THE_FAR_SOUTHEAST_DESCRIPTION,
						coord = { 83.0, 74.0, MECHAGON },
					}),
					i(167658, {	-- Mechanical Blowfish
						description = CAN_BE_CAUGHT_IN_THE_FAR_SOUTHWEST_DESCRIPTION,
						coord = { 25.0, 77.0, MECHAGON },
					}),
				}),
			}),
		}),
	},
});
