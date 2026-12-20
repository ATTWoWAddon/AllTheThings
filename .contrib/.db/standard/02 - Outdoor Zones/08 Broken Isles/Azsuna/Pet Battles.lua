---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, AZSUNA, {
	petbattles({
		q(40310, {	-- Shipwrecked Captive
			description = "Weekly Account-Wide Pet Battle Quest. You need the toy Sternfathom's Pet Journal to summon this npc.",
			providers = {
				{ "i", 122681 },	-- Sternfathom's Pet Journal
				{ "n",  98489 },	-- Shipwrecked Captive
			},
			coord = { 49.3, 45.4, AZSUNA },
			timeline = { ADDED_7_0_3_LAUNCH },
			isWeekly = true,
			_drop = { "g" },	-- Drop Shiny Pet Charm
			groups = {
				objective(1, {	-- 0/1 Defeat Shipwrecked Captive
					provider = { "n", 98489 },	-- Shipwrecked Captive <Grand Master Pet Tamer>
					coord = { 49.2, 45.4, AZSUNA },
				}),
			},
		}),
	}),
});
