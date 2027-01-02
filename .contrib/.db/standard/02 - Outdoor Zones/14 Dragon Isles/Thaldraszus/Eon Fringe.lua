---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local GO_IN_EVERYWHERE_INN_AT_2ND_FLOOR_BORROW_DESCRIPTION = createLocalizationString({
	readable = "Go in Everywhere Inn at 2nd floor, borrow Melly's Metronographer, use it near Bartender...",
	constant = "GO_IN_EVERYWHERE_INN_AT_2ND_FLOOR_BORROW_DESCRIPTION",
	export = true,
	text = {
		en = "Go in Everywhere Inn at 2nd floor, borrow Melly's Metronographer, use it near Bartender Bob, buy Infinitea from Bartender Blob and fly at coords, use it and interact with object to summon rare",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "进入处处旅店第2层，借用梅莉的节拍测量仪，在调酒师鲍勃附近使用它，从调酒师布洛布处购买无限茶并飞到坐标处，使用它并与物体互动以召唤稀有怪",
		-- TODO: tw = "",
	},
});
local TIMER_STARTS_RIGHT_AFTER_YOU_BUY_IT_DESCRIPTION = createLocalizationString({
	readable = "Timer starts right after you buy it.",
	constant = "TIMER_STARTS_RIGHT_AFTER_YOU_BUY_IT_DESCRIPTION",
	export = true,
	text = {
		en = "Timer starts right after you buy it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "购买后计时立即开始。",
		-- TODO: tw = "",
	},
});
local USE_NEXT_TO_BARTENDER_BOB_DESCRIPTION = createLocalizationString({
	readable = "Use next to 'Bartender Bob'.",
	constant = "USE_NEXT_TO_BARTENDER_BOB_DESCRIPTION",
	export = true,
	text = {
		en = "Use next to 'Bartender Bob'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在“调酒师鲍勃”旁边使用。",
		-- TODO: tw = "",
	},
});

local EON_FRINGE = createHeader({
	readable = "Eon's Fringe",
	icon = 2026009,
	text = {
		en = "Eon's Fringe",
		de = "Grenze des Äons",
		es = "Margen del Eón",
		-- TODO: mx = "",
		fr = "marges des Éons",
		it = "Confine degli Eoni",
		ko = "영겁의 끝자락",
		pt = "Orla do Eon",
		ru = "Грань Эпохи",
		cn = "纪元边界",
		tw = "紀元邊境",
	},
});

