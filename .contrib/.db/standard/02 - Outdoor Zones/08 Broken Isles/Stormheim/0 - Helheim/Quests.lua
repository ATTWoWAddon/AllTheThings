---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, STORMHEIM, HELHEIM, {
	n(QUESTS, {
		q(39837, {	-- An Unworthy Task
			sourceQuests = { 38818 },	-- The Final Judgment
			provider = { "n", 97319 },	-- Ashildir
			coord = { 65.3, 46.9, HELHEIM },
			groups = {
				objective(1, {	-- 0/1 Cooperative spirit found
					provider = { "o", 241778 },	-- Colborn's Cage
					coord = { 61.1, 43.5, HELHEIM },
				}),
			},
		}),
		q(38324, {	-- Accessories of the Cursed
			sourceQuests = { 39837 },	-- An Unworthy Task
			provider = { "n", 91531 },	-- Colborn the Unworthy
			coord = { 64.6, 43.8, HELHEIM },
			groups = {
				objective(1, {	-- 0/8 Cursed Bones
					providers = {
						{ "i", 122611 },	-- Cursed Bones
						{ "o", 240586 },	-- Cursed Bones
					},
				}),
				i(129331),	-- Soulflayer Cord
				i(129332),	-- Belt of the Eternally Tortured
				i(129333),	-- Mistcaller Mail Belt
				i(129334),	-- Girdle of the Unworthy
				i(121563),	-- Soulflayer's Collar of Bones
			},
		}),
		q(38339, {	-- A Little Kelp From My Foes
			sourceQuests = { 39837 },	-- An Unworthy Task
			provider = { "n", 91531 },	-- Colborn the Unworthy
			coord = { 64.6, 43.8, HELHEIM },
			groups = {
				objective(1, {	-- 0/20 Kvaldir Seaweed
					provider = { "i", 122619 },	-- Kvaldir Seaweed
					crs = {
						91575,	-- Kvaldir Soulflayer
						93377,	-- Kvaldir Mistcaller
					},
				}),
			},
		}),
		q(38347, {	-- Stealth by Seaweed
			sourceQuests = {
				38324,	-- Accessories of the Cursed
				38339,	-- A Little Kelp From My Foes
			},
			provider = { "n", 91531 },	-- Colborn the Unworthy
			coord = { 64.6, 43.8, HELHEIM },
			groups = {
				objective(1, {	-- 0/1 Sneak past Guarm
					provider = { "n", 91386 },	-- Guarm
					coord = { 51.2, 31.0, HELHEIM },
				}),
			},
		}),
		q(39848, {	-- A Desperate Bargain
			sourceQuests = { 38347 },	-- Stealth by Seaweed
			provider = { "n", 97419 },	-- Ashildir
			coord = { 47.2, 32.5, HELHEIM },
		}),
		q(39857, {	-- The Eternal Nemesis
			icon = 537227,
			sourceQuests = { 39848 },	-- A Desperate Bargain
			provider = { "o", 244559 },	-- Helya's Altar
			coord = { 34.2, 28.1, HELHEIM },
		}),
		q(39849, {	-- To Light the Way
			sourceQuests = { 39857 },	-- The Eternal Nemesis
			provider = { "n", 97480 },	-- Ashildir
			coord = { 46.6, 49.4, HELHEIM },
			groups = {
				objective(1, {	-- 0/1 Helheim Waylight
					provider = { "i", 128854 },	-- Helheim Waylight
					coord = { 22.2, 60.8, HELHEIM },
					cr = 91657,	-- Bloodbeard
				}),
				--
				i(129239),	-- Bloodbeard's Seal
				i(129339),	-- Drape of the Undying Raider
			},
		}),
		q(39850, {	-- Sundered
			sourceQuests = { 39849 },	-- To Light the Way
			provider = { "n", 97480 },	-- Ashildir
			coord = { 46.6, 49.4, HELHEIM },
		}),
		q(39851, {	-- Allies in Death
			sourceQuests = { 39849 },	-- To Light the Way
			provider = { "n", 97480 },	-- Ashildir
			coord = { 46.6, 49.4, HELHEIM },
		}),
		q(39853, {	-- Victory is Eternal
			sourceQuests = {
				39851,	-- Allies in Death
				39850,	-- Sundered
			},
			provider = { "n", 97480 },	-- Ashildir
			coord = { 46.6, 49.4, HELHEIM },
			groups = {
				objective(1, {	-- 0/1 Geir slain
					provider = { "n", 91948 },	-- Geir <The Eternal Nemesis>
					coord = { 45.8, 65.2, HELHEIM },
				}),
			},
		}),
		q(39855, {	-- Paid in Lifeblood
			sourceQuests = { 39853 },	-- Victory is Eternal
			provider = { "n", 97558 },	-- Ashildir
			coord = { 46.2, 60.6, HELHEIM },
			groups = {
				i(132832),	-- Bones of Geir
				i(132830),	-- Cursebinder Chains
				i(132826),	-- Cursed Kvaldir Blood
				i(132827),	-- Gaze of Helya
				i(132824),	-- Helheim Waylight
				i(132828),	-- Helhound Core
				i(132829),	-- Silver of Heost
				i(132825),	-- Val'kyra Boon
				i(132834),	-- Wailing Winds
				i(132831),	-- Worthy Soul
			},
		}),
		n(BONUS_OBJECTIVES, sharedData({
			sharedDescription = "This can be completed in party-sync with a character who is in Chromie Time for Legion.",
			lockCriteria = {
				-- #if AFTER DF
				1, "lvl", 60,
				-- #else
				1, "lvl", 45,
				-- #endif
			},
		}, {
			q(38343),	-- Raze Hel
		})),
	}),
});
