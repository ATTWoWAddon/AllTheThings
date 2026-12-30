---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_BOTH_LIKE_A_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting both 'Like a Spider on the Wall' (78231) and...",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_BOTH_LIKE_A_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting both 'Like a Spider on the Wall' (78231) and 'Rewriting the Rewritten' (78232) but will be unavailable after completion.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "同时接受“像墙上的蜘蛛一样”(78231)和“改写被改写者”(78232)后，对话才会开启，但完成后会消失。",
		-- TODO: tw = "",
	},
});
local MAY_REQUIRES_AN_ALT_BELOW_LEVEL_TO_SHOW_DESCRIPTION = createLocalizationString({
	readable = "May requires an alt below Level 80 to show up as quest reward.",
	constant = "MAY_REQUIRES_AN_ALT_BELOW_LEVEL_TO_SHOW_DESCRIPTION",
	export = true,
	text = {
		en = "May requires an alt below Level 80 to show up as quest reward.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可能需要一个低于80级的小号才能使其作为任务奖励显示。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, AZJ_KAHET, {
	n(QUESTS, {
		header(HEADERS.Achievement, 19559, {	-- Azj-Kahet
			------ Chapter 1 ------
			q(78384, {	-- Chasing The Light
				sourceQuests = {
					78630,	-- The Reckoning
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 211752 },	-- Alleria Windrunner
				coord = { 29.3, 42.6, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Crumpled Lion Gauntlet
						providers = {
							{ "i", 211774 },	-- Crumpled Lion Gauntlet
							{ "o", 411102 },	-- Airship Rubble
						},
					}),
					objective(2, {	-- 0/1 Bleached Bones
						providers = {
							{ "i", 211775 },	-- Bleached Bones
							{ "o", 411104 },	-- Well-Bleached Bones
						},
					}),
					objective(3, {	-- 0/1 Scrap of Weathered Fabric
						providers = {
							{ "i", 211783 },	-- Scrap of Weathered Fabric
							{ "o", 411106 },	-- Weathered Cloth
						},
					}),
				},
			}),
			q(78350, {	-- Heroes Never Die
				sourceQuests = {
					78630,	-- The Reckoning
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 211699 },	-- Faerin
				coord = { 29.4, 42.2, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/12 Wounded Aeroknights rescued
						provider = { "n", 214767 },	-- Wounded Aeroknight
						coord = { 30.2, 41.8, AZJ_KAHET },
					}),
					i(225524),	-- Rescued Aeroknight's Gloves
					i(225530),	-- Rescued Aeroknight's Helmet
					i(225540),	-- Rescued Aeroknight's Mantle
					i(225521),	-- Rescued Aeroknight's Vambraces
				},
			}),
			q(78348, {	-- Friends in Low Places
				sourceQuests = {
					78384,	-- Chasing The Light
					78350,	-- Heroes Never Die
				},
				provider = { "n", 211699 },	-- Faerin
				coord = { 32.5, 47.1, AZJ_KAHET },
			}),
			q(78353, {	-- Fear the Old Blood
				sourceQuests = { 78348 },	-- Friends in Low Places
				provider = { "n", 215944 },	-- Orweyna
				coord = { 33.0, 56.3, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/100% The Breathing Pit Cleansed
						providers = {
							{ "n", 211866 },	-- Horrid Effusia
							{ "n", 215205 },	-- Blackblood Coalescence
							{ "n", 215185 },	-- Blackblood Horror
						},
						coords = {
							{ 32.6, 55.6, AZJ_KAHET },
							{ 33.8, 56.8, AZJ_KAHET },
							{ 31.8, 56.4, AZJ_KAHET },
						},
					}),
					i(225546),	-- Corrosive Blackblood Ring
					i(225545),	-- Hissing Blackblood Ring
				},
			}),
			q(78352, {	-- For Naught, So Vial
				sourceQuests = { 78348 },	-- Friends in Low Places
				provider = { "n", 215944 },	-- Orweyna
				coord = { 33.0, 56.3, AZJ_KAHET },
			}),
			q(79139, {	-- Alone in the Dark
				sourceQuests = {
					78353,	-- Fear the Old Blood
					78352,	-- For Naught, So Vial
				},
				provider = { "n", 215113 },	-- Orweyna
				coord = { 35.7, 58.2, AZJ_KAHET },
			}),
			q(78354, {	-- A Guiding Thread
				sourceQuests = { 79139 },	-- Alone in the Dark
				provider = { "n", 216213 },	-- Spindle
				coord = { 44.2, 56.8, AZJ_KAHET },
				groups = {
					i(225514),	-- Webweave Belt
					i(225533),	-- Webweave Grips
					i(225516),	-- Webweave Stompers
					i(225529),	-- Webweave Wristguards
				},
			}),
			q(78392, {	-- The Tangled Web
				sourceQuests = { 78354 },	-- A Guiding Thread
				provider = { "n", 207471 },	-- Widow Arak'nai
				coord = { 55.7, 43.8, AZJ_KAHET },
			}),
			q(78393, {	-- A Seeming Respite
				sourceQuests = { 78354 },	-- A Guiding Thread
				provider = { "n", 207471 },	-- Widow Arak'nai
				coord = { 55.7, 43.8, AZJ_KAHET },
			}),
			------ Chapter 2 ------
			q(78233, {	-- The Weaver's Gift
				sourceQuests = {
					78393,	-- A Seeming Respite
					78352,	-- The Tangled Web
				},
				provider = { "n", 207471 },	-- Widow Arak'nai
				coord = { 55.7, 43.8, AZJ_KAHET },
			}),
			q(80399, {	-- Rations and Revelations
				sourceQuests = { 78233 },	-- The Weaver's Gift
				provider = { "n", 211409 },	-- Faerin Lothar
				coord = { 59.4, 19.4, AZJ_KAHET },
				qi = 217614,	-- Arathi Rations (PQI!)
				groups = {
					objective(1, {	-- 0/3 Arathi Rations distributed
						providers = {
							{ "o", 433308 },	-- Arathi Rations
							{ "o", 433395 },	-- Arathi Rations
							{ "o", 433396 },	-- Arathi Rations
						},
						coords = {
							{ 59.3, 19.3, AZJ_KAHET },
							{ 58.8, 19.9, AZJ_KAHET },
							{ 59.0, 18.9, AZJ_KAHET },
						},
					}),
				},
			}),
			q(78236, {	-- Scrappy Straggler
				sourceQuests = { 80399 },	-- Rations and Revelations
				provider = { "n", 211409 },	-- Faerin Lothar
				coord = { 59.4, 19.4, AZJ_KAHET },
			}),
			q(78234, {	-- Force Your Way
				sourceQuests = { 78236 },	-- Scrappy Straggler
				qgs = {
					220051,	-- Flynn Fairwind
					211444,	-- Flynn Fairwind
				},
				coord = { 63.0, 27.1, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/8 Kaheti forces slain
						providers = {
							{ "n", 214939 },	-- Kaheti Threadmancer
							{ "n", 214941 },	-- Kaheti Overseer
							{ "n", 214935 },	-- Stalwart Hauler
							{ "n", 214940 },	-- Kaheti Skirmisher
							{ "n", 222153 },	-- Dependable Skitterling
						},
					}),
				},
			}),
			q(78383, {	-- Strategic Edge
				sourceQuests = { 78236 },	-- Scrappy Straggler
				qgs = {
					220051,	-- Flynn Fairwind
					211444,	-- Flynn Fairwind
				},
				coord = { 63.0, 27.1, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Flynn's Blades
						providers = {
							{ "i", 211870 },	-- Flynn's Blades
							{ "o", 441588 },	-- Confiscated Weapons
						},
					}),
					objective(2, {	-- 0/3 Nerubian Intelligence
						provider = { "i", 221031 },	-- Nerubian Intelligence
					}),
					o(441587, {	-- Crate of Emptied Vials
						i(212159),	-- Vial of Used Pheromones (QI!)
					}),
					o(441586, {	-- Military Correspondence
						i(211769),	-- Orders from Siegehold (QI!)
					}),
					o(441585, {	-- Burning Venom Flask
						i(212158),	-- Burning Venom Flask (QI!)
					}),
					i(225364),	-- Kaheti Confiscated Blade
					i(225349),	-- Kaheti Confiscated Borers
					i(225358),	-- Kaheti Confiscated Buckler
					i(225356),	-- Kaheti Confiscated Crossbow
					i(225354),	-- Kaheti Confiscated Dirk
					i(225360),	-- Kaheti Confiscated Hatchet
					i(225362),	-- Kaheti Confiscated Knife
					i(225357),	-- Kaheti Confiscated Lantern
					i(225359),	-- Kaheti Confiscated Mallet
					i(225353),	-- Kaheti Confiscated Spade
					i(225361),	-- Kaheti Confiscated Staff
					i(225363),	-- Kaheti Confiscated Sword
				},
			}),
			q(78237, {	-- Let Fly!
				sourceQuests = {
					78234,	-- Force Your Way
					78383,	-- Strategic Edge
				},
				provider = { "n", 211444 },	-- Flynn Fairwind
				groups = {
					objective(1, {	-- 0/1 Anub'azal slain
						provider = { "n", 217330 },	-- Anub'azal <Lord of Heritage Forces>
						coord = { 45.4, 19.8, AZJ_KAHET },
					}),
				},
			}),
			q(79625, {	-- Not Quite Dead
				sourceQuests = { 78237 },	-- Let Fly!
				provider = { "n", 217330 },	-- Anub'azal
				coord = { 45.5, 19.7, AZJ_KAHET },
			}),
			q(79175, {	-- I Think I'm a Drone Now
				sourceQuests = { 79625 },	-- Not Quite Dead
				provider = { "n", 217330 },	-- Anub'azal
				coord = { 45.5, 19.7, AZJ_KAHET },
				groups = {
					i(225538),	-- General's Pungent Armor
					i(225526),	-- General's Pungent Legguards
					i(225535),	-- General's Pungent Mantle
					i(225515),	-- General's Pungent Wraps
				},
			}),
			q(78250, {	-- General Admission
				sourceQuests = { 79175 },	-- I Think I'm a Drone Now
				provider = { "n", 217330 },	-- Anub'azal
				coord = { 45.5, 19.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Zev'kall's Attrition Log
						providers = {
							{ "i", 217165 },	-- Zev'kall's Attrition Log
							{ "o", 410395 },	-- Siegehold Records
						},
					}),
				},
			}),
			q(78249, {	-- Specific Personages
				sourceQuests = { 79175 },	-- I Think I'm a Drone Now
				provider = { "n", 217330 },	-- Anub'azal
				coord = { 45.5, 19.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Mi'thk slain
						provider = { "n", 211582 },	-- Mi'thk <The Favorite>
						coord = { 46.6, 28.6, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Diu'mik slain
						provider = { "n", 211564 },	-- Diu'mik <The Tactician>
						coord = { 48.8, 23.8, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Hevo'myk slain
						provider = { "n", 211591 },	-- Hevo'myk <The Drone Whisperer>
						coord = { 44.4, 27.6, AZJ_KAHET },
					}),
					i(225549),	-- Cape of the Favored
					i(225550),	-- Cloak of the Tactician
					i(225551),	-- Drape of the Heritage Lord
					i(225552),	-- Shroud of the Whisperer
				},
			}),
			q(78254, {	-- Stolen Influence
				sourceQuests = {
					78250,	-- General Admission
					78249,	-- Specific Personages
				},
				provider = { "n", 217330 },	-- Anub'azal
				coord = { 45.5, 19.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Zev'kall's Pheromone Emitter
						provider = { "i", 212528 },	-- Zev'kall's Pheromone Emitter
						coord = { 48.4, 20.0, AZJ_KAHET },
						cr = 215600,	-- Tij'allet <Zev'kall Enforcer>
					}),
				},
			}),
			q(78251, {	-- Dalaran's Most Distressed
				sourceQuests = {
					78250,	-- General Admission
					78249,	-- Specific Personages
				},
				provider = { "n", 211399 },	-- Monte Gazlowe
				coord = { 45.3, 19.9, AZJ_KAHET },
				groups = {
					objective(3, {	-- 0/1 Assist Gazlowe
						provider = { "n", 221795 },	-- Gazlowe's Detonator
					}),
				},
			}),
			q(78255, {	-- Just Act Casual
				sourceQuests = {
					78251,	-- Dalaran's Most Distressed
					78254,	-- Stolen Influence
				},
				provider = { "n", 215413 },	-- Monte Gazlowe
				coord = { 47.4, 23.9, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Tell Gazlowe you're ready
						provider = { "n", 215413 },	-- Monte Gazlowe
						coord = { 47.4, 24.0, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Speak to the Gateminder
						provider = { "n", 215419 },	-- Siegehold Gateminder
						coord = { 48.0, 25.2, AZJ_KAHET },
					}),
					i(225520),	-- Smuggled Nerubian Belt
					i(225523),	-- Smuggled Nerubian Boots
					i(225537),	-- Smuggled Nerubian Cuffs
					i(225513),	-- Smuggled Nerubian Trousers
				},
			}),
			q(78256, {	-- The General's Consensus
				sourceQuests = { 78255 },	-- Just Act Casual
				provider = { "n", 215845 },	-- Monte Gazlowe
				coord = { 51.8, 25.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Zev'kall's Pheromone Emitter
						providers = {
							{ "i", 217042 },	-- Zev'kall's Pheromone Emitter
							{ "o", 428814 },	-- Inconspicuous Box
						},
					}),
				},
			}),
			------ Chapter 3 ------
			q(78226, {	-- A Most Intriguing Invitation
				sourceQuests = { 78256 },	-- The General's Consensus
				provider = { "n", 207471 },	-- Widow Arak'nai
				coord = { 55.7, 43.8, AZJ_KAHET },
				groups = {
					objective(3, {	-- 0/1 Take Tome of History to city
						provider = { "n", 252982 },	-- Tome of History
					}),
					i(212605),	-- The Vizier's Invitation (QI!)
				},
			}),
			q(78228, {	-- Into a Skittering City
				sourceQuests = { 78226 },	-- A Most Intriguing Invitation
				provider = { "n", 211351 },	-- Anduin Wrynn
				coord = { 67.1, 31.5, NERUBAR_LOWER },
			}),
			q(78232, {	-- Rewriting the Rewritten
				sourceQuests = { 78228 },	-- Into a Skittering City
				provider = { "n", 211499 },	-- Executor Nizrek
				coord = { 67.5, 32.5, NERUBAR_LOWER },
				groups = {
					i(225970),	-- Nizrek's Holographic Manipulator
				},
			}),
			q(78231, {	-- Like a Spider on the Wall
				sourceQuests = { 78228 },	-- Into a Skittering City
				provider = { "n", 211351 },	-- Anduin Wrynn
				coord = { 66.9, 31.9, NERUBAR_LOWER },
			}),
			------ Stay awhile and listen ------
			hqt(81946, {	-- Stay awhile and listen: Anduin Wrynn
				name = "Stay awhile and listen: Anduin Wrynn",
				description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_BOTH_LIKE_A_DESCRIPTION,
				sourceQuests = {
					78231,	-- Like a Spider on the Wall
					78232,	-- Rewriting the Rewritten
				},
				provider = { "n", 211351 },	-- Anduin Wrynn
				coord = { 67.0, 31.8, NERUBAR_LOWER },
				lockCriteria = { 2,	-- Completing both quests
					"questID", 78231,	-- Like a Spider on the Wall
					"questID", 78232,	-- Rewriting the Rewritten
				},
			}),
			--
			q(78244, {	-- Kaheti Hospitality
				sourceQuests = {
					78231,	-- Like a Spider on the Wall
					78232,	-- Rewriting the Rewritten
				},
				provider = { "n", 217386 },	-- Anduin Wrynn
				coord = { 55.3, 46.1, NERUBAR },
				-- maps = { xx },	-- I expect there separate mapID for scenario but currently it is same (2213)
				groups = {
					i(225561),	-- Queensfang Choker
					i(225562),	-- Swarm-Maven's Amulet
					i(225563),	-- Threadmaestro's Collar
				},
			}),
			q(78248, {	-- What We Still Have
				sourceQuests = { 78244 },	-- Kaheti Hospitality
				provider = { "n", 217385 },	-- Alleria Windrunner
				coord = { 60.6, 68.8, AZJ_KAHET },
				groups = {
					-- crit 'Plans Within Plans' for achievementID ? (Azj-Kahet)
				},
			}),
			------ Stay awhile and listen ------
			hqt(82033, {	-- Stay awhile and listen: Alleria Windrunner
				name = "Stay awhile and listen: Alleria Windrunner",
				sourceQuests = { 78248 },	-- What We Still Have
				provider = { "n", 217385 },	-- Alleria Windrunner
				coord = { 60.6, 68.8, AZJ_KAHET },
				_norepeatable = true,	-- 462605 spell clears this quest, but likely not used
			}),
			--
		}),
		header(HEADERS.AchCriteria, 40636.01, {	-- Rak-Ush Swarmery
			q(83325, {	-- Bountiful Beetles
				sourceQuests = {
					78384,	-- Chasing The Light
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				qgs = {
					224729,	-- Anub'okki
					229184,	-- Aspirant Kiipka
				},
				coord = { 55.9, 42.4, AZJ_KAHET },
				isBreadcrumb = true,
			}),
			q(79119, {	-- It's Rough to Be a Bug!
				sourceQuests = { 83325 },
				provider = { "n", 214359 },	-- Kish'nal
				coord = { 76.0, 82.4, AZJ_KAHET },
			}),
			q(79114, {	-- Beautification Project
				sourceQuests = { 79119 },	-- It's Rough to Be a Bug!
				provider = { "n", 214359 },	-- Kish'nal
				coord = { 76.1, 82.5, AZJ_KAHET },
			}),
			q(79115, {	-- Expert Consultant
				sourceQuests = { 79114 },	-- Beautification Project
				provider = { "n", 214356 },	-- Vix'aron
				coord = { 74.9, 83.7, AZJ_KAHET },
			}),
			q(79117, {	-- Bright Young Niffen
				sourceQuests = { 79115 },	-- Expert Consultant
				provider = { "n", 215037 },	-- Vetiverian
				coord = { 77.2, 64.5, AZJ_KAHET },
			}),
			q(79118, {	-- Rak-Ush Under New Management
				sourceQuests = { 79117 },	-- Bright Young Niffen
				provider = { "n", 215037 },	-- Vetiverian
				coord = { 77.2, 64.5, AZJ_KAHET },
			}),
			q(79120, {	-- Beetle in a Haystack
				sourceQuests = { 79118 },	-- Rak-Ush Under New Management
				provider = { "n", 214356 },	-- Vix'aron
				coord = { 75.0, 80.9, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/6 Battleshells retrieved
						provider = { "i", 213392 },	-- Scent Grenade
					}),
				},
			}),
			q(79121, {	-- Bug Test
				sourceQuests = { 79120 },	-- Beetle in a Haystack
				provider = { "n", 214359 },	-- Kish'nal
				coord = { 75.0, 80.7, AZJ_KAHET },
			}),
			q(79122, {	-- Scarab Scouting
				sourceQuests = { 79121 },	-- Bug Test
				provider = { "n", 214359 },	-- Kish'nal
				coord = { 75.0, 80.7, AZJ_KAHET },
				groups = {
					objective(3, {	-- 0/50 Volatile Soil slain
						provider = { "n", 214518 },	-- Volatile Soil
						coord = { 70.6, 79.0, AZJ_KAHET },
					}),
					i(228440),	-- Chitin-Laced Shoulderguards
					i(228439),	-- Mitts of Menial Tasks
					i(228441),	-- Overseer's Oversized Clasp
					i(228442),	-- Rak-Ush Rancher's Waders
				},
			}),
			q(79123, {	-- Permanent Hire
				sourceQuests = { 79122 },	-- Scarab Scouting
				provider = { "n", 214359 },	-- Kish'nal
				coord = { 75.0, 80.7, AZJ_KAHET },
				groups = {
					i(225935),	-- Rak-Ush Battleshell (PET!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.02, {	-- Pillar-nest Vosh
			q(79174, {	-- Infested Infestation
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 215349 },	-- Great Hexer Ohodo
				coord = { 57.8, 19.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/12 Spore-afflicted beasts slain
						providers = {
							{ "n", 215386 },	-- Spored Gnasher
							{ "n", 215544 },	-- Fungal Nerubian Fighter
							{ "n", 216300 },	-- Spored Stinger
							{ "n", 215532 },	-- Spored Threadling
							{ "n", 216844 },	-- Spored Skitterer
						},
					}),
				},
			}),
			q(79355, {	-- Prisoner Preservation
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 215349 },	-- Great Hexer Ohodo
				coord = { 57.8, 19.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/4 Expedition Members found
						providers = {
							{ "n", 215406 },	-- Drog Skullbreaker
							{ "n", 216906 },	-- Mimbihi
							{ "n", 216986 },	-- Aemara
							{ "n", 216988 },	-- Jeti Amberhoof
						},
						coords = {
							{ 55.0, 21.2, AZJ_KAHET },
							{ 55.2, 23.8, AZJ_KAHET },
							{ 53.8, 21.8, AZJ_KAHET },
							{ 54.8, 18.6, AZJ_KAHET },
						},
					}),
				},
			}),
			q(79356, {	-- Anti-Fungal Firestarter
				sourceQuests = {
					79174,	-- Infested Infestation
					79355,	-- Prisoner Preservation
				},
				provider = { "n", 215349 },	-- Great Hexer Ohodo
				coord = { 57.8, 19.8, AZJ_KAHET },
				qi = 212334,	-- Anti-Fungal Fire Bomb (PQI!)
				groups = {
					objective(1, {	-- 0/8 Invasive Fungal Pods burned
						provider = { "n", 217553 },	-- Invasive Fungal Pod
						coord = { 55.6, 17.0, AZJ_KAHET },
					}),
				},
			}),
			q(79357, {	-- Removing the Cap
				sourceQuests = {
					79174,	-- Infested Infestation
					79355,	-- Prisoner Preservation
				},
				provider = { "n", 215349 },	-- Great Hexer Ohodo
				coord = { 57.8, 19.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Agaricus Festerbloom slain
						provider = { "n", 215545 },	-- Agaricus Festerbloom
						coord = { 56.6, 17.0, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Fungarian Mushroom Cap
						provider = { "i", 213420 },	-- Fungarian Mushroom Cap
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.03, {	-- Gutter Work
			q(79710, {	-- A Fin of Every Kind
				sourceQuests = {
					78384,	-- Chasing The Light
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 217565 },	-- Al'kubian
				coord = { 60.0, 66.2, AZJ_KAHET },
				groups = {
					i(222921),	-- Mangled Kobyss Innards (QI!)
					i(224102),	-- Chunked Kobyss Innards (QI!)
					i(224103),	-- Uncertain Kobyss Innards (QI!)
					i(224232),	-- Rotting Kobyss Innards (QI!)
				},
			}),
			q(79711, {	-- That's Pretty Gross
				sourceQuests = {
					78384,	-- Chasing The Light
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "o", 443995 },	-- Familiar-Looking Appendage
				coord = { 55.6, 70.8, AZJ_KAHET },	-- TODO: probably have more spawns?
				groups = {
					objective(1, {	-- 0/1 Familiar-Looking Appendage
						provider = { "i", 214504 },	-- Familiar-Looking Appendage
						crs = {
							217717,	-- Gutter Scarfer
							217718,	-- Gutter Gorger
							217720,	-- Drooling Salamuncher
							217724,	-- Adolchomper
							217727,	-- Ravenous Hungrander
							217743,	-- Leg Chewer
							217744,	-- Liverseeker
							217747,	-- Grand Gluttony
						},
					}),
				},
			}),
			q(79713, {	-- Moonlight Gutter Swim
				sourceQuests = {
					79710,	-- A Fin of Every Kind
					79711,	-- That's Pretty Gross
				},
				provider = { "n", 217565 },	-- Al'kubian
				coord = { 60.0, 66.2, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Liverseeker's Intestines
						provider = { "i", 222924 },	-- Liverseeker's Intestines
						coord = { 59.2, 69.4, AZJ_KAHET },
						cr = 217744,	-- Liverseeker
					}),
					objective(2, {	-- 0/1 Leg Chewer's Stomach
						provider = { "i", 222926 },	-- Leg Chewer's Stomach
						coord = { 56.6, 67.8, AZJ_KAHET },
						cr = 217743,	-- Leg Chewer
					}),
				},
			}),
			q(79714, {	-- Rescuing the Food
				sourceQuests = {
					79710,	-- A Fin of Every Kind
					79711,	-- That's Pretty Gross
				},
				provider = { "n", 217565 },	-- Al'kubian
				coord = { 60.0, 66.2, AZJ_KAHET },
				sym = {{ "select", "itemID", 223287 }},	-- Atomized Salien Slime (QI!)
				groups = {
					objective(1, {	-- 0/1 Atomized Salien Slime
						provider = { "i", 223287 },	-- Atomized Salien Slime
					}),
				},
			}),
			q(79715, {	-- Grand, Gutsy Solutions
				sourceQuests = {
					79713,	-- Moonlight Gutter Swim
					79714,	-- Rescuing the Food
				},
				provider = { "n", 217565 },	-- Al'kubian
				coord = { 60.0, 66.2, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Swollen Brain of Gluttony
						provider = { "i", 222944 },	-- Swollen Brain of Gluttony
						coord = { 56.6, 65.6, AZJ_KAHET },
						cr = 217747,	-- Grand Gluttony
					}),
					ach(41200, {	-- Grand, Gutsy Solutions
						timeline = { ADDED_11_0_7 },
					}),
					i(222980, {	-- Slim (PET!)
						description = MAY_REQUIRES_AN_ALT_BELOW_LEVEL_TO_SHOW_DESCRIPTION,
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.04, {	-- Melody of Madness
			q(83306, {	-- Where the Wild Things Camp
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 211409 },	-- Faerin Lothar
				coord = { 59.4, 19.4, AZJ_KAHET },
				isBreadcrumb = true,
			}),
			q(80564, {	-- Field Research
				sourceQuests = { 83306 },	-- Where the Wild Things Camp
				provider = { "n", 220595 },	-- Orweyna
				coord = { 44.6, 66.4, AZJ_KAHET },
			}),
			q(80563, {	-- Tool of Attunement
				sourceQuests = { 83306 },	-- Where the Wild Things Camp
				provider = { "n", 220595 },	-- Orweyna
				coord = { 44.6, 66.4, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Tuning Crystal
						provider = { "i", 218188 },	-- Tuning Crystal
						coord = { 48.2, 61.9, AZJ_KAHET },
						crs = {
							220712,	-- Black Blood Harvester
							220713,	-- Harvest Overseer
						},
					}),
				},
			}),
			q(82143, {	-- The Path of Dissonance
				sourceQuests = {
					80564,	-- Field Research
					80563,	-- Tool of Attunement
				},
				provider = { "n", 226672 },	-- Orweyna
				coord = { 49.3, 60.2, AZJ_KAHET_LOWER },	-- but probably could be 2 more, depending on order of quest before?
				groups = {
					objective(1, {	-- 0/1 Meet Orweyna in the Salien Gutters
						provider = { "o", 445550 },	-- Broken Extractor
					}),
				},
			}),
			q(80565, {	-- Resounding Repercussions
				sourceQuests = { 82143 },	-- The Path of Dissonance
				provider = { "n", 220603 },	-- Orweyna
				coord = { 59.9, 63.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Follow Hannan into the Abandoned Harvest Site cave
						provider = { "n", 220608 },	-- Hannan
						coord = { 61.8, 62.6, AZJ_KAHET },
					}),
				},
			}),
			q(80566, {	-- Enemies Abound
				sourceQuests = { 80565 },	-- Resounding Repercussions
				provider = { "n", 220608 },	-- Hannan
				coord = { 61.9, 62.6, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Extractor Bulb destroyed
						provider = { "o", 434921 },	-- Extractor Bulb
						coord = { 61.8, 62.5, AZJ_KAHET },
					}),
					objective(2, {	-- 0/3 Lost Threadling slain
						provider = { "n", 223065 },	-- Lost Threadling
						coord = { 61.8, 62.4, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Extractor Tripod destroyed
						provider = { "o", 455040 },	-- Extractor Tripod
						coord = { 61.8, 63.4, AZJ_KAHET },
					}),
					objective(4, {	-- 0/3 Lost Skitterling slain
						provider = { "n", 227267 },	-- Lost Skitterling
						coord = { 61.8, 63.2, AZJ_KAHET },
					}),
					objective(5, {	-- 0/1 Extractor Storage destroyed
						provider = { "o", 455041 },	-- Extractor Storage
						coord = { 61.9, 63.2, AZJ_KAHET },
					}),
					objective(6, {	-- 0/2 Lost Harvester slain
						providers = {
							{ "n", 227260 },	-- Lost Harvester
							{ "n", 228503 },	-- Lost Harvester
						},
						coord = { 61.8, 63.0, AZJ_KAHET },
					}),
				},
			}),
			q(80567, {	-- Song of Restoring
				sourceQuests = { 80566 },	-- Enemies Abound
				provider = { "n", 223285 },	-- Orweyna
				coord = { 59.8, 63.9, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Hamonizing Instrument used
						provider = { "o", 434918 },	-- Harmonizing Instrument
						coord = { 59.8, 64.0, AZJ_KAHET },
					}),
				},
			}),
			q(80568, {	-- Leave No Trace
				sourceQuests = { 80567 },	-- Song of Restoring
				provider = { "n", 223286 },	-- Hannan
				coord = { 59.8, 64.0, AZJ_KAHET },
				qi = 223322,	-- Hannan's Scythe (PQI!)
				groups = {
					objective(1, {	-- 0/10 Magic Trace collected
						provider = { "n", 223565 },	-- Magic Trace
						coord = { 60.8, 64.4, AZJ_KAHET },
					}),
				},
			}),
			q(80571, {	-- Decipher the Cacophony
				sourceQuests = { 80568 },	-- Leave No Trace
				provider = { "n", 220610 },	-- Orweyna
				coord = { 62.6, 79.2, AZJ_KAHET_LOWER },
				groups = {
					objective(1, {	-- 0/10 Discordant Essence
						provider = { "i", 221776 },	-- Discordant Essence
						crs = {
							223115,	-- Discordant Harvester
							223116,	-- Discordant Skitterling
							223117,	-- Discordant Swarmite
							223118,	-- Discordant Hulk
						},
					}),
				},
			}),
			q(80570, {	-- Staunch the Flow
				sourceQuests = { 80568 },	-- Leave No Trace
				provider = { "n", 220610 },	-- Orweyna
				coord = { 62.6, 79.2, AZJ_KAHET_LOWER },
			}),
			q(80572, {	-- Discordant Measure
				sourceQuests = {
					80571,	-- Staunch the Flow
					80570,	-- Decipher the Cacophony
				},
				provider = { "n", 220610 },	-- Orweyna
				coord = { 62.6, 79.2, AZJ_KAHET_LOWER },
				groups = {
					objective(2, {	-- 0/1 Orweyna RP
						provider = { "n", 220610 },	-- Orweyna
					}),
					objective(3, {	-- 0/1 Corrupted Heart
						provider = { "i", 225696 },	-- Corrupted Heart
						cr = 220653,	-- Aberrant Deepwalker
					}),
					objective(4, {	-- 0/1 Sightless Eye
						provider = { "i", 225697 },	-- Sightless Eye
						cr = 223119,	-- Faceless One
					}),
					objective(5, {	-- 0/1 Root Sliver
						provider = { "i", 225698 },	-- Root Sliver
						cr = 220655,	-- Warped Sapling
					}),
					objective(6, {	-- 0/1 Meet Orweyna at the overlook
						provider = { "o", 434922 },	-- Harmonizing Instrument
					}),
				},
			}),
			q(80569, {	-- Harmonious Approach
				sourceQuests = {
					80571,	-- Staunch the Flow
					80570,	-- Decipher the Cacophony
				},
				provider = { "n", 227158 },	-- Hannan
				coord = { 62.5, 79.1, AZJ_KAHET_LOWER },
				groups = {
					objective(1, {	-- 0/1 Harvest Warden Izk'tilak slain
						provider = { "n", 220644 },	-- Harvest Warden Izk'tilak
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.05, {	-- Pawns and Puppetry
			q(80203, {	-- Social Clues
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 219357 },	-- Orator Tx'itk <The Second Strand>
				coord = { 71.4, 44.4, NERUBAR },
				groups = {
					objective(6, {	-- 0/1 Arathi Puppet investigated
						provider = { "n", 221695 },	-- Earthen Puppet
						coord = { 67.0, 31.6, NERUBAR },
					}),
				},
			}),
			q(80204, {	-- Espionage and Ventriloquism
				sourceQuests = { 80203 },	-- Social Clues
				provider = { "n", 221092 },	-- Orator Tx'itk <The Second Strand>
				coord = { 65.7, 40.1, NERUBAR },
				groups = {
					objective(3, {	-- 0/1 Supplies 2/3
						provider = { "o", 439468 },	-- Web Spool
						coord = { 65.5, 44.0, NERUBAR },
					}),
					objective(4, {	-- 0/1 Paralytic Draught
						providers = {
							{ "i", 219443 },	-- Paralytic Draught
							{ "o", 439611 },	-- Paralytic Draught
						},
						coord = { 66.5, 43.5, NERUBAR },
					}),
					objective(5, {	-- 0/12 Unsettled Vermin slain
						provider = { "n", 219388 },	-- Unsettled Vermin
						coord = { 66.0, 42.8, NERUBAR },
					}),
				},
			}),
			q(80206, {	-- Marionette Mercy
				sourceQuests = { 80204 },	-- Espionage and Ventriloquism
				provider = { "n", 221093 },	-- Orator Tx'itk <The Second Strand>
				coord = { 65.6, 42.3, NERUBAR },
				groups = {
					objective(1, {	-- 0/1 Antiparalytic Serum
						providers = {
							{ "i", 219385 },	-- Antiparalytic Serum
							{ "o", 439466 },	-- Antiparalytic Serum
						},
						coord = { 65.7, 42.0, NERUBAR },
					}),
					objective(3, {	-- 0/1 Draenei Puppet cured
						provider = { "n", 224773 },	-- Incomplete Puppet
						coord = { 66.2, 43.4, NERUBAR },
					}),
					objective(4, {	-- 0/1 Goblin Puppet cured
						provider = { "n", 224772 },	-- Incomplete Puppet
						coord = { 66.4, 42.6, NERUBAR },
					}),
					objective(5, {	-- 0/1 Human Puppet cured
						provider = { "n", 221702 },	-- Incomplete Puppet
						coord = { 66.0, 42.0, NERUBAR },
					}),
					objective(6, {	-- 0/1 Orc Puppet cured
						provider = { "n", 224774 },	-- Incomplete Puppet
						coord = { 66.0, 43.8, NERUBAR },
					}),
				},
			}),
			q(80205, {	-- Pulling Strings
				sourceQuests = { 80206 },	-- Marionette Mercy
				provider = { "n", 221093 },	-- Orator Tx'itk <The Second Strand>
				coord = { 65.6, 42.3, NERUBAR },
				groups = {
					objective(1, {	-- 0/1 Meet Orator Tx'itk at the Puppetmaster's Theater
						provider = { "n", 221094 },	-- Orator Tx'itk <The Second Strand>
						coord = { 61.4, 48.6, NERUBAR },
					}),
					objective(3, {	-- 0/12 Listen to the Puppetmaster's greeting
						providers = {
							{ "n", 219495 },	-- Civilian Puppet
							{ "n", 221514 },	-- Nerubian Puppet
							{ "n", 221096 },	-- High Elevator Etak'kaht <Magistrate of the High Hollows>
						},
						coords = {
							{ 62.0, 48.2, NERUBAR },
							{ 62.0, 48.6, NERUBAR },
						},
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.06, {	-- The Wormlands
			q(83321, {	-- Strange Bats
				sourceQuests = { 78233 },	-- The Weaver's Gift
				provider = { "n", 223754 },	-- Linny Leadfinger
				coord = { 55.8, 43.7, AZJ_KAHET },
				isBreadcrumb = true,
			}),
			q(78897, {	-- Boom or Blight
				sourceQuests = { 83321 },	-- Strange Bats
				provider = { "n", 211652 },	-- Greenspeaker Na'layro
				coord = { 42.3, 42.5, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/10 Worms of the Wormlands slain
						providers = {
							{ "n", 213922 },	-- Wild Razormouth
							{ "n", 214151 },	-- Ahg'zagall <The Corrupted Root-Eater>
							{ "n", 233021 },	-- Chasm Maker
							{ "n", 214081 },	-- Razormouth Devourer
							{ "n", 214453 },	-- Chasm Maker
						},
					}),
				},
			}),
			q(78898, {	-- Intention vs Instinct
				sourceQuests = { 83321 },	-- Strange Bats
				qgs = {
					225629,	-- Greenspeaker Na'layro
					211652,	-- Greenspeaker Na'layro
				},
				coord = { 42.3, 42.5, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Singing Stone
						provider = { "i", 211412 },	-- Singing Stone
						coord = { 39.0, 42.2, AZJ_KAHET },
						cr = 214153,	-- Wormcaller Iz'tikrine
					}),
				},
			}),
			q(78901, {	-- Heeeelllp!!!
				sourceQuests = { 83321 },	-- Strange Bats
				coord = { 41.6, 42.1, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Skedgit Cinderbangs rescued
						provider = { "n", 214076 },	-- Skedgit Cinderbangs <Entrepreneur Inc.>
						coord = { 40.6, 39.8, AZJ_KAHET },
					}),
				},
			}),
			q(78902, {	-- Delegated Dig
				sourceQuests = { 78901 },	-- Heeeelllp!!!
				provider = { "n", 214168 },	-- Skedgit Cinderbangs
				coord = { 40.7, 39.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/25 Sivstone Chunk
						providers = {
							{ "i", 211415 },	-- Sivstone Chunk
							{ "o", 414113 },	-- Sivstone Deposit
						},
					}),
				},
			}),
			q(79349, {	-- Entrepreneur Inc.
				sourceQuests = { 78902 },	-- Delegated Dig
				provider = { "n", 214168 },	-- Skedgit Cinderbangs
				coord = { 40.7, 39.7, AZJ_KAHET },
				groups = {
					i(226172),	-- Disturbance Detection Device (COSMETIC!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.07, {	-- Haggling with Mmarl
			q(79651, {	-- Trade Partners
				sourceQuests = { 78256 },	-- The General's Consensus
				provider = { "n", 223754 },	-- Linny Leadfinger
				coord = { 55.8, 43.7, AZJ_KAHET },
				isBreadcrumb = true,
			}),
			q(80558, {	-- Nothing Ventured
				sourceQuests = { 79651 },	-- Trade Partners
				provider = { "n", 217029 },	-- Monte Gazlowe
				coord = { 77.1, 64.2, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Murfie slain
						provider = { "n", 220583 },	-- Murfie <Bartender>
						coord = { 78.8, 60.2, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Sammy Fizzvolt slain
						provider = { "n", 220584 },	-- Sammy Fizzvolt <Venture Co.>
						coord = { 78.6, 61.8, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Grigg slain
						provider = { "n", 217402 },	-- Grigg <Pool Boys, LLC>
						coord = { 77.6, 59.6, AZJ_KAHET },
					}),
					objective(4, {	-- 0/3 Speak to Mmarl Goblins
						providers = {
							{ "n", 217402 },	-- Grigg <Pool Boys, LLC>
							{ "n", 220583 },	-- Murfie <Bartender>
							{ "n", 220584 },	-- Sammy Fizzvolt <Venture Co.>
						},
						coords = {
							{ 77.6, 59.6, AZJ_KAHET },
							{ 78.8, 60.2, AZJ_KAHET },
							{ 78.6, 61.8, AZJ_KAHET },
						},
					}),
				},
			}),
			q(79539, {	-- Electrifying!
				sourceQuests = { 80558 },	-- Nothing Ventured
				provider = { "n", 216994 },	-- Jenni Boombuckle
				coord = { 77.8, 62.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/15 Debugger Hat Tests
						provider = { "i", 213629 },	-- Debugger Hat
					}),
				},
			}),
			q(79538, {	-- Smelly Shrubberies
				sourceQuests = { 80558 },	-- Nothing Ventured
				provider = { "n", 216996 },	-- Rhubarn
				coord = { 77.9, 62.9, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/6 Smellsage Branch
						provider = { "i", 213514 },	-- Smellsage Branch
					}),
				},
			}),
			q(79540, {	-- The Party's Over
				sourceQuests = {
					79539,	-- Electrifying!
					79538,	-- Smelly Shrubberies
				},
				provider = { "n", 217402 },	-- Grigg
				coord = { 77.9, 62.8, AZJ_KAHET },
			}),
			q(79541, {	-- Burn It With Fire
				sourceQuests = { 79540 },	-- The Party's Over
				provider = { "n", 217029 },	-- Monte Gazlowe
				coord = { 77.6, 59.6, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/4 Pillar-nest Hearts destroyed
						provider = { "i", 219392 },	-- Flameflow 7000
					}),
					objective(2, {	-- 0/1 Replace Niffen Protection Incense
						provider = { "o", 421784 },	-- Niffen Protection Incense
						coord = { 76.7, 58.8, AZJ_KAHET },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.08, {	-- The Second Front
			q(79574, {	-- The Second Front
				sourceQuests = { 78630 },	-- The Rise of the Reckoning
				provider = { "n", 217133 },	-- Kal Smoulderbrow
				coord = { 29.4, 41.6, AZJ_KAHET },
				isBreadcrumb = true,
				groups = {
					objective(1, {	-- 0/1 Signal a landing field
						provider = { "o", 432826 },	-- Flare Box
						coord = { 27.7, 45.0, AZJ_KAHET },
					}),
				},
			}),
			q(79580, {	-- Offensive Counter
				sourceQuests = { 79574 },	-- The Second Front
				provider = { "n", 212076 },	-- General Steelstrike
				coord = { 27.5, 45.1, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/12 Nerubians slain
						providers = {
							{ "n", 211742 },	-- Nerubian Abductor
							{ "n", 215708 },	-- Kaheti War-Weaver
							{ "n", 217845 },	-- Kaheti Preysnatcher
							{ "n", 217997 },	-- Slam Scavenger
							{ "n", 215170 },	-- Kaheti Preysnatcher
							{ "n", 215711 },	-- Kaheti Silksinger
							{ "n", 217991 },	-- Skitterling
						},
					}),
				},
			}),
			q(79579, {	-- That Airspace is Mine(d)!
				sourceQuests = { 79574 },	-- The Second Front
				provider = { "n", 212076 },	-- General Steelstrike
				coord = { 27.5, 45.1, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/5 Nerubian Silk Balloon Mine slain
						providers = {
							{ "n", 216602 },	-- Nerubian Silk Balloon Mine
							{ "n", 218013 },	-- Nerubian Silk Balloon Mine
							{ "n", 224123 },	-- Nerubian Hanging Mine
							{ "n", 226753 },	-- Nerubian Hanging Mine
						},
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.09, {	-- Mr. Sunflower's Therapy
			q(82340, {	-- Loss of Limb
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 223723 },	-- Mr. Sunflower
				coord = { 63.3, 37.4, NERUBAR_LOWER },
				groups = {
					objective(2, {	-- 0/1 Drink Threat Reduction Potion
						provider = { "o", 449606 },	-- Threat Reduction Potion
					}),
					objective(3, {	-- 0/1 Comfort Vi'azl
						provider = { "n", 224352 },	-- Vi'azl
					}),
					objective(4, {	-- 0/1 Speak with Vi'azl
						provider = { "n", 225438 },	-- Vi'azl
					}),
				},
			}),
			q(83057, {	-- Setting Boundaries
				sourceQuests = { 82340 },	-- Loss of Limb
				provider = { "n", 223723 },	-- Mr. Sunflower
				coord = { 55.0, 39.1, NERUBAR_LOWER },
				groups = {
					objective(1, {	-- 0/1 Vek'kix slain
						provider = { "n", 225425 },	-- Vek'kix
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.10, {	-- The Wild Camp
			q(83716, {	-- Beneath the Roots
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 211409 },	-- Faerin Lothar
				coord = { 59.4, 19.4, AZJ_KAHET },
				isBreadcrumb = true,
			}),
			q(83628, {	-- Tense Recovery
				sourceQuests = { 83716 },	-- Beneath the Roots
				provider = { "n", 227222 },	-- Ysabel Gleamgaard
				coord = { 23.6, 52.2, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Speak with On'hiea
						provider = { "n", 217958 },	-- On'hiea
						coord = { 23.2, 52.4, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Speak with Ney'leia
						provider = { "n", 215724 },	-- Ney'leia
						coord = { 23.0, 53.2, AZJ_KAHET },
					}),
				},
			}),
			q(83629, {	-- Ancient Respite
				sourceQuests = { 83628 },	-- Tense Recovery
				provider = { "n", 227224 },	-- Goehi
				coord = { 23.9, 40.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/15 Feasting Mite slain
						provider = { "n", 227280 },	-- Feasting Mite
						coord = { 23.0, 40.0, AZJ_KAHET },
					}),
				},
			}),
			q(83632, {	-- Rings of Memory
				sourceQuests = { 83629 },	-- Ancient Respite
				provider = { "n", 227224 },	-- Goehi
				coord = { 23.9, 40.7, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Goehi's Root
						provider = { "i", 225973 },	-- Goehi's Root
					}),
				},
			}),
			q(83639, {	-- Open Communications
				sourceQuests = { 83632 },	-- Rings of Memory
				provider = { "n", 215724 },	-- Ney'leia
				coord = { 23.1, 53.3, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Speak to Ysabel
						provider = { "n", 227222 },	-- Ysabel Gleamgaard
						coord = { 23.6, 52.2, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Baer moved
						provider = { "n", 227185 },	-- Baer
						coord = { 23.6, 52.4, AZJ_KAHET },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.11, {	-- Pillar-nest of Horrors
			q(79954, {	-- Spiders!
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 217255 },	-- Ag'thax
				coord = { 77.4, 68.5, NERUBAR },
				groups = {
					objective(1, {	-- 0/1 High Hollows Key
						providers = {
							{ "i", 216688 },	-- High Hollows Key
							{ "o", 423909 },	-- Missing Key
						},
					}),
				},
			}),
			q(79955, {	-- ...And Now I'm Arachnophobic
				provider = { "n", 217640 },	-- Albert
				coord = { 66.8, 54.9, NERUBAR_LOWER },
				groups = {
					objective(1, {	-- 0/5 Lost Companion checked
						provider = { "n", 218055 },	-- Lost Companion
					}),
				},
			}),
			q(79956, {	-- Legs in the Ceiling
				sourceQuests = { 79955 },	-- ...And Now I'm Arachnophobic
				provider = { "n", 217640 },	-- Albert
				coord = { 69.9, 63.3, NERUBAR_LOWER },
				groups = {
					objective(2, {	-- 0/1 Scalpel of Xishirra slain
						provider = { "n", 218065 },	-- Scalpel of Xishirra
					}),
					objective(3, {	-- 0/1 Albert slain
						provider = { "n", 217640 },	-- Albert
					}),
				},
			}),
			q(79957, {	-- Maggots in Your Eyes
				sourceQuests = { 79956 },	-- Legs in the Ceiling
				provider = { "n", 217994 },	-- Albert
				coord = { 68.7, 62.3, NERUBAR_LOWER },
				qi = 216689,	-- Albert's Head (PQI!)
				groups = {
					i(228446),	-- Albert's Last Gloves
					i(228445),	-- Deceased Nerubian's Slippers
					i(228448),	-- Long-Forgotten Girdle
					i(228447),	-- Spider-Fang Epaulets
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.12, {	-- Subterfuge in Silk
			q(81686, {	-- Subterfuge in Silk
				sourceQuests = { 78244 },	-- Kaheti Hospitality
				provider = { "n", 207476 },	-- Kex
				coord = { 56.8, 38.8, AZJ_KAHET },
				isBreadcrumb = true,	-- unless it is now required for spawn next quests/npc
			}),
			q(83616, {	-- The Entrenched
				-- sourceQuests = { 81686 },	-- Subterfuge in Silk
				provider = { "n", 222136 },	-- Teth
				coord = { 69.7, 47.9, AZJ_KAHET },
			}),
			q(81683, {	-- Spring Collection
				sourceQuests = { 83616 },	-- The Entrenched
				provider = { "n", 221557 },	-- Grand Overspinner Antourix
				coord = { 75.8, 52.5, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/12 Reclaimed Catalyst
						provider = { "i", 224283 },	-- Reclaimed Catalyst
						crs = {
							222086,	-- Coagulated Mordant
							222090,	-- Volatile Droplet
							222091,	-- Malignant Mordant
						},
					}),
					objective(2, {	-- 0/3 Luminous Strangler Sap
						providers = {
							{ "i", 224285 },	-- Luminous Strangler Sap
							{ "o", 441527 },	-- Luminous Shore-Strangler
						},
						coords = {
							{ 71.1, 44.6, AZJ_KAHET },
							{ 71.2, 46.1, AZJ_KAHET },
							{ 71.4, 43.4, AZJ_KAHET },
							{ 72.4, 42.1, AZJ_KAHET },
							{ 72.9, 41.0, AZJ_KAHET },
							{ 73.2, 45.6, AZJ_KAHET },
							{ 73.3, 40.0, AZJ_KAHET },
							{ 74.3, 44.8, AZJ_KAHET },
						},
					}),
					objective(3, {	-- 0/3 Eyeless Petal
						providers = {
							{ "i", 224284 },	-- Eyeless Petal
							{ "o", 441529 },	-- Eyeless Violet
						},
						coords = {
							{ 70.0, 41.9, AZJ_KAHET },
							{ 70.0, 43.0, AZJ_KAHET },
							{ 70.5, 40.7, AZJ_KAHET },
							{ 71.2, 42.1, AZJ_KAHET },
							{ 72.4, 40.9, AZJ_KAHET },
							{ 73.0, 46.8, AZJ_KAHET },
							{ 73.6, 45.4, AZJ_KAHET },
						},
					}),
					objective(4, {	-- 0/3 Cochineal Crawler
						provider = { "i", 224286 },	-- Cochineal Crawler
						coord = { 71.2, 42.4, AZJ_KAHET },
						cr = 224785,	-- Cochineal Crawler
					}),
				},
			}),
			q(81667, {	-- The Upstart
				sourceQuests = { 81686 },	-- Subterfuge in Silk
				provider = { "n", 222136 },	-- Teth
				coord = { 69.7, 47.9, AZJ_KAHET },
			}),
			q(81668, {	-- Measure Once, Cut Thrice
				sourceQuests = { 81667 },	-- The Upstart
				provider = { "n", 221550 },	-- Ren'khat
				coord = { 66.6, 41.3, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Webwarper Tath'rhiz slain
						provider = { "n", 221932 },	-- Webwarper Tath'rhiz
						coord = { 73.4, 52.6, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Seam Reaper Zhir'ix slain
						provider = { "n", 221934 },	-- Seam Reaper Zhir'ix
						coord = { 74.0, 49.8, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Colormancer Nirethi slain
						provider = { "n", 222150 },	-- Colormancer Nirethi
						coord = { 74.4, 51.6, AZJ_KAHET },
					}),
				},
			}),
			q(81685, {	-- Azj-Kahet's Next Top Dyemaster
				sourceQuests = {
					81668,	-- Measure Once, Cut Thrice
					81683,	-- Spring Collection
				},
				provider = { "n", 222132 },	-- Teth
				coord = { 72.9, 42.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Ren'khat slain
						provider = { "n", 222152 },	-- Ren'khat
						coord = { 74.2, 40.4, AZJ_KAHET },
					}),
					objective(2, {	-- 0/1 Grand Overspinner Antourix slain
						provider = { "n", 225263 },	-- Grand Overspinner Antourix
						coord = { 74.4, 40.4, AZJ_KAHET },
					}),
					i(226166),	-- Message-Imprinted Silken Square
				},
			}),
			q(81687, {	-- I Expect You To Dye
				sourceQuests = {
					81668,	-- Measure Once, Cut Thrice
					81683,	-- Spring Collection
				},
				provider = { "n", 222132 },	-- Teth
				coord = { 72.9, 42.8, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/8 Dyeworks nerubians slain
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
			q(81688, {	-- That's All
				sourceQuests = {
					81685,	-- Azj-Kahet's Next Top Dyemaster
					81687,	-- I Expect You To Dye
				},
				provider = { "n", 222136 },	-- Teth
				coord = { 69.7, 47.9, AZJ_KAHET },
				groups = {
					i(224659),	-- Secret-Woven Silk (QI!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.13, {	-- Silken Ward
			q(83324, {	-- A Silken Thread
				sourceQuests = { 78256 },	-- The General's Consensus
				provider = { "n", 223754 },	-- Linny Leadfinger
				coord = { 55.8, 43.7, AZJ_KAHET },
				isBreadcrumb = true
			}),
			q(81890, {	-- Unfulfilled Requests
				sourceQuests = {
					78384,	-- Chasing The Light
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 208782 },	-- Executor Nizrek
				coord = { 52.9, 46.1, NERUBAR },
				isBreadcrumb = true
			}),
			q(81928, {	-- The Voice of the People
				sourceQuests = {
					83324,	-- A Silken Thread
					81890,	-- Unfulfilled Requests
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 221948 },	-- Sum'latha
				coord = { 51.4, 63.9, AZJ_KAHET },
				groups = {
					objective(2, {	-- 0/1 Priest
						provider = { "n", 222065 },	-- Priest Maro'zik
						coord = { 57.4, 50.2, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Worker
						provider = { "n", 222063 },	-- Worker Yareh'losh
						coord = { 53.6, 61.2, AZJ_KAHET },
					}),
					objective(4, {	-- 0/1 Teacher
						provider = { "n", 222064 },	-- Teacher Zas'rush
						coord = { 54.0, 52.2, AZJ_KAHET },
					}),
				},
			}),
			q(81959, {	-- Collecting a Concoction
				sourceQuests = { 81928 },	-- A Cure for All Problems
				provider = { "n", 221842 },	-- Alchemist Talbax
				coord = { 59.9, 54.2, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/8 Brightshade Potion
						providers = {
							{ "i", 221755 },	-- Brightshade Potion
							{ "o", 441257 },	-- Crate of Alchemical Potions
						},
						coords = {
							{ 55.3, 53.9, AZJ_KAHET },
							{ 55.5, 54.7, AZJ_KAHET },
							{ 56.0, 56.1, AZJ_KAHET },
							{ 56.1, 53.4, AZJ_KAHET },
							{ 56.6, 55.4, AZJ_KAHET },
							{ 57.2, 56.7, AZJ_KAHET },
							{ 57.6, 59.2, AZJ_KAHET },
						},
					}),
				},
			}),
			q(81962, {	-- A Nudge in the Right Direction
				sourceQuests = { 81959 },	-- Collecting a Concoction
				provider = { "n", 221842 },	-- Alchemist Talbax
				coord = { 59.9, 54.1, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/10 Pale Weavelashers Slain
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
			q(81963, {	-- The Fruits of Our Labor
				sourceQuests = { 81962 },	-- A Nudge in the Right Direction
				provider = { "n", 221842 },	-- Alchemist Talbax
				coord = { 59.9, 54.1, AZJ_KAHET },
				groups = {
					objective(2, {	-- 0/1 Priest
						provider = { "n", 223173 },	-- Priest Maro'zik
						coord = { 57.6, 50.2, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Teacher
						provider = { "n", 223174 },	-- Teacher Zas'rush
						coord = { 54.0, 52.2, AZJ_KAHET },
					}),
					objective(4, {	-- 0/1 Worker
						provider = { "n", 223175 },	-- Worker Yareh'losh
						coord = { 53.6, 61.2, AZJ_KAHET },
					}),
					i(228443),	-- Liberator's Tarnished Band
					i(228444),	-- Silken Ward Signet
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.14, {	-- Grieve & Weave
			q(79630, {	-- Searching the Web
				sourceQuests = { 78384 },	-- Chasing The Light
				provider = { "n", 217356 },	-- Arax'ne
				coord = { 64.1, 15.9, NERUBAR },
			}),
			q(79631, {	-- Klaskin's Great Escape
				sourceQuests = { 79630 },	-- Searching the Web
				provider = { "n", 217355 },	-- Klaskin
				coord = { 47.9, 13.2, NERUBAR },
			}),
			q(80502, {	-- Don't Cry for Me, Azj-Kahet
				sourceQuests = { 79631 },	-- Klaskin's Great Escape
				provider = { "n", 220690 },	-- Klaskin
				coord = { 63.9, 16.2, NERUBAR },
				groups = {
					objective(1, {	-- 0/1 Arax'ne slain
						provider = { "n", 217465 },	-- Arax'ne
						coord = { 62.6, 15.4, NERUBAR },
					}),
					i(226173),	-- Boots of the First Embrace
					i(226174),	-- Famished Bride's Clasp
					i(226176),	-- Love's Last Grasp
					i(226175),	-- Traditional Nuptial Shoulderpads
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40636.15, {	-- All Good Things...
			q(82248, {	-- Advance to Faerin
				sourceQuests = { 78256 },	-- The General's Consensus
				provider = { "n", 207471 },	-- Widow Arak'nai
				coord = { 55.7, 43.8, AZJ_KAHET },
				isBreadcrumb = true,
			}),
			q(81929, {	-- Here's the Plan
				sourceQuests = { 82248 },	-- Advance to Faerin
				provider = { "n", 211409 },	-- Faerin Lothar
				coord = { 59.4, 19.4, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/1 Speak with Faerin Lothar
						provider = { "n", 211409 },	-- Faerin Lothar
						coord = { 59.2, 19.4, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Faerin's Shield
						provider = { "n", 227076 },	-- Faerin's Shield
					}),
				},
			}),
			q(81945, {	-- To Arathi's End
				sourceQuests = { 81929 },	-- Here's the Plan
				provider = { "n", 211409 },	-- Faerin Lothar
				coord = { 59.4, 19.4, AZJ_KAHET },
			}),
			q(81964, {	-- The Blacksmith's Fate
				sourceQuests = { 81945 },	-- To Arathi's End
				qgs = {
					221961,	-- Faerin Lothar
					221980,	-- Faerin Lothar
				},
				coord = { 63.8, 17.9, AZJ_KAHET },	-- Faerin and Monte start following on quest accept
				groups = {
					objective(2, {	-- 0/1 Mother Aza'na slain
						provider = { "n", 222180 },	-- Mother Aza'na
						coord = { 65.6, 3.4, AZJ_KAHET },
					}),
					objective(3, {	-- 0/1 Anub'ilith slain
						provider = { "n", 222185 },	-- Anub'ilith
						coord = { 59.2, 12.8, AZJ_KAHET },
					}),
					objective(5, {	-- 0/1 Blacksmith's Breastplate
						provider = { "i", 223157 },	-- Blacksmith's Breastplate
						crs = {
							222180,	-- Mother Aza'na
							222185,	-- Anub'ilith
						},
					}),
				},
			}),
			q(81965, {	-- Invasion Disruption
				sourceQuests = { 81945 },	-- To Arathi's End
				qgs = {
					221961,	-- Faerin Lothar
					221980,	-- Faerin Lothar
				},
				coord = { 63.8, 17.9, AZJ_KAHET },	-- Faerin and Monte start following on quest accept
				groups = {
					objective(1, {	-- 0/100% Arathi's End disrupted
						providers = {
							{ "n", 222688 },	-- Sureki Priestess
							{ "n", 222693 },	-- Sureki Warrior
							{ "n", 222721 },	-- Toxic Swarmite
							{ "n", 222677 },	-- Sureki Raider
							{ "n", 222692 },	-- Crimson Deathweaver
							{ "n", 222719 },	-- Battlefront Hauler
							{ "n", 223789 },	-- Battlefront Hauler
							{ "n", 222722 },	-- Venomous Flyer
							{ "n", 222724 },	-- Skitterling Soldier
							{ "n", 222119 },	-- Arathi Prisoner
							{ "o", 441625 },	-- Nerubian Burrow
						},
					}),
				},
			}),
			q(81950, {	-- BOOM Treats!
				sourceQuests = { 81945 },	-- To Arathi's End
				qgs = {
					221977,	-- Monte Gazlowe
					221982,	-- Monte Gazlowe
				},
				coord = { 63.8, 17.9, AZJ_KAHET },	-- Faerin and Monte start following on quest accept
				groups = {
					objective(1, {	-- 0/5 Nerubian Ballistae destroyed
						provider = { "n", 222007 },	-- Nerubian Ballista
					}),
				},
			}),
			q(81969, {	-- An End to the End
				sourceQuests = {
					81950,	-- BOOM Treats!
					81965,	-- Invasion Disruption
					81964,	-- The Blacksmith's Fate
				},
				provider = { "n", 221980 },	-- Faerin Lothar
				-- coord = { x, y, },	-- Faerin and Monte are following the player
				groups = {
					objective(1, {	-- 0/1 Surek'Tak the Sundered slain
						provider = { "n", 222190 },	-- Surek'Tak the Sundered
					}),
					objective(2, {	-- 0/1 Let Faerin know you're ready
						provider = { "n", 223507 },	-- Faerin Lothar
					}),
				},
			}),
			q(82268, {	-- The Sorrowful Journey Home
				sourceQuests = { 81969 },	-- An End to the End
				provider = { "n", 223467 },	-- Faerin Lothar
				coord = { 48.8, 58.4, AZJ_KAHET },
				qi = 223247,	-- Ryton Blackholme's Breastplate (PQI!)
			}),
			q(82284, {	-- Remembrance for the Fallen
				sourceQuests = { 82268 },	-- The Sorrowful Journey Home
				provider = { "n", 220406 },	-- Faerin Lothar
				coord = { 43.2, 56.3, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Breastplate and Tinderbox placed in forge
						provider = { "i", 223515 },	-- Breastplate and Tinderbox
					}),
					i(223444),	-- Arathi Defender's Breeches
					i(223462),	-- Honorable Arathi Breastplate
					i(223450),	-- Honored Soldier's Chainmail
					i(223439),	-- Mereldar Scholar's Leggings
				},
			}),
			------ Stay awhile and listen ------
			hqt(81513, {	-- Stay awhile and listen: Faerin Lothar
				name = "Stay awhile and listen: Faerin Lothar",
				sourceQuests = { 82284 },	-- Remembrance for the Fallen
				provider = { "n", 211409 },	-- Faerin Lothar
				coord = { 59.4, 19.4, AZJ_KAHET },
			}),
		}),
		header(HEADERS.Item, 224150, {	-- Siegbarg
			q(83627, {	-- The Beginning of Something Beautiful
				qs = 225952,	-- 1x Vial of Tka'ktath's Blood (QS!)
			}),
			q(83719, {	-- Those Are Chitin Words
				sourceQuests = { 83627 },	-- The Beginning of Something Beautiful
				provider = { "n", 218171 },	-- Shalba
				coord = { 45.4, 13.5, NERUBAR },
				groups = {
					i(225950),	-- Nerubian Chitin (QI!)
				},
			}),
			q(83720, {	-- Venom? More Like Get 'Em
				sourceQuests = { 83719 },	-- Those Are Chitin Words
				provider = { "n", 218171 },	-- Shalba
				coord = { 45.4, 13.5, NERUBAR },
				groups = {
					i(226135),	-- Nerubian Venom (QI!)
				},
			}),
			q(83721, {	-- A Small Ocean's Worth of Blood
				sourceQuests = { 83720 },	-- Venom? More Like Get 'Em
				provider = { "n", 218171 },	-- Shalba
				coord = { 45.4, 13.5, NERUBAR },
				groups = {
					i(226136),	-- Nerubian Blood (QI!)
				},
			}),
			q(84246, {	-- Witnessing Brilliance
				sourceQuests = { 83721 },	-- Venom? More Like Get 'Em
				provider = { "n", 218171 },	-- Shalba
				coord = { 45.4, 13.5, NERUBAR },
			}),
			q(83722, {	-- Consolation Flies
				sourceQuests = { 84246 },	-- Witnessing Brilliance
				provider = { "n", 218171 },	-- Shalba
				coord = { 45.4, 13.5, NERUBAR },
				groups = { i(224150) },	-- Siesbarg (MOUNT!)
			}),
		}),
		------ Legendary Legerdemain ------
		q(79717, {	-- Means of Ingress
			sourceQuests = { 78384 },	-- Chasing The Light
			provider = { "n", 217692 },	-- Ar'syn <Legendary Legerdemain>
			coord = { 32.0, 22.5, NERUBAR },
		}),
		q(79718, {	-- Skeins Street Irregulars
			sourceQuests = { 78384 },	-- Chasing The Light
			provider = { "n", 217692 },	-- Ar'syn <Legendary Legerdemain>
			coord = { 32.0, 22.5, NERUBAR },
			groups = {
				objective(1, {	-- 0/1 Sureki Demolisher slain
					provider = { "n", 217751 },	-- Sureki Demolisher
					coord = { 32.6, 26.0, NERUBAR },
				}),
				objective(2, {	-- 0/5 Sureki Historian slain
					provider = { "n", 217750 },	-- Sureki Historian
					coord = { 32.6, 41.6, NERUBAR },
				}),
				objective(3, {	-- 0/5 Sureki Contractor slain
					provider = { "n", 227219 },	-- Sureki Contractor
					coord = { 31.4, 25.8, NERUBAR },
				}),
			},
		}),
		q(79729, {	-- Educate Yourself
			sourceQuests = {
				79717,	-- Means of Ingress
				79718,	-- Skeins Street Irregulars
			},
			provider = { "n", 217692 },	-- Ar'syn <Legendary Legerdemain>
			coord = { 32.0, 22.5, NERUBAR },
		}),
		q(79723, {	-- Repatriation by Subtraction
			sourceQuests = {
				79717,	-- Means of Ingress
				79718,	-- Skeins Street Irregulars
			},
			provider = { "n", 217692 },	-- Ar'syn <Legendary Legerdemain>
			coord = { 32.0, 22.5, NERUBAR },
			groups = {
				objective(1, {	-- 0/1 Inconspicuous Crate investigated
					provider = { "n", 227234 },	-- Inconspicuous Crate
				}),
				objective(2, {	-- 0/6 Pillaged Trophy
					providers = {
						{ "i", 215159 },	-- Pillaged Trophy
						{ "o", 423570 },	-- Pillaged Riches
					},
					coords = {
						{ 28.2, 37.4, NERUBAR },
						{ 29.4, 29.5, NERUBAR },
						{ 29.9, 31.9, NERUBAR },
						{ 29.9, 36.4, NERUBAR },
						{ 32.4, 29.8, NERUBAR },
						{ 32.4, 37.9, NERUBAR },
						{ 32.5, 30.7, NERUBAR },
						{ 34.0, 30.1, NERUBAR },
						{ 34.0, 37.2, NERUBAR },
					},
				}),
			},
		}),
		q(79730, {	-- Dogged Pursuit
			sourceQuests = {
				79729,	-- Educate Yourself
				79723,	-- Repatriation by Subtraction
			},
			provider = { "n", 217692 },	-- Ar'syn <Legendary Legerdemain>
			coord = { 34.0, 29.8, NERUBAR },
			groups = {
				objective(1, {	-- 0/1 Royal Broker Rez'kal slain
					provider = { "n", 217693 },	-- Royal Broker Rez'kal
					coord = { 32.8, 33.8, NERUBAR },
				}),
			},
		}),
		------ Miscellaneous ------
		q(84664, {	-- Making the Underworld Go Round
			-- sourceQuests = { ? },	-- ?
			provider = { "n", 223754 },	-- Linny Leadfinger
			coord = { 55.8, 43.7, AZJ_KAHET },
			groups = {
				i(228913),	-- Dubious Vial of Vigor (QI!)
			},
		}),
		-- Raid Campaign Intro --
		q(83587, {	-- Our Chance to Strike
			-- sourceQuests = { ? },	-- ?
			provider = { "n", 227217 },	-- Webster
			coords = {
				{ 31.6, 63.2, DORNOGAL },
				{ 57.0, 41.7, AZJ_KAHET },
				{ 39.4, 65.4, NERUBAR },
			},
		}),
		q(82124, {	-- The Beginning of the End
			sourceQuests = { 83587 },	-- Our Chance to Strike
			provider = { "n", 208782 },	-- Executor Nizrek
			coord = { 52.9, 46.1, NERUBAR },
			groups = {
				objective(1, {	-- 0/100% Umbral Bazaar disrupted
					providers = {
						{ "n", 220974 },	-- Bazaar Guard
						{ "n", 211816 },	-- Bazaar Sentry
						{ "n", 220975 },	-- Crawling Bulwark
						{ "o", 442692 },	-- Propaganda Hologram
						{ "n", 221190 },	-- Loyalist Threadblade
					},
				}),
			},
		}),
		q(82125, {	-- A Spy Like Us
			sourceQuests = { 82124 },	-- The Beginning of the End
			provider = { "n", 208782 },	-- Executor Nizrek
			coord = { 52.9, 46.1, NERUBAR },
		}),
		q(82126, {	-- Defense of the People
			sourceQuests = { 82125 },	-- A Spy Like Us
			provider = { "n", 222790  },	-- Gut'usul
			coord = { 57.2, 41.0, NERUBAR_LOWER },
		}),
		q(82127, {	-- Make Them Prey
			sourceQuests = { 82125 },	-- A Spy Like Us
			provider = { "n", 222790  },	-- Gut'usul
			coord = { 57.2, 41.0, NERUBAR_LOWER },
			groups = {
				objective(1, {	-- 0/8 Abductors slain
					providers = {
						{ "n", 223818 },	-- Shadowblade Abductor
						{ "n", 223819 },	-- Izo'ratne Abductor
						{ "n", 223820 },	-- Shadeweave Abductor
					},
				}),
			},
		}),
		q(82130, {	-- A Shot at the Top
			sourceQuests = {
				82126,	-- Defense of the People
				82127,	-- Make Them Prey
			},
			provider = { "n", 222790  },	-- Gut'usul
			coord = { 57.2, 41.0, NERUBAR_LOWER },
			groups = {
				objective(1, {	-- 0/1 Master Abductor slain
					provider = { "n", 222836 },	-- Abductor Arzda
				}),
				objective(2, {	-- 0/1 Nexus-Princess Ky'veza slain
					provider = { "n", 223872 },	-- Nexus-Princess Ky'veza
				}),
			},
		}),
		q(82141, {	-- To Kill a Queen
			sourceQuests = { 82130 },	-- A Shot at the Top
			provider = { "n", 208782 },	-- Executor Nizrek
			coord = { 52.9, 46.1, NERUBAR },
			groups = {
				objective(1, {	-- 0/1 Queen Ansurek slain
					provider = { "n", 229337 },	-- Queen Ansurek
				}),
				i(260583, {	-- Arathi Bartender's Shelves (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
				i(224072),	-- Enchanted Runed Harbinger Crest
				i(225896),	-- Void-Touched Valorstone
			},
		}),
		--
		n(BONUS_OBJECTIVES, sharedData({
			lockCriteria = { 1, "lvl", 80 },
		},{
			q(81670, {	-- Shattered Silk
				coord = { 72.8, 55.0, AZJ_KAHET },
				groups = {
					objective(1, {	-- 0/100% Silkworkers slain
						providers = {
							{ "n", 221918 },	-- Rak-Ahat Splicer
							{ "n", 222043 },	-- Rak-Ahat Threadcounter
							{ "n", 221853 },	-- Rak-Ahat Websinger
							{ "n", 224567 },	-- Gaudy Web-Vandal
							{ "n", 225309 },	-- Rak-Ahat Silkrunner
							{ "n", 221939 },	-- Spinneret Silkbearer
							{ "n", 225594 },	-- Rak-Ahat Silkhauler
							{ "n", 221852 },	-- Spinneret Scuttler
							{ "n", 222117 },	-- Violet Alchemist
							{ "n", 229353 },	-- Disgruntled Dyefetcher
						},
					}),
				},
			}),
		})),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(AZJ_KAHET, {
			n(QUESTS, {
				q(79658),	-- [DNT] The Severed Threads Renown Unlock (spellID 448677)
				q(83488, {	-- Rak-Ush Stagshell World Quests Unlocked (spellID 456051)
					name = "Rak-Ush Stagshell World Quests Unlocked.",
				}),
				-- Pheromones (spellID 444927 - [DNT] Set Faction Reputation) - ?
				q(81628),	-- triggered during questID 79175 (I Think I'm a Drone Now) when apply Anub'azal's Pheromones
				q(81625),	-- triggered during questID 78226 (A Most Intriguing Invitation) when apply Azi-Kahet Pheromones
				q(81623),	-- triggered during questID 78228 (Into a Skittering City) when apply Azi-Kahet Pheromones
				q(84471),	-- triggered after turn in questID 84682 (Of Pacts and Patrons) (spellID 463432 - [DNT] Choice Complete Credit)
				q(84681, {	-- triggered after turn in questID 84682 (Of Pacts and Patrons) (spellID 463432 - [DNT] Choice Complete Credit)
					name = "'Of Pacts and Patrons' Completed Credit (Account-wide)",
					sourceQuest = 84682,	-- Of Pacts and Patrons
				}),
				q(84666),	-- triggered after turn in questID 84664 (Making the Underworld Go Round) (spellID 463299 - [DNT] Push Loot)
				q(86931, {	-- triggered after turn in of any of the pact weeklies?
					timeline = { ADDED_11_0_7 },
				}),
			}),
		}),
	}),
}));
