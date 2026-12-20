---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, STORMSONG_VALLEY, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(SPECIAL, {
			hqt(53111, name(HEADERS.NPC, 143128, {	-- Rosaline Mildenhall (give Annealed Honey Amulet)
				description = "Obtain an |cFFFfffffAnnealed Honey Amulet|r from mobs in the Mildenhall Meadery area in Stormsong Valley (|cFFFfffff69.2, 68.8|r). It has a low droprate, so be patient!\n\nTrack down Rosaline Mildenhall in Boralus, listen to her story, give her the amulet, and accept the letter she gives you.\n\nRosaline can be found in one of the following locations: (|cFFFfffff51.5, 48.0|r), (|cFFFfffff55.5, 62.5|r), (|cFFFfffff58.1, 66.3|r), or (|cFFFfffff72.4, 73.3|r). If you can't enter the building to speak to her, you can use /tar and set an 'interact with target' keybind.",
				races = ALLIANCE_ONLY,
				qg = 143128,	-- Rosaline Mildenhall
				coords = {
					{ 52.7, 47.9, BORALUS },
					{ 55.5, 62.9, BORALUS },
					{ 58.1, 66.3, BORALUS },
					{ 72.4, 73.3, BORALUS },
				},
				cost = { { "i", 163699, 1 } },	-- 1x Annealed Honey Amulet
				groups = {
					i(163702, {	-- Rosaline's Letter
						b = 1,	-- technically not BoP listed in-game, but can only obtain via yourself
					}),
				},
			})),
			hqt(53200, name(HEADERS.NPC, 131793, {	-- Ancel Mildenhall (give Rosaline's Letter)
				description = "Give the letter to Ancel Mildenhall in Stormsong Valley at (|cFFFfffff68.8, 65.2|r), and he will offer you |cFFFFD700Bumbles the Bee|r.",
				qg = 143128,	-- Rosaline Mildenhall
				qi = 163702,	-- Rosaline's Letter (QI!)
				sourceQuest = 53111,	-- Annealed Honey Amulet (looted)
				races = ALLIANCE_ONLY,
				coord = { 68.8, 65.2, STORMSONG_VALLEY },
			})),
			q(53347, {	-- Bumbles the Bee
				sourceQuest = 53200,	-- Rosaline's Letter (looted)
				qg = 131793,	-- Ancel Mildenhall
				coord = { 68.8, 65.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Raimond's Secret Ingredient
						providers = {
							{ "i", 163780 },	-- Raimond's Secret Ingredient
							{ "o", 298774 },	-- Raimond's Secret Ingredient
						},
						coord = { 74.1, 72.7, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53371, {	-- Let's Bee Friends
				description = "Complete this daily quest 7 times to receive the Bumbles pet in your mailbox.",
				sourceQuest = 53347,	-- Bumbles the Bee
				qg = 132647,	-- Ancel Mildenhall
				coord = { 71.0, 69.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isDaily = true,
				qi = 156825,	-- Vial of Honey Slime (QI!)
				groups = {
					objective(3, {	-- 0/1 Mildenhall Growth Formula
						provider = { "i", 163720 },	-- Mildenhall Growth Formula
					}),
					a(ach(13062)),	-- Let's Bee Friends
					i(163776),	-- Bumbles (PET!)
				},
			}),
		}),
	},
});
