---------------------------------------------------
--          Z O N E S       M O D U L E          --
---------------------------------------------------

-- Descriptions used by this file.
local BEST_FOUND_AROUND_THESE_COORDS_SPAWNS_ALL_AROUND_DESCRIPTION = createLocalizationString({
	readable = "Best found around these coords. Spawns all around the N/NE area by Freehold.",
	constant = "BEST_FOUND_AROUND_THESE_COORDS_SPAWNS_ALL_AROUND_DESCRIPTION",
	export = true,
	text = {
		en = "Best found around these coords. Spawns all around the N/NE area by Freehold.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "最好在这些坐标附近寻找。它在自由镇以北及东北方向一带刷新。",
		-- TODO: tw = "",
	},
});
local FOUND_ALONG_THE_INLAND_WATERWAYS_IN_TIRAGARDE_BY_DESCRIPTION = createLocalizationString({
	readable = "Found along the inland waterways in Tiragarde by Hatherford and Norwington Estate.",
	constant = "FOUND_ALONG_THE_INLAND_WATERWAYS_IN_TIRAGARDE_BY_DESCRIPTION",
	export = true,
	text = {
		en = "Found along the inland waterways in Tiragarde by Hatherford and Norwington Estate.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "分布在提拉加德哈瑟福德与诺温顿庄园附近的内陆水道沿线。",
		-- TODO: tw = "",
	},
});
local FOUND_ALONG_THE_COASTLINES_OF_EVERY_KUL_TIRAS_DESCRIPTION = createLocalizationString({
	readable = "Found along the coastlines of every Kul Tiras zone.",
	constant = "FOUND_ALONG_THE_COASTLINES_OF_EVERY_KUL_TIRAS_DESCRIPTION",
	export = true,
	text = {
		en = "Found along the coastlines of every Kul Tiras zone.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "分布在库尔提拉斯各区域的海岸线上。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, TIRAGARDE_SOUND, {
	timeline = { ADDED_8_0_1 },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			sym = {{"select","speciesID",
				487,	-- Alpine Chipmunk (PET!)
				2400,	-- Coastal Bounder (PET!)
				478,	-- Forest Moth (PET!)
				2399,	-- Hermit Crab (PET!)
				2377,	-- Sandyback Crawler (PET!)
			}},
			groups = {
				pet(2383, {	-- Giant Woodworm (PET!)
					description = BEST_FOUND_AROUND_THESE_COORDS_SPAWNS_ALL_AROUND_DESCRIPTION,
					coords = {
						{ 55.8, 16.6, TIRAGARDE_SOUND },
						{ 55.6, 35.2, TIRAGARDE_SOUND },
						{ 82.2, 72.0, TIRAGARDE_SOUND },
						{ 85.6, 81.8, TIRAGARDE_SOUND },
					},
				}),
				pet(2382, {	-- Inland Croaker (PET!)
					description = FOUND_ALONG_THE_INLAND_WATERWAYS_IN_TIRAGARDE_BY_DESCRIPTION,
				}),
				pet(2380, {	-- Parasitic Boarfly (PET!)
					description = [[~L.FOUND_IN_A_SMALL_AREA_AROUND_COORD_DESCRIPTION]],
					coord = { 56.8, 17.0, TIRAGARDE_SOUND },
				}),
				pet(2381, {	-- Shack Crab (PET!)
					description = FOUND_ALONG_THE_COASTLINES_OF_EVERY_KUL_TIRAS_DESCRIPTION,
				}),
			},
		})),
	},
});
