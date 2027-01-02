---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local INTERACT_WITH_BLACK_BLOOD_EXTRACTOR_OBJECTS_IN_AREA_DESCRIPTION = createLocalizationString({
	readable = "Interact with Black Blood Extractor objects in area until you reach at least 10x Unseem...",
	constant = "INTERACT_WITH_BLACK_BLOOD_EXTRACTOR_OBJECTS_IN_AREA_DESCRIPTION",
	export = true,
	text = {
		en = "Interact with Black Blood Extractor objects in area until you reach at least 10x Unseeming Shift debuff to see this pet.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与区域内的黑血提取器物件互动，直到获得至少10层“无明异变”减益效果，才能看到这只宠物。",
		-- TODO: tw = "",
	},
});
local IT_CAN_BE_FOUND_BOTH_AS_A_FRONTLINE_DESCRIPTION = createLocalizationString({
	readable = "It can be found both as a frontline and a backline pet in battles throughout Azj-Kahet.",
	constant = "IT_CAN_BE_FOUND_BOTH_AS_A_FRONTLINE_DESCRIPTION",
	export = true,
	text = {
		en = "It can be found both as a frontline and a backline pet in battles throughout Azj-Kahet.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在艾基-卡赫特各处的对战中，它可以作为前排或后排宠物出现。",
		-- TODO: tw = "",
	},
});
local INTERACT_WITH_BLACK_BLOOD_EXTRACTOR_OBJECTS_IN_AREA_9D833_DESCRIPTION = createLocalizationString({
	readable = "Interact with Black Blood Extractor objects in area until you reach at least 10x Unseem...",
	constant = "INTERACT_WITH_BLACK_BLOOD_EXTRACTOR_OBJECTS_IN_AREA_9D833_DESCRIPTION",
	export = true,
	text = {
		en = "Interact with Black Blood Extractor objects in area until you reach at least 10x Unseeming Shift debuff to see this pet. Can also be found as a backline pet around the zone.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与区域内的黑血提取器物件互动，直到获得至少10层“无明异变”减益效果，才能看到这只宠物。也可以在该区域各处作为后排宠物找到。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, AZJ_KAHET, {
	petbattle(filter(BATTLE_PETS, {
		sym = {{"select","speciesID",
			4456,	-- Arachnoid Hatchling (PET!)
			4515,	-- Azure Flickerfly (PET!)
			4499,	-- Common Ploughworm (PET!)
			4498,	-- Ebon Ploughworm (PET!)
			4510,	-- Winged Arachnoid (PET!)
		}},
		groups = {
			pet(4471, {	-- Aubergine Scootlefish (PET!)
				coords = {
					{ 59.7, 70.2, AZJ_KAHET },
					{ 37.4, 54.2, AZJ_KAHET },
					{ 43.5, 64.2, AZJ_KAHET },
				},
			}),
			pet(4480, {	-- Shadowy Oozeling (PET!)
				description = INTERACT_WITH_BLACK_BLOOD_EXTRACTOR_OBJECTS_IN_AREA_DESCRIPTION,
				coord = { 63.6, 85.1, AZJ_KAHET },
			}),
			pet(3550, {	-- Undermoth (PET!)
				description = [[~L.BACKLINE_PET_ONLY_DESCRIPTION]],
				maps = { AZJ_KAHET },
			}),
			pet(4477, {	-- Verdant Scootlefish (PET!)
				coords = {
					{ 38.5, 56.1, AZJ_KAHET },
					{ 40.0, 61.3, AZJ_KAHET },
					{ 44.3, 65.0, AZJ_KAHET },
				},
			}),
			pet(4483, {	-- Vile Bloodtick (PET!)
				description = IT_CAN_BE_FOUND_BOTH_AS_A_FRONTLINE_DESCRIPTION,
				coord = { 57.3, 63.7, AZJ_KAHET },
			}),
			pet(4481, {	-- Voidling Ooze (PET!)
				description = INTERACT_WITH_BLACK_BLOOD_EXTRACTOR_OBJECTS_IN_AREA_9D833_DESCRIPTION,
				coord = { 61.0, 74.8, AZJ_KAHET },
			}),
		},
	})),
});
