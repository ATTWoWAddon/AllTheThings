---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, TOL_DAGOR, {
	lore = "A prison located on an island east of Tiragarde Sound. Before the Ashvane Trading Company bought it, Tol Dagor used to be a real prison — now it is Priscilla Ashvane's own fortress, with scumbags on both sides of the bar.",
	icon = 2011149,
	timeline = { ADDED_8_0_1 },
	groups = {
		n(FLIGHT_PATHS, {
			fp(2096, {	-- Tol Dagor, Tiragarde Sound [Alliance]
				coord = { 37.8, 92.4, TOL_DAGOR },
				races = ALLIANCE_ONLY,
			}),
			fp(2276, {	-- Tol Dagor, Tiragarde Sound [Horde]
				coord = { 23.4, 48.2, TOL_DAGOR },
				races = HORDE_ONLY,
			}),
		}),
		n(QUESTS, {
			q(47098, {	-- Out Like Flynn
				sourceQuests = { 51341 },	-- Tol Dagor
				provider = { "n", 121239 },	-- Flynn Fairwind
				coord = { 47.3, 46.2, TOL_DAGOR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Punch Flynn
						provider = { "n", 121239 },	-- Flynn Fairwind
						coord = { 56.4, 61.6, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Block Warden Carmine slain
						provider = { "n", 124024 },	-- Block Warden Carmine <Ashvane Trading Co.>
					}),
					objective(5, {	-- 0/1 Glittering Gunpowder
						providers = {
							{ "i", 160326 },	-- Glittering Gunpowder
							{ "o", 290126 },	-- Glittering Gunpowder
						},
						coord = { 43.5, 54.1, TOL_DAGOR },
					}),
					objective(8, {	-- 0/1 Board the Getaway Boat
						provider = { "n", 124030 },	-- Getaway Boat
					}),
					objective(9, {	-- 0/1 Sand Queen event
						provider = { "n", 134927 },	-- The Sand Queen
					}),
				},
			}),
		}),
	},
});
