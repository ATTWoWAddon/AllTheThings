---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(SHADOWLANDS, THE_MAW, {
	n(WORLD_QUESTS, {
		timeline = { ADDED_9_1_0 },
		groups = {
			q(64273, {	-- Containing the Helsworn
				sourceQuests = { 63622 },	-- Victory in Our Name
				isWorldQuest = true,
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/100% Desmotaeron disrupted
						providers = {
							{ "n", 177444 },	-- Ylva <Mate of Guarm>
							{ "n", 178958 },	-- Mor'geth <Tormentor of the Damned>
							{ "n", 179791 },	-- Deomen the Vortex
							{ "n", 179811 },	-- Deomen the Vortex
							{ "n", 178856 },	-- Maldraxxi Harvester
							{ "n", 179779 },	-- Deomen the Vortex
							{ "n", 179805 },	-- Traitor Balthier <Maldraxxi Champion>
							{ "n", 177129 },	-- Weaponmaster Hyrev
							{ "n", 177135 },	-- Helsworn Beastlord
							{ "n", 177413 },	-- Avowed Soulbreaker
							{ "n", 177442 },	-- Hrodvetni <Child of Guarm>
							{ "n", 178311 },	-- Kjellrun <The Harrower>
						},
					}),
				},
			}),
		},
	}),
});
