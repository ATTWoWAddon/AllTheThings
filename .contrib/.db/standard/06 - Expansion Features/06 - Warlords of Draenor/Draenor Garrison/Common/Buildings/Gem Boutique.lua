-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures,
	expansion(EXPANSION.WOD, {
		n(GARRISONS, sharedData({maps = { LUNARFALL, FROSTWALL } },	{
			n(BUILDINGS, {
				garrisonBuilding(132, {	-- Gem Boutique (rank 1: 96, rank 2: 131, rank 3: 132)
					n(QUESTS, {
						q(37320, {	-- Jewelcrafting Special Order: A Fine Choker
							qg = 88545,	-- Jewelcrafting Follower - Alliance
							isDaily = true,
							groups = {
								objective(1, {	-- 0/1 Create Whispering Iron Choker
									provider = { "n", 88556 },	-- Whispering Iron Choker
								}),
								objective(2, {	-- 0/1 Whispering Iron Choker
									provider = { "i", 115992 },	-- Whispering Iron Choker
								}),
							},
						}),
						q(37321, {	-- Jewelcrafting Special Order: A Yellow Brighter Than Gold
							qg = 88545,	-- Jewelcrafting Follower - Alliance
							isDaily = true,
							groups = {
								objective(1, {	-- 0/1 Create Critical Strike Taladite
									provider = { "n", 88557 },	-- Critical Strike Taladite
								}),
								objective(2, {	-- 0/1 Critical Strike Taladite
									providers = {
										{ "i", 115803 },	-- Critical Strike Taladite
										{ "o", 241561 },	-- Jewel of the Fallen Star
									},
								}),
							},
						}),
						q(37323, {	-- Jewelcrafting Special Order: Blue the Shade of Sky and Sea
							qg = 88545,	-- Jewelcrafting Follower - Alliance
							isDaily = true,
							groups = {
								objective(1, {	-- 0/2 Create Haste Taladite
									provider = { "n", 88558 },	-- Haste Taladite
								}),
								objective(2, {	-- 0/2 Haste Taladite
									providers = {
										{ "i", 115804 },	-- Haste Taladite
										{ "o", 241561 },	-- Jewel of the Fallen Star
									},
								}),
							},
						}),
						q(37319, {	-- Jewelcrafting Special Order: Wedding Bands
							qg = 88545,	-- Jewelcrafting Follower - Alliance
							isDaily = true,
							groups = {
								objective(1, {	-- 0/2 Create Glowing Blackrock Band
									provider = { "n", 88550 },	-- Glowing Blackrock Band
								}),
								objective(2, {	-- 0/2 Glowing Blackrock Band
									provider = { "i", 115993 },	-- Glowing Blackrock Band
								}),
							},
						}),
						q(37324, {	-- Out of Stock: Blackrock Ore
							qg = 88545,	-- Jewelcrafting Follower - Alliance
							isDaily = true,
							groups = {
								objective(1, {	-- 0/20 Blackrock Ore
									provider = { "i", 109118 },	-- Blackrock Ore
								}),
							},
						}),
						q(37325, {	-- Out of Stock: True Iron Ore
							qg = 88545,	-- Jewelcrafting Follower - Alliance
							isDaily = true,
							groups = {
								objective(1, {	-- 0/20 True Iron Ore
									provider = { "i", 109119 },	-- True Iron Ore
								}),
							},
						}),
						q(36644, {	-- Your First Jewelcrafting Work Order
							qg = 77356,	-- Costan Highwall
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Jewelcrafting Work Order Started
									provider = { "n", 86115 },	-- Jewelcrafting Work Order
								}),
								objective(2, {	-- 0/1 Jewelcrafting Work Order
									provider = { "i", 116843 },	-- Jewelcrafting Work Order
								}),
							},
						}),
						q(37573, {	-- Your First Jewelcrafting Work Order
							qg = 79832,	-- Dorogarr
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Jewelcrafting Work Order Started
									provider = { "n", 86115 },	-- Jewelcrafting Work Order
								}),
								objective(2, {	-- 0/1 Jewelcrafting Work Order
									provider = { "i", 116843 },	-- Jewelcrafting Work Order
								}),
							},
						}),
					}),
					n(VENDORS, {
						n(77356, {	-- Costan Highwall <Jewelcrafter>
							races = ALLIANCE_ONLY,
							sym = {{"sub", "common_vendor", 87052}},	-- Artificer Harlaan <Jewelcrafting Designs>
							groups = {
								r(170832, {u = TRAINING}),	-- Taladite Crystal [Vendor]
							},
						}),
						n(79832, {	-- Dorogarr <Jewelcrafter>
							races = HORDE_ONLY,
							sym = {{"sub", "common_vendor", 87548}},	-- Kaevan Highwit <Jewelcrafting Designs>
							groups = {
								r(170832, {u = TRAINING}),	-- Taladite Crystal [Vendor]
							},
						}),
					}),
				}),
			}),
		})),
	})
);
