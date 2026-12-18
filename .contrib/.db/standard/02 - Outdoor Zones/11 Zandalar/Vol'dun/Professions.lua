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
							provider = { "i", 155665 },	-- Rough Fire Spinel
						}),
					},
				}),
			}),
		}),
	},
});
