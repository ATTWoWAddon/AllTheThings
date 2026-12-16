---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, HALLOWFALL, {
	n(WORLD_QUESTS, {
		sourceQuests = {
			79197,	-- Surface Bound
			TWW_ACCOUNT_CAMPAIGN_QUEST,
		},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			petbattle(q(82294, {	-- Miniature Army
				provider = { "n", 223442 },	-- Kyrie
				coord = { 57.4, 62.8, HALLOWFALL },
			})),
			petbattle(q(82298, {	-- The Thing from the Swamp
				provider = { "n", 223409 },	-- Guttergunk
				coord = { 61.1, 69.0, HALLOWFALL },
			})),
			pvp(q(81622, {	-- Bells of the Light
				coord = { 38.2, 36.4, HALLOWFALL },
			})),
			pvp(q(80412, {	-- Fending off Darkness
				coord = { 57.9, 48.9, HALLOWFALL },
			})),
			q(82254, {	-- Aquacalypse
				coord = { 45.3, 23.9, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/12 Kobyss attackers slain
						providers = {
							{ "n", 213619 },	-- Murkfin Sciomancer
							{ "n", 213622 },	-- Murkfin Depthstalker
							{ "n", 213717 },	-- Bristlespine
							{ "n", 215649 },	-- Kobyss Trickster
							{ "n", 213621 },	-- Murkfin Ravager
							{ "n", 213716 },	-- Droopfin
							{ "n", 213718 },	-- Sharpfang
							{ "n", 215648 },	-- Kobyss Fighter
						},
					}),
				},
			}),
			q(82041, {	-- Beledar's Blessing
				coord = { 24.3, 60.9, HALLOWFALL },
			}),
			q(82257, {	-- Burrow Burial
				coord = { 71.3, 56.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Nerubian Burrow Destroyed
						provider = { "o", 411984 },	-- Nerubian Burrow
						coord = { 65.0, 9.4, AZJ_KAHET },
					}),
				},
			}),
			q(82133, {	-- Documenting: Field Manual Edition
				coord = { 39.9, 74.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Ride the Cataloger's Disc
						provider = { "n", 222930 },	-- Stealthed Cataloger's Disc
					}),
				},
			}),
			q(81862, {	-- Feline Frenzy
				coord = { 41.9, 58.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Ride the Imperial Lynx
						provider = { "n", 221712 },	-- Imperial Lynx
						coord = { 42.0, 58.0, HALLOWFALL },
					}),
					objective(2, {	-- 0/100% Lynx Enrichment
						provider = { "n", 221768 },	-- Lynx Treat
						coord = { 42.0, 55.2, HALLOWFALL },
					}),
				},
			}),
			q(82259, {	-- Honoring Our Fallen
				coord = { 71.8, 61.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/6 Arathi Tinderbox
						providers = {
							{ "i", 213191 },	-- Arathi Tinderbox
							{ "o", 421909 },	-- Fallen Defender
						},
						coords = {
							{ 70.1, 62.4, HALLOWFALL },
							{ 70.6, 60.6, HALLOWFALL },
							{ 71.3, 62.5, HALLOWFALL },
							{ 71.4, 59.4, HALLOWFALL },
							{ 72.5, 61.0, HALLOWFALL },
							{ 73.4, 59.6, HALLOWFALL },
						},
					}),
				},
			}),
			q(82583, {	-- Igniting the Fire Within
				coord = { 55.2, 32.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Torch lit
						provider = { "o", 453968 },	-- Torch lit
						coord = { 55.2, 32.7, HALLOWFALL },
					}),
				},
			}),
			q(82206, {	-- Into Shadows
				coord = { 67.7, 44.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Talk to Venrie to board the skiff
						provider = { "n", 223105 },	-- Venrie Flitter <Lamplighter>
						coord = { 67.4, 44.6, HALLOWFALL },
					}),
					objective(2, {	-- 0/20 Keening Shadows slain
						provider = { "n", 223109 },	-- Keening Shadows
						coord = { 66.0, 43.8, HALLOWFALL },
					}),
				},
			}),
			q(82088, {	-- Kobyss Kibosh
				coord = { 35.4, 54.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/100% Assist the Arathi in driving back the kobyss
						providers = {
							{ "n", 213400 },	-- Ragefin Carver
							{ "n", 213405 },	-- Ragefin Shadowcaster
							{ "n", 213408 },	-- Ragefin Executioner
							{ "n", 216028 },	-- Kobyss Attackers
							{ "n", 221551 },	-- Grimslice <Ragefin Champion>
							{ "n", 213401 },	-- Order of Night Adept
							{ "n", 213406 },	-- Ragefin Necromancer
							{ "n", 215652 },	-- Ragefin Carver
							{ "n", 220621 },	-- Darkwater Tidecrusher
						},
					}),
				},
			}),
			q(82584, {	-- Light's Gambit
				coord = { 48.6, 39.4, HALLOWFALL },
				groups = {
					ach(40729),	-- Light's Gambit Champion
				},
			}),
			q(82582, {	-- Mired in Shadow
				coord = { 74.8, 50.3, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/100% Clear the Shadowmire
						providers = {
							{ "n", 216066 },	-- Parasitic Wasp
							{ "n", 216065 },	-- Bloatrot Stinger
							{ "n", 216077 },	-- Fungal Infestor
							{ "n", 215805 },	-- Sloshmuck
							{ "n", 216078 },	-- Fallowbarb
						},
					}),
				},
			}),
			q(82120, {	-- Pool Cleaner
				coord = { 51.1, 50.9, HALLOWFALL },
				sym = {{"select","achievementID",40082}},	-- Never Enough
				groups = {
					objective(1, {	-- 0/15 Kobyss slain
						providers = {
							{ "n", 215239 },	-- Hungering Necromage
							{ "n", 215242 },	-- Hungering Slicer
							{ "n", 215243 },	-- Hungering Shimmerfin
							{ "n", 217950 },	-- Kobyss
						},
						coords = {
							{ 50.8, 48.0, HALLOWFALL },
							{ 49.6, 48.0, HALLOWFALL },
							{ 51.8, 48.6, HALLOWFALL },
						},
					}),
				},
			}),
			q(81620, {	-- Recovery Job
				coord = { 56.0, 67.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Shipyard Tools
						providers = {
							{ "i", 219357 },	-- Shipyard Tools
							{ "o", 439338 },	-- Arathi Supplies
						},
						coords = {
							{ 54.3, 66.3, HALLOWFALL },
							{ 55.2, 64.8, HALLOWFALL },
							{ 55.3, 67.7, HALLOWFALL },
							{ 55.9, 66.4, HALLOWFALL },
							{ 56.4, 69.1, HALLOWFALL },
							{ 56.9, 67.9, HALLOWFALL },
							{ 57.1, 66.8, HALLOWFALL },
							{ 57.4, 69.4, HALLOWFALL },
						},
					}),
				},
			}),
			q(82197, {	-- Reserve Rumpus
				coord = { 42.0, 52.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Duel Arathi Recruits
						providers = {
							{ "n", 214429 },	-- Arathi Reserve
							{ "n", 215727 },	-- Arathi Reserve
						},
						coords = {
							{ 41.2, 52.6, HALLOWFALL },
							{ 41.8, 52.2, HALLOWFALL },
						},
					}),
				},
			}),
			q(82258, {	-- Sieging Siege Weapons
				coord = { 56.8, 66.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/4 Keg of Black Powder
						providers = {
							{ "i", 213630 },	-- Keg of Black Powder
							{ "o", 411930 },	-- Blackpowder Barrel
						},
						coords = {
							{ 55.0, 65.0, HALLOWFALL },
							{ 56.9, 66.5, HALLOWFALL },
							{ 58.6, 65.9, HALLOWFALL },
						},
					}),
					objective(2, {	-- 0/4 Blackpowder Barrel Placed
						provider = { "o", 434813 },	-- Blackpowder Barrel
						coord = { 59.4, 65.5, HALLOWFALL },
					}),
				},
			}),
			q(81815, {	-- Skyrider Racing - Dunelle's Detour
				coord = { 72.8, 38.4, HALLOWFALL },
			}),
			q(81818, {	-- Skyrider Racing - Light's Redoubt Descent
				coord = { 41.4, 67.3, HALLOWFALL },
			}),
			q(81822, {	-- Skyrider Racing - Mereldar Meander
				coord = { 39.0, 61.4, HALLOWFALL },
			}),
			q(81819, {	-- Skyrider Racing - Stillstone Slalom
				coord = { 60.4, 26.0, HALLOWFALL },
			}),
			q(81816, {	-- Skyrider Racing - Tenir's Traversal
				coord = { 59.2, 68.9, HALLOWFALL },
			}),
			q(81823, {	-- Skyrider Racing - Velhan's Venture
				coord = { 54.1, 17.6, HALLOWFALL },
			}),
			q(82586, {	-- Spore Ender (previous questID 82588?)
				coord = { 60.2, 62.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Darkcap Tain slain
						provider = { "n", 226285 },	-- Darkcap Tain
						coord = { 61.0, 65.2, HALLOWFALL },
					}),
					objective(2, {	-- 0/30 Fragrant Mirespores
						provider = { "i", 225655 },	-- Fragrant Mirespores
						crs = {
							220734,	-- Sludgeborn Shambler
							221362,	-- Mirehat Fungalmancer
							221363,	-- Mirehat Sporedancer
							221366,	-- Cultivated Mireshroom
							221464,	-- Cultivated Mireshroom
							226285,	-- Darkcap Tain
						},
					}),
				},
			}),
			q(82585, {	-- With Great Pyre
				coord = { 68.2, 35.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Wield the Gift of Pure Flame
						provider = { "i", 225555 },	-- Periapt of Pure Flame
					}),
					objective(2, {	-- 0/6 Hollow Gigantobella slain
						provider = { "n", 226065 },	-- Hollow Gigantobella
						coord = { 70.8, 34.6, HALLOWFALL },
					}),
					i(225555),	-- Periapt of Pure Flame (QI!)
				},
			}),
			q(82288, {	-- Work Hard, Play Hard
				coord = { 41.8, 55.3, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/4 Play with orphan
						provider = { "n", 214386 },	-- Arathi Orphan
						coord = { 40.8, 50.8, HALLOWFALL },
					}),
					ach(40150),	-- Children's Entertainer
				},
			}),
			n(SPECIAL, {
				q(82852, {	-- Special Assignment: Lynx Rescue
					objective(2, {	-- 0/4 Hunt Vanishing Nightmares
						provider = { "n", 224922 },	-- Vanishing Nightmare
						coord = { 65.6, 61.4, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Find and befriend a lost lynx
						provider = { "n", 225022 },	-- Lost Lynx
					}),
					-- coord = { x, y, HALLOWFALL },
				}),
				q(82158, {	-- Special Assignment: Lynx Rescue
					-- coord = { x, y, HALLOWFALL },
				}),
				q(82157),	-- Special Assignment: Rise of the Colossals [Trigger]
				q(82787, {	-- Special Assignment: Rise of the Colossals
					-- coord = { x, y, HALLOWFALL },
					groups = {
						objective(1, {	-- 0/3 Bleak Chum
							provider = { "i", 224183 },	-- Bleak Chum
							crs = {
								224745,	-- Bleak Seatamer
								224746,	-- Bleak Beastbreaker
								224747,	-- Bleak Flesh-Taker
								224748,	-- Bleak Beak-Carver
								224749,	-- Bleak Claw-Eater
							},
						}),
						objective(2, {	-- 0/3 Colossals Slain
							providers = {
								{ "n", 224589 },	-- Colossal Crab <Tamed Kobyss Monstrosity>
								{ "n", 224594 },	-- Colossal Makrura <Tamed Kobyss Monstrosity>
								{ "n", 224622 },	-- Colossal Salamanther <Tamed Kobyss Monstrosity>
								{ "n", 224592 },	-- Colossal Arathi Amalgam <Reanimated Kobyss Monstrosity>
								{ "n", 224621 },	-- Colossal Eel <Tamed Kobyss Monstrosity>
							},
						}),
					},
				}),
			}),
		}),
	}),
});
