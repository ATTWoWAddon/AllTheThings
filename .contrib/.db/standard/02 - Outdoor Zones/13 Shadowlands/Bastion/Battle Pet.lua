---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local INSIDE_ONE_OF_THE_CARTELS_CONTAINMENT_UNITS_NEXT_DESCRIPTION = createLocalizationString({
	readable = "Inside one of the cartel's containment units, next to a few other Bastion animals. The...",
	constant = "INSIDE_ONE_OF_THE_CARTELS_CONTAINMENT_UNITS_NEXT_DESCRIPTION",
	export = true,
	text = {
		en = "Inside one of the cartel's containment units, next to a few other Bastion animals. The pet's respawn time is less than 5 minutes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在某个财团的收容装置内，旁边还有几只其他晋升堡垒动物。这只宠物的刷新时间不到5分钟。",
		-- TODO: tw = "",
	},
});
local FOUND_MOSTLY_AROUND_THESE_FEW_COORDS_DESCRIPTION = createLocalizationString({
	readable = "Found mostly around these few coords.",
	constant = "FOUND_MOSTLY_AROUND_THESE_FEW_COORDS_DESCRIPTION",
	export = true,
	text = {
		en = "Found mostly around these few coords.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "主要在这几个坐标附近出现。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, BASTION, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			pet(2936),	-- Copperfur Kit (PET!)
			pet(2926, {	-- Fledgling Teroclaw (PET!)
				description = INSIDE_ONE_OF_THE_CARTELS_CONTAINMENT_UNITS_NEXT_DESCRIPTION,
				coord = { 31.6, 34.1, BASTION },
			}),
			pet(2927),	-- Fluttering Glimmerfly (PET!)
			pet(2930, {	-- Glimmerpool Hatchling (PET!)
				description = FOUND_MOSTLY_AROUND_THESE_FEW_COORDS_DESCRIPTION,
				coords = {
					{ 53.8, 32.8, BASTION },
					{ 49.6, 62.0, BASTION },
					{ 46.0, 34.0, BASTION },
					{ 44.8, 29.8, BASTION },
				},
			}),
			pet(2937),	-- Rustfur Kit (PET!)
			pet(2929),	-- Vibrant Glimmerfly (PET!)
			pet(2939, {	-- Wader Chick (PET!)
				description = FOUND_MOSTLY_AROUND_THESE_FEW_COORDS_DESCRIPTION,
				coords = {
					{ 54.2, 80.8, BASTION },
					{ 53.4, 76.6, BASTION },
					{ 53.4, 72.4, BASTION },
				},
			}),
			pet(2943),	-- Wild Etherwyrm (PET!)
		})),
	},
});
