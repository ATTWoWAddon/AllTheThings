-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local QUEST_TRACKING_ENABLED_IS_REQUIRED_TO_SEE_ALL_DESCRIPTION = createLocalizationString({
	readable = "***Quest tracking enabled is required to see all the steps.*** This will show you how t...",
	constant = "QUEST_TRACKING_ENABLED_IS_REQUIRED_TO_SEE_ALL_DESCRIPTION",
	export = true,
	text = {
		en = "***Quest tracking enabled is required to see all the steps.***\n\nThis will show you how to unlock |cFFFFD700Kosumoth the Hungering|r, which has a world quest that awards the |cFFFFD700Hungering Claw|r pet or the |cFFFFD700Fathom Dweller|r mount.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "***必须启用任务追踪才能看到所有步骤。***\n\n这将向你展示如何解锁|cFFFFD700饥渴的库苏莫斯|r，它有一个世界任务，可奖励|cFFFFD700饥饿之爪|r宠物或|cFFFFD700深海水母|r坐骑。",
		-- TODO: tw = "",
	},
});
local STEP_HEAD_TO_SPEAK_WITH_DRAKTHUL_AND_CHOOSE_DESCRIPTION = createLocalizationString({
	readable = "Step 1: Head to 37.2, 71.8. Speak with Drak'thul and choose option 1. The demons are ta...",
	constant = "STEP_HEAD_TO_SPEAK_WITH_DRAKTHUL_AND_CHOOSE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 1:|r Head to |cFFFFFFFF37.2, 71.8|r. Speak with |cFFFFD700Drak'thul|r and choose option 1. \n\n|cffcc33ffThe demons are taking over this island, you may want to leave.|r \n\nChoose option 1 again. \n\n|cffcc33ffYou must know much. Will you help us defeat them?|r \n\nHe tells you to go away.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第1步：|r 前往|cFFFFFFFF37.2, 71.8|r。与|cFFFFD700达克苏尔|r交谈并选择选项 1。 \n\n|cffcc33ff恶魔们正在占领这座岛屿，你也许该离开。|r \n\n再次选择选项 1。 \n\n|cffcc33ff你一定知道很多。你愿意帮我们击败他们吗？|r \n\n他叫你离开。",
		-- TODO: tw = "",
	},
});
local STEP_HEAD_TO_THE_FELDUST_CAVERN_AT_WALK_DESCRIPTION = createLocalizationString({
	readable = "Step :2 Head to the Feldust Cavern at 58.56, 53.99. Walk inside to 57.45, 55.95 and cli...",
	constant = "STEP_HEAD_TO_THE_FELDUST_CAVERN_AT_WALK_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep :2|r Head to the |cFFFFD700Feldust Cavern|r at |cFFFFFFFF58.56, 53.99|r. Walk inside to |cFFFFFFFF57.45, 55.95|r and click the |cFFFFD700Mound of Dirt|r to loot the |cFFFFD700Weathered Relic|r\n\nHead back to |cFFFFFFFF37.17, 71.82|r. Speak with |cFFFFD700Drak'thul|r and choose option 1. \n\n|cffcc33ffDo you recognize this relic?|r \n\nSpeak to him again and choose option 1. \n\n|cffcc33ffTell me of these whispers.|r\n\nSpeak to him again and choose option 1.\n\n|cffcc33ffDrak'thul?|r.\n\nSpeak to him again and choose option 1. \n\n|cffcc33ffYou are yourself again. What happened?|r \n\nSpeak to him again and he will tell you to go away",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第2步：|r 前往|cFFFFD700魔尘洞穴|r，位置在|cFFFFFFFF58.56, 53.99|r。走到里面的|cFFFFFFFF57.45, 55.95|r处，点击|cFFFFD700泥土堆|r拾取|cFFFFD700风化圣物|r\n\n返回|cFFFFFFFF37.17, 71.82|r。与|cFFFFD700达克苏尔|r交谈并选择选项 1。 \n\n|cffcc33ff你认得这件遗物吗？|r \n\n再次与他交谈并选择选项 1。 \n\n|cffcc33ff跟我说说这些低语吧。|r\n\n再次与他交谈并选择选项 1。\n\n|cffcc33ff达克苏尔？|r。\n\n再次与他交谈并选择选项 1。 \n\n|cffcc33ff你恢复清醒了。发生了什么？|r \n\n再次与他交谈，他会叫你离开",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_DESCRIPTION = createLocalizationString({
	readable = "Step 3: This step will send you to Azsuna. Head to 37.96, 37.41, walk down into the cav...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 3:|r This step will send you to |cFFFFD700Azsuna|r. Head to |cFFFFFFFF37.96, 37.41|r, walk down into the cave and click on the purple |cFFFFD700Hungering Orb|r in the fountain.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第3步：|r 这一步将把你送往|cFFFFD700阿苏纳|r。前往|cFFFFFFFF37.96, 37.41|r，走进洞穴，点击喷泉中紫色的|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_STORMHEIM_DESCRIPTION = createLocalizationString({
	readable = "Step 4: This step will send you to Stormheim. Head to 32.92, 75.90, walk into the cave...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_STORMHEIM_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 4:|r This step will send you to |cFFFFD700Stormheim|r. Head to |cFFFFFFFF32.92, 75.90|r, walk into the cave and make sure to avoid the |cFFFFD700Kangaxx|r. Click on the |cFFFFD700Hungering Orb|r at the back of the cave in the sack of scrolls.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第4步：|r 这一步将把你送往|cFFFFD700风暴峡湾|r。前往|cFFFFFFFF32.92, 75.90|r，走进洞穴，务必避开|cFFFFD700卡加克斯|r。点击洞穴深处卷轴袋里的|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_VALSHARAH_DESCRIPTION = createLocalizationString({
	readable = "Step 5: This step will send you to Val'sharah. Head to 41.51, 84.18, walk into the cave...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_VALSHARAH_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 5:|r This step will send you to Val'sharah|r. Head to |cFFFFFFFF41.51, 84.18|r, walk into the cave and take a left to see a table with a note on it. Turn left and walk over the rocks, turn back right and kill the |cFFFFD700Arcane Servitor|r. Click the |cFFFFD700Hungering Orb|r sitting on the ground between two sleeping pads.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第5步：|r 这一步将把你送往瓦尔莎拉|r。前往|cFFFFFFFF41.51, 84.18|r，走进洞穴后向左转，会看到一张放着字条的桌子。向左转并走过岩石，再向右转回来，击杀|cFFFFD700奥术仆从|r。点击放在两张睡垫之间地面上的|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_THE_DESCRIPTION = createLocalizationString({
	readable = "Step 6: This step will send you to The Great Sea near Broken Shore. Head to 29.16, 78.5...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_THE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 6:|r This step will send you to |cFFFFD700The Great Sea|r near |cFFFFD700Broken Shore|r. Head to |cFFFFFFFF29.16, 78.57|r, swim down and the cave is under the rock ledge. Walk forward avoiding the steam explosions and click on the |cFFFFD700Hungering Orb|r sitting under a leanto in some leaves.\n\n|cffcc33ffNote: Be careful not to die to fatigue, fatigue will stop once in the cave.|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第6步：|r 这一步将把你送往|cFFFFD700破碎海滩|r附近的|cFFFFD700无尽之海|r。前往|cFFFFFFFF29.16, 78.57|r，向下游，洞穴就在岩架下方。向前走，避开蒸汽爆炸，点击落叶间一个简易棚屋下的|cFFFFD700饥渴宝珠|r。\n\n|cffcc33ff注意：小心不要因疲劳而死亡，进入洞穴后疲劳就会停止。|r",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_7BBB8_DESCRIPTION = createLocalizationString({
	readable = "Step 7: This step will send you to Azsuna. Head to 59.37, 13.13, walk down into the cav...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_7BBB8_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 7:|r This step will send you to |cFFFFD700Azsuna|r. Head to |cFFFFFFFF59.37, 13.13|r, walk down into the cave and click on the |cFFFFD700Hungering Orb|r that is wrapped in stone beside a broken table.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第7步：|r 这一步将把你送往|cFFFFD700阿苏纳|r。前往|cFFFFFFFF59.37, 13.13|r，走进洞穴，点击一张破桌子旁被石头包裹的|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_THE_61ACF_DESCRIPTION = createLocalizationString({
	readable = "Step 8: This step will send you to The Great Sea near Stormheim. Head to the Shield's R...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_THE_61ACF_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 8:|r This step will send you to |cFFFFD700The Great Sea|r near |cFFFFD700Stormheim|r. Head to the |cFFFFD700Shield's Rest|r flight point. Fly northwest until you see a broken statue with a large axe in the water named |cFFFFD700Sotnar's Rest|r. Swim down where the hand comes out of the water between the 2 jutting  stones and you should see a |cFFFFD700Toothless Great White|r. Swim down beneath the shark and turn into the opening then swim up into the cave. Avoid the steam explosions and click on the |cFFFFD700Hungering Orb|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第8步：|r 这一步将把你送往|cFFFFD700风暴峡湾|r附近的|cFFFFD700无尽之海|r。前往|cFFFFD700盾息营地|r的飞行点。向西北方向飞行，直到你在水中看到一座手持巨斧的破损雕像，名为|cFFFFD700索特纳之眠|r。在露出水面的那只手所在的 2 块突出的石头之间向下游，你应该会看到一条|cFFFFD700无牙大白鲨|r。潜到鲨鱼下方，转向游进开口，然后向上游进洞穴。避开蒸汽爆炸，点击|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_HIGHMOUNTAIN_DESCRIPTION = createLocalizationString({
	readable = "Step 9: This step will send you to Highmountain. Head to 55.84, 38.47. This cave is to...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_HIGHMOUNTAIN_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 9:|r This step will send you to |cFFFFD700Highmountain|r. Head to |cFFFFFFFF55.84, 38.47|r. This cave is to the right of the main cave here through the bushes. Click on the |cFFFFD700Hungering Orb|r that is under the dead animal skull on the ground.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第9步：|r 这一步将把你送往|cFFFFD700至高岭|r。前往|cFFFFFFFF55.84, 38.47|r。这座洞穴位于此处主洞穴的右侧，穿过灌木丛即可到达。点击地面上死去动物头骨下方的|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_BBE1B_DESCRIPTION = createLocalizationString({
	readable = "Step 10: This step will send you to Azsuna. Head to 54.02, 26.18, walk down into the ca...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_BBE1B_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 10:|r This step will send you to |cFFFFD700Azsuna|r. Head to |cFFFFFFFF54.02, 26.18|r, walk down into the cave and click the |cFFFFD700Hungering Orb|r that is under the plant next to the second pillar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第10步：|r 这一步将把你送往|cFFFFD700阿苏纳|r。前往|cFFFFFFFF54.02, 26.18|r，走进洞穴，点击第二根柱子旁植物下方的|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_EYE_DESCRIPTION = createLocalizationString({
	readable = "Step 11: This step will send you to Eye of Azshara, the zone. Head to 79.52, 89.31. Swi...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_EYE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 11:|r This step will send you to |cFFFFD700Eye of Azshara|r, the zone. Head to |cFFFFFFFF79.52, 89.31|r. Swim down to find a wrecked ship, you can swim into the ship between the anchor and the rock through the seaweed. Swim up and to the platform above and through the hole on right side. Now swim through the seaweed hole on left and down. Turn around and swim under the beam then through the seaweed to the left. Click the  |cFFFFD700Hungering Orb|r that is on the right side in the water.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第11步：|r 这一步将把你送往|cFFFFD700艾萨拉之眼|r区域。前往|cFFFFFFFF79.52, 89.31|r。向下游找到一艘沉船，你可以从锚和岩石之间穿过海草游进船内。向上游到上方的平台，并从右侧的洞穿过。然后穿过左侧的海草洞向下游。掉头，从横梁下方游过，再穿过左侧的海草。点击水中右侧的|cFFFFD700饥渴宝珠|r。",
		-- TODO: tw = "",
	},
});
local STEP_THIS_STEP_WILL_SEND_YOU_TO_BROKEN_DESCRIPTION = createLocalizationString({
	readable = "Step 12: This step will send you to Broken Shore. Head to 37.17, 71.82. Click the Hunge...",
	constant = "STEP_THIS_STEP_WILL_SEND_YOU_TO_BROKEN_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFStep 12:|r This step will send you to |cFFFFD700Broken Shore|r. Head to |cFFFFFFFF37.17, 71.82|r. Click the |cFFFFD700Hungering Orb|r that is on the stone table near |cFFFFD700Drak'Thul|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第12步：|r 这一步将把你送往|cFFFFD700破碎海滩|r。前往|cFFFFFFFF37.17, 71.82|r。点击|cFFFFD700达克苏尔|r附近石桌上的|cFFFFD700饥渴宝珠|r",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, expansion(EXPANSION.LEGION, {
	header(HEADERS.NPC, 111573, {	-- Kosumoth the Hungering
		description = QUEST_TRACKING_ENABLED_IS_REQUIRED_TO_SEE_ALL_DESCRIPTION,
		displayID = 71850,
		timeline = { ADDED_7_0_3_LAUNCH },
		groups = {
			n(TREASURES, {
				n(102695, {	-- Drak'thul
					questID = 43715,	-- Step 1: Drak'thul
					coord = { 37.2, 71.8, BROKEN_SHORE },
					description = STEP_HEAD_TO_SPEAK_WITH_DRAKTHUL_AND_CHOOSE_DESCRIPTION,
				}),
				o(252412, {	-- Step 2: Mound of Dirt
					model = 658558,
					modelScale = .5,
					questID = 43729,
					coords = {
						{ 58.5, 54.0, BROKEN_SHORE },
						{ 57.4, 55.9, BROKEN_SHORE },
					},
					sourceQuest = 43715,	-- Step 1: Drak'thul
					description = STEP_HEAD_TO_THE_FELDUST_CAVERN_AT_WALK_DESCRIPTION,
				}),
				o(252557, {	-- Step 3: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43730,
					coord = { 37.9, 37.4, AZSUNA },
					sourceQuest = 43729,	-- Step 2: Mound of Dirt
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_DESCRIPTION,
				}),
				o(252558, {	-- Step 4: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43731,
					coord = { 32.9, 75.9, STORMHEIM },
					sourceQuest = 43730,	-- Step 3: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_STORMHEIM_DESCRIPTION,
				}),
				o(252559, {	-- Step 5: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43732,
					coord = { 41.5, 81.1, VALSHARAH },
					sourceQuest = 43731,	-- Step 4: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_VALSHARAH_DESCRIPTION,
				}),
				o(252560, {	-- Step 6: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43733,
					coord = { 29.2, 78.5, BROKEN_SHORE },
					sourceQuest = 43732,	-- Step 5: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_THE_DESCRIPTION,
				}),
				o(252561, {	-- Step 7: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43734,
					coord = { 59.3, 13.1, AZSUNA },
					sourceQuest = 43733,	-- Step 6: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_7BBB8_DESCRIPTION,
				}),
				o(252562, {	-- Step 8: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43735,
					coord = { 67.3, 14.7, BROKEN_ISLES },
					sourceQuest = 43734,	-- Step 7: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_THE_61ACF_DESCRIPTION,
				}),
				o(252563, {	-- Step 9: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43736,
					coord = { 55.8, 38.4, HIGHMOUNTAIN },
					sourceQuest = 43735,	-- Step 8: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_HIGHMOUNTAIN_DESCRIPTION,
				}),
				o(252564, {	-- Step 10: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43737,
					coord = { 54.0, 26.1, AZSUNA },
					sourceQuest = 43736,	-- Step 9: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_AZSUNA_BBE1B_DESCRIPTION,
				}),
				o(252565, {	-- Step 11: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43760,
					coord = { 79.5, 89.3, EYE_OF_AZSHARA },
					sourceQuest = 43737,	-- Step 10: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_EYE_DESCRIPTION,
				}),
				o(252434, {	-- Step 12: Hungering Orb
					model = 249664,
					modelScale = 2,
					questID = 43761,
					coord = { 37.1, 71.8, BROKEN_SHORE },
					sourceQuest = 43760,	-- Step 11: Hungering Orb
					description = STEP_THIS_STEP_WILL_SEND_YOU_TO_BROKEN_DESCRIPTION,
				}),
			}),
			n(RARES, {
				n(111573, {	-- Kosumoth the Hungering
					maps = { EYE_OF_AZSHARA },
					questID = 45479,
					groups = {
						q(43798, {	-- DANGER: Kosumoth the Hungering
							sourceQuest = 43761,	-- Step 12: Hungering Orb
							repeatable = true,
							groups = {
								i(140261),	-- Hungering Claw (PET!)
								i(138201),	-- Fathom Dweller (MOUNT!)
							},
						}),
					},
				}),
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	header(HEADERS.NPC, 111573, {	-- Kosumoth the Hungering
		timeline = { ADDED_7_0_3_LAUNCH },
		groups = {
			q(43725),	-- Flag 2 triggers on repeated dialogue from Drak'thul during Step 2.
			q(43727),	-- Flag 3 triggers on repeated dialogue from Drak'thul during Step 2.
			q(43728),	-- Flag 4 triggers on repeated dialogue from Drak'thul during Step 2.
			q(91076, { timeline = { ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END } }),	-- Obtain final orb within Legion Remix, unlocks Fathom Dweller at Infinite Bazaar
		},
	}),
}));