maproot(DRAGON_ISLES, THALDRASZUS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(EON_FRINGE, {
			timeline = { ADDED_10_1_5 },
			groups = {
				n(ACHIEVEMENTS, {
					ach(19507, {	-- Fringe Benefits
						timeline = { ADDED_10_2_6 },
						sym = {{ "achievement_criteria" }},
						groups = {
							i(248105, {	-- Valdrakken Sconce (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
				}),
				n(QUESTS, {
					q(77437, {	-- Eon's Fringe
						provider = { "n", 209020 },	-- Siaszerathel
						coord = { 79.0, 44.5, VALDRAKKEN },
						isBreadcrumb = true,
					}),

					q(76350, {	-- The Chronosmith
						sourceQuests = { 77437 },	-- Eon's Fringe
						provider = { "n", 195773 },	-- Temporal Investigator Tempo
						coord = { 54.7, 81.6, THALDRASZUS },
					}),
					q(75935, {	-- Time, Signature
						sourceQuests = { 77437 },	-- Eon's Fringe
						provider = { "n", 204990 },	-- Melly Teletone
						coord = { 54.9, 81.6, THALDRASZUS },
					}),
					q(76598, {	-- Rough Edges
						sourceQuests = { 77437 },	-- Eon's Fringe
						provider = { "n", 208052 },	-- Nozdormu
						coord = { 54.7, 81.4, THALDRASZUS },
					}),

					--- `The Chronosmith` quest chain ---
					q(76352, {	-- Chronohammer Time!
						sourceQuests = { 76350 },	-- The Chronosmith
						provider = { "n", 205679 },	-- Ironus Coldsteel
						coord = { 52.5, 80.4, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/100% Destroy time-displaced creatures and rifts to charge the hammer
								providers = {
									{ "n", 207285 },	-- Un'Gorian Protoshell
									{ "o", 404255 },	-- Time Rift Arch
									{ "n", 207286 },	-- Un'Gorian Protohorn
									{ "n", 207147 },	-- Fel-Blessed Highborne
									{ "n", 207152 },	-- Fel Queen's Guard
									{ "n", 207175 },	-- Whispering Lurker
									{ "n", 207171 },	-- Whispering Behemoth
									{ "n", 205865 },	-- Zal'kir the Chosen <The Maw of K'Tanth>
									{ "n", 209204 },	-- Fel Lieutenant Koltharius
								},
							}),
						},
					}),
					q(76354, {	-- For the Hoard!
						sourceQuests = { 76350 },	-- The Chronosmith
						provider = { "n", 205679 },	-- Ironus Coldsteel
						coord = { 52.5, 80.4, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/10 Ironus's Prized Possessions
								provider = { "i", 208053 },	-- Ironus's Prized Possessions
							}),
							i(208469),	-- At-a-Stall Crystal (QI!)
							i(208466),	-- Celestial Carrot (QI!)
							i(208463),	-- Helm of Somnation (QI!)
							i(208468),	-- L4WG1V3R Mechakey (QI!)
							i(208467),	-- Larval Quintessence (QI!)
							i(208461),	-- Some Book of Medivh (QI!)
							i(208465),	-- The Cheers of Elune (QI!)
							i(208460),	-- The Coffee Stained Skull of Dul'gan (QI!)
							i(208464),	-- The Firestone Containment Jar (QI!)
							i(208462),	-- Vial of the Funswell (QI!)
						}
					}),
					q(76355, {	-- If a Hammer Can Break a Lock...
						sourceQuests = {
							76352,	-- Chronohammer Time!
							76354,	-- For the Hoard!
						},
						provider = { "n", 205679 },	-- Ironus Coldsteel
						coord = { 52.5, 80.4, THALDRASZUS },
					}),
					q(76258, {	-- By Time Fire be Purged!
						sourceQuests = { 76355 },	-- If a Hammer Can Break a Lock...
						provider = { "n", 208825 },	-- Ironus Coldsteel
						coord = { 52.2, 80.6, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 The Heart of the Timeforge
								provider = { "i", 208482 },	-- The Heart of the Timeforge
								coord = { 52.0, 83.0, THALDRASZUS },
								cr = 206134,	-- Slagnaros <Molten Slag Lord>
							}),
							i(206763),	-- Kabluey (PET!)
						}
					}),
					q(76356, {	-- Sword Stealing Searers
						sourceQuests = { 76355 },	-- If a Hammer Can Break a Lock...
						provider = { "n", 208825 },	-- Ironus Coldsteel
						coord = { 52.2, 80.6, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Seashellamayne the Shattered
								providers = {
									{ "i", 208100 },	-- Seashellamayne the Shattered
									{ "o", 406369 },	-- Seashellamayne
								},
								coord = { 52.2, 81.6, THALDRASZUS },
							}),
						}
					}),

					--- `Time, Signature` quests chain ---
					q(77432, {	-- Pedgi the Parched
						sourceQuests = { 75935 },	-- Time, Signature
						provider = { "n", 204990 },	-- Melly Teletone
						coord = { 52.3, 81.8, THALDRASZUS },
						groups = {
							objective(4, {	-- 0/1 Beverage for Pedgi
								provider = { "i", 206520 },	-- Beverage for Pedgi
							}),
							i(206524),	-- Eonized Latte (QI!)
							i(206523),	-- Five-Eon Energy (QI!)
							i(206521),	-- Single Black Coffee
						},
					}),
					q(75949, {	-- Downbeat Data
						sourceQuests = { 77432 },	-- Pedgi the Parched
						provider = { "n", 204990 },	-- Melly Teletone
						coord = { 52.3, 81.8, THALDRASZUS },
						groups = {
							objective(2, {	-- 0/100% Banish Off-Beat Entities with Melly's Device
								provider = { "n", 207490 },	-- Time Flies
								coord = { 52.0, 81.4, THALDRASZUS },
							}),
							objective(3, {	-- 0/1 Pedgi's Spare Sunglasses
								provider = { "i", 208235 },	-- Pedgi's Spare Sunglasses
							}),
							i(208236),	-- Melly's Metronographer (QI!)
						},
					}),
					q(75966, {	-- Compose Yourself
						sourceQuests = { 75949 },	-- Downbeat Data
						provider = { "n", 204990 },	-- Melly Teletone
						coord = { 52.3, 81.7, THALDRASZUS },
					}),
					q(74942, {	-- Grime Lies Where You're Killing Slimes
						sourceQuests = { 75966 },	-- Compose Yourself
						provider = { "n", 204987 },	-- Pedgi
						coord = { 53.8, 87.7, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/8 Time Grime
								providers = {
									{ "i", 204263 },	-- Time Grime
									{ "o", 401293 },	-- Time Grime Pile
								},
								coords = {
									{ 53.3, 85.6, THALDRASZUS },
									{ 54.0, 86.9, THALDRASZUS },
									{ 54.3, 88.7, THALDRASZUS },
								},
							}),
						},
					}),
					q(74476, {	-- Slime Dies When You're Having Fun
						sourceQuests = { 75966 },	-- Compose Yourself
						provider = { "n", 204987 },	-- Pedgi
						coord = { 53.8, 87.7, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/12 Time Slimes slain
								providers = {
									{ "n", 202450 },	-- Time Slime
									{ "n", 208915 },	-- Half Time Slime
									{ "n", 202460 },	-- Half-Time Slime
									{ "n", 208914 },	-- Time Slime
									{ "n", 208916 },	-- Quarter Time Slime
								},
							}),
						},
					}),
					q(76552, {	-- In Sync
						sourceQuests = {
							74942,	-- Grime Lies Where You're Killing Slimes
							74476,	-- Slime Dies When You're Having Fun
						},
						provider = { "n", 204990 },	-- Melly Teletone
						coord = { 53.7, 87.7, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Take the Upgraded Metronographer.
								provider = { "o", 404470 },	-- Melly's Metronographer ++
								coord = { 53.8, 87.7, THALDRASZUS },
							}),
							objective(6, {	-- 0/1 Melly's Metronographer++
								provider = { "i", 208401 },	-- Melly's Metronographer++
							}),
						},
					}),
					q(75986, {	-- Feats Per Minute
						sourceQuests = { 76552 },	-- In Sync
						provider = { "n", 204990 },	-- Melly Teletone
						coord = { 53.7, 87.7, THALDRASZUS },
						qi = 208401,	-- Melly's Metronographer++ (PQI!)
						groups = {
							objective(1, {	-- 0/1 Sync and Slay Time Slime Prime
								provider = { "n", 202453 },	-- Time Slime Prime
								coord = { 56.2, 88.2, THALDRASZUS },
							}),
							i(206997),	-- Gilded Sunglasses (COSMETIC!)
						},
					}),
				}),

				n(QUESTS, sharedData({ isDaily = true }, {
					q(76269, {	-- A Mislaid Egg
						provider = { "n", 205424 },	-- Chromie
						coord = { 52.1, 81.6, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Red Dragon Egg
								providers = {
									{ "i", 206394 },	-- Red Dragon Egg
									{ "o", 403652 },	-- Red Dragon Egg
								},
							}),
							objective(3, {	-- 0/1 Place the Red Dragon Egg
								provider = { "o", 403651 },	-- Place the Red Dragon Egg
							}),
						},
					}),
					q(76266, {	-- A Multitude of Tasks
						provider = { "n", 205424 },	-- Chromie
						coord = { 52.1, 81.6, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Talk to Chromie to come up with an alternative solution.
								provider = { "n", 205424 },	-- Chromie
								coord = { 52.2, 81.6, THALDRASZUS },
							}),
							objective(3, {	-- 0/1 Deal with Adventurers
								provider = { "n", 206216 },	-- Adventurer Rugan
								coord = { 52.2, 81.6, THALDRASZUS },
							}),
							i(206474),	-- Smelly Cheese
							i(206447),	-- Task List for Adventurers (QI!)
						},
					}),
					q(76251, {	-- Fowl Beasts
						provider = { "n", 206072 },	-- Nathanos Marris
						coord = { 52.2, 81.7, THALDRASZUS },
						maps = { THE_AZURE_SPAN },
						groups = {
							objective(1, {	-- 0/10 Kill Fowl Beasts
								provider = { "n", 206073 },	-- Fowl Beast
								coord = { 70.4, 9.8, THE_AZURE_SPAN },
							}),
						},
					}),
					q(75466, {	-- Lost Time-Lost Vikings
						provider = { "n", 203769 },	-- Bartender Bob
						coord = { 52.1, 81.5, THALDRASZUS },
						maps = { VALDRAKKEN },
						qi = 204989,	-- Eric's Camera (PQI!)
						groups = {
							objective(3, {	-- 0/1 Olaf convinced to return
								provider = { "n", 204046 },	-- Olaf
								coord = { 74.0, 49.8, VALDRAKKEN },
							}),
							objective(6, {	-- 0/1 Baelog convinced to return
								provider = { "n", 204044 },	-- Baelog
								coord = { 71.0, 58.4, VALDRAKKEN },
							}),
							objective(9, {	-- 0/1 Eric's picture taken
								provider = { "n", 204045 },	-- Eric "The Swift"
								coord = { 57.2, 41.8, VALDRAKKEN },
							}),
						},
					}),
					q(75988, {	-- Lucky Hearthstone Card
						provider = { "n", 205604 },	-- Anduin Wrynn
						coord = { 52.1, 81.5, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Enchanted Card Swarm slain
								provider = { "n", 205602 },	-- Enchanted Card Swarm
								coord = { 58.2, 36.6, THALDRASZUS },
							}),
							objective(2, {	-- 0/1 Anduin's Lucky Hearthstone Card
								provider = { "i", 206022 },	-- Anduin's Lucky Hearthstone Card
								coord = { 58.2, 36.6, THALDRASZUS },
								cr = 205602,	-- Enchanted Card Swarm
							}),
						},
					}),
					q(76246, {	-- Manastorm Mystique
						provider = { "n", 205769 },	-- Soridormi
						coord = { 52.1, 81.6, THALDRASZUS },
					}),
					q(76162, {	-- Missing Mojo
						provider = { "n", 205793 },	-- Vol'jin
						coord = { 52.3, 81.6, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Vol'jin's Mojo
								provider = { "i", 206171 },	-- Vol'jin's Mojo
								coord = { 53.4, 87.4, THALDRASZUS },
								cr = 205798,	-- Vol'jin's Mojo
							}),
						},
					}),
					q(76244, {	-- Prince in Peril
						provider = { "n", 206018 },	-- Stormwind Guard
						coord = { 52.2, 81.5, THALDRASZUS },
						maps = { THE_AZURE_SPAN },
						groups = {
							objective(1, {	-- 0/8 Riverpaw Gnolls slain
								providers = {
									{ "n", 206023 },	-- Riverpaw Deadeye <Temporally Displaced>
									{ "n", 206024 },	-- Riverpaw Outrunner <Temporally Displaced>
									{ "n", 206048 },	-- Matriarch Bluepelt <Temporally Displaced>
								},
								coords = {
									{ 30.0, 37.6, THE_AZURE_SPAN },
									{ 29.8, 36.8, THE_AZURE_SPAN },
									{ 30.0, 38.2, THE_AZURE_SPAN },
								},
							}),
							objective(2, {	-- 0/1 Prince Llane Wrynn Freed
								provider = { "n", 206039 },	-- Prince Llane Wrynn <Prince of Stormwind>
								coord = { 29.8, 38.4, THE_AZURE_SPAN },
							}),
						},
					}),
					q(76076, {	-- Small Things
						provider = { "n", 205424 },	-- Chromie
						coord = { 52.1, 81.6, THALDRASZUS },
					}),
					q(75990, {	-- Star-Crossed Lovers
						provider = { "n", 205424 },	-- Chromie
						coord = { 52.1, 81.6, THALDRASZUS },
						groups = {
							objective(3, {	-- 0/8 Pale Duskblossom
								providers = {
									{ "i", 206695 },	-- Pale Duskblossom
									{ "o", 404232 },	-- Pale Duskblossom
								},
							}),
							objective(4, {	-- 0/1 Give Duskblossoms to Malfurion
								provider = { "n", 207194 },	-- Malfurion Stormrage
							}),
						},
					}),
					q(75971, {	-- Squeaky Toy of Time and Space
						provider = { "n", 205769 },	-- Soridormi
						coord = { 52.1, 81.6, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Time-Displaced Toy
								providers = {
									{ "i", 206161 },	-- Time-Displaced Toy
									{ "o", 403081 },	-- Time-Displaced Toy
								},
								coord = { 54.2, 75.5, THALDRASZUS },
							}),
							objective(2, {	-- 0/1 Time-Displaced Toy returned
								provider = { "o", 403508 },	-- Cat Toy
							}),
						},
					}),
					q(75989, {	-- The Black Prince Parade
						provider = { "n", 203769 },	-- Bartender Bob
						coord = { 52.1, 81.5, THALDRASZUS },
						groups = {
							i(206683),	-- Wrathion's Tab (QI!)
						},
					}),
					q(75657, {	-- Time-Lost Trio
						provider = { "n", 205424 },	-- Chromie
						coord = { 52.1, 81.6, THALDRASZUS },
					}),
					q(75970, {	-- Tracked Through Time
						provider = { "n", 205424 },	-- Chromie
						coord = { 52.1, 81.6, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Time-Lost Cub rescued
								provider = { "n", 205317 },	-- Time-Lost Cub
								coord = { 59.2, 76.8, THALDRASZUS },
							}),
							objective(2, {	-- 0/1 Time-Lost Cub returned to Mother Bear
								provider = { "n", 207920 },	-- Mother Bear Corpse
							}),
						},
					}),
					q(75991, {	-- What Could Have Been
						provider = { "n", 203769 },	-- Bartender Bob
						coord = { 52.1, 81.5, THALDRASZUS },
					}),
					q(75987, {	-- Woolomancer
						provider = { "n", 205769 },	-- Soridormi
						coord = { 52.1, 81.6, THALDRASZUS },
						groups = {
							objective(2, {	-- 0/8 Polymorphed Creatures dispelled
								providers = {
									{ "n", 206042 },	-- Boralus Guard
									{ "n", 206170 },	-- Confused Fox
								},
							}),
							objective(3, {	-- 0/1 Wand of Mass Polymorph
								providers = {
									{ "i", 206368 },	-- Wand of Mass Polymorph
									{ "o", 403541 },	-- Wand of Mass Polymorph
								},
							}),
							objective(4, {	-- 0/1 Daelin and Jaina conversation
								provider = { "n", 206057 },	-- Daelin Proudmoore
							}),
						},
					}),
				})),
				n(RARES, {
					n(205865, {	-- Zal'kir the Chosen <The Maw of K'Tanth>
						coord = { 59.8, 70.6, THALDRASZUS },
						questID = 76170,
						isDaily = true,
						groups = {
							i(208168),	-- Black Blade of K'tanth
							i(208172),	-- Bloodstained Runecrook
							i(208170),	-- Runeaxe of the Last Resistance
						},
					}),
					n(201664, {	-- Temporal Investi-gator
						sourceQuests = { 75986 },	-- Feats Per Minute
						description = GO_IN_EVERYWHERE_INN_AT_2ND_FLOOR_BORROW_DESCRIPTION,
						cost = { { "i", 208448, 1 } },	-- 1x Infinitea
						coords = {
							{ 52.3, 81.4, THALDRASZUS },	-- Everywhere Inn
							{ 54.6, 85.9, THALDRASZUS },	-- Rare summon spot
						},
						questID = 75479,
						isDaily = true,
						groups = { i(206993) },	-- Investi-gator's Pocketwatch (TOY!)
					}),
				}),
				n(VENDORS, {
					n(207463, {	-- Bartender Blob
						sourceQuests = { 75986 },	-- Feats Per Minute
						coord = { 52.1, 81.4, THALDRASZUS },
						provider = { "i", 208449 },	-- Melly's Metronographer+++ (QI!)
						groups = {
							i(208448, {	-- Infinitea
								description = TIMER_STARTS_RIGHT_AFTER_YOU_BUY_IT_DESCRIPTION
							}),
						},
					}),
					n(209220, {	-- Ironus Coldsteel <Chronosmith>
						sourceQuests = {
							76258,	-- By Time Fire be Purged!
							76356,	-- Sword Stealing Searers
						},
						coord = { 52.2, 80.8, THALDRASZUS },
						groups = {
							i(12837, {	-- Plans: Masterwork Stormhammer (RECIPE!)
								cost = {
									{ "i", 12655, 5 },	-- 5x Enchanted Thorium Bar
									{ "i", 12360, 5 },	-- 5x Arcanite Bar
									{ "c", DRAGON_SUPPLIES, 250 },
								},
							}),
							i(206352, {	-- Plans: The Shatterer (RECIPE!)
								cost = {
									{ "i", 3860, 5 },	-- 5x Mithril Bar
									{ "i", 12360, 5 },	-- 5x Arcanite Bar
									{ "c", DRAGON_SUPPLIES, 250 },
								},
							}),
							i(206351, {	-- Plans: Truesilver Champion (RECIPE!)
								cost = {
									{ "i", 6037, 5 },	-- 5x Truesilver Bar
									{ "i", 12360, 5 },	-- 5x Arcanite Bar
									{ "c", DRAGON_SUPPLIES, 250 },
								},
							}),
							i(206927, {	-- Depleted Chronoforged Mallet (COSMETIC!)
								cost = { { "c", DRAGON_SUPPLIES, 600 } },
							}),
							i(206928, {	-- Echoing Temporadic Gavel (COSMETIC!)
								cost = { { "c", DRAGON_SUPPLIES, 600 } },
							}),
							i(206926, {	-- Off-Sync Off-Hammer (COSMETIC!)
								cost = { { "c", DRAGON_SUPPLIES, 600 } },
							}),
							i(248105, {	-- Valdrakken Sconce (DECOR!)
								sourceAchievement = 19507,	-- Fringe Benefits
								timeline = { ADDED_11_2_7 },
								cost = { { "c", DRAGON_SUPPLIES, 150 } },
							}),
						},
					}),
					n(204990, {	-- Melly Teletone
						coord = { 52.2, 81.4, THALDRASZUS },
						groups = {
							i(208449, {	-- Melly's Metronographer+++ (QI!)
								description = USE_NEXT_TO_BARTENDER_BOB_DESCRIPTION,
							}),
						},
					}),
				}),
			},
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THALDRASZUS, {
			n(EON_FRINGE, {
				timeline = { ADDED_10_1_5 },
				groups = {
					q(77172),	-- weekly lockout for Encapsulated Destiny (itemID 207002) as reward from daily quest
					q(77335),	-- after Zal'kir the Chosen <The Maw of K'Tanth> kill, keep pop with 76170 on every kill
					q(78094),	-- when toy Investi-gator's Pocketwatch (itemID 206993) was looted
				},
			}),
		}),
	}),
}));
