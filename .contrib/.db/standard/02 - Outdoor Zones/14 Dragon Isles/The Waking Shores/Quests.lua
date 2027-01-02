---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local TO_OBTAIN_THIS_QUEST_YOU_MUST_ENTER_THE_DESCRIPTION = createLocalizationString({
	readable = "To obtain this quest, you must enter the vault located at 27, 61. Once inside, head dow...",
	constant = "TO_OBTAIN_THIS_QUEST_YOU_MUST_ENTER_THE_DESCRIPTION",
	export = true,
	text = {
		en = "To obtain this quest, you must enter the vault located at 27, 61. Once inside, head down the stairs and take a left, and then another left into the room. This room will have a bookshelf on it with the item to start this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要获得此任务，你必须进入位于27, 61的宝库。进入后沿楼梯下去，左转，再左转进入房间。房间里的书架上放着开始此任务所需的物品。",
		-- TODO: tw = "",
	},
});
local TALK_TO_EMILIA_BELLOCQ_AND_CHOSE_HER_DIALOGUE_DESCRIPTION = createLocalizationString({
	readable = "Talk to Emilia Bellocq and chose her dialogue option to complete this quest and unlock...",
	constant = "TALK_TO_EMILIA_BELLOCQ_AND_CHOSE_HER_DIALOGUE_DESCRIPTION",
	export = true,
	text = {
		en = "Talk to Emilia Bellocq and chose her dialogue option to complete this quest and unlock the objects required to complete achievement Fragments of History",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与艾米莉亚·贝洛克交谈并选择她的对话选项，完成任务并解锁完成成就“历史碎片”所需的物品。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THE_WAKING_SHORES, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 16334, {	-- Waking Hope
				------ Prologue ------
				q(70197, {	-- The Call of the Isles [A]
					timeline = { REMOVED_TWW_LAUNCH },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
				}),
				q(70198, {	-- The Call of the Isles [H]
					timeline = { REMOVED_TWW_LAUNCH },
					maps = { ORGRIMMAR },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				q(67700, {	-- To The Dragon Isles! [A]
					sourceQuests = {
						66596,	-- Whispers in the Winds [A]
						70197,	-- The Call of the Isles [A]
					},
					provider = { "n", 189077 },	-- Toddy Whiskers
					coord = { 22.7, 55.6, STORMWIND_CITY },
					races = ALLIANCE_ONLY,
				}),
				q(65444, {	-- To the Dragon Isles! [H]
					sourceQuests = {
						65439,	-- Whispers on the Winds [H]
						70198,	-- The Call of the Isles [H]
					},
					provider = { "n", 197279 },	-- Naleidea Rivergleam
					coord = { 55.8, 12.7, DUROTAR },
					races = HORDE_ONLY,
				}),
				q(70122, {	-- Explorers in Peril [A]
					sourceQuests = { 67700 },	-- To The Dragon Isles! [A]
					provider = { "n", 189022 },	-- Toddy Whiskers
					coord = { 82.1, 31.9, THE_WAKING_SHORES },
					races = ALLIANCE_ONLY,
				}),
				q(65452, {	-- Explorers in Peril [H]
					sourceQuests = { 65444 },	-- To the Dragon Isles! [H]
					provider = { "n", 184841 },	-- Naleidea Rivergleam
					coord = { 80.6, 27.6, THE_WAKING_SHORES },
					races = HORDE_ONLY,
				}),
				q(70124, {	-- Practice Materials [A]
					sourceQuests = { 67700 },	-- To The Dragon Isles! [A]
					provider = { "n", 189021 },	-- Thaelin Darkanvil
					coord = { 82.1, 31.9, THE_WAKING_SHORES },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/12 Primal Proto-Whelp Scale
							provider = { "i", 198398 },	-- Primal Proto-Whelp Scale
							crs = {
								193876,	-- Primal Proto-Whelp
								195577,	-- Primal Proto-Whelp
							},
						}),
					},
				}),
				q(65451, {	-- Practice Materials [H]
					sourceQuests = { 65444 },	-- To the Dragon Isles! [H]
					provider = { "n", 184844 },	-- Boss Magor
					coord = { 80.6, 27.7, THE_WAKING_SHORES },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/20 Primal Proto-Whelp Scale
							provider = { "i", 189565 },	-- Primal Proto-Whelp Scale
							crs = {
								184862,	-- Primal Proto-Whelp
								195597,	-- Primal Proto-Whelp
								198193,	-- Trapped Proto-Whelp
							},
						}),
					},
				}),
				q(70123, {	-- Primal Pests [A]
					sourceQuests = { 67700 },	-- To The Dragon Isles! [A]
					provider = { "n", 189035 },	-- Scalecommander Azurathel
					coord = { 82.2, 31.8, THE_WAKING_SHORES },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/8 Primal Proto-drakes slain
							providers = {
								{ "n", 193806 },	-- Primal Proto-Drake
								{ "n", 193816 },	-- Primal Proto-Drake
								{ "n", 190073 },	-- Primal Proto-Dragon
								{ "n", 193811 },	-- Primal Proto-Drake
								{ "n", 195241 },	-- Primal Proto-Drake
							},
						}),
					},
				}),
				q(65453, {	-- Primal Pests [H]
					sourceQuests = { 65444 },	-- To the Dragon Isles! [H]
					provider = { "n", 184859 },	-- Scalecommander Cindrethresh
					coord = { 80.7, 27.6, THE_WAKING_SHORES },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/8 Primal Proto-drakes slain
							providers = {
								{ "n", 184869 },	-- Primal Proto-Drake
								{ "n", 190056 },	-- Primal Proto-Drake
								{ "n", 195639 },	-- Primal Proto-Drake
							},
							coords = {
								{ 80.2, 26.2, THE_WAKING_SHORES },
								{ 79.8, 28.0, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(70125, {	-- Where is Wrathion? [A]
					sourceQuests = {
						70122,	-- Explorers in Peril [A]
					},
					provider = { "n", 187251 },	-- Toddy Whiskers
					coord = { 76.6, 33.6, THE_WAKING_SHORES },
					races = ALLIANCE_ONLY,
				}),
				q(69910, {	-- Where is Wrathion? [H]
					sourceQuests = {
						65452,	-- Explorers in Peril [H]
					},
					provider = { "n", 184870 },	-- Naleidea Rivergleam
					coord = { 76.6, 33.6, THE_WAKING_SHORES },
					races = HORDE_ONLY,
				}),
				q(69911, {	-- Excuse the Mess
					sourceQuests = {
						70125,	-- Where is Wrathion? [A]
						69910,	-- Where is Wrathion? [H]
					},
					provider = { "n", 193362 },	-- Sendrax
					coord = { 76.6, 33.7, THE_WAKING_SHORES },
				}),
				q(69912, {	-- My First Real Emergency!
					sourceQuests = {
						69911,	-- Excuse the Mess
						70123,	-- Primal Pests [A]
						65453,	-- Primal Pests [H]
						70124,	-- Practice Materials [A]
						65451,	-- Practice Materials [H]
					},
					provider = { "n", 193362 },	-- Sendrax
					coord = { 76.6, 33.7, THE_WAKING_SHORES },
				}),
				q(69914, {	-- The Djaradin Have Awoken
					sourceQuests = { 69912 },	-- My First Real Emergency!
					provider = { "n", 193372 },	-- Majordomo Selistra
					coord = { 76.6, 33.7, THE_WAKING_SHORES },
				}),
				------ Chapter 1 ------
				q(65760, {	-- Reporting for Duty
					sourceQuests = { 69914 },	-- The Djaradin Have Awoken
					provider = { "n", 193363 },	-- Sendrax
					coord = { 76.3, 34.4, THE_WAKING_SHORES },
				}),
				q(65990, {	-- Deliver Whelps From Evil
					sourceQuests = { 65760 },	-- Reporting for Duty
					provider = { "n", 186584 },	-- Commander Lethanak
					coord = { 71.2, 40.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/4 Whimpering Whelplings saved
							provider = { "n", 194231 },	-- Whimpering Whelpling
							coord = { 71.0, 46.6, THE_WAKING_SHORES },
						}),
					},
				}),
				q(65989, {	-- Invader Djaradin
					sourceQuests = { 65760 },	-- Reporting for Duty
					provider = { "n", 186584 },	-- Commander Lethanak
					coord = { 71.2, 40.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/6 Djaradin slain
							providers = {
								{ "n", 186567 },	-- Qalashi Djaradin
								{ "n", 186662 },	-- Qalashi Djaradin
								{ "n", 195032 },	-- Qalashi Djaradin
								{ "n", 186572 },	-- Qalashi Djaradin
								{ "n", 188296 },	-- Qalashi Djaradin
								{ "n", 191833 },	-- Qalashi Scavenger
							},
						}),
						i(194401),	-- Expedition Guard's Chestguard
						i(194402),	-- Expedition Mercenary's Hauberk
						i(194400),	-- Expedition Researcher's Vestments
						i(194403),	-- Field Scout's Vest
					},
				}),
				q(65991, {	-- Time for a Reckoning
					sourceQuests = {
						65990,	-- Deliver Whelps From Evil
						65989,	-- Invader Djaradin
					},
					provider = { "n", 186584 },	-- Commander Lethanak
					coord = { 71.2, 40.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Wrathion met at Scalecracker Keep
							provider = { "n", 186640 },	-- Wrathion <The Black Prince>
							coord = { 66.4, 34.8, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Commander Lethanak slain
							provider = { "n", 186584 },	-- Commander Lethanak <Leader of the Shrineguard>
							coord = { 71.2, 40.8, THE_WAKING_SHORES },
						}),
					},
				}),
				q(65992, {	-- Blacktalon Intel
					sourceQuests = { 65991 },	-- Time for a Reckoning
					provider = { "n", 186640 },	-- Wrathion
					coord = { 66.4, 35.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Talonstalker Kavia consulted
							provider = { "n", 188299 },	-- Talonstalker Kavia
							coord = { 63.0, 33.4, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Left consulted
							provider = { "n", 190563 },	-- Left <Blacktalon Bodyguard>
							coord = { 63.4, 28.8, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Right consulted
							provider = { "n", 190564 },	-- Right <Blacktalon Bodyguard>
							coord = { 65.0, 29.4, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Come to Wrathion
							provider = { "n", 194772 },	-- Wrathion <The Black Prince>
							coord = { 62.6, 33.0, THE_WAKING_SHORES },
						}),
					},
				}),
				q(65993, {	-- Killjoy
					sourceQuests = { 65991 },	-- Time for a Reckoning
					provider = { "n", 186640 },	-- Wrathion
					coord = { 66.4, 35.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Meatgrinder Sotok slain
							provider = { "n", 186777 },	-- Meatgrinder Sotok
							coord = { 63.0, 29.4, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Come to Wrathion
							provider = { "n", 194772 },	-- Wrathion <The Black Prince>
							coord = { 62.6, 33.0, THE_WAKING_SHORES },
						}),
						i(194389),	-- Brush-Clearing Axe
						i(194392),	-- Expedition Defender's Blade
						i(194378),	-- Explorer's Belt Knife
						i(194374),	-- Explorers' League Rifle
						i(194375),	-- Explorer's Short Sword
						i(194373),	-- Field Explorer's Stave
						i(194394),	-- Persistent Threat Cleaver
						i(194377),	-- Reliquary Dissection Knife
						i(198488),	-- Staff of Discovery
					},
				}),
				q(65995, {	-- The Obsidian Citadel
					sourceQuests = {
						65992,	-- Blacktalon Intel
						65993,	-- Killjoy
					},
					qs = 193874,	-- Qalashi Plans (QS!)
					coord = { 63.1, 29.5, THE_WAKING_SHORES },
				}),
				q(65996, {	-- Veteran Reinforcements
					sourceQuests = { 65995 },	-- The Obsidian Citadel
					provider = { "n", 186767 },	-- Majordomo Selistra
					coord = { 62.7, 33.1, THE_WAKING_SHORES },
					qi = 193917,	-- Rejuvenating Draught (PQI!)
					groups = {
						objective(1, {	-- 0/4 Injured drakonids healed
							provider = { "n", 190771 },	-- Injured Ruby Culler
							coord = { 59.0, 34.8, THE_WAKING_SHORES },
						}),
						i(193917),	-- Rejuvenating Draught
					},
				}),
				q(65997, {	-- Chasing Sendrax
					sourceQuests = { 65996 },	-- Veteran Reinforcements
					provider = { "n", 190155 },	-- Caretaker Azkra
					coord = { 55.0, 30.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Sendrax found
							provider = { "n", 187406 },	-- Sendrax
							coord = { 55.2, 24.8, THE_WAKING_SHORES },
						}),
					},
				}),
				q(65998, {	-- Future of the Flights
					sourceQuests = { 65997 },	-- Chasing Sendrax
					provider = { "n", 187406 },	-- Sendrax
					coord = { 55.2, 25.0, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/9 Infused Ruby Whelpling slain
							provider = { "n", 186822 },	-- Infused Ruby Whelpling
							coord = { 56.2, 24.8, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66000, {	-- Library of Alexstrasza
					sourceQuests = { 65997 },	-- Chasing Sendrax
					provider = { "o", 377499 },	-- On the Origin of Draconic Species
					coord = { 55.3, 24.7, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/1 The Titanic Comedy
							providers = {
								{ "i", 192745 },	-- The Titanic Comedy
								{ "o", 376941 },	-- The Titanic Comedy
							},
							coord = { 57.1, 23.8, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 The Scales of Wrath
							providers = {
								{ "i", 192753 },	-- The Scales of Wrath
								{ "o", 376942 },	-- The Scales of Wrath
							},
							coord = { 53.4, 22.5, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Dracuixote
							providers = {
								{ "i", 192754 },	-- Dracuixote
								{ "o", 376943 },	-- Dracuixote
							},
							coord = { 53.5, 22.0, THE_WAKING_SHORES },
						}),
						objective(5, {	-- 0/1 The Lord of the Wings
							providers = {
								{ "i", 192755 },	-- The Lord of the Wings
								{ "o", 376944 },	-- The Lord of the Wings
							},
							coord = { 54.6, 20.6, THE_WAKING_SHORES },
						}),
						objective(6, {	-- 0/1 The Red and the Black Flights
							providers = {
								{ "i", 192756 },	-- The Red and the Black Flights
								{ "o", 376945 },	-- The Red and the Black Flights
							},
							coord = { 57.6, 23.8, THE_WAKING_SHORES },
						}),
						objective(7, {	-- 0/1 Pride and Protodrakes
							providers = {
								{ "i", 192757 },	-- Pride and Protodrakes
								{ "o", 376946 },	-- Pride and Protodrakes
							},
							coord = { 54.7, 20.5, THE_WAKING_SHORES },
						}),
					},
				}),
				q(65999, {	-- Red in Tooth and Claw
					sourceQuests = { 65997 },	-- Chasing Sendrax
					provider = { "n", 187406 },	-- Sendrax
					coord = { 55.2, 25.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/15 Primalist forces slain
							providers = {
								{ "n", 186823 },	-- Lavacaller Primalist
								{ "n", 188667 },	-- Swelling Fire Elemental
								{ "n", 191047 },	-- Tarasek Raider
								{ "n", 195915 },	-- Firava the Rekindler
								{ "n", 186825 },	-- Molten Primalist
								{ "n", 188668 },	-- Primal Avalanche
								{ "n", 191048 },	-- Tarasek Watcher
								{ "n", 195917 },	-- Primal Revenant
								{ "n", 188372 },	-- Primal Tarasek
								{ "n", 193440 },	-- Molten Primalist
								{ "n", 197504 },	-- Molten Primalist
								{ "n", 188666 },	-- Unleashed Lavaburst
							},
						}),
						i(194369),	-- Primalist Pendant
					},
				}),
				q(66001, {	-- A Last Hope
					sourceQuests = {
						65998,	-- Future of the Flights
						66000,	-- Library of Alexstrasza
						65999,	-- Red in Tooth and Claw
					},
					provider = { "n", 190171 },	-- Sendrax
					coord = { 54.0, 22.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Meet Sendrax by the ritual site
							provider = { "n", 190269 },	-- Sendrax
							coord = { 56.2, 22.0, THE_WAKING_SHORES },
						}),
						i(194382),	-- Expedition Mercenary's Boots
						i(194381),	-- Expedition Researcher's Treads
						i(194338),	-- Expedition Guard's Sabatons
						i(194383),	-- Field Scout's Boots
					},
				}),
				------ Chapter 2 ------
				q(66114, {	-- For the Benefit of the Queen
					sourceQuests = { 66001 },	-- A Last Hope
					provider = { "n", 186795 },	-- Majordomo Selistra
					coord = { 55.1, 31.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Majordomo Selistra slain
							provider = { "n", 191768 },	-- Majordomo Selistra
							coord = { 62.2, 72.8, THE_WAKING_SHORES },
						}),
					},
				}),
				q(68795, {	-- Dragonriding
					sourceQuests = { 66114 },	-- For the Benefit of the Queen
					provider = { "n", 187290 },	-- Alexstrasza the Life-Binder
					coord = { 62.3, 73.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Speak to Lord Andestrasz about Skyriding
							provider = { "n", 193287 },	-- Lord Andestrasz <Dragonriding Emissary>
							coord = { 57.6, 66.8, THE_WAKING_SHORES },
						}),
						i(194034),	-- Renewed Proto-Drake (MOUNT!)
						ach(15794),	-- A New Friend
					},
				}),
				q(65118, {	-- How to Glide with Your Dragon
					sourceQuests = { 68795 },	-- Dragonriding
					provider = { "n", 193287 },	-- Lord Andestrasz
					coord = { 57.7, 66.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Hop on your Skyriding mount or the Renewed Red Protodrake
							providers = {
								{ "n", 209167 },	-- Green Dragon
								{ "n", 211776 },	-- Green Dragon
								{ "n", 218484 },	-- Red Drake
								{ "n", 208306 },	-- Faerie Drake
								{ "n", 209956 },	-- Faerie Drake
								{ "n", 217220 },	-- Red Drake
								{ "n", 221699 },	-- Trained Shalewing
							},
						}),
						objective(2, {	-- 0/5 Glide Through The Rings
							provider = { "n", 182800 },	-- Ring
						}),
						objective(3, {	-- 0/1 Land in the Target Area
							provider = { "n", 182847 },	-- Target
						}),
						objective(4, {	-- 0/1 Renewed Proto-Drake
							provider = { "i", 194034 },	-- Renewed Proto-Drake
						}),
						i(188134),	-- Bronze Timepiece
					},
				}),
				q(65120, {	-- How To Dive with Your Dragon
					sourceQuests = { 65118 },	-- How to Glide with Your Dragon
					provider = { "n", 193287 },	-- Lord Andestrasz
					coord = { 57.7, 66.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Hop on your Skyriding mount
							providers = {
								{ "n", 209167 },	-- Green Dragon
								{ "n", 211776 },	-- Green Dragon
								{ "n", 218484 },	-- Red Drake
								{ "n", 208306 },	-- Faerie Drake
								{ "n", 209956 },	-- Faerie Drake
								{ "n", 217220 },	-- Red Drake
								{ "n", 221699 },	-- Trained Shalewing
							},
						}),
						objective(2, {	-- 0/5 Glide Through The Rings
							provider = { "n", 182800 },	-- Ring
						}),
						objective(3, {	-- 0/1 Land in the Target Area
							provider = { "n", 182847 },	-- Target
						}),
						i(188139),	-- Bronze Timepiece
					},
				}),
				q(65133, {	-- How to Use Momentum with Your Dragon
					sourceQuests = { 65120 },	-- How To Dive with Your Dragon
					provider = { "n", 193287 },	-- Lord Andestrasz
					coord = { 57.7, 66.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Hop on your Skyriding mount
							providers = {
								{ "n", 209167 },	-- Green Dragon
								{ "n", 211776 },	-- Green Dragon
								{ "n", 218484 },	-- Red Drake
								{ "n", 208306 },	-- Faerie Drake
								{ "n", 209956 },	-- Faerie Drake
								{ "n", 217220 },	-- Red Drake
								{ "n", 221699 },	-- Trained Shalewing
							},
						}),
						objective(2, {	-- 0/5 Pass Through The Rings
							provider = { "n", 182800 },	-- Ring
						}),
						objective(3, {	-- 0/1 Land in the Target Area
							provider = { "n", 182847 },	-- Target
						}),
						i(188169),	-- Bronze Timepiece
					},
				}),
				q(77345, {	-- The Need For Higher Velocities
					sourceQuests = { 65133 },	-- How to Use Momentum with Your Dragon
					provider = { "n", 193287 },	-- Lord Andestrasz
					coord = { 57.7, 66.9, THE_WAKING_SHORES },
					timeline = { ADDED_10_1_7 },
					groups = {
						objective(1, {	-- 0/1 Hop on your Skyriding mount
							providers = {
								{ "n", 209167 },	-- Green Dragon
								{ "n", 211776 },	-- Green Dragon
								{ "n", 218484 },	-- Red Drake
								{ "n", 208306 },	-- Faerie Drake
								{ "n", 209956 },	-- Faerie Drake
								{ "n", 217220 },	-- Red Drake
								{ "n", 221699 },	-- Trained Shalewing
							},
						}),
						objective(2, {	-- 0/8 Pass Through The Rings
							provider = { "n", 182800 },	-- Ring
						}),
						objective(3, {	-- 0/1 Land in the Target Area
							provider = { "n", 182847 },	-- Target
						}),
						i(208182),	-- Bronze Timepiece (QI!)
					},
				}),
				q(68796, {	-- The Skytop Observatory
					sourceQuests = { 65133 },	-- How to Use Momentum with Your Dragon
					provider = { "n", 193287 },	-- Lord Andestrasz
					coord = { 57.7, 66.9, THE_WAKING_SHORES },
				}),
				q(68797, {	-- A New Set of Horns
					sourceQuests = { 68796 },	-- The Skytop Observatory
					provider = { "n", 193359 },	-- Lord Andestrasz
					coord = { 75.2, 55.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Meet Glensera in the Skytop Observatory
							provider = { "n", 190839 },	-- Glensera <Transformation Trainer>
							coord = { 74.0, 57.8, THE_WAKING_SHORES },
						}),
						i(197380),	-- Renewed Proto-Drake: Curved Horns (MM!)
						i(197365),	-- Renewed Proto-Drake: Finned Crest (MM!)
					},
				}),
				q(68798, {	-- Dragon Glyphs and You
					sourceQuests = { 68797 },	-- A New Set of Horns
					provider = { "n", 193359 },	-- Lord Andestrasz
					coord = { 75.2, 55.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Speak to Lithragosa
							provider = { "n", 193364 },	-- Lithragosa <Dragonriding Trainer>
							coord = { 74.4, 57.0, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Speak to Celormu
							provider = { "n", 193411 },	-- Celormu <Dragonriding Trainer>
							coord = { 73.2, 52.0, THE_WAKING_SHORES },
						}),
					},
				}),
				q(68799, {	-- Return to the Ruby Lifeshrine
					sourceQuests = { 68798 },	-- Meet the Trainers
					provider = { "n", 193359 },	-- Lord Andestrasz
					coord = { 75.2, 55.0, THE_WAKING_SHORES },
				}),
				q(66115, {	-- The Mandate of the Red
					sourceQuests = { 66114 },	-- For the Benefit of the Queen
					provider = { "n", 187290 },	-- Alexstrasza the Life-Binder
					coord = { 62.3, 73.0, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/1 Speak to Akxall
							provider = { "n", 189262 },	-- Akxall
							coord = { 59.4, 72.4, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Speak to Mother Elion
							provider = { "n", 185904 },	-- Mother Elion <The Last Eggtender>
							coord = { 61.6, 68.6, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Speak to Zahkrana
							provider = { "n", 189260 },	-- Zahkrana
							coord = { 62.6, 70.4, THE_WAKING_SHORES },
						}),
						i(194344),	-- Expedition Guard's Gauntlets
						i(194346),	-- Expedition Mercenary's Grips
						i(194345),	-- Expedition Researcher's Gloves
						i(194343),	-- Field Scout's Gloves
					},
				}),
				q(70061, {	-- Training Wings
					sourceQuests = { 66115 },	-- The Mandate of the Red
					provider = { "n", 194174 },	-- Amella
					coord = { 62.2, 70.5, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Ruby Whelpling chosen
							provider = { "n", 193979 },	-- Ruby Whelpling
							coord = { 61.0, 71.4, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/12 Agitated Weedling slain
							provider = { "n", 193994 },	-- Agitated Weedling
							coord = { 62.0, 72.0, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/6 Intrusive Pupstinger slain
							provider = { "n", 194142 },	-- Intrusive Pupstinger
							coord = { 62.0, 71.8, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Relentless Gust slain
							provider = { "n", 194159 },	-- Relentless Gust
							coord = { 61.8, 71.0, THE_WAKING_SHORES },
						}),
						i(197406),	-- Renewed Proto-Drake: Spined Tail (MM!)
					},
				}),
				q(66931, {	-- Who Brought the Ruckus?
					sourceQuests = {
						68799,	-- Return to the Ruby Lifeshrine
						70061,	-- Training Wings
					},
					provider = { "n", 187290 },	-- Alexstrasza the Life-Binder
					coord = { 62.3, 73.0, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/1 Majordomo Selistra slain
							provider = { "n", 187278 },	-- Majordomo Selistra
							coord = { 46.2, 78.4, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66116, {	-- The Primary Threat
					sourceQuests = { 66931 },	-- Who Brought the Ruckus?
					provider = { "n", 190293 },	-- Majordomo Selistra
					coord = { 59.5, 72.6, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Hop on a dragonriding mount
							providers = {
								{ "n", 209167 },	-- Green Dragon
								{ "n", 211776 },	-- Green Dragon
								{ "n", 218484 },	-- Red Drake
								{ "n", 208306 },	-- Faerie Drake
								{ "n", 209956 },	-- Faerie Drake
								{ "n", 217220 },	-- Red Drake
								{ "n", 221699 },	-- Trained Shalewing
							},
						}),
						objective(2, {	-- 0/1 Report to Commander Lethanak
							provider = { "n", 187119 },	-- Commander Lethanak <Leader of the Shrineguard>
							coord = { 59.4, 75.8, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66118, {	-- Basalt Assault
					sourceQuests = { 66116 },	-- The Primary Threat
					provider = { "n", 187119 },	-- Commander Lethanak
					coord = { 59.5, 75.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/4 Enraged Cliff slain
							provider = { "n", 187090 },	-- Enraged Cliff
							coord = { 59.8, 78.6, THE_WAKING_SHORES },
						}),
						i(194366),	-- Carved Basalt Ring
					},
				}),
				q(66121, {	-- Egg Evac
					sourceQuests = { 66118 },	-- Basalt Assault
					provider = { "n", 187129 },	-- Majordomo Selistra
					coord = { 59.5, 76.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Bronze Egg rescued
							provider = { "n", 190131 },	-- Bronze Egg
						}),
						objective(2, {	-- 0/1 Azure Egg rescued
							provider = { "n", 190149 },	-- Azure Egg
						}),
						objective(3, {	-- 0/1 Emerald Egg rescued
							provider = { "n", 190124 },	-- Emerald Egg
						}),
						objective(4, {	-- 0/1 Ruby Egg rescued
							provider = { "n", 190127 },	-- Ruby Egg
						}),
						i(192436),	-- Ruby Spear
					},
				}),
				q(66122, {	-- Proto-Fight
					sourceQuests = { 66118 },	-- Basalt Assault
					provider = { "n", 187119 },	-- Commander Lethanak
					coord = { 59.5, 75.9, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/3 Proto-dragons slain
							providers = {
								{ "n", 187211 },	-- Galestrike Proto-Dragon
								{ "n", 190069 },	-- Rumbling Proto-Dragon
								{ "n", 187212 },	-- Rumbling Proto-Dragon
								{ "n", 190061 },	-- Galestrike Proto-Dragon
							},
							coords = {
								{ 57.0, 80.6, THE_WAKING_SHORES },
								{ 56.2, 81.6, THE_WAKING_SHORES },
								{ 55.8, 81.4, THE_WAKING_SHORES },
								{ 55.8, 78.6, THE_WAKING_SHORES },
							},
						}),
						i(192436),	-- Ruby Spear
					},
				}),
				q(66123, {	-- Cut Off the Head
					sourceQuests = {
						66121,	-- Egg Evac
						66122,	-- Proto-Fight
					},
					provider = { "n", 191895 },	-- Majordomo Selistra
					coord = { 53.7, 80.2, THE_WAKING_SHORES },
					qi = 192436,	-- Ruby Spear (PQI!)
					groups = {
						objective(1, {	-- 0/1 Jadzigeth slain
							provider = { "n", 188447 },	-- Jadzigeth
							coord = { 53.6, 83.0, THE_WAKING_SHORES },
						}),
						i(194355),	-- Expedition Guard's Spaulders
						i(194357),	-- Expedition Mercenary's Monnion
						i(194356),	-- Expedition Researcher's Mantle
						i(194354),	-- Field Scout's Spaulders
						i(192436),	-- Ruby Spear
					},
				}),
				q(66124, {	-- Exeunt, Triumphant
					sourceQuests = { 66123 },	-- Cut Off the Head
					provider = { "n", 191895 },	-- Majordomo Selistra
					coord = { 53.7, 80.2, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/1 Speak to Majordomo Selistra at the Wild Hatchery
							provider = { "n", 187278 },	-- Majordomo Selistra
							coord = { 46.2, 78.4, THE_WAKING_SHORES },
						}),
						i(197378),	-- Renewed Proto-Drake: Subtle Horns (MM!)
					},
				}),
				------ Chapter 3 ------
				q(66079, {	-- Wrathion Awaits
					sourceQuests = { 66124 },	-- Exeunt, Triumphant
					provider = { "n", 187115 },	-- Alexstrasza the Life-Binder
					coord = { 46.1, 78.3, THE_WAKING_SHORES },
				}),
				q(72241, {	-- Lessons from Our Past
					sourceQuests = {
						66124,	-- Exeunt, Triumphant
						66079,	-- Wrathion Awaits
					},
					provider = { "n", 192795 },	-- Scalecommander Emberthal
					coord = { 42.4, 66.8, THE_WAKING_SHORES },
				}),
				q(66048, {	-- Best Plans and Intentions
					sourceQuests = { 72241 },	-- Lessons from Our Past
					provider = { "n", 192795 },	-- Scalecommander Emberthal
					coord = { 42.5, 66.8, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/1 Fao the Relentless consulted
							provider = { "n", 186331 },	-- Fao the Relentless <Blacktalon Spymaster>
							coord = { 42.4, 66.2, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Archivist Edress consulted
							provider = { "n", 187466 },	-- Archivist Edress
							coord = { 43.8, 67.2, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Talonstalker Kavia consulted
							provider = { "n", 189507 },	-- Talonstalker Kavia
							coord = { 42.2, 69.2, THE_WAKING_SHORES },
						}),
						objective(5, {	-- 0/1 Forgemaster Bazentus consulted
							provider = { "n", 186493 },	-- Forgemaster Bazentus <Obsidian Forgemaster>
							coord = { 24.6, 61.0, THE_WAKING_SHORES },
						}),
						objective(6, {	-- 0/1 Emberthal Back
							provider = { "n", 189503 },	-- Scalecommander Emberthal
						}),
					},
				}),
				q(66078, {	-- Sharp Practice
					sourceQuests = { 72241 },	-- Lessons from Our Past
					provider = { "n", 186274 },	-- Wrathion
					coord = { 42.5, 66.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/8 Blacktalon tested
							providers = {
								{ "n", 187158 },	-- Blacktalon Avenger
								{ "n", 187187 },	-- Blacktalon Avenger
								{ "n", 187189 },	-- Blacktalon Assassin
							},
							coord = { 42.6, 67.4, THE_WAKING_SHORES },
						}),
					},
				}),
				q(65957, {	-- No Time For Heroes
					sourceQuests = {
						66048,	-- Best Plans and Intentions
						66078,	-- Sharp Practice
					},
					provider = { "n", 186274 },	-- Wrathion
					coord = { 42.5, 66.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Piercer Gigra slain
							provider = { "n", 186511 },	-- Piercer Gigra
							coord = { 35.6, 68.4, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Modak Flamespit slain
							provider = { "n", 186509 },	-- Modak Flamespit
							coord = { 35.6, 60.6, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Olphis the Molten slain
							provider = { "n", 181875 },	-- Olphis the Molten
							coord = { 34.8, 66.8, THE_WAKING_SHORES },
						}),
						i(194370),	-- Drape of the Djaradin Slayer
					},
				}),
				q(65956, {	-- Talon Strike
					sourceQuests = {
						66048,	-- Best Plans and Intentions
						66078,	-- Sharp Practice
					},
					provider = { "n", 186274 },	-- Wrathion
					coord = { 42.5, 66.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/100% Djaradin defenses disrupted
							providers = {
								{ "n", 181747 },	-- Qalashi Metalshaper
								{ "n", 186483 },	-- Qalashi Steelcrafter
								{ "n", 186512 },	-- Pirdan the Blinder
								{ "n", 186783 },	-- Cauldronbearer Blakor
								{ "n", 191876 },	-- Goruk Steelwall
								{ "n", 181875 },	-- Olphis the Molten
								{ "n", 186509 },	-- Modak Flamespit
								{ "n", 186614 },	-- Qalashi Forces
								{ "n", 191476 },	-- Searing Flame Harchek
								{ "n", 191940 },	-- Qalashi Necksnapper
								{ "n", 186109 },	-- Qalashi Necksnapper
								{ "n", 186511 },	-- Piercer Gigra
							},
						}),
					},
				}),
				q(65939, {	-- The Courage of One's Convictions
					sourceQuests = {
						65957,	-- No Time For Heroes
						65956,	-- Talon Strike
					},
					provider = { "n", 186681 },	-- Wrathion
					coord = { 34.0, 61.3, THE_WAKING_SHORES },
					groups = {
						objective(4, {	-- 0/12 Qalashi Forces slain
							providers = {
								{ "n", 186892 },	-- Qalashi Necksnapper
								{ "n", 189768 },	-- Qalashi Flamelobber
								{ "n", 190115 },	-- Qalashi Pillager
								{ "n", 191596 },	-- Qalashi Forces
								{ "n", 199298 },	-- Qalashi Skullhauler
								{ "n", 186915 },	-- Qalashi Gatecrasher
								{ "n", 189834 },	-- Qalashi Stonebinder
								{ "n", 190116 },	-- Qalashi Skullhauler
								{ "n", 191597 },	-- Qalashi Crustshaper
								{ "n", 189734 },	-- Qalashi Boltthrower
								{ "n", 190079 },	-- Qalashi Boltthrower
								{ "n", 190117 },	-- Djaradin Magmathrower
							},
						}),
					},
				}),
				q(66044, {	-- Taking the Walls
					sourceQuests = {
						65957,	-- No Time For Heroes
						65956,	-- Talon Strike
						65939,	-- The Courage of One's Convictions
					},
					provider = { "n", 186933 },	-- Wrathion
					coord = { 29.2, 58.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Assist Wrathion
							provider = { "n", 186933 },	-- Wrathion <The Black Prince>
							coord = { 29.0, 58.8, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 South Siege Arbalest destroyed
							provider = { "n", 189735 },	-- Siege Arbalest
						}),
						objective(3, {	-- 0/1 East Siege Arbalest destroyed
							provider = { "n", 189740 },	-- Siege Arbalest
						}),
						objective(4, {	-- 0/1 North Siege Arbalest destroyed
							provider = { "n", 186948 },	-- Siege Arbalest
						}),
						objective(5, {	-- 0/1 Champion Choruk slain
							provider = { "n", 186592 },	-- Champion Choruk <Arbalest Master>
							coord = { 27.0, 57.0, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66049, {	-- Obsidian Oathstone
					sourceQuests = { 66044 },	-- Taking the Walls
					provider = { "n", 196265 },	-- Wrathion
					coord = { 26.4, 58.8, THE_WAKING_SHORES },
					groups = {
						objective(3, {	-- 0/1 Oathstone Examined slain
							provider = { "n", 189806 },	-- Oathstone Examined
						}),
					},
				}),
				q(66055, {	-- A Shattered Past
					sourceQuests = { 66049 },	-- Obsidian Oathstone
					provider = { "n", 186493 },	-- Forgemaster Bazentus
					coord = { 27.3, 62.8, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/12 Oathstone Fragment
							providers = {
								{ "i", 191131 },	-- Oathstone Fragment
								{ "o", 376919 },	-- Oathstone Fragment
								{ "o", 376220 },	-- Oathstone Fragment
							},
							coords = {
								{ 22.8, 59.9, THE_WAKING_SHORES },
								{ 24.3, 57.9, THE_WAKING_SHORES },
								{ 24.7, 56.3, THE_WAKING_SHORES },
								{ 25.0, 54.7, THE_WAKING_SHORES },
								{ 25.6, 59.4, THE_WAKING_SHORES },
								{ 25.9, 56.0, THE_WAKING_SHORES },
								{ 22.9, 58.9, THE_WAKING_SHORES },
								{ 24.0, 59.3, THE_WAKING_SHORES },
								{ 27.1, 60.4, THE_WAKING_SHORES },
							},
						}),
						i(194358),	-- Expedition Guard's Girdle
						i(194360),	-- Expedition Mercenary's Belt
						i(194359),	-- Expedition Researcher's Sash
						i(194361),	-- Field Scout's Belt
					},
				}),
				q(66056, {	-- Forging A New Future
					sourceQuests = {
						66055,	-- A Shattered Past
						65939,	-- The Courage of One's Convictions
					},
					provider = { "n", 186493 },	-- Forgemaster Bazentus
					coord = { 27.3, 62.8, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/6 Cindershard Coal
							providers = {
								{ "i", 192548 },	-- Cindershard Coal
								{ "o", 377012 },	-- Cindershard Coal
							},
							coord = { 24.4, 60.2, THE_WAKING_SHORES },
							cr = 189875,	-- Animated Cindershards
						}),
					},
				}),
				q(66354, {	-- The Spark
					sourceQuests = { 66056 },	-- Forging A New Future
					provider = { "n", 186493 },	-- Forgemaster Bazentus
					coord = { 24.7, 61.1, THE_WAKING_SHORES },
				}),
				q(66057, {	-- Restoring the Faith
					sourceQuests = { 66354 },	-- The Spark
					provider = { "n", 186493 },	-- Forgemaster Bazentus
					coord = { 24.7, 61.1, THE_WAKING_SHORES },
					groups = {
						i(194340),	-- Expedition Guard's Greaves
						i(194341),	-- Expedition Mercenary's Legguards
						i(194339),	-- Expedition Researcher's Pantaloons
						i(194342),	-- Field Scout's Pants
					},
				}),
				------ Chapter 4 ------
				q(66780, {	-- Claimant to the Throne
					sourceQuests = { 66057 },	-- Restoring the Faith
					provider = { "n", 187495 },	-- Wrathion
					coord = { 24.4, 55.5, THE_WAKING_SHORES },
				}),
				q(66779, {	-- Heir Apparent
					sourceQuests = { 66057 },	-- Restoring the Faith
					provider = { "n", 185894 },	-- Sabellian
					coord = { 24.2, 55.9, THE_WAKING_SHORES },
				}),
				q(65793, {	-- Black Wagon Flight
					sourceQuests = {
						66780,	-- Claimant to the Throne
						66779,	-- Heir Apparent
					},
					provider = { "n", 185894 },	-- Sabellian
					coord = { 24.2, 55.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Hop on a dragonriding mount
							providers = {
								{ "n", 209167 },	-- Green Dragon
								{ "n", 211776 },	-- Green Dragon
								{ "n", 218484 },	-- Red Drake
								{ "n", 208306 },	-- Faerie Drake
								{ "n", 209956 },	-- Faerie Drake
								{ "n", 217220 },	-- Red Drake
								{ "n", 221699 },	-- Trained Shalewing
							},
						}),
						i(194363),	-- Expedition Guard's Vambraces
						i(194364),	-- Expedition Mercenary's Bracers
						i(194362),	-- Expedition Researcher's Wraps
						i(194365),	-- Field Scout's Bindings
					},
				}),
				q(66785, {	-- The Last Eggtender
					sourceQuests = { 65793 },	-- Black Wagon Flight
					provider = { "n", 190740 },	-- Sabellian
					coord = { 58.0, 67.3, THE_WAKING_SHORES },
				}),
				q(66788, {	-- Eggcited for the Future
					sourceQuests = { 66785 },	-- The Last Eggtender
					provider = { "n", 185904 },	-- Mother Elion
					coord = { 61.6, 68.7, THE_WAKING_SHORES },
				}),
				q(65791, {	-- Life-Binder on Duty
					sourceQuests = { 66788 },	-- Eggcited for the Future
					provider = { "n", 185904 },	-- Mother Elion
					coord = { 61.6, 68.7, THE_WAKING_SHORES },
					groups = {
						i(194399),	-- Lifegift Ruby
					},
				}),
				q(65794, {	-- A Charge of Care
					sourceQuests = { 65791 },	-- Life-Binder on Duty
					provider = { "n", 185905 },	-- Alexstrasza the Life-Binder
					coord = { 62.3, 73.0, THE_WAKING_SHORES },
					groups = {
						i(194380),	-- Expedition Guard's Helm
						i(194348),	-- Expedition Mercenary's Helm
						i(194347),	-- Expedition Researcher's Hood
						i(194349),	-- Field Scout's Helmet
					},
				}),
				q(70641, {	-- A Waking Oath
					sourceQuests = { 65791 },	-- Life-Binder on Duty
					provider = { "n", 185905 },	-- Alexstrasza the Life-Binder
					coord = { 62.3, 73.0, THE_WAKING_SHORES },
					classes = { EVOKER },
					races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				}),
				------ Continues in Ohn'ahran Plains ------
			}),
			header(HEADERS.AchCriteria, 16401.01, {	-- Beyond the Barrier
				q(69896, {	-- Disastrous Detour
					sourceQuests = { 66001 },	-- A Last Hope
					provider = { "n", 190273 },	-- Scout Kuvaeth
					coord = { 63.5, 61.8, THE_WAKING_SHORES },
					isBreadcrumb = true,
				}),
				q(66437, {	-- A Key Element
					sourceQuests = { 69896 },	-- Disastrous Detour
					qs = 191904,	-- Orb of Primal Stone (QS!)
					coord = { 66.5, 57.7, THE_WAKING_SHORES },
				}),
				q(66435, {	-- Site Salvage
					sourceQuests = { 69896 },	-- Disastrous Detour
					provider = { "n", 188735 },	-- Elementalist Taiyang
					coord = { 66.1, 58.1, THE_WAKING_SHORES },
				}),
				q(66436, {	-- Unearthed Troublemakers
					-- sourceQuests = {  },	-- Unknown
					provider = { "n", 188735 },	-- Elementalist Taiyang
					coord = { 66.1, 58.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/12 Earth Elementals slain
							providers = {
								{ "n", 187393 },	-- Displaced Earth
								{ "n", 189795 },	-- Unsettled Rubble
								{ "n", 190976 },	-- Earth Elementals
								{ "n", 193950 },	-- Expelled Rubble
							},
							coords = {
								{ 68.0, 55.8, THE_WAKING_SHORES },
								{ 66.8, 56.4, THE_WAKING_SHORES },
								{ 68.8, 60.6, THE_WAKING_SHORES },
							},
						}),
						i(194410),	-- Cinch of the Ruby Defenders
						i(194409),	-- Earth Binding Chain
						i(194408),	-- Life Vault Cord
						i(194407),	-- Ruby Guardian's Girdle
					},
				}),
				q(66441, {	-- Distilled Effort
					sourceQuests = {
						66437,	-- A Key Element
						66435,	-- Site Salvage
						66436,	-- Unearthed Troublemakers
					},
					provider = { "n", 190352 },	-- Elementalist Taiyang
					coord = { 66.6, 56.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Orb of Primal Waves
							provider = { "i", 192562 },	-- Orb of Primal Waves
							coord = { 72.0, 56.6, THE_WAKING_SHORES },
							cr = 187617,	-- Acequian
						}),
						i(194367),	-- Band of Focused Elements
					},
				}),
				q(66438, {	-- Lofty Goals
					sourceQuests = {
						66437,	-- A Key Element
						66435,	-- Site Salvage
						66436,	-- Unearthed Troublemakers
					},
					provider = { "n", 188503 },	-- Examiner Tae'shara Bloodwatcher
					coord = { 66.6, 56.1, THE_WAKING_SHORES },
					groups = {
						objective(3, {	-- 0/1 Orb of Primal Gales
							providers = {
								{ "i", 192524 },	-- Orb of Primal Gales
								{ "o", 377189 },	-- Orb of Primal Gales
							},
							coord = { 68.3, 61.4, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66439, {	-- Rapid Fire Plans
					sourceQuests = {
						66437,	-- A Key Element
						66435,	-- Site Salvage
						66436,	-- Unearthed Troublemakers
					},
					provider = { "n", 188053 },	-- Acadia Chistlestone
					coord = { 66.6, 56.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/8 Primal Flame Fragment
							provider = { "i", 192545 },	-- Primal Flame Fragment
							crs = {
								188174,	-- Destructive Flames
								190186,	-- Primalist Magmashaper
								190528,	-- Ashen Spark
							},
						}),
						objective(2, {	-- 0/1 Orb of Primal Flames
							provider = { "i", 192546 },	-- Orb of Primal Flames
						}),
					},
				}),
				q(66442, {	-- Let's Get Theoretical
					sourceQuests = {
						66441,	-- Distilled Effort
						66438,	-- Lofty Goals
						66439,	-- Rapid Fire Plans
					},
					provider = { "n", 190352 },	-- Elementalist Taiyang
					coord = { 66.6, 56.1, THE_WAKING_SHORES },
				}),
				q(66447, {	-- Beyond the Barrier
					sourceQuests = { 66442 },	-- Let's Get Theoretical
					provider = { "n", 190353 },	-- Elementalist Taiyang
					coord = { 66.4, 55.7, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Discordant Watcher slain
							provider = { "n", 189149 },	-- Discordant Watcher
							coord = { 66.2, 55.4, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Fragmented Record Rubbing
							provider = { "i", 192480 },	-- Fragmented Record Rubbing
						}),
						i(194393),	-- Expedition Guard's Cudgel
						i(194371),	-- Expedition Guard's Shield
						i(194379),	-- Field Scout's Longblade
						i(194386),	-- League Mercenary's Mace
						i(194416),	-- Titan Lightning Generator
						i(194372),	-- Vault Guardian's Missive
						i(194376),	-- Vault Guardian's Poleaxe
						i(269987, {	-- Vault Guard's Axe
							timeline = { ADDED_12_0_1 },
						}),
						i(194417),	-- Vault Guard's Talon
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16401.02, {	-- Brave Researchers
				q(69897, {	-- Behavior Analysis "Homework"
					provider = { "n", 193500 },	-- Iyali
					coord = { 45.9, 81.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Sleeping Whelp [Heart]
							provider = { "n", 193789 },	-- Sleeping Whelp
							coord = { 43.6, 85.0, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Sleeping Whelp [Fly]
							provider = { "n", 194660 },	-- Sleeping Whelp
							coord = { 42.4, 82.4, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Sleeping Whelp [Bite]
							provider = { "n", 196073 },	-- Sleeping Whelp
							coord = { 42.6, 79.4, THE_WAKING_SHORES },
						}),
					},
				}),
				q(69898, {	-- Scientific Meat-thod
					provider = { "n", 193500 },	-- Iyali
					coord = { 45.9, 81.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Extra-Delicious Riverbeast Meat
							provider = { "i", 194564 },	-- Extra-Delicious Riverbeast Meat
							coord = { 47.4, 77.0, THE_WAKING_SHORES },
							cr = 196017,	-- Pudgy Riverbeast
						}),
					},
				}),
				q(69899, {	-- Secret Research
					sourceQuests = {
						69897,	-- Behavior Analysis "Homework"
						69898,	-- Scientific Meat-thod
					},
					provider = { "n", 193500 },	-- Iyali
					coord = { 45.9, 81.4, THE_WAKING_SHORES },
					groups = {
						objective(3, {	-- 0/1 Listen to Iyali
							provider = { "n", 193500 },	-- Iyali <Explorer-In-Training>
							coord = { 45.8, 81.4, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Break the crate open
							provider = { "o", 378891 },	-- Explorer's Crate
							coord = { 45.9, 81.4, THE_WAKING_SHORES },
						}),
					},
				}),
				q(69901, {	-- Bring In the Expert
					sourceQuests = { 69899 },	-- Secret Research
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/5 Sunlight Flowers collected
							provider = { "o", 378348 },	-- Sunlight Flower
							coord = { 43.1, 79.5, THE_WAKING_SHORES },
						}),
					},
				}),
				q(69900, {	-- Identifying the Source
					sourceQuests = { 69899 },	-- Secret Research
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Trakhan slain
							provider = { "n", 193783 },	-- Trakhan <Earth Shatterer>
							coord = { 44.4, 80.2, THE_WAKING_SHORES },
						}),
					},
				}),
				q(69902, {	-- Theory in Practice
					sourceQuests = {
						69901,	-- Bring In the Expert
						69900,	-- Identifying the Source
					},
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
				}),
			}),
			header(HEADERS.AchCriteria, 16401.03, {	-- Professional Protographer
				q(66963, {	-- Out For Delivery
					provider = { "n", 191698 },	-- Hauler Bennet
					coord = { 48.5, 78.9, THE_WAKING_SHORES },
					isBreadcrumb = true,
				}),
				q(66524, {	-- Amateur Protography
					sourceQuests = { 66963 },	-- Out For Delivery
					provider = { "n", 187705 },	-- Cataloger Wulferd
					coord = { 48.5, 82.7, THE_WAKING_SHORES },
					groups = {
						i(192465),	-- Wulferd's Award-Winning Camera
					},
				}),
				q(66525, {	-- Competitive Protography
					sourceQuests = { 66524 },	-- Amateur Protography
					provider = { "n", 193740 },	-- Cataloger Wulferd
					coord = { 39.0, 83.2, THE_WAKING_SHORES },
					groups = {
						i(192465),	-- Wulferd's Award-Winning Camera
					},
				}),
				q(66526, {	-- Preserving the Wilds
					sourceQuests = { 66524 },	-- Amateur Protography
					provider = { "n", 193954 },	-- Dervishian
					coord = { 39.1, 83.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/5 Proto-Whelps or Proto-Drakes freed
							providers = {
								{ "n", 189485 },	-- Windborne Primalist
								{ "n", 193795 },	-- Earthbound Primalist
							},
							coords = {
								{ 38.8, 81.6, THE_WAKING_SHORES },
								{ 40.8, 85.2, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(66527, {	-- Professional Protography
					sourceQuests = {
						66525,	-- Competitive Protography
						66526,	-- Preserving the Wilds
					},
					provider = { "n", 193740 },	-- Cataloger Wulferd
					coord = { 39.0, 83.2, THE_WAKING_SHORES },
					groups = {
						i(192465),	-- Wulferd's Award-Winning Camera
					},
				}),
				q(66528, {	-- King Without a Crown
					sourceQuests = { 66527 },	-- Professional Protography
					provider = { "n", 193954 },	-- Dervishian
					coord = { 39.1, 83.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Investigate the Severed Spine
							provider = { "o", 379001 },	-- Proto-Dragon Severed Spine
							coord = { 39.0, 83.9, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Investigate the Charred Foreclaw
							provider = { "o", 378979 },	-- Proto-Dragon Charred Foreclaw
							coord = { 38.9, 83.5, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Investigate the Cracked Rib
							provider = { "o", 378998 },	-- Proto-Dragon Cracked Rib
							coord = { 39.3, 84.0, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66529, {	-- A Thousand Words
					sourceQuests = { 66528 },	-- King Without a Crown
					provider = { "n", 193954 },	-- Dervishian
					coord = { 39.1, 83.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Photograph Dervishian near the Proto-Dragon Skeleton
							provider = { "i", 192465 },	-- Wulferd's Award-Winning Camera
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16401.04, {	-- Ruby Lifecalling
				q(66825, {	-- A Ruby Lifecalling
					sourceQuests = {
						66114,	-- For the Benefit of the Queen
						70125,	-- Where is Wrathion? (A)
						69910,	-- Where is Wrathion? (H)
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 191025 },	-- Lifecaller Tzadrak
					coord = { 61.9, 73.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/4 Callings chosen
							providers = {
								{ "o", 377302 },	-- Gardener's Trusty Rake
								{ "o", 377298 },	-- Shimmery Jar of Fireflies
								{ "o", 377301 },	-- Reinforced Hornstrider Lasso
								{ "o", 377300 },	-- Whelptender's Watering Can
							},
							coords = {
								{ 61.8, 73.7, THE_WAKING_SHORES },
								{ 61.8, 73.9, THE_WAKING_SHORES },
								{ 61.8, 73.8, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(70351, {	-- Garden Party
					sourceQuests = { 66825 },	-- A Ruby Lifecalling
					provider = { "n", 191012 },	-- Akora
					coord = { 61.7, 73.7, THE_WAKING_SHORES },
				}),
				q(66827, {	-- Flowers of our Labor
					sourceQuests = { 70351 },	-- Garden Party
					provider = { "n", 190866 },	-- Akora
					coord = { 60.2, 66.4, THE_WAKING_SHORES },
					qi = 193826,	-- Trusty Dragonkin Rake (PQI!)
					groups = {
						objective(1, {	-- 0/5 Fragrant Dragonflowers Gathered
							provider = { "n", 191254 },	-- Fragrant Dragonflower
						}),
						objective(2, {	-- 0/5 Ripened Dragonfruit Gathered
							provider = { "n", 191296 },	-- Ripened Dragonfruit
							coord = { 60.2, 65.8, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/5 Lush Seed Pods Gathered
							provider = { "n", 191297 },	-- Lush Seed Pod
						}),
						i(193826),	-- Trusty Dragonkin Rake
					},
				}),
				q(66828, {	-- Huddle at the Hollow
					sourceQuests = { 66827 },	-- Flowers of our Labor
					provider = { "n", 190868 },	-- Keshki
					coord = { 60.2, 66.4, THE_WAKING_SHORES },
				}),
				q(66830, {	-- Hornswoggled!
					sourceQuests = { 66828 },	-- Huddle at the Hollow
					provider = { "n", 191011 },	-- Keshki
					coord = { 65.3, 63.7, THE_WAKING_SHORES },
					qi = 193918,	-- Jar of Fireflies (PQI!)
					groups = {
						objective(1, {	-- 0/8 Pacified Frogs Collected
							provider = { "n", 190981 },	-- Bullied Frog
							coord = { 66.0, 64.6, THE_WAKING_SHORES },
						}),
						i(193918),	-- Jar of Fireflies
					},
				}),
				q(66831, {	-- Home Is Where the Frogs Are
					sourceQuests = { 66830 },	-- Hornswoggled!
					provider = { "n", 191011 },	-- Keshki
					coord = { 65.3, 63.7, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Frog Box Opened
							provider = { "n", 191489 },	-- Croaking Frog Carrier
						}),
						objective(2, {	-- 0/1 Frogs Released
							provider = { "n", 191489 },	-- Croaking Frog Carrier
						}),
						i(197399),	-- Renewed Proto-Drake: Razor Snout (MM!)
					},
				}),
				q(66879, {	-- Hornstrider Havoc
					sourceQuests = { 66825 },	-- A Ruby Lifecalling
					provider = { "n", 191176 },	-- Dazakros
					coord = { 61.7, 73.8, THE_WAKING_SHORES },
				}),
				q(66893, {	-- Beaky Reclamation
					sourceQuests = { 66879 },	-- Hornstrider Havoc
					provider = { "n", 191280 },	-- Dazakros
					coord = { 53.4, 58.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/8 Injured Hornstriders healed
							provider = { "i", 194434 },	-- Pungent Salve
						}),
					},
				}),
				q(66892, {	-- Deluge Dilemma
					sourceQuests = { 66879 },	-- Hornstrider Havoc
					provider = { "n", 191280 },	-- Dazakros
					coord = { 53.4, 58.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/12 Water Elementals slain
							providers = {
								{ "n", 191324 },	-- Encroaching Downpour
								{ "n", 191364 },	-- Frenzied Ripple
								{ "n", 191731 },	-- Invasive Droplet
								{ "n", 191328 },	-- Ensnaring Current
								{ "n", 191415 },	-- Water Elementals
							},
						}),
					},
				}),
				q(66997, {	-- Nursery Direction
					sourceQuests = { 66825 },	-- A Ruby Lifecalling
					provider = { "n", 191174 },	-- Vaeros
					coord = { 61.8, 73.6, THE_WAKING_SHORES },
				}),
				q(66735, {	-- Just a Trim
					sourceQuests = { 66997 },	-- Nursery Direction
					provider = { "n", 190525 },	-- Vaeros
					coord = { 55.3, 63.5, THE_WAKING_SHORES },
				}),
				q(66734, {	-- Leave Bee Alone
					sourceQuests = { 66997 },	-- Nursery Direction
					provider = { "n", 190525 },	-- Vaeros
					coord = { 55.3, 63.5, THE_WAKING_SHORES },
					groups = {
						i(194404),	-- Beetender's Hood
						i(194415),	-- Reinforced Beekeeper's Helm
						i(194406),	-- Stingerproof Helmet
						i(194405),	-- Wasp Repelling Skullcap
						i(193064),	-- Smoke Diffuser
					},
				}),
				q(66737, {	-- A Better Start
					sourceQuests = {
						66735,	-- Just a Trim
						66734,	-- Leave Bee Alone
					},
					provider = { "n", 190533 },	-- Adazius
					coord = { 55.2, 63.7, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/6 Seeds matured
							provider = { "o", 377096 },	-- Fertile Soil
							coord = { 55.7, 63.8, THE_WAKING_SHORES },
						}),
						i(194419),	-- Life Pool Herb Pouch
						i(194418),	-- Life Pools Watering Can
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16401.05, {	-- Save the Hippos!
				q(72122, {	-- Erstwhile Ecologists
					sourceQuests = {
						65990,	-- Deliver Whelps From Evil
						65989,	-- Invader Djaradin
					},
					provider = { "n", 195303 },	-- Mender Eskros
					coord = { 71.2, 40.5, THE_WAKING_SHORES },
					isBreadcrumb = true,	-- Prob?
				}),
				q(66105, {	-- A Scalpel of a Solution
					sourceQuests = { 72122 },	-- Erstwhile Ecologists
					provider = { "n", 186410 },	-- Ecologist Iskha
					coord = { 74.4, 42.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/5 Rampaging Water slain
							provider = { "n", 187493 },	-- Rampaging Water
							coord = { 75.6, 45.2, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/5 Rampaging Wind slain
							provider = { "n", 187494 },	-- Rampaging Wind
							coord = { 73.6, 43.8, THE_WAKING_SHORES },
						}),
						i(194350),	-- Expedition Guard's Legguards
						i(194352),	-- Expedition Mercenary's Leggings
						i(194351),	-- Expedition Researcher's Leggings
						i(194353),	-- Field Scout's Breeches
					},
				}),
				q(66107, {	-- Wildlife Rescue
					sourceQuests = { 72122 },	-- Erstwhile Ecologists
					provider = { "n", 186428 },	-- Ecologist Tharu
					coord = { 74.5, 42.2, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/1 Disgruntled Riverbeast Matriarch slain
							provider = { "n", 187620 },	-- Disgruntled Riverbeast Matriarch
							coord = { 73.6, 43.2, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66104, {	-- Forensic Ecology
					sourceQuests = {
						66105,	-- A Scalpel of a Solution
						66107,	-- Wildlife Rescue
					},
					provider = { "n", 186410 },	-- Ecologist Iskha
					coord = { 74.4, 42.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Soggymaw Gorloc Corpse Dissected
							provider = { "n", 187882 },	-- Soggymaw Gorloc Corpse
						}),
						objective(2, {	-- 0/1 Windyfin Gorloc Corpse Dissected
							provider = { "n", 187883 },	-- Windyfin Gorloc Corpse
						}),
						objective(3, {	-- 0/1 Glistening Shells Examined
							provider = { "o", 376482 },	-- Viscera-Covered Shells
							coord = { 74.5, 42.1, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66108, {	-- A Sledgehammer of a Solution
					sourceQuests = { 66104 },	-- Forensic Ecology
					provider = { "n", 186410 },	-- Ecologist Iskha
					coord = { 74.4, 42.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Sogglmoggl slain
							provider = { "n", 188859 },	-- Sogglmoggl <King of the Soggymaw>
							coord = { 80.0, 44.0, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Whirglgurgl slain
							provider = { "n", 188860 },	-- Whirglgurgl <King of the Windyfin>
							coord = { 79.8, 39.8, THE_WAKING_SHORES },
						}),
						i(194412),	-- Expedition Guard's Wristguards
						i(194413),	-- Expedition Mercenary's Wristwraps
						i(194411),	-- Expedition Researcher's Binders
						i(194414),	-- Field Scout's Bindings
					},
				}),
				q(66106, {	-- Don't Be So Shellfish
					sourceQuests = { 66104 },	-- Forensic Ecology
					provider = { "n", 186428 },	-- Ecologist Tharu
					coord = { 74.5, 42.2, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/15 Wind-Infused Shell
							providers = {
								{ "i", 191546 },	-- Wind-Infused Shell
								{ "o", 377009 },	-- Pile of Wind-Infused Shells
							},
							coord = { 79.5, 40.2, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/15 Water-Infused Shell
							providers = {
								{ "i", 191549 },	-- Water-Infused Shell
								{ "o", 377014 },	-- Pile of Water-Infused Shells
							},
							coord = { 80.2, 42.1, THE_WAKING_SHORES },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16401.06, {	-- The Shadow of His Wings
				q(65690, {	-- A Cultist's Misgivings
					sourceQuests = {
						65444,	-- To the Dragon Isles! (H)
						67700,	-- To the Dragon Isles! (A)
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 185627 },	-- Ingot
					coord = { 39.4, 48.3, THE_WAKING_SHORES },
				}),
				q(65782, {	-- Under Lock and Key
					sourceQuests = { 65690 },	-- A Cultist's Misgivings
					provider = { "n", 185628 },	-- Ayasanth
					coord = { 37.4, 46.7, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Worldbreaker Cell Key
							provider = { "i", 190612 },	-- Worldbreaker Cell Key
							crs = {
								185594,	-- Worldbreaker Guard
								185596,	-- Worldbreaker Bulwark
							},
						}),
						objective(2, {	-- 0/1 Ayasanth's cell unlocked
							provider = { "n", 185628 },	-- Ayasanth
							coord = { 37.4, 46.6, THE_WAKING_SHORES },
						}),
					},
				}),
				q(65687, {	-- Punching Up
					sourceQuests = {
						65444,	-- To the Dragon Isles! (H)
						67700,	-- To the Dragon Isles! (A)
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 185627 },	-- Ingot
					coord = { 39.4, 48.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/12 Worldbreaker Dragonkin slain
							providers = {
								{ "n", 185589 },	-- Worldbreaker Brute
								{ "n", 185595 },	-- Worldbreaker Cultist
								{ "n", 186138 },	-- Cygenoth <Voice of Neltharion>
								{ "n", 196680 },	-- Liftenoth <Bicep of Neltharion>
								{ "n", 185591 },	-- Worldbreaker Smith
								{ "n", 185596 },	-- Worldbreaker Bulwark
								{ "n", 187275 },	-- Igys the Believer <Endbringer Herald>
								{ "n", 196767 },	-- Chadenoth <Jaw of Neltharion>
								{ "n", 185593 },	-- Worldbreaker Shapist
								{ "n", 185597 },	-- Worldbreaker Drake
								{ "n", 191307 },	-- Vyzos the Prophet
								{ "n", 196770 },	-- Hotenoth <Breath of Neltharion>
							},
						}),
						i(194368),	-- Worldbreaker's Charm
					},
				}),
				q(65691, {	-- The Shadow of His Wings
					sourceQuests = {
						65687,	-- Punching Up
						65782,	-- Under Lock and Key
					},
					provider = { "n", 185628 },	-- Ayasanth
					coord = { 37.4, 46.6, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Cygenoth the Corrupted confronted
							provider = { "n", 186118 },	-- Cygenoth <Voice of Neltharion>
							coord = { 35.0, 45.6, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Cygenoth the Corrupted slain
							providers = {
								{ "n", 186163 },	-- Doventhal the Chosen
								{ "n", 196615 },	-- Noth'ogg <Voice of Neltharion>
								{ "n", 185660 },	-- Cygenoth <Voice of Neltharion>
								{ "n", 191310 },	-- Doventhal the Chosen
							},
							coords = {
								{ 35.2, 45.2, THE_WAKING_SHORES },
								{ 35.0, 45.6, THE_WAKING_SHORES },
								{ 32.0, 52.2, THE_WAKING_SHORES },
							},
						}),
						i(194420),	-- Blacktalon Blade
						i(194396),	-- Blacktalon Claw
						i(194397),	-- Darkscale Twinblade
						i(194395),	-- Doomsayer's Greatsword
						i(194385),	-- Neltharian Channeler's Rod
						i(194388),	-- Obsidian Guardian's Cleaver
						i(194390),	-- Obsidian Spellsplitter
						i(194387),	-- Obsidian Watcher's Crossbow
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16406.01, {	-- Captain Garrick & Shuja Grimaxe
				q(67053, {	-- Give Peace a Chance [A]
					provider = { "n", 184449 },	-- Captain Garrick
					coord = { 76.7, 34.6, THE_WAKING_SHORES },
					races = ALLIANCE_ONLY,
				}),
				q(66110, {	-- Give Peace a Chance [H]
					provider = { "n", 184452 },	-- Warlord Breka Grimaxe
					coord = { 76.4, 33.1, THE_WAKING_SHORES },
					races = HORDE_ONLY,
				}),
				q(70135, {	-- Encroaching Elementals [A]
					sourceQuests = { 67053 },	-- Give Peace a Chance [A]
					provider = { "n", 184452 },	-- Warlord Breka Grimaxe
					coord = { 76.4, 33.1, THE_WAKING_SHORES },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/15 Primal elementals slain
							providers = {
								{ "n", 187321 },	-- Primal Lava Elemental
								{ "n", 187322 },	-- Primal Earth Elemental
								{ "n", 187326 },	-- Encroaching Lava
							},
							coords = {
								{ 75.6, 36.6, THE_WAKING_SHORES },
								{ 75.0, 36.6, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(66111, {	-- Encroaching Elementals [H]
					sourceQuests = { 66110 },	-- Give Peace a Chance [H]
					provider = { "n", 184449 },	-- Captain Garrick
					coord = { 76.7, 34.6, THE_WAKING_SHORES },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/15 Primal elementals slain
							providers = {
								{ "n", 187321 },	-- Primal Lava Elemental
								{ "n", 187322 },	-- Primal Earth Elemental
								{ "n", 187326 },	-- Encroaching Lava
							},
							coords = {
								{ 75.6, 36.6, THE_WAKING_SHORES },
								{ 75.0, 36.6, THE_WAKING_SHORES },
							},
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16406.02, {	-- Duroz & Kolgar
				q(70239, {	-- Untold Regrets
					sourceQuests = {
						66114,	-- For the Benefit of the Queen
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 194801 },	-- Kolgar Flameguard
					coord = { 58.7, 67.8, THE_WAKING_SHORES },
				}),
				q(70240, {	-- Pain Management
					sourceQuests = { 70239 },	-- Untold Regrets
					provider = { "n", 194805 },	-- Bathoras
					coord = { 57.4, 65.7, THE_WAKING_SHORES },
					qi = 198673,	-- Empty Life Pools Vial (PQI!)
					groups = {
						objective(5, {	-- 0/1 Medicative Potion
							provider = { "i", 200109 },	-- Medicative Potion
						}),
						objective(6, {	-- 0/3 Blooming Shallowlily
							providers = {
								{ "i", 198668 },	-- Blooming Shallowlily
								{ "o", 380575 },	-- Blooming Shallowlily
							},
							coords = {
								{ 55.9, 64.4, THE_WAKING_SHORES },
								{ 56.0, 65.3, THE_WAKING_SHORES },
								{ 56.0, 65.6, THE_WAKING_SHORES },
								{ 56.8, 64.5, THE_WAKING_SHORES },
							},
						}),
						objective(7, {	-- 0/5 Milky Snapflower
							providers = {
								{ "i", 198666 },	-- Milky Snapflower
								{ "o", 380576 },	-- Milky Snapflower
							},
							coords = {
								{ 55.8, 64.4, THE_WAKING_SHORES },
								{ 56.9, 64.0, THE_WAKING_SHORES },
								{ 56.9, 65.5, THE_WAKING_SHORES },
							},
						}),
						i(198673),	-- Empty Life Pools Vial
					},
				}),
				q(70241, {	-- The Bitter End
					sourceQuests = { 70240 },	-- Pain Management
					provider = { "n", 194801 },	-- Kolgar Flameguard
					coord = { 56.8, 64.5, THE_WAKING_SHORES },
					-- TODO: Requirement to continue?? Next Day/Time/Finish Chap 3/4?
				}),
				q(70242, {	-- Life After Life
					sourceQuests = { 70241 },	-- The Bitter End
					provider = { "n", 194805 },	-- Bathoras
					coord = { 56.8, 64.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Inert Vessel
							provider = { "i", 198701 },	-- Inert Vessel
						}),
					},
				}),
				q(70708, {	-- Hallow
					sourceQuests = { 70242 },	-- Life After Life
					provider = { "n", 194801 },	-- Bathoras
					coord = { 58.4, 67.5, THE_WAKING_SHORES },
					groups = {
						objective(3, {	-- 0/1 Kolgar's Pack
							providers = {
								{ "i", 200129 },	-- Kolgar's Pack
								{ "o", 381617 },	-- Kolgar's Pack
							},
							coord = { 58.6, 67.7, THE_WAKING_SHORES },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16406.03, {	-- Tarjin the Blind
				q(70779, {	-- Tarjin's Tales
					provider = { "n", 196214 },	-- Tarjin the Blind
					coord = { 16.1, 62.6, THE_WAKING_SHORES },
					isWeekly = true,
					groups = {
						objective(1, {	-- 0/5 Impressive Dragon Skull
							provider = { "i", 199822 },	-- Impressive Dragon Skull
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16406.04, {	-- Veritistrasz
				q(70132, {	-- Stay a While
					sourceQuests = {
						66114,	-- For the Benefit of the Queen
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.8, THE_WAKING_SHORES },
				}),
				q(70134, {	-- Memories
					sourceQuests = { 70223 },	-- Stay a While [Post-RP #9]
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Activate the Mysterious Glyph
							provider = { "o", 379148 },	-- Mysterious Glyph
							coord = { 61.9, 72.3, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/1 Time Capsule
							provider = { "i", 198430 },	-- Time Capsule
						}),
						i(197361),	-- Renewed Proto-Drake: Spiked Crest (MM!)
						i(198979),	-- Time Capsule Letter
					},
				}),
				q(70268, {	-- Memories Revived
					description = TO_OBTAIN_THIS_QUEST_YOU_MUST_ENTER_THE_DESCRIPTION,
					sourceQuests = { 70134 },	-- Memories
					qs = 198661,	-- Partially Destroyed Diary (QS!)
					coord = { 23.0, 60.0, THE_WAKING_SHORES },
				}),
			}),
			header(HEADERS.Achievement, 16409, {	-- Let's Get Quacking
				q(66196, {	-- A Quack For Help
					sourceQuests = { 66104 },	-- Forensic Ecology
					provider = { "n", 187439 },	-- Bubbled Duckling
					coord = { 80.1, 42.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Bubbled Duckling brought to the Ecologist's Camp
							providers = {
								{ "n", 190600 },	-- Bubbled Duckling
								{ "n", 196591 },	-- Bubbled Duckling
								{ "n", 196739 },	-- Bubbled Duckling
								{ "n", 196738 },	-- Bubbled Duckling
								{ "n", 196741 },	-- Bubbled Duckling
							},
						}),
					},
				}),
				q(70877, {	-- A Quack in Time
					sourceQuests = { 66196 },	-- A Quack For Help
					provider = { "n", 196744 },	-- Bubbled Duckling
					coord = { 80.1, 39.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Bubbled Duckling brought to the Ecologist's Camp
							providers = {
								{ "n", 190600 },	-- Bubbled Duckling
								{ "n", 196591 },	-- Bubbled Duckling
								{ "n", 196739 },	-- Bubbled Duckling
								{ "n", 196738 },	-- Bubbled Duckling
								{ "n", 196741 },	-- Bubbled Duckling
							},
						}),
					},
				}),
				q(70917, {	-- A Shoulder to Quack On
					sourceQuests = { 70877 },	-- A Quack in Time
					provider = { "n", 196746 },	-- Bubbled Duckling
					coord = { 81.6, 45.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Bubbled Duckling brought to the Ecologist's Camp
							providers = {
								{ "n", 190600 },	-- Bubbled Duckling
								{ "n", 196591 },	-- Bubbled Duckling
								{ "n", 196739 },	-- Bubbled Duckling
								{ "n", 196738 },	-- Bubbled Duckling
								{ "n", 196741 },	-- Bubbled Duckling
							},
						}),
					},
				}),
				q(70918, {	-- Quack for Your Life
					sourceQuests = { 70917 },	-- A Shoulder to Quack On
					provider = { "n", 196572 },	-- Bubbled Duckling
					coord = { 79.3, 42.7, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Bubbled Duckling brought to the Ecologist's Camp
							providers = {
								{ "n", 190600 },	-- Bubbled Duckling
								{ "n", 196591 },	-- Bubbled Duckling
								{ "n", 196739 },	-- Bubbled Duckling
								{ "n", 196738 },	-- Bubbled Duckling
								{ "n", 196741 },	-- Bubbled Duckling
							},
						}),
					},
				}),
				q(70919, {	-- Quacking Out For a Hero
					sourceQuests = { 70918 },	-- Quack for Your Life
					provider = { "n", 196747 },	-- Bubbled Duckling
					coord = { 82.8, 42.6, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Bubbled Duckling brought to the Ecologist's Camp
							providers = {
								{ "n", 190600 },	-- Bubbled Duckling
								{ "n", 196591 },	-- Bubbled Duckling
								{ "n", 196739 },	-- Bubbled Duckling
								{ "n", 196738 },	-- Bubbled Duckling
								{ "n", 196741 },	-- Bubbled Duckling
							},
						}),
						ach(16409),	-- Let's Get Quacking
					},
				}),
			}),
			header(HEADERS.Item, 198622, {	-- Spyragos
				q(65875, {	-- A Dragon's Day Off
					provider = { "n", 192662 },
					coord = { 20.1, 39.5, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Flameslinger Rum
							cost = {{ "i", 197738, 1 }},	-- Flameslinger Rum
						}),
						objective(2, {	-- 0/1 Riptide Brew
							cost = {{ "i", 195543, 1 }},	-- Riptide Brew
						}),
						objective(3, {	-- 0/1 Popfizz Punch
							cost = {{ "i", 197737, 1 }},	-- Popfizz Punch
						}),
						objective(4, {	-- 0/1 Happy Trigger Sour
							cost = {{ "i", 197739, 1 }},	-- Happy Trigger Sour
						}),
						objective(5, {	-- 0/1 Slam Bam Swill
							cost = {{ "i", 198045, 1 }},	-- Slam Bam Swill
						}),
						objective(6, {	-- 0/1 Whirlwind Wine
							cost = {{ "i", 198044, 1 }},	-- Whirlwind Wine
						}),
						objective(7, {	-- 0/1 Stealthy Elven Port
							cost = {{ "i", 198043, 1 }},	-- Stealthy Elven Port
						}),
						i(198622),	-- Spyragos (PET!)
					},
				}),
			}),
			header(HEADERS.Achievement, 16323, {	-- Fragments of History
				q(70231, {	-- Talk to Emilia Bellocq
					name = "Talk to Emilia Bellocq",
					description = TALK_TO_EMILIA_BELLOCQ_AND_CHOSE_HER_DIALOGUE_DESCRIPTION,
					provider = { "n", 193915 },	-- Emilia Bellocq
					coord = { 75.4, 34.0, THE_WAKING_SHORES },
				}),
				q(70175, {	-- Broken Banding
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 198475,	-- Broken Banding (QS!)
					coord = { 81.0, 30.4, THE_WAKING_SHORES },
				}),
				q(70236, {	-- Dislodged Dragoneye
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 198626,	-- Dislodged Dragoneye (QS!)
					coord = { 60.5, 57.9, THE_WAKING_SHORES },
				}),
				q(70789, {	-- Finely Carved Wing
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 199841,	-- Finely Carved Wing (QS!)
					coord = { 47.2, 88.6, THE_WAKING_SHORES },
				}),
				q(70207, {	-- Tail Fragment
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 198543,	-- Tail Fragments (QS!)
					coord = { 58.2, 68.3, THE_WAKING_SHORES },
				}),
			}),
			------ Miscellaneous ------
			q(70179, {	-- A Two for One Deal
				sourceQuests = { 66001 },	-- A Last Hope,	-- TODO: Wasn't available when picking up 65997, but available before 66001....
				provider = { "n", 194525 },	-- Apprentice Caretaker Zefren
				coord = { 54.4, 30.8, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/10 Building Materials
						provider = { "i", 198511 },	-- Building Materials
						crs = {
							194517,	-- Crushing Elemental
							194523,	-- Raging Elemental
							194524,	-- Earthshatter Elemental
						},
					}),
				},
			}),
			q(66112, {	-- Always Be Crafting
				sourceQuests = { 66110 },	-- Give Peace a Chance
				provider = { "n", 187261 },	-- Grun Ashbeard
				coord = { 76.4, 34.6, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/1 Primal Molten Core
						provider = { "i", 194548 },	-- Primal Molten Core
						coord = { 73.0, 33.0, THE_WAKING_SHORES },
						cr = 192274,	-- Baron Ashflow
					}),
					i(190386),	-- Primal Earthen Core (QI!)
				},
			}),
			q(66612, {	-- Crabtender's Quandry
				sourceQuests = {
					65439,	-- To the Dragon Isles! (H)
					67700,	-- To the Dragon Isles! (A)
				},
				provider = { "n", 196827 },	-- Crabtender Kad'irsza
				coord = { 59.7, 51.2, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/12 Gorlocs slain
						providers = {
							{ "n", 189812 },	-- Cliffdrip Snapstrider
							{ "n", 189814 },	-- Cliffdrip Wavemender
							{ "n", 189815 },	-- Cliffdrip Fallstriker
							{ "n", 193312 },	-- Gorlocs
						},
						coords = {
							{ 58.4, 46.6, THE_WAKING_SHORES },
							{ 58.6, 46.8, THE_WAKING_SHORES },
						},
					}),
				},
			}),
			q(72708, {	-- Dragon Isles Supplies
				sourceQuests = {
					67700,	-- To The Dragon Isles! [A]
					65444,	-- To the Dragon Isles! [H]
				},
				qs = 202081,	-- Dragon Isles Supply Bag (QS!)
			}),
			q(70994, {	-- Drainage Solutions
				sourceQuests = { 66114 },	-- For the Benefit of the Queen
				provider = { "n", 196820 },	-- Zikkori
				coord = { 70.5, 56.8, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/8 Glittery Streams siphoned
						provider = { "i", 200747 },	-- Zikkori's Water Siphoning Device
					}),
				},
			}),
			q(66998, {	-- Fighting Fire with... Water
				sourceQuests = { 65995 },	-- The Obsidian Citadel
				provider = { "n", 188297 },	-- Caretaker Ventraz
				coord = { 59.1, 34.8, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/100% Erupting Cavern contained
						providers = {
							{ "n", 191517 },	-- Erupting Droplet
							{ "n", 191983 },	-- Erupting Droplet
							{ "n", 191944 },	-- Erupting Lasher
							{ "n", 191917 },	-- Erupting Magma
						},
						coords = {
							{ 59.0, 34.0, THE_WAKING_SHORES },
							{ 59.0, 34.8, THE_WAKING_SHORES },
							{ 59.4, 34.0, THE_WAKING_SHORES },
							{ 59.0, 33.8, THE_WAKING_SHORES },
						},
					}),
					i(194441),	-- Bottled Water Elemental
				},
			}),
			q(70058, {	-- Friend on the Mend
				sourceQuests = { 66114 },	-- For the Benefit of the Queen
				provider = { "n", 193955 },	-- Lillistrasza
				coord = { 59.9, 70.4, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/5 Soft Ruby Feather
						providers = {
							{ "i", 198343 },	-- Soft Ruby Feather
							{ "o", 379037 },	-- Soft Ruby Feather
						},
						coord = { 61.1, 69.5, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/3 Scrap of Fabric
						provider = { "i", 198344 },	-- Scrap of Fabric
					}),
					objective(3, {	-- 0/1 Glass Bead
						providers = {
							{ "i", 198345 },	-- Glass Bead
							{ "o", 379040 },	-- Glass Bead
						},
						coord = { 59.8, 71.4, THE_WAKING_SHORES },
					}),
					objective(4, {	-- 0/1 Rathestrasz slain
						provider = { "n", 193995 },	-- Rathestrasz
						coord = { 60.0, 72.6, THE_WAKING_SHORES },
					}),
					objective(5, {	-- 0/1 Valdestrasz slain
						provider = { "n", 193987 },	-- Valdestrasz
						coord = { 60.2, 72.8, THE_WAKING_SHORES },
					}),
					objective(6, {	-- 0/1 Tirastrasza slain
						provider = { "n", 198605 },	-- Tirastrasza
						coord = { 60.4, 73.4, THE_WAKING_SHORES },
					}),
					objective(7, {	-- 0/1 Andustrasza slain
						provider = { "n", 193988 },	-- Andustrasza
						coord = { 60.2, 72.8, THE_WAKING_SHORES },
					}),
					objective(8, {	-- 0/1 Estarastrasz slain
						provider = { "n", 198595 },	-- Estarastrasz
						coord = { 60.4, 73.4, THE_WAKING_SHORES },
					}),
					objective(9, {	-- 0/1 Lyrastrasz slain
						provider = { "n", 193991 },	-- Lyrastrasz
						coord = { 60.0, 72.6, THE_WAKING_SHORES },
					}),
					i(198857),	-- Lucky Duck (TOY!)
				},
			}),
			q(66101, {	-- From Such Great Heights
				sourceQuests = {
					67700,	-- To The Dragon Isles! [A]
					65444,	-- To the Dragon Isles! [H]
				},
				provider = { "n", 187257 },	-- Aster Cloudgaze
				coord = { 75.8, 33.0, THE_WAKING_SHORES },
			}),
			q(72709, {	-- Funding a Treasure Hunt
				sourceQuests = { 72708 },	-- Dragon Isles Supplies
				provider = { "n", 198846 },	-- Cataloger Jakes
				coord = { 76.5, 34.2, THE_WAKING_SHORES },
				lockCriteria = { 1, "questID", 70409 },	-- Archeologist Artifact Notes
				sym = {{ "select", "itemID", 198854 }},	-- Archeologist Artifact Notes
				groups = {
					objective(3, {	-- 0/1 Archeologist Artifact Notes
						provider = { "i", 198854 },	-- Archeologist Artifact Notes
					}),
				},
			}),
			q(71141, {	-- Gills with Gall
				sourceQuests = {
					65439,	-- To the Dragon Isles! (H)
					67700,	-- To the Dragon Isles! (A)
				},
				provider = { "n", 193304 },	-- Ru'kroszk
				coord = { 59.7, 51.2, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/1 Gurblbrblr the Invader slain
						provider = { "n", 197211 },	-- Gurblbrblr the Invader
						coord = { 58.0, 46.4, THE_WAKING_SHORES },
					}),
				},
			}),
			q(66368, {	-- Island In A Storm
				sourceQuests = { 66369 },	-- The Earthen Ward
				provider = { "n", 187609 },	-- Earthcaller Yevaa
				coord = { 37.4, 71.8, THE_WAKING_SHORES },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/10 Blazing Manifestation slain
						provider = { "n", 186336 },	-- Blazing Manifestation
						coord = { 37.8, 73.0, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 Melter Igneous slain
						provider = { "n", 188226 },	-- Melter Igneous
						coord = { 37.8, 75.0, THE_WAKING_SHORES },
					}),
					i(191837),	-- Earthen Charm
				},
			}),
			q(70042, {	-- Opportunities Abound
				sourceQuests = {
					70125,	-- Where is Wrathion? (A)
					69910,	-- Where is Wrathion? (H)
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 193838 },	-- Vish the Sneak
				coord = { 76.6, 33.6, THE_WAKING_SHORES },
				classes = { ROGUE },
				groups = {
					objective(1, {	-- 0/1 Golden Expedition Compass
						providers = {
							{ "i", 198133 },	-- Golden Expedition Compass
							{ "o", 378997 },	-- Golden Expedition Compass
						},
						coord = { 75.8, 33.5, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 Shiny Surveyor Scope
						providers = {
							{ "i", 198134 },	-- Shiny Surveyor Scope
							{ "o", 378999 },	-- Shiny Surveyors Scope
						},
						coord = { 76.5, 33.1, THE_WAKING_SHORES },
					}),
					objective(3, {	-- 0/1 Jeb's Supply Pack
						provider = { "i", 198135 },	-- Jeb's Supply Pack
						coord = { 75.6, 36.6, THE_WAKING_SHORES },
						cr = 187321,	-- Primal Lava Elemental
					}),
					o(379000, {	-- Jeb's Backup Supply Pack
						coord = { 76.7, 34.2, THE_WAKING_SHORES },
						groups = { i(198139) },	-- Jeb's Underwear
					}),
				},
			}),
			q(69965, {	-- Quality Assurance
				sourceQuests = { 66110 },	-- Give Peace a Chance
				provider = { "n", 192438 },	-- Haephesta
				coord = { 76.4, 34.4, THE_WAKING_SHORES },
			}),
			q(66003, {	-- Rings To Bind Them
				provider = { "n", 187609 },	-- Earthcaller Yevaa
				coord = { 37.4, 71.8, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/12 Molten Binding Rings
						provider = { "i", 191278 },	-- Molten Binding Rings
						crs = {
							186261,	-- Restless Lava
							186336,	-- Blazing Manifestation
							187785,	-- Surging Magma
							188669,	-- Restless Lava
							191363,	-- Manifested Inferno
							201154,	-- Surging Magma
						},
					}),
					i(194384),	-- Elemental Binding Ring
				},
			}),
			q(70414, {	-- Shaky Grounds
				provider = { "n", 195234 },	-- Earthmender Govrum
				coord = { 37.0, 55.8, THE_WAKING_SHORES },
				qi = 198980,	-- Shattering Totem (PQI!)
				groups = {
					objective(1, {	-- 0/3 Trapped Cavestone freed
						provider = { "n", 195568 },	-- Trapped Cavestone
					}),
					i(200617),	-- Shattering Totem
					i(198980),	-- Shattering Totem
				},
			}),
			q(66369, {	-- The Earthen Ward
				sourceQuests = { 66003 },	-- Rings To Bind Them
				provider = { "n", 187609 },	-- Earthcaller Yevaa
				coord = { 37.4, 71.8, THE_WAKING_SHORES },
				groups = {
					i(191837),	-- Earthen Charm
				},
			}),
			------ Evoker Quests ------
			q(70446, {	-- A Personal History
				provider = { "n", 193456 },	-- Archivist Edress
				coord = { 25.0, 56.2, THE_WAKING_SHORES },
				classes = { EVOKER },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
			}),
			q(70159, {	-- A Taste of Home
				provider = { "n", 194462 },	-- Talon Scaralesh
				coord = { 47.1, 82.9, THE_WAKING_SHORES },
				races = { DRACTHYR_HORDE },
				groups = {
					objective(1, {	-- 0/1 Ask Sous-Chef Butterfingers for ingredients
						provider = { "n", 193115 },	-- Sous-Chef Butterfingers
						coord = { 47.0, 82.6, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 Bilgewater-Imported Imitation Crab
						provider = { "i", 198447 },	-- Bilgewater-Imported Imitation Crab
					}),
					objective(3, {	-- 0/1 Fine Suramar Vintage
						provider = { "i", 198446 },	-- Fine Suramar Vintage
					}),
					objective(4, {	-- 0/1 Ask Ka'ro the Chopper for ingredients
						provider = { "n", 194471 },	-- Ka'ro the Chopper <Cook>
						coord = { 47.8, 83.2, THE_WAKING_SHORES },
					}),
					objective(6, {	-- 0/1 Charred Zandali Chilis
						provider = { "i", 198445 },	-- Charred Zandali Chilis
					}),
					objective(7, {	-- 0/1 Raw Zandali Chilis
						provider = { "i", 198530 },	-- Raw Zandali Chilis
					}),
				},
			}),
			q(70164, {	-- A Tinker's Chance
				provider = { "n", 194136 },	-- Eraleshk
				coord = { 65.4, 58.5, THE_WAKING_SHORES },
				classes = { EVOKER },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				groups = {
					objective(4, {	-- 0/1 Orb retrieved
						provider = { "o", 382100 },	-- Repaired Titan Orb
						coord = { 65.5, 58.5, THE_WAKING_SHORES },
					}),
				},
			}),
			q(70742, {	-- Runs in the Family
				sourceQuests = { 70446 },	-- A Personal History
				provider = { "n", 192795 },	-- Scalecommander Emberthal
				coord = { 44.7, 64.1, THE_WAKING_SHORES },
				classes = { EVOKER },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				groups = {
					objective(1, {	-- 0/3 Proxy: Tablet 1 Shades Killed [DNT] slain
						providers = {
							{ "n", 196442 },	-- Fragment of Jealousy
							{ "n", 196920 },	-- Fragment of Despair
						},
						coord = { 44.2, 63.8, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 First Obsidian Fragment examined
						provider = { "o", 381344 },	-- Obsidian Fragment
						coord = { 44.1, 63.8, THE_WAKING_SHORES },
					}),
					objective(3, {	-- 0/3 Proxy: Tablet 2 Shades Killed [DNT] slain
						providers = {
							{ "n", 196447 },	-- Fragment of Despair
							{ "n", 196825 },	-- Fragment of Disloyalty
						},
						coord = { 43.6, 62.8, THE_WAKING_SHORES },
					}),
					objective(4, {	-- 0/1 Second Obsidian Fragment examined
						provider = { "o", 381345 },	-- Obsidian Fragment
						coord = { 43.6, 62.8, THE_WAKING_SHORES },
					}),
					objective(5, {	-- 0/1 Obsidian Teleporter examined
						provider = { "o", 381688 },	-- Obsidian Teleporter
						coord = { 43.5, 62.7, THE_WAKING_SHORES },
					}),
					objective(6, {	-- 0/2 Proxy: Tablet 3 Shades Killed [DNT] slain
						providers = {
							{ "n", 196826 },	-- Fragment of Cruelty
							{ "n", 196829 },	-- Fragment of Insanity
						},
						coord = { 43.2, 62.8, THE_WAKING_SHORES },
					}),
					objective(7, {	-- 0/1 Final Obsidian Fragment examined
						provider = { "o", 381346 },	-- Obsidian Fragment
						coord = { 43.2, 62.8, THE_WAKING_SHORES },
					}),
				},
			}),
			q(70148, {	-- Without Purpose
				provider = { "n", 192438 },	-- Hephaesta
				coord = { 76.4, 34.4, THE_WAKING_SHORES },
				classes = { EVOKER },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				groups = {
					objective(1, {	-- 0/1 Talk to Kholmar
						provider = { "n", 192563 },	-- Kholmar Sunrunner <Blacksmithing Trainer>
						coord = { 76.4, 34.4, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 Talk to Toninaar
						provider = { "n", 192558 },	-- Toninaar <Skinning Trainer>
						coord = { 76.6, 34.8, THE_WAKING_SHORES },
					}),
					objective(3, {	-- 0/1 Talk to Aster
						provider = { "n", 187257 },	-- Aster Cloudgaze
						coord = { 75.8, 33.4, THE_WAKING_SHORES },
					}),
					objective(4, {	-- 0/1 Find Talon Ethrethi
						provider = { "n", 194289 },	-- Talon Ethrethi
						coord = { 74.8, 35.0, THE_WAKING_SHORES },
					}),
				},
			}),
			------ Alt Quests ------
			q(72293, {	-- Adventuring in the Dragon Isles
				sourceQuests = {
					70125,	-- Where is Wrathion? (A)
					69910,	-- Where is Wrathion? (H)
				},
				provider = { "n", 193362 },	-- Sendrax
				coord = { 76.6, 33.7, THE_WAKING_SHORES },
				lockCriteria = { 1, "questID", 69911 },	-- Excuse the Mess
				isBreadcrumb = true,
				groups = {
					objective(1, {	-- 0/1 Zone chosen from Scouting Map
						provider = { "n", 198386 },	-- Scouting Map
					}),
				},
			}),
			q(72266, {	-- The Waking Shores
				sourceQuests = { 72293 },	-- Adventuring in the Dragon Isles
				provider = { "n", 198386 },	-- Scouting Map
				coord = { 76.5, 34.2, THE_WAKING_SHORES },
				lockCriteria = { 1, "questID", 69911 },	-- Excuse the Mess
				isBreadcrumb = true,
			}),
			q(72267, {	-- Ohn'ahran Plains
				sourceQuests = { 72293 },	-- Adventuring in the Dragon Isles
				provider = { "n", 198386 },	-- Scouting Map
				coord = { 76.5, 34.2, THE_WAKING_SHORES },
				lockCriteria = { 1, "questID", 65779 },	-- Into the Plains
				isBreadcrumb = true,
			}),
			q(72268, {	-- Azure Span
				sourceQuests = { 72293 },	-- Adventuring in the Dragon Isles
				provider = { "n", 198386 },	-- Scouting Map
				coord = { 76.5, 34.2, THE_WAKING_SHORES },
				lockCriteria = { 1, "questID", 65686 },	-- To the Azure Span
				isBreadcrumb = true,
			}),
			q(72269, {	-- Thaldraszus
				sourceQuests = { 72293 },	-- Adventuring in the Dragon Isles
				provider = { "n", 198386 },	-- Scouting Map
				coord = { 76.5, 34.2, THE_WAKING_SHORES },
				lockCriteria = { 1, "questID", 66244 },	-- To Valdrakken
				isBreadcrumb = true,
			}),
			n(BONUS_OBJECTIVES, {
				q(66076, {	-- Ancient Hornswog
					provider = { "n", 187111 },	-- Ancient Hornswog
					coord = { 77.6, 22.2, THE_WAKING_SHORES },
					timeline = { REMOVED_11_0_0 },
					groups = {
						objective(1, {	-- 0/1 Ancient Hornswog slain
							provider = { "n", 187111 },	-- Ancient Hornswog
							coord = { 77.4, 22.2, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66117, {	-- Clear the Battlefield
					sourceQuests = { 66116 },	-- The Primary Threat
					coord = { 58.9, 76.6, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/100% Stop the primalist assault
							providers = {
								{ "n", 187078 },	-- Enraged Shards
								{ "n", 187079 },	-- Convoked Tremor
								{ "n", 187084 },	-- Galestrike Primalist
								{ "n", 187089 },	-- Flashfrost Tarasek
								{ "n", 187175 },	-- Galestrike Primalist
								{ "n", 187206 },	-- Rumbling Primalist
								{ "n", 190095 },	-- Primal Avalanche
								{ "n", 187081 },	-- Enraged Tremor
								{ "n", 187085 },	-- Galestrike Primalist
								{ "n", 187172 },	-- Rumbling Primalist
								{ "n", 187203 },	-- Frozen Revenant
								{ "n", 187207 },	-- Galestrike Primalist
							},
						}),
					},
				}),
				q(65994, {	-- Djaradin Djustice
					sourceQuests = {
						65990,	-- Deliver Whelps From Evil
						65989,	-- Invader Djaradin
					},
					coord = { 67.6, 38.5, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/100% Djaradin camp invaded
							providers = {
								{ "n", 195853 },	-- Qalashi Trainee
								{ "n", 186704 },	-- Qalashi Crustshaper
								{ "n", 190767 },	-- Qalashi Metalshaper
								{ "n", 191446 },	-- Qalashi Scoundrel
								{ "n", 195672 },	-- Qalashi Scoundrel
								{ "n", 186792 },	-- Qalashi Skirmisher
								{ "n", 191136 },	-- Qalashi Flameshatter
								{ "n", 191899 },	-- Qalashi Marauder
								{ "n", 195678 },	-- Qalashi Marauder
								{ "n", 190766 },	-- Qalashi Ragetamer
								{ "n", 195616 },	-- Qalashi Marauder
								{ "n", 209606 },	-- Test humanoid
							},
						}),
					},
				}),
				q(66956, {	-- Dragonhunter Igordan
					provider = { "n", 191611 },	-- Dragonhunter Igordan
					coord = { 64.3, 33.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Dragonhunter Igordan slain
							provider = { "n", 191611 },	-- Dragonhunter Igordan
							coord = { 64.2, 33.0, THE_WAKING_SHORES },
						}),
					},
				}),
				q(70648, {	-- Firava the Rekindler
					provider = { "n", 195915 },	-- Firava the Rekindler
					coord = { 56.9, 25.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Firava the Rekindler slain
							provider = { "n", 195915 },	-- Firava the Rekindler
							coord = { 54.6, 21.4, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66960, {	-- Klozicc the Ascended
					provider = { "n", 187209 },	-- Klozicc the Ascended
					coord = { 54.7, 82.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Klozicc the Ascended slain
							provider = { "n", 187209 },	-- Klozicc the Ascended
							coord = { 54.8, 82.2, THE_WAKING_SHORES },
						}),
					},
				}),
				q(66074, {	-- Primal Scythid Queen
					provider = { "n", 184853 },	-- Primal Scythid Queen
					coord = { 81.3, 37.7, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Primal Scythid Queen slain
							provider = { "n", 184853 },	-- Primal Scythid Queen
							coord = { 81.2, 37.8, THE_WAKING_SHORES },
						}),
					},
				}),
				q(70196, {	-- Pruning the Preserve
					sourceQuests = {
						66079,	-- Wrathion Awaits
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					coord = { 44.4, 82.1, THE_WAKING_SHORES },
					DisablePartySync = true,	-- TODO: Figure out what Quest blocks it
					groups = {
						objective(1, {	-- 0/100% Kill Proto-dragons
							providers = {
								{ "n", 190812 },	-- Wild Proto-Drake
								{ "n", 191775 },	-- Wild Proto-Drake
								{ "n", 191800 },	-- Wild Proto-Drake
								{ "n", 194086 },	-- Wild Proto-Drake
								{ "n", 191278 },	-- Wild Proto-Drake
								{ "n", 191777 },	-- Wild Proto-Drake
								{ "n", 191804 },	-- Wild Proto-Drake
								{ "n", 194092 },	-- Wild Proto-Drake
								{ "n", 199150 },	-- Protective Proto-Drake
								{ "n", 191395 },	-- Wild Proto-Drake
								{ "n", 191779 },	-- Wild Proto-Drake
								{ "n", 192187 },	-- Sparring Proto-Drake
							},
						}),
					},
				}),
				q(70751, {	-- Terillod the Devout
					provider = { "n", 193171 },	-- Terillod the Devout
					coord = { 60.6, 82.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Terillod the Devout slain
							provider = { "n", 193171 },	-- Terillod the Devout
							coord = { 60.6, 83.0, THE_WAKING_SHORES },
						}),
					},
				}),
			}),
			n(HIDDEN_QUESTS, {
				q(72101, {	-- Release Kite: Apex Canopy
					name = "Release Kite: Apex Canopy",
					coord = { 24.0, 89.9, THE_WAKING_SHORES },
				}),
				q(72103, {	-- Release Kite: Concord Observatory
					name = "Release Kite: Concord Observatory",
					coord = { 57.2, 46.4, THE_WAKING_SHORES },
				}),
				q(72098, {	-- Release Kite: Crumbling Life Archway
					name = "Release Kite: Crumbling Life Archway",
					coord = { 56.8, 58.0, THE_WAKING_SHORES },
				}),
				q(72099, {	-- Release Kite: Hatchery Observatory
					name = "Release Kite: Hatchery Observatory",
					coord = { 61.7, 80.8, THE_WAKING_SHORES },
				}),
				q(72105, {	-- Release Kite: Life-Binder Conservatory
					name = "Release Kite: Life-Binder Conservatory",
					coord = { 57.0, 20.0, THE_WAKING_SHORES },
				}),
				q(72100, {	-- Release Kite: Obsidian Observatory
					name = "Release Kite: Obsidian Observatory",
					coord = { 43.6, 63.8, THE_WAKING_SHORES },
				}),
				q(72097, {	-- Release Kite: Skytop Observatory
					name = "Release Kite: Skytop Observatory",
					coord = { 73.0, 52.9, THE_WAKING_SHORES },
				}),
				q(72102, {	-- Release Kite: The Overflowing Spring
					name = "Release Kite: The Overflowing Spring",
					coord = { 50.3, 55.6, THE_WAKING_SHORES },
				}),
				q(72104, {	-- Release Kite: Uktulut Backwater
					name = "Release Kite: Uktulut Backwater",
					coord = { 48.9, 39.9, THE_WAKING_SHORES },
				}),
				q(72096, {	-- Release Kite: Wingrest Embassy
					name = "Release Kite: Wingrest Embassy",
					coord = { 73.2, 37.8, THE_WAKING_SHORES },
				}),
				q(72059, {	-- Stay awhile and listen: Commander Lethanak
					name = "Stay awhile and listen: Commander Lethanak",
					sourceQuests = { 66788 },	-- Eggcited for the Future
					provider = { "n", 195212 },	-- Commander Lethanak
					coord = { 62.7, 72.2, THE_WAKING_SHORES },
					isDaily = true,	-- possible weekly?
				}),
				q(70206, {	-- Stay awhile and listen: Veritistrasz: 1
					name = "Stay awhile and listen: Veritistrasz: 1",
					sourceQuests = { 66114 },	-- For the Benefit of the Queen
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70543, {	-- Stay awhile and listen: Veritistrasz: 2
					name = "Stay awhile and listen: Veritistrasz: 2",
					sourceQuests = { 70206 },	-- Veritistrasz: 1
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70544, {	-- Stay awhile and listen: Veritistrasz: 3
					name = "Stay awhile and listen: Veritistrasz: 3",
					sourceQuests = { 70543 },	-- Veritistrasz: 2
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70217, {	-- Stay awhile and listen: Veritistrasz: 4
					name = "Stay awhile and listen: Veritistrasz: 4",
					sourceQuests = { 70544 },	-- Veritistrasz: 3
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70546, {	-- Stay awhile and listen: Veritistrasz: 5
					name = "Stay awhile and listen: Veritistrasz: 5",
					sourceQuests = { 70217 },	-- Veritistrasz: 4
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70547, {	-- Stay awhile and listen: Veritistrasz: 6
					name = "Stay awhile and listen: Veritistrasz: 6",
					sourceQuests = { 70546 },	-- Veritistrasz: 5
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70219, {	-- Stay awhile and listen: Veritistrasz: 7
					name = "Stay awhile and listen: Veritistrasz: 7",
					sourceQuests = { 70547 },	-- Veritistrasz: 6
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70548, {	-- Stay awhile and listen: Veritistrasz: 8
					name = "Stay awhile and listen: Veritistrasz: 8",
					sourceQuests = { 70219 },	-- Veritistrasz: 7
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70223, {	-- Stay awhile and listen: Veritistrasz: 9
					name = "Stay awhile and listen: Veritistrasz: 9",
					sourceQuests = { 70548 },	-- Veritistrasz: 8
					provider = { "n", 194076 },	-- Veritistrasz
					coord = { 57.8, 66.7, THE_WAKING_SHORES },
				}),
				q(70709, {	-- Talk to: Wu'de Prepfoot
					name = "Talk to: Wu'de Prepfoot",
					sourceQuests = { 65691 },	-- The Shadow of His Wings
					provider = { "n", 196072 },	-- Wu'de Prepfoot
					coord = { 35.1, 47.2, THE_WAKING_SHORES },
					isDaily = true,	-- possible weekly?
				}),
				-- Theory In Practice moved temporarily to HQTs
				-- To Skytop Observatory moved temporarily to HQTs
				-- TODO: for the two above mentioned chains, how do we sort these types of things going forward? Also, is Skytop an actual quest or should this be a NYI/Never Implemented?
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THE_WAKING_SHORES, {
			n(QUESTS, {
				q(66898),	-- triggered during 'The Shadow of His Wings' (65691)
				q(70872),	-- Quack Weekly Trigger (spellID 390284)
				q(70262),	-- triggered with 'Memories Revived' (70268)
				q(72353),	-- triggers during 'Adventuring in the Dragon Isles' (72293) when any zone is chosen by player (spellID 394163)
				q(70767),	-- triggers when 'Tale of the Outsider' becomes available for Tarjin the Blind
				q(70768),	-- triggers when 'Tale of the Outsider' completes (spellID 388144)
				q(70770),	-- triggers when 'Tale of the Elders' becomes available for Tarjin the Blind
				q(70769),	-- triggers when 'Tale of the Elders' completes (spellID 388145)
				q(70772),	-- triggers when 'Tale of the Warlord' becomes available for Tarjin the Blind
				q(70771),	-- triggers when 'Tale of the Warlord' completes (spellID 388146)
				q(70776),	-- triggers when 'Tale of the Magma Pact' becomes available for Tarjin the Blind
				q(70775),	-- triggers when 'Tale of the Magma Pact' completes (spellID 388148)
				q(70774),	-- triggers when 'Tale of the Slumbering' becomes available for Tarjin the Blind
				q(70773),	-- triggers when 'Tale of the Slumbering' completes (spellID 388147)
				q(70778),	-- triggers when 'Tale of the Weakling' becomes available for Tarjin the Blind
				-- q(70777),	-- triggers when 'Tale of the Weakling' completes (spellID 388149)
				q(72804),	-- Flag Weekly Tracking Quest [DNT] (spellID 397184) [triggers when 'Tale of the Phoenix' completes]
				q(70218),	-- Dialogue before you can pick up the quest "A Dragon's Day Off"

				-- TODO: how do we sort these types of things going forward? Also, is Skytop an actual quest or should this be a NYI/Never Implemented?
				q(72178, {	-- Theory in Practice: Baron von Swoopenbite
					name = "Theory in Practice: Baron von Swoopenbite",
					sourceQuests = {
						69901,	-- Bring In the Expert
						69900,	-- Identifying the Source
					},
					altQuests = {
						-- 72178,	-- Theory in Practice: Baron von Swoopenbite
						72174,	-- Theory in Practice: Bob
						72179,	-- Theory in Practice: Lord Firegiggle
						72177,	-- Theory in Practice: Mr.Nibbles
						72176,	-- Theory in Practice: Toughscale
					},
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
				}),
				q(72174, {	-- Theory in Practice: Bob
					name = "Theory in Practice: Bob",
					sourceQuests = {
						69901,	-- Bring In the Expert
						69900,	-- Identifying the Source
					},
					altQuests = {
						72178,	-- Theory in Practice: Baron von Swoopenbite
						-- 72174,	-- Theory in Practice: Bob
						72179,	-- Theory in Practice: Lord Firegiggle
						72177,	-- Theory in Practice: Mr.Nibbles
						72176,	-- Theory in Practice: Toughscale
					},
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
				}),
				q(72179, {	-- Theory in Practice: Lord Firegiggle
					name = "Theory in Practice: Lord Firegiggle",
					sourceQuests = {
						69901,	-- Bring In the Expert
						69900,	-- Identifying the Source
					},
					altQuests = {
						72178,	-- Theory in Practice: Baron von Swoopenbite
						72174,	-- Theory in Practice: Bob
						-- 72179,	-- Theory in Practice: Lord Firegiggle
						72177,	-- Theory in Practice: Mr.Nibbles
						72176,	-- Theory in Practice: Toughscale
					},
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
				}),
				q(72177, {	-- Theory in Practice: Mr.Nibbles
					name = "Theory in Practice: Mr.Nibbles",
					sourceQuests = {
						69901,	-- Bring In the Expert
						69900,	-- Identifying the Source
					},
					altQuests = {
						72178,	-- Theory in Practice: Baron von Swoopenbite
						72174,	-- Theory in Practice: Bob
						72179,	-- Theory in Practice: Lord Firegiggle
						-- 72177,	-- Theory in Practice: Mr.Nibbles
						72176,	-- Theory in Practice: Toughscale
					},
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
				}),
				q(72176, {	-- Theory in Practice: Toughscale
					name = "Theory in Practice: Toughscale",
					sourceQuests = {
						69901,	-- Bring In the Expert
						69900,	-- Identifying the Source
					},
					altQuests = {
						72178,	-- Theory in Practice: Baron von Swoopenbite
						72174,	-- Theory in Practice: Bob
						72179,	-- Theory in Practice: Lord Firegiggle
						72177,	-- Theory in Practice: Mr.Nibbles
						-- 72176,	-- Theory in Practice: Toughscale
					},
					provider = { "n", 192298 },	-- Tyrgon
					coord = { 46.0, 81.5, THE_WAKING_SHORES },
				}),
				q(72089, {	-- To Skytop Observatory
					name = "To Skytop Observatory",
					provider = { "n", 193287 },	-- Lord Andestrasz
					coord = { 57.7, 66.9, THE_WAKING_SHORES },
				}),
				o(404260, {	-- Riddle Solved!
					timeline = { ADDED_10_1_5 },
					questID = 76451,
					coord = { 67.1, 56.8, THE_WAKING_SHORES},
				}),
			}),
		}),
	}),
}));
