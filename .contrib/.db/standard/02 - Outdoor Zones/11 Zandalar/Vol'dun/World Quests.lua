---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(ZANDALAR, VOLDUN, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
			lvl = { 50 },
		},{
			q(52798, {	-- A Few More Charges
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Use the Lectric Frequency Modulator
						provider = { "n", 143377 },	-- Lectric Frequency Modulator
					}),
					objective(2, {	-- 0/100% Feed lashers to the ranishu
						providers = {
							{ "n", 139492 },	-- Caromzar Cactus
							{ "n", 139772 },	-- Ridge Lasher
							{ "n", 139929 },	-- Cracked Pricklevine
							{ "n", 142895 },	-- Golden Lash
						},
						coords = {
							{ 29.4, 68.0, VOLDUN },
							{ 29.8, 67.8, VOLDUN },
							{ 29.4, 69.4, VOLDUN },
						},
					}),
					h(ach(13041)),	-- Hungry, Hungry Ranishu
				},
			}),
			q(49013),	-- A Jolt of Power
			q(51238),	-- Abandoned in the Burrows
			q(51105),	-- Ak'tar
			q(53294, {	-- Akunda's Bite Cluster
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Akunda's Bite Cluster
						provider = { "n", 143427 },	-- Akunda's Bite Cluster
						coord = { 49.2, 37.4, VOLDUN },
					}),
				},
			}),
			q(51095),	-- Ashmane
			q(54245, {	-- Azerite Altercation (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Acquire Azerite
						provider = { "n", 146917 },	-- Enraged Azerite Elemental
						coord = { 36.4, 51.4, VOLDUN },
					}),
					i(164767),	-- Unrefined Azerite Shard (QI!)
				},
			}),
			q(54246, {	-- Azerite Altercation (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Acquire Azerite
						provider = { "n", 146917 },	-- Enraged Azerite Elemental
						coord = { 36.4, 51.4, VOLDUN },
					}),
					i(164767),	-- Unrefined Azerite Shard (QI!)
				},
			}),
			q(52849),	-- Azerite Empowerment
			q(51185),	-- Azerite Empowerment
			q(51422),	-- Azerite Madness
			q(50975),	-- Azerite Mining
			q(52875),	-- Azerite Mining
			q(54644),	-- Azerite Transport (Faction Assault WQ)
			q(51428),	-- Azerite Wounds
			q(51096),	-- Azer'tor
			q(51117),	-- Bajiani the Slick
			q(54272, {	-- Battle Bots (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				sym = {{"select","objectID",
					311903,	-- Loose Parts (A)
				}},
				groups = {
					objective(1, {	-- 0/10 Alkalescent Salt
						provider = { "i", 165852 },	-- Alkalescent Salt
						crs = {
							136553,	-- Saltspine Krolusk
							139361,	-- Krolusk Hatchling
						},
					}),
					objective(2, {	-- 0/1 Give Salts to Binny
						provider = { "n", 147649 },	-- Binny Sprigspinner
						coord = { 42.2, 41.6, VOLDUN },
					}),
				},
			}),
			q(54273, {	-- Battle Bots (Faction Assault WQ)
				races = HORDE_ONLY,
				sym = {{"select","objectID",
					311902,	-- Loose Parts (H)
				}},
				groups = {
					objective(1, {	-- 0/10 Alkalescent Salt
						provider = { "i", 165852 },	-- Alkalescent Salt
						crs = {
							136553,	-- Saltspine Krolusk
							139361,	-- Krolusk Hatchling
						},
					}),
					objective(2, {	-- 0/1 Give Salts to Blixthraz
						provider = { "n", 147638 },	-- Blixthraz Blastcharge
						coord = { 41.2, 43.2, VOLDUN },
					}),
				},
			}),
			q(51641),	-- Beachhead
			q(54609, {	-- Beastlord Drakara (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Beastlord Drakara slain
						provider = { "n", 148477 },	-- Beastlord Drakara
						coord = { 34.8, 42.4, VOLDUN },
					}),
				},
			}),
			q(54638, {	-- Beat Up the Drums (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Drox'ar Morgar slain
						provider = { "n", 148510 },	-- Drox'ar Morgar
						coord = { 36.8, 63.2, VOLDUN },
					}),
				},
			}),
			q(51210),	-- Blast Back the Siege
			q(51097),	-- Bloated Krolusk
			q(51118),	-- Bloodwing Bonepicker
			q(53298, {	-- Blooming Star Moss
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Star Moss Gathered
						provider = { "n", 143403 },	-- Blooming Star Moss
					}),
				},
			}),
			q(54254, {	-- Bombs Away (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dargun the Stone slain
						provider = { "n", 147451 },	-- Dargun the Stone
						coord = { 33.2, 48.8, VOLDUN },
					}),
					objective(2, {	-- 0/10 Horde soldiers slain
						providers = {
							{ "n", 144911 },	-- Wounded Grunt
							{ "n", 145008 },	-- Honorbound Spiritcaller
							{ "n", 145180 },	-- Honorbound Shadow Hunter
							{ "n", 148185 },	-- Deathstalker Assassin
							{ "n", 144958 },	-- Honorbound Grunt
							{ "n", 145028 },	-- Honorbound Shadow Hunter
							{ "n", 145181 },	-- Honorbound Spiritcaller
							{ "n", 148212 },	-- Infested Grunt
							{ "n", 145002 },	-- Wounded Grunt
							{ "n", 145163 },	-- Honorbound Grunt
							{ "n", 147396 },	-- Honorbound Priest
							{ "n", 148513 },	-- Deathstalker Assassin
						},
					}),
					objective(3, {	-- 0/1 Unstable Azerite Grenade
						providers = {
							{ "i", 164741 },	-- Unstable Azerite Grenade
							{ "o", 307028 },	-- Azerite Grenades
						},
						coords = {
							{ 32.3, 51.4, VOLDUN },
							{ 32.4, 47.2, VOLDUN },
							{ 32.9, 50.4, VOLDUN },
							{ 33.7, 47.2, VOLDUN },
							{ 33.7, 48.5, VOLDUN },
							{ 34.1, 45.8, VOLDUN },
						},
					}),
				},
			}),
			q(54253, {	-- Bombs Away (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Harla Darkblade slain
						provider = { "n", 147449 },	-- Harla Darkblade
						coord = { 33.2, 48.8, VOLDUN },
					}),
					objective(2, {	-- 0/10 Alliance soldiers slain
						providers = {
							{ "n", 144959 },	-- 7th Legion Infantryman
							{ "n", 145178 },	-- 7th Legion Vicar
							{ "n", 146294 },	-- 7th Legion Voidcaster
							{ "n", 147236 },	-- 7th Legion Flamecaster
							{ "n", 148129 },	-- Wounded Infantryman
							{ "n", 144981 },	-- SI:7 Assassin
							{ "n", 145179 },	-- 7th Legion Infantryman
							{ "n", 147079 },	-- 7th Legion Marksman
							{ "n", 147239 },	-- 7th Legion Scout
							{ "n", 145036 },	-- 7th Legion Vicar
							{ "n", 145183 },	-- SI:7 Assassin
							{ "n", 147080 },	-- Battlefield Mechanic
						},
					}),
					objective(3, {	-- 0/1 Unstable Azerite Grenade
						providers = {
							{ "i", 164741 },	-- Unstable Azerite Grenade
							{ "o", 307028 },	-- Azerite Grenades
						},
						coords = {
							{ 32.3, 51.4, VOLDUN },
							{ 32.4, 47.2, VOLDUN },
							{ 32.9, 50.4, VOLDUN },
							{ 33.7, 47.2, VOLDUN },
							{ 33.7, 48.5, VOLDUN },
							{ 34.1, 45.8, VOLDUN },
						},
					}),
				},
			}),
			q(50848, {	-- Brgl-Lrgl the Basher
				objective(1, {	-- 0/1 Brgl-Lrgl the Basher slain
					provider = { "n", 134643 },	-- Brgl-Lrgl the Basher
					coord = { 30.0, 46.2, VOLDUN },
				}),
				n(134643, {	-- Brgl-Lrgl the Basher
					questID = 50663,
					description = "This rare is only up when its associated world quest is active.",
					coord = { 29.78, 46.47, VOLDUN },
					repeatable = true,
					groups = {
						i(161044),	-- Tideflat Brute's Greatbelt
					},
				}),
			}),
			q(51155),	-- Brgl-Lrgl the Basher
			q(51791, {	-- Bubbling Totem Testing
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Court of Zak'rajan disrupted
						providers = {
							{ "n", 129496 },	-- Sandspinner Weaver
							{ "n", 129505 },	-- Sandspinner Hunter
							{ "n", 129497 },	-- Sandspinner Spiderling
							{ "n", 129498 },	-- Sandspinner Spiderling
							{ "n", 129499 },	-- Sandspinner Egg
							{ "n", 124211 },	-- Ruincrawler
							{ "n", 137721 },	-- Ruincrawler
						},
					}),
				},
			}),
			q(51793, {	-- Bubbling Totem Testing
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Court of Zak'rajan disrupted
						providers = {
							{ "n", 129496 },	-- Sandspinner Weaver
							{ "n", 129505 },	-- Sandspinner Hunter
							{ "n", 129497 },	-- Sandspinner Spiderling
							{ "n", 129498 },	-- Sandspinner Spiderling
							{ "n", 129499 },	-- Sandspinner Egg
							{ "n", 124211 },	-- Ruincrawler
							{ "n", 137721 },	-- Ruincrawler
						},
					}),
				},
			}),
			q(49345, {	-- Buried Treasure
				groups = {
					objective(1, {	-- 0/10 Ancient Coin
						provider = { "i", 159828 },	-- Ancient Coin
						coord = { 43.8, 53.8, VOLDUN },
						cr = 136997,	-- Ancient Exile
					}),
				},
			}),
			q(51250),	-- Buzz Off!
			q(55343, {	-- Calligraphy
				races = HORDE_ONLY,
			}),
			q(53325, {	-- Coarse Storm Silver
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Coarse Storm Silver
						provider = { "i", 163626 },	-- Coarse Storm Silver
					}),
				},
			}),
			q(51098),	-- Commodore Calhoun
			q(51562, {	-- Damaged Goods
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/8 Ashvane Pirates slain
						providers = {
							{ "n", 124635 },	-- Ashvane Enforcer <Ashvane Trading Co.>
							{ "n", 124816 },	-- Ashvane Enforcer <Ashvane Trading Co.>
							{ "n", 128444 },	-- Redrock Laborer <Ashvane Trading Co.>
							{ "n", 139239 },	-- Shady Deckhand
							{ "n", 124667 },	-- Ashvane Overseer <Ashvane Trading Co.>
							{ "n", 125307 },	-- Redrock Laborer <Ashvane Trading Co.>
							{ "n", 128445 },	-- Redrock Laborer <Ashvane Trading Co.>
							{ "n", 139621 },	-- Ashvane Pirate
							{ "n", 124697 },	-- Ashvane Deckhand <Ashvane Trading Co.>
							{ "n", 128442 },	-- Ashvane Cannoneer <Ashvane Trading Co.>
							{ "n", 128617 },	-- Shady Deckhand
						},
					}),
					i(160923),	-- Torch (QI!)
				},
			}),
			q(51559, {	-- Damaged Goods
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/8 Ashvane Pirates slain
						providers = {
							{ "n", 124635 },	-- Ashvane Enforcer <Ashvane Trading Co.>
							{ "n", 124816 },	-- Ashvane Enforcer <Ashvane Trading Co.>
							{ "n", 128444 },	-- Redrock Laborer <Ashvane Trading Co.>
							{ "n", 139239 },	-- Shady Deckhand
							{ "n", 124667 },	-- Ashvane Overseer <Ashvane Trading Co.>
							{ "n", 125307 },	-- Redrock Laborer <Ashvane Trading Co.>
							{ "n", 128445 },	-- Redrock Laborer <Ashvane Trading Co.>
							{ "n", 139621 },	-- Ashvane Pirate
							{ "n", 124697 },	-- Ashvane Deckhand <Ashvane Trading Co.>
							{ "n", 128442 },	-- Ashvane Cannoneer <Ashvane Trading Co.>
							{ "n", 128617 },	-- Shady Deckhand
						},
					}),
					i(160923),	-- Torch (QI!)
				},
			}),
			q(54189, {	-- Desert Crawl (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Crawler Mine Parts
						providers = {
							{ "i", 164742 },	-- Crawler Mine Parts
							{ "o", 311182 },	-- Crawler Mine Parts
						},
					}),
					objective(2, {	-- 0/1 Use remote mine controls
						provider = { "o", 311183 },	-- Remote Mine Controls
						coord = { 36.4, 59.0, VOLDUN },
					}),
					objective(3, {	-- 0/1 Ace Steam Tank destroyed
						provider = { "n", 147115 },	-- Ace Steam Tank
					}),
				},
			}),
			petbattle(q(52878, {	-- Desert Survivors
				provider = { "n", 142054 },	-- Kusa
			})),
			q(51780, {	-- Dinner for Dolly and Dot
				groups = {
					objective(1, {	-- 0/12 Speckled Egg
						providers = {
							{ "i", 155679 },	-- Speckled Egg
							{ "o", 278594 },	-- Speckled Egg
						},
					}),
					objective(2, {	-- 0/6 Buzzard Meat
						provider = { "i", 155680 },	-- Buzzard Meat
						crs = {
							139071,	-- Bonebeak Buzzard
							139072,	-- Bonebeak Buzzard
						},
					}),
				},
			}),
			q(51121),	-- Enraged Krolusk
			q(51792, {	-- Erupting Totem Testing
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Court of Zak'rajan disrupted
						providers = {
							{ "n", 129496 },	-- Sandspinner Weaver
							{ "n", 129505 },	-- Sandspinner Hunter
							{ "n", 129497 },	-- Sandspinner Spiderling
							{ "n", 129498 },	-- Sandspinner Spiderling
							{ "n", 129499 },	-- Sandspinner Egg
							{ "n", 124211 },	-- Ruincrawler
							{ "n", 137721 },	-- Ruincrawler
						},
					}),
				},
			}),
			q(51794, {	-- Erupting Totem Testing
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Court of Zak'rajan disrupted
						providers = {
							{ "n", 129436 },	-- Soul-Trapped Guardian
							{ "n", 129496 },	-- Sandspinner Weaver
							{ "n", 129505 },	-- Sandspinner Hunter
							{ "n", 129497 },	-- Sandspinner Spiderling
							{ "n", 129498 },	-- Sandspinner Spiderling
							{ "n", 129499 },	-- Sandspinner Egg
							{ "n", 124211 },	-- Ruincrawler
							{ "n", 137721 },	-- Ruincrawler
						},
					}),
				},
			}),
			q(54643),	-- Evezon the Eternal (Faction Assault WQ)
			q(51900),	-- Faithless Follow-Through
			q(51924),	-- Faithless Follow-Through
			q(51156, {	-- Fangcaller Xorreth
				objective(1, {	-- 0/1 Fangcaller Xorreth slain
					provider = { "n", 136323 },	-- Fangcaller Xorreth
					coord = { 53.6, 34.8, VOLDUN },
				}),
				n(136323, {	-- Fangcaller Xorreth
					questID = 51065,
					description = "This rare is only up when its associated world quest is active.",
					coord = { 53.60, 35.01, VOLDUN },
					groups = {
						i(162612),	-- Cobra Priest's Headdress
					},
				}),
			}),
			q(51285),	-- Feeding Frenzy
			q(51565),	-- Feeding Frenzy
			q(51198, {	-- Fertilizer Duty
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Fertilizer
						provider = { "n", 136770 },	-- Fertilizer
					}),
				},
			}),
			q(51564, {	-- Fertilizer Duty
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Fertilizer
						provider = { "n", 136770 },	-- Fertilizer
					}),
				},
			}),
			q(54649),	-- Flames of War (Faction Assault WQ)
			q(53296, {	-- Flourishing Sea Stalks
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Sea Stalk
						provider = { "i", 163588 },	-- Flourishing Sea Stalk
					}),
				},
			}),
			q(54645, {	-- Fury of the Earth (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Rockfury slain
						provider = { "n", 148558 },	-- Rockfury
						coord = { 43.0, 38.6, VOLDUN },
					}),
				},
			}),
			q(51157, {	-- Golanar
				objective(1, {	-- 0/1 Golanar slain
					provider = { "n", 129027 },	-- Golanar <The River Lord>
					coord = { 59.2, 8.4, VOLDUN },
				}),
				n(129027, {	-- Golanar
					questID = 50362,
					description = "This rare is only up when its associated world quest is active.",
					coords = {
						{ 57.6, 6.40, VOLDUN },
						{ 59.6, 8.80, VOLDUN },
					},
					groups = {
						i(160972),	-- Herculean Golden Sword
					},
				}),
			}),
			q(54646, {	-- Grand Marshal Fury (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grand Marshal Fury slain
						provider = { "n", 146942 },	-- Grand Marshal Fury
						coord = { 39.4, 37.4, VOLDUN },
					}),
				},
			}),
			q(51099),	-- Gut-Gut the Glutton
			q(51108, {	-- Hivemother Kraxi
				provider = { "n", 130443 },	-- Hivemother Kraxi
				groups = {
					objective(1, {	-- 0/1 Hivemother Kraxi slain
						provider = { "n", 130443 },	-- Hivemother Kraxi
						coord = { 53.6, 53.4, VOLDUN },
					}),
				},
			}),
			q(51228, {	-- Instant Meat, Ready to Eat
				races = HORDE_ONLY,
				qi = 159796,	-- Meatification Potion (PQI!)
				groups = {
					objective(1, {	-- 0/15 Broiled Buzzard Meat
						providers = {
							{ "i", 159794 },	-- Broiled Buzzard Meat
							{ "o", 288189 },	-- Bonebeak Scavenger Meat
							{ "o", 288190 },	-- Bonebeak Scavenger Meat
						},
					}),
					objective(2, {	-- 0/15 Steaming Crab Meat
						providers = {
							{ "i", 159795 },	-- Steaming Crab Meat
							{ "o", 288191 },	-- Brineclaw Meat
							{ "o", 288192 },	-- Brineclaw Meat
						},
					}),
				},
			}),
			q(51239),	-- Instructions Not Included
			q(51180, {	-- Instructions Not Included
				races = HORDE_ONLY,	-- very slim chance this isn't Horde only but given that there are 8 versions of the quest with 4 marked Alliance only it's more likely than not (could still use verification though)
				groups = {
					objective(1, {	-- 0/8 Brine Basin wildlife slain
						providers = {
							{ "n", 124016 },	-- Saltspine Krolusk
							{ "n", 124019 },	-- Brine Beetle
							{ "n", 133234 },	-- Krolusk Dunemite
							{ "n", 136664 },	-- Bonebeak Vulture
						},
						coords = {
							{ 58.2, 39.2, VOLDUN },
							{ 58.0, 40.8, VOLDUN },
							{ 57.4, 41.2, VOLDUN },
							{ 57.4, 40.6, VOLDUN },
						},
					}),
				},
			}),
			q(51931),	-- Instructions Not Included
			q(51174),	-- Instructions Not Included
			q(51181),	-- Instructions Not Included
			q(51925),	-- Instructions Not Included
			q(51933),	-- Instructions Not Included
			q(51928),	-- Instructions Not Included
			q(53885, {	-- Isolated Victory (Faction Assault WQ)
				provider = { "n", 135804 },	-- Hoarder Jena <Voldunai Emissary>
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Ride Aviash to the target
						provider = { "n", 145670 },	-- Aviash
						coord = { 32.4, 46.6, VOLDUN },
					}),
					objective(3, {	-- 0/100% Sabotage the Alliance airship
						providers = {
							{ "n", 145750 },	-- Alliance Supplies
							{ "n", 145771 },	-- Barnil Blackbarrel <Gunnery Officer>
							{ "n", 145778 },	-- Valrisa Windcoil <Special Operative>
							{ "n", 145645 },	-- 7th Legion Marine
							{ "n", 145769 },	-- 7th Legion Battlemage
							{ "n", 145801 },	-- Airship Engineer
							{ "n", 148659 },	-- 7th Legion Frostguard
							{ "n", 148684 },	-- 7th Legion Frostguard
							{ "n", 145649 },	-- Airship Crewman
							{ "n", 145787 },	-- Steelbore Cannoneer
							{ "n", 148278 },	-- 7th Legion Frostguard
							{ "n", 148660 },	-- 7th Legion Frostguard
						},
					}),
					objective(4, {	-- 0/1 Ride Aviash to safety
						provider = { "n", 145675 },	-- Aviash
						coord = { 42.2, 31.8, VOLDUN },
					}),
				},
			}),
			q(54574, {	-- Jin'tago (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Jin'tago slain
						provider = { "n", 148456 },	-- Jin'tago
						coord = { 33.2, 71.4, VOLDUN },
					}),
				},
			}),
			q(51100),	-- Jumbo Sandsnapper
			q(51125),	-- Jungleweb Hunter
			q(51102),	-- Kamid the Trapper
			petbattle(q(52850, {	-- Keeyo's Champions of Vol'dun
				provider = { "n", 141879 },	-- Keeyo
			})),
			q(51429),	-- King Clickyclack
			q(51252),	-- Kiro's Desert Flower
			q(51635),	-- Make Loh Go
			q(54134, {	-- Many Fine Heroes (Faction Assault WQ)
				provider = { "n", 135446 },	-- Vindicator Jaelaana <7th Legion Emissary>
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Meet up with Shandris Feathermoon
						provider = { "n", 147350 },	-- Shandris Feathermoon <General of the Sentinel Army>
						coord = { 37.6, 60.8, VOLDUN },
					}),
					objective(3, {	-- 0/6 Demolishers destroyed
						provider = { "n", 147394 },	-- Demolisher
					}),
					objective(4, {	-- 0/1 Siege Tank destroyed
						provider = { "n", 147450 },	-- Horde Siege Tank
					}),
					objective(5, {	-- 0/5 Siege Weapons destroyed
						providers = {
							{ "n", 144720 },	-- Hardened Warrior
							{ "n", 145013 },	-- Goblin Technician
							{ "n", 147189 },	-- Veteran Berserker
							{ "n", 149303 },	-- Hardened Warrior
							{ "n", 144725 },	-- Bloodthirsty Headhunter
							{ "n", 146061 },	-- Sin' dorei Bloodknight
							{ "n", 147219 },	-- Watchful Lookout
							{ "n", 155222 },	-- Veteran Crew
						},
					}),
					objective(6, {	-- 0/1 Cloudbreaker Shaman
						provider = { "n", 144727 },	-- Cloudbreaker Shaman
						coord = { 36.2, 65.6, VOLDUN },
					}),
					objective(7, {	-- 0/1 Trueshot Marksman
						provider = { "n", 147028 },	-- Trueshot Marksman
						coord = { 37.2, 68.6, VOLDUN },
					}),
					objective(8, {	-- 0/1 Experienced Champion
						provider = { "n", 147469 },	-- Experienced Champion
						coord = { 35.6, 67.8, VOLDUN },
					}),
					objective(9, {	-- 0/1 Emisa Flametwist slain
						provider = { "n", 148782 },	-- Emisa Flametwist <Horde Champion>
						coord = { 38.2, 67.2, VOLDUN },
					}),
				},
			}),
			q(50851, {	-- Mor'fani the Exile
				objective(1, {	-- 0/1 Mor'fani the Exile slain
					provider = { "n", 134694 },	-- Mor'fani the Exile
					coord = { 37.4, 88.2, VOLDUN },
				}),
				n(134694, {	-- Mor'fani the Exile
					questID = 50666,
					description = "This rare is only up when its associated world quest is active.",
					coord = { 37.41, 88.71, VOLDUN },
					repeatable = true,
					groups = {
						i(162616),	-- Master Dinomancer's Tunic
					},
				}),
			}),
			q(51153),	-- Mor'fani the Exile
			q(54287, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 147752 },	-- Captive Sethrak
						{ "n", 147763 },	-- Banners Burned
						{ "n", 144817 },	-- Abyssal Eel
						{ "n", 145495 },	-- Darktide Mrrgl-gurk
						{ "n", 144769 },	-- Darktide Sorceress
						{ "n", 144777 },	-- Darktide Marauder
						{ "n", 144816 },	-- Darktide Slaver
						{ "n", 145299 },	-- Harpoon Launcher
						{ "n", 144770 },	-- Darktide Witch
						{ "n", 144778 },	-- Darktide Champion
						{ "n", 144818 },	-- Darktide Skirmisher
					},
				}),
				a(i(165605)),	-- Azsharan Medallion [A] (QS!)
				h(i(165668)),	-- Azsharan Medallion [H] (QS!)
			}),
			q(51103),	-- Nez'ara
			q(51834),	-- No Negotiations
			q(54170, {	-- Ormin Rocketbop (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ormin Rocketbop slain
						provider = { "n", 146979 },	-- Ormin Rocketbop <Weapon Specialist>
						coord = { 36.0, 49.6, VOLDUN },
					}),
				},
			}),
			q(53300, {	-- Overgrown Anchor Weed
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Overgrown Anchor Weed
						provider = { "i", 163601 },	-- Overgrown Anchor Weed
					}),
				},
			}),
			q(51850, {	-- Preserve the Oasis
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Whistlebloom predators slain
						providers = {
							{ "n", 129287 },	-- Whistlebloom Drone
							{ "n", 129289 },	-- Whistlebloom Harvester
							{ "n", 133887 },	-- Whistlebloom Hatchling
							{ "n", 133901 },	-- Whistlebloom Impaler
							{ "n", 129288 },	-- Whistlebloom Sentry
							{ "n", 129298 },	-- Whistlebloom Drone
							{ "n", 133888 },	-- Whistlebloom Hunter
							{ "n", 137356 },	-- Whistlebloom Hatchling
						},
					}),
				},
			}),
			q(51853, {	-- Preserve the Oasis
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Whistlebloom predators slain
						providers = {
							{ "n", 129287 },	-- Whistlebloom Drone
							{ "n", 129289 },	-- Whistlebloom Harvester
							{ "n", 133887 },	-- Whistlebloom Hatchling
							{ "n", 133901 },	-- Whistlebloom Impaler
							{ "n", 129288 },	-- Whistlebloom Sentry
							{ "n", 129298 },	-- Whistlebloom Drone
							{ "n", 133888 },	-- Whistlebloom Hunter
							{ "n", 137356 },	-- Whistlebloom Hatchling
						},
					}),
				},
			}),
			q(47704),	-- Ranishu Feeding Frenzy
			q(51760, {	-- Ranishu Feeding Frenzy
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Frenzied Ranishu slain
						provider = { "n", 137208 },	-- Frenzied Ranishu
						coord = { 53.2, 60.4, VOLDUN },
					}),
					objective(2, {	-- 0/40 Ranishu Grub stomped
						provider = { "n", 137194 },	-- Ranishu Grub
						coord = { 53.2, 60.4, VOLDUN },
					}),
				},
			}),
			q(51124),	-- Relic Hunter Hazaak
			q(51330, {	-- Resilient Seeds
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Resilient Seed
						provider = { "i", 159909 },	-- Resilient Seed
						crs = {
							138252,	-- Withered Lasher
							138253,	-- Withered Lashling
						},
					}),
				},
			}),
			q(54127, {	-- Rocket Hop (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grizzek's Rocket Hop
						providers = {
							{ "i", 165943 },	-- Grizzek's Rocket Hop
							{ "o", 315934 },	-- Grizzek's Rocket Hop
							{ "o", 316969 },	-- Grizzek's Rocket Hop
							{ "o", 312184 },	-- Grizzek's Rocket Hop
						},
						coord = { 39.1, 35.2, VOLDUN },
					}),
					objective(5, {	-- 0/6 Trueshot Marksman slain
						providers = {
							{ "n", 144725 },	-- Bloodthirsty Headhunter
							{ "n", 147028 },	-- Trueshot Marksman
						},
						coords = {
							{ 37.4, 66.2, VOLDUN },
							{ 37.2, 68.6, VOLDUN },
						},
					}),
				},
			}),
			q(53324, {	-- Rough Monelite
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Rough Monelite
						provider = { "i", 163625 },	-- Rough Monelite
					}),
				},
			}),
			q(51804),	-- Running Interference
			q(54636, {	-- Sandbinder Sodir (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sandbinder Sodir slain
						provider = { "n", 148494 },	-- Sandbinder Sodir
						coord = { 40.8, 41.2, VOLDUN },
					}),
				},
			}),
			q(51173, {	-- Sandfishing
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Sandworm Fang
						provider = { "i", 159767 },	-- Sandworm Fang
						coord = { 52.0, 59.4, VOLDUN },
						cr = 136653,	-- Ravenous Sandworm
					}),
					-- Drops from Quest Mob required for achievement
					i(163464),	-- Cobalt Sandworm Scale
					i(163465),	-- Silver Sandworm Scale
					i(163467),	-- Emerald Sandworm Scale
					i(163468),	-- Ruby Sandworm Scale
					i(163469),	-- Onyx Sandworm Scale
				},
			}),
			q(51107),	-- Scaleclaw Broodmother
			q(51122),	-- Scorpox
			q(54188, {	-- Scrambled Bots (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Bot Scrambler
						providers = {
							{ "i", 165841 },	-- Bot Scrambler
							{ "o", 311822 },	-- Bot Scrambler
						},
						coord = { 39.5, 53.7, VOLDUN },
					}),
					objective(2, {	-- 0/4 Siege Shredders destroyed
						provider = { "n", 144705 },	-- Siege Shredder
						coord = { 37.0, 57.6, VOLDUN },
					}),
					objective(3, {	-- 0/8 Crawler Mines destroyed
						provider = { "n", 144994 },	-- Crawler Mine
						coord = { 36.2, 68.4, VOLDUN },
					}),
					objective(4, {	-- 0/1 Power Control disabled
						provider = { "n", 147147 },	-- Power Control
						coord = { 36.4, 59.0, VOLDUN },
					}),
				},
			}),
			q(51629),	-- Shell Game
			q(54555, {	-- Siege O' Matic 9000 (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Siege O' Matic 9000 slain
						provider = { "n", 148451 },	-- Siege O' Matic 9000
						coord = { 36.4, 38.4, VOLDUN },
					}),
				},
			}),
			q(51123),	-- Sirokar
			q(51104),	-- Skycaller Teskris
			q(51116),	-- Skycarver Krakit
			q(53326, {	-- Smooth Platinum
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Smooth Platinum
						provider = { "i", 163627 },	-- Smooth Platinum
					}),
				},
			}),
			petbattle(q(52856, {	-- Snakes on a Terrace
				provider = { "n", 141945 },	-- Sizzik
			})),
			q(51106),	-- Songstress Nahjeen
			q(51836, {	-- Sourcing Resources
				groups = {
					objective(1, {	-- 0/8 Azerite Sack
						providers = {
							{ "i", 160755 },	-- Azerite Sack
							{ "o", 291154 },	-- Large Azerite Sack
						},
					}),
				},
			}),
			q(51558, {	-- Spider Scorching
				races = HORDE_ONLY,
				qi = 160870,	-- Torch (PQI!)
				groups = {
					objective(1, {	-- 0/25 Sandspinner eggs burned
						provider = { "n", 139271 },	-- Sandspinner Eggs
					}),
				},
			}),
			q(51561, {	-- Spider Scorching
				races = ALLIANCE_ONLY,
				qi = 160870,	-- Torch (PQI!)
				groups = {
					objective(1, {	-- 0/25 Sandspinner eggs burned
						provider = { "n", 139271 },	-- Sandspinner Eggs
					}),
				},
			}),
			q(51120),	-- Stef "Marrow" Quin
			q(54786, {	-- Stop the Shipments (Faction Assault WQ)
				races = ALLIANCE_ONLY,
			}),
			q(52386, {	-- Supplies Needed: Redtail Loach
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Redtail Loach
						provider = { "i", 152549 },	-- Redtail Loach
						crs = {
							152274,	-- Bloodfin Murloc
							152883,	-- Zanj'ir Myrmidon
							153804,	-- Chitterspine Encroacher
						},
					}),
				},
			}),
			q(51831, {	-- Swift Strike
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Warscout Dagra slain
						provider = { "n", 139296 },	-- Warscout Dagra
						coord = { 61.8, 43.8, VOLDUN },
					}),
				},
			}),
			q(52059, {	-- Thar She Sinks
				races = ALLIANCE_ONLY,
				groups = {
					objective(3, {	-- 0/3 Cannons destroyed
						provider = { "n", 139738 },	-- Zem'lan Cannon
					}),
					objective(4, {	-- 0/50 Pirates slain
						providers = {
							{ "n", 139696 },	-- Zem'lan Raider
							{ "n", 139740 },	-- Zem'lan Pillager
							{ "n", 139787 },	-- Zem'lan Hunter
						},
						coords = {
							{ 33.4, 85.2, VOLDUN },
							{ 31.8, 84.6, VOLDUN },
						},
					}),
				},
			}),
			q(51997, {	-- Thar She Sinks
				races = HORDE_ONLY,
				groups = {
					objective(3, {	-- 0/3 Cannons destroyed
						provider = { "n", 139738 },	-- Zem'lan Cannon
					}),
					objective(4, {	-- 0/50 Pirates slain
						providers = {
							{ "n", 139696 },	-- Zem'lan Raider
							{ "n", 139740 },	-- Zem'lan Pillager
							{ "n", 139787 },	-- Zem'lan Hunter
						},
						coords = {
							{ 33.4, 85.2, VOLDUN },
							{ 31.8, 84.6, VOLDUN },
						},
					}),
				},
			}),
			q(55303),	-- The Cycle of Life
			q(54154, {	-- The Hills Have Spies (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Gallywix's Getaway Pack
						providers = {
							{ "i", 165942 },	-- Gallywix's Getaway Pack
							{ "o", 315933 },	-- Gallywix's Getaway Pack
						},
						coord = { 37.0, 52.1, VOLDUN },
					}),
					objective(2, {	-- 0/8 SI:7 Scouts slain
						provider = { "n", 146946 },	-- SI:7 Scout
						coord = { 37.4, 52.2, VOLDUN },
					}),
					objective(3, {	-- 0/8 Spy Gear
						providers = {
							{ "i", 165656 },	-- Spy Gear
							{ "o", 311147 },	-- Spy Gear
							{ "o", 311149 },	-- Spy Gear
							{ "o", 311148 },	-- Spy Gear
							{ "o", 310747 },	-- Spy Gear
							{ "o", 311143 },	-- Spy Gear
							{ "o", 311140 },	-- Spy Gear
						},
						coords = {
							{ 34.7, 52.7, VOLDUN },
							{ 35.0, 48.6, VOLDUN },
							{ 35.1, 50.1, VOLDUN },
							{ 35.4, 54.6, VOLDUN },
							{ 36.1, 49.9, VOLDUN },
							{ 37.3, 52.0, VOLDUN },
							{ 37.3, 54.1, VOLDUN },
							{ 37.4, 50.7, VOLDUN },
							{ 35.8, 52.4, VOLDUN },
							{ 36.3, 48.7, VOLDUN },
						},
					}),
				},
			}),
			q(51963, {	-- The Wrath of Vorrik
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100 Faithless expunged
						providers = {
							{ "n", 135965 },	-- Faithless Acolyte
							{ "n", 135967 },	-- Korthek's Student
							{ "n", 135990 },	-- Faithless Eradicator
							{ "n", 135966 },	-- Faithless Scrollkeeper
							{ "n", 135968 },	-- Faithless Scrollkeeper
							{ "n", 135970 },	-- Faithless Spireguard
						},
					}),
				},
			}),
			q(51957),	-- The Wrath of Vorrik
			q(51119),	-- Vathikur
			q(51983),	-- Vorrik's Vengeance
			q(51995, {	-- Vorrik's Vengeance
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Rakjan the Unbroken mounted
						provider = { "n", 129763 },	-- Rakjan the Unbroken
						coord = { 47.2, 39.2, VOLDUN },
					}),
					objective(2, {	-- 0/50 Faithless Slain
						providers = {
							{ "n", 135186 },	-- Faithless Oppressor
							{ "n", 135187 },	-- Faithless Ravager
							{ "n", 135188 },	-- Faithless Slaver
						},
						coords = {
							{ 53.8, 36.2, VOLDUN },
							{ 54.0, 36.4, VOLDUN },
						},
					}),
				},
			}),
			q(54415, {	-- Vulpera for a Day (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/100% Voldunai protected
						providers = {
							{ "n", 148541 },	-- 7th Legion Despoiler
							{ "n", 148596 },	-- 7th Legion Incinerator
							{ "n", 148553 },	-- 7th Legion Despoiler
							{ "n", 148554 },	-- 7th Legion Incinerator
							{ "n", 148556 },	-- 7th Legion Sandwalker
							{ "n", 148519 },	-- 7th Legion Ascendant
						},
					}),
					h(ach(13437)),	-- Scavenge like a Vulpera
				},
			}),
			q(51316),	-- Walking in a Spiderweb
			q(51223, {	-- Walking on Broken Glass
				groups = {
					objective(1, {	-- 0/30 Sea Glass
						providers = {
							{ "i", 159790 },	-- Sea Glass
							{ "o", 288160 },	-- Sea Glass
							{ "o", 288168 },	-- Sea Glass
							{ "o", 288169 },	-- Sea Glass
						},
						coords = {
							{ 29.4, 47.5, VOLDUN },
							{ 28.7, 45.9, VOLDUN },
							{ 27.3, 44.9, VOLDUN },
						},
						crs = {
							134643,	-- Brgl-Lrgl the Basher
							136925,	-- Tideflat Gillmonger
							136926,	-- Tideflat Seer
						},
					}),
				},
			}),
			q(51112),	-- Warbringer Hozzik
			q(51113),	-- Warlord Zothix
			q(51114),	-- Warmother Captive
			q(54014, {	-- Wet Work: Blood in the Sand (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with an SI:7 Infiltrator
						provider = { "n", 147369 },	-- SI:7 Infiltrator
						coord = { 69.2, 40.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Target slain
						providers = {
							{ "n", 144791 },	-- Quartermaster Tallybolt
							{ "n", 146943 },	-- Field Marshal Yosk
							{ "n", 147084 },	-- Bryndla Frostbraid
							{ "n", 147250 },	-- Wavebreaker Xiang
							{ "n", 147001 },	-- Knight-Captain Johnny
							{ "n", 147245 },	-- Captain Cracklepants
							{ "n", 147251 },	-- Legate Favre
						},
					}),
				},
			}),
			petbattle(q(52864, {	-- What Do You Mean, Mind Controlling Plants?
				provider = { "n", 141969 },	-- Spineleaf
			})),
			q(51315, {	-- Wild Flutterbies
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Vale Flutterby collected
						provider = { "n", 150279 },	-- Vale Flutterby
					}),
					objective(2, {	-- 0/1 Flutterby Collector
						provider = { "i", 162585 },	-- Flutterby Collector
					}),
				},
			}),
			q(51322, {	-- Wings and Stingers
				groups = {
					objective(1, {	-- 0/3 Buzzard Wing
						provider = { "i", 159925 },	-- Buzzard Wing
						crs = {
							137209,	-- Bonebleach Buzzard
							137211,	-- Scorched Roc
						},
					}),
					objective(2, {	-- 0/5 Oasis Stinger
						provider = { "i", 159924 },	-- Oasis Stinger
						crs = {
							137198,	-- Oasis Stalker
							137217,	-- Oasis Deathstrike
						},
					}),
				},
			}),
			q(54554, {	-- Wolfleader Skraug (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Wolfleader Skraug slain
						provider = { "n", 148446 },	-- Wolfleader Skraug
						coord = { 40.2, 49.4, VOLDUN },
					}),
				},
			}),
			q(51002, {	-- Work Order: Akunda's Bite
				requireSkill = HERBALISM,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Akunda's Bite
						provider = { "i", 152507 },	-- Akunda's Bite
						cr = 133870,	-- Diseased Lasher
					}),
				},
			}),
			q(52427, {	-- Work Order: Battle Flag: Rallying Swiftness
				requireSkill = TAILORING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Battle Flag: Rallying Swiftness
						provider = { "i", 154705 },	-- Battle Flag: Rallying Swiftness
					}),
					i(162445),	-- Pattern: Battle Flag: Rallying Swiftness [Rank 3] (RECIPE!)
				},
			}),
			q(51008, {	-- Work Order: Blood-Stained Bone
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Blood-Stained Bone
						provider = { "i", 154164 },	-- Blood-Stained Bone
						crs = {
							124016,	-- Saltspine Krolusk
							136553,	-- Saltspine Krolusk
						},
					}),
				},
			}),
			q(52419, {	-- Work Order: Coarse Leather Barding
				requireSkill = LEATHERWORKING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Coarse Leather Barding
						provider = { "i", 154166 },	-- Coarse Leather Barding
					}),
				},
			}),
			q(52397, {	-- Work Order: Contract: Voldunai
				requireSkill = INSCRIPTION,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Contract: Voldunai
						provider = { "i", 153666 },	-- Contract: Voldunai
					}),
					i(162370),	-- Technique: Contract: Voldunai [Rank 3] (RECIPE!)
				},
			}),
			q(52362, {	-- Work Order: Enchant Weapon - Quick Navigation
				requireSkill = ENCHANTING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Enchant Weapon - Quick Navigation
						provider = { "i", 159786 },	-- Enchant Weapon - Quick Navigation
					}),
					i(162314),	-- Formula: Enchant Weapon - Quick Navigation [Rank 3] (RECIPE!)
				},
			}),
			q(52371, {	-- Work Order: F.R.I.E.D.
				requireSkill = ENGINEERING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 F.R.I.E.D.
						provider = { "i", 153490 },	-- F.R.I.E.D.
					}),
					i(162331),	-- Schematic: F.R.I.E.D. [Rank 3] (RECIPE!)
				},
			}),
			q(52413, {	-- Work Order: Golden Beryl
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Golden Beryl
						providers = {
							{ "i", 153700 },	-- Golden Beryl
							{ "o", 322616 },	-- Precious Geode
							{ "o", 322617 },	-- Precious Geode
							{ "o", 322618 },	-- Precious Geode
						},
					}),
				},
			}),
			q(52408, {	-- Work Order: Kyanite
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Kyanite
						providers = {
							{ "i", 153705 },	-- Kyanite
							{ "o", 322604 },	-- Precious Geode
							{ "o", 322615 },	-- Precious Geode
							{ "o", 322617 },	-- Precious Geode
							{ "o", 282647 },	-- Jani's Stash
						},
					}),
				},
			}),
			q(52338, {	-- Work Order: Potion of Concealment
				requireSkill = ALCHEMY,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Potion of Concealment
						provider = { "i", 152503 },	-- Potion of Concealment
					}),
					i(162260),	-- Recipe: Potion of Concealment [Rank 3] (RECIPE!)
				},
			}),
			q(52412, {	-- Work Order: Rubellite
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Rubellite
						providers = {
							{ "i", 153701 },	-- Rubellite
							{ "o", 322618 },	-- Precious Geode
							{ "o", 322619 },	-- Precious Geode
							{ "o", 322615 },	-- Precious Geode
						},
					}),
				},
			}),
			q(51007, {	-- Work Order: Storm Silver Ore
				requireSkill = MINING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Storm Silver Ore
						provider = { "i", 152579 },	-- Storm Silver Ore
						crs = {
							129436,	-- Soul-Trapped Guardian
							136614,	-- Infused Bedrock
							136615,	-- Azerite-Infused Elemental
						},
					}),
				},
			}),
			q(51011, {	-- Work Order: Tempest Hide
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Tempest Hide
						provider = { "i", 154722 },	-- Tempest Hide
					}),
				},
			}),
			q(52370, {	-- Work Order: Thermo-Accelerated Plague Spreader
				requireSkill = ENGINEERING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Thermo-Accelerated Plague Spreader
						provider = { "i", 153494 },	-- Thermo-Accelerated Plague Spreader
					}),
					i(162736),	-- Schematic: Thermo-Accelerated Plague Spreader [Rank 3] (RECIPE!)
				},
			}),
			q(51003, {	-- Work Order: Winter's Kiss
				requireSkill = HERBALISM,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Winter's Kiss
						provider = { "i", 152508 },	-- Winter's Kiss
						cr = 133870,	-- Diseased Lasher
					}),
				},
			}),
			q(51783, {	-- Zem'lan Rescue
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Prisoner freed
						providers = {
							{ "n", 128299 },	-- Captain Gulnaku
							{ "n", 128469 },	-- First Mate Drakul
							{ "n", 128717 },	-- Xon'ke the Scavenger
							{ "n", 128733 },	-- Kana
							{ "n", 128741 },	-- Blackeye Gunt
							{ "n", 128747 },	-- Patches
							{ "n", 128755 },	-- Lookout Ronaku
							{ "n", 128762 },	-- Bonebender Shu'mu
							{ "n", 128766 },	-- Nim'ra the Facestomper
							{ "n", 128789 },	-- Zulazi
						},
					}),
					objective(2, {	-- 0/1 Lookout Jumgan
						provider = { "n", 128794 },	-- Lookout Jumgan
						coord = { 33.8, 82.0, VOLDUN },
					}),
					objective(3, {	-- 0/1 Tamer Gonja
						provider = { "n", 128800 },	-- Tamer Gonja
						coord = { 32.2, 78.4, VOLDUN },
					}),
					objective(4, {	-- 0/1 Rigger Unjaazi
						provider = { "n", 128822 },	-- Rigger Unjaazi
						coord = { 33.8, 78.6, VOLDUN },
					}),
					objective(5, {	-- 0/1 Blindeye Gwanma
						provider = { "n", 128826 },	-- Blindeye Gwanma
						coord = { 32.2, 83.0, VOLDUN },
					}),
					objective(6, {	-- 0/1 Mugambi
						provider = { "n", 128830 },	-- Mugambi
						coord = { 33.2, 78.6, VOLDUN },
					}),
					objective(7, {	-- 0/1 Tonga the Frisk
						provider = { "n", 128834 },	-- Tonga the Frisk
						coord = { 32.6, 80.4, VOLDUN },
					}),
					objective(8, {	-- 0/1 Navigator Haantha
						provider = { "n", 128841 },	-- Navigator Haantha
						coord = { 35.4, 78.6, VOLDUN },
					}),
					objective(9, {	-- 0/1 Quartermaster Anji'zari
						provider = { "n", 128846 },	-- Quartermaster Anji'zari
						coord = { 35.0, 78.4, VOLDUN },
					}),
					objective(10, {	-- 0/1 Vujaca the Greaser
						provider = { "n", 128853 },	-- Vujaca the Greaser
						coord = { 33.8, 80.2, VOLDUN },
					}),
					objective(11, {	-- 0/1 Xu'nanji
						provider = { "n", 128857 },	-- Xu'nanji
						coord = { 33.8, 78.8, VOLDUN },
					}),
					objective(12, {	-- 0/1 Smuggler Hemalu
						provider = { "n", 128862 },	-- Smuggler Hemalu
						coord = { 33.8, 77.4, VOLDUN },
					}),
					objective(13, {	-- 0/1 Coxswain Growna
						provider = { "n", 128869 },	-- Coxswain Growna
						coord = { 35.6, 78.6, VOLDUN },
					}),
					objective(14, {	-- 0/1 First Mate Kiffa
						provider = { "n", 128873 },	-- First Mate Kiffa
						coord = { 34.4, 76.6, VOLDUN },
					}),
					objective(15, {	-- 0/1 Gunner Rawalu
						provider = { "n", 136678 },	-- Gunner Rawalu
						coord = { 33.4, 77.6, VOLDUN },
					}),
					objective(16, {	-- 0/1 Toe-Taker Jakko
						provider = { "n", 136691 },	-- Toe-Taker Jakko
						coord = { 35.6, 80.0, VOLDUN },
					}),
					objective(17, {	-- 0/1 Quartermaster Boonzali
						provider = { "n", 128346 },	-- Quartermaster Boonzali
						coord = { 34.0, 81.2, VOLDUN },
					}),
					objective(18, {	-- 0/1 Kuntho
						provider = { "n", 128714 },	-- Kuntho
						coord = { 37.6, 77.6, VOLDUN },
					}),
					objective(19, {	-- 0/1 Grunka
						provider = { "n", 128723 },	-- Grunka
						coord = { 36.6, 81.6, VOLDUN },
					}),
					objective(20, {	-- 0/1 Navigator Rama'xu
						provider = { "n", 128736 },	-- Navigator Rama'xu
						coord = { 36.8, 79.6, VOLDUN },
					}),
					objective(21, {	-- 0/1 Sek'thun
						provider = { "n", 128743 },	-- Sek'thun
						coord = { 36.2, 78.6, VOLDUN },
					}),
					objective(22, {	-- 0/1 Quartermaster Gran
						provider = { "n", 128748 },	-- Quartermaster Gran
						coord = { 36.8, 78.2, VOLDUN },
					}),
					objective(23, {	-- 0/1 Lookout Sezza
						provider = { "n", 128757 },	-- Lookout Sezza
						coord = { 36.0, 80.4, VOLDUN },
					}),
					objective(24, {	-- 0/1 Bos'n Sno
						provider = { "n", 128763 },	-- Bos'n Sno
						coord = { 37.6, 79.0, VOLDUN },
					}),
					objective(25, {	-- 0/1 Robba Klobba
						provider = { "n", 128786 },	-- Robba Klobba
						coord = { 37.0, 82.2, VOLDUN },
					}),
					objective(26, {	-- 0/1 Basher Hak'anjin
						provider = { "n", 128791 },	-- Basher Hak'anjin
						coord = { 34.2, 76.2, VOLDUN },
					}),
					objective(27, {	-- 0/1 Cook Shak'mak
						provider = { "n", 128795 },	-- Cook Shak'mak
						coord = { 35.0, 75.4, VOLDUN },
					}),
					objective(28, {	-- 0/1 Tamer Khuwaza
						provider = { "n", 128801 },	-- Tamer Khuwaza
						coord = { 35.2, 76.4, VOLDUN },
					}),
					objective(29, {	-- 0/1 Jublaya Four-Fingers
						provider = { "n", 128823 },	-- Jublaya Four-Fingers
						coord = { 33.4, 78.6, VOLDUN },
					}),
					objective(30, {	-- 0/1 Lookout Kuzu'juzu
						provider = { "n", 128827 },	-- Lookout Kuzu'juzu
						coord = { 33.2, 80.6, VOLDUN },
					}),
					objective(31, {	-- 0/1 Seshu the Slave
						provider = { "n", 128831 },	-- Seshu the Slave
						coord = { 32.2, 80.4, VOLDUN },
					}),
					objective(32, {	-- 0/1 Bos'n Tayadur
						provider = { "n", 128835 },	-- Bos'n Tayadur
						coord = { 35.0, 83.0, VOLDUN },
					}),
					objective(33, {	-- 0/1 Zulashi
						provider = { "n", 128843 },	-- Zulashi
						coord = { 32.4, 83.4, VOLDUN },
					}),
					objective(34, {	-- 0/1 Quartermaster Tasunya
						provider = { "n", 128847 },	-- Quartermaster Tasunya
						coord = { 36.2, 78.4, VOLDUN },
					}),
					objective(35, {	-- 0/1 Yahlwei
						provider = { "n", 128854 },	-- Yahlwei
						coord = { 34.8, 80.0, VOLDUN },
					}),
					objective(36, {	-- 0/1 Lazy Tzushu
						provider = { "n", 128858 },	-- Lazy Tzushu
						coord = { 33.8, 77.8, VOLDUN },
					}),
					objective(37, {	-- 0/1 Bonebender Wonashi
						provider = { "n", 128865 },	-- Bonebender Wonashi
						coord = { 35.6, 77.0, VOLDUN },
					}),
					objective(38, {	-- 0/1 Master Gunner Garna
						provider = { "n", 128870 },	-- Master Gunner Garna
						coord = { 35.4, 76.6, VOLDUN },
					}),
					objective(39, {	-- 0/1 Zenanju
						provider = { "n", 128878 },	-- Zenanju
						coord = { 35.0, 81.6, VOLDUN },
					}),
					objective(40, {	-- 0/1 Gunner Navo
						provider = { "n", 136679 },	-- Gunner Navo
						coord = { 33.0, 78.2, VOLDUN },
					}),
					objective(41, {	-- 0/1 Sacker Bhatgo
						provider = { "n", 136693 },	-- Sacker Bhatgo
						coord = { 35.6, 80.0, VOLDUN },
					}),
					objective(42, {	-- 0/1 Witchdoctor Yoksa
						provider = { "n", 128453 },	-- Witchdoctor Yoksa
						coord = { 34.8, 76.8, VOLDUN },
					}),
					objective(43, {	-- 0/1 Ninsan
						provider = { "n", 128715 },	-- Ninsan
						coord = { 37.6, 77.0, VOLDUN },
					}),
					objective(44, {	-- 0/1 Thunka
						provider = { "n", 128724 },	-- Thunka
						coord = { 36.6, 81.4, VOLDUN },
					}),
					objective(45, {	-- 0/1 Useless Krak
						provider = { "n", 128738 },	-- Useless Krak
						coord = { 37.0, 79.6, VOLDUN },
					}),
					objective(46, {	-- 0/1 Jammo
						provider = { "n", 128744 },	-- Jammo
						coord = { 36.8, 78.2, VOLDUN },
					}),
					objective(47, {	-- 0/1 Lookout Rakana
						provider = { "n", 128750 },	-- Lookout Rakana
						coord = { 35.0, 81.6, VOLDUN },
					}),
					objective(48, {	-- 0/1 Lookout Ungalra
						provider = { "n", 128758 },	-- Lookout Ungalra
						coord = { 36.8, 79.0, VOLDUN },
					}),
					objective(49, {	-- 0/1 Ugly Zul
						provider = { "n", 128764 },	-- Ugly Zul
						coord = { 37.8, 79.0, VOLDUN },
					}),
					objective(50, {	-- 0/1 Umbo the Sneak
						provider = { "n", 128787 },	-- Umbo the Sneak
						coord = { 37.2, 80.8, VOLDUN },
					}),
					objective(51, {	-- 0/1 Bulusha the Crow
						provider = { "n", 128792 },	-- Bulusha the Crow
					}),
					objective(52, {	-- 0/1 Hula'mon
						provider = { "n", 128796 },	-- Hula'mon
						coord = { 35.0, 76.2, VOLDUN },
					}),
					objective(53, {	-- 0/1 Tamer Sejuuma
						provider = { "n", 128802 },	-- Tamer Sejuuma
						coord = { 33.6, 76.8, VOLDUN },
					}),
					objective(54, {	-- 0/1 Zalnon'mak
						provider = { "n", 128824 },	-- Zalnon'mak
						coord = { 34.0, 78.0, VOLDUN },
					}),
					objective(55, {	-- 0/1 Kuzzambi of the Deep
						provider = { "n", 128828 },	-- Kuzzambi of the Deep
						coord = { 32.2, 81.8, VOLDUN },
					}),
					objective(56, {	-- 0/1 Shaky Ragnan
						provider = { "n", 128832 },	-- Shaky Ragnan
						coord = { 34.0, 82.8, VOLDUN },
					}),
					objective(57, {	-- 0/1 Khulena the Mute
						provider = { "n", 128839 },	-- Khulena the Mute
						coord = { 31.8, 80.2, VOLDUN },
					}),
					objective(58, {	-- 0/1 Lookout Gol'thuwa
						provider = { "n", 128844 },	-- Lookout Gol'thuwa
						coord = { 34.8, 81.0, VOLDUN },
					}),
					objective(59, {	-- 0/1 Apprentice Valin'ini
						provider = { "n", 128850 },	-- Apprentice Valin'ini
						coord = { 35.2, 77.8, VOLDUN },
					}),
					objective(60, {	-- 0/1 Zununbar
						provider = { "n", 128855 },	-- Zununbar
						coord = { 34.2, 79.4, VOLDUN },
					}),
					objective(61, {	-- 0/1 Master Bos'n Maalzahn
						provider = { "n", 128859 },	-- Master Bos'n Maalzahn
						coord = { 32.2, 80.6, VOLDUN },
					}),
					objective(62, {	-- 0/1 Cutthroat Dubsun
						provider = { "n", 128866 },	-- Cutthroat Dubsun
						coord = { 35.6, 77.6, VOLDUN },
					}),
					objective(63, {	-- 0/1 Master Gunner Nahkek
						provider = { "n", 128871 },	-- Master Gunner Nahkek
						coord = { 35.0, 77.6, VOLDUN },
					}),
					objective(64, {	-- 0/1 Master Gunner Torwec
						provider = { "n", 136446 },	-- Master Gunner Torwec
						coord = { 33.2, 77.6, VOLDUN },
					}),
					objective(65, {	-- 0/1 Gunner Sumanko
						provider = { "n", 136680 },	-- Gunner Sumanko
						coord = { 32.6, 78.6, VOLDUN },
					}),
					objective(66, {	-- 0/1 Navigator Vocawa
						provider = { "n", 136695 },	-- Navigator Vocawa
						coord = { 36.0, 81.4, VOLDUN },
					}),
					objective(67, {	-- 0/1 Da Cabin Boy
						provider = { "n", 128454 },	-- Da Cabin Boy
						coord = { 34.2, 77.6, VOLDUN },
					}),
					objective(68, {	-- 0/1 Lazy Ranson
						provider = { "n", 128716 },	-- Lazy Ranson
						coord = { 37.6, 78.2, VOLDUN },
					}),
					objective(69, {	-- 0/1 Innkeeper Rakakan
						provider = { "n", 128732 },	-- Innkeeper Rakakan
						coord = { 37.0, 80.0, VOLDUN },
					}),
					objective(70, {	-- 0/1 Vinchanta the Unsteady
						provider = { "n", 128739 },	-- Vinchanta the Unsteady
						coord = { 37.2, 79.8, VOLDUN },
					}),
					objective(71, {	-- 0/1 Oggo the Peddler
						provider = { "n", 128745 },	-- Oggo the Peddler
						coord = { 36.8, 78.8, VOLDUN },
					}),
					objective(72, {	-- 0/1 Kulaka the Sharp
						provider = { "n", 128753 },	-- Kulaka the Sharp
						coord = { 36.8, 78.4, VOLDUN },
					}),
					objective(73, {	-- 0/1 Lookout Vor'sul
						provider = { "n", 128760 },	-- Lookout Vor'sul
						coord = { 38.2, 79.2, VOLDUN },
					}),
					objective(74, {	-- 0/1 Hana'shi
						provider = { "n", 128765 },	-- Hana'shi
						coord = { 36.2, 79.4, VOLDUN },
					}),
					objective(75, {	-- 0/1 Zuk'su
						provider = { "n", 128788 },	-- Zuk'su
						coord = { 35.6, 81.8, VOLDUN },
					}),
					objective(76, {	-- 0/1 Tamer Zalo'bin
						provider = { "n", 128793 },	-- Tamer Zalo'bin
						coord = { 31.6, 78.2, VOLDUN },
					}),
					objective(77, {	-- 0/1 Instructor Kujamak
						provider = { "n", 128797 },	-- Instructor Kujamak
					}),
					objective(78, {	-- 0/1 Inspector Gan'wam
						provider = { "n", 128820 },	-- Inspector Gan'wam
						coord = { 34.4, 81.0, VOLDUN },
					}),
					objective(79, {	-- 0/1 Rigger Balajai
						provider = { "n", 128825 },	-- Rigger Balajai
						coord = { 32.2, 80.4, VOLDUN },
					}),
					objective(80, {	-- 0/1 Kwanuhna the Scavenger
						provider = { "n", 128829 },	-- Kwanuhna the Scavenger
						coord = { 32.4, 81.8, VOLDUN },
					}),
					objective(81, {	-- 0/1 Shiny Benyani
						provider = { "n", 128833 },	-- Shiny Benyani
						coord = { 33.0, 79.2, VOLDUN },
					}),
					objective(82, {	-- 0/1 Lookout Gronula
						provider = { "n", 128840 },	-- Lookout Gronula
						coord = { 31.0, 80.0, VOLDUN },
					}),
					objective(83, {	-- 0/1 Gunner Zol'jabu
						provider = { "n", 128845 },	-- Gunner Zol'jabu
						coord = { 34.0, 82.4, VOLDUN },
					}),
					objective(84, {	-- 0/1 Captain Ghun'tha
						provider = { "n", 128851 },	-- Captain Ghun'tha
						coord = { 33.8, 80.2, VOLDUN },
					}),
					objective(85, {	-- 0/1 Hagglin' Senjilak
						provider = { "n", 128856 },	-- Hagglin' Senjilak
						coord = { 33.8, 79.0, VOLDUN },
					}),
					objective(86, {	-- 0/1 Navigator Roka'kan
						provider = { "n", 128861 },	-- Navigator Roka'kan
						coord = { 34.4, 79.4, VOLDUN },
					}),
					objective(87, {	-- 0/1 Bun'zia the Hacker
						provider = { "n", 128868 },	-- Bun'zia the Hacker
						coord = { 35.0, 77.4, VOLDUN },
					}),
					objective(88, {	-- 0/1 Captain Zhonga
						provider = { "n", 128872 },	-- Captain Zhonga
						coord = { 34.4, 76.6, VOLDUN },
					}),
					objective(89, {	-- 0/1 Tamer Dukazi
						provider = { "n", 136673 },	-- Tamer Dukazi
						coord = { 32.4, 78.0, VOLDUN },
					}),
					objective(90, {	-- 0/1 Gunner Khudal
						provider = { "n", 136689 },	-- Gunner Khudal
						coord = { 31.4, 79.6, VOLDUN },
					}),
				},
			}),
			q(51763, {	-- Zem'lan Rescue
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Prisoner freed
						providers = {
							{ "n", 128299 },	-- Captain Gulnaku
							{ "n", 128469 },	-- First Mate Drakul
							{ "n", 128717 },	-- Xon'ke the Scavenger
							{ "n", 128733 },	-- Kana
							{ "n", 128741 },	-- Blackeye Gunt
							{ "n", 128747 },	-- Patches
							{ "n", 128755 },	-- Lookout Ronaku
							{ "n", 128762 },	-- Bonebender Shu'mu
							{ "n", 128766 },	-- Nim'ra the Facestomper
							{ "n", 128789 },	-- Zulazi
						},
					}),
					objective(2, {	-- 0/1 Lookout Jumgan
						provider = { "n", 128794 },	-- Lookout Jumgan
						coord = { 33.8, 82.0, VOLDUN },
					}),
					objective(3, {	-- 0/1 Tamer Gonja
						provider = { "n", 128800 },	-- Tamer Gonja
						coord = { 32.2, 78.4, VOLDUN },
					}),
					objective(4, {	-- 0/1 Rigger Unjaazi
						provider = { "n", 128822 },	-- Rigger Unjaazi
						coord = { 33.8, 78.6, VOLDUN },
					}),
					objective(5, {	-- 0/1 Blindeye Gwanma
						provider = { "n", 128826 },	-- Blindeye Gwanma
						coord = { 32.2, 83.0, VOLDUN },
					}),
					objective(6, {	-- 0/1 Mugambi
						provider = { "n", 128830 },	-- Mugambi
						coord = { 33.2, 78.6, VOLDUN },
					}),
					objective(7, {	-- 0/1 Tonga the Frisk
						provider = { "n", 128834 },	-- Tonga the Frisk
						coord = { 32.6, 80.4, VOLDUN },
					}),
					objective(8, {	-- 0/1 Navigator Haantha
						provider = { "n", 128841 },	-- Navigator Haantha
						coord = { 35.4, 78.6, VOLDUN },
					}),
					objective(9, {	-- 0/1 Quartermaster Anji'zari
						provider = { "n", 128846 },	-- Quartermaster Anji'zari
						coord = { 35.0, 78.4, VOLDUN },
					}),
					objective(10, {	-- 0/1 Vujaca the Greaser
						provider = { "n", 128853 },	-- Vujaca the Greaser
						coord = { 33.8, 80.2, VOLDUN },
					}),
					objective(11, {	-- 0/1 Xu'nanji
						provider = { "n", 128857 },	-- Xu'nanji
						coord = { 33.8, 78.8, VOLDUN },
					}),
					objective(12, {	-- 0/1 Smuggler Hemalu
						provider = { "n", 128862 },	-- Smuggler Hemalu
						coord = { 33.8, 77.4, VOLDUN },
					}),
					objective(13, {	-- 0/1 Coxswain Growna
						provider = { "n", 128869 },	-- Coxswain Growna
						coord = { 35.6, 78.6, VOLDUN },
					}),
					objective(14, {	-- 0/1 First Mate Kiffa
						provider = { "n", 128873 },	-- First Mate Kiffa
						coord = { 34.4, 76.6, VOLDUN },
					}),
					objective(15, {	-- 0/1 Gunner Rawalu
						provider = { "n", 136678 },	-- Gunner Rawalu
						coord = { 33.4, 77.6, VOLDUN },
					}),
					objective(16, {	-- 0/1 Toe-Taker Jakko
						provider = { "n", 136691 },	-- Toe-Taker Jakko
						coord = { 35.6, 80.0, VOLDUN },
					}),
					objective(17, {	-- 0/1 Quartermaster Boonzali
						provider = { "n", 128346 },	-- Quartermaster Boonzali
						coord = { 34.0, 81.2, VOLDUN },
					}),
					objective(18, {	-- 0/1 Kuntho
						provider = { "n", 128714 },	-- Kuntho
						coord = { 37.6, 77.6, VOLDUN },
					}),
					objective(19, {	-- 0/1 Grunka
						provider = { "n", 128723 },	-- Grunka
						coord = { 36.6, 81.6, VOLDUN },
					}),
					objective(20, {	-- 0/1 Navigator Rama'xu
						provider = { "n", 128736 },	-- Navigator Rama'xu
						coord = { 36.8, 79.6, VOLDUN },
					}),
					objective(21, {	-- 0/1 Sek'thun
						provider = { "n", 128743 },	-- Sek'thun
						coord = { 36.2, 78.6, VOLDUN },
					}),
					objective(22, {	-- 0/1 Quartermaster Gran
						provider = { "n", 128748 },	-- Quartermaster Gran
						coord = { 36.8, 78.2, VOLDUN },
					}),
					objective(23, {	-- 0/1 Lookout Sezza
						provider = { "n", 128757 },	-- Lookout Sezza
						coord = { 36.0, 80.4, VOLDUN },
					}),
					objective(24, {	-- 0/1 Bos'n Sno
						provider = { "n", 128763 },	-- Bos'n Sno
						coord = { 37.6, 79.0, VOLDUN },
					}),
					objective(25, {	-- 0/1 Robba Klobba
						provider = { "n", 128786 },	-- Robba Klobba
						coord = { 37.0, 82.2, VOLDUN },
					}),
					objective(26, {	-- 0/1 Basher Hak'anjin
						provider = { "n", 128791 },	-- Basher Hak'anjin
						coord = { 34.2, 76.2, VOLDUN },
					}),
					objective(27, {	-- 0/1 Cook Shak'mak
						provider = { "n", 128795 },	-- Cook Shak'mak
						coord = { 35.0, 75.4, VOLDUN },
					}),
					objective(28, {	-- 0/1 Tamer Khuwaza
						provider = { "n", 128801 },	-- Tamer Khuwaza
						coord = { 35.2, 76.4, VOLDUN },
					}),
					objective(29, {	-- 0/1 Jublaya Four-Fingers
						provider = { "n", 128823 },	-- Jublaya Four-Fingers
						coord = { 33.4, 78.6, VOLDUN },
					}),
					objective(30, {	-- 0/1 Lookout Kuzu'juzu
						provider = { "n", 128827 },	-- Lookout Kuzu'juzu
						coord = { 33.2, 80.6, VOLDUN },
					}),
					objective(31, {	-- 0/1 Seshu the Slave
						provider = { "n", 128831 },	-- Seshu the Slave
						coord = { 32.2, 80.4, VOLDUN },
					}),
					objective(32, {	-- 0/1 Bos'n Tayadur
						provider = { "n", 128835 },	-- Bos'n Tayadur
						coord = { 35.0, 83.0, VOLDUN },
					}),
					objective(33, {	-- 0/1 Zulashi
						provider = { "n", 128843 },	-- Zulashi
						coord = { 32.4, 83.4, VOLDUN },
					}),
					objective(34, {	-- 0/1 Quartermaster Tasunya
						provider = { "n", 128847 },	-- Quartermaster Tasunya
						coord = { 36.2, 78.4, VOLDUN },
					}),
					objective(35, {	-- 0/1 Yahlwei
						provider = { "n", 128854 },	-- Yahlwei
						coord = { 34.8, 80.0, VOLDUN },
					}),
					objective(36, {	-- 0/1 Lazy Tzushu
						provider = { "n", 128858 },	-- Lazy Tzushu
						coord = { 33.8, 77.8, VOLDUN },
					}),
					objective(37, {	-- 0/1 Bonebender Wonashi
						provider = { "n", 128865 },	-- Bonebender Wonashi
						coord = { 35.6, 77.0, VOLDUN },
					}),
					objective(38, {	-- 0/1 Master Gunner Garna
						provider = { "n", 128870 },	-- Master Gunner Garna
						coord = { 35.4, 76.6, VOLDUN },
					}),
					objective(39, {	-- 0/1 Zenanju
						provider = { "n", 128878 },	-- Zenanju
						coord = { 35.0, 81.6, VOLDUN },
					}),
					objective(40, {	-- 0/1 Gunner Navo
						provider = { "n", 136679 },	-- Gunner Navo
						coord = { 33.0, 78.2, VOLDUN },
					}),
					objective(41, {	-- 0/1 Sacker Bhatgo
						provider = { "n", 136693 },	-- Sacker Bhatgo
						coord = { 35.6, 80.0, VOLDUN },
					}),
					objective(42, {	-- 0/1 Witchdoctor Yoksa
						provider = { "n", 128453 },	-- Witchdoctor Yoksa
						coord = { 34.8, 76.8, VOLDUN },
					}),
					objective(43, {	-- 0/1 Ninsan
						provider = { "n", 128715 },	-- Ninsan
						coord = { 37.6, 77.0, VOLDUN },
					}),
					objective(44, {	-- 0/1 Thunka
						provider = { "n", 128724 },	-- Thunka
						coord = { 36.6, 81.4, VOLDUN },
					}),
					objective(45, {	-- 0/1 Useless Krak
						provider = { "n", 128738 },	-- Useless Krak
						coord = { 37.0, 79.6, VOLDUN },
					}),
					objective(46, {	-- 0/1 Jammo
						provider = { "n", 128744 },	-- Jammo
						coord = { 36.8, 78.2, VOLDUN },
					}),
					objective(47, {	-- 0/1 Lookout Rakana
						provider = { "n", 128750 },	-- Lookout Rakana
						coord = { 35.0, 81.6, VOLDUN },
					}),
					objective(48, {	-- 0/1 Lookout Ungalra
						provider = { "n", 128758 },	-- Lookout Ungalra
						coord = { 36.8, 79.0, VOLDUN },
					}),
					objective(49, {	-- 0/1 Ugly Zul
						provider = { "n", 128764 },	-- Ugly Zul
						coord = { 37.8, 79.0, VOLDUN },
					}),
					objective(50, {	-- 0/1 Umbo the Sneak
						provider = { "n", 128787 },	-- Umbo the Sneak
						coord = { 37.2, 80.8, VOLDUN },
					}),
					objective(51, {	-- 0/1 Bulusha the Crow
						provider = { "n", 128792 },	-- Bulusha the Crow
					}),
					objective(52, {	-- 0/1 Hula'mon
						provider = { "n", 128796 },	-- Hula'mon
						coord = { 35.0, 76.2, VOLDUN },
					}),
					objective(53, {	-- 0/1 Tamer Sejuuma
						provider = { "n", 128802 },	-- Tamer Sejuuma
						coord = { 33.6, 76.8, VOLDUN },
					}),
					objective(54, {	-- 0/1 Zalnon'mak
						provider = { "n", 128824 },	-- Zalnon'mak
						coord = { 34.0, 78.0, VOLDUN },
					}),
					objective(55, {	-- 0/1 Kuzzambi of the Deep
						provider = { "n", 128828 },	-- Kuzzambi of the Deep
						coord = { 32.2, 81.8, VOLDUN },
					}),
					objective(56, {	-- 0/1 Shaky Ragnan
						provider = { "n", 128832 },	-- Shaky Ragnan
						coord = { 34.0, 82.8, VOLDUN },
					}),
					objective(57, {	-- 0/1 Khulena the Mute
						provider = { "n", 128839 },	-- Khulena the Mute
						coord = { 31.8, 80.2, VOLDUN },
					}),
					objective(58, {	-- 0/1 Lookout Gol'thuwa
						provider = { "n", 128844 },	-- Lookout Gol'thuwa
						coord = { 34.8, 81.0, VOLDUN },
					}),
					objective(59, {	-- 0/1 Apprentice Valin'ini
						provider = { "n", 128850 },	-- Apprentice Valin'ini
						coord = { 35.2, 77.8, VOLDUN },
					}),
					objective(60, {	-- 0/1 Zununbar
						provider = { "n", 128855 },	-- Zununbar
						coord = { 34.2, 79.4, VOLDUN },
					}),
					objective(61, {	-- 0/1 Master Bos'n Maalzahn
						provider = { "n", 128859 },	-- Master Bos'n Maalzahn
						coord = { 32.2, 80.6, VOLDUN },
					}),
					objective(62, {	-- 0/1 Cutthroat Dubsun
						provider = { "n", 128866 },	-- Cutthroat Dubsun
						coord = { 35.6, 77.6, VOLDUN },
					}),
					objective(63, {	-- 0/1 Master Gunner Nahkek
						provider = { "n", 128871 },	-- Master Gunner Nahkek
						coord = { 35.0, 77.6, VOLDUN },
					}),
					objective(64, {	-- 0/1 Master Gunner Torwec
						provider = { "n", 136446 },	-- Master Gunner Torwec
						coord = { 33.2, 77.6, VOLDUN },
					}),
					objective(65, {	-- 0/1 Gunner Sumanko
						provider = { "n", 136680 },	-- Gunner Sumanko
						coord = { 32.6, 78.6, VOLDUN },
					}),
					objective(66, {	-- 0/1 Navigator Vocawa
						provider = { "n", 136695 },	-- Navigator Vocawa
						coord = { 36.0, 81.4, VOLDUN },
					}),
					objective(67, {	-- 0/1 Da Cabin Boy
						provider = { "n", 128454 },	-- Da Cabin Boy
						coord = { 34.2, 77.6, VOLDUN },
					}),
					objective(68, {	-- 0/1 Lazy Ranson
						provider = { "n", 128716 },	-- Lazy Ranson
						coord = { 37.6, 78.2, VOLDUN },
					}),
					objective(69, {	-- 0/1 Innkeeper Rakakan
						provider = { "n", 128732 },	-- Innkeeper Rakakan
						coord = { 37.0, 80.0, VOLDUN },
					}),
					objective(70, {	-- 0/1 Vinchanta the Unsteady
						provider = { "n", 128739 },	-- Vinchanta the Unsteady
						coord = { 37.2, 79.8, VOLDUN },
					}),
					objective(71, {	-- 0/1 Oggo the Peddler
						provider = { "n", 128745 },	-- Oggo the Peddler
						coord = { 36.8, 78.8, VOLDUN },
					}),
					objective(72, {	-- 0/1 Kulaka the Sharp
						provider = { "n", 128753 },	-- Kulaka the Sharp
						coord = { 36.8, 78.4, VOLDUN },
					}),
					objective(73, {	-- 0/1 Lookout Vor'sul
						provider = { "n", 128760 },	-- Lookout Vor'sul
						coord = { 38.2, 79.2, VOLDUN },
					}),
					objective(74, {	-- 0/1 Hana'shi
						provider = { "n", 128765 },	-- Hana'shi
						coord = { 36.2, 79.4, VOLDUN },
					}),
					objective(75, {	-- 0/1 Zuk'su
						provider = { "n", 128788 },	-- Zuk'su
						coord = { 35.6, 81.8, VOLDUN },
					}),
					objective(76, {	-- 0/1 Tamer Zalo'bin
						provider = { "n", 128793 },	-- Tamer Zalo'bin
						coord = { 31.6, 78.2, VOLDUN },
					}),
					objective(77, {	-- 0/1 Instructor Kujamak
						provider = { "n", 128797 },	-- Instructor Kujamak
					}),
					objective(78, {	-- 0/1 Inspector Gan'wam
						provider = { "n", 128820 },	-- Inspector Gan'wam
						coord = { 34.4, 81.0, VOLDUN },
					}),
					objective(79, {	-- 0/1 Rigger Balajai
						provider = { "n", 128825 },	-- Rigger Balajai
						coord = { 32.2, 80.4, VOLDUN },
					}),
					objective(80, {	-- 0/1 Kwanuhna the Scavenger
						provider = { "n", 128829 },	-- Kwanuhna the Scavenger
						coord = { 32.4, 81.8, VOLDUN },
					}),
					objective(81, {	-- 0/1 Shiny Benyani
						provider = { "n", 128833 },	-- Shiny Benyani
						coord = { 33.0, 79.2, VOLDUN },
					}),
					objective(82, {	-- 0/1 Lookout Gronula
						provider = { "n", 128840 },	-- Lookout Gronula
						coord = { 31.0, 80.0, VOLDUN },
					}),
					objective(83, {	-- 0/1 Gunner Zol'jabu
						provider = { "n", 128845 },	-- Gunner Zol'jabu
						coord = { 34.0, 82.4, VOLDUN },
					}),
					objective(84, {	-- 0/1 Captain Ghun'tha
						provider = { "n", 128851 },	-- Captain Ghun'tha
						coord = { 33.8, 80.2, VOLDUN },
					}),
					objective(85, {	-- 0/1 Hagglin' Senjilak
						provider = { "n", 128856 },	-- Hagglin' Senjilak
						coord = { 33.8, 79.0, VOLDUN },
					}),
					objective(86, {	-- 0/1 Navigator Roka'kan
						provider = { "n", 128861 },	-- Navigator Roka'kan
						coord = { 34.4, 79.4, VOLDUN },
					}),
					objective(87, {	-- 0/1 Bun'zia the Hacker
						provider = { "n", 128868 },	-- Bun'zia the Hacker
						coord = { 35.0, 77.4, VOLDUN },
					}),
					objective(88, {	-- 0/1 Captain Zhonga
						provider = { "n", 128872 },	-- Captain Zhonga
						coord = { 34.4, 76.6, VOLDUN },
					}),
					objective(89, {	-- 0/1 Tamer Dukazi
						provider = { "n", 136673 },	-- Tamer Dukazi
						coord = { 32.4, 78.0, VOLDUN },
					}),
					objective(90, {	-- 0/1 Gunner Khudal
						provider = { "n", 136689 },	-- Gunner Khudal
						coord = { 31.4, 79.6, VOLDUN },
					}),
				},
			}),
			q(51115),	-- Zunashi the Exile
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(ZANDALAR, {
		m(VOLDUN, {
			n(WORLD_QUESTS, {
				q(54299),	-- triggered when completing #54272, "Battle Bots" WQ
			}),
		}),
	}),
}));
