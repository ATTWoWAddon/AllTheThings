---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local POPS_UP_ON_FIRST_LOG_IN_CAN_BE_DESCRIPTION = createLocalizationString({
	readable = "Pops-up on first log-in. Can be accepted from Adventure Guide.",
	constant = "POPS_UP_ON_FIRST_LOG_IN_CAN_BE_DESCRIPTION",
	export = true,
	text = {
		en = "Pops-up on first log-in. Can be accepted from Adventure Guide.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "首次登录时弹出。也可从冒险指南中接受。",
		-- TODO: tw = "",
	},
});
local QUEST_BECOMES_AVAILABLE_AFTER_ACCEPTING_SAVING_THOSE_BOUND_DESCRIPTION = createLocalizationString({
	readable = "Quest becomes available after accepting 'Saving Those Bound' (92917).",
	constant = "QUEST_BECOMES_AVAILABLE_AFTER_ACCEPTING_SAVING_THOSE_BOUND_DESCRIPTION",
	export = true,
	text = {
		en = "Quest becomes available after accepting 'Saving Those Bound' (92917).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“拯救被束缚者”（92917）后任务解锁。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_UNDER_NEW_MANAGEMENT_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'Under New Management' (94524).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_UNDER_NEW_MANAGEMENT_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'Under New Management' (94524).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“新官上任”（94524）后可进行此对话。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_A_DARK_SHADOW_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'A Dark Shadow Looms' (94529).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_A_DARK_SHADOW_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'A Dark Shadow Looms' (94529).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“阴影笼罩”（94529）后可进行此对话。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_LIKE_MOTHER_LIKE_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after completing 'Like Mother, Like Son' (94531).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_LIKE_MOTHER_LIKE_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after completing 'Like Mother, Like Son' (94531).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成“有其母必有其子”（94531）后可进行此对话。",
		-- TODO: tw = "",
	},
});
local TO_BYPASS_THE_BARRIER_INTERACT_WITH_THE_OBJECTS_DESCRIPTION = createLocalizationString({
	readable = "To bypass the barrier, interact with the objects in the following order: Charm, Mortar...",
	constant = "TO_BYPASS_THE_BARRIER_INTERACT_WITH_THE_OBJECTS_DESCRIPTION",
	export = true,
	text = {
		en = "To bypass the barrier, interact with the objects in the following order:\n\nCharm, Mortar and Pestle, Urn, Bones.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要绕过屏障，请按以下顺序与物品互动：\n\n护符、研钵和研杵、骨灰瓮、骸骨。",
		-- TODO: tw = "",
	},
});
local IF_YOU_GET_THIS_PET_FROM_ANY_OTHER_DESCRIPTION = createLocalizationString({
	readable = "If you get this pet from any other offering, please let us know",
	constant = "IF_YOU_GET_THIS_PET_FROM_ANY_OTHER_DESCRIPTION",
	export = true,
	text = {
		en = "If you get this pet from any other offering, please let us know",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你从其他任何献礼中获得了这只宠物，请告诉我们",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_COILED_ISLE, {
	n(QUESTS, {
		header(HEADERS.Achievement, 62297, {	-- The Curse of Ula'tek (Main Campaign)
			-- Exo Note: AchCriteria, 62297.01, 'Legacy of the Amani' (First Chapter of 'The Coiled Isle' campaign) happens in Zul'Aman (almost) in its entirety and was made available (timegated) 3 weeks after the launch of 12.0.7
			-- Everything else related to 'The Coiled Isle' is 12.1.0. A personal decision has been made to separate the first chapter from everything else and place it in Zul'Aman.
			header(HEADERS.AchCriteria, 62297.02, {	-- An Island of Fangs
				q(98218, {	-- Return to Amani'Zar
					description = POPS_UP_ON_FIRST_LOG_IN_CAN_BE_DESCRIPTION,
					isBreadcrumb = true,
				}),
				q(92916, {	-- A Call for Aid
					sourceQuests = {
						98218,	-- Return to Amani'Zar
						93012,	-- Dead End
					},
					qg = 263331,	-- Lady Liadrin
					coord = { 43.7, 68.3, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(92917, {	-- Saving Those Bound
					sourceQuest = 92916,	-- A Call for Aid
					qg = 253476,	-- Lady Liadrin
					coord = { 37.0, 23.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/3 Ensnared Villager slain
							provider = { "n", 261201 },	-- Ensnared Villager
							coord = { 37.6, 23.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Dak'zor rescued
							provider = { "n", 262015 },	-- Dak'zor
							coord = { 38.0, 25.8, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(92919, {	-- All Bark, All Bite
					description = QUEST_BECOMES_AVAILABLE_AFTER_ACCEPTING_SAVING_THOSE_BOUND_DESCRIPTION,
					sourceQuest = 92916,	-- A Call for Aid
					qg = 253493,	-- Orweyna
					coord = { 37.0, 23.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/16 Invaders slain
							providers = {
								{ "n", 253889 },	-- Hissing Cobra
								{ "n", 259063 },	-- Winged Skyfang
								{ "n", 259886 },	-- Marauding Preystalker
								{ "n", 261187 },	-- Binding Hexspitter
								{ "n", 261309 },	-- Fanged Abductor
								{ "n", 261574 },	-- Fanged Abductor
								{ "n", 263642 },	-- Binding Hexspitter
								{ "n", 253890 },	-- Hooded Amberfang
								{ "n", 259089 },	-- Marauding Pitfighter
								{ "n", 261177 },	-- Swarming Chestbiter
								{ "n", 261193 },	-- Venomous Abductor
								{ "n", 261324 },	-- Binding Hexspitter
							},
						}),
					},
				}),
				q(93265, {	-- Severing the Serpent's Head
					sourceQuests = {
						92917,	-- Saving Those Bound
						92919,	-- All Bark, All Bite
					},
					qg = 255269,	-- Zul'jarra
					coord = { 37.5, 23.9, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Nutek the Abductor slain
							provider = { "n", 256465 },	-- Nutek the Abductor <Mother's Chosen>
							coord = { 38.5, 22.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(278882),	-- Ophidian General's Barbute
						i(278881),	-- Ophidian General's Crown
						i(278883),	-- Ophidian General's Headgear
						i(278884),	-- Ophidian General's Warbonnet
					},
				}),
				q(92921, {	-- To the Skybridge
					sourceQuest = 93265,	-- Severing the Serpent's Head
					qg = 255282,	-- Zul'jarra
					coord = { 37.4, 23.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(93266, {	-- Drumming Up the Troops
					sourceQuest = 92921,	-- To the Skybridge
					qg = 257078,	-- Zul'jarra
					coord = { 44.1, 54.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/5 Drums sounded
							provider = { "o", 617994 },	-- Amani War Drum
							coord = { 44.8, 54.8, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93263, {	-- It Just Had to Be...
					sourceQuest = 92921,	-- To the Skybridge
					qg = 255758,	-- Orweyna
					coord = { 44.1, 54.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/12 Snakes slain
							providers = {
								{ "n", 253884 },	-- Winged Skyfang
								{ "n", 256207 },	-- Screeching Skyfiend
								{ "n", 259768 },	-- Coiling Serpent
								{ "n", 261694 },	-- Coiling Skyfang
								{ "n", 253885 },	-- Coiling Skyfang
								{ "n", 256213 },	-- Coiling Skyfang
								{ "n", 259952 },	-- Coiling Skyfang
								{ "n", 259767 },	-- Shrieking Skyfiend
								{ "n", 261693 },	-- Coiling Windlash
							},
						}),
					},
				}),
				q(92920, {	-- Down with the Skies
					-- Turning in this quest unlocks literally everything on The Coiled Isle (Renown, FPs, Vendors, Treasures)
					sourceQuests = {
						93266,	-- Drumming Up the Troops
						93263,	-- It Just Had to Be...
					},
					qg = 258992,	-- Zul'jarra
					coord = { 50.2, 54.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(278893),	-- Faithleaper's Greaves
						i(278894),	-- Faithleaper's Sabatons
						i(278896),	-- Faithleaper's Slippers
						i(278895),	-- Faithleaper's Treads
					},
				}),
				q(92924, {	-- What Lies Beyond the Fog
					sourceQuest = 92920,	-- Down with the Skies
					qg = 255327,	-- Zul'jarra
					coord = { 51.1, 54.5, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(95804, {	-- The Children of Ula'tek
					sourceQuest = 92924,	-- What Lies Beyond the Fog
					qg = 253528,	-- Zul'jarra
					coord = { 57.8, 47.3, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(93019, {	-- Situation Normal, All Snaked Up
					sourceQuest = 95804,	-- The Children of Ula'tek
					qg = 253528,	-- Zul'jarra
					coord = { 57.8, 47.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/100% Children of Ula'tek slain
							providers = {
								{ "n", 253697 },	-- Ravenous Cobraling
								{ "n", 253680 },	-- Vilescar Lurker
								{ "n", 261449 },	-- Vilescar Lurker
								{ "n", 253695 },	-- Screaming Skyfang
								{ "n", 253696 },	-- Progeniss Serpent
								{ "n", 253712 },	-- Vilescar Acolyte
								{ "n", 261411 },	-- Vilescar Acolyte
								{ "n", 253715 },	-- Vilescar Striker
								{ "n", 253716 },	-- Vilescar Brawler
								{ "n", 261373 },	-- Vilescar Brawler
								{ "n", 253764 },	-- Vilescar Skyfiend
								{ "n", 253765 },	-- Brood Watcher
							},
						}),
						o(628447, {	-- Jan'alai's Breath
							i(268113),	-- Jan'alai's Breath
						}),
						o(628446, {	-- Jan'alai's Cinder
							i(267376),	-- Jan'alai's Cinder
						}),
						--
						i(278897),	-- Fangsmasher Crushers
						i(278898),	-- Fangsmasher Gauntlets
						i(278900),	-- Fangsmasher Grips
						i(278899),	-- Fangsmasher Handwraps
					},
				}),
				q(95564, {	-- The Serpent's Tail
					sourceQuest = 95804,	-- The Children of Ula'tek
					qg = 259218,	-- Tak'lejo
					coord = { 57.9, 47.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Banner planted
							provider = { "o", 642439 },	-- Amani Banner
							coord = { 55.8, 44.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Barricade destroyed
							provider = { "o", 642041 },	-- Ghastly Barricade
							coord = { 52.3, 38.7, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Pillar of Ruin destroyed
							provider = { "o", 642043 },	-- Pillar of Ruin
							coord = { 53.1, 36.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/1 Depraved Effigy destroyed
							provider = { "o", 642044 },	-- Depraved Effigy
							coord = { 51.1, 33.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(5, {	-- 0/1 Caustic Abductor slain
							provider = { "n", 261789 },	-- Caustic Abductor
							coord = { 51.4, 31.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(271851),	-- Oozing Vilescar Barricade (DECOR!)
					},
				}),
				q(93018, {	-- Them That Were Lost
					sourceQuests = {
						93019,	-- Situation Normal, All Snaked Up
						95564,	-- The Serpent's Tail
					},
					qg = 253528,	-- Zul'jarra
					coord = { 47.0, 31.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/12 Amani released
							providers = {
								{ "n", 259383 },	-- Dak'zor
								{ "n", 259415 },	-- Ukozi
								{ "n", 259769 },	-- Ka'vez
								{ "n", 253839 },	-- Old Tolfa
								{ "n", 259389 },	-- Noot
								{ "n", 259763 },	-- Van'zuk
								{ "n", 259784 },	-- Nalago
								{ "n", 259164 },	-- Shala'ze
								{ "n", 259412 },	-- Tanna
								{ "n", 259764 },	-- Jama'jo Longtoe
							},
						}),
					},
				}),
				q(93022, {	-- Fire, the Only Way to Be Sure
					sourceQuests = {
						93019,	-- Situation Normal, All Snaked Up
						95564,	-- The Serpent's Tail
					},
					qg = 259218,	-- Tak'lejo
					coord = { 47.0, 31.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/4 Spiteful Broodsister slain
							provider = { "n", 256291 },	-- Spiteful Broodsister
							coord = { 46.8, 30.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/100% Clear the Blistering Terrace
							providers = {
								{ "n", 259601 },	-- Egg of Ula'tek
								{ "n", 253765 },	-- Brood Watcher
							},
							coords = {
								{ 46.8, 30.6, MAP.MIDNIGHT.THE_COILED_ISLE },
								{ 51.0, 33.9, MAP.MIDNIGHT.THE_COILED_ISLE },
							},
						}),
						i(280377),	-- Breath of Jan'alai
					},
				}),
				q(93023, {	-- Death of Furies
					sourceQuests = {
						93018,	-- Them That Were Lost
						93022,	-- Fire, the Only Way to Be Sure
					},
					qg = 253528,	-- Zul'jarra
					coord = { 45.9, 29.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						i(279196),	-- Chain of Vengeance
						i(279195),	-- Choker of Anger
						i(279194),	-- Collar of Jealousy
					},
				}),
				q(93024, {	-- Come With Me
					sourceQuest = 93023,	-- Death of Furies
					qg = 253528,	-- Zul'jarra
					coord = { 44.8, 27.9, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Speak with Zul'jarra
							provider = { "n", 253528 },	-- Zul'jarra
							coord = { 44.8, 27.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 62297.03, {	-- Ghosts of the Past
				q(93454, {	-- Words to Hear
					sourceQuest = 93024,	-- Come With Me
					qg = 258859,	-- Zul'jarra
					coord = { 58.4, 46.1, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(92925, {	-- The Glint of History
					sourceQuest = 93454,	-- Words to Hear
					qg = 253514,	-- Orweyna
					coord = { 58.4, 45.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(2, {	-- 0/1 Witness the Worldsoul Memory
							provider = { "n", 254257 },	-- Worldsoul Memory
							coord = { 47.4, 73.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(92927, {	-- Echoed Steps
					sourceQuest = 92925,	-- The Glint of History
					qg = 253514,	-- Orweyna
					coord = { 47.5, 73.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(2, {	-- 0/1 Memory Two Interact
							provider = { "n", 255284 },	-- Worldsoul Memory
							coord = { 46.8, 73.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Memory Three Interact
							provider = { "n", 255378 },	-- Worldsoul Memory
							coord = { 46.4, 74.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/1 Memory of Empire witnessed
							provider = { "n", 254389 },	-- Memory of Empire
							coord = { 46.8, 73.5, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(6, {	-- 0/1 Memory of Erasure witnessed
							provider = { "n", 255390 },	-- Worldsoul Memory
							coord = { 45.8, 75.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(278907),	-- Tomb-Sealed Cinch
						i(278905),	-- Tomb-Sealed Clasp
						i(278906),	-- Tomb-Sealed Girdle
						i(278908),	-- Tomb-Sealed Sash
					},
				}),
				q(92928, {	-- What Was Buried
					sourceQuest = 92927,	-- Echoed Steps
					qgs = {
						253514,	-- Orweyna
						255270,	-- Orweyna (mobileNPC)
					},
					coord = { 69.9, 13.6, 2639 },	-- Crypt of the Denied
					groups = {
						objective(1, {	-- 0/1 Torture chamber investigated
							provider = { "o", 679038 },	-- Mural
						}),
						objective(2, {	-- 0/1 Forgotten chamber investigated
							provider = { "o", 679039 },	-- Mural
						}),
						objective(3, {	-- 0/1 Necrotic chamber investigated
							provider = { "o", 614413 },	-- Forgotten Urn
						}),
					},
				}),
				q(92929, {	-- Lurking in the Dark
					sourceQuest = 92927,	-- Echoed Steps
					qgs = {
						253514,	-- Orweyna
						255270,	-- Orweyna (mobileNPC)
					},
					coord = { 69.9, 13.6, 2639 },	-- Crypt of the Denied
					groups = {
						objective(1, {	-- 0/100% Undead put to rest
							providers = {
								{ "n", 253481 },	-- Tortured Risen
								{ "n", 253522 },	-- Entombed Summoner
								{ "n", 254758 },	-- Crypt Spider
								{ "o", 588904 },	-- Haunted Sarcophagus
							},
							coords = {
								{ 44.8, 77.4, MAP.MIDNIGHT.THE_COILED_ISLE },
								{ 44.8, 77.5, MAP.MIDNIGHT.THE_COILED_ISLE },
								{ 44.1, 77.4, MAP.MIDNIGHT.THE_COILED_ISLE },
							},
						}),
						i(278878),	-- Crypt Cleanser Chestguard
						i(278877),	-- Crypt Cleanser Cuirass
						i(278879),	-- Crypt Cleanser Harness
						i(278880),	-- Crypt Cleanser Raiment
					},
				}),
				q(92930, {	-- Written by the Victors
					sourceQuests = {
						92928,	-- What Was Buried
						92929,	-- Lurking in the Dark
					},
					qg = 255270,	-- Orweyna (mobileNPC)
					coord = { 45.3, 45.2, 2639 },	-- Crypt of the Denied, Coordinate depend on where you turned in your previous quests
					groups = {
						objective(1, {	-- 0/1 Yan'ti the Bold slain
							provider = { "n", 253480 },	-- Yan'ti the Bold <The Last Watcher>
							coord = { 44.0, 78.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Final mural inspected
							provider = { "o", 679040 },	-- Mural
						}),
						i(279452),	-- "Summoning of Ula'tek" Mural (DECOR!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 62297.04, {	-- Original Sin
				q(92931, {	-- Delay the Venom
					sourceQuest = 92930,	-- Written by the Victors
					qg = 253827,	-- Lady Liadrin
					coord = { 57.5, 49.1, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(7, {	-- 0/1 Fire-Blessed Poultice
							provider = { "i", 267269 },	-- Fire-Blessed Poultice
						}),
					},
				}),
				------ Stay awhile and listen ------
				--hqt(??, {	-- Stay awhile and listen: Liadrin and Zul'Jarra
				--	name = "Stay awhile and listen: Liadrin and Zul'Jarra",
				--	description = "Dialogue becomes available during 'Delay the Venom' (92931), after attempting to cure Zul'Jarra.",
				--	sourceQuest = 92930,	-- Written by the Victors
				--	qg = 253827,	-- Lady Liadrin
				--	coord = { 57.5, 49.1, MAP.MIDNIGHT.THE_COILED_ISLE },
				--}),
				--
				q(92932, {	-- Clear the Swamp
					sourceQuest = 92931,	-- Delay the Venom
					qg = 253514,	-- Orweyna
					coord = { 64.0, 56.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						i(278901),	-- Swampdredger Greaves
						i(278903),	-- Swampdredger Leggings
						i(278902),	-- Swampdredger Legguards
						i(278904),	-- Swampdredger Trousers
					},
				}),
				q(92933, {	-- Haunted Shore
					sourceQuest = 92931,	-- Delay the Venom
					qg = 253829,	-- Dak'zor
					coord = { 64.0, 56.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 First Mate Nema aided
							provider = { "n", 256074 },	-- First Mate Nema
							coord = { 64.6, 59.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/6 Lost Tortollan freed
							provider = { "n", 253498 },	-- Lost Tortollan
							coord = { 65.4, 60.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(279285),	-- Lost Tortollan Scroll (DECOR!)
					},
				}),
				q(92938, {	-- Site of Terror
					sourceQuests = {
						92932,	-- Clear the Swamp
						92933,	-- Haunted Shore
					},
					qg = 253514,	-- Orweyna
					coord = { 67.5, 62.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Shattered Mound investigated
							provider = { "o", 586570 },	-- Shattered Mound
							coord = { 67.3, 66.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Defiled Shrine investigated
							provider = { "o", 586572 },	-- Defiled Shrine
							coord = { 71.2, 64.7, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Profaned Remains investigated
							provider = { "o", 584805 },	-- Profaned Remains
							coord = { 70.5, 62.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/1 Forgotten Altar investigated
							provider = { "o", 655349 },	-- Forgotten Altar
							coord = { 70.3, 65.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(93063, {	-- Broken Spears
					sourceQuests = {
						92932,	-- Clear the Swamp
						92933,	-- Haunted Shore
					},
					qg = 253829,	-- Dak'zor
					coord = { 67.5, 62.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/12 Ancient Amani Weapon
							provider = { "i", 260314 },	-- Ancient Amani Weapon
							crs = {
								253485,	-- Fallen Hunter
								253486,	-- Fallen Protector
								253501,	-- Tortured Defender
								254763,	-- Risen Tormentor
								256631,	-- Big Mon
							},
						}),
						i(279236),	-- Ancient Amani Athame
						i(279238),	-- Ancient Amani Battleaxe
						i(279234),	-- Ancient Amani Dagger
						i(279237),	-- Ancient Amani Greataxe
						i(279235),	-- Ancient Amani Handaxe
						i(279232),	-- Ancient Amani Longbow
						i(279231),	-- Ancient Amani Spear
						i(279233),	-- Ancient Amani Spellblade
					},
				}),
				q(93064, {	-- Awe of She
					sourceQuests = {
						92938,	-- Site of Terror
						93063,	-- Broken Spears
					},
					qg = 253514,	-- Orweyna
					coord = { 70.3, 65.8, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(92935, {	-- Pushed to the Brink
					sourceQuest = 93064,	-- Awe of She
					qg = 253557,	-- Strongblood Jak'mo
					coord = { 69.2, 64.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/100% Aqir slain
							providers = {
								{ "n", 253505 },	-- N'raqi Commander
								{ "n", 253504 },	-- Aqir Destroyer
								{ "n", 253503 },	-- Winged Ruin
								{ "n", 253502 },	-- Aqir Shadowcaster
							},
							coords = {
								{ 68.6, 65.4, MAP.MIDNIGHT.THE_COILED_ISLE },
								{ 68.8, 63.6, MAP.MIDNIGHT.THE_COILED_ISLE },
								{ 69.0, 62.0, MAP.MIDNIGHT.THE_COILED_ISLE },
								{ 69.1, 62.9, MAP.MIDNIGHT.THE_COILED_ISLE },
							},
						}),
					},
				}),
				q(92934, {	-- Fuel the Calling
					sourceQuest = 93064,	-- Awe of She
					qg = 254020,	-- Summoner Jawae
					coord = { 69.3, 64.1, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/12 Injured Hunter sacrificed
							provider = { "n", 255799 },	-- Injured Hunter <Amani Warband>
							coord = { 68.6, 62.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Zuyna the Rival slain
							provider = { "n", 256415 },	-- Zuyna the Rival <Amani Warband>
							coord = { 70.4, 62.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(5, {	-- 0/1 Ritual Dagger
							provider = { "i", 260587 },	-- Ritual Dagger
						}),
					},
				}),
				q(92936, {	-- The Summoning of Ula'tek
					sourceQuests = {
						92935,	-- Pushed to the Brink
						92934,	-- Fuel the Calling
					},
					qg = 253557,	-- Strongblood Jak'mo
					coord = { 69.2, 64.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						i(278888),	-- Amice of the Sacrificer
						i(278887),	-- Mantle of the Sacrificer
						i(278886),	-- Pauldrons of the Sacrificer
						i(278885),	-- Spaulders of the Sacrificer
					},
				}),
				q(92937, {	-- Awakened Evil
					sourceQuest = 92936,	-- The Summoning of Ula'tek
					qg = 253829,	-- Dak'zor
					coord = { 70.3, 65.7, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(2, {	-- 0/1 Orweyna freed
							provider = { "n", 253536 },	-- Orweyna
							coord = { 69.0, 64.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Learn about the priestess from Orweyna
							provider = { "n", 253514 },	-- Orweyna
							coord = { 57.4, 49.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(279283),	-- Exorcised Battleaxe
						i(279245),	-- Exorcised Dagger
						i(279244),	-- Exorcised Focus
						i(279280),	-- Exorcised Greataxe
						i(279281),	-- Exorcised Handaxe
						i(279243),	-- Exorcised Shield
						i(279282),	-- Exorcised Spellblade
					},
				}),
			}),
			header(HEADERS.AchCriteria, 62297.05, {	-- The Battle for Atal'Utek
				q(93417, {	-- The Vaults of Atal'Utek: Altar of Fangs
					sourceQuest = 92937,	-- Awakened Evil
					qg = 253827,	-- Lady Liadrin
					coord = { 57.5, 49.1, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(3, {	-- 0/1 Clear Altar of Fangs and confront Zul'jan
							provider = { "n", 259447 },	-- Zul'jan
						}),
						i(273787),	-- Aged Interwoven Scaleplate
						i(273789),	-- Chestguard of Corroded Scales
						i(273785),	-- Primordial Robe of Rites
						i(273791),	-- Spare Speaker's Hood
						i(273781),	-- Strand of Warding Fangs
					},
				}),
				q(93419, {	-- Nature of Her Wounds
					sourceQuest = 93417,	-- The Vaults of Atal'Utek: Altar of Fangs
					qg = 259226,	-- Lady Liadrin
					coord = { 57.3, 48.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					-- Unlocks World Quests
				}),
				q(93418, {	-- The Venomous Abyss
					sourceQuest = 93419,	-- Nature of Her Wounds
					qg = 259319,	-- Zul'jarra
					coord = { 57.3, 48.7, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						i(279508),	-- "The Hunger Awakens" Mural (DECOR!)
						i(279009),	-- Gore Rattler Coil
						i(279010),	-- Ula'tek's Bind
					},
				}),
				q(93420, {	-- Lor'themar's Judgement
					sourceQuest = 93418,	-- The Venomous Abyss
					qg = 259417,	-- Lady Liadrin
					coord = { 21.7, 64.9, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Return to Lor'themar in Silvermoon City
							provider = { "n", 235787 },	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
							coord = { 45.4, 70.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(2, {	-- 0/1 Lor'themar Theron slain
							provider = { "n", 240266 },	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
							coord = { 45.8, 70.2, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						i(279292),	-- Zul'Aman Pine Tree (DECOR!)
					},
				}),
				------ Stay awhile and listen ------
				--hqt(??, {	-- Stay awhile and listen: Zul'Jarra and Lady Liadrin
				--	name = "Stay awhile and listen: Zul'Jarra and Lady Liadrin",
				--	description = "Dialogue becomes available after accepting 'Lor'themar's Judgement' (93420).",
				--	sourceQuest = 93418,	-- The Venomous Abyss
				--	qg = 259416,	-- Zul'Jarra
				--	coord = { 21.7, 64.9, MAP.MIDNIGHT.THE_COILED_ISLE },
				--}),
				--
			}),
			header(HEADERS.AchCriteria, 62297.06, {	-- The Call of the Void
				q(95973, {	-- Echoes of the Darkwell
					--sourceQuest = 93420,	-- Lor'themar's Judgement
					qg = 235787,	-- Lor'themar Theron
					coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				q(94519, {	-- What Hope in the Light?
					sourceQuest = 95973,	-- Echoes of the Darkwell
					qg = 258019,	-- Magister Umbric
					coord = { 46.2, 47.2, MAP.MIDNIGHT.SILVERMOON_CITY },
					maps = { MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					groups = {
						objective(1, {	-- 0/1 Speak to Magister Umbric at the Dawnwell
							provider = { "n", 262269 },	-- Magister Umbric
							coord = { 52.2, 48.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						}),
					},
				}),
				q(94520, {	-- Resurgence in Deatholme
					sourceQuest = 94519,	-- What Hope in the Light?
					qg = 262269,	-- Magister Umbric
					coord = { 52.3, 48.7, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					maps = { MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
				q(94521, {	-- The Direct Method
					sourceQuest = 94520,	-- Resurgence in Deatholme
					qg = 258022,	-- Arator
					coord = { 43.8, 82.4, MAP.MIDNIGHT.EVERSONG_WOODS },
					qis = {
						270266,	-- Fragmented Void (QI!)
						266894,	-- Twilight Journal (QI!)
						266896,	-- Twilight Letter (QI!)
						270267,	-- Twilight Missive (QI!)
					},
					groups = {
						objective(1, {	-- 0/10 Twilight Clues
							provider = { "i", 266893 },	-- Twilight Clues
						}),
					},
				}),
				q(94522, {	-- They Always Write It Down
					sourceQuest = 94520,	-- Resurgence in Deatholme
					qg = 258021,	-- Magister Umbric
					coord = { 43.7, 82.4, MAP.MIDNIGHT.EVERSONG_WOODS },
					groups = {
						objective(1, {	-- 0/1 Pilfered Amani Tablet found
							provider = { "o", 619613 },	-- Pilfered Amani Tablet
							coord = { 43.4, 84.6, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						objective(2, {	-- 0/1 Loa-Speaker's Mask found
							provider = { "o", 625400 },	-- Loa-Speaker's Mask
							coord = { 41.5, 86.2, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						objective(4, {	-- 0/1 Damaged Amani Tablet found
							provider = { "o", 625401 },	-- Damaged Amani Tablet
							coord = { 41.7, 88.1, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						objective(6, {	-- 0/1 Amani Chisel found
							provider = { "o", 625402 },	-- Amani Chisel
							coord = { 45.0, 87.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
					},
				}),
				q(94523, {	-- My Poor Beautiful Self
					sourceQuest = 94520,	-- Resurgence in Deatholme
					qg = 258024,	-- Pathetic Voidling
					coord = { 43.0, 85.0, MAP.MIDNIGHT.EVERSONG_WOODS },
					groups = {
						objective(1, {	-- 0/1 Aspirant Commander Glaivh slain
							provider = { "n", 258025 },	-- Aspirant Commander Glaivh <Lazaar's Second-in-Command>
							coord = { 44.0, 88.6, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
					},
				}),
				q(94524, {	-- Under New Management
					sourceQuests = {
						94521,	-- The Direct Method
						94522,	-- They Always Write It Down
						94523,	-- My Poor Beautiful Self
					},
					qg = 258029,	-- Arator
					coord = { 42.9, 85.0, MAP.MIDNIGHT.EVERSONG_WOODS },
					groups = {
						objective(2, {	-- 0/1 Aspirant Commander Mynra slain
							provider = { "n", 258089 },	-- Aspirant Commander Mynra
							coord = { 43.0, 87.5, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						objective(3, {	-- 0/1 Aspirant Commander Tai'ko slain
							provider = { "n", 258094 },	-- Aspirant Commander Tai'ko
							coord = { 43.1, 86.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						objective(4, {	-- 0/1 Aspirant Commander Thornheel slain
							provider = { "n", 258093 },	-- Aspirant Commander Thornheel
							coord = { 41.8, 86.2, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
					},
				}),
				------ Stay awhile and listen ------
				hqt(95960, {	-- Stay awhile and listen: Arator
					name = "Stay awhile and listen: Arator",
					description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_UNDER_NEW_MANAGEMENT_DESCRIPTION,
					sourceQuests = {
						94521,	-- The Direct Method
						94522,	-- They Always Write It Down
						94523,	-- My Poor Beautiful Self
					},
					qg = 258029,	-- Arator
					coord = { 42.9, 85.0, MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
				--
				q(94525, {	-- A Comeback Story
					sourceQuests = {
						94521,	-- The Direct Method
						94522,	-- They Always Write It Down
						94523,	-- My Poor Beautiful Self
					},
					qg = 258024,	-- Pathetic Voidling
					coord = { 43.0, 85.0, MAP.MIDNIGHT.EVERSONG_WOODS },
					groups = {
						objective(6, {	-- 0/1 Arator found
							provider = { "n", 258096 },	-- Arator
							coord = { 42.6, 88.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
					},
				}),
				q(94526, {	-- Verifiably Untrustworthy
					sourceQuests = {
						94524,	-- Under New Management
						94525,	-- A Comeback Story
					},
					qg = 258095,	-- Magister Umbric
					coord = { 42.7, 88.5, MAP.MIDNIGHT.EVERSONG_WOODS },
					groups = {
						objective(2, {	-- 0/1 Lord Antenorian defeated
							provider = { "n", 258097 },	-- Lord Antenorian
							coord = { 42.6, 88.8, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
					},
				}),
				q(94527, {	-- Null Space
					sourceQuest = 94526,	-- Verifiably Untrustworthy
					qg = 259707,	-- Magister Umbric
					coord = { 42.5, 89.2, MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
				q(94528, {	-- Carving Out Room
					sourceQuest = 94527,	-- Null Space
					qg = 263465,	-- Arator
					coord = { 38.8, 74.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/12 Twilight's Blade slain
							providers = {
								{ "n", 249048 },	-- Mordrag the Tainted <Voice of Twilight>
								{ "n", 251151 },	-- Twilight Zealot
								{ "n", 251153 },	-- Twilight Voidtongue
								{ "n", 251156 },	-- Twilight Bonecrusher
								{ "n", 251150 },	-- Twilight Mindshaper
								{ "n", 251152 },	-- Twilight Soulbinder
								{ "n", 251154 },	-- Twilight Dreadblade
								{ "n", 251159 },	-- Shadowstalker
							},
						}),
					},
				}),
				q(94529, {	-- A Dark Shadow Looms
					sourceQuest = 94527,	-- Null Space
					qg = 258151,	-- Magister Umbric
					coord = { 38.9, 74.0, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(2, {	-- 0/3 Twilight Correspondence found
							providers = {
								{ "n", 258153 },	-- Twilight Correspondence
								{ "n", 259880 },	-- Twilight Correspondence
								{ "n", 259881 },	-- Twilight Correspondence
								{ "n", 259882 },	-- Twilight Correspondence
							},
						}),
					},
				}),
				------ Stay awhile and listen ------
				hqt(95959, {	-- Stay awhile and listen: Arator
					name = "Stay awhile and listen: Arator",
					description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_A_DARK_SHADOW_DESCRIPTION,
					sourceQuest = 94527,	-- Null Space
					qg = 263465,	-- Arator
					coord = { 38.8, 74.1, MAP.MIDNIGHT.ZULAMAN },
				}),
				--
				q(94530, {	-- The Call of the Void
					sourceQuests = {
						94528,	-- Carving Out Room
						94529,	-- A Dark Shadow Looms
					},
					qg = 258151,	-- Magister Umbric
					coord = { 38.9, 74.0, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(3, {	-- 0/1 Lord Antenorian defeated
							providers = {
								{ "n", 258210 },	-- Lord Antenorian
								{ "n", 259933 },	-- Lord Antenorian
							},
							coord = { 38.0, 73.2, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(94531, {	-- Like Mother, Like Son
					sourceQuest = 94530,	-- The Call of the Void
					qg = 258150,	-- Arator
					coord = { 38.8, 74.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(271970),	-- Dawn's Radiance (COSMETIC!)
						i(278691),	-- Twilight Brazier (DECOR!)
					},
				}),
				------ Stay awhile and listen ------
				hqt(95958, {	-- Stay awhile and listen: Magister Umbric
					name = "Stay awhile and listen: Magister Umbric",
					description = DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_LIKE_MOTHER_LIKE_DESCRIPTION,
					sourceQuest = 94531,	-- Like Mother, Like Son
					qg = 258538,	-- Magister Umbric
					coord = { 45.3, 70.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				--
			}),
		}),
		header(HEADERS.Achievement, 63641, {	-- Snake Charmed, I'm Sure (Sojourner)
			header(HEADERS.AchCriteria, 63641.01, {	-- Strange Friends in Odd Places
				q(93387, {	-- Dealing with Pests
					sourceQuest = 92920,	-- Down with the Skies
					qg = 263327,	-- Ofi the Sly (mobileNPC)
					coord = { 61.1, 32.9, MAP.MIDNIGHT.THE_COILED_ISLE },	-- Moves around the camp
					groups = {
						objective(1, {	-- 0/1 Jelvik confronted
							provider = { "n", 260710 },	-- Jelvik
							coord = { 61.0, 32.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(93388, {	-- Unusual Alchemy
					sourceQuest = 93387,	-- Dealing with Pests
					qg = 263327,	-- Ofi the Sly (mobileNPC)
					coord = { 61.1, 32.9, MAP.MIDNIGHT.THE_COILED_ISLE },	-- Moves around the camp
					groups = {
						objective(1, {	-- 0/1 Speak with Maka the Trawler
							provider = { "n", 254635 },	-- Maka the Trawler
							coord = { 64.0, 45.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Pile of Fish Guts
							providers = {
								{ "i", 258168 },	-- Pile of Fish Guts
								{ "o", 631027 },	-- Bowl of Innards
							},
							coord = { 64.1, 45.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Tarnished Pearl
							providers = {
								{ "i", 258044 },	-- Tarnished Pearl
								{ "o", 612012 },	-- Tarnished Pearl
							},
							coord = { 69.0, 32.5, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/5 Undamaged Serpent Scale
							provider = { "i", 268584 },	-- Undamaged Serpent Scale
							crs = {
								254153,	-- Vilescar Acolyte
								254154,	-- Vilescar Oracle
								254155,	-- Vilescar Slasher
								254290,	-- Vilescar Serpent-Seer
								254293,	-- Vilescar Stalker
								254351,	-- Vilescar Harrier
								254601,	-- Vilescar Spitespitter
							},
						}),
					},
				}),
				q(93389, {	-- Rocksblood
					sourceQuest = 93387,	-- Dealing with Pests
					qg = 260710,	-- Jelvik (mobileNPC)
					coord = { 61.1, 32.9, MAP.MIDNIGHT.THE_COILED_ISLE },	-- Follows Ofi around
					groups = {
						objective(4, {	-- 0/1 Scroll of Seeking
							provider = { "i", 268823 },	-- Scroll of Seeking
						}),
					},
				}),
				q(93390, {	-- Acceptable Apprentice
					sourceQuests = {
						93388,	-- Unusual Alchemy
						93389,	-- Rocksblood
					},
					qg = 260226,	-- Ofi the Sly (mobileNPC)
					coord = { 60.4, 33.1, MAP.MIDNIGHT.THE_COILED_ISLE },	-- Moves around the Alchemist Table, Cauldron and Workstation
					groups = {
						objective(3, {	-- 0/1 Pungent Concoction
							provider = { "i", 268959 },	-- Pungent Concoction
						}),
					},
				}),
				q(93391, {	-- Make it Stinky
					sourceQuest = 93390,	-- Acceptable Apprentice
					qg = 260226,	-- Ofi the Sly (mobileNPC)
					coord = { 60.4, 33.1, MAP.MIDNIGHT.THE_COILED_ISLE },	-- Moves around the Alchemist Table, Cauldron and Workstation
					qi = 268950,	-- Murloc Deterrent (PQI!)
					groups = {
						objective(1, {	-- 0/1 First Murloc Deterrent placed
							provider = { "n", 260767 },	-- Murloc Deterrent
						}),
						objective(2, {	-- 0/1 Second Murloc Deterrent placed
							provider = { "n", 260768 },	-- Murloc Deterrent
						}),
						objective(3, {	-- 0/1 Third Murloc Deterrent placed
							provider = { "n", 260769 },	-- Murloc Deterrent
						}),
					},
				}),
				q(93392, {	-- Recovering Memories
					sourceQuest = 93391,	-- Make it Stinky
					qg = 254605,	-- Jelvik
					coord = { 60.9, 32.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Lonely Beast defeated
							provider = { "n", 254641 },	-- Lonely Beast
							coord = { 65.0, 16.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(93393, {	-- A Little Kindness
					sourceQuest = 93392,	-- Recovering Memories
					qg = 254605,	-- Jelvik
					coord = { 60.9, 32.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(2, {	-- 0/1 Purified Egg
							providers = {
								{ "i", 268961 },	-- Purified Egg
								{ "o", 633653 },	-- Purified Egg
							},
							coord = { 61.1, 32.1, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Purified Egg placed
							provider = { "n", 260789 },	-- Purified Egg
						}),
						--
						i(268644),	-- Zan (PET!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.02, {	-- Tokka's Crew
				q(96110, {	-- Venom Fishing: Proof is in the Ooze
					sourceQuest = 92936,	-- The Summoning of Ula'tek
					qg = 258755,	-- Captain Tokka
					coord = { 57.2, 48.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					qi = 274076,	-- Venom-Cursed Killifish (QI!)
				}),
				q(98343, {	-- Venom Fishing: My Second-Best
					sourceQuest = 96110,	-- Venom Fishing: Proof is in the Ooze
					qg = 258755,	-- Captain Tokka
					coord = { 57.2, 48.6, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(98414, {	-- A Request from the Captain
					sourceQuest = 98343,	-- Venom Fishing: My Second-Best
					qg = 257598,	-- Second Mate Sluggs
					coord = { 51.6, 49.8, MAP.MIDNIGHT.THE_COILED_ISLE },
					isBreadcrumb = true,
				}),
				q(96111, {	-- Venom Fishing: Shell of Yourself
					sourceQuests = {
						98414,	-- A Request from the Captain
						98343,	-- Venom Fishing: My Second-Best
					},
					qg = 258755,	-- Captain Tokka
					coord = { 57.2, 48.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/8 Wood Debris
							providers = {
								{ "i", 274033 },	-- Wood Debris
								{ "o", 649481 },	-- Wood Debris
							},
						}),
						objective(2, {	-- 0/1 Wood Debris Pile created
							provider = { "o", 659962 },	-- Wood Debris Pile
							coord = { 54.8, 78.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/1 Birdie's Bombardment Pack
							provider = { "i", 274083 },	-- Birdie's Bombardment Pack
							coord = { 54.4, 78.8, MAP.MIDNIGHT.THE_COILED_ISLE },
							cr = 263682,	-- Master Grenadier Birdie
						}),
					},
				}),
				q(98415, {	-- A Favor to the Captain
					sourceQuest = 96111,	-- Venom Fishing: Shell of Yourself
					qg = 257598,	-- Second Mate Sluggs
					coord = { 51.6, 49.8, MAP.MIDNIGHT.THE_COILED_ISLE },
					minReputation = { FACTION_CAPTAIN_TOKKA, 3 },
					isBreadcrumb = true,
				}),
				q(96112, {	-- Venom Fishing: Maddening Concoction
					sourceQuests = {
						98415,-- A Favor to the Captain
						96111,	-- Venom Fishing: Shell of Yourself
					},
					qg = 258755,	-- Captain Tokka
					coord = { 57.2, 48.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					minReputation = { FACTION_CAPTAIN_TOKKA, 3 },
					groups = {
						objective(1, {	-- 0/1 Tough Crab Meat
							provider = { "i", 274091 },	-- Tough Crab Meat
							coord = { 59.4, 60.0, MAP.MIDNIGHT.THE_COILED_ISLE },
							cr = 263695,	-- Zecrogon
						}),
						objective(2, {	-- 0/1 Resplendent Ectobarb
							provider = { "i", 274090 },	-- Resplendent Ectobarb
							crs = {
								263694,	-- Spiritsting
								263695,	-- Zecrogon
							},
						}),
						objective(3, {	-- 0/1 Souplrgr's Fine Breadcrumbs
							provider = { "i", 274089 },	-- Souplrgr's Fine Breadcrumbs
							crs = {
								263694,	-- Spiritsting
								263696,	-- Souplrgr <Son of Cookie>
							},
						}),
						objective(4, {	-- 0/1 Leathertongue's Stewpot filled
							provider = { "n", 264840 },	-- Leathertongue's Stewpot
							coord = { 47.8, 49.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(5, {	-- 0/1 Leathertongue's Backup Stewpot
							provider = { "i", 274103 },	-- Leathertongue's Backup Stewpot
							coord = { 47.8, 49.4, MAP.MIDNIGHT.THE_COILED_ISLE },
							cr = 263683,	-- Cook Leathertongue
						}),
					},
				}),
				q(98416, {	-- A Plea from the Captain
					sourceQuest = 96112,	-- Venom Fishing: Maddening Concoction
					qg = 257598,	-- Second Mate Sluggs
					coord = { 51.6, 49.8, MAP.MIDNIGHT.THE_COILED_ISLE },
					minReputation = { FACTION_CAPTAIN_TOKKA, 4 },
					isBreadcrumb = true,
				}),
				q(96113, {	-- Venom Fishing: Maximum Potency
					sourceQuests = {
						98416,	-- A Plea from the Captain
						96112,	-- Venom Fishing: Maddening Concoction
					},
					qg = 258755,	-- Captain Tokka
					coord = { 57.2, 48.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					minReputation = { FACTION_CAPTAIN_TOKKA, 4 },
					groups = {
						objective(1, {	-- 0/1 Venom-Charged Dubloon
							provider = { "i", 274282 },	-- Venom-Charged Dubloon
						}),
						objective(2, {	-- 0/1 Black-Venom Grouper
							provider = { "i", 274281 },	-- Black-Venom Grouper
							coord = { 51.8, 53.0, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							cr = 251844,	-- Seszam the Venom-Leech
						}),
						objective(3, {	-- 0/1 Black-Venom Grouper placed
							provider = { "o", 652056 },	-- Black-Venom Grouper
							coord = { 63.9, 8.5, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/1 Inktail's Reinforced Canoe taken
							provider = { "n", 263690 },	-- Inktail's Reinforced Canoe
							coord = { 63.8, 8.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.03, {	-- Ancient Anthropology
				q(96467, {	-- Thirst for Knowledge
					sourceQuest = 93024,	-- Come With Me
					qg = 265173,	-- Kul'amara the Fierce
					coord = { 57.9, 46.7, MAP.MIDNIGHT.THE_COILED_ISLE },
					isBreadcrumb = true,
				}),
				q(96469, {	-- The Crypt of the Disgraced
					description = TO_BYPASS_THE_BARRIER_INTERACT_WITH_THE_OBJECTS_DESCRIPTION,
					sourceQuest = 96467,	-- Thirst for Knowledge
					qg = 265329,	-- Zei'ka
					coord = { 75.0, 62.6, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(96471, {	-- Crumble and Tumble
					sourceQuest = 96469,	-- The Crypt of the Disgraced
					qg = 265330,	-- Zei'ka
					coord = { 61.1, 59.7, 2644 },	-- Crypt of the Disgraced
					groups = { i(280105) },	-- Disgraced Amani Tablet
				}),
			}),
			header(HEADERS.AchCriteria, 63641.04, {	-- Bone Deep
				q(94031, {	-- Bones of My Soul
					sourceQuest = 92920,	-- Down with the Skies
					qg = 257298,	-- Loa Speaker Yl'mul
					coord = { 59.1, 68.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Yl'mul's Skull
							providers = {
								{ "i", 264696 },	-- Yl'mul's Skull
								{ "o", 618321 },	-- Yl'mul's Skull
							},
							coord = { 58.2, 66.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Yl'mul's Other Arm
							providers = {
								{ "i", 264697 },	-- Yl'mul's Other Arm
								{ "o", 618320 },	-- Yl'mul's Other Arm
							},
							coord = { 57.0, 67.3, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Yl'mul's Ribcage
							providers = {
								{ "i", 264698 },	-- Yl'mul's Ribcage
								{ "o", 618319 },	-- Yl'mul's Ribcage
							},
							coord = { 56.9, 65.7, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(94035, {	-- Meat for the Bones
					sourceQuest = 92920,	-- Down with the Skies
					qg = 257298,	-- Loa Speaker Yl'mul
					coord = { 59.1, 68.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Gillfish eaten
							provider = { "n", 264106 },	-- Gillfish
							coord = { 58.0, 66.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/50 Sea Creature Meat
							provider = { "i", 264704 },	-- Sea Creature Meat
							coord = { 57.0, 65.7, MAP.MIDNIGHT.THE_COILED_ISLE },
							crs = {
								257288,	-- Aspfrill Grouper
								257289,	-- Depthseeker Threshadon
								257318,	-- Venomsick Finnow
								257906,	-- Coin-Eye Skully
							},
						}),
					},
				}),
				q(94036, {	-- One Final Prisoner
					sourceQuest = 92920,	-- Down with the Skies
					qg = 257298,	-- Loa Speaker Yl'mul
					coord = { 59.1, 68.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Captain Sal'chatah slain
							provider = { "n", 257299 },	-- Captain Sal'chatah
							coord = { 57.0, 66.1, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(94040, {	-- Meat and Bone and Soul
					sourceQuests = {
						94031,	-- Bones of My Soul
						94035,	-- Meat for the Bones
						94036,	-- One Final Prisoner
					},
					qg = 257298,	-- Loa Speaker Yl'mul
					coord = { 59.1, 68.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						i(278909),	-- Cloak of Chumming
						i(278912),	-- Gral-Blessed Greatcloak
						i(278911),	-- Shipwrecked Shroud
						i(278910),	-- Yl'mul's Waterlogged Wrap
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.05, {	-- The Honored Mad'jai
				q(95521, {	-- The Med'jai Medallion
					--sourceQuest = 92924,	-- What Lies Beyond the Fog
					provider = { "o", 641565 },	-- Faintly Glowing Gem
					coord = { 48.0, 51.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				}),
				q(95522, {	-- Guardians of Death, Guardians in Stone
					sourceQuest = 95521,	-- The Med'jai Medallion
					qg = 261659,	-- Me'si
					coord = { 48.9, 64.2, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				}),
				q(95523, {	-- Worthy of the Past
					sourceQuest = 95522,	-- Guardians of Death, Guardians in Stone
					qg = 261895,	-- Thaze'ala
					coord = { 38.4, 34.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				}),
				q(95524, {	-- The Unremembered
					sourceQuest = 95522,	-- Guardians of Death, Guardians in Stone
					qg = 261895,	-- Thaze'ala
					coord = { 38.4, 34.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				}),
				q(95954, {	-- An Ancient Foe
					sourceQuests = {
						95523,	-- Worthy of the Past
						95524,	-- The Unremembered
					},
					qg = 262281,	-- Thaze'ala
					coords = {	-- Depends where you turn in previous quests
						{ 39.4, 49.7, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },	-- The Statue of Let'aka
						{ 43.9, 56.1, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },	-- The Statue of Gal'fon
					},
					groups = {
						objective(1, {	-- 0/1 High Priest Jin'tal defeated
							provider = { "n", 263253 },	-- Spirit of Jin'tal
							coord = { 36.2, 50.5, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
						}),
					},
				}),
				q(95525, {	-- A Worthy Vigil
					sourceQuest = 95954,	-- An Ancient Foe
					qg = 263557,	-- Thaze'ala
					coord = { 83.0, 45.2, 2636 },	-- Vault of Restless Bones
					groups = {
						i(280278),	-- Temple Guardian's Ring
						i(280277),	-- Weathered Med'jai Signet
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.06, {	-- Don't be Afrayed
				q(93841, {	-- Ghosts of the Ring
					sourceQuest = 93024,	-- Come With Me
					qg = 258068,	-- Olawu
					coord = { 58.6, 47.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					isBreadcrumb = true,
				}),
				q(93842, {	-- Bloom and Fade
					sourceQuest = 93841,	-- Ghosts of the Ring
					qg = 256674,	-- Ja'bonu (mobileNPC)
					coord = { 66.0, 53.3, MAP.MIDNIGHT.THE_COILED_ISLE },	-- Moves around the area
					groups = {
						objective(1, {	-- 0/6 Sweetsaw Bloom
							providers = {
								{ "i", 262886 },	-- Sweetsaw Bloom
								{ "o", 619677 },	-- Sweetsaw Bloom
							},
						}),
					},
				}),
				q(93843, {	-- Ectoplasmic Extractions
					sourceQuest = 93841,	-- Ghosts of the Ring
					qg = 256674,	-- Ja'bonu (mobileNPC)
					coord = { 66.0, 53.3, MAP.MIDNIGHT.THE_COILED_ISLE },	-- Moves around the area
					groups = {
						objective(1, {	-- 0/20 Ectoplasm
							provider = { "i", 262904 },	-- Ectoplasm
							crs = {
								256676,	-- Soulcoiler Cultist
								256743,	-- Frayed Defender
								256744,	-- Frayed Spellslinger
								256745,	-- Frayed Scout
								256755,	-- Frayed Priestess
								256777,	-- Soulcoiler Cultist
							},
						}),
					},
				}),
				q(93849, {	-- Ectoplasmic Emporium
					sourceQuests = {
						93842,	-- Bloom and Fade
						93843,	-- Ectoplasmic Extractions
					},
					qg = 256874,	-- Ja'bonu
					coord = { 69.4, 53.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					qi = 265931,	-- Collected Ectoplasm (QI!)
					groups = {
						objective(1, {	-- 0/1 Spectral Brew
							provider = { "i", 263341 },	-- Spectral Brew
						}),
						objective(2, {	-- 0/1 Gifts given to Eshaye
							provider = { "n", 256677 },	-- Eshaye <The Undefeated>
							coord = { 69.8, 54.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Bouquet of Blooms
							provider = { "i", 265715 },	-- Bouquet of Blooms
						}),
					},
				}),
				q(93851, {	-- Communing with Ghosts
					sourceQuest = 93849,	-- Ectoplasmic Emporium
					qg = 256874,	-- Ja'bonu
					coord = { 69.4, 53.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Mab'jul questioned
							provider = { "n", 256686 },	-- Mab'jul <Spectral Drinks Vendor>
							coord = { 69.2, 52.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Ata'leki questioned
							provider = { "n", 256688 },	-- Ata'leki <Spectral Foods Vendor>
							coord = { 69.4, 52.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Je'lana questioned
							provider = { "n", 256929 },	-- Je'lana
							coord = { 69.4, 53.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/1 Kir'bo questioned
							provider = { "n", 256939 },	-- Kir'bo
							coord = { 70.4, 52.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(93906, {	-- Untethering the Two
					sourceQuest = 93851,	-- Communing with Ghosts
					qg = 256874,	-- Ja'bonu
					coord = { 69.4, 53.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Eshaye defeated
							provider = { "n", 258793 },	-- Eshaye <The Undefeated>
							coord = { 73.0, 53.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(280136),	-- Gift of the Soulmates
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.07, {	-- A Band of Brothers
				q(94936, {	-- A Bond of Brothers
					sourceQuest = 93024,	-- Come With Me
					qg = 258717,	-- Aol'ggin
					coord = { 56.5, 43.1, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(2, {	-- 0/1 Clone Switch
							provider = { "o", 625556 },	-- Snake Tunnel
							coord = { 55.6, 40.5, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(94937, {	-- Too Quiet on the Northern Front
					sourceQuest = 94936,	-- A Bond of Brothers
					qg = 259295,	-- Tekkan
					coord = { 53.2, 35.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Burrow destroyed
							provider = { "n", 258719 },	-- Serpentine Burrow
							coord = { 52.8, 34.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(94941, {	-- Saving Recruit Jabat
					sourceQuest = 94937,	-- Too Quiet on the Northern Front
					qg = 259297,	-- Aol'ggin
					coord = { 53.4, 33.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Talk to Jabat
							provider = { "n", 259080 },	-- Jabat
							coord = { 53.0, 33.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(278890),	-- Armbands of Brothers
						i(278892),	-- Bands of Brothers
						i(278889),	-- Warbands of Brothers
						i(278891),	-- Wristbands of Brothers
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.08, {	-- The Troubles of Mlurkrr Mire
				q(93449, {	-- Trouble in the Swamp
					sourceQuest = 93024,	-- Come With Me
					qg = 257091,	-- Ra'kamu
					coord = { 57.5, 47.4, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(93229, {	-- Fried Eggs
					sourceQuest = 93449,	-- Trouble in the Swamp
					qg = 254372,	-- Zawadi
					coord = { 63.0, 44.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/6 Wriggling Eggs burned
							provider = { "n", 254653 },	-- Wriggling Eggs
							coord = { 63.8, 42.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(93199, {	-- Slithering in the Mire
					sourceQuest = 93449,	-- Trouble in the Swamp
					qg = 254372,	-- Zawadi
					coord = { 63.0, 44.5, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(93576, {	-- The Search for Wa'kani
					sourceQuests = {
						93229,	-- Fried Eggs
						93199,	-- Slithering in the Mire
					},
					qg = 254376,	-- Zawadi
					coord = { 66.0, 39.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Wa'kani located
							provider = { "n", 254447 },	-- Wa'kani
							coord = { 65.0, 37.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(94447, {	-- Ophidia the Broodmother
					sourceQuest = 93576,	-- The Search for Wa'kani
					qg = 255978,	-- Wa'kani
					coord = { 64.7, 37.9, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Ophidia slain
							provider = { "n", 255505 },	-- Ophidia <The Broodmother>
							coord = { 63.5, 36.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Return to Wa'kani
							provider = { "n", 255978 },	-- Wa'kani
							coord = { 64.6, 37.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(93239, {	-- Scouts in the Swamp
					sourceQuest = 94447,	-- Ophidia the Broodmother
					qg = 254376,	-- Zawadi
					coord = { 66.0, 39.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Ndamu located
							provider = { "n", 254445 },	-- Ndamu
							coord = { 68.2, 34.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Abaano located
							provider = { "n", 254446 },	-- Abaano
							coord = { 67.4, 40.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Tefokal located
							provider = { "n", 254448 },	-- Tefokal
							coord = { 66.8, 33.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(93233, {	-- Savagery Among the Ruins
					sourceQuest = 94447,	-- Ophidia the Broodmother
					qg = 254376,	-- Zawadi
					coord = { 66.0, 39.0, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(93339, {	-- Trinket Trading
					sourceQuest = 94447,	-- Ophidia the Broodmother
					qg = 255226,	-- Wa'kani
					coord = { 66.0, 39.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/8 Feathered Trinket
							providers = {
								{ "i", 257977 },	-- Feathered Trinket
								{ "o", 611269 },	-- Feathered Trinket
							},
						}),
						--
						i(271176),	-- Feathered Ula'tek Talisman (DECOR!)
					},
				}),
				q(93340, {	-- The Shadow Shard
					sourceQuests = {
						93239,	-- Scouts in the Swamp
						93233,	-- Savagery Among the Ruins
						93339,	-- Trinket Trading
					},
					qg = 255553,	-- Wa'kani
					coord = { 68.9, 37.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Smrglemrgl slain
							provider = { "n", 254469 },	-- Smrglemrgl
							coord = { 71.0, 38.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 The Shadow Shard destroyed
							provider = { "o", 613830 },	-- The Shadow Shard
							coord = { 71.2, 38.3, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(280376),	-- Shadow Shard Sliver
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.09, {	-- Somethin' Bad Inside
				q(96089, {	-- Somethin's Not Right
					sourceQuest = 93024,	-- Come With Me
					qg = 263618,	-- Scout Oma'ema
					coord = { 57.0, 48.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Medic La'una examined
							provider = { "n", 263621 },	-- Medic La'una
							coord = { 57.0, 48.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Speak with Scout Oma'ema
							provider = { "n", 263618 },	-- Scout Oma'ema
							coord = { 57.0, 48.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Get help from Apothecary Dezi
							provider = { "n", 253837 },	-- Apothecary Dezi
							coord = { 57.2, 48.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(96090, {	-- Venemetic
					sourceQuest = 96089,	-- Somethin's Not Right
					qg = 253837,	-- Apothecary Dezi
					coord = { 57.2, 48.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					qi = 274297,	-- Dezi's Potion Bottle (PQI!)
					groups = {
						objective(1, {	-- 0/5 Virulent Ula'tek Venom
							provider = { "i", 274296 },	-- Virulent Ula'tek Venom
						}),
					},
				}),
				q(96091, {	-- Get the Balance Right
					sourceQuest = 96090,	-- Venemetic
					qg = 253837,	-- Apothecary Dezi
					coord = { 57.2, 48.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Dezi's Emetic created
							provider = { "n", 265061 },	-- Create Dezi's Emetic
						}),
						objective(5, {	-- 0/1 Speak with Scout Oma'ema
							provider = { "n", 263618 },	-- Scout Oma'ema
							coord = { 57.0, 48.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(6, {	-- 0/1 Dezi's Emetic
							provider = { "i", 276135 },	-- Dezi's Emetic
						}),
					},
				}),
				q(96092, {	-- That Fool, Ruma
					sourceQuest = 96091,	-- Get the Balance Right
					qg = 253837,	-- Apothecary Dezi
					coord = { 57.2, 48.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					qi = 274462,	-- Sobering Elixir (PQI!)
					groups = {
						objective(1, {	-- 0/1 Scrollmaster Ruma found
							provider = { "n", 265188 },	-- Scrollmaster Ruma <Ship's Doctor>
							coord = { 64.6, 77.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(96093, {	-- It's a Satchel, Not a Bag
					sourceQuest = 96092,	-- That Fool, Ruma
					qg = 263663,	-- Scrollmaster Ruma
					coord = { 64.5, 77.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Ruma's Satchel
							providers = {
								{ "i", 274486 },	-- Ruma's Satchel
								{ "o", 649453 },	-- Ruma's Satchel
							},
							coord = { 25.4, 34.8, GNARLDOR_ISLE },
						}),
					},
				}),
				q(96094, {	-- To the Forum
					sourceQuest = 96093,	-- It's a Satchel, Not a Bag
					qg = 263663,	-- Scrollmaster Ruma
					coord = { 64.5, 77.4, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(96095, {	-- Sampling the Local Wildlife
					sourceQuest = 96094,	-- To the Forum
					qg = 263674,	-- Scrollmaster Ruma
					coord = { 23.8, 64.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/10 Infectious Wildlife Sample
							provider = { "i", 274492 },	-- Infectious Wildlife Sample
							coord = { 24.4, 65.6, MAP.MIDNIGHT.THE_COILED_ISLE },
							cr = 258549,	-- Newborn Corpseburster
						}),
					},
				}),
				q(96096, {	-- Scout Team Seven
					sourceQuest = 96094,	-- To the Forum
					qg = 263675,	-- Scout Oma'ema
					coord = { 23.8, 64.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Dusk Prowler Hano'mon found
							provider = { "n", 263707 },	-- Dusk Prowler Hano'mon
							coord = { 29.4, 62.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Scout Kamaina found
							provider = { "n", 263709 },	-- Scout Kamaina
							coord = { 24.8, 61.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(3, {	-- 0/1 Scout Ko'ruku found
							provider = { "n", 263711 },	-- Scout Ko'ruku
							coord = { 29.6, 66.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(4, {	-- 0/1 Scout Uha'ne found
							provider = { "n", 263710 },	-- Scout Uha'ne
							coord = { 26.6, 56.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(5, {	-- 0/1 Wartusk A'pone found
							provider = { "n", 263708 },	-- Wartusk A'pone
							coord = { 26.6, 66.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(6, {	-- 0/1 Pieces of Uha'ne's Necklace
							provider = { "i", 274575 },	-- Pieces of Uha'ne's Necklace
						}),
						objective(7, {	-- 0/1 A'pone's Necklace
							provider = { "i", 274574 },	-- A'pone's Necklace
						}),
						iensemble(281226),	-- Arsenal: Scout Team Seven Weapons
					},
				}),
				q(96097, {	-- What the Scouts Saw
					sourceQuests = {
						96095,	-- Sampling the Local Wildlife
						96096,	-- Scout Team Seven
					},
					qg = 263674,	-- Scrollmaster Ruma
					coord = { 23.8, 64.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Speak with Scout Kamaina
							provider = { "n", 267675 },	-- Scout Kamaina
							coord = { 23.8, 64.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						objective(2, {	-- 0/1 Speak with Scout Ko'ruku
							provider = { "n", 267676 },	-- Scout Ko'ruku
							coord = { 23.8, 64.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(281244),	-- Amani Scout's Quiver
					},
				}),
				q(96098, {	-- The Final Reagents
					sourceQuest = 96097,	-- What the Scouts Saw
					qg = 263675,	-- Scout Oma'ema
					coord = { 23.8, 64.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					groups = {
						objective(1, {	-- 0/1 Tetla'ketl's Conjuring Crest
							provider = { "i", 274682 },	-- Tetla'ketl's Conjuring Crest
							coord = { 27.4, 70.4, MAP.MIDNIGHT.THE_COILED_ISLE },
							cr = 263723,	-- Conjurer Tetla'ketl
						}),
						objective(2, {	-- 0/1 Tsssaani's Scales of Summoning
							provider = { "i", 274685 },	-- Tsssaani's Scales of Summoning
							crs = {
								263720,	-- Summoner Tsssaani
								263723,	-- Conjurer Tetla'ketl
							},
						}),
					},
				}),
				q(96099, {	-- La'una's Fate
					sourceQuest = 96098,	-- The Final Reagents
					qg = 263674,	-- Scrollmaster Ruma
					coord = { 23.8, 64.5, MAP.MIDNIGHT.THE_COILED_ISLE },
					qi = 274705,	-- Ruma's Infestation Eradicator (PQI!)
					groups = {
						objective(1, {	-- 0/1 Use Ruma's scroll on Medic La'una
							provider = { "n", 263621 },	-- Medic La'una
							coord = { 57.0, 48.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						i(280218),	-- Tortollan Scholar Satchel (DECOR!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 63641.10, {	-- Living Legend
				q(96523, {	-- Living Legend
					sourceQuest = 92920,	-- Down with the Skies
					qg = 265476,	-- Kehiah
					coord = { 59.4, 50.9, MAP.MIDNIGHT.THE_COILED_ISLE },
				}),
				q(96539, {	-- Last Resort
					sourceQuest = 96523,	-- Living Legend
					qg = 265660,	-- Kehiah
					coord = { 45.6, 48.3, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(96540, {	-- Strong Hands
					sourceQuest = 96539,	-- Last Resort
					qg = 265661,	-- Kehiah
					coord = { 44.4, 48.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/5 Shoo the Prowling Lynx away
							provider = { "n", 265617 },	-- Prowling Lynx
							coord = { 44.2, 48.2, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(96541, {	-- Strong Mind
					sourceQuest = 96540,	-- Strong Hands
					qg = 265662,	-- Kehiah
					coord = { 43.6, 47.9, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(96543, {	-- Root of Survival
					sourceQuest = 96541,	-- Strong Mind
					qg = 265660,	-- Kehiah
					coord = { 45.6, 48.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(2, {	-- 0/10 Withered Root
							providers = {
								{ "i", 279994 },	-- Withered Root
								{ "o", 654250 },	-- Mound of Dirt
							},
						}),
						objective(3, {	-- 0/6 Critter Meat
							provider = { "i", 279995 },	-- Critter Meat
							coord = { 45.2, 47.6, MAP.MIDNIGHT.ZULAMAN },
							cr = 265720,	-- Scavenging Critter
						}),
					},
				}),
				q(96544, {	-- Bravely Burning
					sourceQuest = 96543,	-- Root of Survival
					qg = 265660,	-- Kehiah
					coord = { 45.6, 48.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/7 Enraged Dragonhawk slain
							provider = { "n", 265480 },	-- Enraged Dragonhawk
							coord = { 45.7, 48.3, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(96545, {	-- Strong Voice
					sourceQuest = 96544,	-- Bravely Burning
					qg = 265666,	-- Kehiah
					coord = { 45.7, 49.0, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/10 Angry Raider talked down
							provider = { "n", 265482 },	-- Angry Raider
							coord = { 45.6, 48.3, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(96546, {	-- Strong Heart
					sourceQuest = 96545,	-- Strong Voice
					qg = 265668,	-- Kehiah
					coord = { 45.3, 48.7, MAP.MIDNIGHT.ZULAMAN },
					groups = { i(280201) },	-- Book of Storytime (TOY!)
				}),
			}),
			header(HEADERS.AchCriteria, 63641.11, {	-- The Monster's Mother
				q(96439, {	-- Gone Dark
					sourceQuest = 93024,	-- Come With Me
					qg = 265173,	-- Kul'amara the Fierce
					coord = { 57.9, 46.7, MAP.MIDNIGHT.THE_COILED_ISLE },
					isBreadcrumb = true,
				}),
				q(96450, {	-- Sideways
					sourceQuest = 96439,	-- Gone Dark
					qg = 265194,	-- Ulantu
					coord = { 80.7, 46.1, 2640 },	-- Blistering Terrace
					groups = {
						objective(1, {	-- 0/1 Lokago's Experiment Notes
							providers = {
								{ "i", 276910 },	-- Lokago's Experiment Notes
								{ "o", 660399 },	-- Experiment Notes
							},
							coord = { 58.6, 28.1, 2640 },
						}),
						objective(2, {	-- 0/1 Lokago's Ledger
							providers = {
								{ "i", 276913 },	-- Lokago's Ledger
								{ "o", 660427 },	-- Lokago's Ledger
							},
							coord = { 32.6, 36.9, 2640 },
						}),
						objective(3, {	-- 0/1 Missive from Malacrass
							providers = {
								{ "i", 276911 },	-- Missive from Malacrass
								{ "o", 660407 },	-- Missive from Malacrass
							},
							coord = { 36.0, 22.6, 2640 },
						}),
					},
				}),
				q(96451, {	-- A Child of Ula'tek
					sourceQuest = 96450,	-- Sideways
					qg = 265229,	-- Ulantu
					coord = { 20.7, 35.7, 2640 },	-- Blistering Terrace
					groups = {
						objective(1, {	-- 0/1 Find Naj'kula
							provider = { "n", 265233 },	-- Naj'kula
							coord = { 42.9, 30.5, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
					},
				}),
				q(96457, {	-- Nothing Must Remain
					sourceQuest = 96451,	-- A Child of Ula'tek
					qg = 265278,	-- Ulantu
					coord = { 40.5, 72.2, 2640 },	-- Blistering Terrace
					qi = 279064,	-- Naj'kula Flame Amulet (PQI!)
					groups = {
						objective(1, {	-- 0/100% Burn Lokago's Lab
							providers = {
								{ "n", 270068 },	-- Jar of Entrails
								{ "n", 270045 },	-- Experimental Venom
								{ "n", 270064 },	-- Contained Toxin
								{ "n", 270077 },	-- Patient Records
								{ "n", 270076 },	-- Lokago's Scrolls
								{ "n", 270079 },	-- Stolen Historical Tablet
							},
						}),
					},
				}),
				q(96458, {	-- Last Promise
					sourceQuest = 96457,	-- Nothing Must Remain
					qg = 265278,	-- Ulantu
					coord = { 40.5, 72.2, 2640 },	-- Blistering Terrace
					qi = 280503,	-- Ulantu's Notes (PQI!)
					groups = { i(271609) },	-- Destroyed Clutch of Ula'tek (DECOR!)
				}),
			}),
		}),
		-- Curse Surges
		q(96995, {	-- Turn Back the Surge
			qg = 267635,	-- Talon Commander Zela
			coord = { 58.7, 45.8, MAP.MIDNIGHT.THE_COILED_ISLE },
			isWeekly = true,	-- Assumption
			groups = {
				i(275911, {	-- Venom-Covered Chest
					i(273000),	-- Corrosive Soul
				}),
			},
		}),
		q(97026, {	-- Esoteric Ingredients
			qs = 278070,	-- Handful of Esoteric Ingredients (QS!)
			groups = {
				objective(2, {	-- 0/1 Handful of Esoteric Ingredients
					providers = {
						{ "i", 278070 },	-- Handful of Esoteric Ingredients
						{ "o", 656039 },	-- Venom-Clotted Bauble
						{ "o", 654991 },	-- Cracked Canopic Jar
						{ "o", 656044 },	-- Singing Shell
					},
				}),
				i(278084),	-- Handful of Esoteric Ingredients
			},
		}),
		q(95355, {	-- The Messenger
			qss = {
				268953,	-- Familiar Amani Headdress (QS!)
				268951,	-- Familiar Threshadon Tooth Necklace (QS!)
			},
			maps = { MAP.MIDNIGHT.ZULAMAN },
			groups = {
				objective(1, {	-- 0/1 Hastily Written Note
					provider = { "i", 268968 },	-- Hastily Written Note
				}),
				objective(2, {	-- 0/1 Familiar Amani Headdress
					provider = { "i", 268964 },	-- Familiar Amani Headdress
				}),
				objective(3, {	-- 0/1 Hastily Written Note
					provider = { "i", 268952 },	-- Hastily Written Note
				}),
				objective(4, {	-- 0/1 Hastily Written Note
					provider = { "i", 268929 },	-- Hastily Written Note
				}),
				objective(5, {	-- 0/1 Familiar Threshadon Tooth Necklace
					provider = { "i", 268965 },	-- Familiar Threshadon Tooth Necklace
				}),
			},
		}),
		q(97016, {	-- Mixing Mysteries
			sourceQuest = 97026,	-- Esoteric Ingredients
			qgs = {
				254599,	-- Ofi the Sly
				263327,	-- Ofi the Sly
			},
			coords = {
				{ 57.4, 48.7, MAP.MIDNIGHT.THE_COILED_ISLE },
				{ 61.0, 32.6, MAP.MIDNIGHT.THE_COILED_ISLE },
			},
			isRepeatable = true,
			groups = {
				ach(63432, {	-- Mysterious Mix Master
					_doautomation = true,
					groups = {
						i(248962),	-- Mysterious Voodoo Mask (DECOR!)
					},
				}),
				-- Ingredients
				i(276124),	-- Ancient Knucklebone
				i(276117),	-- Clouded Blood-Pearl
				i(276126),	-- Serpent's Feather
				-- Offerings
				i(277937, {	-- Balanced Offering
					cost = {
						{ "i", 276124, 1 },	-- Ancient Knucklebone
						{ "i", 276117, 1 },	-- Clouded Blood-Pearl
						{ "i", 276126, 1 },	-- Serpent's Feather
					},
					groups = {
						i(280189, {	-- Cauldron Concoction (PET!)
							description = IF_YOU_GET_THIS_PET_FROM_ANY_OTHER_DESCRIPTION,
						}),
					},
				}),
				i(277946, {	-- Choleric Offering
					cost = {
						{ "i", 276117, 3 },	-- Clouded Blood-Pearl
					},
				}),
				i(277941, {	-- Eerie Offering
					cost = {
						{ "i", 276124, 2 },	-- Ancient Knucklebone
						{ "i", 276126, 1 },	-- Serpent's Feather
					},
				}),
				i(277940, {	-- Fragile Offering
					cost = {
						{ "i", 276124, 2 },	-- Ancient Knucklebone
						{ "i", 276117, 1 },	-- Clouded Blood-Pearl
					},
				}),
				i(277942, {	-- Odious Offering
					cost = {
						{ "i", 276117, 1 },	-- Clouded Blood-Pearl
						{ "i", 276126, 2 },	-- Serpent's Feather
					},
				}),
				i(277945, {	-- Melancholic Offering
					cost = {
						{ "i", 276124, 3 },	-- Ancient Knucklebone
					},
				}),
				i(277943, {	-- Pestilent Offering
					cost = {
						{ "i", 276124, 1 },	-- Ancient Knucklebone
						{ "i", 276126, 2 },	-- Serpent's Feather
					},
				}),
				i(277944, {	-- Phlegmatic Offering
					cost = {
						{ "i", 276126, 3 },	-- Serpent's Feather
					},
				}),
				i(277938, {	-- Virulent Offering
					cost = {
						{ "i", 276117, 2 },	-- Clouded Blood-Pearl
						{ "i", 276126, 1 },	-- Serpent's Feather
					},
				}),
				i(277939, {	-- Volatile Offering
					cost = {
						{ "i", 276124, 1 },	-- Ancient Knucklebone
						{ "i", 276117, 2 },	-- Clouded Blood-Pearl
					},
				}),
				i(277985, {	-- Mysterious Offering
					-- cost = {
					-- 	{ "i", 276124, 1 },	-- Ancient Knucklebone
					-- 	{ "i", 276117, 1 },	-- Clouded Blood-Pearl
					-- 	{ "i", 276126, 1 },	-- Serpent's Feather
					-- },
				}),
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.THE_COILED_ISLE, {
			timeline = { ADDED_12_1_0 },
			groups = {
				n(QUESTS, {
					hqt(96935, { isWeekly = true }),	-- Curse Surge [Blue Box]
					hqt(97160, { isWeekly = true }),	-- triggered with 'Turn Back the Surge' 96995
				}),
			},
		}),
	}),
}));
