---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local RARE_SPAWN_IN_PLACE_OF_GRIZZLEFUR_CUB_DESCRIPTION = createLocalizationString({
	readable = "Rare spawn in place of 'Grizzlefur Cub'.",
	constant = "RARE_SPAWN_IN_PLACE_OF_GRIZZLEFUR_CUB_DESCRIPTION",
	export = true,
	text = {
		en = "Rare spawn in place of 'Grizzlefur Cub'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "稀有刷新，替代“灰毛幼熊”。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THALDRASZUS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			sym = {{"select","speciesID",
				3313,	-- Grassland Stomper (PET!)
				3351,	-- Grizzlefur Cub (PET!)
				3296,	-- Palamanther (PET!)
			}},
			groups = {
				pet(3403, {	-- Blue Dasher (PET!)
					coord = { 37.8, 79.8, THALDRASZUS },
				}),
				pet(3358, {	-- Crimsonspine (PET!)
					coords = {
						{ 50.8, 64.6, THALDRASZUS },
						{ 60.6, 38.0, THE_AZURE_SPAN },
					},
				}),
				pet(3404, {	-- Polliswog (PET!)
					coords = {
						{ 54.8, 39.2, THALDRASZUS, },
						{ 38.2, 69.0, THALDRASZUS, },
						{ 43.6, 83.6, THALDRASZUS, },
					},
				}),
				pet(3352, {	-- Razortooth Bear Cub (PET!)
					description = RARE_SPAWN_IN_PLACE_OF_GRIZZLEFUR_CUB_DESCRIPTION,
					coords = {
						{ 48.4, 56.0, THALDRASZUS },
						{ 68.6, 52.0, THALDRASZUS },
						{ 37.0, 33.0, THE_AZURE_SPAN },
					},
				}),
				pet(3336, {	-- Vorquin Runt (PET!)
					coord = { 48.2, 64.8, THALDRASZUS },
				}),
			},
		})),
	},
});
