---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_QUEST_IS_AVAILABLE_TO_TAUREN_UPON_REACHING_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Tauren upon reaching level 10.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_TAUREN_UPON_REACHING_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Tauren upon reaching level 10.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "牛头人玩家达到10级后可以接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_TAUREN_UPON_REACHING_05987_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Tauren upon reaching level 20.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_TAUREN_UPON_REACHING_05987_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Tauren upon reaching level 20.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "牛头人玩家达到20级后可以接取此任务。",
		-- TODO: tw = "",
	},
});
local THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_F8D92_DESCRIPTION = createLocalizationString({
	readable = "The pamphlet that starts this quest is sent to Tauren in their Mailbox upon reaching th...",
	constant = "THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_F8D92_DESCRIPTION",
	export = true,
	text = {
		en = "The pamphlet that starts this quest is sent to Tauren in their Mailbox upon reaching the specified level.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "牛头人玩家达到指定等级后，起始此任务的小册子会发送到其邮箱。",
		-- TODO: tw = "",
	},
});

maproot(KALIMDOR, MULGORE, {
	lore = "A land of windswept mesas and grassy plains, Mulgore is the tauren's ancestral homeland. Centaur often send raiding parties into Mulgore, and the tauren, now with the help of their Horde allies, beat them back. Tauren are naturally a nomadic people, and their tent cities are scattered across the landscape and change with the seasons and the weather.\n\nNow that they are members of the Horde, the tauren have constructed several permanent settlements, including fortified Dalsh-Beran and their capital of Thunder Bluff.",
	icon =
		-- #if CLASSIC_ANNIVERSARY
		132243,	-- Ability_Mount_Kodo_01
		-- #else
		236809,
		-- #endif
	maps = {
		8,	-- Palemane Rock
		9,	-- The Venture Co. Mine
	},
	groups = {
		m(CAMP_NARACHE, {
			lore = "Camp Narache is the starting area and town for the Tauren, which is located in southern Mulgore at the northern edge of the Red Cloud Mesa. Tauren Shamans will find their first totem quest here for the Earth Totem. Camp Narache is the main village of the Hawkwind Tribe, and its Chief is a member of that Tribe.",
			icon =
				-- #if CLASSIC_ANNIVERSARY
				134174,	-- INV_Misc_Head_Tauren_01
				-- #else
				236454,
				-- #endif
			-- #if BEFORE MOP
			zoneTextAreaIDs = {
				221,	-- Camp Narache
			},
			-- #endif
			groups = {
				battlepets({
					sym = {{"select","speciesID",
						385,	-- Mouse (PET!)
						386,	-- Prairie Dog (PET!)
						378,	-- Rabbit (PET!)
					}},
				}),
				n(QUESTS, {
					q(752, {	-- A Humble Task (1/2)
						qg = 2981,	-- Chief Hawkwind
						coord = { 44.2, 76.0, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(753, {	-- A Humble Task (2/2)
						sourceQuest = 752,	-- A Humble Task (1/2)
						qg = 2991,	-- Greatmother Hawkwind
						coord = { 50.0, 81.0, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Water Pitcher
								providers = {
									{ "i", 4755 },	-- Water Pitcher
									{ "o", 2907 },	-- Water Pitcher
								},
								coord = { 50.2, 81.3, MULGORE },
							}),
						},
					}),
					q(24857, {	-- Attack on Camp Narache
						provider = { "o", 3076 },	-- Dirt-stained Map
						qi = 4850,	-- Bristleback Attack Plans (PQI!)
						coord = { 63.3, 82.6, MULGORE },
						timeline = { ADDED_3_3_0, REMOVED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							i(4911, {	-- Thick Bark Buckler
								timeline = { REMOVED_4_0_3 },
							}),
						},
					}),
					q(781, {	-- Attack on Camp Narache
						providers = {
							{ "i", 4851 },	-- Dirt-stained Map
							{ "o", 3076 },	-- Dirt-stained Map
						},
						qi = 4850,	-- Bristleback Attack Plans (PQI!)
						coord = { 63.3, 82.6, MULGORE },
						timeline = { REMOVED_3_3_0 },
						races = HORDE_ONLY,
						groups = {
							i(4911, {	-- Thick Bark Buckler
								timeline = { REMOVED_4_0_3 },
							}),
						},
					}),
					q(3376, {	-- Break Sharptusk!
						qg = 3209,	-- Brave Windfeather
						coord = { 44.8, 76.6, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						lvl = 3,
						groups = {
							objective(1, {	-- 0/1 Chief Sharptusk Thornmantle's Head
								provider = { "i", 10459 },	-- Chief Sharptusk Thornmantle's Head
								coord = { 64.6, 77.8, MULGORE },
								cr = 8554,	-- Chief Sharptusk Thornmantle
							}),
							i(10635),	-- Painted Chain Leggings
							i(10636),	-- Nomadic Gloves
						},
					}),
					q(1519, {	-- Call of Earth (1/3)
						altQuests = { 1516 },	-- Call of Earth (1/3 Durotar)
						qg = 5888,	-- Seer Ravenfeather
						coord = { 44.8, 76.2, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						classes = { SHAMAN },
						lvl = 4,
						groups = {
							objective(1, {	-- 0/2 Ritual Salve
								provider = { "i", 6634 },	-- Ritual Salve
								cr = 2953,	-- Bristleback Shaman
							}),
						},
					}),
					q(1520, {	-- Call of Earth (2/3)
						sourceQuest = 1519,	-- Call of Earth (1/3)
						altQuests = { 1517 },	-- Call of Earth (2/3 Durotar)
						qg = 5888,	-- Seer Ravenfeather
						qi = 6635,	-- Earth Sapta
						coord = { 44.8, 76.2, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						classes = { SHAMAN },
						lvl = 4,
					}),
					q(1521, {	-- Call of Earth (3/3)
						sourceQuest = 1520,	-- Call of Earth (2/3)
						altQuests = { 1518 },	-- Call of Earth (3/3 Durotar)
						qg = 5891,	-- Minor Manifestation of Earth
						qi = 6656,	-- Rough Quartz
						coord = { 53.8, 80.4, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						classes = { SHAMAN },
						lvl = 4,
						-- #if BEFORE CATA
						groups = {
							recipe(8071),	-- Stoneskin Totem
							i(5175, {	-- Earth Totem
								description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
							}),
						},
						-- #endif
					}),
					q(31165, {	-- Calligraphed Note
						qg = 44927,	-- Rohaku Stonehoof
						coord = { 34.0, 54.0, CAMP_NARACHE },
						timeline = { ADDED_5_0_4, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { MONK },
						qi = 85203,	-- Calligraphed Note (PQI!)
					}),
					q(27015, {	-- Consecrated Note
						qg = 44927,	-- Rohaku Stonehoof
						coords = {
							-- #if AFTER MOP
							{ 34.0, 54.0, CAMP_NARACHE },
							-- #else
							{ 46.2, 82.4, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { PALADIN },
						qi = 60752,	-- Consecrated Note (PQI!)
					}),
					q(1462, {	-- Earth Sapta
						sourceQuest = 1519,	-- Call of Earth (1/3)
						altQuests = { 1463 },	-- Earth Sapta (Durotar)
						qg = 5888,	-- Seer Ravenfeather
						coord = { 44.8, 76.2, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						classes = { SHAMAN },
						repeatable = true,
						lvl = 4,
						-- #if BEFORE CATA
						groups = {
							i(6635),	-- Earth Sapta
						},
						-- #endif
					}),
					q(3092, {	-- Etched Note
						sourceQuest = 747,	-- The Hunt Begins
						qg = 2980,	-- Grull Hawkwind
						qi = 9565,	-- Etched Note
						coords = {
							-- #if AFTER MOP
							{ 39.4, 37.0, CAMP_NARACHE },
							-- #elseif AFTER CATA
							{ 49.0, 78.2, MULGORE },
							-- #else
							{ 44.9, 77.1, MULGORE },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { HUNTER },
					}),
					q(14461, {	-- Feed of Evil
						sourceQuests = {
							14456,	-- Rite of Courage
							14455,	-- Stop the Thorncallers
						},
						qg = 36694,	-- Adana Thunderhorn
						coords = {
							-- #if AFTER MOP
							{ 31.0, 50.6, CAMP_NARACHE },
							-- #else
							{ 46.2, 82.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						qi = 49539,	-- Adana's Torch (PQI!)
					}),
					q(14458, {	-- Go to Adana
						sourceQuest = 24852,	-- Our Tribe, Imprisoned
						qg = 2980,	-- Grull Hawkwind
						coords = {
							-- #if AFTER MOP
							{ 39.4, 37.0, CAMP_NARACHE },
							-- #else
							{ 49.0, 78.2, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
					}),
					q(27014, {	-- Hallowed Note
						qg = 44927,	-- Rohaku Stonehoof
						coords = {
							-- #if AFTER MOP
							{ 34.0, 54.0, CAMP_NARACHE },
							-- #else
							{ 46.2, 82.4, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { PRIEST },
						qi = 60751,	-- Hallowed Note (PQI!)
					}),
					q(27066, {	-- Healing in a Flash [Cata] / Learning the Word [MoP+] (Tauren)
						sourceQuest = 27014,	-- Hallowed Note
						qg = 37724,	-- Seer Ravenfeather <Priest Trainer>
						-- #if BEFORE MOP
						coord = { 45.0, 75.2, MULGORE },
						-- #endif
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { PRIEST },
					}),
					q(24861, {	-- Last Rites, First Rites
						sourceQuest = 14460,	-- Rite of Honor
						qg = 2981,	-- Chief Hawkwind
						coords = {
							-- #if AFTER MOP
							{ 27.6, 28.4, CAMP_NARACHE },
							-- #else
							{ 45.2, 75.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Offering Placed
								provider = { "i", 50465 },	-- Water Pitcher
							}),
						},
					}),
					q(24852, {	-- Our Tribe, Imprisoned
						sourceQuest = 14452,	-- Rite of Strength
						qg = 2980,	-- Grull Hawkwind
						coords = {
							-- #if AFTER MOP
							{ 39.4, 37.0, CAMP_NARACHE },
							-- #else
							{ 49.0, 78.2, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Braves Freed
								provider = { "o", 202112 },	-- Quilboar Cage
								coord = { 52.1, 80.2, MULGORE },
							}),
							i(57198),	-- Red Cloud Gloves
							i(131867, {	-- Red Cloud Handwraps
								timeline = { ADDED_7_0_3 },
							}),
							i(57215),	-- Quill Impaled Boots
						},
					}),
					q(27027, {	-- Primal Strike (Tauren)
						sourceQuest = 3093,	-- Rune-Inscribed Note
						qg = 3062,	-- Meela Dawnstrider <Shaman Trainer>
						coords = {
							-- #if AFTER MOP
							{ 45.0, 75.0, CAMP_NARACHE },
							-- #else
							{ 45.0, 76.0, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { SHAMAN },
					}),
					q(27067, {	-- Rejuvenating Touch [Cata] / Moonfire [MoP+] (Tauren)
						sourceQuest = 3094,	-- Verdant Note
						qg = 3060,	-- Gart Mistrunner <Druid Trainer>
						-- #if BEFORE MOP
						coord = { 45.2, 75.2, MULGORE },
						-- #endif
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { DRUID },
					}),
					q(14456, {	-- Rite of Courage
						sourceQuest = 14458,	-- Go To Adana
						qg = 36694,	-- Adana Thunderhorn
						coords = {
							-- #if AFTER MOP
							{ 31.0, 50.6, CAMP_NARACHE },
							-- #else
							{ 46.2, 82.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Stolen Rifle
								provider = { "i", 49535 },	-- Stolen Rifle
								cr = 36708,	-- Bristleback Gun Thief
							}),
							--
							i(57201),	-- Robes of the Sun
							i(57218),	-- Rabbit Chaser's Leggings
							i(131871, {	-- Rabbit Chaser's Greaves
								timeline = { ADDED_7_0_3 },
							}),
							i(57224),	-- Longstalker's Rifle
						},
					}),
					q(14460, {	-- Rite of Honor
						sourceQuests = {
							14461,	-- Feed of Evil
							14459,	-- The Battleboars
						},
						qg = 36694,	-- Adana Thunderhorn
						coords = {
							-- #if AFTER MOP
							{ 31.0, 50.6, CAMP_NARACHE },
							-- #else
							{ 46.2, 82.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Mane of Thornmantle
								provider = { "i", 50473 },	-- Mane of Thornmantle
								cr = 36712,	-- Chief Squealer Thornmantle
							}),
							--
							i(57203),	-- Slippers of High Honor
							i(57220),	-- Sunwalker's Belt
							i(131872, {	-- Sunwalker's Waistcord
								timeline = { ADDED_7_0_3 },
							}),
							i(57792),	-- Bag of Thorns
						},
					}),
					q(14452, {	-- Rite of Strength
						sourceQuest = 14449,	-- The First Step
						qg = 2980,	-- Grull Hawkwind
						coords = {
							-- #if AFTER MOP
							{ 39.4, 37.0, CAMP_NARACHE },
							-- #else
							{ 49.0, 78.2, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Bristleback Invaders slain
								providers = {
									{ "n", 36943 },	-- Bristleback Invader
								},
							}),
							i(57199),	-- Sun Bleached Bracer
							i(131868, {	-- Sun Bleached Armbands
								timeline = { ADDED_7_0_3 },
							}),
							i(57216),	-- Mud Splattering Hammer
							i(57231),	-- Red Ceremonial Dagger
						},
					}),
					q(757, {	-- Rite of Strength
						sourceQuest = 755,	-- Rites of the Earthmother (1/3)
						qg = 2982,	-- Seer Graytongue
						coord = { 42.6, 92.0, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Bristleback Belt
								provider = { "i", 4770 },	-- Bristleback Belt
								crs = {
									2952,	-- Bristleback Quilboar
									2953,	-- Bristleback Shaman
								},
							}),
							i(12448, {	-- Light Hunting Rifle
								timeline = { REMOVED_1_7_0 },
							}),
							i(1382),	-- Rock Mace
							i(1383),	-- Stone Tomahawk
							i(2137),	-- Whittling Knife
							i(5776),	-- Elder's Cane
							i(5777),	-- Brave's Axe
						},
					}),
					q(24215, {	-- Rite of the Winds
						sourceQuest = 23733,	-- Rites of the Earthmother
						qg = 36803,	-- Dyami Windsoar
						coords = {
							-- #if AFTER MOP
							{ 15.4, 30.4, CAMP_NARACHE },
							-- #else
							{ 41.2, 76.0, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = { i(49652) },	-- Water of Vision (QI!)
					}),
					q(23733, {	-- Rites of the Earthmother
						sourceQuest = 24861,	-- Last Rites, First Rites
						qg = 2981,	-- Chief Hawkwind
						coords = {
							-- #if AFTER MOP
							{ 27.6, 28.4, CAMP_NARACHE },
							-- #else
							{ 45.2, 75.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
					}),
					q(755, {	-- Rites of the Earthmother (1/3)
						sourceQuest = 753,	-- A Humble Task (2/2)
						qg = 2981,	-- Chief Hawkwind
						coord = { 44.2, 76.1, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
					}),
					q(763, {	-- Rites of the Earthmother (2/3)
						sourceQuest = 757,	-- Rite of Strength
						qg = 2981,	-- Chief Hawkwind
						qi = 4783,	-- Totem of Hawkwind
						coord = { 44.2, 76.1, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
					}),
					q(3093, {	-- Rune-Inscribed Note
						sourceQuest = 747,	-- The Hunt Begins
						qg = 2980,	-- Grull Hawkwind
						qi = 9552,	-- Rune-Inscribed Note
						coords = {
							-- #if AFTER MOP
							{ 39.4, 37.0, CAMP_NARACHE },
							-- #elseif AFTER CATA
							{ 49.0, 78.2, MULGORE },
							-- #else
							{ 44.9, 77.1, MULGORE },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { SHAMAN },
					}),
					q(3091, {	-- Simple Note
						sourceQuest = 747,	-- The Hunt Begins
						qg = 2980,	-- Grull Hawkwind
						qi = 9547,	-- Simple Note
						coords = {
							-- #if AFTER MOP
							{ 39.4, 37.0, CAMP_NARACHE },
							-- #elseif AFTER CATA
							{ 49.0, 78.2, MULGORE },
							-- #else
							{ 44.9, 77.1, MULGORE },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { WARRIOR },
					}),
					q(14455, {	-- Stop the Thorncallers
						sourceQuest = 14458,	-- Go To Adana
						qg = 36694,	-- Adana Thunderhorn
						coords = {
							-- #if AFTER MOP
							{ 31.0, 50.6, CAMP_NARACHE },
							-- #else
							{ 46.2, 82.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Bristleback Thorncaller slain
								provider = { "n", 36697 },	-- Bristleback Thorncaller
							}),
							i(57232),	-- Thorn-Proof Wristguard
							i(57200),	-- Thorncaller Trousers
							i(57217),	-- Thorned Cinch
							i(131870, {	-- Thorned Links
								timeline = { ADDED_7_0_3 },
							}),
						},
					}),
					q(14459, {	-- The Battleboars
						sourceQuests = {
							14456,	-- Rite of Courage
							14455,	-- Stop the Thorncallers
						},
						qg = 36694,	-- Adana Thunderhorn
						coords = {
							-- #if AFTER MOP
							{ 31.0, 50.6, CAMP_NARACHE },
							-- #else
							{ 46.2, 82.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Armored Battleboar slain
								provider = { "n", 36696 },	-- Armored Battleboar
								coord = { 45.2, 88.8, MULGORE },
							}),
							i(57202),	-- Scarred Battleboar Chest
							i(131869, {	-- Scarred Battleboar Breastplate
								timeline = { ADDED_7_0_3 },
							}),
							i(57219),	-- Braided Boarskin Belt
						},
					}),
					q(780, {	-- The Battleboars
						sourceQuest = 750,	-- The Hunt Continues
						qg = 2980,	-- Grull Hawkwind
						coord = { 44.9, 77.1, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Battleboar Snout
								provider = { "i", 4848 },	-- Battleboar Snout
								crs = {
									2966,	-- Battleboar
									2954,	-- Bristleback Battleboar
								},
							}),
							objective(2, {	-- 0/8 Battleboar Flank
								provider = { "i", 4849 },	-- Battleboar Flank
								crs = {
									2966,	-- Battleboar
									2954,	-- Bristleback Battleboar
								},
							}),
							i(6059),	-- Nomadic Vest
						},
					}),
					q(27020, {	-- The First Lesson (Tauren)
						sourceQuest = 3091,	-- Simple Note
						qg = 3059,	-- Harutt Thunderhorn <Warrior Trainer>
						-- #if BEFORE MOP
						coord = { 45.0, 75.6, MULGORE },
						-- #endif
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { WARRIOR },
					}),
					q(14449, {	-- The First Step
						qg = 2981,	-- Chief Hawkwind
						coords = {
							-- #if AFTER MOP
							{ 27.6, 28.4, CAMP_NARACHE },
							-- #else
							{ 45.2, 75.6, MULGORE },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = HORDE_ONLY,
					}),
					q(747, {	-- The Hunt Begins
						qg = 2980,	-- Grull Hawkwind
						coord = { 44.9, 77.1, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Plainstrider Meat
								provider = { "i", 4739 },	-- Plainstrider Meat
								cr = 2955,	-- Plainstrider
							}),
							objective(2, {	-- 0/7 Plainstrider Feather
								provider = { "i", 4740 },	-- Plainstrider Feather
								cr = 2955,	-- Plainstrider
							}),
							i(4954),	-- Nomadic Belt
							i(4910),	-- Painted Chain Gloves
						},
					}),
					q(750, {	-- The Hunt Continues
						sourceQuest = 747,	-- The Hunt Begins
						qg = 2980,	-- Grull Hawkwind
						coord = { 44.9, 77.1, MULGORE },
						timeline = { REMOVED_4_0_3 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Mountain Cougar Pelt
								provider = { "i", 4742 },	-- Mountain Cougar Pelt
								cr = 2961,	-- Mountain Cougar
							}),
							i(4908),	-- Nomadic Bracers
							i(4913),	-- Painted Chain Belt
						},
					}),
					q(27021, {	-- The Hunter's Path (Tauren)
						sourceQuest = 3092,	-- Etched Note
						qg = 3061,	-- Lanka Farshot <Hunter Trainer>
						-- #if BEFORE MOP
						coord = { 45.2, 75.4, MULGORE },
						-- #endif
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { HUNTER },
					}),
					q(27023, {	-- The Way of the Sunwalkers (Tauren)
						sourceQuest = 27015,	-- Consecrated Note
						qg = 37737,	-- Sunwalker Helaku <Paladin Trainer>
						-- #if BEFORE MOP
						coord = { 45.0, 75.6, MULGORE },
						-- #endif
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { PALADIN },
					}),
					q(31166, {	-- Tiger Palm
						qg = 63327,	-- Shoyu
						coord = { 27.8, 28.6, CAMP_NARACHE },
						timeline = { ADDED_5_0_4, REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { MONK },
					}),
					q(3094, {	-- Verdant Note
						sourceQuest = 747,	-- The Hunt Begins
						qg = 2980,	-- Grull Hawkwind
						qi = 9581,	-- Verdant Note
						coords = {
							-- #if AFTER MOP
							{ 39.4, 37.0, CAMP_NARACHE },
							-- #elseif AFTER CATA
							{ 49.0, 78.2, MULGORE },
							-- #else
							{ 44.9, 77.1, MULGORE },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { TAUREN },
						classes = { DRUID },
					}),
				}),
				n(ZONE_DROPS, {
					i(1388, {	-- Crooked Staff
						timeline = { REMOVED_4_0_3 },
						cr = 2953,	-- Bristleback Shaman
					}),
					i(1384, {	-- Dull Blade
						crs = {
							-- #if AFTER CATA
							36708,	-- Bristleback Gun Thief
							-- #else
							2952,	-- Bristleback Quilboar
							-- #endif
						},
					}),
					i(4951, {	-- Squealer's Belt
						timeline = { REMOVED_4_0_3 },
						-- #if AFTER 10.1.7
						isBounty = true,
						-- #endif
						cr = 3229,	-- "Squealer" Thornmantle
					}),
				}),
			},
		}),
		n(ACHIEVEMENTS, {
			ach(736),	-- Explore Mulgore
		}),
		battlepets({
			sym = {{"select","speciesID",
				385,	-- Mouse (PET!)
				386,	-- Prairie Dog (PET!)
				378,	-- Rabbit (PET!)
			}},
			groups = {
				pet(477),	-- Gazelle Fawn (PET!)
			},
		}),
		explorationHeader({
			exploration(404),	-- Bael'dun Digsite
			exploration(222),	-- Bloodhoof Village
			exploration(221),	-- Camp Narache
			-- #if AFTER CATA
			exploration(4835),	-- Camp Sungraze
			-- #endif
			exploration(818),	-- Palemane Rock
			exploration(224),	-- Ravaged Caravan
			exploration(220),	-- Red Cloud Mesa
			exploration(225),	-- Red Rocks
			-- #if AFTER CATA
			exploration(4836),	-- Stonetalon Pass
			-- #endif
			exploration(820),	-- The Golden Plains
			visit_exploration(821,{coord={61.9,64.1,MULGORE}}),	-- The Rolling Plains
			exploration(360),	-- The Venture Co. Mine
			exploration(1638),	-- Thunder Bluff
			exploration(397),	-- Thunderhorn Water Well
			exploration(398),	-- Wildmane Water Well
			exploration(819),	-- Windfury Ridge
			exploration(396),	-- Winterhoof Water Well
		}),
		-- #if AFTER CATA
		n(FLIGHT_PATHS, {
			fp(402, {	-- Bloodhoof Village, Mulgore
				cr = 40809,	-- Tak <Wind Rider Master>
				coord = { 47.4, 58.6, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
			}),
		}),
		-- #endif
		petbattles({
			q(31575, {	-- Got one! (Naleen)
				sourceQuest = 31831,	-- Level Up!
				qg = 63067,	-- Naleen
				coord = { 49.2, 56.1, MULGORE },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31573, {	-- Learning the Ropes (Naleen)
				qg = 63067,	-- Naleen
				coord = { 49.2, 56.1, MULGORE },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31831, {	-- Level Up! (Naleen)
				sourceQuest = 31574,	-- On The Mend
				qg = 63067,	-- Naleen
				coord = { 49.2, 56.1, MULGORE },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31574, {	-- On The Mend (Naleen)
				sourceQuest = 31573,	-- Learning the Ropes
				qg = 63067,	-- Naleen
				coord = { 49.2, 56.1, MULGORE },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Battle Pets Healed
						provider = { "n", 10050 },	-- Seikwa <Stable Master>
						coord = { 47.0, 59.6, MULGORE },
					}),
				},
			}),
		}),
		n(QUESTS, {
			q(833, {	-- A Sacred Burial
				qg = 3233,	-- Lorekeeper Raintotem
				coords = {
					-- #if AFTER CATA
					{ 49.4, 17.2, MULGORE },
					-- #else
					{ 59.8, 25.6, MULGORE },
					-- #endif
				},
				races = HORDE_ONLY,
				lvl = lvlsquish(7, 7, 1),
				groups = {
					objective(1, {	-- 0/8 Bristleback Interloper slain
						provider = { "n", 3232 },	-- Bristleback Interloper
					}),
					i(57237, {	-- Cairne's First Breastplate
						timeline = { ADDED_4_0_3 },
					}),
					i(57228, {	-- Cord of Tragic Memory
						timeline = { ADDED_4_0_3 },
					}),
					i(131217, {	-- Waistband of Tragic Memory
						timeline = { ADDED_7_0_3 },
					}),
					i(57212, {	-- Slippers of Mourning
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			q(1656, {	-- A Task Unfinished
				qg = 6775,	-- Antur Fallow
				qi = 7626,	-- Bundle of Furs
				coord = { 38.6, 81.6, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
			}),
			q(743, {	-- Dangers of the Windfury
				qg = 2985,	-- Ruul Eagletalon
				coords = {
					-- #if AFTER CATA
					{ 47.4, 61.2, MULGORE },
					-- #else
					{ 47.4, 62.0, MULGORE },
					-- #endif
				},
				races = HORDE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				groups = {
					objective(1, {	-- 0/8 Windfury Talon
						provider = { "i", 4751 },	-- Windfury Talon
						crs = {
							2962,	-- Windfury Harpy
							2963,	-- Windfury Wind Witch
						},
					}),
				},
			}),
			q(746, {	-- Dwarven Digging
				qg = 2993,	-- Baine Bloodhoof
				coord = { 47.5, 60.2, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 6,
				groups = {
					objective(1, {	-- 0/5 Broken Tools
						providers = {
							{ "i", 4703 },	-- Broken Tools
							{ "o", 1685 },	-- Forge
							{ "i", 4702 },	-- Prospector's Pick
						},
						coord = { 34.0, 46.0, MULGORE },
						crs = {
							2990,	-- Bael'dun Appraiser
							2989,	-- Bael'dun Digger
						},
					}),
					i(131213, {	-- Chain Kodo-Rider's Pants
						timeline = { ADDED_7_0_3, REMOVED_7_0_3 },
					}),
					i(4969),	-- Fortified Bindings
					i(4970),	-- Rough-hewn Kodo Leggings
				},
			}),
			q(5655, {	-- Hex of Weakness [Mulgore]
				altQuests = {
					5652,	-- Hex of Weakness [Orgrimmar]
					5654,	-- Hex of Weakness [Durotar]
					5656,	-- Hex of Weakness [Thunder Bluff]
					5657,	-- Hex of Weakness [Undercity]
				},
				qg = 11407,	-- Var'jun
				coord = { 47.0, 58.8, MULGORE },
				timeline = { REMOVED_2_4_1 },
				classes = { PRIEST },
				races = { TROLL },
				lvl = 10,
				-- #if BEFORE WRATH
				groups = {
					{
						recipeID = 9035,	-- Hex of Weakness (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(24550, {	-- Journey into Thunder Bluff
				sourceQuest = 24524,	-- Wildmane Cleansing
				qg = 37024,	-- Una Wildmane
				coord = { 49.4, 17.4, MULGORE },
				timeline = { ADDED_4_0_3 },
				maps = { THUNDER_BLUFF },
				races = { TAUREN },
			}),
			q(14439, {	-- Journey into Thunder Bluff
				sourceQuest = 773,	-- Rite of Wisdom
				qg = 2994,	-- Ancestral Spirit
				coord = { 61.4, 21.0, MULGORE },
				timeline = { ADDED_4_0_1, REMOVED_4_0_3 },
				maps = { THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 3,
			}),
			q(775, {	-- Journey into Thunder Bluff
				sourceQuest = 773,	-- Rite of Wisdom
				qg = 2994,	-- Ancestral Spirit
				coord = { 61.4, 21.0, MULGORE },
				timeline = { REMOVED_4_0_1 },
				maps = { THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 3,
			}),
			q(11129, {	-- Kyle's Gone Missing!
				qg = 23618,	-- Ahab Wheathoof <The Old Rancher>
				coords = {
					-- #if AFTER CATA
					{ 48.3, 53.1, MULGORE },
					-- #else
					{ 48.2, 53.4, MULGORE },
					-- #endif
				},
				timeline = { ADDED_2_1_2 },
				races = HORDE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				groups = {
					objective(1, {	-- 0/1 Kyle Fed
						providers = {
							{ "i", 33009 },	-- Tender Strider Meat
							{ "n", 23616 },	-- Kyle the Frenzied
						},
						coord = { 48.6, 62.2, MULGORE },
						crs = {
							2956,	-- Adult Plainstrider
							2957,	-- Elder Plainstrider
							3068,	-- Mazzranache
						},
					}),
				},
			}),
			q(32670, {	-- Learn to Ride
				-- #if BEFORE 10.1.5
					-- #if AFTER SL
					description = THIS_QUEST_IS_AVAILABLE_TO_TAUREN_UPON_REACHING_DESCRIPTION,
					-- #else
					description = THIS_QUEST_IS_AVAILABLE_TO_TAUREN_UPON_REACHING_05987_DESCRIPTION,
					-- #endif
				-- #endif
				timeline = { ADDED_5_2_0, REMOVED_10_1_5 },
				races = { TAUREN },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				isBreadcrumb = true,
				DisablePartySync = true,
				lvl = 10,
			}),
			q(14087, {	-- Learn to Ride in Mulgore
				description = THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_F8D92_DESCRIPTION,
				qs = 46884,	-- Riding Training Pamphlet (QS!)
				timeline = { ADDED_3_3_0, REMOVED_4_0_1 },
				races = { TAUREN },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				lvl = lvlsquish(20, 20, 10),
			}),
			q(26188, {	-- Mazzranache
				qg = 3055,	-- Maur Raincaller
				coord = { 47.1, 56.6, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Flatland Cougar Femur
						provider = { "i", 4805 },	-- Flatland Cougar Femur
						cr = 3035,	-- Flatland Cougar
					}),
					i(57209),	-- Belt of the Prairie Wolf
					i(66616),	-- Cougar Pelt Wristwraps
					i(131494, {	-- Prairie Wolf Bracers
						timeline = { ADDED_7_0_3 },
					}),
					i(57234),	-- Swoopskin Gloves
				},
			}),
			q(766, {	-- Mazzranache
				qg = 3055,	-- Maur Raincaller
				coord = { 47.0, 57.0, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 5,
				groups = {
					objective(1, {	-- 0/1 Prairie Wolf Heart
						provider = { "i", 4804 },	-- Prairie Wolf Heart
						crs = {
							2959,	-- Prairie Stalker
							2958,	-- Prairie Wolf
							2960,	-- Prairie Wolf Alpha
						},
					}),
					objective(2, {	-- 0/1 Flatland Cougar Femur
						provider = { "i", 4805 },	-- Flatland Cougar Femur
						cr = 3035,	-- Flatland Cougar
					}),
					objective(3, {	-- 0/1 Plainstrider Scale
						provider = { "i", 4806 },	-- Plainstrider Scale
						crs = {
							2956,	-- Adult Plainstrider
							2957,	-- Elder Plainstrider
							3068,	-- Mazzranache
						},
					}),
					objective(4, {	-- 0/1 Swoop Gizzard
						provider = { "i", 4807 },	-- Swoop Gizzard
						crs = {
							2970,	-- Swoop
							2971,	-- Taloned Swoop
							2969,	-- Wiry Swoop
						},
					}),
					i(4972),	-- Cliff Runner Boots
					i(4973),	-- Plains Hunter Wristguards
				},
			}),
			q(24459, {	-- Morin Cloudstalker
				qg = 36644,	-- Ahmo Thunderhorn
				coord = { 47.6, 59.5, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(7663, {	-- New Kodo - Green
				description = [[~L.IF_YOU_ARE_ONE_OF_THE_POOR_UNFORTUNATE_DESCRIPTION]],
				qg = 3685,	-- Harb Clawhoof
				coords = {
					-- #if AFTER CATA
					{ 47.6, 58.0, MULGORE },
					-- #else
					{ 47.6, 58.4, MULGORE },
					-- #endif
				},
				timeline = { REMOVED_1_4_0 },
				races = HORDE_ONLY,
				repeatable = true,
				_drop = { "g" },
				sym = { { "select", "itemID", 18794, 18795, 18793 } },
				groups = {
					objective(1, {	-- 0/1 Green Kodo (MOUNT!)
						cost = {{ "i", 15292, 1 }},	-- Green Kodo (MOUNT!)
					}),
				},
			}),
			q(7662, {	-- New Kodo - Teal
				description = [[~L.IF_YOU_ARE_ONE_OF_THE_POOR_UNFORTUNATE_DESCRIPTION]],
				qg = 3685,	-- Harb Clawhoof
				coords = {
					-- #if AFTER CATA
					{ 47.6, 58.0, MULGORE },
					-- #else
					{ 47.6, 58.4, MULGORE },
					-- #endif
				},
				timeline = { REMOVED_1_4_0 },
				races = HORDE_ONLY,
				repeatable = true,
				_drop = { "g" },
				sym = { { "select", "itemID", 18794, 18795, 18793 } },
				groups = {
					objective(1, {	-- 0/1 Teal Kodo (MOUNT!)
						cost = {{ "i", 15293, 1 }},	-- Teal Kodo (MOUNT!)
					}),
				},
			}),
			q(20440, {	-- Poison Water
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.6, 59.5, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/6 Prairie Wolf Paw
						provider = { "i", 4758 },	-- Prairie Wolf Paw
						crs = {
							2958,	-- Prairie Wolf
							2959,	-- Prairie Stalker
							2960,	-- Prairie Wolf Alpha
						},
					}),
					objective(2, {	-- 0/4 Plainstrider Talon
						provider = { "i", 4759 },	-- Plainstrider Talon
						crs = {
							2956,	-- Adult Plainstrider
							2957,	-- Elder Plainstrider
							3068,	-- Mazzranache
						},
					}),
				},
			}),
			q(748, {	-- Poison Water
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.5, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				lvl = 4,
				groups = {
					objective(1, {	-- 0/6 Prairie Wolf Paw
						provider = { "i", 4758 },	-- Prairie Wolf Paw
						crs = {
							2959,	-- Prairie Stalker
							2958,	-- Prairie Wolf
							2960,	-- Prairie Wolf Alpha
						},
					}),
					objective(2, {	-- 0/4 Plainstrider Talon
						provider = { "i", 4759 },	-- Plainstrider Talon
						crs = {
							2956,	-- Adult Plainstrider
							2957,	-- Elder Plainstrider
							3068,	-- Mazzranache
						},
					}),
				},
			}),
			q(744, {	-- Preparation for Ceremony
				qg = 2987,	-- Eyahn Eagletalon
				coords = {
					-- #if AFTER CATA
					{ 49.6, 17.4, MULGORE },
					-- #else
					{ 37.6, 59.8, THUNDER_BLUFF },
					-- #endif
				},
				races = HORDE_ONLY,
				lvl = lvlsquish(7, 7, 1),
				groups = {
					objective(1, {	-- 0/6 Azure Feather
						provider = { "i", 4752 },	-- Azure Feather
						cr = 2964,	-- Windfury Sorceress
					}),
					objective(2, {	-- 0/6 Bronze Feather
						provider = { "i", 4753 },	-- Bronze Feather
						cr = 2965,	-- Windfury Matriarch
					}),
					i(57211, {	-- Leggings of Brown Grass
						timeline = { ADDED_4_0_3 },
					}),
					i(57227, {	-- Hewn Kodo Gloves
						timeline = { ADDED_4_0_3 },
					}),
					i(131212, {	-- Plainstrider Handguards
						timeline = { ADDED_7_0_3 },
					}),
					i(57236, {	-- Plainstrider Leg Armor
						timeline = { ADDED_4_0_3 },
					}),
					i(4968, {	-- Bound Harness
						timeline = { REMOVED_4_0_3 },
					}),
					i(4967, {	-- Tribal Warrior's Shield
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			q(24457, {	-- Rite of Vision (1/2)
				sourceQuest = 24456,	-- Thunderhorn Cleansing
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.6, 59.8, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				isBreadcrumb = true,
			}),
			q(20441, {	-- Rite of Vision (2/2)
				sourceQuest = 24457,	-- Rite of Vision (1/2)
				qg = 3054,	-- Zarlman Two-Moons
				coord = { 47.8, 57.2, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/1 Water of Vision consumed
						provider = { "i", 49651 },	-- Water of Vision
					}),
					i(57206),	-- Earthmother's Vest
					i(131363, {	-- Earthmother's Garb
						timeline = { ADDED_7_0_3 },
					}),
					i(57222),	-- Rainwalker's Bracer
				},
			}),
			q(767, {	-- Rite of Vision (1/3)
				sourceQuest = 763,	-- Rites of the Earthmother (2/3)
				qg = 2993,	-- Baine Bloodhoof
				coord = { 47.5, 60.2, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 3,
			}),
			q(771, {	-- Rite of Vision (2/3)
				sourceQuest = 767,	-- Rite of Vision (1/3)
				qg = 3054,	-- Zarlman Two-Moons
				coord = { 47.8, 57.5, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 3,
				groups = {
					objective(1, {	-- 0/2 Well Stone
						providers = {
							{ "i", 4808 },	-- Well Stone
							{ "o", 2910 },	-- Well Stone
						},
					}),
					objective(2, {	-- 0/2 Ambercorn
						providers = {
							{ "i", 4809 },	-- Ambercorn
							{ "o", 2912 },	-- Ambercorn
						},
					}),
				},
			}),
			q(772, {	-- Rite of Vision (3/3)
				sourceQuest = 771,	-- Rite of Vision (2/3)
				qg = 3054,	-- Zarlman Two-Moons
				qi = 4823,	-- Water of the Seers
				coord = { 47.8, 57.5, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 3,
				groups = {
					i(4906),	-- Rainwalker Boots
					i(4958),	-- Sun-beaten Cloak
				},
			}),
			q(773, {	-- Rite of Wisdom
				sourceQuests = {
					-- #if AFTER CATA
					20441,	-- Rite of Vision (2/2)
					-- #else
					772,	-- Rite of Vision (3/3)
					-- #endif
				},
				qgs = {
					-- #if AFTER CATA
					3233,	-- Lorekeeper Raintotem
					-- #else
					2984,	-- Seer Wiserunner
					-- #endif
				},
				coords = {
					-- #if AFTER CATA
					{ 49.4, 17.2, MULGORE },
					-- #else
					{ 32.8, 36.0, MULGORE },
					-- #endif
				},
				races =
					-- #if AFTER CATA
					TAUREN,
					-- #else
					HORDE_ONLY,
					-- #endif
				lvl = lvlsquish(3, 3, 1),
			}),
			q(14440, {	-- Rites of the Earthmother (3/3)
				sourceQuest = 14439,	-- Journey into Thunder Bluff
				qg = 36648,	-- Baine Bloodhoof <High Chieftain>
				coord = { 59.8, 51.6, THUNDER_BLUFF },
				timeline = { ADDED_4_0_1, REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 3,
				groups = {
					objective(1, {	-- 0/1 Horn of Arra'chea
						provider = { "i", 4841 },	-- Horn of Arra'chea
						coords = {
							{ 48.4, 15.6, MULGORE },
							{ 53.0, 13.2, MULGORE },
							{ 55.0, 22.0, MULGORE },
							{ 56.4, 29.0, MULGORE },
							{ 52.2, 31.2, MULGORE },
							{ 51.0, 25.8, MULGORE },
							{ 49.6, 20.8, MULGORE },
						},
						cr = 3058,	-- Arra'chea
					}),
					i(4909, {	-- Kodo Hunter's Leggings
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			q(776, {	-- Rites of the Earthmother (3/3)
				sourceQuest = 775,	-- Journey into Thunder Bluff
				qg = 3057,	-- Cairne Bloodhoof <High Chieftain>
				coord = { 59.8, 51.6, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_1 },
				races = HORDE_ONLY,
				lvl = 3,
				groups = {
					objective(1, {	-- 0/1 Horn of Arra'chea
						provider = { "i", 4841 },	-- Horn of Arra'chea
						coords = {
							{ 48.4, 15.6, MULGORE },
							{ 53.0, 13.2, MULGORE },
							{ 55.0, 22.0, MULGORE },
							{ 56.4, 29.0, MULGORE },
							{ 52.2, 31.2, MULGORE },
							{ 51.0, 25.8, MULGORE },
							{ 49.6, 20.8, MULGORE },
						},
						cr = 3058,	-- Arra'chea
					}),
					i(4909, {	-- Kodo Hunter's Leggings
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			q(14438, {	-- Sharing the Land
				qg = 36644,	-- Ahmo Thunderhorn
				coord = { 47.6, 59.5, MULGORE },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
						-- For some reason, on Retail this quest got marked as completed when [The Angerfang Menace (26189)] in Wetlands got turned in. Check if it happens vice-versa. -Exo 10-01-25
				groups = {
					objective(1, {	-- 0/15 Palemane Gnolls
						providers = {
							{ "n", 2949},	-- Palemane Tanner
							{ "n", 2950},	-- Palemane Skinner
							{ "n", 2951},	-- Palemane Poacher
							{ "n", 5786},	-- Snagglespear
						},
					}),
					i(57204, {	-- Thunderhorn Cloak
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			q(745, {	-- Sharing the Land
				qg = 2993,	-- Baine Bloodhoof
				coord = { 47.5, 60.2, MULGORE },
				timeline = { REMOVED_4_0_1 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Palemane Tanner slain
						provider = { "n", 2949 },	-- Palemane Tanner
					}),
					objective(2, {	-- 0/8 Palemane Skinner slain
						provider = { "n", 2950 },	-- Palemane Skinner
					}),
					objective(3, {	-- 0/5 Palemane Poacher slain
						provider = { "n", 2951 },	-- Palemane Poacher
					}),
					i(4960),	-- Flash Pellet
				},
			}),
			q(26180, {	-- Supervisor Fizsprocket
				sourceQuest = 751,	-- The Ravaged Caravan (2/2)
				qg = 2988,	-- Morin Cloudstalker
				coord = { 57.0, 60.4, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Fizsprocket's Clipboard
						provider = { "i", 4819 },	-- Fizsprocket's Clipboard
						coord = { 64.8, 43.4, MULGORE },
						cr = 3051,	-- Supervisor Fizsprocket
					}),
					i(57242),	-- Goblin Masher
					i(57208),	-- Trackless Sandals
					i(131493, {	-- Trackless Boots
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(765, {	-- Supervisor Fizsprocket
				sourceQuest = 751,	-- The Ravaged Caravan (2/2)
				qg = 2988,	-- Morin Cloudstalker
				coord = { 54.4, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 5,
				groups = {
					objective(1, {	-- 0/1 Fizsprocket's Clipboard
						provider = { "i", 4819 },	-- Fizsprocket's Clipboard
						coord = { 64.8, 43.4, MULGORE },
						cr = 3051,	-- Supervisor Fizsprocket
					}),
					i(4974),	-- Compact Fighting Knife
					i(4964),	-- Goblin Smasher
				},
			}),
			q(761, {	-- Swoop Hunting
				qg = 2947,	-- Harken Windtotem
				coords = {
					-- #if AFTER CATA
					{ 48.7, 58.7, MULGORE },
					-- #else
					{ 48.7, 59.3, MULGORE },
					-- #endif
				},
				races = HORDE_ONLY,
				lvl = lvlsquish(4, 4, 1),
				groups = {
					objective(1, {	-- 0/8 Trophy Swoop Quill
						provider = { "i", 4769 },	-- Swoop Hunting
						crs = {
							2970,	-- Swoop
							2969,	-- Wiry Swoop
						},
					}),
				},
			}),
			q(6061, {	-- Taming the Beast (1/3)
				sourceQuests = {
					6065,	-- The Hunter's Path [Thunder Bluff]
					6066,	-- The Hunter's Path [Mulgore]
					6067,	-- The Hunter's Path [Durotar]
				},
				qg = 3065,	-- Yaw Sharpmane <Hunter Trainer>
				coord = { 47.8, 55.6, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				classes = { HUNTER },
				lvl = 10,
				groups = {
					objective(1, {	-- Tame an Adult Plainstrider
						providers = {
							{ "n", 2956 },	-- Adult Plainstrider
							{ "i", 15914 },	-- Taming Rod
						},
					}),
				},
			}),
			q(6087, {	-- Taming the Beast (2/3)
				sourceQuest = 6061,	-- Taming the Beast (1/3)
				qg = 3065,	-- Yaw Sharpmane <Hunter Trainer>
				coord = { 47.8, 55.6, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				classes = { HUNTER },
				lvl = 10,
				groups = {
					objective(1, {	-- Tame a Prairie Stalker
						providers = {
							{ "n", 2959 },	-- Prairie Stalker
							{ "i", 15915 },	-- Taming Rod
						},
					}),
				},
			}),
			q(6088, {	-- Taming the Beast (3/3)
				sourceQuest = 6087,	-- Taming the Beast (2/3)
				qg = 3065,	-- Yaw Sharpmane <Hunter Trainer>
				coord = { 47.8, 55.6, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				classes = { HUNTER },
				lvl = 10,
				groups = {
					objective(1, {	-- Tame a Swoop
						providers = {
							{ "n", 2970 },	-- Swoop
							{ "i", 15916 },	-- Taming Rod
						},
					}),
					-- #if BEFORE CATA
					recipe(883),	-- Call Pet
					recipe(2641),	-- Dismiss Pet
					recipe(1515),	-- Tame Beast
					-- #endif
				},
			}),
			q(770, {	-- The Demon Scarred Cloak
				qs = 4854,	-- Demon Scarred Cloak (QS!)
				races = HORDE_ONLY,
				lvl = lvlsquish(6, 6, 1),
				groups = {
					i(4971),	-- Skorn's Hammer
					i(3079),	-- Skorn's Rifle
				},
			}),
			q(6065, {	-- The Hunter's Path [Thunder Bluff]
				qg = 3038,	-- Kary Thunderhorn <Hunter Trainer>
				coord = { 58.4, 88.0, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				classes = { HUNTER },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(6066, {	-- The Hunter's Path [Mulgore]
				qg = 3061,	-- Lanka Farshot <Hunter Trainer>
				coord = { 44.3, 75.7, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				classes = { HUNTER },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(6067, {	-- The Hunter's Path [Durotar]
				qg = 3171,	-- Thotar <Hunter Trainer>
				coord = { 51.9, 43.5, DUROTAR },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				classes = { HUNTER },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(861, {	-- The Hunter's Way
				altQuests = {
					860,	-- Sergra Darkthorn
					844,	-- Plainstrider Menace
				},
				qg = 3052,	-- Skorn Whitecloud
				coord = { 46.76, 60.22, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/4 Flatland Prowler Claw
						provider = { "i", 5203 },	-- Flatland Prowler Claw
						cr = 3566,	-- Flatland Prowler
					}),
				},
			}),
			q(749, {	-- The Ravaged Caravan (1/2)
				-- #if AFTER CATA
				sourceQuest = 24459,	-- Morin Cloudstalker
				-- #endif
				qg = 2988,	-- Morin Cloudstalker
				coords = {
					-- #if AFTER CATA
					{ 57.0, 60.4, MULGORE },
					-- #else
					{ 54.4, 60.4, MULGORE },
					-- #endif
				},
				races = HORDE_ONLY,
				lvl = lvlsquish(5, 5, 1),
			}),
			q(751, {	-- The Ravaged Caravan (2/2)
				sourceQuest = 749,	-- The Ravaged Caravan (1/2)
				provider = { "o", 2908 },	-- Sealed Supply Crate
				coords = {
					-- #if AFTER CATA
					{ 53.6, 48.4, MULGORE },
					-- #else
					{ 53.8, 48.3, MULGORE },
					-- #endif
				},
				races = HORDE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				qi = 4834,	-- Venture Co. Documents (PQI!)
			}),
			q(14491, {	-- The Restless Earth
				sourceQuest = 14438,	-- Sharing the Land
				qg = 36644,	-- Ahmo Thunderhorn
				coord = { 47.6, 59.6, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Spirits Calmed
						provider = { "i", 49647 },	-- Drum of the Soothed Earth
						cr = 36845,	-- Agitated Earth Spirit
					}),
					i(57223),	-- Chestguard of the Beating Drum
					i(57207),	-- Restless Gloves
					i(57233),	-- Worn Ceremonial Tomahawk
				},
			}),
			q(26179, {	-- The Venture Co.
				sourceQuest = 751,	-- The Ravaged Caravan (2/2)
				qg = 2988,	-- Morin Cloudstalker
				coord = { 57.0, 60.4, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/7 Venture Co. Worker slain
						provider = { "n", 2978 },	-- Venture Co. Worker
					}),
				},
			}),
			q(764, {	-- The Venture Co.
				sourceQuest = 751,	-- The Ravaged Caravan (2/2)
				qg = 2988,	-- Morin Cloudstalker
				coord = { 54.4, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 5,
				groups = {
					objective(1, {	-- 0/14 Venture Co. Worker slain
						provider = { "n", 2978 },	-- Venture Co. Worker
					}),
					objective(2, {	-- 0/6 Venture Co. Supervisor slain
						provider = { "n", 2979 },	-- Venture Co. Supervisor
					}),
				},
			}),
			q(24456, {	-- Thunderhorn Cleansing
				sourceQuest = 24441,	-- Thunderhorn Totem
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.6, 59.8, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/1 Well Cleansed
						provider = { "i", 5415 },	-- Thunderhorn Cleansing Totem
					}),
					i(57235),	-- Bloodhoof War Shield
					i(57226),	-- Touch of Dawn
					i(57210),	-- Thunderhorn Gloves
					i(131366, {	-- Thunderhorn Handguards
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(758, {	-- Thunderhorn Cleansing
				sourceQuest = 756,	-- Thunderhorn Totem
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.5, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				lvl = 4,
				groups = {
					objective(1, {	-- Cleanse the Thunderhorn Water Well
						provider = { "i", 5415 },	-- Thunderhorn Cleansing Totem
						coord = { 44.0, 45.0, MULGORE },
					}),
					i(4963),	-- Thunderhorn Cloak
				},
			}),
			q(24441, {	-- Thunderhorn Totem
				sourceQuest = 24440,	-- Winterhoof Cleansing
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.6, 59.8, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/6 Stalker Claws
						provider = { "i", 4801 },	-- Stalker Claws
						cr = 2959,	-- Prairie Stalker
					}),
					objective(2, {	-- 0/6 Cougar Claws
						provider = { "i", 4802 },	-- Cougar Claws
						cr = 3035,	-- Flatland Cougar
					}),
				},
			}),
			q(756, {	-- Thunderhorn Totem
				sourceQuest = 754,	-- Winterhoof Cleansing
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.5, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				lvl = 4,
				groups = {
					objective(1, {	-- 0/6 Stalker Claws
						provider = { "i", 4801 },	-- Stalker Claws
						cr = 2959,	-- Prairie Stalker
					}),
					objective(2, {	-- 0/6 Cougar Claws
						provider = { "i", 4802 },	-- Cougar Claws
						cr = 3035,	-- Flatland Cougar
					}),
				},
			}),
			q(5661, {	-- Touch of Weakness [Mulgore]
				altQuests = {
					5658,	-- Touch of Weakness [Undercity]
					5660,	-- Touch of Weakness [Durotar]
					5662,	-- Touch of Weakness [Orgrimmar]
					5663,	-- Touch of Weakness [Thunder Bluff]
				},
				qg = 11407,	-- Var'jun
				coord = { 47.0, 58.8, MULGORE },
				timeline = { REMOVED_3_0_2 },
				classes = { PRIEST },
				races = { UNDEAD },
				lvl = 10,
				-- #if BEFORE WRATH
				groups = {
					{
						recipeID = 2652,	-- Touch of Weakness (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(6089, {	-- Training the Beast
				sourceQuest = 6088,	-- Taming the Beast (3/3)
				qg = 3065,	-- Yaw Sharpmane <Hunter Trainer>
				coord = { 47.8, 55.6, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				classes = { HUNTER },
				lvl = 10,
				-- #if BEFORE CATA
				groups = {
					recipe(6991),	-- Feed Pet
					recipe(982),	-- Revive Pet
				},
				-- #endif
			}),
			q(24524, {	-- Wildmane Cleansing
				sourceQuest = 24523,	-- Wildmane Totem
				qg = 37024,	-- Una Wildmane
				coord = { 49.4, 17.4, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/1 Cleanse the Wildmane Well
						provider = { "i", 5416 },	-- Wildmane Cleansing Totem
					}),
					i(57238),	-- Cliff Running Boots
					i(57229),	-- Duskwatcher's Leggings
					i(131373, {	-- Duskwatcher's Legguards
						timeline = { ADDED_7_0_3 },
					}),
					i(57240),	-- Hawkeye Rifle
					i(57213),	-- Waterbearer's Robes
				},
			}),
			q(760, {	-- Wildmane Cleansing
				sourceQuest = 759,	-- Wildmane Totem
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.5, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				lvl = 4,
				groups = {
					objective(1, {	-- Cleanse the Wildmane Well
						provider = { "i", 5416 },	-- Wildmane Cleansing Totem
						coord = { 43.0, 14.0, MULGORE },
					}),
					i(3443),	-- Ceremonial Tomahawk
					i(4961),	-- Dreamwatcher Staff
				},
			}),
			q(24523, {	-- Wildmane Totem
				sourceQuest = 20441,	-- Rite of Vision
				qg = 37024,	-- Una Wildmane
				coord = { 49.4, 17.4, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/4 Prairie Alpha Tooth
						provider = { "i", 4803 },	-- Prairie Alpha Tooth
						cr = 2960,	-- Prairie Wolf Alpha
					}),
				},
			}),
			q(759, {	-- Wildmane Totem
				sourceQuest = 758,	-- Thunderhorn Cleansing
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.5, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				lvl = 4,
				groups = {
					objective(1, {	-- 0/8 Prairie Alpha Tooth
						provider = { "i", 4803 },	-- Prairie Alpha Tooth
						cr = 2960,	-- Prairie Wolf Alpha
					}),
				},
			}),
			q(24440, {	-- Winterhoof Cleansing
				sourceQuest = 20440,	-- Poison Water
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.6, 59.8, MULGORE },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/1 Well Cleansed
						provider = { "i", 5411 },	-- Winterhoof Cleansing Totem
					}),
					i(57221),	-- Legs of the Long Day
					i(57205),	-- Plains Hunter Guards
				},
			}),
			q(754, {	-- Winterhoof Cleansing
				sourceQuest = 748,	-- Poison Water
				qg = 2948,	-- Mull Thunderhorn
				coord = { 48.5, 60.4, MULGORE },
				timeline = { REMOVED_4_0_3 },
				races = { TAUREN },
				lvl = 4,
				groups = {
					objective(1, {	-- Cleanse the Winterhoof Water Well
						provider = { "i", 5411 },	-- Winterhoof Cleansing Totem
						coord = { 53.0, 66.0, MULGORE },
					}),
				},
			}),
		}),
		n(RARES, {
			n(5787, {	-- Enforcer Emilgund
				coords = {
					-- #if AFTER CATA
					{ 60.6, 47.6, MULGORE },
					-- #else
					{ 40.6, 15.8, MULGORE },
					-- #endif
				},
			}),
			n(3056, {	-- Ghost Howl
				-- #if BEFORE CATA
				description = [[~L.FOR_THIS_RARE_MOB_TO_APPEAR_AT_ONE_DESCRIPTION]],
				-- #endif
				coords = {
					-- #if AFTER CATA
					{ 42.2, 15.4, MULGORE },
					{ 44.4, 15.0, MULGORE },
					{ 44.8, 16.4, MULGORE },
					{ 44.0, 17.6, MULGORE },
					-- #else
					{ 50.6, 15.0, MULGORE },
					{ 39.6, 13.8, MULGORE },
					{ 37.4, 17.8, MULGORE },
					{ 32.8, 19.2, MULGORE },
					{ 32.0, 26.0, MULGORE },
					{ 34.0, 29.2, MULGORE },
					{ 37.0, 42.6, MULGORE },
					{ 44.2, 41.2, MULGORE },
					-- #endif
				},
				groups = {
					i(4854, {	-- Demon Scarred Cloak (QS!)
						races = HORDE_ONLY,
					}),
				},
			}),
			n(3068, {	-- Mazzranache
				coords = {
					-- #if AFTER CATA
					{ 50.4, 42.6, MULGORE },
					-- #else
					{ 34.8, 42.2, MULGORE },
					{ 39.4, 44.2, MULGORE },
					{ 44.4, 42.9, MULGORE },
					{ 51.2, 43.6, MULGORE },
					{ 56.6, 44.0, MULGORE },
					-- #endif
				},
				groups = {
					i(4861, {	-- Sleek Feathered Tunic
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
				},
			}),
			n(5785, {	-- Sister Hatelash
				coords = {
					-- #if AFTER CATA
					{ 53.4, 12.6, MULGORE },
					{ 32.6, 24.0, MULGORE },
					-- #else
					{ 30.6, 21.6, MULGORE },
					{ 36.6, 11.6, MULGORE },
					{ 55.6, 12.0, MULGORE },
					-- #endif
				},
				groups = {
					i(4772, {	-- Warm Cloak
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
				},
			}),
			n(5786, {	-- Snagglespear
				coords = {
					-- #if AFTER CATA
					{ 53.4, 71.6, MULGORE },
					{ 48.8, 70.0, MULGORE },
					-- #else
					{ 48.2, 68.0, MULGORE },
					{ 50.6, 71.4, MULGORE },
					{ 55.2, 72.2, MULGORE },
					-- #endif
				},
			}),
			n(5807, {	-- The Rake
				coords = {
					{ 50.6, 26.6, MULGORE },
					{ 55.6, 24.4, MULGORE },
					{ 54.4, 20.2, MULGORE },
					{ 49.6, 22.8, MULGORE },
				},
				groups = {
					i(17922, {	-- Lionfur Armor
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
				},
			}),
		}),
		-- #if BEFORE TBC
		n(RIDING_TRAINER, {
			n(3690, {	-- Kar Stormsinger <Kodo Riding Instructor>
				coord = { 47.6, 58.4, MULGORE },
				races = HORDE_ONLY,
				-- Available to Tauren without faction requirements.
				minReputation = { FACTION_THUNDER_BLUFF, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. TAUREN .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				groups = {
					recipe(18995, {	-- Kodo Riding
						cost = 200000,
						lvl = 40,
					}),
				},
			}),
		}),
		-- #endif
		n(VENDORS, {
			n(3685, {	-- Harb Clawhoof <Kodo Mounts>
				coords = {
					-- #if AFTER CATA
					{ 47.6, 58.0, MULGORE },
					-- #else
					{ 47.6, 58.4, MULGORE },
					-- #endif
				},
				-- Available to Tauren without faction requirements.
				minReputation = { FACTION_THUNDER_BLUFF, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. TAUREN .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				races = HORDE_ONLY,
				groups = {
					i(15277),	-- Gray Kodo (MOUNT!)
					i(15290),	-- Brown Kodo (MOUNT!)
					i(18793),	-- Great White Kodo (MOUNT!)
					i(18794),	-- Great Brown Kodo (MOUNT!)
					i(18795),	-- Great Gray Kodo (MOUNT!)
					i(46100, {	-- White Kodo (MOUNT!)
						timeline = { ADDED_3_1_0 },
					}),
					i(15292, {	-- Green Kodo (MOUNT!)
						timeline = { REMOVED_1_4_0 },
					}),
					i(15293, {	-- Teal Kodo (MOUNT!)
						timeline = { REMOVED_1_4_0 },
					}),
				},
			}),
			n(5940, {	-- Harn Longcast <Fishing Supplies>
				coords = {
					-- #if AFTER CATA
					{ 47.6, 54.8, MULGORE },
					-- #else
					{ 47.6, 55.0, MULGORE },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(6325),	-- Recipe: Brilliant Smallfish (RECIPE!)
					i(6328),	-- Recipe: Longjaw Mud Snapper (RECIPE!)
				},
			}),
			n(3081, {	-- Wunna Darkmane <Trade Goods>
				coords = {
					-- #if AFTER CATA
					{ 46.4, 57.8, MULGORE },
					-- #else
					{ 46.2, 58.2, MULGORE },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(5484),	-- Recipe: Roasted Kodo Meat (RECIPE!)
				},
			}),
		}),
	},
});
