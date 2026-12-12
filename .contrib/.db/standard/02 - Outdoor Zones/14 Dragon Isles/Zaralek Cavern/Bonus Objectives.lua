---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, ZARALEK_CAVERN, {
	timeline = { ADDED_10_1_0 },
	groups = {
		n(BONUS_OBJECTIVES, {
			n(QUESTS, sharedData({ repeatable = true }, {
				q(75612, {	-- Cascades Calling
					coord = { 42.4, 73.8, ZARALEK_CAVERN },
					groups = {
						objective(2, {	-- 0/1 Frigidus Defeated
							provider = { "n", 204425 },	-- Frigidus
							coord = { 44.2, 74.2, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75455, {	-- Conspiracy of Flames
					coord = { 32.1, 42.7, ZARALEK_CAVERN },
				}),
				q(75471, {	-- Crystalline Survey
					coord = { 61.7, 46.4, ZARALEK_CAVERN },
					groups = {
						objective(2, {	-- 0/1 Agitated Crystalline slain
							provider = { "n", 204099 },	-- Agitated Crystalline
							coord = { 62.8, 47.2, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75664, {	-- Discordant Crystals
					coord = { 57.4, 65.1, ZARALEK_CAVERN },
					groups = {
						objective(2, {	-- 0/8 Discordant Chips destroyed
							provider = { "n", 204677 },	-- Discordant Chip
							coord = { 56.0, 66.0, ZARALEK_CAVERN },
						}),
						objective(3, {	-- 0/1 Kill Credit: Discordant Crystals Participation slain
							providers = {
								{ "n", 201062 },	-- Living Cluster
								{ "n", 204676 },	-- Discordant Lodestone
								{ "n", 204686 },	-- Raging Cluster
								{ "n", 201063 },	-- Crystalline Walker
								{ "n", 204677 },	-- Discordant Chip
							},
						}),
					},
				}),
				q(75611, {	-- Glimmerfish Before It's Gone
					coord = { 43.8, 69.0, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Giant Glimmerfish Attacked
							provider = { "n", 204389 },	-- Giant Glimmerfish
							coord = { 40.6, 75.4, ZARALEK_CAVERN },
						}),
						i(205179),	-- Glimmerfish Scale (QI!)
					},
				}),
				q(75478, {	-- Hungry Hungry Hydra
					coord = { 46.8, 23.9, ZARALEK_CAVERN },
				}),
				q(75451, {	-- Imperfect Balance
					coord = { 36.3, 52.2, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Fury of the Caldera slain
							provider = { "n", 204108 },	-- Fury of the Caldera
							coord = { 35.2, 51.6, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75461, {	-- Magmaclaw Matriarch
					coord = { 48.8, 29.0, ZARALEK_CAVERN },
					groups = {
						objective(2, {	-- 0/1 Kill Credit: Magmaclaw Matriarch Participation slain
							providers = {
								{ "n", 203933 },	-- Magmaclaw Supplicant
								{ "n", 203934 },	-- Magmaclaw Queen
							},
							coords = {
								{ 47.2, 26.6, ZARALEK_CAVERN },
								{ 47.2, 25.2, ZARALEK_CAVERN },
							},
						}),
					},
				}),
				q(75705, {	-- Monument Maintenance
					coord = { 58.4, 67.8, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Crumbling Statue restored
							provider = { "n", 204710 },	-- Crumbling Statue
						}),
					},
				}),
				q(75454, {	-- Mortar Warfare
					coord = { 39.8, 43.7, ZARALEK_CAVERN },
				}),
				q(75450, {	-- Seismic Ceremony
					coord = { 34.1, 47.1, ZARALEK_CAVERN },
				}),
				q(75222, {	-- Shellfire
					coord = { 58.1, 49.5, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Big Bessie extinguished
							provider = { "n", 203278 },	-- Big Ol' Bessie
							coord = { 57.6, 49.2, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75370, {	-- Smellincense
					coord = { 60.8, 55.5, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Delvert's Incense Pot filled
							provider = { "n", 203701 },	-- Incense Pot
							coord = { 63.0, 54.0, ZARALEK_CAVERN },
						}),
						objective(2, {	-- 0/1 Underlight Moth slain
							provider = { "n", 203851 },	-- Underlight Moth
							coord = { 62.0, 51.2, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75441, {	-- Smelly Scramble
					coord = { 57.6, 57.1, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Muskmettle's concotion made by returning smellies to pot
							provider = { "n", 203889 },	-- Muskmettle the Smellomancer
							coord = { 57.6, 57.0, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75156, {	-- Stress Express
					coord = { 64.5, 51.4, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Wagon pushed into Loamm
							provider = { "n", 203065 },	-- Busted Wagon
							coord = { 58.6, 54.4, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75494, {	-- Strike the Colors
					coord = { 43.6, 25.0, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Neltharion's banners replaced
							provider = { "n", 204173 },	-- Brimstone Banner
						}),
					},
				}),
				q(75624, {	-- The Champion's Challenge
					coord = { 44.1, 80.7, ZARALEK_CAVERN },
				}),
				q(74352, {	-- Whirling Zephyr
					coord = { 57.5, 65.5, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Primal Squallcaller slain
							providers = {
								{ "n", 201724 },	-- Primal Squallcaller
								{ "n", 201725 },	-- Windbound Striker
							},
							coords = {
								{ 58.4, 67.8, ZARALEK_CAVERN },
								{ 58.0, 66.8, ZARALEK_CAVERN },
							},
						}),
						objective(2, {	-- 0/1 Greater Storm Pylon destroyed
							provider = { "n", 201262 },	-- Greater Storm Pylon
							coord = { 58.2, 67.4, ZARALEK_CAVERN },
						}),
						i(203706),	-- Hurricane Scepter
					},
				}),
			})),
			n(REWARDS, {
				i(205248, {	-- Clanging Dirt-Covered Pouch
					i(204715),	-- Unearthed Fragrant Coin
				}),
				i(205247, {	-- Clinking Dirt-Covered Pouch
					i(204715),	-- Unearthed Fragrant Coin
				}),
			}),
		}),
	},
});
