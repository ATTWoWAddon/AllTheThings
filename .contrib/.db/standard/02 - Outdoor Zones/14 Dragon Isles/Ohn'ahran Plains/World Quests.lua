---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, OHNAHRAN_PLAINS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(WORLD_QUESTS, {
			sourceQuests = {
				71232,	-- Renown of the Dragon Isles
				DF_ACCOUNT_CAMPAIGN_QUEST,
			},
			groups = sharedData({ isWorldQuest = true, }, {
				q(70067, {	-- A Message to the Nokhud
					coord = { 35.7, 39.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/100% Nokhud forces disrupted
							providers = {
								{ "n", 185350 },	-- Ravenous Bloodbeak
								{ "n", 185465 },	-- Nokhud Wardog
								{ "o", 382324 },	-- Nokhud Supplies
								{ "n", 192340 },	-- Nokhud Apprentice
								{ "n", 185353 },	-- Nokhud Huntmaster
								{ "n", 185357 },	-- Nokhud Sentry
								{ "n", 185147 },	-- Nokhud Stormcaller
								{ "n", 197867 },	-- Fallen Spirit
								{ "n", 196834 },	-- Relothina <General Supplies>
								{ "n", 197169 },	-- Urglan <Cooking Supplies>
								{ "n", 192334 },	-- Graath <Weaponsmith>
								{ "n", 196835 },	-- Huntmaster Kroshk <Wardog Trainer>
							},
						}),
					},
				}),
				q(70623, {	-- Clearing the Skies
					coord = { 70.0, 38.2, OHNAHRAN_PLAINS },
				}),
				q(72028, {	-- Fishing Frenzy!
					coord = { 76.9, 73.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/12 Fresh Fish Steak
							provider = { "i", 198350 },	-- Fresh Fish Steak
							crs = {
								194342,	-- Spawning Thresher <Lunker>
								197883,	-- Baby Thresher <Lunker>
								200038,	-- Spawning Thresher <Lunker>
							},
						}),
					},
				}),
				q(69988, {	-- Flashy Rocks
					coord = { 53.2, 50.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/6 Lightning-Infused Rock
							provider = { "i", 198138 },	-- Lightning-Infused Rock
							crs = {
								191057,	-- Thunderspine Crasher
								192941,	-- Thunderspine Rumbler
								192961,	-- Ayanga
							},
						}),
						i(198138),	-- Lightning-Infused Rock
					},
				}),
				q(70146, {	-- Highlands Rebuttal
					coord = { 81.6, 51.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/100% Eliminate Nokhud and primalist forces
							providers = {
								{ "n", 193839 },	-- Nokhud Dominator
								{ "n", 192367 },	-- Nokhud Galebringer
								{ "n", 193958 },	-- Nokhud Galebringer
								{ "n", 193840 },	-- Nokhud Raider
								{ "n", 193750 },	-- Primalist Stormsage
								{ "n", 193381 },	-- Urveda the Stormbinder
								{ "n", 193836 },	-- Windmancer Navati
								{ "n", 192364 },	-- Windscale the Stormborn
							},
						}),
					},
				}),
				q(70149, {	-- Hope for the Highlands
					coord = { 85.3, 51.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/100% Aid Displaced Nestlings, Ohn'ahran Eggs and Children of Ohn'ahra
							providers = {
								{ "n", 193379 },	-- Displaced Nestling
								{ "n", 193481 },	-- Child of Ohn'ahra
							},
							coords = {
								{ 84.8, 51.8, OHNAHRAN_PLAINS },
								{ 85.0, 56.0, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(70634, {	-- Lashed Out
					coord = { 30.9, 52.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/100% Cull lashers and rescue Novice Emerald Gardeners
							providers = {
								{ "n", 187546 },	-- Sprouting Lasher
								{ "n", 187545 },	-- Vigorous Lasher
								{ "n", 190198 },	-- Vigorous Lasher
								{ "n", 195826 },	-- Novice Emerald Gardener
								{ "n", 194588 },	-- Giant Lasher
							},
						}),
					},
				}),
				q(70549, {	-- Low Hanging Fruit
					coord = { 62.4, 57.8, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Kill a stagbeetle to take its plums
							provider = { "n", 195709 },	-- Gorging Stagbeetle
							coord = { 63.2, 55.4, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/25 Honey plums collected
							provider = { "n", 195601 },	-- Honey Plum
							coord = { 62.6, 56.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				petbattle(q(74838, {	-- Lyver
					coord = { 73.38, 68.0, OHNAHRAN_PLAINS },
					timeline = { ADDED_10_0_7 },
				})),
				q(70780, {	-- Ohn'ahran Banners
					coord = { 85.3, 45.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/10 Banners planted
							provider = { "n", 196342 },	-- [DND] Banner Target
						}),
					},
				}),
				petbattle(q(74837, {	-- Paws of Thunder
					coord = { 36.15, 52.57, OHNAHRAN_PLAINS },
					timeline = { ADDED_10_0_7 },
				})),
				q(70074, {	-- Plunder the Sundered
					coord = { 46.2, 65.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/6 Dragonscale Expedition Supplies
							providers = {
								{ "i", 198448 },	-- Dragonscale Expedition Supplies
								{ "o", 379273 },	-- Dragonscale Expedition Supplies
							},
							coords = {
								{ 43.1, 65.0, OHNAHRAN_PLAINS },
								{ 43.3, 62.4, OHNAHRAN_PLAINS },
								{ 43.3, 63.6, OHNAHRAN_PLAINS },
								{ 44.4, 61.4, OHNAHRAN_PLAINS },
								{ 44.5, 64.4, OHNAHRAN_PLAINS },
								{ 44.9, 65.9, OHNAHRAN_PLAINS },
								{ 45.0, 63.3, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/6 Mind Controlled Gorlocs slain
							providers = {
								{ "n", 187049 },	-- Sundered Oracular
								{ "n", 195959 },	-- Enraptured Lancer
								{ "n", 195961 },	-- Mesmerized Healer
								{ "n", 196048 },	-- Enraptured Hunter
								{ "n", 196968 },	-- Bound Salamander
								{ "n", 195918 },	-- Enthralled Shellcracker
								{ "n", 195960 },	-- Beguiled Aquamancer
								{ "n", 195962 },	-- Captivated Shellwarden
							},
						}),
					},
				}),
				q(70646, {	-- Pressure Valve
					coord = { 79.2, 76.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/100% Relieve the elemental pressure
							providers = {
								{ "n", 191682 },	-- Sulfuric Rager
								{ "n", 191712 },	-- Hissing Springsoul
								{ "n", 195881 },	-- Mineral Buildup
							},
							coords = {
								{ 79.0, 75.8, OHNAHRAN_PLAINS },
								{ 79.0, 74.2, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(70649, {	-- Swab Swog
					coord = { 81.4, 71.1, OHNAHRAN_PLAINS },
				}),
				q(71154, {	-- Talon Toss: Shooting 101
					coord = { 60.5, 25.7, OHNAHRAN_PLAINS }
				}),
				q(69994, {	-- The Field of Ferocity Redux: Elemental Revenge Round!
					coord = { 53.1, 37.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Primalist challenger defeated
							providers = {
								{ "n", 188713 },	-- Veshrak of the North
								{ "n", 193847 },	-- Chalsec of the Earth
								{ "n", 193848 },	-- Gethrel the South Wind
								{ "n", 193849 },	-- Rakkesh of the Flow
							},
							coord = { 53.6, 38.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69991, {	-- The Field of Ferocity Redux: Foe from the Volcano!
					coord = { 53.8, 37.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Ceeqa the Peacetaker slain
							provider = { "n", 188708 },	-- Ceeqa the Peacetaker
							coord = { 53.4, 37.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69990, {	-- The Field of Ferocity Redux: Lord of Decay!
					coord = { 53.1, 37.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Nightrot slain
							provider = { "n", 188707 },	-- Nightrot
							coord = { 53.4, 37.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69993, {	-- The Field of Ferocity Redux: Lost in the Dream!
					coord = { 53.1, 37.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Sherath slain
							provider = { "n", 188710 },	-- Sherath <The Twin Dreamers>
							coord = { 53.6, 38.0, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Taresh slain
							provider = { "n", 188711 },	-- Taresh <The Twin Dreamers>
							coord = { 53.6, 38.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69995, {	-- The Field of Ferocity Redux: Master of the Hunt!
					coord = { 53.1, 37.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Huntmaster Amaa slain
							provider = { "n", 188715 },	-- Huntmaster Amaa <Champion of the Pit>
							coord = { 53.6, 38.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69987, {	-- The Field of Ferocity Redux: Terror of the Swamp!
					coord = { 53.8, 37.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Maneet slain
							provider = { "n", 188704 },	-- Maneet <Terror of the Swamp>
							coord = { 53.4, 38.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70176, {	-- Web Victims
					coord = { 44.6, 47.4, OHNAHRAN_PLAINS },
				}),
				q(70638, {	-- Wind Breaker
					coord = { 75.1, 70.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/4 Unleashed Storm slain
							provider = { "n", 195846 },	-- Unleashed Storm
							coord = { 74.2, 72.0, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/10 Gratitude of the Wind obtained
							providers = {
								{ "n", 195844 },	-- Windfiend
								{ "n", 195854 },	-- Unbound Windscourge
							},
							coords = {
								{ 74.0, 71.8, OHNAHRAN_PLAINS },
								{ 74.2, 71.6, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				petbattle(q(71140, {	-- Two and Two Together
					coord = { 62.0, 41.6, OHNAHRAN_PLAINS },
				})),
				petbattle(q(71206, {	-- Eye of the Stormling
					coord = { 24.8, 42.7, OHNAHRAN_PLAINS },
				})),
				pvp(q(70209, {	-- Quacks and Attacks
					coord = { 43.1, 34.8, OHNAHRAN_PLAINS },
				})),
				pvp(q(72058, {	-- What Hoof We Here: Tarolekk
					coord = { 34.9, 39.1, OHNAHRAN_PLAINS },
				})),
			}),
		}),
	},
});
