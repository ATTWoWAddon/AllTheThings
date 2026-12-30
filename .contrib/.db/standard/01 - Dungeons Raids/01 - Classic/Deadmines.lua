-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local STEP_MUST_BE_PLAYING_A_ROGUE_IN_OUTLAW_DESCRIPTION = createLocalizationString({
	readable = "STEP 1: Must be playing a Rogue in Outlaw Specialization, and you must have a Green Win...",
	constant = "STEP_MUST_BE_PLAYING_A_ROGUE_IN_OUTLAW_DESCRIPTION",
	export = true,
	text = {
		en = "|cff3399ffSTEP 1:|r Must be playing a Rogue in Outlaw Specialization, and you must have a Green Wing Macaw pet.\n|cff3399ffSTEP 2:|r Go to Ironclad Cove, near the end of the dungeon (the area with the dock and ship).\n|cff3399ffSTEP 3:|r Locate the Ghostly Parrot (36.5, 17.0).\n|cff3399ffSTEP 4:|r Summon your Green Wing Macaw. An Extra Action Button will appear, allowing you to grapple up the wall.\n|cff3399ffSTEP 5:|r Accept the quest and kill pirates to collect 100 bandanas.\n|cff3399ffSTEP 6:|r Repeat the process to get back to the questgiver to turn it in.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cff3399ff步骤 1：|r 必须以狂徒专精的潜行者进行游戏，并且你必须拥有一只绿翼金刚鹦鹉宠物。\n|cff3399ff步骤 2：|r 前往铁甲湾，位于副本尽头附近（有码头和船只的区域）。\n|cff3399ff步骤 3：|r 找到幽灵鹦鹉（36.5, 17.0）。\n|cff3399ff步骤 4：|r 召唤你的绿翼金刚鹦鹉。会出现一个额外动作按钮，让你可以攀壁上墙。\n|cff3399ff步骤 5：|r 接受任务并击杀海盗以收集 100 条头巾。\n|cff3399ff步骤 6：|r 重复上述过程，回到任务发布者处交任务。",
		-- TODO: tw = "",
	},
});
local THE_ITEM_DROPS_FROM_BLOOD_WIZARDS_OR_DEFIAS_DESCRIPTION = createLocalizationString({
	readable = "The item drops from Blood Wizards or Defias Pirates which are located on the boat near...",
	constant = "THE_ITEM_DROPS_FROM_BLOOD_WIZARDS_OR_DEFIAS_DESCRIPTION",
	export = true,
	text = {
		en = "The item drops from Blood Wizards or Defias Pirates which are located on the boat near the end of the dungeon.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品由血巫师或迪菲亚海盗掉落，它们位于副本尽头附近的船上。",
		-- TODO: tw = "",
	},
});
local THE_ITEM_DROPS_FROM_DEFIAS_PIRATES_WHICH_ARE_DESCRIPTION = createLocalizationString({
	readable = "The item drops from Defias Pirates which are located on the boat near the end of the du...",
	constant = "THE_ITEM_DROPS_FROM_DEFIAS_PIRATES_WHICH_ARE_DESCRIPTION",
	export = true,
	text = {
		en = "The item drops from Defias Pirates which are located on the boat near the end of the dungeon.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品由迪菲亚海盗掉落，它们位于副本尽头附近的船上。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_GOBLIN_ENGINEERS_AROUND_2ND_BOSS_OR_DESCRIPTION = createLocalizationString({
	readable = "Drops from Goblin Engineer's around 2nd Boss or Goblin Overseer's around last Boss.",
	constant = "DROPS_FROM_GOBLIN_ENGINEERS_AROUND_2ND_BOSS_OR_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Goblin Engineer's around 2nd Boss or Goblin Overseer's around last Boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由第 2 个首领附近的地精工程师或最终首领附近的地精监工掉落。",
		-- TODO: tw = "",
	},
});
local THE_ITEM_DROPS_FROM_GOBLINS_BETWEEN_1ST_AND_DESCRIPTION = createLocalizationString({
	readable = "The item drops from Goblins between 1st and 2nd boss.",
	constant = "THE_ITEM_DROPS_FROM_GOBLINS_BETWEEN_1ST_AND_DESCRIPTION",
	export = true,
	text = {
		en = "The item drops from Goblins between 1st and 2nd boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品由第 1 个和第 2 个首领之间的地精掉落。",
		-- TODO: tw = "",
	},
});
local THE_ITEM_DROPS_FROM_GOBLINS_OR_OAFS_LACKEY_DESCRIPTION = createLocalizationString({
	readable = "The item drops from Goblins or Oaf's Lackey between 1st and 2nd boss.",
	constant = "THE_ITEM_DROPS_FROM_GOBLINS_OR_OAFS_LACKEY_DESCRIPTION",
	export = true,
	text = {
		en = "The item drops from Goblins or Oaf's Lackey between 1st and 2nd boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品由第1个和第2个首领之间的地精或蠢汉的跟班掉落。",
		-- TODO: tw = "",
	},
});

