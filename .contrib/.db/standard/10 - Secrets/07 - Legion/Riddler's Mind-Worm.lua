-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local SHOW_ALL_TRACKABLE_THINGS_IS_REQUIRED_TO_SEE_DESCRIPTION = createLocalizationString({
	readable = "***'Show All Trackable Things' is required to see all the steps.*** Below is a detailed...",
	constant = "SHOW_ALL_TRACKABLE_THINGS_IS_REQUIRED_TO_SEE_DESCRIPTION",
	export = true,
	text = {
		en = "***'Show All Trackable Things' is required to see all the steps.***\n\nBelow is a detailed explanation on how to obtain the Riddler's Mind-Worm mount.\r\rNote: Progress on this will be reset each week, so do make sure to complete it in one reset.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "***需要勾选“显示所有可追踪事项”才能看到全部步骤。***\n\n以下是获取谜语人的灵蛇坐骑的详细说明。\r\r注意：此进度每周都会重置，请务必在一次重置周期内完成。",
		-- TODO: tw = "",
	},
});
local STEP_WE_WILL_BEGIN_IN_DALARAN_HEAD_TO_DESCRIPTION = createLocalizationString({
	readable = "Step 1: We will begin in Dalaran. Head to the Legerdemain Lounge at 48.80, 42.10. Page...",
	constant = "STEP_WE_WILL_BEGIN_IN_DALARAN_HEAD_TO_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 1:|r We will begin in |cFFFFD700Dalaran|r. Head to the |cFFFFD700Legerdemain Lounge|r at |cFFFFFFFF48.80, 42.10|r. |cFFFFD700Page 9|r will be on the third shelf of the bookcase. Click this to continue. The page reads...\n\n|cFFFFFFFF...of sea, spirit and self...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第1步：|r 我们从|cFFFFD700达拉然|r开始。前往|cFFFFD700魔术旅馆|r，位置在|cFFFFFFFF48.80, 42.10|r。|cFFFFD700第9页|r就在书架的第三层上。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……海洋、灵魂与自我……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_DUSKWOOD_DESCRIPTION = createLocalizationString({
	readable = "Step 2: This step will take us to Duskwood. Head to 49.25, 34.01. Page 78 is found on t...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_DUSKWOOD_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 2:|r This step will take us to |cFFFFD700Duskwood|r. Head to |cFFFFFFFF49.25, 34.01|r. |cFFFFD700Page 78|r is found on the table beside the moonwell. Click this to continue. The page reads...\n\n|cFFFFFFFF...first of the lords to fall...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第2步：|r 这一步将带我们去|cFFFFD700暮色森林|r。前往|cFFFFFFFF49.25, 34.01|r。|cFFFFD700第78页|r就在月亮井旁的桌子上。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……第一个陨落的领主……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_FIRELANDS_DESCRIPTION = createLocalizationString({
	readable = "Step 3: This step will take us to Firelands. Page 161 will be found on the left rear si...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_FIRELANDS_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 3:|r This step will take us to |cFFFFD700Firelands|r. |cFFFFD700Page 161|r will be found on the left rear side of the |cFFFFD700Ragnaros|r platform. Click this to continue. The page reads...\n\n|cFFFFFFFF...the wind, the eye...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第3步：|r 这一步将带我们去|cFFFFD700火焰之地|r。|cFFFFD700第161页|r位于|cFFFFD700拉格纳罗斯|r平台的后方左侧。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……风，眼睛……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_ULDUM_DESCRIPTION = createLocalizationString({
	readable = "Step 4: This step will take us to Uldum. Head to 70.44, 78.11. Page 655 will be between...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_ULDUM_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 4:|r This step will take us to |cFFFFD700Uldum|r. Head to |cFFFFFFFF70.44, 78.11|r. |cFFFFD700Page 655|r will be between the two small trees. Click this to continue. The page reads...\n\n|cFFFFFFFF...the plume, the tomb, a scarab moon...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第4步：|r 这一步将带我们去|cFFFFD700奥丹姆|r。前往|cFFFFFFFF70.44, 78.11|r。|cFFFFD700第655页|r就在两棵小树之间。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……羽饰，陵墓，圣甲虫之月……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_SIEGE_DESCRIPTION = createLocalizationString({
	readable = "Step 5: This step will take us to Siege of Orgrimmar. This does not spawn on LFR. Head...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_SIEGE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 5:|r This step will take us to |cFFFFD700Siege of Orgrimmar|r. This does not spawn on LFR. Head to the |cFFFFD700Sha of Pride|r room. |cFFFFD700Page 845|r is found in the far back left corner of the room (southwest on the minimap). Click this to continue. The page reads...\n\n|cFFFFFFFF...in snow, sand, and stone...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第5步：|r 这一步将带我们去|cFFFFD700决战奥格瑞玛|r。此物品不会在随机团队难度中刷新。前往|cFFFFD700傲慢之煞|r的房间。|cFFFFD700第845页|r位于房间最深处左后角（小地图上的西南方向）。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……在雪、沙与石中……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_THE_DESCRIPTION = createLocalizationString({
	readable = "Step 6: This step will take us to the Well of Eternity instance in Caverns of Time. Kil...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_THE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 6:|r This step will take us to the |cFFFFD700Well of Eternity|r instance in |cFFFFD700Caverns of Time|r. Kill the first 2 bosses. Take the drake and when you are dropped off walk to the left to the stone stairs. |cFFFFD700Page 1127|r will be on the bottom stair next to a large stone divider. Click this to continue. The page reads...\n\n|cFFFFFFFF...behold the battle, unblinking...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第6步：|r 这一步将带我们去|cFFFFD700时光之穴|r的|cFFFFD700永恒之井|r副本。击杀前2个首领。骑上龙，被放下后向左走到石阶处。|cFFFFD700第1127页|r就在最下面一级台阶上，紧挨着一道大型石质隔墙。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……凝视战斗，目不转睛……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_KUN_DESCRIPTION = createLocalizationString({
	readable = "Step 7: This step will take us to Kun-Lai Summit near the Shado-Pan Monastery. Head to...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_KUN_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 7:|r This step will take us to |cFFFFD700Kun-Lai Summit|r near the |cFFFFD700Shado-Pan Monastery|r. Head to |cFFFFFFFF34.61, 50.88|r. |cFFFFD700Page 2351|r will be between the statue's paws on the platform. Click this to continue. The page reads...\n\n|cFFFFFFFF...bejeweled watcher...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第7步：|r 这一步将带我们去|cFFFFD700昆莱山|r的|cFFFFD700影踪禅院|r附近。前往|cFFFFFFFF34.61, 50.88|r。|cFFFFD700第2351页|r就在平台上雕像的两爪之间。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……镶满宝石的守望者……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_ULDUM_A09AF_DESCRIPTION = createLocalizationString({
	readable = "Step 8: This step will take us to Uldum. Head to 76.45, 53.67. Page 5555 will be on the...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_ULDUM_A09AF_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 8:|r This step will take us to |cFFFFD700Uldum|r. Head to |cFFFFFFFF76.45, 53.67|r. |cFFFFD700Page 5555|r will be on the platform slightly offcenter in front of the left foot of the statue. Click this to continue. The page reads...\n\n|cFFFFFFFF...ray of sunshine...|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第8步：|r 这一步将带我们去|cFFFFD700奥丹姆|r。前往|cFFFFFFFF76.45, 53.67|r。|cFFFFD700第5555页|r就在雕像左脚前的平台上，位置略微偏离中心。点击它以继续。纸页上写着……\n\n|cFFFFFFFF……一缕阳光……|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_TAKE_US_TO_WESTFALL_DESCRIPTION = createLocalizationString({
	readable = "Step 9: This step will take us to Westfall. Head to 30.53, 27.56. Gift of the Mind-Seek...",
	constant = "STEP_THIS_STEP_WILL_TAKE_US_TO_WESTFALL_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 9:|r This step will take us to |cFFFFD700Westfall|r. Head to |cFFFFFFFF30.53, 27.56|r. |cFFFFD700Gift of the Mind-Seekers|r will be on the ground here in a broken boat. Click this to obtain your mount. Congratulations on getting the |cFFFFD700Riddler's Mind-Worm|r.\n\nWe would like to thank the |cFFFFD700Secret Finding Discord|r again for solving this puzzle.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第9步：|r 这一步将带我们去|cFFFFD700西部荒野|r。前往|cFFFFFFFF30.53, 27.56|r。|cFFFFD700觅心者的馈赠|r就在此处一条破船里的地面上。点击它以获得你的坐骑。恭喜你获得|cFFFFD700谜语人的灵蛇|r。\n\n我们再次感谢|cFFFFD700Secret Finding Discord|r解开了这个谜题。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, expansion(EXPANSION.LEGION, {
	header(HEADERS.Spell, 243025, {	-- Riddler's Mind-Worm
		description = SHOW_ALL_TRACKABLE_THINGS_IS_REQUIRED_TO_SEE_DESCRIPTION,
		modelScale = .7,
		displayID = 74314,
		timeline = { ADDED_7_2_0 },
		groups = {
			o(148502, {	-- Step 1: Page 9
				model = 305393,
				questID = 45470,
				coord = { 48.8, 42.1, LEGION_DALARAN },
				description = STEP_WE_WILL_BEGIN_IN_DALARAN_HEAD_TO_DESCRIPTION,
			}),
			o(209270, {	-- Step 2: Page 78
				model = 305393,
				questID = 47207,
				coord = { 49.2, 34.0, DUSKWOOD },
				sourceQuest = 45470,	-- Step 1: Page 9
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_DUSKWOOD_DESCRIPTION,
				isWeekly = true,
			}),
			o(245216, {	-- Step 3: Page 161
				model = 305393,
				questID = 47208,
				coord = { 47.3, 78.1, MOUNT_HYJAL },	-- Firelands
				sourceQuest = 47207,	-- Step 2: Page 78
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_FIRELANDS_DESCRIPTION,
				isWeekly = true,
			}),
			o(251564, {	-- Step 4: Page 655
				model = 305393,
				questID = 47209,
				coord = { 70.4, 78.1, ULDUM },
				sourceQuest = 47208,	-- Step 3: Page 161
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_ULDUM_DESCRIPTION,
				isWeekly = true,
			}),
			o(220821, {	-- Step 5: Page 845
				model = 305393,
				questID = 47210,
				coord = { 72.4, 44.3, VALE_OF_ETERNAL_BLOSSOMS },	-- Siege of Orgrimmar
				sourceQuest = 47209,	-- Step 4: Page 655
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_SIEGE_DESCRIPTION,
				isWeekly = true,
			}),
			o(220820, {	-- Step 6: Page 1127
				model = 305393,
				questID = 47211,
				coords = {
					{ 22.9, 64.4, CAVERNS_OF_TIME },	-- Well of Eternity Entrance
					{ 64.7, 49.9, TANARIS },	-- Caverns of Time Entrance
				},
				sourceQuest = 47210,	-- Step 5: Page 845
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_THE_DESCRIPTION,
				isWeekly = true,
			}),
			o(19023, {	-- Step 7: Page 2351
				model = 305393,
				questID = 47212,
				coord = { 34.6, 50.9, KUN_LAI_SUMMIT },
				sourceQuest = 47211,	-- Step 6: Page 1127
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_KUN_DESCRIPTION,
				isWeekly = true,
			}),
			o(244678, {	-- Step 8: Page 5555
				model = 305393,
				questID = 47213,
				coord = { 76.4, 53.6, ULDUM },
				sourceQuest = 47212,	-- Step 7: Page 2351
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_ULDUM_A09AF_DESCRIPTION,
				isWeekly = true,
			}),
			o(269830, {	-- Step 9: Gift of the Mind-Seekers
				model = 942865,
				questID = 47214,
				coord = { 30.5, 27.5, WESTFALL },
				sourceQuest = 47213,	-- Step 8: Page 5555
				description = STEP_THIS_STEP_WILL_TAKE_US_TO_WESTFALL_DESCRIPTION,
				isWeekly = true,
				groups = { i(147835) },	-- Riddler's Mind Worm (MOUNT!)
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	header(HEADERS.Spell, 243025, {	-- Riddler's Mind-Worm
		timeline = { ADDED_7_2_0 },
		groups = {
			q(47215),	-- Tracking Quest (Looted Riddler's Mind Worm)
		},
	}),
}));
