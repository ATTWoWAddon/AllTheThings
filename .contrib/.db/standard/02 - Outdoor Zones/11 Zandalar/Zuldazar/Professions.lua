---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(ZANDALAR, ZULDAZAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(PROFESSIONS, {
			prof(JEWELCRAFTING, {
				q(55582, {	-- Atal'Dazar: Not All That Glitters... (A)
					sourceQuest = 49584,	-- The Missing Chapter (A)
					provider = { "n", 150894 },	-- Shrine of Nature
					coord = { 43.2, 64.3, ZULDAZAR },
					requireSkill = JEWELCRAFTING,
					races = ALLIANCE_ONLY,
					modelScale = 2,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/1 Eye of Dazar
							providers = {
								{ "i", 155666 },	-- Eye of Dazar
								{ "o", 326601 },	-- Eye of Dazar
								{ "o", 323361 },	-- Eye of Dazar
							},
						}),
						objective(2, {	-- 0/1 Yazma slain
							provider = { "n", 122968 },	-- Yazma
						}),
					},
				}),
			}),
		}),
	},
});
