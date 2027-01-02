---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local RARESPAWN_OF_SLABWING_CANNOT_BE_BACKLINE_DESCRIPTION = createLocalizationString({
	readable = "Rarespawn of Slabwing. Cannot be Backline.",
	constant = "RARESPAWN_OF_SLABWING_CANNOT_BE_BACKLINE_DESCRIPTION",
	export = true,
	text = {
		en = "Rarespawn of Slabwing. Cannot be Backline.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "石板翼的稀有刷新。不能作为后排宠物。",
		-- TODO: tw = "",
	},
});
local RARESPAWN_OF_HOLLOW_MOTH_CANNOT_BE_BACKLINE_DESCRIPTION = createLocalizationString({
	readable = "Rarespawn of Hollow Moth. Cannot be Backline.",
	constant = "RARESPAWN_OF_HOLLOW_MOTH_CANNOT_BE_BACKLINE_DESCRIPTION",
	export = true,
	text = {
		en = "Rarespawn of Hollow Moth. Cannot be Backline.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "空壳蛾的稀有刷新。不能作为后排宠物。",
		-- TODO: tw = "",
	},
});
local RARESPAWN_OF_ROCK_MARTIN_CANNOT_BE_BACKLINE_DESCRIPTION = createLocalizationString({
	readable = "Rarespawn of Rock Martin. Cannot be Backline.",
	constant = "RARESPAWN_OF_ROCK_MARTIN_CANNOT_BE_BACKLINE_DESCRIPTION",
	export = true,
	text = {
		en = "Rarespawn of Rock Martin. Cannot be Backline.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "岩燕的稀有刷新。不能作为后排宠物。",
		-- TODO: tw = "",
	},
});
local RARESPAWN_OF_COBBLESHELL_CANNOT_BE_BACKLINE_DESCRIPTION = createLocalizationString({
	readable = "Rarespawn of Cobbleshell. Cannot be Backline.",
	constant = "RARESPAWN_OF_COBBLESHELL_CANNOT_BE_BACKLINE_DESCRIPTION",
	export = true,
	text = {
		en = "Rarespawn of Cobbleshell. Cannot be Backline.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "鹅卵石壳的稀有刷新。不能作为后排宠物。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, ZARALEK_CAVERN, {
	timeline = { ADDED_10_1_0 },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			-- Helpful info https://www.wowhead.com/achievement=17879/zaralek-cavern-safari#comments:id=5603133
			pet(3483, {	-- Boulderfang (PET!)
				coord = { 48.9, 58.2, ZARALEK_CAVERN },
			}),
			pet(3482, {	-- Cobbleshell (PET!)
				coord = { 59.8, 58.3, ZARALEK_CAVERN },
			}),
			pet(3488, {	-- Deepridger (PET!)
				description = RARESPAWN_OF_SLABWING_CANNOT_BE_BACKLINE_DESCRIPTION,
				coord = { 42.2, 67.4, ZARALEK_CAVERN },
			}),
			pet(3490, {	-- Ebonwing Moth (PET!)
				description = RARESPAWN_OF_HOLLOW_MOTH_CANNOT_BE_BACKLINE_DESCRIPTION,
				coord = { 44.7, 66.4, ZARALEK_CAVERN },
			}),
			pet(3480, {	-- Endmite (PET!)
				coord = { 53.6, 45.3, ZARALEK_CAVERN },
			}),
			pet(3485, {	-- Hollow Moth (PET!)
				coord = { 44.6, 66.4, ZARALEK_CAVERN },
			}),
			pet(3486, {	-- Lithengale (PET!)
				description = RARESPAWN_OF_ROCK_MARTIN_CANNOT_BE_BACKLINE_DESCRIPTION,
				coord = { 45.7, 69.7, ZARALEK_CAVERN },
			}),
			pet(3477, {	-- Puddlehopper (PET!)
				coord = { 47.5, 37.4, ZARALEK_CAVERN },
			}),
			pet(3478, {	-- Rock Martin (PET!)
				coord = { 50.6, 40.1, ZARALEK_CAVERN },
			}),
			pet(3487, {	-- Scarlapod (PET!)
				description = RARESPAWN_OF_COBBLESHELL_CANNOT_BE_BACKLINE_DESCRIPTION,
				coord = { 59.8, 58.3, ZARALEK_CAVERN },
			}),
			pet(3484, {	-- Slabwing (PET!)
				coord = { 49.3, 53.4, ZARALEK_CAVERN },
			}),
			pet(3481, {	-- Stonewhisker (PET!)
				coord = { 53.6, 46.2, ZARALEK_CAVERN },
			}),
			pet(3489, {	-- Sunglow Cobra (PET!)
				coord = { 50.6, 34.6, ZARALEK_CAVERN },
			}),
			pet(3479, {	-- Yellabon (PET!)
				coord = { 52.1, 45.0, ZARALEK_CAVERN },
			}),
		})),
	},
});
