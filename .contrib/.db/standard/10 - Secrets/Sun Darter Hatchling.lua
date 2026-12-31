-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local THIS_SECRET_REQUIRES_YOU_TO_HAVE_DEBUG_MODE_DESCRIPTION = createLocalizationString({
	readable = "***This secret requires you to have debug mode enabled to see the consumables/steps. To...",
	constant = "THIS_SECRET_REQUIRES_YOU_TO_HAVE_DEBUG_MODE_DESCRIPTION",
	export = true,
	text = {
		en = "***This secret requires you to have debug mode enabled to see the consumables/steps. To enable debug mode right click the ATT icon on the minimap, navigate to the general tab and check the \"|Cff15abffDebug Mode|r |cFFFFFFFF(Show Everything)|r\" box.*** \n\nIt also requires the battle pet Perky Pug from the Dungeons and Raids achievement Looking For Multitudes.\n\nEnjoy!\n\n!Note If coords are not plotting, you might need to make a standalone item, plot it, and then plot again from the main list.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "***这个秘密需要启用调试模式，才能看到消耗品/步骤。要启用调试模式，请右键点击小地图上的 ATT 图标，进入“常规”选项卡，然后勾选“|Cff15abff调试模式|r |cFFFFFFFF(显示全部)|r”复选框。*** \n\n它还需要地下城与团队副本成就“1Q24，来的密”奖励的战斗宠物溜溜。\n\n祝你游戏愉快！\n\n！注意：如果坐标没有标绘在地图上，你可能需要先创建一个独立物品，将其标绘，然后再从主列表标绘一次。",
		-- TODO: tw = "",
	},
});
local STEP_GATHER_THE_FOLLOWING_QUANTITY_OF_CONSUMABLES_DESCRIPTION = createLocalizationString({
	readable = "STEP 1: Gather the following quantity of consumables:",
	constant = "STEP_GATHER_THE_FOLLOWING_QUANTITY_OF_CONSUMABLES_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 1:|r Gather the following quantity of consumables:",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 1 步：|r 收集以下数量的消耗品：",
		-- TODO: tw = "",
	},
});
local QTY_OBTAINED_FROM_DARK_IRON_BREWER_IN_BRD_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Obtained from Dark Iron Brewer in BRD. Walk/fly to BRD, or use the Direbrew's Rem...",
	constant = "QTY_OBTAINED_FROM_DARK_IRON_BREWER_IN_BRD_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nObtained from Dark Iron Brewer in BRD.\n\nWalk/fly to BRD, or use the Direbrew's Remote obtained from Brewfest. Once inside the instance, take a left through the gate, and then right through another gate. Go through the door on the left, and click the Shadowforge Lock at the back of the room. Backtrack to the door, go up the ramp and take a left down the hallway. Continue down the hallway, until it opens up. Take the first right into \"The Manufactory\". Head right and through the door at the back of the room, over the bridge and into \"The Grim Guzzler\". Go up the stairs on the right and in the back of the room on the left is the Dark Iron Brewer. Talk to him until he passes out, and loot the Dire Brew that spawns.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n从黑石深渊的黑铁酿酒师处获得。\n\n步行或飞往黑石深渊，或使用从美酒节获得的烈酒遥控器。进入副本后，向左穿过大门，然后向右穿过另一扇大门。穿过左侧的门，点击房间后方的暗炉之锁。原路返回那扇门，沿斜坡向上，然后左转沿走廊前进。继续沿走廊前进，直到前方豁然开朗。在第一个路口右转进入“制造工坊”。向右前进，穿过房间后方的门，越过桥进入“黑铁酒吧”。沿右侧的楼梯上去，房间后方左侧就是黑铁酿酒师。一直和他交谈，直到他醉倒在地，然后拾取生成的黑铁烈酒。",
		-- TODO: tw = "",
	},
});
local QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Purchase on the AH or make your own (Alchemy).",
	constant = "QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nPurchase on the AH or make your own (Alchemy).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n在拍卖行购买，或自行制作（炼金术）。",
		-- TODO: tw = "",
	},
});
local QTY_PURCHASE_ON_THE_AH_MAKE_YOUR_OWN_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Purchase on the AH, make your own (pre Cata Tailors/Leatherworkers only), or head...",
	constant = "QTY_PURCHASE_ON_THE_AH_MAKE_YOUR_OWN_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nPurchase on the AH, make your own (pre Cata Tailors/Leatherworkers only), or head to Dire Maul North.\n\nOnce inside find Knot Thimblejack near Guard Slip'kik, and complete his quest for the suit.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n在拍卖行购买、自行制作（仅限大灾变之前的裁缝/制皮），或前往厄运之槌北区。\n\n进入后，在卫兵斯里基克附近找到诺特·希姆加克，完成他的任务以获得戈多克食人魔装。",
		-- TODO: tw = "",
	},
});
local QTY_PURCHASE_ON_THE_AH_OR_FROM_THE_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Purchase on the AH or from the vendors below:",
	constant = "QTY_PURCHASE_ON_THE_AH_OR_FROM_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nPurchase on the AH or from the vendors below:",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n在拍卖行购买，或从以下商人处购买：",
		-- TODO: tw = "",
	},
});
local BORALUS_DESCRIPTION = createLocalizationString({
	readable = "Boralus",
	constant = "BORALUS_DESCRIPTION",
	export = true,
	text = {
		en = "Boralus",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "伯拉勒斯",
		-- TODO: tw = "",
	},
});
local LEGION_DALARAN_OR_GARRISON_DESCRIPTION = createLocalizationString({
	readable = "Legion Dalaran or Garrison",
	constant = "LEGION_DALARAN_OR_GARRISON_DESCRIPTION",
	export = true,
	text = {
		en = "Legion Dalaran or Garrison",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "军团再临的达拉然或要塞",
		-- TODO: tw = "",
	},
});
local DAZARALOR_DESCRIPTION = createLocalizationString({
	readable = "Dazar'alor",
	constant = "DAZARALOR_DESCRIPTION",
	export = true,
	text = {
		en = "Dazar'alor",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "达萨罗",
		-- TODO: tw = "",
	},
});
local LIMITED_TIME_VENDOR_ON_TIMELESS_ISLE_DESCRIPTION = createLocalizationString({
	readable = "Limited time vendor on Timeless Isle",
	constant = "LIMITED_TIME_VENDOR_ON_TIMELESS_ISLE_DESCRIPTION",
	export = true,
	text = {
		en = "Limited time vendor on Timeless Isle",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "永恒岛上的限时商人",
		-- TODO: tw = "",
	},
});
local QTY_PURCHASE_FROM_SPRINKLE_NOGGENFOGGER_IN_TANARIS_DESCRIPTION = createLocalizationString({
	readable = "Qty:20 Purchase from Sprinkle Noggenfogger in Tanaris.",
	constant = "QTY_PURCHASE_FROM_SPRINKLE_NOGGENFOGGER_IN_TANARIS_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:20\n\nPurchase from Sprinkle Noggenfogger in Tanaris.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：20\n\n从塔纳利斯的斯普林克·诺格弗格处购买。",
		-- TODO: tw = "",
	},
});
local QTY_OBTAINED_FROM_THE_DUNGEONS_RAIDS_ACHIEVEMENT_LOOKING_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Obtained from the Dungeons & Raids achievement \"Looking for Multitudes\".",
	constant = "QTY_OBTAINED_FROM_THE_DUNGEONS_RAIDS_ACHIEVEMENT_LOOKING_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nObtained from the Dungeons & Raids achievement \"Looking for Multitudes\".",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n由地下城与团队副本成就“1Q24，来的密”奖励。",
		-- TODO: tw = "",
	},
});
local QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_E8A45_DESCRIPTION = createLocalizationString({
	readable = "Qty:20 Purchase on the AH or make your own (Alchemy).",
	constant = "QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_E8A45_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:20\n\nPurchase on the AH or make your own (Alchemy).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：20\n\n在拍卖行购买，或自行制作（炼金术）。",
		-- TODO: tw = "",
	},
});
local QTY_OBTAINED_FROM_KILLING_SCOTTY_IN_TOWNLONG_STEPPES_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Obtained from killing Scotty in Townlong Steppes. Scotty's behind the Mantid hous...",
	constant = "QTY_OBTAINED_FROM_KILLING_SCOTTY_IN_TOWNLONG_STEPPES_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nObtained from killing Scotty in Townlong Steppes.\n\nScotty's behind the Mantid house in the middle of the tree, so either walk around the left side of the house, or fly just above the house down into the crevice.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n击杀螳螂高原的斯科蒂获得。\n\n斯科蒂就在树中央那座螳螂妖房屋的后面，你可以绕到房屋左侧走过去，或者飞到房屋正上方，再向下落入石缝之中。",
		-- TODO: tw = "",
	},
});
local QTY_PURCHASE_ON_THE_AH_MAKE_YOUR_OWN_05AEA_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Purchase on the AH, make your own (Inscription), or buy in limited quantities fro...",
	constant = "QTY_PURCHASE_ON_THE_AH_MAKE_YOUR_OWN_05AEA_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nPurchase on the AH, make your own (Inscription), or buy in limited quantities from the vendors below:",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n在拍卖行购买、自行制作（铭文），或从以下商人处限量购买：",
		-- TODO: tw = "",
	},
});
local STORMWIND_DESCRIPTION = createLocalizationString({
	readable = "Stormwind",
	constant = "STORMWIND_DESCRIPTION",
	export = true,
	text = {
		en = "Stormwind",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "暴风城",
		-- TODO: tw = "",
	},
});
local ELWYNN_FOREST_DESCRIPTION = createLocalizationString({
	readable = "Elwynn Forest",
	constant = "ELWYNN_FOREST_DESCRIPTION",
	export = true,
	text = {
		en = "Elwynn Forest",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "艾尔文森林",
		-- TODO: tw = "",
	},
});
local GHOSTLANDS_DESCRIPTION = createLocalizationString({
	readable = "Ghostlands",
	constant = "GHOSTLANDS_DESCRIPTION",
	export = true,
	text = {
		en = "Ghostlands",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "幽魂之地",
		-- TODO: tw = "",
	},
});
local UNDERCITY_DESCRIPTION = createLocalizationString({
	readable = "Undercity",
	constant = "UNDERCITY_DESCRIPTION",
	export = true,
	text = {
		en = "Undercity",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "幽暗城",
		-- TODO: tw = "",
	},
});
local QTY_PURCHASE_ON_THE_AH_OR_FARM_WINTERFALL_DESCRIPTION = createLocalizationString({
	readable = "Qty:1 Purchase on the AH, or farm Winterfall furbolgs in Winterspring.",
	constant = "QTY_PURCHASE_ON_THE_AH_OR_FARM_WINTERFALL_DESCRIPTION",
	export = true,
	text = {
		en = "Qty:1\n\nPurchase on the AH, or farm Winterfall furbolgs in Winterspring.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "数量：1\n\n在拍卖行购买，或在冬泉谷刷冬刃熊怪。",
		-- TODO: tw = "",
	},
});
local STEP_ONCE_YOU_HAVE_GATHERED_ALL_OF_THE_DESCRIPTION = createLocalizationString({
	readable = "STEP 2: Once you have gathered all of the consumables go to Caverns of Consumption on t...",
	constant = "STEP_ONCE_YOU_HAVE_GATHERED_ALL_OF_THE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 2:|r Once you have gathered all of the consumables go to Caverns of Consumption on the North coast of Winterspring, and travel through the cavern to the fire barrier.\n\n***Before you continue, make sure you have 30-40 mins to finish the remaining steps***",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 2 步：|r 集齐所有消耗品后，前往冬泉谷北海岸的吞噬洞窟，穿过洞窟到达火焰屏障。\n\n***继续之前，请确保你有 30-40 分钟时间完成剩余步骤***",
		-- TODO: tw = "",
	},
});
local STEP_USE_THE_MAJOR_FIRE_PROTECTION_POTION_AND_DESCRIPTION = createLocalizationString({
	readable = "STEP 3: Use the Major Fire Protection Potion, and pass through the Fire Barrier.",
	constant = "STEP_USE_THE_MAJOR_FIRE_PROTECTION_POTION_AND_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 3:|r Use the Major Fire Protection Potion, and pass through the Fire Barrier.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 3 步：|r 使用特效火焰防护药水，穿过火焰屏障。",
		-- TODO: tw = "",
	},
});
local STEP_USE_THE_REST_OF_THE_MAJOR_POTIONS_DESCRIPTION = createLocalizationString({
	readable = "STEP 4: Use the rest of the Major Potions and pass through the Prismatic Barrier.",
	constant = "STEP_USE_THE_REST_OF_THE_MAJOR_POTIONS_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 4:|r Use the rest of the Major Potions and pass through the Prismatic Barrier.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 4 步：|r 使用其余五种特效防护药水，穿过棱光屏障。",
		-- TODO: tw = "",
	},
});
local STEP_USE_NOGGENFOGGER_ELIXIR_UNTIL_YOU_TURN_INTO_DESCRIPTION = createLocalizationString({
	readable = "STEP 5: Use Noggenfogger Elixir until you turn into a Skeleton, then walk past the Dili...",
	constant = "STEP_USE_NOGGENFOGGER_ELIXIR_UNTIL_YOU_TURN_INTO_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 5:|r Use Noggenfogger Elixir until you turn into a Skeleton, then walk past the Diligent Watcher.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 5 步：|r 使用诺格弗格药剂，直到你变成骷髅，然后从尽职的看守者身边走过。",
		-- TODO: tw = "",
	},
});
local STEP_ON_THE_RIGHT_WILL_BE_A_WALL_DESCRIPTION = createLocalizationString({
	readable = "STEP 6: On the right will be a Wall of Vines. Use Scotty's Lucky Coin, pass through the...",
	constant = "STEP_ON_THE_RIGHT_WILL_BE_A_WALL_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 6:|r On the right will be a Wall of Vines. Use Scotty's Lucky Coin, pass through the vines, and loot a Water Stone from the water.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 6 步：|r 右侧会有一面藤蔓之墙。使用史考特的幸运币，穿过藤蔓，从水中拾取一块水之石。",
		-- TODO: tw = "",
	},
});
local STEP_USE_THE_WATER_STONE_BACKTRACK_TO_THE_DESCRIPTION = createLocalizationString({
	readable = "STEP 7: Use the Water Stone, backtrack to the Blue Barrier and walk through ever so sli...",
	constant = "STEP_USE_THE_WATER_STONE_BACKTRACK_TO_THE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 7:|r Use the Water Stone, backtrack to the Blue Barrier and walk through ever so slightly.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 7 步：|r 使用水之石，原路返回蓝色屏障处，稍微往前走一点穿过去。",
		-- TODO: tw = "",
	},
});
local STEP_USE_THE_DIRE_BREW_AND_WALK_PAST_DESCRIPTION = createLocalizationString({
	readable = "STEP 8: Use the Dire Brew and walk past the Stone Watcher.",
	constant = "STEP_USE_THE_DIRE_BREW_AND_WALK_PAST_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 8:|r Use the Dire Brew and walk past the Stone Watcher.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 8 步：|r 使用黑铁烈酒，从石制看守者身边走过。",
		-- TODO: tw = "",
	},
});
local STEP_GO_UP_THE_RAMP_ON_THE_RIGHT_DESCRIPTION = createLocalizationString({
	readable = "STEP 9: Go up the ramp on the right to the Purple Transparent Barrier. Use Ethereal Oil...",
	constant = "STEP_GO_UP_THE_RAMP_ON_THE_RIGHT_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 9:|r Go up the ramp on the right to the Purple Transparent Barrier. Use Ethereal Oil and walk through the barrier to the Strange Stone in the back.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 9 步：|r 沿右侧的斜坡向上，来到紫色透明屏障前。使用轻灵之油，穿过屏障走到后方的奇异之石处。",
		-- TODO: tw = "",
	},
});
local STEP_AT_THE_STRANGE_STONE_USE_THE_GORDOK_DESCRIPTION = createLocalizationString({
	readable = "STEP 10: At the Strange Stone, use the Gordok Ogre Suit & Wintefall Firewater. Select t...",
	constant = "STEP_AT_THE_STRANGE_STONE_USE_THE_GORDOK_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 10:|r At the Strange Stone, use the Gordok Ogre Suit & Wintefall Firewater. Select the Strange Stones dialogue \"Stick arm in stone\" and receive Sign of the Second debuff.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 10 步：|r 在奇异之石处，使用戈多克食人魔装和冬泉火酒。选择奇异之石的对话选项“把手臂伸进石头”，获得第二印记减益效果。",
		-- TODO: tw = "",
	},
});
local STEP_BACKTRACK_TO_THE_GATE_AND_USE_THE_DESCRIPTION = createLocalizationString({
	readable = "STEP 11: Backtrack to the gate and use the Pygmy Oil until you turn into a Pygmy. Walk...",
	constant = "STEP_BACKTRACK_TO_THE_GATE_AND_USE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 11:|r Backtrack to the gate and use the Pygmy Oil until you turn into a Pygmy. Walk through the gate to the Wisdom Cube.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 11 步：|r 原路返回大门，使用亚口鱼油直到你变成俾格米人。穿过大门前往智慧立方。",
		-- TODO: tw = "",
	},
});
local STEP_AT_THE_WISDOM_CUBE_SUMMON_PERKY_PUG_DESCRIPTION = createLocalizationString({
	readable = "STEP 12: At the Wisdom Cube summon Perky Pug and use the Little Princess Costume on it....",
	constant = "STEP_AT_THE_WISDOM_CUBE_SUMMON_PERKY_PUG_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 12:|r At the Wisdom Cube summon Perky Pug and use the Little Princess Costume on it. Select the Wisdom Cubes dialogue \"<Place arm beneath cube.>\" and receive Sign of the First debuff.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 12 步：|r 在智慧立方处召唤溜溜，并对它使用“小公主”帽。选择智慧立方的对话选项“<将手臂放到立方体下方。>”，获得第一印记减益效果。",
		-- TODO: tw = "",
	},
});
local STEP_13A_BACKTRACK_DOWN_THE_RAMP_TO_THE_DESCRIPTION = createLocalizationString({
	readable = "STEP 13a: Backtrack down the ramp to the now opened gate. DO NOT JUMP OFF. Enter the ro...",
	constant = "STEP_13A_BACKTRACK_DOWN_THE_RAMP_TO_THE_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 13a:|r Backtrack down the ramp to the now opened gate. DO NOT JUMP OFF. Enter the room and on a pillar on the right will be a Tarnished Plaque. Click on it.\n\nThe Tarnished Plaque reads:\n\n\"The greatest of achievments begins\nwith the smallest leap of the mind.\"\n\n|cFFFFFFFFSTEP 13b:|r After reading the Tarnished Plaque, click off at least one buff and use the Scroll of Intellect.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 13a 步：|r 沿斜坡原路返回，来到如今已经打开的大门处。切勿跳下去。进入房间，右侧的一根柱子上会有一块暗淡的铭牌。点击它。\n\n暗淡的铭牌上写着：\n\n“最伟大的成就，\n始于心灵最微小的一跃。”\n\n|cFFFFFFFF第 13b 步：|r 读完暗淡的铭牌后，右键点击取消至少一个增益效果，然后使用智力卷轴。",
		-- TODO: tw = "",
	},
});
local STEP_DO_NOT_JUMP_IN_WATER_WALK_TO_DESCRIPTION = createLocalizationString({
	readable = "STEP 14: DO NOT JUMP IN WATER. Walk to the edge of water on the right, behind the plaqu...",
	constant = "STEP_DO_NOT_JUMP_IN_WATER_WALK_TO_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFFFFFFFSTEP 14:|r DO NOT JUMP IN WATER. Walk to the edge of water on the right, behind the plaque, where the cavern slopes down into the water. Walk across the water and loot the egg.\n\nCongrats on your new pet!!! \n\n!Don't forget to turn off debug mode now that you are done.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFFFFFFF第 14 步：|r 切勿跳入水中。走到铭牌后方右侧的水边，那里洞窟向下倾斜没入水中。从水面上走过去，拾取蛋。\n\n恭喜你获得新宠物！！！ \n\n！别忘了，大功告成后关闭调试模式。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, {
	header(HEADERS.Spell, 231215, {	-- Sun Darter Hatchling
		displayID = 74529,
		description = THIS_SECRET_REQUIRES_YOU_TO_HAVE_DEBUG_MODE_DESCRIPTION,
		timeline = { ADDED_7_2_0 },
		groups = {
			o(9999908, {	-- Step 1: Gather Consumables.
				description = STEP_GATHER_THE_FOLLOWING_QUANTITY_OF_CONSUMABLES_DESCRIPTION,
				groups = {
					i(38320, {	-- Dire Brew
						description = QTY_OBTAINED_FROM_DARK_IRON_BREWER_IN_BRD_DESCRIPTION,
						groups = {
							n(144128, {	-- Dark Iron Brewer
								coords = {
									{ 21.0, 38.3, BURNING_STEPPES },	-- Blackrock Mountain
									{ 55.0, 84.5, BLACKROCK_MOUNTAIN_LEVEL3 },	-- Entrance by MC
									{ 39.0, 18.3, BLACKROCK_MOUNTAIN_LEVEL3 },	-- BRD Entrance
									{ 49.8, 60.9, BLACKROCK_DEPTHS_LEVEL2 },	-- Inside Instance
									{ 49.8, 31.6, BLACKROCK_DEPTHS },	-- Inside Instance
								},
							}),
						},
					}),
					i(44958, {	-- Ethereal Oil
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION,
					}),
					i(18258, {	-- Gordok Ogre Suit
						description = QTY_PURCHASE_ON_THE_AH_MAKE_YOUR_OWN_DESCRIPTION,
					}),
					i(103789, {	-- "Little Princess" Costume
						description = QTY_PURCHASE_ON_THE_AH_OR_FROM_THE_DESCRIPTION,
						groups = {
							n(142065, {	-- Dana Pull
								description = BORALUS_DESCRIPTION,
								coord = { 50.8, 46.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
							n(98725, {	-- Lio the Lioness <Battle Pet Master>
								description = LEGION_DALARAN_OR_GARRISON_DESCRIPTION,
								coords = {
									{ 59.2, 39.6, LEGION_DALARAN },
									{ 29.2, 40.4, LUNARFALL },
								},
								races = ALLIANCE_ONLY,
							}),
							n(141614, {	-- Koari <Pet Supplies>
								description = DAZARALOR_DESCRIPTION,
								coord = { 34.8, 13.1, DAZARALOR },
								races = HORDE_ONLY,
							}),
							n(115287, {	-- Serr'ah <Battle Pet Master>
								description = LEGION_DALARAN_OR_GARRISON_DESCRIPTION,
								coords = {
									{ 58.6, 38.0, LEGION_DALARAN },
									{ 32.6, 42.8, FROSTWALL },
								},
								races = HORDE_ONLY,
							}),
							n(73293, {	-- Whizzig <Merchant of Time>
								description = LIMITED_TIME_VENDOR_ON_TIMELESS_ISLE_DESCRIPTION,
								coords = {
									{ 41.6, 47.2, TIMELESS_ISLE },
									{ 35.0, 52.8, TIMELESS_ISLE },
									{ 42.8, 59.4, TIMELESS_ISLE },
									{ 40.0, 63.0, TIMELESS_ISLE },
								},
							}),
						},
					}),
					i(22845, {	-- Major Arcane Protection Potion
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION,
					}),
					i(22841, {	-- Major Fire Protection Potion
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION,
					}),
					i(22842, {	-- Major Frost Protection Potion
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION,
					}),
					i(22847, {	-- Major Holy Protection Potion
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION,
					}),
					i(22844, {	-- Major Nature Protection Potion
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION,
					}),
					i(22846, {	-- Major Shadow Protection Potion
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_DESCRIPTION,
					}),
					i(8529, {	-- Noggenfogger Elixir
						description = QTY_PURCHASE_FROM_SPRINKLE_NOGGENFOGGER_IN_TANARIS_DESCRIPTION,
						groups = {
							n(98844, {	-- Sprinkle Noggenfogger
								coord = { 51.2, 29.8, TANARIS },
							}),
						},
					}),
					n(37865, {	-- Perky Pug
						description = QTY_OBTAINED_FROM_THE_DUNGEONS_RAIDS_ACHIEVEMENT_LOOKING_DESCRIPTION,
					}),
					i(40195, {	-- Pygmy Oil
						description = QTY_PURCHASE_ON_THE_AH_OR_MAKE_YOUR_E8A45_DESCRIPTION,
					}),
					i(89373, {	-- Scotty's Lucky Coin
						description = QTY_OBTAINED_FROM_KILLING_SCOTTY_IN_TOWNLONG_STEPPES_DESCRIPTION,
						groups = {
							n(66162, {	-- Scotty
								coord = { 21.6, 46.5, TOWNLONG_STEPPES },
							}),
						},
					}),
					i(955, {	-- Scroll of Intellect
						description = QTY_PURCHASE_ON_THE_AH_MAKE_YOUR_OWN_05AEA_DESCRIPTION,
						groups = {
							n(1316, {	-- Adair Gilroy <Librarian>
								description = STORMWIND_DESCRIPTION,
								coord = { 51.8, 74.8, STORMWIND_CITY },
								races = ALLIANCE_ONLY,
							}),
							n(958, {	-- Dawn Brightstar <Arcane Goods>
								description = ELWYNN_FOREST_DESCRIPTION,
								coord = { 64.8, 69.2, ELWYNN_FOREST },
								races = ALLIANCE_ONLY,
							}),
							n(16224, {	-- Rathis Tomber <Trade Supplies>
								description = GHOSTLANDS_DESCRIPTION,
								coord = { 47.2, 28.6, GHOSTLANDS },
								races = HORDE_ONLY,
							}),
							n(4581, {	-- Rathis Tomber <Trade Supplies>
								description = UNDERCITY_DESCRIPTION,
								coord = { 77.6, 38.6, UNDERCITY },
								races = HORDE_ONLY,
							}),
						},
					}),
					i(12820, {	-- Winterfall Firewater
						description = QTY_PURCHASE_ON_THE_AH_OR_FARM_WINTERFALL_DESCRIPTION,
					}),
				},
			}),
			o(9999909, {	-- Step 2: Cavern of Consumption
				description = STEP_ONCE_YOU_HAVE_GATHERED_ALL_OF_THE_DESCRIPTION,
				coords = {
					{ 57.2, 14.0, KALIMDOR },	-- Cave Entrance
				},
			}),
			o(9999910, {	-- Step 3: Fire Barrier
				description = STEP_USE_THE_MAJOR_FIRE_PROTECTION_POTION_AND_DESCRIPTION,
			}),
			o(9999911, {	-- Step 4: Prismatic Barrier
				description = STEP_USE_THE_REST_OF_THE_MAJOR_POTIONS_DESCRIPTION,
			}),
			o(9999912, {	-- Step 5: Diligent Watcher
				description = STEP_USE_NOGGENFOGGER_ELIXIR_UNTIL_YOU_TURN_INTO_DESCRIPTION,
				cost = {
					{ "i", 8529, 1 },	-- Noggenfogger Elixir
				},
			}),
			o(9999913, {	-- Step 6: Vine Barrier
				description = STEP_ON_THE_RIGHT_WILL_BE_A_WALL_DESCRIPTION,
				cost = {
					{ "i", 89373, 1 },	-- Scotty's Lucky Coin
				},
				groups = {
					o(272434, {	-- Water Stone
						coord = { 47.9, 1.5, WINTERSPRING },
						groups = { i(147455) },	-- Water Stone
					}),
				},
			}),
			o(9999914, {	-- Step 7: Water Barrier
				description = STEP_USE_THE_WATER_STONE_BACKTRACK_TO_THE_DESCRIPTION,
				cost = {
					{ "i", 147455, 1 },	-- Water Stone
				},
			}),
			o(9999915, {	-- Step 8: Stone Watcher
				description = STEP_USE_THE_DIRE_BREW_AND_WALK_PAST_DESCRIPTION,
			}),
			o(9999916, {	-- Step 9: Ethereal Barrier
				description = STEP_GO_UP_THE_RAMP_ON_THE_RIGHT_DESCRIPTION,
			}),
			o(9999917, {	-- Step 10: Strange Stone
				description = STEP_AT_THE_STRANGE_STONE_USE_THE_GORDOK_DESCRIPTION,	-- n(54213)	-- Strange Stone
			}),
			o(9999918, {	-- Step 11: Metal Gate
				description = STEP_BACKTRACK_TO_THE_GATE_AND_USE_THE_DESCRIPTION,
			}),
			o(9999919, {	-- Step 12: Wisdom Cube
				description = STEP_AT_THE_WISDOM_CUBE_SUMMON_PERKY_PUG_DESCRIPTION,	-- n(53730)	-- Wisdom Cube
			}),
			o(9999920, {	-- Step 13: Tarnished Plaque
				description = STEP_13A_BACKTRACK_DOWN_THE_RAMP_TO_THE_DESCRIPTION,
			}),
			o(272487, {	-- Step 14: Oddly-Colored Egg
				coord = { 50.9, 2.3, WINTERSPRING },
				modelScale = 2,
				questID = 48022,
				isWeekly = true,
				description = STEP_DO_NOT_JUMP_IN_WATER_WALK_TO_DESCRIPTION,
				groups = { i(142223) },	-- Sun Darter Hatchling (PET!)
			}),
		},
	}),
});