DEADMINES_INSTANCE = inst(63, {	-- Deadmines
	-- #if BEFORE MOP
	lore = "Once the greatest gold production center in the human lands, the Dead Mines were abandoned when the Horde razed Stormwind city during the First War. Now the Defias Brotherhood has taken up residence and turned the dark tunnels into their private sanctum. It is rumored that the thieves have conscripted the clever goblins to help them build something terrible at the bottom of the mines - but what that may be is still uncertain. Rumor has it that the way into the Deadmines lies through the quiet, unassuming village of Moonbrook.",
	-- #endif
	zoneTextAreaID = 1581,	-- "The Deadmines" now points to the Deadmines.
	mapID = DEADMINES,
	coords = {
		-- #if AFTER CATA
		{ 25.6, 51.0, DEADMINES_OUTDOORS },	-- Deadmines, The Deadmines [Westfall]
		{ 42.6, 71.8, WESTFALL },	-- Building entrance
		-- #else
		{ 42.2, 82.6, WESTFALL },
		-- #endif
	},
	maps = {
		DEADMINES_LEVEL2,
		-- #if BEFORE CATA
		DEADMINES_OUTDOORS,
		-- #endif
	},
	lvl = 10,
	groups = {
		n(QUESTS, {
			q(168, {	-- Collecting Memories
				qg = 656,	-- Wilder Thistlenettle
				coords = {
					-- #if AFTER WRATH
					{ 70.2, 40.8, STORMWIND_CITY },
					-- #else
					{ 65.4, 21.2, STORMWIND_CITY },
					-- #endif
				},
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Miners' Union Card
						provider = { "i", 1894 },	-- Miners' Union Card
					}),
					i(2036),	-- Dusty Mining Gloves
					i(2037),	-- Tunneler's Boots
				},
			}),
			q(44930, {	-- Deadmines: Sea'in Red
				description = STEP_MUST_BE_PLAYING_A_ROGUE_IN_OUTLAW_DESCRIPTION,
				qg = 115818,	-- Captain Bramblebeard
				timeline = { ADDED_7_1_0 },
				classes = { ROGUE },
				groups = {
					objective(1, {	-- 0/100 Bloodied Defias Bandana
						provider = { "i", 142349 },	-- Bloodied Defias Bandana
					}),
					iensemble(142273, {	-- Ensemble: Blackened Defias Armor
						classes = { ROGUE },
						_IgnoreSharedEnsembleByQuestID = true,	-- some NYI mage ensemble shared questID
					}),
				},
			}),
			q(27848, {	-- Good Intentions...Poor Execution
				sourceQuest = 27847,	-- Not Quite There
				sourceQuestNumRequired = 0,	-- Auto-accepted when getting close to Admiral Ripsnarl
				qg = 46889,	-- Kagtha
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 Admiral Ripsnarl slain
						provider = { "n", 47626 },	-- Admiral Ripsnarl
					}),
				},
			}),
			q(27847, {	-- Not Quite There
				sourceQuest = 27844,	-- Traitors!!!
				sourceQuestNumRequired = 0,	-- Auto-accepted when getting close to Foe Reaper 5000
				qg = 46902,	-- Miss Mayhem
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 Foe Reaper 5000 slain
						provider = { "n", 43778 },	-- Foe Reaper 5000
					}),
				},
			}),
			q(167, {	-- Oh Brother. . .
				qg = 656,	-- Wilder Thistlenettle
				coords = {
					-- #if AFTER WRATH
					{ 70.2, 40.8, STORMWIND_CITY },
					-- #else
					{ 65.4, 21.2, STORMWIND_CITY },
					-- #endif
				},
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 15,
				groups = {
					objective(1, {	-- 0/1 Thistlenettle's Badge
						provider = { "i", 1875 },	-- Thistlenettle's Badge
					}),
					i(1893),	-- Miner's Revenge
				},
			}),
			q(27842, {	-- Only the Beginning
				-- sourceQuest = 28004,	-- Adventurers Wanted: The Deadmines [Horde]
				qg = 46889,	-- Kagtha
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				-- The source quest never made it out of Beta.
				groups = {
					objective(1, {	-- 0/1 Glubtok slain
						provider = { "n", 47162 },	-- Glubtok <The Foreman>
					}),
				},
			}),
			q(214, {	-- Red Silk Bandanas
				sourceQuests = {
					153,	-- Red Leather Bandanas
					155,	-- The Defias Brotherhood
				},
				qg = 820,	-- Scout Riell <The People's Militia>
				coord = { 56.7, 47.4, WESTFALL },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/10 Red Silk Bandana
						provider = { "i", 915 },	-- Red Silk Bandana
						description = [[~L.CAN_ALSO_DROP_FROM_ANY_DEFIAS_MOB_IN_DESCRIPTION]],
						crs = {
							619,	-- Defias Conjurer
							824,	-- Defias Digger
							594,	-- Defias Henchman
						},
					}),
					i(6094),	-- Piercing Axe
					i(2089),	-- Scrimshaw Dagger
					i(2074),	-- Solid Shortblade
				},
			}),
			q(27785, {	-- The Admiral
				sourceQuest = 27781,	-- The Machination
				qg = 46612,	-- Lieutenant Horatio Laine
				timeline = { ADDED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 Admiral Ripsnarl slain
						provider = { "n", 47626 },	-- Admiral Ripsnarl
					}),
				},
			}),
			q(27758, {	-- The Carpenter
				sourceQuest = 27756,	-- The Foreman
				qg = 46612,	-- Lieutenant Horatio Laine
				timeline = { ADDED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 Helix Gearbreaker slain
						provider = { "n", 47296 },	-- Helix Gearbreaker
					}),
				},
			}),
			q(166, {	-- The Defias Brotherhood (7/7)
				sourceQuest = 155,	-- The Defias Brotherhood (6/7)
				qg = 234,	-- Gryan Stoutmantle <The People's Militia>
				coord = { 56.3, 47.5, WESTFALL },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/1 Head of VanCleef
						provider = { "i", 3637 },	-- Head of VanCleef
					}),
					i(6087),	-- Chausses of Westfall
					i(2042),	-- Staff of Westfall
					i(2041),	-- Tunic of Westfall
				},
			}),
			q(27790, {	-- The Defias Kingpin [Alliance]
				sourceQuest = 27785,	-- The Admiral
				qg = 46612,	-- Lieutenant Horatio Laine
				timeline = { ADDED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 "Captain" Cookie slain
						provider = { "n", 47739 },	-- "Captain" Cookie <Defias Kingpin?>
					}),
					i(65935),	-- Cookie's Meat Mallet
					i(65959),	-- Cookie's Stirring Stick
					i(65983),	-- Cookie's Table Cloth
				},
			}),
			q(27850, {	-- The Defias Kingpin [Horde]
				sourceQuest = 27848,	-- Good Intentions...Poor Execution
				qg = 46889,	-- Kagtha
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 "Captain" Cookie slain
						provider = { "n", 47739 },	-- "Captain" Cookie <Defias Kingpin?>
					}),
					i(66019),	-- Cookie's Meat Mallet
					i(66028),	-- Cookie's Stirring Rod
					i(66037),	-- Cookie's Table Cloth
				},
			}),
			q(27756, {	-- The Foreman
				-- sourceQuest = 28005,	-- Adventurers Wanted: The Deadmines [Alliance]
				qg = 46612,	-- Lieutenant Horatio Laine
				qi = 62334,	-- Stormwind Communicator Mk. II
				timeline = { ADDED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				-- The source quest never made it out of Beta.
				groups = {
					objective(1, {	-- 0/1 Glubtok slain
						provider = { "n", 47162 },	-- Glubtok <The Foreman>
					}),
				},
			}),
			q(27781, {	-- The Machination
				sourceQuest = 27758,	-- The Carpenter
				qg = 46612,	-- Lieutenant Horatio Laine
				timeline = { ADDED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 Foe Reaper 5000 slain
						provider = { "n", 43778 },	-- Foe Reaper 5000
					}),
				},
			}),
			q(373, {	-- The Unsent Letter
				description = [[~L.DROPS_FROM_VANCLEEF_DELIVER_IT_TO_BAROS_ALEXSTON_DESCRIPTION]],
				providers = {
					{ "i", 2874 },	-- An Unsent Letter
					{ "n", 1646 },	-- Baros Alexston <City Architect>
				},
				coords = {
					-- #if AFTER WRATH
					{ 57.7, 47.9, STORMWIND_CITY },
					-- #else
					{ 49.0, 30.2, STORMWIND_CITY },
					-- #endif
				},
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 16,
			}),
			q(27844, {	-- Traitors!!!
				sourceQuest = 27842,	-- Only the Beginning
				sourceQuestNumRequired = 0,	-- Auto-accepted when getting close to Helix Gearbreaker
				qg = 46906,	-- Slinky Sharpshiv
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				lvl = lvlsquish(15, 15, 7),
				groups = {
					objective(1, {	-- 0/1 Helix Gearbreaker slain
						provider = { "n", 47296 },	-- Helix Gearbreaker
					}),
				},
			}),
			q(2040, {	-- Underground Assault
				sourceQuest = 2041,	-- Speak with Shoni
				qg = 6579,	-- Shoni the Shilent
				coords = {
					-- #if AFTER WRATH
					{ 62.8, 34.8, STORMWIND_CITY },
					-- #else
					{ 55.5, 12.5, STORMWIND_CITY },
					-- #endif
				},
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 15,
				groups = {
					objective(1, {	-- 0/1 Gnoam Sprecklesprocket
						provider = { "i", 7365 },	-- Gnoam Sprecklesprocket
					}),
					i(7607),	-- Sable Wand
					i(7606),	-- Polar Gauntlets
				},
			}),
		}),
		n(RARES, {
			n(596, {	-- Brainwashed Noble
				description = [[~L.LOCATED_IN_THE_CAVERN_BEFORE_THE_INSTANCE_DESCRIPTION]],
				coords = {
					-- #if BEFORE CATA
					{ 44.0, 78.3, WESTFALL },
					-- #else
					{ 57.4, 42.9, DEADMINES_OUTDOORS },
					{ 46.8, 47.8, DEADMINES_OUTDOORS },
					{ 61.7, 65.8, DEADMINES_OUTDOORS },
					-- #endif
				},
				groups = {
					i(1933, {	-- Staff of Conjuring
						timeline = { ADDED_10_1_7 },
					}),
					i(3902, {	-- Staff of Nobles
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
					i(5967, {	-- Girdle of Nobility
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
				},
			}),
			n(626, {	-- Foreman Thistlenettle
				description = [[~L.LOCATED_IN_THE_CAVERN_BEFORE_THE_INSTANCE_DESCRIPTION]],
				coords = {
					-- #if BEFORE CATA
					{ 42.2, 82.6, WESTFALL },
					-- #else
					{ 55.8, 91.2, DEADMINES_OUTDOORS },
					-- #endif
				},
				groups = {
					i(1875),	-- Thistlenettle's Badge
					i(2167),	-- Foreman's Gloves
					i(2166),	-- Foreman's Leggings
					i(2168),	-- Foreman's Boots [Classic] / Corpse Rompers [CATA+]
				},
			}),
			n(599, {	-- Marisa du'Paige
				description = [[~L.LOCATED_IN_THE_CAVERN_BEFORE_THE_INSTANCE_DESCRIPTION]],
				coords = {
					-- #if BEFORE CATA
					{ 42.2, 79.9, WESTFALL },
					-- #else
					{ 52.8, 54.6, DEADMINES_OUTDOORS },
					{ 56.2, 67.8, DEADMINES_OUTDOORS },
					{ 41.4, 56.6, DEADMINES_OUTDOORS },
					{ 29.6, 61.4, DEADMINES_OUTDOORS },
					-- #endif
				},
				groups = {
					i(3019, {	-- Noble's Robe
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
					i(4660, {	-- Walking Boots
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
				},
			}),
			n(3586, {	-- Miner Johnson
				timeline = { REMOVED_4_0_3 },
				-- #if BEFORE 4.0.3
				groups = {
					i(5443),	-- Gold-plated Buckler
					i(5444),	-- Miner's Cape
				},
				-- #endif
			}),
		}),
		n(ZONE_DROPS, {
			i(10402, {	-- Blackened Defias Boots
				timeline = { REMOVED_4_0_3 },
				cr = 4416,	-- Defias Strip Miner
			}),
			i(10401, {	-- Blackened Defias Gloves
				crs = {
					-- #if AFTER 4.0.3
					48421,	-- Defias Overseer
					-- #else
					634,	-- Defias Overseer
					4417,	-- Defias Taskmaster
					-- #endif
				},
			}),
			i(10400, {	-- Blackened Defias Leggings
				crs = {
					-- #if AFTER 4.0.3
					48421,	-- Defias Overseer
					-- #else
					634,	-- Defias Overseer
					4417,	-- Defias Taskmaster
					-- #endif
				},
			}),
			i(1951, {	-- Blackwater Cutlass
				crs = {
					-- #if AFTER 4.0.3
					48522,	-- Defias Pirate
					48521,	-- Defias Squallshaper
					-- #else
					657,	-- Defias Pirate
					1732,	-- Defias Squallshaper
					-- #endif
				},
			}),
			i(1959, {	-- Cold Iron Pick
				cr = 623,	-- Skeletal Miner
			}),
			i(1927, {	-- Deadmines Cleaver
				timeline = { REMOVED_4_0_3 },
				cr = 594,	-- Defias Henchman
			}),
			i(1928, {	-- Defias Mage Staff
				-- #if AFTER 10.1.7
				description = THE_ITEM_DROPS_FROM_BLOOD_WIZARDS_OR_DEFIAS_DESCRIPTION,
				-- #endif
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					-- #if AFTER 10.1.7
					48417,	-- Blood Wizard
					48522,	-- Defias Pirate
					-- #else
					1726,	-- Defias Magician
					-- #endif
				},
			}),
			i(1925, {	-- Defias Rapier
				-- #if AFTER 10.1.7
				description = THE_ITEM_DROPS_FROM_DEFIAS_PIRATES_WHICH_ARE_DESCRIPTION,
				-- #endif
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					-- #if AFTER 10.1.7
					48522,	-- Defias Pirate
					-- #else
					1725,	-- Defias Watchman
					-- #endif
				},
			}),
			i(1943, {	-- Goblin Mail Leggings
				-- #if AFTER 10.1.7
				description = DROPS_FROM_GOBLIN_ENGINEERS_AROUND_2ND_BOSS_OR_DESCRIPTION,
				-- #endif
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					-- #if AFTER 10.1.7
					48439,	-- Goblin Engineer
					48279,	-- Goblin Overseer
					-- #else
					3947,	-- Goblin Shipbuilder
					-- #endif
				},
			}),
			i(1936, {	-- Goblin Screwdriver
				-- #if AFTER 10.1.7
				description = THE_ITEM_DROPS_FROM_GOBLINS_BETWEEN_1ST_AND_DESCRIPTION,
				-- #endif
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					-- #if AFTER 10.1.7
					48279,	-- Goblin Overseer
					-- #else
					622,	-- Goblin Engineer
					-- #endif
				},
			}),
			i(1944, {	-- Metalworking Gloves
				-- #if AFTER 10.1.7
				description = THE_ITEM_DROPS_FROM_GOBLINS_BETWEEN_1ST_AND_DESCRIPTION,
				-- #endif
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					-- #if AFTER 10.1.7
					48280,	-- Goblin Craftsman
					-- #else
					1731,	-- Goblin Craftsman
					-- #endif
				},
			}),
			i(1894, {	-- Miners' Union Card
				crs = {
					623,	-- Skeletal Miner
					625,	-- Undead Dynamiter
					624,	-- Undead Excavator
				},
			}),
			i(8492, {	-- Green Wing Macaw (PET!)
				-- #if AFTER 4.0.3
				description = THE_ITEM_DROPS_FROM_DEFIAS_PIRATES_WHICH_ARE_DESCRIPTION,
				-- #endif
				crs = {
					-- #if AFTER 4.0.3
					48522,	-- Defias Pirate
					-- #else
					657,	-- Defias Pirate
					-- #endif
				},
			}),
			i(1958, {	-- Petrified Shinbone
				cr = 625,	-- Undead Dynamiter
			}),
			i(7997, {	-- Red Defias Mask
				-- #if BEFORE CATA
				description = [[~L.CAN_DROP_IN_WESTFALL_AND_THE_DEADMINES_ROGUES_DESCRIPTION]],
				-- #endif
			}),
			i(915),	-- Red Silk Bandana
			i(1929, {	-- Silk-threaded Trousers
				crs = {
					-- #if AFTER 4.0.3
					48417,	-- Defias Blood Wizard
					48418,	-- Defias Envoker
					-- #else
					1729,	-- Defias Evoker
					4418,	-- Defias Wizard
					-- #endif
				},
			}),
			i(4676, {	-- Skeletal Gauntlets
				cr = 624,	-- Undead Excavator
			}),
			-- #if BEFORE 10.1.7
			i(1933, {	-- Staff of Conjuring
				coords = {
					{ 44.6, 69.4, WESTFALL },
					{ 42.6, 71.6, WESTFALL },
				},
				timeline = { REMOVED_4_0_3 },	-- Moved to Brainwashed Noble in 10.1.7
				cr = 619,	-- Defias Conjurer
			}),
			-- #endif
			i(1930, {	-- Stonemason Cloak
				crs = {
				-- #if AFTER 4.0.3
				48419,	-- Defias Miner
				-- #else
				598,	-- Defias Miner
				-- #endif
				},
			}),
			i(1934, {	-- Stonemason Trousers [Classic] / Hogger's Trousers [CATA+]
				timeline = { REMOVED_4_0_3 },
				cr = 636,	-- Defias Blackguard
			}),
			i(120138, {	-- Tome of Polymorph: Monkey (CI!)
				timeline = { ADDED_6_0_2 },
				crs = {
					48278,	-- Mining Monkey
					48440,	-- Mining Monkey
					48441,	-- Mining Monkey
					48442,	-- Mining Monkey
				},
			}),
			i(1926, {	-- Weighted Sap
				crs = {
					-- #if AFTER 4.0.3
					48420,	-- Defias Digger
					-- #else
					824,	-- Defias Digger
					-- #endif
				},
			}),
			i(1945, {	-- Woodworking Gloves
				-- #if AFTER 10.1.7
				description = THE_ITEM_DROPS_FROM_GOBLINS_OR_OAFS_LACKEY_DESCRIPTION,
				-- #endif
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					-- #if AFTER 10.1.7
					48445,	-- Oaf Lackey
					-- #else
					641,	-- Goblin Woodcarver
					-- #endif
				},
			}),
			i(5787, {	-- Pattern: Murloc Scale Breastplate (RECIPE!)
				crs = {
					-- #if BEFORE 4.0.3
					657,	-- Defias Pirate
					-- #else
					48522,	-- Defias Pirate
					-- #endif
				},
			}),
		}),
		-- #if AFTER CATA
		d(DIFFICULTY.DUNGEON.NORMAL, {
		-- #endif
			n(644, {	-- Rhahk'Zor <The Foreman>
				timeline = { REMOVED_4_0_3 },
				-- #if BEFORE 4.0.3
				groups = {
					i(5187, {	-- Rhahk'Zor's Hammer [Classic] / Foe Reaper [TBC+]
						-- #if BEFORE TBC
						description = [[~L.THIS_ITEM_WAS_REDESIGNED_TO_A_RARE_QUALITY_DESCRIPTION]],
						-- #endif
					}),
					i( 872),	-- Rockslicer
				},
				-- #endif
			}),
			n(642, {	-- Sneed's Shredder <Lumbermaster>
				timeline = { REMOVED_4_0_3 },
				groups = {
					i(7365),	-- Gnoam Sprecklesprocket
					-- #if BEFORE 4.0.3
					i(2169),	-- Buzzer Blade
					i(1937),	-- Buzz Saw
					-- #endif
				},
			}),
			n(643, {	-- Sneed
				timeline = { REMOVED_4_0_3 },
				groups = {
					i(5194, {	-- Taskmaster Axe
						timeline = { REMOVED_4_0_3 },
					}),
					i(5195, {	-- Gold-flecked Gloves
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			n(1763, {	-- Gilnid <The Smelter>
				timeline = { REMOVED_4_0_3 },
				-- #if BEFORE 4.0.3
				groups = {
					i(5199),	-- Smelting Pants
					i(1156),	-- Lavishly Jeweled Ring
				},
				-- #endif
			}),
			n(646, {	-- Mr. Smite <The Ship's First Mate>
				timeline = { REMOVED_4_0_3 },
				groups = {
					i(7230, {	-- Smite's Mighty Hammer
						timeline = { REMOVED_4_0_3 },
					}),
					-- #if BEFORE 4.0.3
					i(5196),	-- Smite's Reaver
					i(5192),	-- Thief's Blade
					-- #endif
				},
			}),
			n(647, {	-- Captain Greenskin
				timeline = { REMOVED_4_0_3 },
				groups = {
					-- #if BEFORE 4.0.3
					i(5201),	-- Emberstone Staff
					i(5200),	-- Impaling Harpoon
					-- #endif
					i(10403, {	-- Blackened Defias Belt
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			n(639, {	-- Edwin VanCleef <Defias Kingpin>
				timeline = { REMOVED_4_0_3 },
				groups = {
					-- #if BEFORE 4.0.3
					ach(628, {	-- Deadmines
						-- #if BEFORE WRATH
						races = ALLIANCE_ONLY,
						-- #endif
					}),
					-- #endif
					i(2874, {	-- An Unsent Letter
						timeline = { DELETED_4_0_3 },
					}),
					i(3637),	-- Head of VanCleef
					-- #if BEFORE 4.0.3
					i(5191),	-- Cruel Barb
					i(5193),	-- Cape of the Brotherhood
					i(5202),	-- Corsair's Overshirt
					-- #endif
					i(10399, {	-- Blackened Defias Armor
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			n(645, {	-- Cookie <The Ship's Cook>
				timeline = { REMOVED_4_0_3 },
				-- #if BEFORE 4.0.3
				groups = {
					i(8490),	-- Siamese Cat (PET!)
					i(5198),	-- Cookie's Stirring Rod
					i(5197),	-- Cookie's Tenderizer
				},
				-- #endif
			}),
			e(89, {	-- Glubtok
				creatureID = 47162,	-- Glubtok
				timeline = { ADDED_4_0_3 },
				groups = {
					i(2169),	-- Buzzer Blade
					i(5444),	-- Miner's Cape
					i(5195),	-- Gold-flecked Gloves
				},
			}),
			e(90, {	-- Helix Gearbreaker
				creatureID = 47296,	-- Helix Gearbreaker
				timeline = { ADDED_4_0_3 },
				groups = {
					i(5200),	-- Impaling Harpoon
					i(5191),	-- Cruel Barb
					i(5443),	-- Gold-Plated Buckler
					i(151062, {	-- Armbands of Exiled Architects
						timeline = { ADDED_7_3_0 },
					}),
					i(151063, {	-- Gear-Marked Gauntlets
						timeline = { ADDED_7_3_0 },
					}),
					i(132556, {	-- Smelter's Britches
						timeline = { ADDED_7_0_3 },
					}),
					i(5199),	-- Smelting Pants
				},
			}),
			e(91, {	-- Foe Reaper 5000
				creatureID = 43778,	-- Foe Reaper 5000
				timeline = { ADDED_4_0_3 },
				groups = {
					i(5201),	-- Emberstone Staff
					i(5187),	-- Foe Reaper [TBC+] / Rhahk'Zor's Hammer [Classic]
					i(1937),	-- Buzz Saw
					i(151066, {	-- Missing Diplomat's Pauldrons
						timeline = { ADDED_7_3_0 },
					}),
					i(151064, {	-- Vest of the Curious Visitor
						timeline = { ADDED_7_3_0 },
					}),
					i(151065, {	-- Old Friend's Gloves
						timeline = { ADDED_7_3_0 },
					}),
				},
			}),
			e(92, {	-- Admiral Ripsnarl
				creatureID = 47626,	-- Admiral Ripsnarl
				timeline = { ADDED_4_0_3 },
				groups = {
					i( 872),	-- Rockslicer
					i(5196),	-- Smite's Reaver
					i(1156),	-- Lavishly Jeweled Ring
				},
			}),
			e(93, {	-- "Captain" Cookie
				creatureID = 47739,	-- "Captain" Cookie
				timeline = { ADDED_4_0_3 },
				groups = {
					ach(628),	-- Deadmines
					ach(5037),	-- Deadmines Guild Run
					i(5192),	-- Thief's Blade
					i(5197),	-- Cookie's Tenderizer
					i(5198),	-- Cookie's Stirring Rod
					i(5193),	-- Cape of the Brotherhood
					i(5202),	-- Corsair's Overshirt
					i(248332, {	-- Stormwind Footlocker (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		-- #if AFTER CATA
		}),
		-- #endif
		d(DIFFICULTY.DUNGEON.HEROIC, {
			timeline = { ADDED_4_0_3 },
			lvl = 85,
			groups = {
				e(89, {	-- Glubtok
					creatureID = 47162,	-- Glubtok
					groups = {
						ach(5366),	-- Ready for Raiding
						i(65163),	-- Buzzer Blade
						i(63470, {	-- Missing Diplomat's Pauldrons
							timeline = { REMOVED_11_1_5 },
						}),
						i(238939, {	-- Missing Diplomat's Pauldrons
							timeline = { ADDED_11_1_5 },
						}),
						i(63467),	-- Shadow of the Past
						i(63468, {	-- Defias Brotherhood Vest
							timeline = { REMOVED_11_1_5 },
						}),
						i(238940, {	-- Defias Brotherhood Vest
							timeline = { ADDED_11_1_5 },
						}),
						i(63471, {	-- Vest of the Curious Visitor
							timeline = { REMOVED_11_1_5 },
						}),
						i(238938, {	-- Vest of the Curious Visitor
							timeline = { ADDED_11_1_5 },
						}),
						i(157628, {	-- Gold-Flecked Gloves
							timeline = { ADDED_7_3_5 },
						}),
					},
				}),
				e(90, {	-- Helix Gearbreaker
					creatureID = 47296,	-- Helix Gearbreaker
					groups = {
						ach(5367),	-- Rat Pack
						i(65164),	-- Cruel Barb
						i(63473),	-- Cloak of Thredd
						i(157752, {	-- Armbands of Exiled Architects
							timeline = { ADDED_7_3_5 },
						}),
						i(63476),	-- Gearbreaker's Bindings
						i(63474),	-- Gear-Marked Gauntlets
						i(63475),	-- Old Friend's Gloves
					},
				}),
				e(91, {	-- Foe Reaper 5000
					creatureID = 43778,	-- Foe Reaper 5000
					groups = {
						ach(5368),	-- Prototype Prodigy
						i(65167),	-- Emberstone Staff
						i(65165),	-- Foe Reaper
						i(65166),	-- Buzz Saw
						i(157755, {	-- Missing Diplomat's Pauldrons
							timeline = { ADDED_7_3_5 },
						}),
						i(157753, {	-- Vest of the Curious Visitor
							timeline = { ADDED_7_3_5 },
						}),
						i(157754, {	-- Old Friend's Gloves
							timeline = { ADDED_7_3_5 },
						}),
					},
				}),
				e(92, {	-- Admiral Ripsnarl
					creatureID = 47626,	-- Admiral Ripsnarl
					groups = {
						ach(5369),	-- It's Frost Damage
						i(65168),	-- Rockslicer
						i(65170),	-- Smite's Reaver
						i(65169),	-- Lavishly Jeweled Ring
					},
				}),
				e(93, {	-- "Captain" Cookie
					creatureID = 47739,	-- "Captain" Cookie
					groups = {
						ach(5370),	-- I'm on a Diet
						i(65171),	-- Cookie's Tenderizer
						i(65173),	-- Thief's Blade
						i(65172),	-- Cookie's Stirring Rod
						i(65177),	-- Cape of the Brotherhood
						i(65174),	-- Corsair's Overshirt
					},
				}),
				e(95, {	-- Vanessa VanCleef
					creatureID = 49541,	-- Vanessa VanCleef
					groups = {
						ach(5083),	-- Heroic: Deadmines
						ach(5141),	-- Heroic: Deadmines Guild Run
						ach(5371),	-- Vigorous VanCleef Vindicator
						i(63485),	-- Cowl of Rebellion
						i(63478),	-- Stonemason's Helm
						i(63484),	-- Armbands of Exiled Architects
						i(63479),	-- Bracers of Some Consequence
						i(63486),	-- Shackles of the Betrayed
						i(63482),	-- Daughter's Hands
						i(63483),	-- Guildmaster's Greaves
						i(248332, {	-- Stormwind Footlocker (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(65178),	-- VanCleef's Boots
						-- #if BEFORE MOP
						i(63487, {	-- Book of the Well Sung Song
							timeline = { ADDED_4_0_3, REMOVED_5_0_4 },
						}),
						i(63480, {	-- Record of the Brotherhood's End
							timeline = { ADDED_4_0_3, REMOVED_5_0_4 },
						}),
						-- #endif
					},
				}),
			},
		}),
		-- #if ANYCLASSIC
		applyclassicphase(CATA_PHASE_RAGE_OF_THE_FIRELANDS, n(PROTOCOL_INFERNO, {
			OnInit = FUNCTION_TEMPLATES.OnInit.GenerateShouldExcludeFromTooltipForBuffs(470595),
			timeline = { ADDED_4_0_3 },
			groups = {
				e(95, {	-- Vanessa VanCleef
					creatureID = 49541,	-- Vanessa VanCleef
					groups = {
						ach(41146),	-- Protocol Inferno: Deadmines
					},
				}),
			},
		})),
		-- #endif
	},
});

-- #if AFTER 5.0.1
-- With how we sort instances, this is actually "The Deadmines" before 5.0.1 and for Retail this puts it in the right spot.
root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	DEADMINES_INSTANCE,
}));
-- #endif

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	inst(63, {	-- Deadmines
		q(35586),	-- Deadmines Reward Quest - Normal completion
		q(35587),	-- Deadmines Reward Quest - Heroic completion
	}),
}));
