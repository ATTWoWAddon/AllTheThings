---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local SPEAK_TO_GODOLOTO_TO_GET_THE_CLUES_THEN_DESCRIPTION = createLocalizationString({
	readable = "Speak to Godoloto to get the clues then gather the cost objects.",
	constant = "SPEAK_TO_GODOLOTO_TO_GET_THE_CLUES_THEN_DESCRIPTION",
	export = true,
	text = {
		en = "Speak to Godoloto to get the clues then gather the cost objects.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与戈多洛托交谈获取线索，然后收集所需物品。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_REQUIRES_THAT_YOU_HAVE_NO_PRIMARY_DESCRIPTION = createLocalizationString({
	readable = "This quest requires that you have no primary professions learned. Both versions complet...",
	constant = "THIS_QUEST_REQUIRES_THAT_YOU_HAVE_NO_PRIMARY_DESCRIPTION",
	export = true,
	text = {
		en = "This quest requires that you have no primary professions learned. Both versions complete at the same time.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务要求你未学习任何主专业技能。两个版本会同时完成。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_REQUIRES_THAT_YOU_HAVE_AT_LEAST_DESCRIPTION = createLocalizationString({
	readable = "This quest requires that you have at least one open primary profession slot. Both versi...",
	constant = "THIS_QUEST_REQUIRES_THAT_YOU_HAVE_AT_LEAST_DESCRIPTION",
	export = true,
	text = {
		en = "This quest requires that you have at least one open primary profession slot. Both versions complete at the same time.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务要求你至少有一个空余的主专业技能栏位。两个版本会同时完成。",
		-- TODO: tw = "",
	},
});
local HOUSING_ENDEAVORS_E_G_THE_MARUUKAI_ENDEAVOR_CAN_DESCRIPTION = createLocalizationString({
	readable = "Housing Endeavors (e.g. the Maruukai Endeavor) can scale Ohn'ahran Plains up to the cur...",
	constant = "HOUSING_ENDEAVORS_E_G_THE_MARUUKAI_ENDEAVOR_CAN_DESCRIPTION",
	export = true,
	text = {
		en = "Housing Endeavors (e.g. the Maruukai Endeavor) can scale Ohn'ahran Plains up to the current level cap. While one is active, the level-locked Bonus Objectives here can be completed again.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "住宅区活动（例如马鲁凯活动）可将欧恩哈拉平原提升至当前等级上限。当一个活动激活时，此处受等级限制的额外目标可以再次完成。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_BE_AT_LEAST_LEVEL_FOR_THIS_DESCRIPTION = createLocalizationString({
	readable = "You must be at least level 62 for this to pop up. It does not appear there are any pre-...",
	constant = "YOU_MUST_BE_AT_LEAST_LEVEL_FOR_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "You must be at least level 62 for this to pop up.\nIt does not appear there are any pre-requisite quests.\nThis became available at 70 during TWW pre-patch.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须至少达到62级才会弹出此内容。\n似乎没有任何前置任务。\n这是在《地心之战》前夕补丁期间于70级时开放的。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, OHNAHRAN_PLAINS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 15394, {	-- Ohn'a'Roll
				------ Chapter 1 ------
				q(65795, {	-- Next Steppes
					sourceQuests = { 65794 },	-- A Charge of Care
					provider = { "n", 193377 },	-- Alexstrasza the Life-Binder
					coord = { 61.6, 68.6, THE_WAKING_SHORES },
				}),
				q(65779, {	-- Into the Plains
					sourceQuests = {
						65795,	-- Next Steppes
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 185878 },	-- Ambassador Taurasza
					coord = { 48.3, 88.7, THE_WAKING_SHORES },
					qi = 192469,	-- Vibrant Life Bloom (PQI!)
					groups = {
						i(192469),	-- Vibrant Life Bloom
					},
				}),
				q(65780, {	-- Proving Oneself
					sourceQuests = { 65779 },	-- Into the Plains
					provider = { "n", 185882 },	-- Scout Tomul
					coord = { 77.7, 23.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Blazing Proto-Dragon slain
							provider = { "n", 185883 },	-- Blazing Proto-Dragon
							coord = { 78.4, 27.0, OHNAHRAN_PLAINS },
						}),
						i(197680),	-- Centaur Cavalry Saber
						i(197706),	-- Eaglestrike Pike
						i(197698),	-- Mystic's Windblade
						i(197701),	-- Ohn'ahran Greatsword
						i(197697),	-- Ohn'ir Ritual Scepter
						i(197905),	-- Salamanther Slicer
						i(197692),	-- Shikaar Fishing Bow
						i(197695),	-- Tuskchopper
					},
				}),
				q(65783, {	-- Welcome at Our Fire
					sourceQuests = { 65780 },	-- Proving Oneself
					provider = { "n", 185882 },	-- Scout Tomul
					coord = { 78.6, 25.4, OHNAHRAN_PLAINS },
				}),
				q(70174, {	-- The Shikaar
					sourceQuests = { 65783 },	-- Welcome at Our Fire
					provider = { "n", 185882 },	-- Scout Tomul
					coord = { 85.3, 25.4, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Speak to Sansok Khan
							provider = { "n", 181217 },	-- Sansok Khan
							coord = { 85.6, 25.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65801, {	-- Making Introductions
					sourceQuests = { 70174 },	-- The Shikaar
					provider = { "n", 181217 },	-- Sansok Khan
					coord = { 85.7, 25.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Speak to Ohn Seshteng
							provider = { "n", 184595 },	-- Ohn Seshteng
							coord = { 85.6, 20.8, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Speak to Beastmaster Nuqut
							provider = { "n", 186183 },	-- Beastmaster Nuqut <Stable Master>
							coord = { 83.8, 25.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65802, {	-- Supplies for the Journey
					sourceQuests = { 70174 },	-- The Shikaar
					provider = { "n", 181217 },	-- Sansok Khan
					coord = { 85.7, 25.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/5 Feralbloom Pod
							providers = {
								{ "i", 192812 },	-- Feralbloom Pod
								{ "o", 377122 },	-- Medicinal Feralbloom
							},
							coords = {
								{ 83.4, 25.9, OHNAHRAN_PLAINS },
								{ 83.7, 23.4, OHNAHRAN_PLAINS },
								{ 83.7, 25.1, OHNAHRAN_PLAINS },
								{ 84.3, 25.8, OHNAHRAN_PLAINS },
								{ 84.6, 27.1, OHNAHRAN_PLAINS },
								{ 84.8, 22.7, OHNAHRAN_PLAINS },
								{ 84.9, 22.3, OHNAHRAN_PLAINS },
								{ 85.2, 23.9, OHNAHRAN_PLAINS },
								{ 85.4, 24.6, OHNAHRAN_PLAINS },
								{ 85.5, 26.8, OHNAHRAN_PLAINS },
								{ 86.4, 26.3, OHNAHRAN_PLAINS },
								{ 86.5, 25.3, OHNAHRAN_PLAINS },
								{ 86.8, 26.7, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/4 Camp Provisions
							provider = { "i", 191055 },	-- Camp Provisions
						}),
						objective(3, {	-- 0/1 Crate of Horseshoes
							providers = {
								{ "i", 191048 },	-- Crate of Horseshoes
								{ "o", 376083 },	-- Crate of Horseshoes
							},
							coord = { 84.4, 24.9, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Bundle of Pelts
							providers = {
								{ "i", 191054 },	-- Bundle of Pelts
								{ "o", 376085 },	-- Bundle of Pelts
							},
							coord = { 86.1, 25.3, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Basket of Dried Fish
							providers = {
								{ "i", 192810 },	-- Basket of Dried Fish
								{ "o", 377119 },	-- Basket of Dried Fish
							},
							coord = { 84.3, 27.2, OHNAHRAN_PLAINS },
						}),
						objective(6, {	-- 0/1 Shikaar Weaponry
							providers = {
								{ "i", 192811 },	-- Shikaar Weaponry
								{ "o", 377120 },	-- Weapon Rack
							},
							coord = { 84.5, 23.1, OHNAHRAN_PLAINS },
						}),
						--
						i(197657),	-- Nokhud Reaver Waistguard
						i(197658),	-- Ohn'ir Initiate Sash
						i(197659),	-- Shikaar Scout Buckle
						i(197660),	-- Teerai Watcher Belt
					},
				}),
				q(65803, {	-- Toward the City
					sourceQuests = {
						65801,	-- Making Introductions
						65802,	-- Supplies for the Journey
					},
					provider = { "n", 185882 },	-- Scout Tomul
					coord = { 84.7, 22.9, OHNAHRAN_PLAINS },
				}),
				q(65804, {	-- For Food and Rivalry
					sourceQuests = { 65803 },	-- Toward the City
					provider = { "n", 185882 },	-- Scout Tomul
					coord = { 75.7, 31.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/30 Fresh Game Meat
							provider = { "i", 191100 },	-- Fresh Game Meat
							crs = {
								187937,	-- Plainswalker Bull
								187938,	-- Plainswalker Mammoth
								187939,	-- Plainswalker Calf
								187960,	-- Sunhide Stomphoof
								187975,	-- Fleecepelt Argali
							},
						}),
						objective(2, {	-- 0/1 Aru slain
							provider = { "n", 194442 },	-- Aru
							coord = { 78.4, 32.4, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Belika slain
							provider = { "n", 194443 },	-- Belika
							coord = { 76.0, 34.2, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/2 Fleecepelt Argali slain
							provider = { "n", 187975 },	-- Fleecepelt Argali
							coord = { 77.0, 34.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70185, {	-- Mysterious Beast
					sourceQuests = { 65803 },	-- Toward the City
					provider = { "o", 379321 },	-- Mysterious Paw Print
					coord = { 76.7, 31.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Pelt of Konkhular
							provider = { "i", 198517 },	-- Pelt of Konkhular
							coord = { 78.2, 35.2, OHNAHRAN_PLAINS },
							cr = 194544,	-- Konkhular
						}),
						i(197674),	-- Drakefire Shield
						i(197675),	-- Code of the Maruuk
					},
				}),
				q(65940, {	-- By Broken Road
					sourceQuests = {
						65804,	-- For Food and Rivalry
						70185,	-- Mysterious Beast
					},
					provider = { "n", 185882 },	-- Scout Tomul
					coord = { 75.7, 31.7, OHNAHRAN_PLAINS },
				}),
				q(65805, {	-- Connection To Ohn'ahra
					sourceQuests = { 65940 },	-- By Broken Road
					provider = { "n", 184595 },	-- Ohn Seshteng
					coord = { 70.0, 38.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/4 River Reeds
							providers = {
								{ "i", 191101 },	-- River Reeds
								{ "o", 376152 },	-- River Reeds
							},
							coords = {
								{ 68.4, 41.1, OHNAHRAN_PLAINS },
								{ 68.8, 39.4, OHNAHRAN_PLAINS },
								{ 69.4, 37.9, OHNAHRAN_PLAINS },
								{ 70.1, 39.1, OHNAHRAN_PLAINS },
								{ 70.1, 41.6, OHNAHRAN_PLAINS },
								{ 70.2, 37.0, OHNAHRAN_PLAINS },
								{ 70.3, 35.7, OHNAHRAN_PLAINS },
								{ 70.4, 39.7, OHNAHRAN_PLAINS },
								{ 70.5, 37.7, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/8 Fowl Tailfeathers
							provider = { "i", 191102 },	-- Fowl Tailfeathers
							coord = { 69.8, 38.6, OHNAHRAN_PLAINS },
							cr = 190708,	-- Jadethroat Mallard
						}),
						objective(3, {	-- 0/1 Salamanther Heart
							provider = { "i", 191103 },	-- Salamanther Heart
							coord = { 70.4, 39.6, OHNAHRAN_PLAINS },
							cr = 190961,	-- Mudwalker Salamanther
						}),
					},
				}),
				q(66848, {	-- Omens on the Wind
					sourceQuests = { 65805 },	-- Connection To Ohn'ahra
					provider = { "n", 184595 },	-- Ohn Seshteng
					coord = { 70.0, 38.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Speak to Ohn Seshteng
							provider = { "n", 184595 },	-- Ohn Seshteng
							coord = { 85.6, 20.8, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Totem placed
							provider = { "o", 377190 },	-- Ohn'ir Totem
							coord = { 70.0, 37.7, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Totem placed
							provider = { "o", 377191 },	-- Ohn'ir Totem
							coord = { 70.0, 37.8, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Totem placed
							provider = { "o", 377192 },	-- Ohn'ir Totem
							coord = { 69.9, 37.6, OHNAHRAN_PLAINS },
						}),
						i(197637),	-- Nokhud Reaver Stompers
						i(197686),	-- Ohn'ir Initiate Slippers
						i(197687),	-- Shikaar Scout Sabatons
						i(197688),	-- Teerai Watcher Moccasins
					},
				}),
				q(65806, {	-- Maruukai
					sourceQuests = { 66848 },	-- Omens on the Wind
					provider = { "n", 181217 },	-- Sansok Khan
					coord = { 70.0, 38.0, OHNAHRAN_PLAINS },
				}),
				------ Chapter 2 ------
				q(66018, {	-- Clan Nokhud
					sourceQuests = { 65806 },	-- Maruukai
					provider = { "n", 191283 },	-- Sansok Khan
					coord = { 61.4, 39.5, OHNAHRAN_PLAINS },
				}),
				q(66021, {	-- Unwelcome Outsider
					sourceQuests = { 66018 },	-- Clan Nokhud
					provider = { "n", 186940 },	-- Guard Bahir
					coord = { 60.3, 40.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/6 Nokhud centaur defeated
							providers = {
								{ "n", 187297 },	-- Nokhud Fighter
								{ "n", 187299 },	-- Nokhud Brute
								{ "n", 191570 },	-- Nokhud Spearthrower
							},
							coords = {
								{ 60.0, 41.2, OHNAHRAN_PLAINS },
								{ 60.2, 42.2, OHNAHRAN_PLAINS },
								{ 59.6, 41.6, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(66017, {	-- Clan Ohn'ir
					sourceQuests = { 65806 },	-- Maruukai
					provider = { "n", 191283 },	-- Sansok Khan
					coord = { 61.4, 39.5, OHNAHRAN_PLAINS },
				}),
				q(66020, {	-- Omens and Incense
					sourceQuests = { 66017 },	-- Clan Ohn'ir
					provider = { "n", 191595 },	-- Ohn Seshteng
					coord = { 63.0, 33.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/5 Sweetsuckle Bloom
							providers = {
								{ "i", 191160 },	-- Sweetsuckle Bloom
								{ "o", 376299 },	-- Sweetsuckle
							},
							coords = {
								{ 61.9, 36.3, OHNAHRAN_PLAINS },
								{ 62.1, 34.6, OHNAHRAN_PLAINS },
								{ 63.4, 33.9, OHNAHRAN_PLAINS },
								{ 63.4, 34.9, OHNAHRAN_PLAINS },
								{ 63.8, 35.9, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/1 Sweetsuckle Incense
							provider = { "i", 198981 },	-- Sweetsuckle Incense
						}),
						i(191160),	-- Sweetsuckle Bloom
					},
				}),
				q(66016, {	-- Clan Teerai
					sourceQuests = { 65806 },	-- Maruukai
					provider = { "n", 191283 },	-- Sansok Khan
					coord = { 61.4, 39.5, OHNAHRAN_PLAINS },
				}),
				q(66019, {	-- Honoring Our Ancestors
					sourceQuests = { 66016 },	-- Clan Teerai
					provider = { "n", 186941 },	-- Qariin Dotur
					coord = { 59.1, 37.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Raw Game Meat placed
							provider = { "o", 377284 },	-- Raw Game Meat
							coord = { 59.2, 37.6, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Spiced Game Meat picked up
							provider = { "o", 380887 },	-- Spiced Game Meat
							coord = { 59.1, 37.6, OHNAHRAN_PLAINS },
						}),
						objective(6, {	-- 0/1 Spiced Game Meat cooked
							provider = { "n", 191453 },	-- Charred Game Meat
						}),
						objective(7, {	-- 0/1 Offering placed
							provider = { "o", 377310 },	-- Spiced Game Meat
							coord = { 59.1, 37.2, OHNAHRAN_PLAINS },
						}),
						i(194964),	-- Recipe: Thrice-Spiced Mammoth Kabob (RECIPE!)
					},
				}),
				q(66969, {	-- Clans of the Plains
					sourceQuests = {
						66020,	-- Omens and Incense
						66019,	-- Honoring Our Ancestors
						66021,	-- Unwelcome Outsider
					},
					provider = { "n", 192724 },	-- Aru
					coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Report to Sansok Khan
							provider = { "n", 191283 },	-- Sansok Khan
							coord = { 61.4, 39.6, OHNAHRAN_PLAINS },
						}),
						i(197906),	-- Teerai Locket
						i(197671),	-- Shikaar Chain
						i(197907),	-- Ohn'ir Pendant
						i(197670),	-- Nokhud Choker
					},
				}),
				q(66948, {	-- The Emissary's Arrival
					sourceQuests = { 66969 },	-- Clans of the Plains
					provider = { "n", 194927 },	-- Gemisath
					coord = { 61.0, 40.4, OHNAHRAN_PLAINS },
					groups = {
						i(197639),	-- Nokhud Reaver Chestplate
						i(197638),	-- Ohn'ir Initiate Vestments
						i(197640),	-- Shikaar Scout Hauberk
						i(197641),	-- Teerai Watcher Vest
					},
				}),
				q(66022, {	-- The Khanam Matra
					sourceQuests = { 66948 },	-- The Emissary's Arrival
					provider = { "n", 194927 },	-- Gemisath
					coord = { 61.0, 40.4, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Speak to Khansguard Akato
							provider = { "n", 186942 },	-- Khansguard Akato <Captain of the Khansguard>
							coord = { 60.2, 38.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66023, {	-- Trucebreakers
					sourceQuests = { 66022 },	-- The Khanam Matra
					provider = { "n", 186942 },	-- Khansguard Akato
					coord = { 60.3, 38.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/10 Nokhud forces slain
							providers = {
								{ "n", 187149 },	-- Nokhud Storm Adept
								{ "n", 187150 },	-- Nokhud Betrayer
								{ "n", 187201 },	-- Nokhud Reaver
							},
							coords = {
								{ 59.4, 38.6, OHNAHRAN_PLAINS },
								{ 59.4, 38.8, OHNAHRAN_PLAINS },
								{ 58.8, 39.4, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(66024, {	-- Covering Their Tails
					sourceQuests = { 66022 },	-- The Khanam Matra
					provider = { "n", 191485 },	-- Scout Tomul
					coord = { 59.5, 38.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Guard Bahir slain
							provider = { "n", 191843 },	-- Guard Bahir
							coord = { 58.0, 39.4, OHNAHRAN_PLAINS },
						}),
						i(197685),	-- Nokhud Reaver Skullguard
						i(197646),	-- Ohn'ir Initiate Hood
						i(197647),	-- Shikaar Scout Helm
						i(197648),	-- Teerai Watcher Hood
						i(197405),	-- Renewed Proto-Drake: Maned Tail (MM!)
					},
				}),
				q(66025, {	-- The Nokhud Threat
					sourceQuests = {
						66023,	-- Trucebreakers
						66024,	-- Covering Their Tails
					},
					provider = { "n", 181198 },	-- Khanam Matra Sarest
					coord = { 60.3,38.0, OHNAHRAN_PLAINS },
				}),
				------ Chapter 3 ------
				q(66201, {	-- Hooves of War
					sourceQuests = { 66025 },	-- The Nokhud Threat
					provider = { "n", 181198 },	-- Khanam Matra Sarest
					coord = { 60.0, 37.5, OHNAHRAN_PLAINS },
					qi = 192472,	-- Khanam Matra's Message (PQI!)
				}),
				q(66222, {	-- The Calm Before the Storm
					sourceQuests = { 66201 },	-- Hooves of War
					provider = { "n", 187787 },	-- Khansguard Jebotai
					coord = { 41.8, 61.7, OHNAHRAN_PLAINS },
					groups = {
						i(197649),	-- Nokhud Reaver Legplates
						i(197650),	-- Ohn'ir Initiate Leggings
						i(197651),	-- Shikaar Scout Breeches
						i(197652),	-- Teerai Watcher Breeches
					},
				}),
				q(70229, {	-- Boku the Mystic
					sourceQuests = { 66222 },	-- The Calm Before the Storm
					provider = { "n", 187787 },	-- Khansguard Jebotai
					coord = { 41.8, 61.7, OHNAHRAN_PLAINS },
				}),
				q(66254, {	-- Pessimistic Mystic
					sourceQuests = { 70229 },	-- Boku the Mystic
					provider = { "n", 186290 },	-- Initiate Boku
					coord = { 36.8, 57.2, OHNAHRAN_PLAINS },
				}),
				q(66224, {	-- Mystic Mystery
					sourceQuests = { 66254 },	-- Pessimistic Mystic
					provider = { "n", 186290 },	-- Initiate Boku
					coord = { 36.8, 57.2, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/1 Boku's Belongings
							provider = { "i", 198652 },	-- Boku's Belongings
						}),
						objective(4, {	-- 0/1 Boku's Totem
							provider = { "i", 198655 },	-- Boku's Totem
						}),
					},
				}),
				q(70195, {	-- Taken By Storm
					sourceQuests = { 66224 },	-- Mystic Mystery
					provider = { "n", 195316 },	-- Tigari Khan
					coord = { 49.4, 63.1, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/1 Ridgewater Retreat Orders
							provider = { "i", 198698 },	-- Ridgewater Retreat Orders
							coord = { 48.8, 69.0, OHNAHRAN_PLAINS },
							cr = 194884,	-- Shela the Windbinder
						}),
						i(197643),	-- Nokhud Reaver Crushers
						i(197644),	-- Ohn'ir Initiate Gloves
						i(197645),	-- Shikaar Scout Grips
						i(197642),	-- Teerai Watcher Gloves
					},
				}),
				q(66225, {	-- Toting Totems
					sourceQuests = { 66224 },	-- Mystic Mystery
					provider = { "n", 195316 },	-- Tigari Khan
					coord = { 49.4, 63.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/8 Bundle of Totems
							provider = { "i", 193051 },	-- Bundle of Totems
							crs = {
								186295,	-- Nokhud Mystic-Hunter
								186299,	-- Nokhud Marauder
								190958,	-- Nokhud Mystic-Hunter
								196003,	-- Nokhud Marauder
								196005,	-- Nokhud Marauder
								196006,	-- Nokhud Marauder
								196007,	-- Nokhud Marauder
							},
						}),
					},
				}),
				q(66236, {	-- Catching Wind
					sourceQuests = {
						70195,	-- Taken By Storm
						66225,	-- Toting Totems
					},
					provider = { "n", 190648 },	-- Tigari Khan
					coord = { 49.3, 63.1, OHNAHRAN_PLAINS },
				}),
				q(66256, {	-- Eagle-itarian
					sourceQuests = { 66236 },	-- Catching Wind
					provider = { "n", 187804 },	-- Initiate Boku
					coord = { 58.1, 69.0, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/6 Primalists slain
							providers = {
								{ "n", 187916 },	-- Primalist Stormsmith
								{ "n", 193669 },	-- Prozela Galeshot <Stormcaller Headmaster>
								{ "n", 195742 },	-- Primalist Instructor
							},
							coords = {
								{ 58.0, 67.4, OHNAHRAN_PLAINS },
								{ 59.8, 66.8, OHNAHRAN_PLAINS },
								{ 59.6, 64.0, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(66257, {	-- Fowl Sorcery
					sourceQuests = { 66236 },	-- Catching Wind
					provider = { "n", 187804 },	-- Initiate Boku
					coord = { 58.1, 69.0, OHNAHRAN_PLAINS },
				}),
				q(66242, {	-- Weather Control
					sourceQuests = { 66236 },	-- Catching Wind
					provider = { "n", 187804 },	-- Initiate Boku
					coord = { 58.1, 69.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/8 Stormbound Essence slain
							provider = { "n", 187819 },	-- Stormbound Essence
							coord = { 58.4, 68.8, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/6 Stormcaller Initiate slain
							provider = { "n", 187817 },	-- Stormcaller Initiate
							coord = { 59.8, 66.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66258, {	-- Oh No, Ohn'ahra!
					sourceQuests = {
						66256,	-- Eagle-itarian
						66257,	-- Fowl Sorcery
						66242,	-- Weather Control
					},
					provider = { "n", 187809 },	-- Initiate Boku
					coord = { 60.6, 63.5, OHNAHRAN_PLAINS },
					groups = {
						objective(3, {	-- 0/50 Agitated Essence slain
							provider = { "n", 192238 },	-- Agitated Essence
							coord = { 60.8, 64.6, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/8 Agitated Initiate slain
							provider = { "n", 195674 },	-- Agitated Initiate
							coord = { 60.8, 64.6, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/8 Alerted Stormsmith slain
							provider = { "n", 192236 },	-- Alerted Stormsmith
							coord = { 60.6, 65.2, OHNAHRAN_PLAINS },
						}),
						objective(6, {	-- 0/6 Alerted Goliath slain
							provider = { "n", 192237 },	-- Alerted Goliath
							coord = { 60.2, 65.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66259, {	-- A Storm of Ill Tidings
					sourceQuests = { 66258 },	-- Oh No, Ohn'ahra!
					provider = { "n", 195024 },	-- Initiate Boku
					coord = { 61.4, 62.8, OHNAHRAN_PLAINS },
					groups = {
						i(197846),	-- Ohn'ahra's Carving
					},
				}),
				------ Chapter 4 ------
				q(66327, {	-- Chasing the Wind
					sourceQuests = { 66259 },	-- A Storm of Ill Tidings
					provider = { "n", 181198 },	-- Khanam Matra Sarest
					coord = { 60.0, 37.4, OHNAHRAN_PLAINS },
					groups = {
						objective(3, {	-- 0/1 Taivan ridden
							provider = { "n", 188247 },	-- Taivan
							coord = { 61.2, 40.0, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Meet Khanam Matra Sarest outside the Horn of Drusahl
							provider = { "n", 188068 },	-- Khanam Matra Sarest
							coord = { 73.0, 40.6, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70244, {	-- Nokhud Can Come of This
					sourceQuests = { 66327 },	-- Chasing the Wind
					provider = { "n", 188068 },	-- Khanam Matra Sarest
					coord = { 73.0, 40.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/100% Retake the village from the Nokhud
							providers = {
								{ "n", 185445 },	-- Nokhud Scavenger
								{ "n", 188231 },	-- Nokhud Stormlasher
								{ "n", 190946 },	-- Primalist Tempest
								{ "n", 188230 },	-- Nokhud Raider
								{ "n", 190945 },	-- Primalist Stormfury
								{ "n", 190962 },	-- Nokhud Warhound
								{ "n", 191097 },	-- Teerai Survivor
								{ "n", 190932 },	-- Warmonger Kharad
							},
						}),
						i(197654),	-- Nokhud Reaver Shoulderguards
						i(197655),	-- Ohn'ir Initiate Mantle
						i(197656),	-- Shikaar Scout Pauldrons
						i(197653),	-- Teerai Watcher Spaulders
					},
				}),
				q(66329, {	-- Blowing of the Horn
					sourceQuests = { 70244 },	-- Nokhud Can Come of This
					provider = { "n", 188068 },	-- Khanam Matra Sarest
					coord = { 76.7, 40.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Talk to Khanam Matra Sarest
							provider = { "n", 188068 },	-- Khanam Matra Sarest
							coord = { 73.0, 40.6, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66328, {	-- Green Dragon Down
					sourceQuests = { 66329 },	-- Blowing of the Horn
					provider = { "n", 188068 },	-- Khanam Matra Sarest
					coord = { 76.7, 40.9, OHNAHRAN_PLAINS },
				}),
				q(66344, {	-- With the Wind At Our Backs
					sourceQuests = { 66328 },	-- Green Dragon Down
					provider = { "n", 188156 },	-- Merithra
					coord = { 72.4, 50.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Fly with Gerithus
							provider = { "n", 190948 },	-- Gerithus <Son of the Dream>
							coord = { 72.2, 50.6, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70220, {	-- Shady Sanctuary
					sourceQuests = { 66344 },	-- With the Wind At Our Backs
					provider = { "n", 188106 },	-- Merithra
					coord = { 28.3, 57.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Speak to Guard-Captain Alowen
							provider = { "n", 194899 },	-- Guard-Captain Alowen
							coord = { 29.0, 55.2, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Speak to Sariosa
							provider = { "n", 186487 },	-- Sariosa <Flight Master>
							coord = { 29.8, 57.6, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Speak to Isidra the Mender
							provider = { "n", 194902 },	-- Sidra the Mender
							coord = { 30.2, 55.6, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Speak to Aronus to visit Merithra's Watch
							provider = { "n", 188972 },	-- Aronus <Flights in the Garden>
							coord = { 29.2, 56.4, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Speak to Viranikus
							provider = { "n", 194903 },	-- Viranikus
							coord = { 30.0, 60.2, OHNAHRAN_PLAINS },
						}),
						i(194549),	-- Windborne Velocidrake (MOUNT!)
						ach(15795),	-- Together in the Skies
					},
				}),
				q(66331, {	-- The Primalist Front
					sourceQuests = { 70220 },	-- Shady Sanctuary
					provider = { "n", 188106 },	-- Merithra
					coord = { 28.2, 57.6, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/1 Boku's report heard
							provider = { "n", 191325 },	-- Boku
							coord = { 25.6, 44.2, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Ohn Seshteng's report heard
							provider = { "n", 191343 },	-- Ohn Seshteng
							coord = { 26.2, 40.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66333, {	-- Justice for Solethus
					sourceQuests = { 66331 },	-- The Primalist Front
					provider = { "n", 189599 },	-- Merithra
					coord = { 25.6, 40.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/3 Nokhud Warmonger slain
							provider = { "n", 188341 },	-- Nokhud Warmonger
							coord = { 24.4, 38.4, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/3 Dragon-Killer Ballista destroyed
							provider = { "o", 377225 },	-- Dragon-Killer Ballista
							coord = { 24.9, 39.8, OHNAHRAN_PLAINS },
						}),
						i(197662),	-- Nokhud Reaver Armguards
						i(197661),	-- Ohn'ir Initiate Wraps
						i(197663),	-- Shikaar Scout Bracers
						i(197664),	-- Teerai Watcher Bindings
					},
				}),
				q(66335, {	-- Deconstruct Additional Pylons
					sourceQuests = { 66333 },	-- Justice for Solethus
					provider = { "n", 191494 },	-- Khanam Matra Sares
					coord = { 25.2, 38.5, OHNAHRAN_PLAINS },	-- Follows You
					groups = {
						objective(1, {	-- 0/1 First Primalist Pylon marked
							provider = { "n", 191371 },	-- Primalist Pylon
							coord = { 24.0, 39.4, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Second Primalist Pylon marked
							provider = { "n", 191482 },	-- Primalist Pylon
							coord = { 23.0, 37.4, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Third Primalist Pylon marked
							provider = { "n", 191483 },	-- Primalist Pylon
							coord = { 21.4, 37.4, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66784, {	-- Starve the Storm
					sourceQuests = { 66333 },	-- Justice for Solethus
					provider = { "n", 191494 },	-- Khanam Matra Sares
					coord = { 25.2, 38.5, OHNAHRAN_PLAINS },	-- Follows You
				}),
				q(66337, {	-- Stormbreaker
					sourceQuests = {
						66335,	-- Deconstruct Additional Pylons
						66784,	-- Starve the Storm
					},
					provider = { "n", 191494 },	-- Khanam Matra Sarest
					coord = { 24.8, 35.0, OHNAHRAN_PLAINS },	-- Follows You
					groups = {
						objective(1, {	-- 0/1 Koroleth slain
							provider = { "n", 188180 },	-- Koroleth
							coord = { 22.4, 39.6, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Speak to Gerithus
							provider = { "n", 195136 },	-- Gerithus <Son of the Dream>
							coord = { 22.8, 40.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66336, {	-- The Isle of Emerald
					sourceQuests = { 66337 },	-- Stormbreaker
					provider = { "n", 188150 },	-- Merithra
					coord = { 25.7, 48.4, OHNAHRAN_PLAINS },
				}),
				q(66783, {	-- Renewal of Vows
					sourceQuests = { 66336 },	-- The Isle of Emerald
					provider = { "n", 188181 },	-- Merithra
					coord = { 22.1, 51.0, OHNAHRAN_PLAINS },
					groups = {
						objective(3, {	-- 0/1 Khanam Matra's offering accepted
							provider = { "n", 191208 },	-- Horn of the Khanam Matra
							coord = { 22.2, 51.0, OHNAHRAN_PLAINS },
						}),
						i(197672),	-- Emerald Shroud of Loyalty
						i(197375),	-- Renewed Proto-Drake: Curled Horns (MM!)
					},
				}),
				------ Continues in Azure Span ------
			}),
			header(HEADERS.AchCriteria, 16405.01, {	-- Taivan's Purpose
				q(67772, {	-- The Trouble with Taivan
					sourceQuests = { 66783 },	-- Renewal of Vows
					provider = { "n", 192621 },	-- Healer Selbekh
					coord = { 61.2, 40.0, OHNAHRAN_PLAINS },
					groups = {
						objective(3, {	-- 0/1 Pelt Bundle placed
							provider = { "o", 381549 },	-- Pelt Bundle Location
							coord = { 61.2, 39.9, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(67921, {	-- The Hunting Hound
					sourceQuests = { 67772 },	-- The Trouble with Taivan
					provider = { "n", 192629 },	-- Hunter Jadar
					coord = { 71.4, 49.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Talk to Taivan
							provider = { "n", 194292 },	-- Taivan
							coord = { 71.4, 49.4, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/5 Hunt dangerous beasts with Taivan
							providers = {
								{ "n", 193384 },	-- Plains Rockfang
								{ "n", 193386 },	-- Grazing Broadhoof
								{ "n", 193395 },	-- Mosshair Mammoth
								{ "n", 196097 },	-- Sandhoof Bruffalon
								{ "n", 193385 },	-- Broadhoof Bull
								{ "n", 193394 },	-- Mosshair Bull
								{ "n", 193407 },	-- Horned Plainstomper
								{ "n", 196096 },	-- Sandhoof Bull
							},
						}),
					},
				}),
				q(70989, {	-- Part of a Pack
					sourceQuests = { 67921 },	-- The Hunting Hound
					provider = { "n", 192629 },	-- Hunter Jadar
					coord = { 71.4, 49.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Ravenous Proto-Drake slain
							provider = { "n", 193145 },	-- Ravenous Proto-Drake
							coord = { 73.4, 48.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(68083, {	-- Try Again, Taivan!
					sourceQuests = { 70989 },	-- Part of a Pack
					provider = { "n", 192629 },	-- Hunter Jadar
					coord = { 71.4, 49.6, OHNAHRAN_PLAINS },
				}),
				q(68084, {	-- The Gentle Giant
					sourceQuests = { 68083 },	-- Try Again, Taivan!
					provider = { "n", 192621 },	-- Healer Selbekh
					coord = { 61.2, 40.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Talk to Taivan
							provider = { "n", 188247 },	-- Taivan
							coord = { 61.2, 40.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(68085, {	-- Shaping a Shepherd
					sourceQuests = { 68084 },	-- The Gentle Giant
					provider = { "n", 192633 },	-- Shepherd Tevatei
					coord = { 49.1, 41.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Talk to Taivan
							provider = { "n", 194292 },	-- Taivan
							coord = { 71.4, 49.4, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Chase Argali into pen
							provider = { "n", 196969 },	-- Aylaag Argali
							coord = { 48.6, 41.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(71022, {	-- Reign of the Ram
					sourceQuests = { 68085 },	-- Shaping a Shepherd
					provider = { "n", 192633 },	-- Shepherd Tevatei
					coord = { 49.1, 41.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Stubborn Ram confronted
							provider = { "n", 195849 },	-- Stubborn Ram
							coord = { 49.6, 39.6, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(68087, {	-- Danger in Daruukhan
					sourceQuests = { 71022 },	-- Reign of the Ram
					provider = { "n", 192633 },	-- Shepherd Tevatei
					coord = { 49.1, 41.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Talk to the Teerai Messenger
							provider = { "n", 193586 },	-- Teerai Messenger
							coord = { 49.0, 41.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69094, {	-- Saving Centaurs
					sourceQuests = { 68087 },	-- Danger in Daruukhan
					provider = { "n", 192621 },	-- Healer Selbekh
					coord = { 52.8, 29.8, OHNAHRAN_PLAINS },
					groups = {
						objective(5, {	-- 0/1 Move Heavy Beam
							provider = { "n", 196166 },	-- Heavy Beam
						}),
						objective(7, {	-- 0/1 Move Heavy Beam
							provider = { "n", 196167 },	-- Heavy Beam
						}),
						objective(9, {	-- 0/1 Speak to Selbekh to call Taivan if he is missing
							provider = { "n", 192621 },	-- Healer Selbekh
							coord = { 61.2, 40.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69095, {	-- Homeward Hound
					sourceQuests = { 69094 },	-- Saving Centaurs
					provider = { "n", 192621 },	-- Healer Selbekh
					coord = { 52.8, 29.8, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Talk to Taivan
							provider = { "n", 194292 },	-- Taivan
							coord = { 71.4, 49.4, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(69096, {	-- Taivan's Purpose
					sourceQuests = { 69095 },	-- Homeward Hound
					provider = { "n", 192621 },	-- Healer Selbekh
					coord = { 61.2, 40.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Try to Talk to Chimei
							provider = { "n", 193112 },	-- Chimei
							coord = { 53.0, 29.6, OHNAHRAN_PLAINS },
						}),
						i(198537),	-- Taivan's Trumpet (TOY!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16405.02, {	-- Initiate's Day Out
				q(65906, {	-- A Disgruntled Initiate
					sourceQuests = {
						65779,	-- Into the Plains
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 195302 },	-- Windsage Ordven
					coord = { 63.1, 34.1, OHNAHRAN_PLAINS },
					isBreadcrumb = true,
				}),
				q(65901, {	-- Sneaking Out
					sourceQuests = { 65906 },	-- A Disgruntled Initiate
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 56.3, 76.0, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/1 Wind totem 1
							provider = { "o", 377129 },	-- Wind Totem
							coord = { 57.0, 75.6, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Wind totem 2
							provider = { "o", 377130 },	-- Wind Totem
							coord = { 57.3, 76.3, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Wind totem 3
							provider = { "o", 377131 },	-- Wind Totem
							coord = { 56.6, 76.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65907, {	-- Favorite Fruit
					sourceQuests = { 65901 },	-- Sneaking Out
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 54.8, 66.4, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/6 Wild Bushfruit
							provider = { "i", 192743 },	-- Wild Bushfruit
						}),
					},
				}),
				q(65770, {	-- A Promise Is A Promise
					sourceQuests = { 65907 },	-- Favorite Fruit
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 54.8, 66.4, OHNAHRAN_PLAINS },
				}),
				q(65761, {	-- More Adventure Than Expected
					sourceQuests = { 65770 },	-- A Promise Is A Promise
					provider = { "n", 190022 },	-- Godoloto
					coord = { 52.1, 63.2, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Godoloto followed
							provider = { "n", 190022 },	-- Godoloto
							coord = { 51.0, 62.2, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Radiya found
							provider = { "n", 190014 },	-- Initiate Radiya
							coord = { 56.2, 77.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65711, {	-- Stealing Its Thunder
					sourceQuests = { 65761 },	-- More Adventure Than Expected
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 47.5, 54.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Storm Extractor slain
							provider = { "n", 190011 },	-- Storm Extractor
							coord = { 47.2, 56.6, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66676, {	-- Sneaking In
					sourceQuests = { 65711 },	-- Stealing Its Thunder
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 48.3, 56.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Return to Radiya in Ohn'iri Springs
							provider = { "n", 190014 },	-- Initiate Radiya
							coord = { 56.2, 77.0, OHNAHRAN_PLAINS },
						}),
						i(200277),	-- Embroidered Broadhoof Footwraps
						i(200275),	-- Geyserwalker Sandals
						i(200272),	-- Keratin-Reinforced Boots
						i(200274),	-- Spearbreaker Footguards
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16405.03, {	-- Lilac Ramble
				q(65899, {	-- Find Theramus
					sourceQuests = {
						66676,	-- Sneaking In
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					provider = { "n", 186303 },	-- Celina Crunchyleaves
					coord = { 25.1, 56.9, OHNAHRAN_PLAINS },
				}),
				q(65903, {	-- Can't Beat Fluffy
					sourceQuests = { 65899 },	-- Find Theramus
					provider = { "n", 186303 },	-- Celina Crunchyleaves
					coord = { 24.4, 63.0, OHNAHRAN_PLAINS },
					qi = 191134,	-- Versatile Longnet (PQI!)
					groups = {
						objective(1, {	-- 0/12 Glade Hoppers caught
							provider = { "n", 187473 },	-- Glade Hopper
							coord = { 23.2, 64.8, OHNAHRAN_PLAINS },
						}),
						i(191134),	-- Versatile Longnet
					},
				}),
				q(65900, {	-- Suspiciously Spiced Steak
					sourceQuests = { 65899 },	-- Find Theramus
					provider = { "n", 185726 },	-- Felina Starrunner
					coord = { 24.4, 63.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/2 Perfectly Tender Turtle Meat
							provider = { "i", 191085 },	-- Perfectly Tender Turtle Meat
							coord = { 22.2, 60.8, OHNAHRAN_PLAINS },
							cr = 186308,	-- Mud Snapper
						}),
						objective(2, {	-- 0/6 Reptilian Eggshell
							provider = { "i", 191084 },	-- Reptilian Eggshell
							coord = { 22.2, 60.8, OHNAHRAN_PLAINS },
							cr = 186308,	-- Mud Snapper
						}),
						objective(3, {	-- 0/15 Sourbloom
							provider = { "i", 191083 },	-- Sourbloom
						}),
					},
				}),
				q(65902, {	-- Food or Floof
					sourceQuests = {
						65903,	-- Can't Beat Fluffy
						65900,	-- Suspiciously Spiced Steak
					},
					provider = { "n", 185726 },	-- Felina Starrunner
					coord = { 24.4, 63.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Theramus fed
							provider = { "i", 192098 },	-- Herbed Turtle Meat
						}),
						objective(2, {	-- 0/1 Glade hoppers released
							provider = { "n", 186970 },	-- Place glade hoppers
							coord = { 24.8, 64.4, OHNAHRAN_PLAINS },
						}),
						i(191085),	-- Perfectly Tender Turtle Meat (QI!)
						i(191084),	-- Reptilian Eggshell (QI!)
						i(191083),	-- Sourbloom (QI!)
					},
				}),
				q(65905, {	-- More Than Weeds
					sourceQuests = { 65902 },	-- Food or Floof
					provider = { "n", 185726 },	-- Felina Starrunner
					coord = { 24.4, 63.1, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/100% Clear out the Lilac Ramble
							providers = {
								{ "n", 187872 },	-- Ashen Groveripper
								{ "n", 186321 },	-- Wrathful Orchid
								{ "n", 186456 },	-- Flyspawn Beetle
								{ "o", 376147 },	-- Creeping Dreadweed
							},
							coords = {
								{ 25.8, 61.0, OHNAHRAN_PLAINS },
								{ 24.4, 62.0, OHNAHRAN_PLAINS },
								{ 25.2, 60.0, OHNAHRAN_PLAINS },
								{ 24.4, 62.2, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(65937, {	-- Proof of Negligence
					sourceQuests = { 65902 },	-- Food or Floof
					provider = { "n", 186303 },	-- Celina Crunchyleaves
					coord = { 24.4, 63.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Decayed Flower
							provider = { "i", 191086 },	-- Decayed Flower
						}),
						objective(2, {	-- 0/1 Injured Cub
							provider = { "i", 201874 },	-- Injured Cub
						}),
						objective(3, {	-- 0/1 Pulsating Thorn
							provider = { "i", 191568 },	-- Pulsating Thorn
							coord = { 24.4, 62.0, OHNAHRAN_PLAINS },
							cr = 186321,	-- Wrathful Orchid
						}),
					},
				}),
				q(65904, {	-- Enough Is Enough
					sourceQuests = {
						65905,	-- More Than Weeds
						65937,	-- Proof of Negligence
					},
					provider = { "n", 186303 },	-- Celina Crunchyleaves
					coord = { 24.4, 63.0, OHNAHRAN_PLAINS },
					groups = {
						i(197890),	-- Embroidered Broadhoof Coat
						i(197886),	-- Geyserwalker Robes
						i(197894),	-- Keratin-Reinforced Harness
						i(197898),	-- Spearbreaker Chestguard
					},
				}),
				q(66011, {	-- In Memory of Ysera
					sourceQuests = { 65904 },	-- Enough Is Enough
					provider = { "n", 185726 },	-- Felina Starrunner
					coord = { 24.4, 64.0, OHNAHRAN_PLAINS },
					groups = {
						i(199693),	-- Memory of Ysera
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16405.04, {	-- Pinewood Post
				q(66680, {	-- Counting Sheep
					sourceQuests = { 65837 },	-- Trouble In The Pines
					provider = { "n", 190025 },	-- Scout Watu
					coord = { 81.0, 58.9, OHNAHRAN_PLAINS },
					qi = 193892,	-- Wish's Whistle (PQI!)
					groups = {
						objective(3, {	-- 0/5 Lost Argali saved
							provider = { "n", 190041 },	-- Lost Argali
							coord = { 81.6, 63.8, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Diced Meat
							cost = {{ "i", 193890, 1 }},	-- Diced Meat
						}),
						i(193892),	-- Wish's Whistle
					},
				}),
				q(66681, {	-- Tempests Abound
					sourceQuests = { 65837 },	-- Trouble In The Pines
					provider = { "n", 190024 },	-- Sentinel Olekk
					coord = { 81.0, 58.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/8 Stormtouched beasts slain
							providers = {
								{ "n", 191541 },	-- Craggy Stag
								{ "n", 191551 },	-- Insatiable Vulture
								{ "n", 191496 },	-- Pinehoof Doe
								{ "n", 191545 },	-- Insatiable Vulture
								{ "n", 191665 },	-- Rumbling Blackpaw
							},
						}),
					},
				}),
				q(65837, {	-- Trouble In The Pines
					sourceQuests = {
						65779,	-- Into the Plains
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 195524 },	-- Beastmaster Tirren
					coord = { 62.0, 41.8, OHNAHRAN_PLAINS },
					isBreadcrumb = true,
				}),
				q(66689, {	-- More Than a Rock
					sourceQuests = { 66681 },	-- Tempests Abound
					qs = 194031,	-- Stormtouched Shards (QS!)
					coord = { 82.9, 63.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Stormtouched Shards
							provider = { "i", 194031 },	-- Stormtouched Shards
							crs = {
								191496,	-- Pinehoof Doe
								191541,	-- Craggy Stag
								191545,	-- Insatiable Vulture
								191551,	-- Insatiable Vulture
								191665,	-- Rumbling Blackpaw
								193549,	-- Crazed Lost Argali
							},
						}),
					},
				}),
				q(66683, {	-- Last Resort Analysis
					sourceQuests = {
						66680,	-- Counting Sheep
						66681,	-- Tempests Abound
						66689,	-- More Than a Rock
					},
					provider = { "n", 190025 },	-- Scout Watu
					coord = { 81.0, 58.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Basaan inquired
							provider = { "n", 191392 },	-- Basaan <Skinning Trainer>
							coord = { 81.0, 59.4, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Nakeena inquired
							provider = { "n", 191622 },	-- Nakeena <Flight Master>
							coord = { 80.4, 57.8, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Sondo inquired
							provider = { "n", 191397 },	-- Sondo <Food & Drink>
							coord = { 80.6, 58.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65836, {	-- Show of Storm
					sourceQuests = { 66683 },	-- Last Resort Analysis
					provider = { "n", 190025 },	-- Scout Watu
					coord = { 81.0, 58.9, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/1 Stormed Blackpaw slain
							provider = { "n", 193827 },	-- Stormed Blackpaw
							coord = { 84.0, 60.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66684, {	-- Storm Chasing
					sourceQuests = { 65836 },	-- Show of Storm
					provider = { "n", 190025 },	-- Scout Watu
					coord = { 84.0, 60.7, OHNAHRAN_PLAINS },
					groups = {
						i(197893),	-- Embroidered Broadhoof Wristband
						i(197887),	-- Geyserwalker Bindings
						i(197896),	-- Keratin-Reinforced Wristguards
						i(197901),	-- Spearbreaker Vambraces
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16405.05, {	-- Elder Nazuun
					q(66687, {	-- Land of the Apex
						sourceQuests = {
							66201,	-- Hooves of War
							DF_ACCOUNT_CAMPAIGN_QUEST,
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 190164 },	-- Elder Nazuun
						coord = { 41.6, 56.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/10 Shadespinner's Web
								provider = { "i", 193207 },	-- Shadespinner's Web
								crs = {
									187672,	-- Rustfang Creeper
									190963,	-- Primal Shadespinner
									191083,	-- Spider Eggs
								},
							}),
							objective(2, {	-- 0/2 Slyvern Talon
								provider = { "i", 193206 },	-- Slyvern Talon
								crs = {
									191051,	-- Nimblewing Slyvern
									192938,	-- Nimblewing Striker
								},
							}),
							objective(3, {	-- 0/2 Thunderspine Scale
								providers = {
									{ "i", 193202 },	-- Thunderspine Scale
									{ "o", 380848 },	-- Hollow Reeds
								},
								coord = { 48.3, 51.5, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(66834, {	-- Rellen, the Learned
						sourceQuests = { 66687 },	-- Land of the Apex
						provider = { "n", 190164 },	-- Elder Nazuun
						coord = { 41.6, 56.7, OHNAHRAN_PLAINS },
						groups = {
							objective(5, {	-- 0/1 Shadespinner slain
								provider = { "n", 190963 },	-- Primal Shadespinner
								coord = { 40.2, 57.6, OHNAHRAN_PLAINS },
							}),
							objective(8, {	-- 0/1 Thunderspine slain
								provider = { "n", 190954 },	-- Primal Thunderspine
								coord = { 40.2, 57.6, OHNAHRAN_PLAINS },
							}),
							objective(11, {	-- 0/1 Slyvern slain
								provider = { "n", 190964 },	-- Primal Slyvern
								coord = { 40.2, 57.6, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(66688, {	-- Signs of the Wind
						sourceQuests = { 66201 },	-- Hooves of War
						provider = { "n", 190164 },	-- Elder Nazuun
						coord = { 41.6, 56.7, OHNAHRAN_PLAINS },
					}),
					q(70374, {	-- Himia, The Blessed
						sourceQuests = { 66688 },	-- Signs of the Wind
						provider = { "n", 190950 },	-- Himia, The Blessed
						coord = { 49.3, 49.4, OHNAHRAN_PLAINS },
					}),
						-- (Cont. Dungeon) --
			}),
			header(HEADERS.AchCriteria, 16405.06, {	-- The Eternal Kurgans
				q(66651, {	-- Up to No-khud
					sourceQuests = {
						66201,	-- Hooves of War
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 188224 },	-- Elder Yuvari
					coord = { 40.9, 61.6, OHNAHRAN_PLAINS },
					isBreadcrumb = true,
				}),
				q(66652, {	-- Return to Mender
					sourceQuests = { 66651 },	-- Up to No-khud
					provider = { "n", 188225 },	-- Initiate Zorig
					coord = { 39.1, 66.0, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/1 Exhumed Hunter's Spear
							providers = {
								{ "i", 192496 },	-- Exhumed Hunter's Spear
								{ "o", 377138 },	-- Exhumed Spear
							},
							coord = { 37.1, 65.4, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66654, {	-- Desecrator Annihilator
					sourceQuests = { 66652 },	-- Return to Mender
					provider = { "n", 188225 },	-- Initiate Zorig
					coord = { 39.1, 66.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/10 Desecrating centaur slain
							providers = {
								{ "n", 188511 },	-- Nokhud Desecrator
								{ "n", 189928 },	-- Ukhel Gravestirrer
							},
							coords = {
								{ 35.6, 68.0, OHNAHRAN_PLAINS },
								{ 35.2, 65.8, OHNAHRAN_PLAINS },
							},
						}),
						objective(3, {	-- 0/1 Karha, the Serene Wind
							provider = { "i", 198073 },	-- Karha, the Serene Wind
							crs = {
								188511,	-- Nokhud Desecrator
								189928,	-- Ukhel Gravestirrer
							},
						}),
						objective(4, {	-- 0/1 Josanak, the Certain Victory
							provider = { "i", 198074 },	-- Josanak, the Certain Victory
							crs = {
								188511,	-- Nokhud Desecrator
								189928,	-- Ukhel Gravestirrer
							},
						}),
						objective(5, {	-- 0/1 Tsegzaya, the Brambled Bow
							provider = { "i", 198075 },	-- Tsegzaya, the Brambled Bow
							crs = {
								188511,	-- Nokhud Desecrator
								189928,	-- Ukhel Gravestirrer
							},
						}),
					},
				}),
				q(66655, {	-- Reagents of De-Necromancy
					sourceQuests = { 66652 },	-- Return to Mender
					provider = { "n", 188225 },	-- Initiate Zorig
					coord = { 39.1, 66.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/4 Intact Skull
							provider = { "i", 191901 },	-- Intact Skull
							crs = {
								188510,	-- Risen Bakar
								189087,	-- Risen Ohuna
								198033,	-- Risen Spirit
								198652,	-- Risen Bakar
							},
						}),
						objective(2, {	-- 0/6 Clump of Sacred Soil
							providers = {
								{ "i", 193257 },	-- Clump of Sacred Soil
								{ "o", 376902 },	-- Disturbed Sacred Soil
							},
							coords = {
								{ 32.5, 68.3, OHNAHRAN_PLAINS },
								{ 33.0, 66.9, OHNAHRAN_PLAINS },
								{ 33.6, 68.8, OHNAHRAN_PLAINS },
								{ 34.0, 70.0, OHNAHRAN_PLAINS },
								{ 34.4, 65.8, OHNAHRAN_PLAINS },
								{ 34.4, 67.1, OHNAHRAN_PLAINS },
								{ 34.6, 68.3, OHNAHRAN_PLAINS },
								{ 35.2, 69.3, OHNAHRAN_PLAINS },
								{ 35.4, 65.3, OHNAHRAN_PLAINS },
								{ 35.6, 66.7, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(69936, {	-- Zambul, Head Vandal
					sourceQuests = {
						66654,	-- Desecrator Annihilator
						66655,	-- Reagents of De-Necromancy
					},
					provider = { "n", 189858 },	-- Initiate Zorig
					coord = { 33.8, 65.4, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Overseer Zambul slain
							provider = { "n", 191145 },	-- Overseer Zambul
							coord = { 35.6, 68.6, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66656, {	-- Definitely Eternal Slumber
					sourceQuests = { 69936 },	-- Zambul, Head Vandal
					provider = { "n", 189858 },	-- Initiate Zorig
					coord = { 33.8, 65.4, OHNAHRAN_PLAINS },
					qi = 194447,	-- Totem of Respite (PQI!)
					groups = {
						objective(1, {	-- 0/1 Cathan the Determined slain
							provider = { "n", 192224 },	-- Cathan the Determined
							coord = { 31.2, 69.0, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Zaphil the Defiant slain
							provider = { "n", 192223 },	-- Zaphil the Defiant
							coord = { 31.0, 70.6, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Ganmat the Wise slain
							provider = { "n", 192226 },	-- Ganmat the Wise
							coord = { 32.4, 69.8, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Dihar the Unyielding slain
							provider = { "n", 192225 },	-- Dihar the Unyielding
							coord = { 33.0, 71.0, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Cathan's Spirit Released
							provider = { "n", 192304 },	-- Cathan's Spirit Released
						}),
						objective(6, {	-- 0/1 Zaphil's Spirit Released
							provider = { "n", 192303 },	-- Zaphil's Spirit Released
						}),
						objective(7, {	-- 0/1 Ganmat's Spirit Released
							provider = { "n", 192302 },	-- Ganmat's Spirit Released
						}),
						objective(8, {	-- 0/1 Dihar's Spirit Released
							provider = { "n", 192301 },	-- Dihar's Spirit Released
						}),
						i(194447),	-- Totem of Respite
					},
				}),
				q(66657, {	-- And Stay Dead!
					sourceQuests = { 66656 },	-- Definitely Eternal Slumber
					provider = { "n", 193985 },	-- Initiate Zorig
					coord = { 31.4, 71.0, OHNAHRAN_PLAINS },	-- Follows you
					groups = {
						objective(1, {	-- 0/1 Tombcaller Arban slain
							provider = { "n", 190047 },	-- Tombcaller Arban
							coord = { 31.4, 70.8, OHNAHRAN_PLAINS },
						}),
						i(197892),	-- Embroidered Broadhoof Waistband
						i(197888),	-- Geyserwalker Cord
						i(197895),	-- Keratin-Reinforced Girdle
						i(197900),	-- Spearbreaker Belt
					},
				}),
					-- (Cont. Dungeon) --
			}),
			header(HEADERS.AchCriteria, 16405.07, {	-- Mudfin Village
				q(65951, {	-- Sole Supplier
					sourceQuests = { 65783 },	-- Welcome at Our Fire
					provider = { "n", 186653 },	-- Apprentice Ehri
					coord = { 84.4, 25.0, OHNAHRAN_PLAINS },
				}),
				q(65950, {	-- Thieving Gorlocs
					sourceQuests = { 65783 },	-- Welcome at Our Fire
					provider = { "n", 186650 },	-- Farrier Roscha
					coord = { 84.4, 25.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/30 Shikaar Supplies
							provider = { "i", 191541 },	-- Shikaar Supplies
							crs = {
								186669,	-- Mudfin Salamancer
								186679,	-- Mudfin Shaman
								186690,	-- Mudfin Mudrunner
							},
						}),
					},
				}),
				q(65955, {	-- A Centaur's Best Friend
					sourceQuests = {
						65951,	-- Sole Supplier
						65950,	-- Thieving Gorlocs
					},
					provider = { "n", 186649 },	-- Khasar
					coord = { 80.6, 30.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Free Khasar
							provider = { "o", 376278 },	-- Khasar's Cage
							coord = { 80.6, 30.8, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Free Baba
							provider = { "o", 376475 },	-- Baba's Cage
							coord = { 83.3, 32.4, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65954, {	-- Release the Hounds
					sourceQuests = {
						65951,	-- Sole Supplier
						65950,	-- Thieving Gorlocs
					},
					provider = { "n", 186649 },	-- Khasar
					coord = { 80.6, 30.7, OHNAHRAN_PLAINS },
					groups = {
						objective(3, {	-- 0/1 Batu's Collar
							provider = { "i", 191540 },	-- Batu's Collar
						}),
						objective(4, {	-- 0/1 Sarnai's Collar
							provider = { "i", 191539 },	-- Sarnai's Collar
						}),
						i(197960),	-- Bag of Biscuits
					},
				}),
				q(65953, {	-- The Ora-cull
					sourceQuests = {
						65951,	-- Sole Supplier
						65950,	-- Thieving Gorlocs
					},
					provider = { "n", 186649 },	-- Khasar
					coord = { 80.6, 30.7, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/4 Mudfin Totem
							provider = { "i", 191143 },	-- Mudfin Totem
							coords = {
								{ 81.2, 31.7, OHNAHRAN_PLAINS },
								{ 80.6, 30.8, OHNAHRAN_PLAINS },
							},
							cr = 186679,	-- Mudfin Shaman
						}),
					},
				}),
				q(65952, {	-- A Chief of Legends
					sourceQuests = {
						65955,	-- A Centaur's Best Friend
						65954,	-- Release the Hounds
						65953,	-- The Ora-cull
					},
					provider = { "n", 186649 },	-- Khasar
					coord = { 83.4, 32.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Chief Grrlgllmesh slain
							provider = { "n", 186678 },	-- Chief Grrlgllmesh <Mudfin Chieftain>
							coord = { 82.0, 31.4, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66006, {	-- Return to Roscha
					sourceQuests = { 65952 },	-- A Chief of Legends
					provider = { "n", 186649 },	-- Khasar
					coord = { 83.4, 32.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Supplies
							provider = { "o", 376534 },	-- Shikaar Supplies
							coord = { 83.5, 32.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66005, {	-- Medallion of a Fallen Friend
					-- sourceQuests = {  },	--
					qs = 191127,	-- Medallion of a Fallen Friend (QS!)
					coord = { 82.0, 31.4, OHNAHRAN_PLAINS },
				}),
				q(65949, {	-- The Sole Mender
					sourceQuests = { 66005 },	-- Medallion of a Fallen Friend
					provider = { "n", 186649 },	-- Khasar
					coord = { 83.4, 32.3, OHNAHRAN_PLAINS },
					groups = {
						i(192054),	-- Medallion of a Fallen Friend (QI!)
						i(197668),	-- Roscha's Band of Remembrance
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16405.08, {	-- Nelthazan Ruins
				q(70337, {	-- Emberwatch
					sourceQuests = { 65806 },	-- Maruukai
					provider = { "n", 195239 },	-- Windsage Kven
					coord = { 62.1, 36.4, OHNAHRAN_PLAINS },
					isBreadcrumb = true,
					groups = {
						i(199174),	-- Ohn'ir Wind Chimes (QI!)
					},
				}),
				q(65890, {	-- The Nelthazan Ruins
					sourceQuests = { 70337 },	-- Emberwatch
					provider = { "n", 190089 },	-- Telemancer Aerilyn
					coord = { 66.0, 25.1, OHNAHRAN_PLAINS },
					isBreadcrumb = true,
				}),
				q(65893, {	-- The Relic Inquiry
					sourceQuests = { 65890 },	-- The Nelthazan Ruins
					provider = { "n", 186300 },	-- Skyscribe Adenedal
					coord = { 64.0, 18.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/60 Nelthazan Artifact Fragments
							providers = {
								{ "i", 193375 },	-- Nelthazan Artifact Fragments
								{ "o", 377037 },	-- Waygate Rubble
							},
							coord = { 63.2, 14.6, OHNAHRAN_PLAINS },
							crs = {
								186319,	-- Tarasek Laborer
								186323,	-- Sundered Enforcer
								186354,	-- Sundered Runebinder
							},
						}),
					},
				}),
				q(65891, {	-- Tools of the Tirade
					sourceQuests = { 65890 },	-- The Nelthazan Ruins
					provider = { "n", 186300 },	-- Skyscribe Adenedal
					coord = { 64.0, 18.3, OHNAHRAN_PLAINS },
					qi = 193858,	-- Enchanted Tools (PQI!)
					groups = {
						objective(1, {	-- 0/5 Tools Deployed
							provider = { "o", 377037 },	-- Waygate Rubble
							coord = { 63.2, 14.6, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65895, {	-- Competing Company
					sourceQuests = {
						65893,	-- The Relic Inquiry
						65891,	-- Tools of the Tirade
					},
					provider = { "n", 186300 },	-- Skyscribe Adenedal
					coord = { 64.0, 18.3, OHNAHRAN_PLAINS },
					groups = {
						objective(2, {	-- 0/1 Map of Nelthazan Ruins
							provider = { "i", 193355 },	-- Map of Nelthazan Ruins
							coord = { 62.8, 18.6, OHNAHRAN_PLAINS },
							cr = 190598,	-- Tserasor the Preserver
						}),
						objective(3, {	-- 0/1 Shattered Ornament
							provider = { "i", 193357 },	-- Shattered Ornament
							coord = { 62.4, 18.4, OHNAHRAN_PLAINS },
							cr = 190307,	-- Sootscale the Indomitable
						}),
						objective(4, {	-- 0/1 Recruitment Roster
							providers = {
								{ "i", 198078 },	-- Recruitment Roster
								{ "o", 376113 },	-- Remains of Keskahz
							},
							coord = { 61.7, 18.7, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Orders from Sarkareth
							provider = { "i", 198079 },	-- Orders from Sarkareth
							coord = { 62.6, 16.4, OHNAHRAN_PLAINS },
							cr = 190278,	-- Malifron
						}),
					},
				}),
				q(66719, {	-- One Step Backwards
					sourceQuests = { 65895 },	-- Competing Company
					provider = { "n", 186300 },	-- Skyscribe Adenedal
					coord = { 62.1, 16.3, OHNAHRAN_PLAINS },
					classes = { EVOKER },
					races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
					groups = {
						objective(1, {	-- 0/1 Ancient Mana Gem
							provider = { "i", 198351 },	-- Ancient Mana Gem
						}),
						objective(2, {	-- 0/1 Ancient Mana Consumed
							provider = { "i", 193376 },	-- Adenedal's Tidy Purse
						}),
						i(193376, {	-- Adenedal's Tidy Purse (QI!)
							i(198351),	-- Ancient Mana Gem (QI!)
						}),
					},
				}),
				q(65898, {	-- Proto Problems
					sourceQuests = { 65895 },	-- Competing Company
					provider = { "n", 186300 },	-- Skyscribe Adenedal
					coord = { 62.1, 16.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 The Black Locus
							provider = { "i", 193601 },	-- The Black Locus
						}),
						objective(2, {	-- 0/1 Hypoxicron slain
							provider = { "n", 186334 },	-- Hypoxicron
							coord = { 60.8, 17.4, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66700, {	-- The Black Locus
					sourceQuests = { 65898 },	-- Proto Problems
					provider = { "n", 191154 },	-- Skyscribe Adenedal
					coord = { 66.3, 24.3, OHNAHRAN_PLAINS },
					qi = 198354,	-- The Black Locus (PQI!)
					groups = {
						i(200278),	-- Drake Archaeologist's Shawl
						i(197407),	-- Renewed Proto-Drake: Spiked Throat (MM!)
						i(198354),	-- The Black Locus
					},
				}),
			}),
			header(HEADERS.Item, 198821, bubbleDownSelf({ minReputation = { FACTION_MARUUK_CENTAUR, 25 } }, {	-- Divine Kiss of Ohn'ahra
				q(72512, {	-- A Whispering Breeze
					description = SPEAK_TO_GODOLOTO_TO_GET_THE_CLUES_THEN_DESCRIPTION,
					sourceQuests = { 66676 },	-- Sneaking In
					provider = { "n", 190022 },	-- Godoloto
					coord = { 56.5, 73.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/3 Stolen Breath of Ohn'ahra
							cost = {{ "i", 201929, 3 }},	-- 3x Stolen Breath of Ohn'ahra
						}),
						objective(2, {	-- 0/1 Exultant Incense+++
							cost = {{ "i", 191507, 1 }},	-- Exultant Incense+++
						}),
						objective(3, {	-- 0/1 Essence of Awakening
							cost = {{ "i", 201323, 1 }},	-- Essence of Awakening
						}),
						mount(395644),	-- Divine Kiss of Ohn'ahra (MOUNT!)
						ach(19461, {	-- Kissed by the Wind
							timeline = { ADDED_10_2_0 },
						}),
					},
				}),
			})),
			header(HEADERS.Item, 192799, bubbleDownSelf({ minReputation = { FACTION_MARUUK_CENTAUR, 9 } }, {	-- Lizi, Thunderspine Tramper
				q(71196, {	-- To Tame A Thunderspine
					sourceQuests = { 66676 },	-- Sneaking In
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 56.1, 77.0, OHNAHRAN_PLAINS },
					cost = {
						{ "c", DRAGON_SUPPLIES, 150 },
					},
					groups = {
						objective(1, {	-- 0/20 Fluorescent Fluid
							cost = {{ "i", 192615, 20 }},	-- 20x Fluorescent Fluid
						}),
					},
				}),
				q(71197, {	-- To Tame A Thunderspine
					sourceQuests = { 71196 },	-- To Tame A Thunderspine
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 56.1, 77.0, OHNAHRAN_PLAINS },
					cost = {
						{ "c", DRAGON_SUPPLIES, 150 },
					},
					groups = {
						objective(1, {	-- 0/20 High-Fiber Leaf
							cost = {{ "i", 192658, 20 }},	-- 20x High-Fiber Leaf
						}),
					},
				}),
				q(71198, {	-- To Tame A Thunderspine
					sourceQuests = { 71197 },	-- To Tame A Thunderspine
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 56.1, 77.0, OHNAHRAN_PLAINS },
					cost = {
						{ "c", DRAGON_SUPPLIES, 150 },
					},
					groups = {
						objective(1, {	-- 0/10 Thousandbite Piranha
							cost = {{ "i", 194966, 10 }},	-- 10x Thousandbite Piranha
						}),
					},
				}),
				q(71199, {	-- To Tame A Thunderspine
					sourceQuests = { 71197 },	-- To Tame A Thunderspine
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 56.1, 77.0, OHNAHRAN_PLAINS },
					cost = {
						{ "c", DRAGON_SUPPLIES, 150 },
					},
					groups = {
						objective(1, {	-- 0/20 Woolly Mountain Pelt
							cost = {{ "i", 192636, 20 }},	-- 20x Woolly Mountain Pelt
						}),
					},
				}),
				q(71195, {	-- To Tame A Thunderspine
					sourceQuests = { 71199 },	-- To Tame A Thunderspine
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 57.7, 72.3, OHNAHRAN_PLAINS },
					cost = {
						{ "c", DRAGON_SUPPLIES, 150 },
					},
					groups = {
						objective(1, {	-- 0/1 Meluun's Green Curry
							cost = {{ "i", 200598, 1 }},	-- Meluun's Green Curry
						}),
					},
				}),
				q(71209, {	-- Beast of the Plains
					sourceQuests = { 71195 },	-- To Tame A Thunderspine
					provider = { "n", 190014 },	-- Initiate Radiya
					coord = { 57.7, 72.3, OHNAHRAN_PLAINS },
					groups = {
						i(192799),	-- Lizi, Thunderspine Tramper (MOUNT!)
					},
				}),
			})),
			header(HEADERS.Item, 200597, {	-- Lover's Bouquet
				q(70739, {	-- Bloodlines, Sweets, and Teerai
					sourceQuests = {
						65806,	-- Maruukai
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 191924 },	-- Hunter Narman
					coord = { 63.6, 40.5, OHNAHRAN_PLAINS },
					groups = {
						objective(5, {	-- 0/1 Offering made
							provider = { "o", 381536 },	-- Cirrus Flowers
							coord = { 56.8, 38.9, OHNAHRAN_PLAINS },
						}),
						objective(6, {	-- 0/1 Honey Plum Tart
							provider = { "i", 199918 },	-- Honey Plum Tart
						}),
						objective(7, {	-- 0/8 Cirrus Flowers
							provider = { "i", 201044 },	-- Cirrus Flowers
						}),
					},
				}),
				q(70730, {	-- Shikaar Giver
					sourceQuests = { 65806 },	-- Maruukai
					provider = { "n", 190192 },	-- Windsage Dawa
					coord = { 62.8, 35.4, OHNAHRAN_PLAINS },
					groups = {
						objective(4, {	-- 0/1 Arbhog's Horns
							provider = { "i", 200258 },	-- Arbhog's Horns
							coord = { 57.2, 42.6, OHNAHRAN_PLAINS },
							cr = 196897,	-- Old Arbhog
						}),
						objective(5, {	-- 0/1 Yak Milk Pudding
							cost = {{ "i", 199919, 1 }},	-- Yak Milk Pudding
						}),
					},
				}),
				q(70721, {	-- After My Ohn Heart
					sourceQuests = {
						70739,	-- Bloodlines, Sweets, and Teerai
						70730,	-- Shikaar Giver
					},
					provider = { "n", 190192 },	-- Windsage Dawa
					coord = { 62.8, 35.4, OHNAHRAN_PLAINS },
					groups = {
						i(198105),	-- Recipe: Celebratory Cake (RECIPE!)
						i(200597),	-- Lover's Bouquet (TOY!)
					},
				}),
			}),
			header(HEADERS.Item, 193484, {	-- Pilot
				q(70062, {	-- Some Call Me Bug Catcher
					sourceQuests = {
						70220,	-- Shady Sanctuary
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 186503 },	-- Gracus
					coord = { 30.7, 58.0, OHNAHRAN_PLAINS },	-- Is Moving
					groups = {
						objective(1, {	-- 0/6 Flyspawn Beetle Parts
							provider = { "i", 198460 },	-- Flyspawn Beetle Parts
						}),
						-- i(198856),	-- Flyspawn Mandibles (QI!) TODO: wasn't able to loot myself from quest but wowhead have looting data
						i(198847),	-- Flyspawn Chitin (QI!)
						i(198848),	-- Flyspawn Thorax (QI!)
					},
				}),
				q(70069, {	-- Others Call Me Duck Herder
					sourceQuests = { 70062 },	-- Some Call Me Bug Catcher
					provider = { "n", 186503 },	-- Gracus
					coord = { 30.7, 58.0, OHNAHRAN_PLAINS },	-- Is Moving
					groups = {
						objective(1, {	-- 0/4 Ducklings fed
							providers = {
								{ "n", 194005 },	-- Moonshine
								{ "n", 194535 },	-- Firequackers
								{ "n", 194161 },	-- Pilot
								{ "n", 196479 },	-- Moonshine
								{ "n", 196480 },	-- Pilot
							},
						}),
						objective(2, {	-- 0/1 Pilot Fed
							provider = { "n", 194161 },	-- Pilot
							coord = { 30.6, 56.0, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Moonshine Fed
							provider = { "n", 194005 },	-- Moonshine
							coord = { 31.0, 56.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70070, {	-- But... I Am the Hero of Ducks
					sourceQuests = { 70069 },	-- Others Call Me Duck Herder
					provider = { "n", 186503 },	-- Gracus
					coord = { 30.7, 58.0, OHNAHRAN_PLAINS },	-- Is Moving
					groups = {
						i(193484),	-- Pilot (PET!)
					},
				}),
			}),
			header(HEADERS.Quest, 70444, {	-- The Fields of Ferocity
				q(70444, {	-- The Fields of Ferocity
					sourceQuests = {
						DF_ACCOUNT_CAMPAIGN_QUEST,
						65806,	-- Maruukai
					},
					sourceQuestNumRequired = 1,
					provider = { "o", 380902 },	-- Fields of Ferocity
					coord = { 62.3, 42.3, OHNAHRAN_PLAINS },
					isBreadcrumb = true,
				}),
				q(66459, {	-- The Field of Ferocity: Terror of the Swamp!
					sourceQuests = { 70444 },	-- The Fields of Ferocity
					provider = { "n", 188868 },	-- Gurgthock
					coord = { 53.2, 37.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Maneet slain
							provider = { "n", 188704 },	-- Maneet <Terror of the Swamp>
							coord = { 53.4, 38.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66460, {	-- The Field of Ferocity: Lord of Decay!
					sourceQuests = { 66459 },	-- The Field of Ferocity: Terror of the Swamp!
					provider = { "n", 188868 },	-- Gurgthock
					coord = { 53.2, 37.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Nightrot slain
							provider = { "n", 188707 },	-- Nightrot
							coord = { 53.4, 37.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66461, {	-- The Field of Ferocity: Foe from the Volcano!
					sourceQuests = { 66460 },	-- The Field of Ferocity: Lord of Decay!
					provider = { "n", 188868 },	-- Gurgthock
					coord = { 53.2, 37.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Ceeqa the Peacetaker slain
							provider = { "n", 188708 },	-- Ceeqa the Peacetaker
							coord = { 53.4, 37.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(66462, {	-- The Field of Ferocity: Lost in the Dream!
					sourceQuests = { 66461 },	-- The Field of Ferocity: Foe from the Volcano!
					provider = { "n", 188868 },	-- Gurgthock
					coord = { 53.2, 37.3, OHNAHRAN_PLAINS },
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
				q(66463, {	-- The Field of Ferocity: Elemental Revenge Round!
					sourceQuests = { 66462 },	-- The Field of Ferocity: Lost in the Dream!
					provider = { "n", 188868 },	-- Gurgthock
					coord = { 53.2, 37.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Primalist champion slain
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
				q(66464, {	-- The Field of Ferocity: Master of the Hunt!
					sourceQuests = { 66463 },	-- The Field of Ferocity: Elemental Revenge Round!
					provider = { "n", 188868 },	-- Gurgthock
					coord = { 53.2, 37.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Huntmaster Amaa defeated
							provider = { "n", 188715 },	-- Huntmaster Amaa <Champion of the Pit>
							coord = { 53.6, 38.0, OHNAHRAN_PLAINS },
						}),
						i(197691),	-- Amaa's Golden Mace
						i(197684),	-- Argali Shearing Blade
						i(197703),	-- Ceeqa's Toothpick
						i(197699),	-- Nokhud Skullcrusher
						i(269988),	-- Peacekeeper's Axe
						i(197677),	-- Plainswalking Stick
						i(197679),	-- Rockfang Uppercut
						i(197904),	-- Shikaar Hunting Knife
						i(197693),	-- Shikaar Hunter's Crossbow
						i(197690),	-- Staff of the Windsage
						i(197903),	-- Waterback Culling Axe
					},
				}),
			}),
			header(HEADERS.Achievement, 17546, {	-- A New Beginning
				timeline = { ADDED_10_0_7 },
				groups = {
					q(72591, {	-- A Debt That Must Be Paid
						provider = { "n", 202656 },	-- Mayla Highmountain
						coord = { 50.8, 58.6, VALDRAKKEN },
					}),
					q(72592, {	-- Scars from the Past
						sourceQuests = { 72591 },	-- A Debt That Must Be Paid
						provider = { "n", 199323 },	-- Baine Bloodhoof
						coord = { 66.6, 38.6, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Speak to the Khanam Matra
								provider = { "n", 181198 },	-- Khanam Matra Sarest
								coord = { 60.0, 37.5, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Speak to Sansok Khan
								provider = { "n", 195543 },	-- Sansok Khan
								coord = { 63.4, 41.4, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Speak to Scout Tomul
								provider = { "n", 191485 },	-- Scout Tomul
								coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(72593, {	-- A Tomul-tuous Beginning
						sourceQuests = { 72592 },	-- Scars from the Past
						provider = { "n", 199330 },	-- Scout Tomul
						coord = { 66.6, 38.7, OHNAHRAN_PLAINS },
					}),
					q(72662, {	-- Resupplying Supplies
						sourceQuests = { 72593 },	-- A Tomul-tuous Beginning
						provider = { "n", 202706 },	-- Scout Tomul
						coord = { 69.4, 47.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/40 Fresh Plains Meat
								provider = { "i", 202394 },	-- Fresh Plains Meat
								crs = {
									193384,	-- Plains Rockfang
									193385,	-- Broadhoof Bull
									193386,	-- Grazing Broadhoof
									193394,	-- Mosshair Bull
									193395,	-- Mosshair Mammoth
									193396,	-- Young Mosshair
									193407,	-- Horned Plainstomper
									193536,	-- Rockfang Cub
								},
							}),
						},
					}),
					q(72595, {	-- The Search for Bovan Windtotem
						sourceQuests = { 72593 },	-- A Tomul-tuous Beginning
						provider = { "n", 202707 },	-- Baine Bloodhoof
						coord = { 69.3, 47.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Bloody Axe
								providers = {
									{ "i", 202405 },	-- Bloody Axe
									{ "o", 385942 },	-- Bloody Axe
								},
								coord = { 71.4, 44.6, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Unique Headdress
								provider = { "i", 202415 },	-- Unique Headdress
								coord = { 72.8, 51.0, OHNAHRAN_PLAINS },
								cr = 200787,	-- Unidentified Tauren
							}),
							objective(3, {	-- 0/1 Tauren Necklace
								providers = {
									{ "i", 202414 },	-- Tauren Necklace
									{ "o", 385946 },	-- Discarded Necklace
								},
								coord = { 74.5, 53.4, OHNAHRAN_PLAINS },
							}),
							objective(4, {	-- 0/3 Windtotem Survivors saved
								providers = {
									{ "n", 202740 },	-- Windtotem Survivor
									{ "n", 202750 },	-- Windtotem Survivor
									{ "n", 202751 },	-- Windtotem Survivor
								},
								coords = {
									{ 71.8, 47.6, OHNAHRAN_PLAINS },
									{ 74.8, 48.2, OHNAHRAN_PLAINS },
									{ 76.4, 51.4, OHNAHRAN_PLAINS },
								},
							}),
						},
					}),
					q(74946, {	-- A Place of Refuge
						sourceQuests = {
							72662,	-- Resupplying Supplies
							72595,	-- The Search for Bovan Windtotem
						},
						provider = { "n", 202707 },	-- Baine Bloodhoof
						coord = { 69.3, 47.7, OHNAHRAN_PLAINS },
					}),
					q(72594, {	-- Delivering Bad News
						sourceQuests = { 74946 },	-- A Place of Refuge
						provider = { "n", 200492 },	-- Scout Tomul
						coord = { 73.3, 55.1, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Find the owner of the axe
								provider = { "n", 200699 },	-- Ironhoof
								coord = { 73.2, 56.4, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Find the owner of the necklace
								provider = { "n", 200698 },	-- Tam Windtotem
								coord = { 72.3, 57.2, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Find the owner of the headdress
								provider = { "n", 200700 },	-- Koya Windtotem
								coord = { 72.4, 55.5, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(72663, {	-- Pinewood Trail
						sourceQuests = { 72594 },	-- Delivering Bad News
						provider = { "n", 200831 },	-- Baine Bloodhoof
						coord = { 72.8, 55.8, OHNAHRAN_PLAINS },
					}),
					q(72600, {	-- A Proper Shikaar Send-Off
						sourceQuests = { 72663 },	-- Pinewood Trail
						provider = { "n", 200933 },	-- Scout Tomul
						coord = { 80.9, 57.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/15 Shikaar Banners planted
								providers = {
									{ "i", 203470 },	-- Shikaar Banners
									{ "n", 193839 },	-- Nokhud Dominator
									{ "n", 192367 },	-- Nokhud Galebringer
									{ "n", 193958 },	-- Nokhud Galebringer
									{ "n", 193840 },	-- Nokhud Raider
									{ "n", 193750 },	-- Primalist Stormsage
									{ "n", 192364 },	-- Windscale the Stormborn
								},
								coord = { 83.5, 54.8, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(72599, {	-- Joint Rescue Operation
						sourceQuests = { 72663 },	-- Pinewood Trail
						provider = { "n", 200932 },	-- Baine Bloodhoof
						coord = { 80.9, 57.6, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/6 Windtotem Captives freed
								provider = { "n", 200983 },	-- Windtotem Captive
								coords = {
									{ 83.2, 55.6, OHNAHRAN_PLAINS },
									{ 83.8, 53.6, OHNAHRAN_PLAINS },
									{ 84.6, 52.8, OHNAHRAN_PLAINS },
									{ 84.8, 55.8, OHNAHRAN_PLAINS },
									{ 86.0, 54.5, OHNAHRAN_PLAINS },
									{ 86.4, 53.4, OHNAHRAN_PLAINS },
								},
							}),
						},
					}),
					q(72601, {	-- Bovan's Last Hope
						sourceQuests = {
							72600,	-- A Proper Shikaar Send-Off
							72599,	-- Joint Rescue Operation
						},
						provider = { "n", 200938 },	-- Scout Tomul
						coord = { 87.2, 51.5, OHNAHRAN_PLAINS },
					}),
					q(72602, {	-- Optimistic Mystic
						sourceQuests = { 72601 },	-- Bovan's Last Hope
						provider = { "n", 199409 },	-- Windsage Boku
						coord = { 56.6, 73.8, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Strong Salamanther Heart
								provider = { "i", 203474 },	-- Strong Salamanther Heart
								coord = { 51.6, 72.0, OHNAHRAN_PLAINS },
								cr = 186705,	-- Geyser Salamanther
							}),
							objective(2, {	-- 0/8 Geyser Flower
								providers = {
									{ "i", 203473 },	-- Geyser Flower
									{ "o", 386398 },	-- Geyser Flower
								},
								coords = {
									{ 51.1, 75.7, OHNAHRAN_PLAINS },
									{ 51.4, 73.9, OHNAHRAN_PLAINS },
									{ 51.9, 72.8, OHNAHRAN_PLAINS },
									{ 52.2, 70.2, OHNAHRAN_PLAINS },
									{ 52.3, 71.6, OHNAHRAN_PLAINS },
									{ 53.4, 70.3, OHNAHRAN_PLAINS },
									{ 54.2, 71.5, OHNAHRAN_PLAINS },
									{ 54.5, 70.1, OHNAHRAN_PLAINS },
								},
							}),
						},
					}),
					q(72603, {	-- What Words Are Worth
						sourceQuests = { 72602 },	-- Optimistic Mystic
						provider = { "n", 199409 },	-- Windsage Boku
						coord = { 56.9, 71.6, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Items placed
								provider = { "o", 386402 },	-- Incense Burner
								coord = { 56.9, 71.6, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Vision witnessed
								providers = {
									{ "n", 199409 },	-- Windsage Boku
									{ "n", 201424 },	-- Baine Bloodhoof <High Chieftain>
									{ "n", 201425 },	-- Scout Tomul
								},
								coord = { 56.9, 71.6, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(72604, {	-- Desperate Rescue
						sourceQuests = { 72603 },	-- What Words Are Worth
						provider = { "n", 201424 },	-- Baine Bloodhoof
						coord = { 56.9, 71.6, OHNAHRAN_PLAINS },
					}),
					q(72605, {	-- Saving Bovan Windtotem
						sourceQuests = { 72604 },	-- Desperate Rescue
						provider = { "n", 201488 },	-- Baine Bloodhoof
						coord = { 38.1, 34.0, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Borrowed Potion of Invisibility used
								provider = { "i", 203685 },	-- Borrowed Potion of Invisibility
							}),
							objective(2, {	-- 0/1 Prisoner Transfer Notes found
								provider = { "o", 393963 },	-- Prisoner Transfer Notes
								coord = { 35.1, 36.5, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Interrogation Notes found
								provider = { "o", 393964 },	-- Interrogation Notes
								coord = { 35.1, 38.8, OHNAHRAN_PLAINS },
							}),
							objective(4, {	-- 0/1 Prisoner Update Notes found
								provider = { "o", 393965 },	-- Prisoner Update Notes
								coord = { 36.1, 40.7, OHNAHRAN_PLAINS },
							}),
							objective(5, {	-- 0/1 Bovan Windtotem found
								provider = { "n", 199556 },	-- Bovan Windtotem
								coord = { 33.2, 43.0, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(72606, {	-- See Red
						sourceQuests = { 72605 },	-- Saving Bovan Windtotem
						provider = { "n", 201516 },	-- Baine Bloodhoof
						coord = { 33.3, 42.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/100% Slay centaur within Nokhudon Hold
								providers = {
									{ "n", 201684 },	-- Nokhud Sentry
									{ "n", 201686 },	-- Nokhud Stormcaller
									{ "n", 201689 },	-- Nokhud Huntmaster
									{ "n", 201683 },	-- Ravenous Bloodbeak
									{ "n", 201687 },	-- Nokhud Wardog
									{ "n", 201685 },	-- Nokhud Brute
								},
							}),
						},
					}),
					q(72607, {	-- Old Hatreds
						sourceQuests = { 72606 },	-- See Red
						provider = { "n", 203204 },	-- Baine Bloodhoof
					}),
					q(72609, {	-- Case Closed
						sourceQuests = { 72607 },	-- Old Hatreds
						provider = { "n", 201530 },	-- Scout Tomul
						coord = { 33.4, 42.8, OHNAHRAN_PLAINS },
					}),
					q(72611, {	-- Letting Go
						sourceQuests = { 72609 },	-- Case Closed
						provider = { "n", 201566 },	-- Baine Bloodhoof
						coord = { 72.7, 56.1, OHNAHRAN_PLAINS },
					}),
					q(75258, {	-- A Final Word
						sourceQuests = { 72611 },	-- 72611
						provider = { "n", 203204 },	-- Baine Bloodhoof
						coord = { 72.7, 56.1, OHNAHRAN_PLAINS },
						groups = {
							i(203679, {	-- Ancestral Bloodhoof Totem
								races = { TAUREN, HIGHMOUNTAIN_TAUREN },
							}),
							i(204084, {	-- Ancestor's Might
								races = { TAUREN, HIGHMOUNTAIN_TAUREN },
							}),
							ach(17546),	-- A New Beginning
							i(203725),	-- Display of Strength (TOY!)
						},
					}),
				},
			}),
			header(HEADERS.Spell, 375232, {	-- Emerald Dream
				timeline = { ADDED_10_1_7 },
				groups = {
					q(76982, {	-- A Sentinel's Summon
						timeline = { REMOVED_10_2_0 },
						maps = { VALDRAKKEN },
					}),
					q(75918, {	-- Fire Season
						sourceQuests = {
							-- #if AFTER 11.2.7
							91695,	-- Tracking Down Incarnates
							-- #else
							76982,	-- A Sentinel's Summon
							-- #endif
						},
						provider = { "n", 205067 },	-- Shandris Feathermoon
						coord = { 50.3, 52.8, VALDRAKKEN },
					}),
					-- These first two quests can be accepted in any order, but accepting one will change the creatureID of Shandris.
					q(75919, {	-- Dousing the Wards
						sourceQuests = { 75918 },	-- Fire Season
						qgs = {
							205068,	-- Shandris Feathermoon
							205134,	-- Shandris Feathermoon
						},
						coord = { 18.6, 79.8, OHNAHRAN_PLAINS },
					}),
					q(75920, {	-- Eyes of Fire
						sourceQuests = { 75918 },	-- Fire Season
						qgs = {
							205068,	-- Shandris Feathermoon
							205134,	-- Shandris Feathermoon
						},
						coord = { 18.6, 79.8, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/8 Fyrakk's forces slain
								providers = {
									{ "n", 205138 },	-- Burning Flamespeaker
									{ "n", 205140 },	-- Blazing Overseer
								},
								coords = {
									{ 18.8, 80.2, OHNAHRAN_PLAINS },
									{ 18.8, 80.6, OHNAHRAN_PLAINS },
								},
							}),
							objective(2, {	-- 0/4 Halfway
								providers = {
									{ "n", 205138 },	-- Burning Flamespeaker
									{ "n", 205140 },	-- Blazing Overseer
								},
								coords = {
									{ 18.8, 80.2, OHNAHRAN_PLAINS },
									{ 18.8, 80.6, OHNAHRAN_PLAINS },
								},
							}),
						},
					}),
					q(75921, {	-- Through the Flames
						sourceQuests = {
							75919,	-- Dousing the Wards
							75920,	-- Eyes of Fire
						},
						provider = { "n", 205892 },	-- Shandris Feathermoon
						groups = {
							i(206598),	-- Smoldering Blossom (QI!)
						},
					}),
					q(75922, {	-- Inflammatory Information
						sourceQuests = { 75921 },	-- Through the Flames
						provider = { "n", 205134 },	-- Shandris Feathermoon
						coord = { 21.8, 77.4, OHNAHRAN_PLAINS },
						groups = {
							objective(2, {	-- 0/1 Larodar defeated
								provider = { "n", 205136 },	-- Larodar, Keeper of the Flame
								coord = { 21.8, 76.2, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(75923, {	-- Raise the Alarm
						sourceQuests = { 75922 },	-- Inflammatory Information
						provider = { "n", 205142 },	-- Shandris Feathermoon
						coord = { 21.7, 77.0, OHNAHRAN_PLAINS },
						groups = {
							i(206353),	-- Sentinel's Whistle (QI!)
						},
					}),
				},
			}),
			------ Miscellaneous ------
			q(70155, {	-- Look, Listen, and Breathe
				provider = { "n", 194282 },	-- Threshrak
				coord = { 34.1, 59.4, OHNAHRAN_PLAINS },
				classes = { EVOKER },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				groups = {
					i(198450),	-- Old Crabshell (QI!)
					i(198456),	-- Oliveye Fry (QI!)
					i(198455, {	-- Tangled Roots (QI!)
						sourceID = 181708,
						collectible = false,
					}),
				},
			}),
			q(70319, {	-- Nergazurai
				sourceQuests = { 65783 },	-- Welcome at Our Fire
				provider = { "n", 194904 },	-- Muqur Rain-Touched
				coord = { 84.5, 25.3, OHNAHRAN_PLAINS },
				groups = {
					objective(1, {	-- 0/1 Ottuk Heart
						provider = { "i", 198792 },	-- Ottuk Heart
						crs = {
							189490,	-- Giant Ottuk Whomper
							192854,	-- Clearwater Ottuk
							197097,	-- River Ottuk
							198203,	-- Sunbathing Ottuk
						},
					}),
					objective(2, {	-- 0/1 Rockfang Femur
						provider = { "i", 198793 },	-- Rockfang Femur
						crs = {
							185903,	-- Ravenous Rockfang
							187452,	-- Rockfang Skulker
							188274,	-- Sutaan
							193384,	-- Plains Rockfang
							195906,	-- Amberpelt Hunter
						},
					}),
					objective(3, {	-- 0/1 Hornstrider Scale
						provider = { "i", 198795 },	-- Hornstrider Scale
						crs = {
							188089,	-- Swift Hornstrider
							190909,	-- Swift Hornstrider
							193301,	-- Aggressive Hornstrider
							193308,	-- Hornstrider Chick
							195905,	-- Hornstrider Runner
							214217,	-- Hornstrider Chick
						},
					}),
					objective(4, {	-- 0/1 Vulture Gizzard
						provider = { "i", 198794 },	-- Vulture Gizzard
						crs = {
							190943,	-- Ravine Vulture
							193313,	-- Watching Corpsewing
						},
					}),
				},
			}),
			q(66226, {	-- Emotional Support Companions
				provider = { "n", 187796 },	-- Initiate Kittileg
				coord = { 47.0, 71.2, OHNAHRAN_PLAINS },
				groups = {
					objective(1, {	-- 0/1 Raidu the Rabbit
						provider = { "i", 193059 },	-- Raidu the Rabbit
					}),
					objective(2, {	-- 0/1 Taichek the Timbertooth
						provider = { "i", 193062 },	-- Taichek the Timbertooth
					}),
					objective(3, {	-- 0/1 Dumen the Duckling
						provider = { "i", 193061 },	-- Dumen the Duckling
					}),
					objective(4, {	-- 0/1 Ongke the Ottuk
						provider = { "i", 193060 },	-- Ongke the Ottuk
					}),
					i(198039),	-- Rock of Appreciation (TOY!)
				},
			}),
			q(71027, {	-- WANTED: Mara'nar the Thunderous
				sourceQuests = {
					66201,	-- Hooves of War
					DF_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "o", 381701 },	-- WANTED: Mara'nar the Thunderous
				coord = { 39.6, 56.4, OHNAHRAN_PLAINS },
				groups = {
					objective(1, {	-- 0/1 Mara'nar's Thunderous Plate
						provider = { "i", 200270 },	-- Mara'nar's Thunderous Plate
						coord = { 42.2, 47.2, OHNAHRAN_PLAINS },
						cr = 196913,	-- Mara'nar the Thunderous
					}),
				},
			}),
			q(70985, {	-- The Lonely Scout
				provider = { "n", 195489 },	-- Scout Santuun
				coord = { 34.2, 54.0, OHNAHRAN_PLAINS },
				groups = {
					objective(1, {	-- 0/2 Speak to Sisters of the Garden
						provider = { "n", 186510 },	-- Sister of the Garden
						coord = { 29.6, 56.6, OHNAHRAN_PLAINS },
					}),
					objective(2, {	-- 0/1 Speak to Erynna
						provider = { "n", 196718 },	-- Erynna
						coord = { 29.4, 56.6, OHNAHRAN_PLAINS },
					}),
				},
			}),
			q(72063, {	-- Return Yennu's Toy Boat
				qs = 200876,	-- Yennu's Toy Boat (QS!)
				coord = { 52.0, 58.3, OHNAHRAN_PLAINS },
				groups = {
					i(200878),	-- Wheeled Floaty Boaty Controller (TOY!)
				},
			}),
			q(70368, {	-- Occupation Examination
				description = THIS_QUEST_REQUIRES_THAT_YOU_HAVE_NO_PRIMARY_DESCRIPTION,
				provider = { "n", 192498 },	-- Hephaesta
				coord = { 71.8, 78.7, OHNAHRAN_PLAINS },
			}),
			q(70370, {	-- Occupation Examination
				description = THIS_QUEST_REQUIRES_THAT_YOU_HAVE_AT_LEAST_DESCRIPTION,
				provider = { "n", 192498 },	-- Hephaesta
				coord = { 71.8, 78.7, OHNAHRAN_PLAINS },
			}),
			n(BONUS_OBJECTIVES, {	-- All of these are One-Time
				-- #if AFTER MID
				description = HOUSING_ENDEAVORS_E_G_THE_MARUUKAI_ENDEAVOR_CAN_DESCRIPTION,
				-- #endif
				groups = {
					q(69968, {	-- Prozela Galeshot
						provider = { "n", 193669 },	-- Prozela Galeshot
						coord = { 59.9, 66.9, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Prozela Galeshot slain
								provider = { "n", 193669 },	-- Prozela Galeshot <Stormcaller Headmaster>
								coord = { 59.8, 66.8, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(69851, {	-- Ripsaw the Stalker
						provider = { "n", 193153 },	-- Ripsaw the Stalker
						coord = { 26.3, 65.4, OHNAHRAN_PLAINS },
					}),
					q(70783, {	-- Skaara
						provider = { "n", 192949 },	-- Skaara
						coord = { 44.9, 49.2, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Skaara slain
								provider = { "n", 192949 },	-- Skaara
								coord = { 45.0, 49.0, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(69837, {	-- Sunscale Behemoth
						provider = { "n", 193133 },	-- Sunscale Behemoth
						coord = { 63.2, 48.6, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Sunscale Behemoth slain
								provider = { "n", 193133 },	-- Sunscale Behemoth
								coord = { 63.2, 48.6, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(69852, {	-- Territorial Coastling
						provider = { "n", 193163 },	-- Territorial Coastling
						coord = { 22.7, 67.6, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Territorial Coastling slain
								provider = { "n", 193163 },	-- Territorial Coastling
								coord = { 23.0, 66.6, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(65892, {	-- The Sundered Asunder
						description = YOU_MUST_BE_AT_LEAST_LEVEL_FOR_THIS_DESCRIPTION,
						-- sourceQuests = {  },	--
						coord = { 64.0, 17.8, OHNAHRAN_PLAINS },
						lockCriteria = { 1, "lvl", 71 },
						groups = {
							objective(1, {	-- 0/100% Disrupt the Reclaimers
								providers = {
									{ "n", 186319 },	-- Tarasek Laborer
									{ "n", 186323 },	-- Sundered Enforcer
									{ "n", 186354 },	-- Sundered Runebinder
									{ "n", 190598 },	-- Tserasor the Preserver
									{ "n", 190307 },	-- Sootscale the Indomitable
									{ "n", 190278 },	-- Malifron
								},
							}),
						},
					}),
					q(66421, {	-- The Storm Scar
						sourceQuests = { 66331 },	-- The Primalist Front
						coord = { 25.7, 40.5, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/100% Eliminate enemy forces
								providers = {
									{ "n", 188341 },	-- Nokhud Warmonger
									{ "n", 187843 },	-- Stormbound Colossus
									{ "n", 191259 },	-- Primalist Storm-Summoner
									{ "n", 188343 },	-- Primalist Stormsurger
									{ "n", 191221 },	-- Nokhud Skirmisher
									{ "n", 191233 },	-- Invading Stormling
									{ "n", 191434 },	-- Summoned Storm Elemental
									{ "n", 191235 },	-- Invading Storm Elemental
									{ "n", 191229 },	-- Primalist Stormfury
									{ "n", 191227 },	-- Nokhud Spearman
								},
							}),
						},
					}),
					q(66970, {	-- Ty'foon the Ascended
						provider = { "n", 191354 },	-- Ty'foon the Ascended
						coord = { 26.1, 34.2, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Ty'foon the Ascended slain
								provider = { "n", 191354 },	-- Ty'foon the Ascended
								coord = { 26.0, 34.2, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(72364, {	-- Zarizz
						provider = { "n", 193140 },	-- Zarizz
						coord = { 30.3, 62.1, OHNAHRAN_PLAINS },
						isDaily = true,
						-- Note: this is not a one time quest according to Errors reports.
						groups = {
							objective(1, {	-- 0/1 Zarizz slain
								provider = { "n", 193140 },	-- Zarizz
								coord = { 30.2, 62.2, OHNAHRAN_PLAINS },
							}),
						},
					}),
				},
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(OHNAHRAN_PLAINS, {
			n(ACHIEVEMENTS, {
				q(72610, {timeline = {ADDED_10_0_7}}),	-- After getting the achievement "A New Beginning"
			}),
			n(QUESTS, {
				q(73701),	-- triggered during 'Unwelcome Outsider' (questID 66021) (spellID 399693)
				q(71203),	-- daily lockout for 'To Tame A Thunderspine' series
				q(70724),	-- triggered during 'The Calm Before the Storm' (spellID 419065)
				q(70749),	-- triggered when looting the talisman off windsage garuman (spellID 387958)
				q(70505),	-- triggered when talking to Tigari Khan after looting the talisman off windsage garuman (spellID 386172)
				q(72064),	-- triggered when receiving toy from Yennu
				q(66887),	-- Choose Trophy from First Hunt (Renewal of Vows 66783)
				q(66888),	-- Choose Blood (Renewal of Vows 66783)
				q(66889),	-- Choose Eagle Feather (Renewal of Vows 66783)
				q(69867),	-- Stay and Listen Merithra 18.7,51.6 (LQ 70928)
				q(66505),	-- triggered when talking to Ranger Bolor and giving them Batu's Collar (spellID 372100)
				q(66512),	-- triggered when talking to Hunter Zaya and giving her Sarnai's Collar (spellID 372102)
				-- q(70141),	-- Triggered when killed Skaara
				q(73904),	-- Completed after killing Bloodgullet (NPC 193254)
			}),
		}),
	}),
}));
