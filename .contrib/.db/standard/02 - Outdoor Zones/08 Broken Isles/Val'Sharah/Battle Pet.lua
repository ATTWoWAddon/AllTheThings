---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local BEST_FOUND_AROUND_NW_MOONCLAW_VALE_DESCRIPTION = createLocalizationString({
	readable = "Best found around NW Moonclaw Vale.",
	constant = "BEST_FOUND_AROUND_NW_MOONCLAW_VALE_DESCRIPTION",
	export = true,
	text = {
		en = "Best found around NW Moonclaw Vale.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "最好在月爪谷西北部附近寻找。",
		-- TODO: tw = "",
	},
});
local FOUND_AROUND_THE_GRASSY_AREA_IN_SOUTHERN_VALSHARAH_DESCRIPTION = createLocalizationString({
	readable = "Found around the grassy area in southern Val'Sharah.",
	constant = "FOUND_AROUND_THE_GRASSY_AREA_IN_SOUTHERN_VALSHARAH_DESCRIPTION",
	export = true,
	text = {
		en = "Found around the grassy area in southern Val'Sharah.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在瓦尔莎拉南部的草地区域附近找到。",
		-- TODO: tw = "",
	},
});
local FOUND_IN_THE_AREA_AROUND_GIVEN_COORD_AROUND_DESCRIPTION = createLocalizationString({
	readable = "Found in the area around given coord, around the pond.",
	constant = "FOUND_IN_THE_AREA_AROUND_GIVEN_COORD_AROUND_DESCRIPTION",
	export = true,
	text = {
		en = "Found in the area around given coord, around the pond.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在所示坐标附近的区域找到，就在池塘周围。",
		-- TODO: tw = "",
	},
});
local FOUND_AROUND_THE_LARGE_NIGHTMARE_AREA_DESCRIPTION = createLocalizationString({
	readable = "Found around the large nightmare area.",
	constant = "FOUND_AROUND_THE_LARGE_NIGHTMARE_AREA_DESCRIPTION",
	export = true,
	text = {
		en = "Found around the large nightmare area.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在广阔的梦魇区域附近找到。",
		-- TODO: tw = "",
	},
});
local MAY_BE_DIFFICULT_TO_FIND_CAN_BE_FOUND_DESCRIPTION = createLocalizationString({
	readable = "May be difficult to find. Can be found in the grassy area in southern Val'Sharah.",
	constant = "MAY_BE_DIFFICULT_TO_FIND_CAN_BE_FOUND_DESCRIPTION",
	export = true,
	text = {
		en = "May be difficult to find. Can be found in the grassy area in southern Val'Sharah.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可能很难找到。可在瓦尔莎拉南部的草地区域发现。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, VALSHARAH, {
	timeline = { ADDED_7_0_3_LAUNCH },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			sym = {{"select","speciesID",
				398,	-- Black Rat (PET!)
				393,	-- Cockroach (PET!)
				396,	-- Dusk Spiderling (PET!)
				479,	-- Elfin Rabbit (PET!)
				397,	-- Skunk (PET!)
				1736,	-- Slithering Brownscale (PET!)
				379,	-- Squirrel (PET!)
			}},
			groups = {
				pet(1738, {	-- Auburn Ringtail (PET!)
					description = BEST_FOUND_AROUND_NW_MOONCLAW_VALE_DESCRIPTION,
				}),
				pet(380, {	-- Bucktooth Flapper (PET!)
					coord = { 53.2, 46.6, VALSHARAH },
				}),
				pet(1913, {	-- Gleamhoof Fawn (PET!)
					description = FOUND_AROUND_THE_GRASSY_AREA_IN_SOUTHERN_VALSHARAH_DESCRIPTION,
				}),
				pet(1734, {	-- Shimmering Aquafly (PET!)
					description = FOUND_IN_THE_AREA_AROUND_GIVEN_COORD_AROUND_DESCRIPTION,
					coord = { 54.0, 83.0, VALSHARAH },
				}),
				pet(1739, {	-- Spring Strider (PET!)
					coord = { 46.8, 70.2, VALSHARAH },
				}),
				pet(1735, {	-- Terror Larva (PET!)
					description = FOUND_AROUND_THE_LARGE_NIGHTMARE_AREA_DESCRIPTION,
				}),
				pet(1737, {	-- Vale Flitter (PET!)
					description = MAY_BE_DIFFICULT_TO_FIND_CAN_BE_FOUND_DESCRIPTION
				}),
			},
		})),
	},
});
