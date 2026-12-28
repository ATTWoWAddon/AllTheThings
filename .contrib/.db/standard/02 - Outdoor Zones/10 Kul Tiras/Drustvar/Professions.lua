---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, DRUSTVAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(PROFESSIONS, {
			prof(JEWELCRAFTING, {
				q(55580, {	-- High Prospects (H)
					sourceQuest = 49599,	-- The Missing Chapter (H)
					provider = { "n", 150896 },	-- Shrine of the Eventide
					coord = { 34.1, 35.5, DRUSTVAR },
					requireSkill = JEWELCRAFTING,
					races = HORDE_ONLY,
					modelScale = 2,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/1 Runic Warrior Investigated
							provider = { "n", 153173 },	-- Runic Warrior
							coord = { 40.0, 56.0, DRUSTVAR },
						}),
						objective(2, {	-- 0/6 Pristine Kubiline Shards
							provider = { "i", 155661 },	-- Pristine Kubiline Shards
						}),
						i(155830),	-- Runic Core (QI!)
					},
				}),
			}),
		}),
	},
});
