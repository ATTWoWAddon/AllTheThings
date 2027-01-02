---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FOUND_MOSTLY_AROUND_THESE_COORDS_DESCRIPTION = createLocalizationString({
	readable = "Found mostly around these coords.",
	constant = "FOUND_MOSTLY_AROUND_THESE_COORDS_DESCRIPTION",
	export = true,
	text = {
		en = "Found mostly around these coords.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "主要分布在所列坐标附近。",
		-- TODO: tw = "",
	},
});
local BEST_FOUND_ALONG_THE_WATERWAYS_ABOVE_SAGEHOLD_COORDS_DESCRIPTION = createLocalizationString({
	readable = "Best found along the waterways above Sagehold. Coords are a route.",
	constant = "BEST_FOUND_ALONG_THE_WATERWAYS_ABOVE_SAGEHOLD_COORDS_DESCRIPTION",
	export = true,
	text = {
		en = "Best found along the waterways above Sagehold. Coords are a route.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "最好沿贤者堡上方的水道寻找。这些坐标构成一条路线。",
		-- TODO: tw = "",
	},
});
local BEST_FOUND_ALONG_THE_WATERWAYS_ABOVE_SAGEHOLD_COORDS_4F9BD_DESCRIPTION = createLocalizationString({
	readable = "Best found along the waterways above Sagehold. Coords are a route. Also found NW of Aro...",
	constant = "BEST_FOUND_ALONG_THE_WATERWAYS_ABOVE_SAGEHOLD_COORDS_4F9BD_DESCRIPTION",
	export = true,
	text = {
		en = "Best found along the waterways above Sagehold. Coords are a route. Also found NW of Arom's Stand, Drustvar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "最好沿贤者堡上方的水道寻找。这些坐标构成一条路线。在德鲁斯瓦的阿罗姆之台西北方也能找到。",
		-- TODO: tw = "",
	},
});
local FOUND_ALL_AROUND_STORMSONG_VALLEY_DESCRIPTION = createLocalizationString({
	readable = "Found all around Stormsong Valley.",
	constant = "FOUND_ALL_AROUND_STORMSONG_VALLEY_DESCRIPTION",
	export = true,
	text = {
		en = "Found all around Stormsong Valley.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在斯托颂谷地各处均有分布。",
		-- TODO: tw = "",
	},
});
local BEST_FOUND_ALONG_A_SMALL_ROUTE_USING_GIVEN_DESCRIPTION = createLocalizationString({
	readable = "Best found along a small route using given coords.",
	constant = "BEST_FOUND_ALONG_A_SMALL_ROUTE_USING_GIVEN_DESCRIPTION",
	export = true,
	text = {
		en = "Best found along a small route using given coords.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "最好沿所列坐标构成的一小段路线寻找。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, STORMSONG_VALLEY, {
	timeline = { ADDED_8_0_1 },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			sym = {{"select","speciesID",
				2399,	-- Hermit Crab (PET!)
				2381,	-- Shack Crab (PET!)
			}},
			groups = {
				pet(2374, {	-- Freshwater Crawler (PET!)
					coord = { 65.6, 67.2, STORMSONG_VALLEY },
				}),
				pet(2379, {	-- Honey Bee (PET!)
					description = FOUND_MOSTLY_AROUND_THESE_COORDS_DESCRIPTION,
					coords = {
						{ 74.2, 69.6, STORMSONG_VALLEY },
						{ 45.6, 61.2, STORMSONG_VALLEY },
						{ 50.6, 50.4, STORMSONG_VALLEY },
					},
				}),
				pet(2373, {	-- River Frog (PET!)
					description = BEST_FOUND_ALONG_THE_WATERWAYS_ABOVE_SAGEHOLD_COORDS_DESCRIPTION,
					coords = {
						{ 64.6, 44.6, STORMSONG_VALLEY },
						{ 63.2, 37.2, STORMSONG_VALLEY },
						{ 63.2, 30.0, STORMSONG_VALLEY },
						{ 56.6, 30.2, STORMSONG_VALLEY },
					},
				}),
				pet(2378, {	-- River Otter (PET!)
					description = BEST_FOUND_ALONG_THE_WATERWAYS_ABOVE_SAGEHOLD_COORDS_4F9BD_DESCRIPTION,
					coords = {
						{ 64.6, 44.6, STORMSONG_VALLEY },
						{ 63.2, 37.2, STORMSONG_VALLEY },
						{ 63.2, 30.0, STORMSONG_VALLEY },
						{ 56.6, 30.2, STORMSONG_VALLEY },
						{ 32.8, 43.4, DRUSTVAR },

					},
				}),
				pet(2377, {	-- Sandyback Crawler (PET!)
					description = FOUND_MOSTLY_AROUND_THESE_COORDS_DESCRIPTION,
					coords = {
						{ 51.0, 24.6, STORMSONG_VALLEY },
						{ 65.6, 49.8, STORMSONG_VALLEY },
						{ 86.4, 46.4, TIRAGARDE_SOUND },
					}
				}),
				pet(2372, {	-- Shadowback Crawler (PET!)
					coords = {
						{ 70.6, 32.0, STORMSONG_VALLEY },
						{ 75.0, 39.6, STORMSONG_VALLEY },
					},
				}),
				pet(2375, {	-- Vale Marmot (PET!)
					description = FOUND_ALL_AROUND_STORMSONG_VALLEY_DESCRIPTION
				}),
				pet(2376, {	-- Valley Chicken (PET!)
					description = BEST_FOUND_ALONG_A_SMALL_ROUTE_USING_GIVEN_DESCRIPTION,
					coords = {
						{ 43.8, 62.6, STORMSONG_VALLEY },
						{ 44.8, 65.8, STORMSONG_VALLEY },
						{ 45.2, 61.6, STORMSONG_VALLEY },
						{ 48.0, 61.6, STORMSONG_VALLEY },
					}
				}),
			},
		})),
	},
});
