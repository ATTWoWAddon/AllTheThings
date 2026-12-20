---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(ZANDALAR, VOLDUN, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(PROFESSIONS, {
			prof(JEWELCRAFTING, {
				q(55581, {	-- Sun-Speckled Dunes (A)
					sourceQuest = 49584,	-- The Missing Chapter (A)
					provider = { "n", 150895 },	-- Shrine of the Sands
					coord = { 44.2, 38.0, VOLDUN },
					requireSkill = JEWELCRAFTING,
					races = ALLIANCE_ONLY,
					modelScale = 2,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/8 Polished Fire Spinel
							provider = { "i", 155664 },	-- Polished Fire Spinel
						}),
						objective(2, {	-- 0/50 Rough Fire Spinel
							providers = {
								{ "i", 155665 },	-- Rough Fire Spinel
								{ "o", 325791 },	-- Rough Fire Spinel
								{ "o", 278806 },	-- Rough Fire Spinel
							},
							coords = {
								{ 41.0, 48.7, VOLDUN },
								{ 41.3, 46.5, VOLDUN },
								{ 41.4, 47.7, VOLDUN },
								{ 42.3, 49.9, VOLDUN },
								{ 42.4, 44.4, VOLDUN },
								{ 42.4, 47.1, VOLDUN },
								{ 42.9, 45.9, VOLDUN },
								{ 43.4, 48.6, VOLDUN },
								{ 44.6, 46.9, VOLDUN },
								{ 42.4, 48.7, VOLDUN },
							},
						}),
					},
				}),
			}),
		}),
	},
});
