---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local OBTAIN_AN_ANNEALED_HONEY_AMULET_FROM_MOBS_IN_DESCRIPTION = createLocalizationString({
	readable = "Obtain an Annealed Honey Amulet from mobs in the Mildenhall Meadery area in Stormsong V...",
	constant = "OBTAIN_AN_ANNEALED_HONEY_AMULET_FROM_MOBS_IN_DESCRIPTION",
	export = true,
	text = {
		en = "Obtain an |cFFFfffffAnnealed Honey Amulet|r from mobs in the Mildenhall Meadery area in Stormsong Valley (|cFFFfffff69.2, 68.8|r). It has a low droprate, so be patient!\n\nTrack down Rosaline Mildenhall in Boralus, listen to her story, give her the amulet, and accept the letter she gives you.\n\nRosaline can be found in one of the following locations: (|cFFFfffff51.5, 48.0|r), (|cFFFfffff55.5, 62.5|r), (|cFFFfffff58.1, 66.3|r), or (|cFFFfffff72.4, 73.3|r). If you can't enter the building to speak to her, you can use /tar and set an 'interact with target' keybind.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "前往斯托颂谷地米尔德霍尔蜜酒厂区域(|cFFFfffff69.2, 68.8|r)，从怪物身上获取|cFFFfffff淬炼蜂蜜护符|r。它的掉率很低，所以请耐心一些！\n\n在伯拉勒斯找到罗莎琳·米尔德霍尔，听她讲述自己的故事，把护符交给她，并收下她给你的信件。\n\n可以在以下任一位置找到罗莎琳：(|cFFFfffff51.5, 48.0|r)、(|cFFFfffff55.5, 62.5|r)、(|cFFFfffff58.1, 66.3|r)或(|cFFFfffff72.4, 73.3|r)。如果你无法进入建筑与她交谈，可以使用 /tar 并设置一个“与目标互动”的快捷键。",
		-- TODO: tw = "",
	},
});
local GIVE_THE_LETTER_TO_ANCEL_MILDENHALL_IN_STORMSONG_DESCRIPTION = createLocalizationString({
	readable = "Give the letter to Ancel Mildenhall in Stormsong Valley at (68.8, 65.2), and he will of...",
	constant = "GIVE_THE_LETTER_TO_ANCEL_MILDENHALL_IN_STORMSONG_DESCRIPTION",
	export = true,
	text = {
		en = "Give the letter to Ancel Mildenhall in Stormsong Valley at (|cFFFfffff68.8, 65.2|r), and he will offer you |cFFFFD700Bumbles the Bee|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "把信交给斯托颂谷地(|cFFFfffff68.8, 65.2|r)处的安塞尔·米尔德霍尔，他就会向你提供|cFFFFD700蜜蜂邦布尔斯|r。",
		-- TODO: tw = "",
	},
});
local COMPLETE_THIS_DAILY_QUEST_TIMES_TO_RECEIVE_THE_DESCRIPTION = createLocalizationString({
	readable = "Complete this daily quest 7 times to receive the Bumbles pet in your mailbox.",
	constant = "COMPLETE_THIS_DAILY_QUEST_TIMES_TO_RECEIVE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Complete this daily quest 7 times to receive the Bumbles pet in your mailbox.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成此日常任务 7 次，即可在邮箱中收到宠物邦布尔斯。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, STORMSONG_VALLEY, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(SPECIAL, {
			hqt(53111, name(HEADERS.NPC, 143128, {	-- Rosaline Mildenhall (give Annealed Honey Amulet)
				description = OBTAIN_AN_ANNEALED_HONEY_AMULET_FROM_MOBS_IN_DESCRIPTION,
				races = ALLIANCE_ONLY,
				qg = 143128,	-- Rosaline Mildenhall
				coords = {
					{ 52.7, 47.9, BORALUS },
					{ 55.5, 62.9, BORALUS },
					{ 58.1, 66.3, BORALUS },
					{ 72.4, 73.3, BORALUS },
				},
				cost = { { "i", 163699, 1 } },	-- 1x Annealed Honey Amulet
				groups = {
					i(163702, {	-- Rosaline's Letter
						b = 1,	-- technically not BoP listed in-game, but can only obtain via yourself
					}),
				},
			})),
			hqt(53200, name(HEADERS.NPC, 131793, {	-- Ancel Mildenhall (give Rosaline's Letter)
				description = GIVE_THE_LETTER_TO_ANCEL_MILDENHALL_IN_STORMSONG_DESCRIPTION,
				qg = 143128,	-- Rosaline Mildenhall
				qi = 163702,	-- Rosaline's Letter (QI!)
				sourceQuest = 53111,	-- Annealed Honey Amulet (looted)
				races = ALLIANCE_ONLY,
				coord = { 68.8, 65.2, STORMSONG_VALLEY },
			})),
			q(53347, {	-- Bumbles the Bee
				sourceQuest = 53200,	-- Rosaline's Letter (looted)
				qg = 131793,	-- Ancel Mildenhall
				coord = { 68.8, 65.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Raimond's Secret Ingredient
						providers = {
							{ "i", 163780 },	-- Raimond's Secret Ingredient
							{ "o", 298774 },	-- Raimond's Secret Ingredient
						},
						coord = { 74.1, 72.7, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53371, {	-- Let's Bee Friends
				description = COMPLETE_THIS_DAILY_QUEST_TIMES_TO_RECEIVE_THE_DESCRIPTION,
				sourceQuest = 53347,	-- Bumbles the Bee
				qg = 132647,	-- Ancel Mildenhall
				coord = { 71.0, 69.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isDaily = true,
				qi = 156825,	-- Vial of Honey Slime (QI!)
				groups = {
					objective(3, {	-- 0/1 Mildenhall Growth Formula
						provider = { "i", 163720 },	-- Mildenhall Growth Formula
					}),
					a(ach(13062)),	-- Let's Bee Friends
					i(163776),	-- Bumbles (PET!)
				},
			}),
		}),
	},
});
