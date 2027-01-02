---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FOUND_COMMONLY_IN_THE_HOUSE_OF_CONSTRUCTS_AND_DESCRIPTION = createLocalizationString({
	readable = "Found commonly in the House of Constructs and northeast of Theatre of Pain.",
	constant = "FOUND_COMMONLY_IN_THE_HOUSE_OF_CONSTRUCTS_AND_DESCRIPTION",
	export = true,
	text = {
		en = "Found commonly in the House of Constructs and northeast of Theatre of Pain.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "常见于造物密院以及伤逝剧场的东北方。",
		-- TODO: tw = "",
	},
});
local FOUND_CLOSE_TO_THESE_FEW_COORDS_DESCRIPTION = createLocalizationString({
	readable = "Found close to these few coords.",
	constant = "FOUND_CLOSE_TO_THESE_FEW_COORDS_DESCRIPTION",
	export = true,
	text = {
		en = "Found close to these few coords.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通常可在这些坐标附近找到。",
		-- TODO: tw = "",
	},
});
local NORMALLY_FOUND_ONLY_AROUND_THIS_COORD_DESCRIPTION = createLocalizationString({
	readable = "Normally found only around this coord.",
	constant = "NORMALLY_FOUND_ONLY_AROUND_THIS_COORD_DESCRIPTION",
	export = true,
	text = {
		en = "Normally found only around this coord.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通常只在这个坐标附近出现。",
		-- TODO: tw = "",
	},
});
local FOUND_COMMONLY_AROUND_THE_OUTSIDE_OF_THE_TOP_DESCRIPTION = createLocalizationString({
	readable = "Found commonly around the outside of the ToP arena.",
	constant = "FOUND_COMMONLY_AROUND_THE_OUTSIDE_OF_THE_TOP_DESCRIPTION",
	export = true,
	text = {
		en = "Found commonly around the outside of the ToP arena.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "常见于伤逝剧场竞技场外围。",
		-- TODO: tw = "",
	},
});
local FOUND_AROUND_THE_GREEN_SLIME_POOLS_ABOVE_THE_DESCRIPTION = createLocalizationString({
	readable = "Found around the green slime pools (1) above the House of Plagues and (2) SW of the Hou...",
	constant = "FOUND_AROUND_THE_GREEN_SLIME_POOLS_ABOVE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Found around the green slime pools (1) above the House of Plagues and (2) SW of the House of Eyes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在绿色黏液池附近找到：(1) 凋零密院上方；(2) 锐眼密院西南方。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, MALDRAXXUS, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			pet(3051, {	-- Animated Cruor (PET!)
				description = FOUND_COMMONLY_IN_THE_HOUSE_OF_CONSTRUCTS_AND_DESCRIPTION,
				coords = {
					{ 31.8, 28.6, MALDRAXXUS },
					{ 56.2, 41.8, MALDRAXXUS },
					{ 32.0, 23.4, MALDRAXXUS },
				},
			}),
			pet(3050, {	-- Bleak Skitterer (PET!)
				description = FOUND_CLOSE_TO_THESE_FEW_COORDS_DESCRIPTION,
				coords = {
					{ 38.4, 32.8, MALDRAXXUS },
					{ 53.6, 59.8, MALDRAXXUS },
					{ 64.2, 36.6, MALDRAXXUS },
				},
			}),
			pet(2950, {	-- Clutch (PET!)
				description = NORMALLY_FOUND_ONLY_AROUND_THIS_COORD_DESCRIPTION,
				coord = { 31.8, 28.6, MALDRAXXUS },
			}),
			pet(3083, {	-- Crawbat (PET!)
				description = FOUND_COMMONLY_AROUND_THE_OUTSIDE_OF_THE_TOP_DESCRIPTION,
			}),
			pet(3052, {	-- Necroray Spawnling (PET!)
				description = FOUND_AROUND_THE_GREEN_SLIME_POOLS_ABOVE_THE_DESCRIPTION,
				coords = {
					{ 73.6, 51.2, MALDRAXXUS },
					{ 45.0, 30.4, MALDRAXXUS },
				},
			}),
			pet(3049, {	-- Pulsating Maggot (PET!)
				description = FOUND_COMMONLY_AROUND_THE_OUTSIDE_OF_THE_TOP_DESCRIPTION,
			}),
		})),
	},
});
