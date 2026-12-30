---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local BUY_DRIED_BILBERRIES_FROM_NALYSSE_DAWNSORROW_IN_AZSUNA_DESCRIPTION = createLocalizationString({
	readable = "1. Buy Dried Bilberries from Nalysse Dawnsorrow in Azsuna. 2. Kill Sharptalon Matriarch...",
	constant = "BUY_DRIED_BILBERRIES_FROM_NALYSSE_DAWNSORROW_IN_AZSUNA_DESCRIPTION",
	export = true,
	text = {
		en = "1. Buy Dried Bilberries from Nalysse Dawnsorrow in Azsuna.\n2. Kill Sharptalon Matriarch.\n3. /target Orphaned Sharptalon\n4. Feed Orphaned Sharptalon Dried Bilberries.\n5. Enjoy new Sharptalon Hatchling! Do one quest each day for a mount!|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "1. 在阿苏纳向娜莉丝·晨悲购买越橘干。\n2. 击杀锐爪龙母兽。\n3. /target Orphaned Sharptalon\n4. 给孤苦无依的锐爪龙喂食越橘干。\n5. 好好享受你的新宠物锐爪雏龙吧！每天完成一个任务，就能获得一只坐骑！|r",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, VALSHARAH, {
	timeline = { ADDED_7_0_3_LAUNCH },
	groups = {
		header(HEADERS.NPC, 115786, {	-- Sharptalon Hatchling
			description = BUY_DRIED_BILBERRIES_FROM_NALYSSE_DAWNSORROW_IN_AZSUNA_DESCRIPTION,
			crs = { 115740 },	-- Orphaned Sharptalon
			timeline = { ADDED_7_1_0 },
			groups = {
				pet(1976),	-- Sharptalon Hatchling (PET!)
				q(44997, {	-- Allies in Val'sharah
					sourceQuest = 44995,	-- Hunting Lesson: Spring Strider
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(45001, {	-- Destructive Prey
					sourceQuest = 44999,	-- Sharptalon Team Up
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(45009, {	-- Hunting Lesson: Auburn Ringtail
					sourceQuest = 45007,	-- Sharptalon Bonding
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(44995, {	-- Hunting Lesson: Spring Strider
					sourceQuests = {
						44992,	-- The Smell of Night Elves
						44994,	-- The Smell of Undead
					},
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(45003, {	-- Hunting Lesson: Terror Larva
					sourceQuest = 45001,	-- Destructive Prey
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(45013, {	-- Hunting Lesson: Vale Flitter
					sourceQuest = 45011,	-- Teamwork Lesson: Dresaron
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(44989, {	-- Raising Your Sharptalon
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(45007, {	-- Sharptalon Bonding
					sourceQuest = 45005,	-- The Uncongenial Faction
					provider = { "n", 115786 },	-- Sharptalon Hatchling
					groups = {
						objective(1, {	-- 0/1 Dirty Spoon
							provider = { "i", 142500 },	-- Dirty Spoon
						}),
						i(142496),	-- Dirty Spoon (TOY!)
					},
				}),
				q(45019, {	-- Sharptalon Reunion
					sourceQuest = 45017,	-- Sharptalon Team Rumble
					provider = { "n", 115786 },	-- Sharptalon Hatchling
					groups = {
						objective(2, {	-- 0/1 Injured Sharptalon Matriarch healed
							provider = { "n", 116141 },	-- Injured Sharptalon Matriarch
							coord = { 47.0, 10.4, VALSHARAH },
						}),
						i(137580),	-- Viridian Sharptalon (MOUNT!)
					},
				}),
				q(45017, {	-- Sharptalon Team Rumble
					sourceQuest = 45015,	-- Teamwork Lesson: Xavius
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(44999, {	-- Sharptalon Team Up
					sourceQuest = 44997,	-- Allies in Val'sharah
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(45011, {	-- Teamwork Lesson: Dresaron
					sourceQuest = 45009,	-- Hunting Lesson: Auburn Ringtail
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
				q(45015, {	-- Teamwork Lesson: Xavius
					sourceQuest = 45013,	-- Hunting Lesson: Vale Flitter
					provider = { "n", 115786 },	-- Sharptalon Hatchling
					_drop = { "g" },	-- Drop Ultimate Battle-Training Stone
				}),
				q(44992, {	-- The Smell of Night Elves
					sourceQuest = 44989,	-- Raising Your Sharptalon
					provider = { "n", 115786 },	-- Sharptalon Hatchling
					races = ALLIANCE_ONLY,
				}),
				q(44994, {	-- The Smell of Undead
					sourceQuest = 44989,	-- Raising Your Sharptalon
					provider = { "n", 115786 },	-- Sharptalon Hatchling
					races = HORDE_ONLY,
				}),
				q(45005, {	-- The Uncongenial Faction
					sourceQuest = 45003,	-- Hunting Lesson: Terror Larva
					provider = { "n", 115786 },	-- Sharptalon Hatchling
				}),
			},
		}),
	},
});
