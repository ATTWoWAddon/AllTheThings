---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local USED_TO_DISPEL_THE_BARRIER_AT_DESCRIPTION = createLocalizationString({
	readable = "Used to dispel the barrier at 36.1, 65.2.",
	constant = "USED_TO_DISPEL_THE_BARRIER_AT_DESCRIPTION",
	export = true,
	text = {
		en = "Used to dispel the barrier at |cFFFFFFFF36.1, 65.2|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "用于驱散|cFFFFFFFF36.1, 65.2|r处的屏障。",
		-- TODO: tw = "",
	},
});
local YOU_NEED_TO_FIND_THE_PLAYFUL_VULPIN_FIVE_DESCRIPTION = createLocalizationString({
	readable = "You need to find the Playful Vulpin five times and use the following emotes. 1. Playful...",
	constant = "YOU_NEED_TO_FIND_THE_PLAYFUL_VULPIN_FIVE_DESCRIPTION",
	export = true,
	text = {
		en = "You need to find the Playful Vulpin five times and use the following emotes.\n\n 1. Playful Vulpin begins to dig curiously. |cFFFFFFFF/curious|r\n 2. Playful Vulpin wanders around unable to sit still. |cFFFFFFFF/sit|r\n 3. Playful Vulpin sings all alone. |cFFFFFFFF/sing|r\n 4. Playful Vulpin dances with joy. |cFFFFFFFF/dance|r\n 5. Playful Vulpin sits down lonely and sad. |cFFFFFFFF/pet|r\n\nIt only counts if the Playful Vulpin reacts to your emote and runs away.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要找到顽皮狐灵五次，并使用以下表情动作。\n\n 1. 顽皮狐灵开始好奇地刨地。|cFFFFFFFF/curious|r\n 2. 顽皮狐灵四处游荡，坐立不安。|cFFFFFFFF/sit|r\n 3. 顽皮狐灵独自唱歌。|cFFFFFFFF/sing|r\n 4. 顽皮狐灵开心地跳舞。|cFFFFFFFF/dance|r\n 5. 顽皮狐灵孤单难过地坐下。|cFFFFFFFF/pet|r\n\n只有当顽皮狐灵对你的表情动作作出反应并跑开时，才算完成。",
		-- TODO: tw = "",
	},
});
local ENABLE_DEBUG_MODE_TO_VIEW_ALL_THE_STEPS_DESCRIPTION = createLocalizationString({
	readable = "Enable Debug Mode to view all the steps. You will need at least 2 Goblin Gliders and 10...",
	constant = "ENABLE_DEBUG_MODE_TO_VIEW_ALL_THE_STEPS_DESCRIPTION",
	export = true,
	text = {
		en = "Enable Debug Mode to view all the steps.\n\nYou will need at least 2 |cFFFFFFFFGoblin Gliders|r and 10 |cff16bf0dLightless Silk|r. (I encountered a bug where, until I had more than 10 cloth in my bags, I could not progress to the next step, so you may want to bring a few extra.)\n\nYou will also need to have completed the 'Trouble at the Gormling Corral' and 'Tricky Spriggans' criteria of the |cffffff00Sojourner of Ardenweald|r achievement. You must also fight a 62 rare elite, so bringing a couple friends along is a good idea.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "启用调试模式即可查看所有步骤。\n\n你至少需要 2 个|cFFFFFFFF地精滑翔器|r和 10 份|cff16bf0d无光丝绸|r。（我遇到过一个漏洞：背包里的布料不超过 10 份时，我无法进入下一步，所以你可能想多带几份。）\n\n你还需要完成|cffffff00炽蓝仙野旅居者|r成就中的“幼年戈尔姆围栏的骚乱”和“狡猾的树精”两个条件。此外，你还必须与一只 62 级稀有精英战斗，因此最好叫上几个朋友一起。",
		-- TODO: tw = "",
	},
});
local GO_TO_YOU_WILL_HAVE_TO_GO_THROUGH_DESCRIPTION = createLocalizationString({
	readable = "Go to 18.0, 62.0. You will have to go through a couple areas with lots of elite mobs, b...",
	constant = "GO_TO_YOU_WILL_HAVE_TO_GO_THROUGH_DESCRIPTION",
	export = true,
	text = {
		en = "Go to |cFFFFFFFF18.0, 62.0|r. You will have to go through a couple areas with lots of elite mobs, but if you don't get dismounted you can avoid having to fight almost all of them.\n\nUse your first |cFFFFFFFFGoblin Glider|r to fly a short distance to a wide root that goes up and to the left.\n\nWalk along the root system until you get to |cFFFFFFFF19.0, 63.4|r.\n\nUse your second |cFFFFFFFFGoblin Glider|r to fly to the circular platform to the northeast. When you land, there will be a cart to your right, at |cFFFFFFFF19.7, 63.5|r. Behind it is an object called Cracked Soulweb, which contains the |cFFFFFFFFBroken Soulweb|r item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "前往|cFFFFFFFF18.0, 62.0|r。你必须穿过几个精英怪物密集的区域，但只要不被打下坐骑，就能避开几乎所有的战斗。\n\n使用第一个|cFFFFFFFF地精滑翔器|r飞一小段距离，落在一根向左上方延伸的粗大树根上。\n\n沿着根系前行，直到抵达|cFFFFFFFF19.0, 63.4|r。\n\n使用第二个|cFFFFFFFF地精滑翔器|r飞向东北方向的圆形平台。落地后，你的右手边会有一辆手推车，位于|cFFFFFFFF19.7, 63.5|r。推车后面有一个名为“开裂的灵魂丝网”的物体，其中包含|cFFFFFFFF破碎的灵魂丝网|r物品。",
		-- TODO: tw = "",
	},
});
local TAKE_THE_BROKEN_SOULWEB_TO_ELDER_GWENNA_IN_DESCRIPTION = createLocalizationString({
	readable = "Take the Broken Soulweb to Elder Gwenna in Glitterfall Basin. Give her 10 Lightless Sil...",
	constant = "TAKE_THE_BROKEN_SOULWEB_TO_ELDER_GWENNA_IN_DESCRIPTION",
	export = true,
	text = {
		en = "Take the |cFFFFFFFFBroken Soulweb|r to Elder Gwenna in Glitterfall Basin. Give her 10 |cff16bf0dLightless Silk|r and she will repair the |cFFFFFFFFBroken Soulweb|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将|cFFFFFFFF破碎的灵魂丝网|r交给闪瀑盆地的格温娜长老。给她 10 份|cff16bf0d无光丝绸|r，她就会修复|cFFFFFFFF破碎的灵魂丝网|r。",
		-- TODO: tw = "",
	},
});
local TAKE_THE_REPAIRED_SOULWEB_TO_YSERA_MEMBERS_OF_DESCRIPTION = createLocalizationString({
	readable = "Take the Repaired Soulweb to Ysera. Members of the Night Fae Covenant can speak to Yser...",
	constant = "TAKE_THE_REPAIRED_SOULWEB_TO_YSERA_MEMBERS_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Take the |cff16bf0dRepaired Soulweb|r to Ysera.\n\nMembers of the |cFFA330C9Night Fae Covenant|r can speak to Ysera inside the Heart of the Forest. Members of other covenants can speak to one of the Elite Queensguard at |cFFFFFFFF47.8, 53.2|r, and Ysera will come out to upgrade the item.\n\nI encountered a bug where Ysera did not upgrade my green item to blue with her first cast. It took about a minute for the Queensguard NPCs to be interactable again, and the second time I spoke to Ysera she did upgrade my item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将|cff16bf0d修复的灵魂丝网|r交给伊瑟拉。\n\n|cFFA330C9法夜盟约|r的成员可以在森林之心内与伊瑟拉交谈。其他盟约的成员可以与|cFFFFFFFF47.8, 53.2|r处的一名精锐女王卫兵交谈，伊瑟拉会出来为你升级物品。\n\n我遇到过一个漏洞：伊瑟拉第一次施法时没有把我的绿色物品升级为蓝色。大约过了一分钟，女王卫兵角色才再次可以互动，而我第二次与伊瑟拉交谈时，她成功升级了我的物品。",
		-- TODO: tw = "",
	},
});
local TAKE_THE_DREAM_CATCHER_BEHIND_HIBERNAL_HOLLOW_AND_DESCRIPTION = createLocalizationString({
	readable = "Take the Dream Catcher behind Hibernal Hollow and use it at 62.5, 51.6 to phase to the...",
	constant = "TAKE_THE_DREAM_CATCHER_BEHIND_HIBERNAL_HOLLOW_AND_DESCRIPTION",
	export = true,
	text = {
		en = "Take the |cff045ab3Dream Catcher|r behind Hibernal Hollow and use it at |cFFFFFFFF62.5, 51.6|r to phase to the Night Mare's realm.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "带上|cff045ab3捕梦网|r前往凛冬谷后方，在|cFFFFFFFF62.5, 51.6|r处使用它，即可进入梦魇骒马所在的位面。",
		-- TODO: tw = "",
	},
});
local TO_COMPLETE_THE_MAZE_CORRECTLY_FOLLOW_THE_BLUE_DESCRIPTION = createLocalizationString({
	readable = "To complete the maze correctly, follow the blue lanterns at every step. 1. Enter Mistve...",
	constant = "TO_COMPLETE_THE_MAZE_CORRECTLY_FOLLOW_THE_BLUE_DESCRIPTION",
	export = true,
	text = {
		en = "To complete the maze correctly, follow the blue lanterns at every step.\n\n1. Enter Mistveil Tangle through the Oaken Assembly at |cFFFFFFFF31.0, 54.5|r. Two blue lanterns hang on either side of a vine arch.\n\n2. Head down the hill and turn left at |cFFFFFFFF29.6, 56.3|r. Again, two blue lanterns hang on either side of a vine arch.\n\n3. Turn right at |cFFFFFFFF29.8, 57.8|r. A single blue lamp hangs from the vine arch.\n\n4. Turn left at |cFFFFFFFF29.2, 58.5|r. A single blue lamp is on the ground.\n\n5. Immediately turn right through the arch at |cFFFFFFFF28.9, 58.8|r. A single blue lamp hangs on the left side.\n\n6. Go through the arch at |cFFFFFFFF28.1, 58.1|r. A single blue lamp is on the ground on the right side of the arch.\n\n7. Go straight to the area on the map where the Tame Gladerunner treasure is displayed. If you've done the maze correctly Shizgher will not fade out of view. Defeat him, and then click on the Shimmermist Runner to collect it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要正确走完迷宫，每一步都要跟着蓝色灯笼走。\n\n1. 通过|cFFFFFFFF31.0, 54.5|r处的橡木议会进入雾纱藤林。藤蔓拱门两侧各挂着一盏蓝色灯笼。\n\n2. 沿山坡往下走，在|cFFFFFFFF29.6, 56.3|r处左转。这里同样是藤蔓拱门两侧各挂着一盏蓝色灯笼。\n\n3. 在|cFFFFFFFF29.8, 57.8|r处右转。藤蔓拱门上挂着一盏蓝色灯笼。\n\n4. 在|cFFFFFFFF29.2, 58.5|r处左转。地上有一盏蓝色灯笼。\n\n5. 立刻右转穿过|cFFFFFFFF28.9, 58.8|r处的拱门。左侧挂着一盏蓝色灯笼。\n\n6. 穿过|cFFFFFFFF28.1, 58.1|r处的拱门。拱门右侧的地上有一盏蓝色灯笼。\n\n7. 径直前往地图上显示“温顺的林间奔行者”宝藏的区域。如果迷宫走得正确，希兹格尔不会从视野中消失。击败他，然后点击微光迷雾奔行者即可拾取。",
		-- TODO: tw = "",
	},
});
local THIS_SOUL_IS_FOUND_IN_THE_CROTCH_OF_DESCRIPTION = createLocalizationString({
	readable = "This soul is found in the crotch of one of the six super trees in Ardenweald. Target an...",
	constant = "THIS_SOUL_IS_FOUND_IN_THE_CROTCH_OF_DESCRIPTION",
	export = true,
	text = {
		en = "This soul is found in the crotch of one of the six super trees in Ardenweald. Target and use /soothe on the Lost Soul to receive the quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这种灵魂可以在炽蓝仙野六棵参天巨树之一的树杈处找到。选中迷失的灵魂并使用/soothe，即可接到任务。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, ARDENWEALD, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(SPECIAL, {
			i(182599, {	-- Bucket of Clean Water
				cost = { { "i", 182620, 1 } },	-- 1x Empty Water Bucket
			}),
			i(180652, {	-- Fae Dreamcatcher
				description = USED_TO_DISPEL_THE_BARRIER_AT_DESCRIPTION,
				cost = {
					{ "i", 180656, 1 },	-- Enchanted Bough
					{ "i", 180654, 1 },	-- Fae Ornament
					{ "i", 180655, 1 },	-- Raw Dream Fibers
				},
			}),
			n(171206, {	-- Playful Vulpin
				description = YOU_NEED_TO_FIND_THE_PLAYFUL_VULPIN_FIVE_DESCRIPTION,
				coords = {
					{ 32.0, 43.2, ARDENWEALD },
					{ 33.0, 43.9, ARDENWEALD },
					{ 34.1, 44.9, ARDENWEALD },
					{ 36.1, 49.6, ARDENWEALD },
					{ 40.7, 27.4, ARDENWEALD },
					{ 40.8, 51.4, ARDENWEALD },
					{ 41.2, 49.7, ARDENWEALD },
					{ 43.0, 64.9, ARDENWEALD },
					{ 44.1, 66.6, ARDENWEALD },
					{ 46.4, 66.5, ARDENWEALD },
					{ 48.5, 59.1, ARDENWEALD },
					{ 50.9, 54.6, ARDENWEALD },
					{ 63.2, 26.1, ARDENWEALD },
					{ 64.3, 29.5, ARDENWEALD },
					{ 64.9, 22.9, ARDENWEALD },
					{ 66.4, 31.1, ARDENWEALD },
					{ 67.1, 28.8, ARDENWEALD },
					{ 67.8, 32.0, ARDENWEALD },
					{ 69.1, 30.0, ARDENWEALD },
					{ 70.4, 29.7, ARDENWEALD },
					{ 72.3, 31.4, ARDENWEALD },
				},
				questID = 61086,
				groups = {
					q(61080, {	-- /curious
						name = "/curious",
					}),
					q(61081, {	-- /sit
						name = "/sit",
					}),
					q(61084, {	-- /sing
						name = "/sing",
					}),
					q(61085, {	-- /dance
						name = "/dance",
					}),
					q(61078, {	-- /pet
						name = "/pet",
					}),
					i(180645),	-- Dodger (PET!)
				},
			}),
			header(HEADERS.NPC, 168135, {	-- Night Mare
				description = ENABLE_DEBUG_MODE_TO_VIEW_ALL_THE_STEPS_DESCRIPTION,
				groups = {
					i(181243, {	-- Broken Soulweb
						description = GO_TO_YOU_WILL_HAVE_TO_GO_THROUGH_DESCRIPTION,
					}),
					i(181242, {	-- Repaired Soulweb
						description = TAKE_THE_BROKEN_SOULWEB_TO_ELDER_GWENNA_IN_DESCRIPTION,
						sourceQuests = {
							59656,	-- Well, Tell the Lady
							57871,	-- Outplayed
						},
						coord = { 50.4, 33.0, ARDENWEALD },
						cost = { { "i", 173204, 10 } },	-- 10x Lightless Silk
						crs = { 165704 },	-- Elder Gwenna
					}),
					i(178675, {	-- Dream Catcher
						description = TAKE_THE_REPAIRED_SOULWEB_TO_YSERA_MEMBERS_OF_DESCRIPTION,
					}),
					n(168135, {	-- Night Mare
						description = TAKE_THE_DREAM_CATCHER_BEHIND_HIBERNAL_HOLLOW_AND_DESCRIPTION,
						coord = { 62.5, 51.6, ARDENWEALD },
						questID = 60306,
						isDaily = true,
						groups = {
							i(180728),	-- Swift Gloomhoof (MOUNT!)
						},
					}),
				},
			}),
			n(171699, {	-- Shimmermist Runner
				description = TO_COMPLETE_THE_MAZE_CORRECTLY_FOLLOW_THE_BLUE_DESCRIPTION,
				crs = { 171767 },	-- Shizgher
				coords = {
					{  31.0, 54.5, ARDENWEALD },	-- start
					{  29.6, 56.3, ARDENWEALD },	-- 1
					{  29.8, 57.8, ARDENWEALD },	-- 2
					{  29.2, 58.5, ARDENWEALD },	-- 3
					{  28.9, 58.8, ARDENWEALD },	-- 4
					{  28.1, 58.1, ARDENWEALD },	-- 5
					{  27.5, 57.8, ARDENWEALD },	-- 6
				},
				questID = 61192,
				groups = { i(180727) },	-- Shimmermist Runner (MOUNT!)
			}),
			n(181694, {	-- Lost Soul (Cat)
				description = THIS_SOUL_IS_FOUND_IN_THE_CROTCH_OF_DESCRIPTION,
				coords = {
					{ 37.6, 36.3, ARDENWEALD },
					{ 51.2, 31.0, ARDENWEALD },
					{ 51.8, 69.2, ARDENWEALD },
					{ 60.0, 55.1, ARDENWEALD },
					{ 65.1, 36.5, ARDENWEALD },
					{ 69.9, 27.3, ARDENWEALD },
				},
				timeline = { ADDED_9_1_5 },
				groups = {
					i(187819),	-- Cat Soul (SS!)
				},
			}),
		}),
	},
});
