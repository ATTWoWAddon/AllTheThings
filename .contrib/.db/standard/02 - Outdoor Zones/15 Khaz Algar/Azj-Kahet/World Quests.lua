---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, AZJ_KAHET, {
	n(WORLD_QUESTS, {
		sourceQuests = {
			79197,	-- Surface Bound
			TWW_ACCOUNT_CAMPAIGN_QUEST,
		},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			petbattle(q(82297, {	-- One Hungry Worm
				provider = { "n", 223406 },	-- Zaedu
				coord = { 53.9, 37.0, AZJ_KAHET },
			})),
			petbattle(q(82295, {	-- Ziriak
				provider = { "n", 223443 },	-- Ziriak
				coord = { 61.3, 37.0, NERUBAR_LOWER },
			})),
			pvp(q(80409, {	-- Polarized
				coord = { 80.2, 62.6, AZJ_KAHET },
			})),
			pvp(q(80457, {	-- Serving the Queen
				coord = { 48.0, 82.5, NERUBAR },
			})),
			q(78974, {	-- Beetle-Minded
				coord = { 71.9, 79.8, AZJ_KAHET },
			}),
			q(82526, {	-- Bug Them
				coord = { 71.1, 31.6, NERUBAR },
			}),
			q(82364, {	-- Documenting Discordance
				coord = { 60.6, 75.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Ride the Shrouded Skysilk
						provider = { "n", 223809 },	-- Shrouded Skysilk
					}),
				},
			}),
			q(82533, {	-- Dye! Dye Dye!
				coord = { 73.2, 41.2, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/15 Dyeworks laborers slain
						providers = {
							{ "n", 221852 },	-- Spinneret Scuttler
							{ "n", 222117 },	-- Violet Alchemist
							{ "n", 222124 },	-- Carmine Alchemist
							{ "n", 225177 },	-- Cerulean Alchemist
							{ "n", 221939 },	-- Spinneret Silkbearer
							{ "n", 222121 },	-- Cupric Alchemist
							{ "n", 224567 },	-- Gaudy Web-Vandal
							{ "n", 225178 },	-- Cupric Alchemist
							{ "n", 222114 },	-- Cerulean Alchemist
							{ "n", 222123 },	-- Ochre Alchemist
							{ "n", 225179 },	-- Gaudy Web-Vandal
						},
					}),
				},
			}),
			q(83718, {	-- Eggstraction
				coord = { 79.0, 78.5, AZJ_KAHET },
			}),
			q(82481, {	-- Enforcer Extermination
				coord = { 56.1, 58.4, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/12 Pale Weavelashers slain
						providers = {
							{ "n", 223361 },	-- Webwarden Enforcer <Pale Weavelashers>
							{ "n", 223363 },	-- Pale Weavelasher Grunt <Pale Weavelashers>
							{ "n", 223362 },	-- Boltweaver Enforcer <Pale Weavelashers>
							{ "n", 223364 },	-- Pale Weavelasher Apprentice <Pale Weavelashers>
						},
						coords = {
							{ 56.2, 54.8, AZJ_KAHET },
							{ 55.2, 58.2, AZJ_KAHET },
							{ 53.4, 50.8, AZJ_KAHET },
							{ 60.4, 53.0, AZJ_KAHET },
						},
					}),
				},
			}),
			q(82536, {	-- Exfiltration Operation
				coord = { 62.5, 72.0, NERUBAR },
			}),
			q(82524, {	-- Exterminate
				coord = { 63.1, 19.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/15 Nerubians slain
						providers = {
							{ "n", 214939 },	-- Kaheti Threadmancer
							{ "n", 214940 },	-- Kaheti Skirmisher
							{ "n", 214941 },	-- Kaheti Overseer
							{ "n", 222153 },	-- Dependable Skitterling
						},
						coords = {
							{ 62.8, 31.0, AZJ_KAHET },
							{ 62.4, 26.2, AZJ_KAHET },
							{ 61.8, 28.2, AZJ_KAHET },
							{ 62.8, 27.6, AZJ_KAHET },
						},
					}),
				},
			}),
			q(82324, {	-- Grub Run
				coord = { 39.6, 39.9, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/10 Razormouth Grubs gathered
						provider = { "n", 223671 },	-- Razormouth Grub
						coord = { 39.6, 40.8, AZJ_KAHET },
					}),
				},
			}),
			q(79722, {	-- Gutter Work
				coord = { 57.5, 71.1, AZJ_KAHET },
				groups = {
					i(224102),	-- Chunked Kobyss Innards (QI!)
					i(222921),	-- Mangled Kobyss Innards (QI!)
					i(224103),	-- Uncertain Kobyss Innards (QI!)
					-- i(222980),	-- Slim (PET!) (Was supposed to come from this WQ, but never happened. "Fixed" in 11.0.7 to be rewarded from the Quest Grad, Gutsy Solutions
				},
			}),
			q(82468, {	-- Let Them Win
				coord = { 30.4, 44.1, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/100% Fly through rings to gain Holy Lance
						providers = {
							{ "n", 215170 },	-- Kaheti Preysnatcher
							{ "n", 217997 },	-- Slam Scavenger
							{ "n", 215708 },	-- Kaheti War-Weaver
							{ "n", 215711 },	-- Kaheti Silksinger
							{ "n", 224083 },	-- Wounded Arathi Priest
						},
					}),
				},
			}),
			q(82297, {	-- One Hungry Worm
				coord = { 51.8, 29.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Defeat Zaedu in a Pet Battle
						provider = { "n", 223406 },	-- Zaedu <Battle Pet>
						coord = { 53.0, 31.6, AZJ_KAHET },
					}),
				},
			}),
			q(82363, {	-- Opposing Forces
				coord = { 42.2, 23.4, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Ride the Shrouded Skysilk
						provider = { "n", 223808 },	-- Shrouded Skysilk
					}),
				},
			}),
			q(82521, {	-- Pawns of Dark Masters
				coord = { 61.6, 75.0, AZJ_KAHET },
				groups = {
					objective(2, {	-- 0/100% Discordant creatures slain
						providers = {
							{ "n", 223116 },	-- Discordant Skitterling
							{ "n", 223115 },	-- Discordant Harvester
							{ "n", 223117 },	-- Discordant Swarmite
							{ "n", 223905 },	-- Discordant Swarmite
							{ "n", 223118 },	-- Discordant Hulk
							{ "n", 220653 },	-- Aberrant Deepwalker
							{ "n", 220655 },	-- Warped Sapling
							{ "n", 223119 },	-- Faceless One
							{ "n", 220656 },	-- Tentacle Slime
						},
					}),
				},
			}),
			q(81824, {	-- Skyrider Racing - City of Threads Twist
				coord = { 26.4, 7.2, NERUBAR },
			}),
			q(81825, {	-- Skyrider Racing - Maddening Deep Dip
				coord = { 77.9, 79.6, AZJ_KAHET },
			}),
			q(81829, {	-- Skyrider Racing - Pit Plunge
				coord = { 23.8, 48.4, AZJ_KAHET },
			}),
			q(81828, {	-- Skyrider Racing - Rak-Ahat Rush
				coord = { 71.2, 36.6, AZJ_KAHET },
			}),
			q(81831, {	-- Skyrider Racing - Siegehold Scuttle
				coord = { 40.2, 32.2, AZJ_KAHET },
			}),
			q(81827, {	-- Skyrider Racing - The Weaver's Wing
				coord = { 53.7, 41.2, AZJ_KAHET },
			}),
			q(82387, {	-- Slay the Goo, Save the World
				coord = { 61.3, 76.0, AZJ_KAHET },
				groups = {
					objective(2, {	-- 0/1 Faceless One slain
						provider = { "n", 223119 },	-- Faceless One
					}),
					objective(3, {	-- 0/1 Warped Sapling slain
						provider = { "n", 220655 },	-- Warped Sapling
					}),
					objective(4, {	-- 0/1 Aberrant Deepwalker slain
						provider = { "n", 220653 },	-- Aberrant Deepwalker
					}),
				},
			}),
			q(79116, {	-- Spider Optics
				coord = { 69.4, 76.6, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/6 Silkweaver Pillager slain
						provider = { "n", 218104 },	-- Silkweaver Pillager
						coord = { 73.6, 85.0, AZJ_KAHET },
					}),
				},
			}),
			q(79960, {	-- Taking it To Go
				coord = { 75.0, 77.4, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/5 Vigilant Nestguard corpses collected
						provider = { "i", 216664 },	-- Threadling Lure
					}),
					i(216664),	-- Threading Lure (QI!)
				},
			}),
			q(82266, {	-- Tower Washing Simulator
				coord = { 37.0, 34.1, NERUBAR },
				qi = 223220,	-- Kaheti All-Purpose Cleanser (PQI!)
				groups = {
					objective(1, {	-- 0/100% Royal Preservatory Maintained
						provider = { "n", 223473 },	-- Stagnant Slime
						coord = { 27.6, 27.8, NERUBAR },
					}),
				},
			}),
			q(78995, {	-- Truffle Shuffle
				coord = { 73.1, 71.4, AZJ_KAHET },
			}),
			q(82332, {	-- Unassuming Delivery Spider
				coord = { 62.6, 22.4, NERUBAR },
			}),
			q(83536, {	-- Undertide Undertaker
				coord = { 44.6, 40.9, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/100% Kobyss Slain
						providers = {
							{ "n", 226963 },	-- Undertide Preystalker
							{ "n", 226953 },	-- Undertide Luremancer
							{ "n", 226962 },	-- Undertide Lurker
							{ "n", 226961 },	-- Undertide Deepfisher
						},
						coords = {
							{ 44.8, 50.0, AZJ_KAHET },
							{ 44.8, 46.6, AZJ_KAHET },
							{ 45.2, 46.2, AZJ_KAHET },
						},
					}),
				},
			}),
			q(79958, {	-- Worm Sign, Sealed, Delivered
				coord = { 72.6, 77.1, AZJ_KAHET },
			}),
			q(79959, {	-- Wormcraft Rumble
				coord = { 73.0, 83.6, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Shyalude slain
						provider = { "n", 223834 },	-- Shyalude <Rak-Ush Freeloader>
						coord = { 74.0, 82.4, AZJ_KAHET },
					}),
				},
			}),
			n(SPECIAL, {
				q(82414, {	-- Special Assignment: A Pound of Cure
					coord = { 63.9, 17.3, AZJ_KAHET },
					groups = {
						objective(1, {	-- 0/100% Arathi's End disrupted
							providers = {
								{ "n", 222119 },	-- Arathi Prisoner
								{ "o", 441625 },	-- Nerubian Burrow
								{ "n", 216602 },	-- Nerubian Silk Balloon Mine
								{ "n", 218013 },	-- Nerubian Silk Balloon Mine
								{ "n", 224123 },	-- Nerubian Hanging Mine
								{ "n", 226753 },	-- Nerubian Hanging Mine
								{ "o", 446414 },	-- Webbing
								{ "n", 224780 },	-- Igitith ik'Tak
							},
						}),
					},
				}),
				q(82159, {	-- Special Assignment: A Pound of Cure
					-- coord = { x, y, AZJ_KAHET },
				}),
				q(82161),	-- Special Assignment: Bombs from Behind [Trigger]
				q(82531, {	-- Special Assignment: Bombs from Behind
					sourceQuests = { 82161 },	-- Special Assignment: Bombs from Behind [Trigger]
					-- coord = { XX, YY, AZJ_KAHET }
					groups = {
						objective(1, {	-- 0/1 Appropriate a Skiff
							provider = { "n", 226416 },	-- Stolen Skiff
						}),
						objective(2, {	-- 0/100% Convoy troops slain
							providers = {
								{ "n", 227724 },	-- Skittershaw
								{ "n", 226596 },	-- Convoy Protector
								{ "n", 226577 },	-- Convoy Leader
								{ "n", 226600 },	-- Chitin Commander
								{ "n", 226601 },	-- Skitterling
							},
						}),
					},
				}),
			}),
		}),
	}),
});
