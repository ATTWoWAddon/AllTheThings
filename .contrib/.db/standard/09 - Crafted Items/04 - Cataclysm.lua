---------------------------------------------
--    C R A F T A B L E S   M O D U L E    --
---------------------------------------------
-- Bloodied Crafted Gear was added with Cataclysm and then removed from the game after Firelands was released.
-- In Classic, these items were not removed from the game at all.

-- Descriptions used by this file.
local TREASURES_FROM_CATACLYSM_DUNGEONS_HAVE_BEEN_NERFED_STILL_DESCRIPTION = createLocalizationString({
	readable = "Treasures from Cataclysm dungeons have been nerfed. Still viable farming mobs in raids...",
	constant = "TREASURES_FROM_CATACLYSM_DUNGEONS_HAVE_BEEN_NERFED_STILL_DESCRIPTION",
	export = true,
	text = {
		en = "Treasures from Cataclysm dungeons have been nerfed. Still viable farming mobs in raids and the open world.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "大灾变地下城的宝物已被削弱。在团队副本和野外刷怪仍然可行。",
		-- TODO: tw = "",
	},
});
local CRAFTED_THROUGH_TRANSMUTATION_DESCRIPTION = createLocalizationString({
	readable = "Crafted through Transmutation.",
	constant = "CRAFTED_THROUGH_TRANSMUTATION_DESCRIPTION",
	export = true,
	text = {
		en = "Crafted through Transmutation.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过转化制作。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GEA_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting uncommon (green) quality Cataclysm gear.",
	constant = "OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GEA_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting uncommon (green) quality Cataclysm gear.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解大灾变的优秀（绿色）品质装备获得。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GAR_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting uncommon (green) quality Cataclysm garments, amulets, rings...",
	constant = "OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GAR_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting uncommon (green) quality Cataclysm garments, amulets, rings, shields and off-hand frills within the ilvl bracket 272-312.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解物品等级范围272-312内的大灾变优秀（绿色）品质护甲、项链、戒指、盾牌和副手物品获得。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_WEA_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting uncommon (green) quality Cataclysm weapons within the ilvl...",
	constant = "OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_WEA_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting uncommon (green) quality Cataclysm weapons within the ilvl bracket 306-318, except shields and off-hand frills.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解物品等级范围306-318内的大灾变优秀（绿色）品质武器获得，盾牌和副手物品除外。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLY_D8B13_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting uncommon (green) quality Cataclysm weapons within the ilvl...",
	constant = "OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLY_D8B13_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting uncommon (green) quality Cataclysm weapons within the ilvl bracket 272-305, except shields and off-hand frills.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解物品等级范围272-305内的大灾变优秀（绿色）品质武器获得，盾牌和副手物品除外。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_RARE_BLUE_QUALITY_CATACLYSM_GEAR_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting rare (blue) quality Cataclysm gear.",
	constant = "OBTAINED_FROM_DISENCHANTING_RARE_BLUE_QUALITY_CATACLYSM_GEAR_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting rare (blue) quality Cataclysm gear.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解大灾变的精良（蓝色）品质装备获得。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_ALL_RARE_BLUE_QUALITY_CATACLYSM_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting all rare (blue) quality Cataclysm gear within the ilvl brac...",
	constant = "OBTAINED_FROM_DISENCHANTING_ALL_RARE_BLUE_QUALITY_CATACLYSM_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting all rare (blue) quality Cataclysm gear within the ilvl bracket 318-346.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解物品等级范围318-346内的所有大灾变精良（蓝色）品质装备获得。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_ALL_EPIC_PURPLE_QUALITY_CATACLYSM_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting all epic (purple) quality Cataclysm gear.",
	constant = "OBTAINED_FROM_DISENCHANTING_ALL_EPIC_PURPLE_QUALITY_CATACLYSM_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting all epic (purple) quality Cataclysm gear.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解所有大灾变史诗（紫色）品质装备获得。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_ALL_EPIC_PURPLE_QUALITY_CATACL_0FEA9_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting all epic (purple) quality Cataclysm gear within the ilvl br...",
	constant = "OBTAINED_FROM_DISENCHANTING_ALL_EPIC_PURPLE_QUALITY_CATACL_0FEA9_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting all epic (purple) quality Cataclysm gear within the ilvl bracket 353-410.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解物品等级范围353-410内的所有大灾变史诗（紫色）品质装备获得。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_DISENCHANTING_ALL_RARE_BLUE_QUALITY_CATACLYS_25987_DESCRIPTION = createLocalizationString({
	readable = "Obtained from disenchanting all rare (blue) quality Cataclysm gear within the ilvl brac...",
	constant = "OBTAINED_FROM_DISENCHANTING_ALL_RARE_BLUE_QUALITY_CATACLYS_25987_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from disenchanting all rare (blue) quality Cataclysm gear within the ilvl bracket 288-316.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "通过附魔分解物品等级范围288-316内的所有大灾变精良（蓝色）品质装备获得。",
		-- TODO: tw = "",
	},
});
local SCHOOLS_CAN_ALSO_SPAWN_IN_THE_CAVERN_BENEATH_DESCRIPTION = createLocalizationString({
	readable = "Schools can also spawn in the cavern beneath Upper Silvermarsh, with entrance from Lowe...",
	constant = "SCHOOLS_CAN_ALSO_SPAWN_IN_THE_CAVERN_BENEATH_DESCRIPTION",
	export = true,
	text = {
		en = "Schools can also spawn in the cavern beneath Upper Silvermarsh, with entrance from Lower Silvermarsh.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "鱼群也可能刷新在上银沼下方的洞穴中，入口位于下银沼。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_ON_THE_SEASIDE_THOUGH_MIGHT_DESCRIPTION = createLocalizationString({
	readable = "Can be caught on the seaside, though might be more uncommon than other saltwater fish.",
	constant = "CAN_BE_CAUGHT_ON_THE_SEASIDE_THOUGH_MIGHT_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught on the seaside, though might be more uncommon than other saltwater fish.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在海边钓到，但可能比其他海水鱼更少见。",
		-- TODO: tw = "",
	},
});
local SCHOOLS_CAN_BE_FOUND_IN_INLAND_WATERWAYS_DESCRIPTION = createLocalizationString({
	readable = "Schools can be found in inland waterways.",
	constant = "SCHOOLS_CAN_BE_FOUND_IN_INLAND_WATERWAYS_DESCRIPTION",
	export = true,
	text = {
		en = "Schools can be found in inland waterways.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "鱼群出现在内陆水道。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_ON_THE_SEASIDE_DESCRIPTION = createLocalizationString({
	readable = "Can be caught on the seaside.",
	constant = "CAN_BE_CAUGHT_ON_THE_SEASIDE_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught on the seaside.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在海边钓到。",
		-- TODO: tw = "",
	},
});
local CAN_BE_CAUGHT_IN_INLAND_WATERWAYS_DESCRIPTION = createLocalizationString({
	readable = "Can be caught in inland waterways.",
	constant = "CAN_BE_CAUGHT_IN_INLAND_WATERWAYS_DESCRIPTION",
	export = true,
	text = {
		en = "Can be caught in inland waterways.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在内陆水道钓到。",
		-- TODO: tw = "",
	},
});
local PLEASE_LET_US_IN_THE_ATT_DISCORD_KNOW_DESCRIPTION = createLocalizationString({
	readable = "Please let us in the ATT-discord know if this school appears in any iterations of the g...",
	constant = "PLEASE_LET_US_IN_THE_ATT_DISCORD_KNOW_DESCRIPTION",
	export = true,
	text = {
		en = "Please let us in the ATT-discord know if this school appears in any iterations of the game.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果这种鱼群出现在游戏的任何版本中，请告知我们 ATT 的 Discord 频道。",
		-- TODO: tw = "",
	},
});
local USING_THIS_ITEM_WILL_PROVIDE_YOU_WITH_A_DESCRIPTION = createLocalizationString({
	readable = "Using this item will provide you with a temporary 1-hour buff. This buff is random, and...",
	constant = "USING_THIS_ITEM_WILL_PROVIDE_YOU_WITH_A_DESCRIPTION",
	export = true,
	text = {
		en = "Using this item will provide you with a temporary 1-hour buff. This buff is random, and only applies if you are below level 85.\n\nLearning by Example - Quest experience increased by 10%.\nThe Great Hunt - Damage against beasts increased by 15%\nTerrain Expert - Movement speed increased by %15. This does not stack with other movement speed increasing effects.\nLiving Forever - Chance to heal yourself when dealing damage to an enemy.\nDeadly Drive - Damage against humanoids increased by 15%.\nDragonsbane - Damage against Dragonkin increased by 15%.\nMechanical Aptitude - Damage against Mechanicals increased by 15%.\nKneecapper - Damage against Giants increased by 15%.\nFire and Water - Damage against Elementals increased by 15%.\n28 Chapters Later - Damage against Undead increased by 15%.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用此物品会为你提供一个临时的1小时增益。该增益是随机的，且仅在你低于85级时生效。\n\n榜样学习 - 任务经验提高10%。\n大狩猎 - 对野兽的伤害提高15%\n地形专家 - 移动速度提高%15。该效果不与其它提高移动速度的效果叠加。\n永生 - 对敌人造成伤害时有几率治疗自己。\n致命驱策 - 对人型生物的伤害提高15%。\n屠龙者 - 对龙类的伤害提高15%。\n机械天赋 - 对机械的伤害提高15%。\n碎膝者 - 对巨人的伤害提高15%。\n水火 - 对元素生物的伤害提高15%。\n28章之后 - 对亡灵的伤害提高15%。",
		-- TODO: tw = "",
	},
});
local KEEP_THIS_SOMEWHERE_UNTIL_THE_APPEARANCE_CAN_BE_DESCRIPTION = createLocalizationString({
	readable = "Keep this somewhere until the appearance can be learned in Shadowlands.",
	constant = "KEEP_THIS_SOMEWHERE_UNTIL_THE_APPEARANCE_CAN_BE_DESCRIPTION",
	export = true,
	text = {
		en = "Keep this somewhere until the appearance can be learned in Shadowlands.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将此物妥善保留，直到该外观可以在暗影国度中学习。",
		-- TODO: tw = "",
	},
});
local SET_THE_OVEN_TO_CATACLYSMIC_RECIPE_DESCRIPTION = createLocalizationString({
	readable = "This recipe is rewarded from the Guild Cooking achievement 'Set the Oven to Cataclysmic'.",
	constant = "SET_THE_OVEN_TO_CATACLYSMIC_RECIPE_DESCRIPTION",
	export = true,
	text = {
		en = "This recipe is rewarded from the Guild Cooking achievement 'Set the Oven to Cataclysmic'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该配方由公会烹饪成就“把烤箱调到灾难级”奖励。",
		-- TODO: tw = "",
	},
});
local THATS_A_LOT_OF_BAIT_RECIPE_DESCRIPTION = createLocalizationString({
	readable = "This recipe is rewarded from the Guild Fishing achievement 'That's a Lot of Bait'.",
	constant = "THATS_A_LOT_OF_BAIT_RECIPE_DESCRIPTION",
	export = true,
	text = {
		en = "This recipe is rewarded from the Guild Fishing achievement 'That's a Lot of Bait'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该配方由公会钓鱼成就“这么多鱼饵”奖励。",
		-- TODO: tw = "",
	},
});

local function bloodied(t)
	-- #if ANYCLASSIC
	t.timeline = { ADDED_4_0_3_LAUNCH };
	-- #else
	t.timeline = { ADDED_4_0_3_LAUNCH, REMOVED_4_2_0 };
	-- #endif
	return t;
end

-- Bloodthirsty Crafted Gear was added with Firelands and then removed from the game after Dragon Soul was released.
-- In Classic, these items were not removed from the game at all.
local function bloodthirsty(t)
	-- #if ANYCLASSIC
	t.timeline = { ADDED_4_2_0 };
	-- #else
	t.timeline = { ADDED_4_2_0, REMOVED_4_3_0 };
	-- #endif
	return applyclassicphase(CATA_PHASE_RAGE_OF_THE_FIRELANDS, t);
end

local function moltenfront(t)
	t.timeline = { ADDED_4_2_0 };
	return applyclassicphase(CATA_PHASE_MOLTEN_FRONT, t);
end
local function firelands(t)
	t.timeline = { ADDED_4_2_0 };
	return applyclassicphase(CATA_PHASE_RAGE_OF_THE_FIRELANDS, t);
end
local function dragonsoul(t)
	t.timeline = { ADDED_4_3_0 };
	return applyclassicphase(CATA_PHASE_HOUR_OF_TWILIGHT, t);
end

root(ROOTS.Craftables, expansion(EXPANSION.CATA, applyclassicphase(CATA_PHASE_ONE, timelineSelf({ timeline = { ADDED_4_0_3_LAUNCH } }, {
	i(180055, {timeline = {ADDED_9_0_1}}),	-- Relic of the Past I
	i(180057, {timeline = {ADDED_9_0_1}}),	-- Relic of the Past II
	i(180058, {timeline = {ADDED_9_0_1}}),	-- Relic of the Past III
	i(180059, {timeline = {ADDED_9_0_1}}),	-- Relic of the Past IV
	i(180060, {timeline = {ADDED_9_0_1}}),	-- Relic of the Past V
	n(DECOR, {
		timeline = { ADDED_11_2_7 },
		groups = {
			o_repeated({	-- Ashwood Lumber
				maps = {
					MOUNT_HYJAL,
					RUINS_OF_GILNEAS,
					TWILIGHT_HIGHLANDS,
					ULDUM,
				},
				groups = {
					-- Objects
					o(578160),	-- [Mount Hyjal]
					o(573547),	-- [Ruins of Gilneas]
					o(574611),	-- [Twilight Highlands]
					o(586651),	-- [Uldum]
					-- Drops
					i(251764),	-- Ashwood Lumber
				},
			}),
		},
	}),
	prof(ALCHEMY, {
		filter(CONSUMABLES, {
			i(65460),	-- Big Cauldron of Battle
			i(62288),	-- Cauldron of Battle
			i(58142),	-- Deathblood Venom
			i(67415),	-- Draught of War
			i(58090),	-- Earthen Potion
			i(58093),	-- Elixir of Deep Earth
			i(58094),	-- Elixir of Impossible Accuracy
			i(58144),	-- Elixir of Mighty Speed
			i(58092),	-- Elixir of the Cobra
			i(58148),	-- Elixir of the Master
			i(58089),	-- Elixir of the Naga
			i(58149, {timeline = {REMOVED_5_0_4}}),	-- Flask of Enhancement
			i(67438),	-- Flask of Flowing Water
			i(58085),	-- Flask of Steelskin
			i(58086),	-- Flask of the Draconic Mind
			i(58087),	-- Flask of the Winds
			i(58088),	-- Flask of Titanic Strength
			i(58084),	-- Ghost Elixir
			i(58146),	-- Golemblood Potion
			i(57193),	-- Mighty Rejuvenation Potion
			i(57099),	-- Mysterious Potion
			i(57191),	-- Mythical Healing Potion
			i(57192),	-- Mythical Mana Potion
			i(57194),	-- Potion of Concentration
			i(58487),	-- Potion of Deepholm
			i(58489),	-- Potion of Illusion
			i(58145),	-- Potion of the Tol'vir
			i(58488, {	-- Potion of Treasure Finding
				-- #if AFTER 6.0.3
				description = TREASURES_FROM_CATACLYSM_DUNGEONS_HAVE_BEEN_NERFED_STILL_DESCRIPTION,
				-- #endif
				groups = { i(67539) },	-- Tiny Treasure Chest
			}),
			i(58143),	-- Prismatic Elixir
			i(58091),	-- Volcanic Potion
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(245517),	-- Gilnean Cauldron (DECOR!)
			i(257694),	-- Gilnean Green Potion (DECOR!)
		})),
		filter(MOUNTS, {
			ach(5749, {	-- Vial of the Sands
				provider = { "i", 65891 },	-- Vial of the Sands
			}),
			i(65891),	-- Sandstone Drake (MOUNT!)
		}),
		filter(REAGENTS, {
			i(56850),	-- Deepstone Oil
			i(51950),	-- Pyrium Bar
			i(52303),	-- Shadowspirit Diamond
			i(58480, {	-- Truegold
				description = CRAFTED_THROUGH_TRANSMUTATION_DESCRIPTION,
			}),
		}),
		filter(REAGENTS, sharedData({
			sharedDescription = "This reagent is most reliably obtained through Transmutation.",
		}, {
			i(52195),	-- Amberjewel
			i(52194),	-- Demonseye
			i(52192),	-- Dream Emerald
			i(52193),	-- Ember Topaz
			i(52190),	-- Inferno Ruby
			i(52191),	-- Ocean Sapphire
		})),
		filter(TRINKET_F, {
			i(58483),	-- Lifebound Alchemist Stone
			i(68776, {timeline = {ADDED_4_0_6}}),	-- Quicksilver Alchemist Stone
			i(68777, {timeline = {ADDED_4_0_6}}),	-- Vibrant Alchemist Stone
			i(68775, {timeline = {ADDED_4_0_6}}),	-- Volatile Alchemist Stone
		}),
	}),
	prof(ARCHAEOLOGY, {
		i(64397),	-- Tol'vir Hieroglyphic
		header(HEADERS.Currency, ARCH_CURRENCY_TOLVIR, {
			provider = { "o", 207190 },	-- Tol'vir Archaeology Find
			maps = { ULDUM },
			groups = {
				i(64657, {	-- Canopic Jar
					i(67538),	-- Recipe: Vial of the Sands (RECIPE!)
				}),
				i(64652, {cost={{"c",ARCH_CURRENCY_TOLVIR,45}}}),	-- Castle of Sand
				i(64653, {cost={{"c",ARCH_CURRENCY_TOLVIR,45}}}),	-- Cat Statue with Emerald Eyes
				i(60847, {cost={{"c",ARCH_CURRENCY_TOLVIR,150}}}),	-- Crawling Claw (PET!)
				applyclassicphase(MOP_PHASE_ESCALATION, i(97986, {	-- Digmaster's Earthblade (QI!)
					timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH },
					-- Wouter NOTE: in MoP Classic, this started dropping in Phase 2 (Landfall) already
					-- #if BEFORE 5.5.3
					description = [[~L.THIS_IS_NOT_SUPPOSED_TO_BE_IN_THE_DESCRIPTION]],
					-- #endif
				})),
				i(64656, {cost={{"c",ARCH_CURRENCY_TOLVIR,45}}}),	-- Engraved Scimitar Hilt
				i(64881, {cost={{"c",ARCH_CURRENCY_TOLVIR,150}}}),	-- Pendant of the Scarab Storm (TOY!)
				i(64904, {cost={{"c",ARCH_CURRENCY_TOLVIR,150}}}),	-- Ring of the Boy Emperor
				i(64885, {cost={{"c",ARCH_CURRENCY_TOLVIR,150}}}),	-- Scimitar of the Sirocco
				i(64658, {cost={{"c",ARCH_CURRENCY_TOLVIR,45}}}),	-- Sketch of a Desert Palace
				i(64654, {cost={{"c",ARCH_CURRENCY_TOLVIR,45}}}),	-- Soapstone Scarab Necklace
				i(64880, {cost={{"c",ARCH_CURRENCY_TOLVIR,150}}}),	-- Staff of Ammunae
				i(64655, {cost={{"c",ARCH_CURRENCY_TOLVIR,45}}}),	-- Tiny Oasis Mosaic
				i(64883, {cost={{"c",ARCH_CURRENCY_TOLVIR,150}}}),	-- Ultramarine Qiraji Battle Tank (MOUNT!)
			},
		}),
	}),
	prof(BLACKSMITHING, {
		n(ARMOR, {
			bloodied(i(55073)),	-- Bloodied Pyrium Belt
			bloodied(i(55074)),	-- Bloodied Pyrium Boots
			bloodied(i(55071)),	-- Bloodied Pyrium Bracers
			bloodied(i(55078)),	-- Bloodied Pyrium Breastplate
			bloodied(i(55072)),	-- Bloodied Pyrium Gauntlets
			bloodied(i(55077)),	-- Bloodied Pyrium Helm
			bloodied(i(55076)),	-- Bloodied Pyrium Legguards
			bloodied(i(55075)),	-- Bloodied Pyrium Shoulders
			bloodthirsty(i(70018)),	-- Bloodthirsty Ornate Pyrium Belt
			bloodthirsty(i(70013)),	-- Bloodthirsty Ornate Pyrium Boots
			bloodthirsty(i(70019)),	-- Bloodthirsty Ornate Pyrium Bracers
			bloodthirsty(i(70012)),	-- Bloodthirsty Ornate Pyrium Breastplate
			bloodthirsty(i(70014)),	-- Bloodthirsty Ornate Pyrium Gauntlets
			bloodthirsty(i(70015)),	-- Bloodthirsty Ornate Pyrium Helm
			bloodthirsty(i(70016)),	-- Bloodthirsty Ornate Pyrium Legguards
			bloodthirsty(i(70017)),	-- Bloodthirsty Ornate Pyrium Shoulders
			bloodthirsty(i(70010)),	-- Bloodthirsty Pyrium Belt
			bloodthirsty(i(70005)),	-- Bloodthirsty Pyrium Boots
			bloodthirsty(i(70011)),	-- Bloodthirsty Pyrium Bracers
			bloodthirsty(i(70004)),	-- Bloodthirsty Pyrium Breastplate
			bloodthirsty(i(70006)),	-- Bloodthirsty Pyrium Gauntlets
			bloodthirsty(i(70007)),	-- Bloodthirsty Pyrium Helm
			bloodthirsty(i(70008)),	-- Bloodthirsty Pyrium Legguards
			bloodthirsty(i(70009)),	-- Bloodthirsty Pyrium Shoulders
			dragonsoul(i(71992)),	-- Bracers of Destructive Strength
			i(55060),	-- Elementium Deathplate
			i(55061),	-- Elementium Girdle of Pain
			firelands(i(69948)),	-- Emberforged Elementium Boots
			firelands(i(69937)),	-- Eternal Elementium Handguards
			firelands(i(69936)),	-- Fists of Fury
			dragonsoul(i(71984)),	-- Foundations of Courage
			i(55059),	-- Hardened Elementium Girdle
			i(55058),	-- Hardened Elementium Hauberk
			i(54853),	-- Hardened Obsidium Belt
			i(54854),	-- Hardened Obsidium Boots
			i(54850),	-- Hardened Obsidium Bracers
			i(55024),	-- Hardened Obsidium Breastplate
			i(54852),	-- Hardened Obsidium Gauntlets
			i(55023),	-- Hardened Obsidium Helm
			i(55022),	-- Hardened Obsidium Legguards
			i(54876),	-- Hardened Obsidium Shoulders
			firelands(i(69938)),	-- Holy Flame Gauntlets
			i(55063),	-- Light Elementium Belt
			i(55062),	-- Light Elementium Chestguard
			firelands(i(69947)),	-- Mirrored Boots
			bloodied(i(55081)),	-- Ornate Pyrium Belt
			bloodied(i(55082)),	-- Ornate Pyrium Boots
			bloodied(i(55079)),	-- Ornate Pyrium Bracers
			bloodied(i(55086)),	-- Ornate Pyrium Breastplate
			bloodied(i(55080)),	-- Ornate Pyrium Gauntlets
			bloodied(i(55085)),	-- Ornate Pyrium Helm
			bloodied(i(55084)),	-- Ornate Pyrium Legguards
			bloodied(i(55083)),	-- Ornate Pyrium Shoulders
			dragonsoul(i(71982)),	-- Pyrium Legplates of Purified Evil
			i(55027),	-- Redsteel Belt
			i(55028),	-- Redsteel Boots
			i(55025),	-- Redsteel Bracers
			i(55032),	-- Redsteel Breastplate
			i(55026),	-- Redsteel Gauntlets
			i(55031),	-- Redsteel Helm
			i(55030),	-- Redsteel Legguards
			i(55029),	-- Redsteel Shoulders
			dragonsoul(i(71991)),	-- Soul Redeemer Bracers
			i(55035),	-- Stormforged Belt
			i(55036),	-- Stormforged Boots
			i(55033),	-- Stormforged Bracers
			i(55040),	-- Stormforged Breastplate
			i(55034),	-- Stormforged Gauntlets
			i(55039),	-- Stormforged Helm
			i(55038),	-- Stormforged Legguards
			i(55037),	-- Stormforged Shoulders
			dragonsoul(i(71993)),	-- Titanguard Wristplates
			dragonsoul(i(71983)),	-- Unstoppable Destroyer's Legplates
			dragonsoul(i(75118)),	-- Vicious Ornate Pyrium Belt
			dragonsoul(i(75132)),	-- Vicious Ornate Pyrium Boots
			dragonsoul(i(75125)),	-- Vicious Ornate Pyrium Bracers
			dragonsoul(i(75128)),	-- Vicious Ornate Pyrium Breastplate
			dragonsoul(i(75121)),	-- Vicious Ornate Pyrium Gauntlets
			dragonsoul(i(75129)),	-- Vicious Ornate Pyrium Helm
			dragonsoul(i(75133)),	-- Vicious Ornate Pyrium Legguards
			dragonsoul(i(75134)),	-- Vicious Ornate Pyrium Shoulders
			dragonsoul(i(75123)),	-- Vicious Pyrium Belt
			dragonsoul(i(75120)),	-- Vicious Pyrium Boots
			dragonsoul(i(75124)),	-- Vicious Pyrium Bracers
			dragonsoul(i(75135)),	-- Vicious Pyrium Breastplate
			dragonsoul(i(75122)),	-- Vicious Pyrium Gauntlets
			dragonsoul(i(75126)),	-- Vicious Pyrium Helm
			dragonsoul(i(75136)),	-- Vicious Pyrium Legguards
			dragonsoul(i(75119)),	-- Vicious Pyrium Shoulders
			firelands(i(69946)),	-- Warboots of Mighty Lords
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(257042),	-- Gilnean Pitchfork (DECOR!)
			i(257409),	-- Standing Smoke Lamp (DECOR!)
		})),
		filter(MISC, {
			i(55054),	-- Ebonsteel Belt Buckle
			i(65365),	-- Folded Obsidium
			i(65358, {timeline = {REMOVED_5_0_4}}),	-- Elementium Rod
			i(55055),	-- Elementium Shield Spike
			i(55053),	-- Obsidium Skeleton Key
			i(55056),	-- Pyrium Shield Spike
			i(55057),	-- Pyrium Weapon Chain
		}),
		n(WEAPONS, {
			moltenfront(i(70155)),	-- Brainsplinter
			i(55044),	-- Cold-Forged Shank
			i(55043),	-- Decapitator's Razor
			i(55067),	-- Elementium Bonesplitter
			i(55069),	-- Elementium Earthguard
			i(67602),	-- Elementium Gutslicer
			i(55065),	-- Elementium Hammer
			i(55066),	-- Elementium Poleaxe
			i(55068),	-- Elementium Shank
			i(55064),	-- Elementium Spellblade
			i(55070),	-- Elementium Stormshield
			moltenfront(i(70158)),	-- Elementium-Edged Scalper
			i(55045),	-- Fire-Etched Dagger
			i(67605),	-- Forged Elementium Mindcrusher
			i(55041),	-- Hardened Obsidium Shield
			i(55046),	-- Lifeforce Hammer
			moltenfront(i(70157)),	-- Lightforged Elementium Hammer
			moltenfront(i(70164)),	-- Masterwork Elementium Deathblade
			moltenfront(i(70156)),	-- Masterwork Elementium Spellblade
			i(55246),	-- Obsidium Bladespear
			i(55052),	-- Obsidium Executioner
			moltenfront(i(70162)),	-- Pyrium Spellward
			i(55042),	-- Stormforged Shield
			moltenfront(i(70163)),	-- Unbreakable Guardian
			moltenfront(i(70165)),	-- Witch-Hunter's Harvester
		}),
	}),
	prof(COOKING, {
		i(62661),	-- Baked Rockfish
		i(62665),	-- Basilisk Liverdog
		i(62670),	-- Beer-Basted Crocolisk
		i(62668),	-- Blackbelly Sushi
		i(62676),	-- Blackened Surprise
		i(62289, {description = SET_THE_OVEN_TO_CATACLYSMIC_RECIPE_DESCRIPTION}),	-- Broiled Dragon Feast
		i(62655),	-- Broiled Mountain Trout
		i(62680),	-- Chocolate Cookie
		i(62664),	-- Crocolisk Au Gratin
		i(62790),	-- Darkbrew Lager
		i(62666),	-- Delicious Sagefish Tail
		i(62673),	-- Feathered Lure
		i(62677),	-- Fish Fry
		i(62649),	-- Fortune Cookie
		i(62662),	-- Grilled Dragon
		i(62659),	-- Hearty Seafood Soup
		i(62674),	-- Highland Spirits
		i(62654),	-- Lavascale Fillet
		i(62663),	-- Lavascale Minestrone
		i(62651),	-- Lightly Fried Lurker
		i(62657),	-- Lurker Lunch
		i(62667),	-- Mushroom Sauce Mudfish
		i(62660),	-- Pickled Guppy
		i(62653),	-- Salted Eye
		i(68687, {timeline = {ADDED_4_0_6}}),	-- Scalding Murglesnout
		i(62290, {description = THATS_A_LOT_OF_BAIT_RECIPE_DESCRIPTION}),	-- Seafood Magnifique Feast
		i(62652),	-- Seasoned Crab
		i(62671),	-- Severed Sagefish Head
		i(62669),	-- Skewered Eel
		i(62672),	-- South Island Iced Tea
		i(62675),	-- Starfire Espresso
		i(62658),	-- Tender Baked Turtle
		i(62656),	-- Whitecrest Gumbo
	}),
	prof(ENCHANTING, {
		header(HEADERS.Spell, 13262, {	-- Disenchant
			-- Danny Donkey: We need ilvl data from WoD and BfA stat squishes.
			-- Dust:
			i(52555, {	-- Hypnotic Dust
				-- #if AFTER 9.0.1
				description = OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GEA_DESCRIPTION,
				-- #elseif BEFORE WOD
				description = OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GAR_DESCRIPTION,
				-- #endif
			}),
			-- Essences:
			i(52719, {	-- Greater Celestial Essence
				cost = { { "i", 52718, 3 } },	-- 3x Lesser Celestial Essence
				-- #if AFTER 9.0.1
				description = OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GEA_DESCRIPTION,
				-- #elseif BEFORE WOD
				description = OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_WEA_DESCRIPTION,
				-- #endif
			}),
			i(52718, {	-- Lesser Celestial Essence
				-- #if AFTER 9.0.1
				description = OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLYSM_GEA_DESCRIPTION,
				-- #elseif BEFORE WOD
				description = OBTAINED_FROM_DISENCHANTING_UNCOMMON_GREEN_QUALITY_CATACLY_D8B13_DESCRIPTION,
				-- #endif
			}),
			-- Shards and crystals:
			i(52721, {	-- Heavenly Shard
				cost = { { "i", 52720, 3 } },	-- 3x Small Heavenly Shard
				-- #if AFTER 9.0.1
				description = OBTAINED_FROM_DISENCHANTING_RARE_BLUE_QUALITY_CATACLYSM_GEAR_DESCRIPTION,
				-- #elseif BEFORE WOD
				description = OBTAINED_FROM_DISENCHANTING_ALL_RARE_BLUE_QUALITY_CATACLYSM_DESCRIPTION,
				-- #endif
			}),
			i(52722, {	-- Maelstrom Crystal
				-- #if AFTER 9.0.1
				description = OBTAINED_FROM_DISENCHANTING_ALL_EPIC_PURPLE_QUALITY_CATACLYSM_DESCRIPTION,
				-- #elseif BEFORE WOD
				description = OBTAINED_FROM_DISENCHANTING_ALL_EPIC_PURPLE_QUALITY_CATACL_0FEA9_DESCRIPTION,
				-- #endif
			}),
			i(52720, {	-- Small Heavenly Shard
				-- #if AFTER 9.0.1
				description = OBTAINED_FROM_DISENCHANTING_RARE_BLUE_QUALITY_CATACLYSM_GEAR_DESCRIPTION,
				-- #elseif BEFORE WOD
				description = OBTAINED_FROM_DISENCHANTING_ALL_RARE_BLUE_QUALITY_CATACLYS_25987_DESCRIPTION,
				-- #endif
			}),
		}),
		n(ARMOR_ENCHANTMENTS, {
			i(52781),	-- Enchant Boots - Assassin's Step
			i(52743),	-- Enchant Boots - Earthen Vitality
			i(52750),	-- Enchant Boots - Haste
			i(52782),	-- Enchant Boots - Lavawalker
			i(52757),	-- Enchant Boots - Major Agility
			i(52771),	-- Enchant Boots - Mastery
			i(52769),	-- Enchant Boots - Precision
			i(68784),	-- Enchant Bracer - Agility
			i(52752),	-- Enchant Bracer - Critical Strike
			i(52770),	-- Enchant Bracer - Exceptional Versatility
			i(52778),	-- Enchant Bracer - Greater Critical Strike
			i(52772),	-- Enchant Bracer - Greater Haste
			i(52785),	-- Enchant Bracer - Greater Speed
			i(68785),	-- Enchant Bracer - Major Strength
			i(68786),	-- Enchant Bracer - Mighty Intellect
			i(52766),	-- Enchant Bracer - Precision
			i(52746),	-- Enchant Bracer - Speed
			i(52763),	-- Enchant Bracer - Superior Dodge
			i(52765),	-- Enchant Chest - Exceptional Versatility
			i(52780),	-- Enchant Chest - Greater Stamina
			i(52758),	-- Enchant Chest - Mighty Armor / CATA: Mighty Resilience
			i(52744),	-- Enchant Chest - Mighty Stats
			i(52779),	-- Enchant Chest - Peerless Stats
			i(52751),	-- Enchant Chest - Stamina
			i(52764),	-- Enchant Cloak - Critical Strike
			i(52777),	-- Enchant Cloak - Greater Critical Strike
			i(52773),	-- Enchant Cloak - Greater Intellect
			i(52753),	-- Enchant Cloak - Intellect
			i(52745),	-- Enchant Cloak - Lesser Power
			i(52767),	-- Enchant Cloak - Protection
			i(52756),	-- Enchant Gloves - Exceptional Strength
			i(52759),	-- Enchant Gloves - Greater Haste
			i(52784),	-- Enchant Gloves - Greater Mastery
			i(52749),	-- Enchant Gloves - Haste
			i(52687),	-- Enchant Gloves - Mastery
			i(52783),	-- Enchant Gloves - Mighty Strength
		}),
		filter(BATTLE_PETS, {
			i(67274),	-- Enchanted Lantern (PET!)
			i(67275),	-- Magic Lamp (PET!)
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(257404),	-- Pyrewood Glass Bottle (DECOR!)
			i(257095),	-- Twilight Fire Canister (DECOR!)
		})),
		filter(ILLUSIONS, {
			timeline = { ADDED_7_0_3 },
			groups = {
				i(138791, {	-- Tome of Illusions: Cataclysm
					ill(4098),	-- Windwalk (ILLUSION!)
					ill(4084),	-- Heartsong (ILLUSION!)
					ill(5867),	-- Light of the Earth-Warder (ILLUSION!)
				}),
				i(138792, {	-- Tome of Illusions: Elemental Lords
					ill(4067),	-- Avalanche (ILLUSION!)
					ill(4099),	-- Landslide (ILLUSION!)
					ill(4074),	-- Elemental Slayer (ILLUSION!)
				}),
			},
		}),
		filter(MISC, {
			i(52723, {timeline = {REMOVED_5_0_4}}),	-- Runed Elementium Rod
		}),
		n(WEAPON_ENCHANTMENTS, {
			i(52768),	-- Enchant Off-Hand - Superior Intellect
			i(52762),	-- Enchant Shield - Mastery
			i(52754),	-- Enchant Shield - Protection
			i(68134),	-- Enchant 2H Weapon - Mighty Agility
			i(52748),	-- Enchant Weapon - Avalanche
			i(52755),	-- Enchant Weapon - Elemental Slayer
			i(52761),	-- Enchant Weapon - Heartsong
			i(52760),	-- Enchant Weapon - Hurricane
			i(52776),	-- Enchant Weapon - Landslide
			i(52747),	-- Enchant Weapon - Mending
			i(52774),	-- Enchant Weapon - Power Torrent
			i(52775),	-- Enchant Weapon - Windwalk
		}),
	}),
	prof(ENGINEERING, {
		prof(GNOMISH_ENGINEERING, {
			description = [[~L.THESE_ITEMS_CAN_ONLY_BE_CRAFTED_BY_ENGINEERS_DESCRIPTION]],
			groups = {
				filter(BATTLE_PETS, {
					i(60216),	-- De-Weaponized Mechanical Companion (PET!)
				}),
				filter(TOYS, {
					i(40727, {	-- Gnomish Gravity Well (TOY!)
						requireSkill = GNOMISH_ENGINEERING,
					}),
				}),
			},
		}),
		prof(GOBLIN_ENGINEERING, {
			description = [[~L.THESE_ITEMS_CAN_ONLY_BE_CRAFTED_BY_ENGINEERS_196A1_DESCRIPTION]],
			groups = {
				filter(BATTLE_PETS, {
					i(59597),	-- Personal World Destroyer (PET!)
				}),
				filter(MISC, {
					i(63396),	-- Big Daddy
				}),
			},
		}),
		n(DISCOVERY, {
			r(84425),	-- Cardboard Assassin
			r(84427),	-- Grounded Plasma Shield
			r(84424),	-- Invisibility Field
			r(82200),	-- Spinal Healing Injector
		}),
		n(ARMOR, {
			i(59455),	-- Agile Bio-Optic Killshades
			i(60222),	-- Authentic Jr. Engineer Goggles
			i(59453, {	-- Camouflage Bio-Optic Killshades
				-- #if BEFORE 7.3.0
				classes = LEATHER_CLASSES_INTELLECT,
				-- #endif
			}),
			i(59456),	-- Deadly Bio-Optic Killshades
			i(59458, {	-- Energized Bio-Optic Killshades
				-- #if BEFORE 7.3.0
				classes = { SHAMAN },
				-- #endif
			}),
			i(59449),	-- Lightweight Bio-Optic Killshades
			i(59359),	-- Reinforced Bio-Optic Killshades
			i(59448, {	-- Specialized Bio-Optic Killshades
				-- #if BEFORE 7.3.0
				classes = { PALADIN },
				-- #endif
			}),
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(245602),	-- Gilnean Problem Solver (DECOR!)
			i(257689),	-- Small Gilnean Windmill (DECOR!)
		})),
		filter(MISC, {
			i(67494, {	-- Electrostatic Condenser
				collectible = false,
			}),
			i(60217),	-- Elementium Toolbox
			moltenfront(i(70139)),	-- Flintlocke's Woodchucker
			i(60858),	-- Goblin Barbecue
			i(68049),	-- Heat-Treated Spinning Lure
			i(60223),	-- High-Powered Bolt Gun
			i(60218),	-- Lure Master Tackle Box
			i(60853),	-- Volatile Seaforium Blastpack
		}),
		filter(REAGENTS, {
			i(67749),	-- Electrified Ether
			i(60224),	-- Handful of Obsidium Bolts
		}),
		filter(TOYS, {
			i(60854),	-- Loot-A-Rang (TOY!)
		}),
		filter(TRINKET_F, {
			i(60403),	-- Elementium Dragonling
		}),
		n(WEAPONS, {
			moltenfront(i(71077)),	-- Extreme-Impact Hole Puncher
			i(59598),	-- Finely-Tuned Throat Needler
			i(59367),	-- Kickback 5000
			i(59364),	-- Overpowered Chicken Splitter
			i(59599),	-- Volatile Thunderstick
		}),
		n(WEAPON_ENCHANTMENTS, {
			i(59594),	-- Gnomish X-Ray Scope
			i(59595),	-- R19 Threatfinder
			i(59596),	-- Safety Catch Removal Kit
		}),
	}),
	-- #if BEFORE BFA
	prof(FIRST_AID, {
		i(53051),	-- Dense Embersilk Bandage
		i(53049),	-- Embersilk Bandage
		i(53050),	-- Heavy Embersilk Bandage
	}),
	-- #endif
	prof(FISHING, {
		-- Fish
		i(53065, {	-- Albino Cavefish
			maps_disp = { DEEPHOLM },
			description = SCHOOLS_CAN_ALSO_SPAWN_IN_THE_CAVERN_BENEATH_DESCRIPTION,
		}),
		i(53071, {	-- Algaefin Rockfish
			-- Danny Donkey: Wowhead comments indicates that these possibly had dedicated schools before 4.3.0.
			description = CAN_BE_CAUGHT_ON_THE_SEASIDE_THOUGH_MIGHT_DESCRIPTION,
			maps_disp = {
				TOL_BARAD_PENINSULA,
				TWILIGHT_HIGHLANDS,
				VASHJIR_KELPTHAR_FOREST,
				VASHJIR_SHIMMERING_EXPANSE,
			},
			-- #if AFTER 4.1.0
			provider = { "i", 69823 },	-- Gub's Catch
			-- #endif
		}),
		i(53066, {	-- Blackbelly Mudfish
			description = SCHOOLS_CAN_BE_FOUND_IN_INLAND_WATERWAYS_DESCRIPTION,
			maps_disp = { ULDUM },
		}),
		i(53072, {	-- Deepsea Sagefish
			-- #if BEFORE 4.3.0
			description = CAN_BE_CAUGHT_ON_THE_SEASIDE_DESCRIPTION,
			-- #else
			description = [[~L.SCHOOLS_CAN_BE_FOUND_ON_THE_SEASIDE_DESCRIPTION]],
			-- #endif
			maps_disp = {
				TOL_BARAD_PENINSULA,
				TWILIGHT_HIGHLANDS,
				VASHJIR_KELPTHAR_FOREST,
				VASHJIR_SHIMMERING_EXPANSE,
			},
			-- #if AFTER 4.1.0
			providers = {
				{ "i", 69823 },	-- Gub's Catch
			},
			-- #endif
		}),
		i(53070, {	-- Fathom Eel
			description = [[~L.SCHOOLS_CAN_BE_FOUND_ON_THE_SEASIDE_DESCRIPTION]],
			maps_disp = {
				TOL_BARAD_PENINSULA,
				ULDUM,
			},
			providers = {
				-- #if AFTER 4.1.0
				{ "i", 69823 },	-- Gub's Catch
				-- #endif
			},
		}),
		i(53064, {	-- Highland Guppy
			description = SCHOOLS_CAN_BE_FOUND_IN_INLAND_WATERWAYS_DESCRIPTION,
			maps_disp = { TWILIGHT_HIGHLANDS },
		}),
		i(53068, {	-- Lavascale Catfish
			description = CAN_BE_CAUGHT_IN_INLAND_WATERWAYS_DESCRIPTION,
			maps_disp = {
				DEEPHOLM,
				ULDUM,
			},
			-- #if AFTER 4.1.0
			provider = { "i", 69823 },	-- Gub's Catch
			-- #endif
		}),
		i(53063, {	-- Mountain Trout
			maps_disp = { MOUNT_HYJAL },
		}),
		i(53069, {	-- Murglesnout
			description = CAN_BE_CAUGHT_ON_THE_SEASIDE_DESCRIPTION,
			maps_disp = {
				TOL_BARAD_PENINSULA,
				TWILIGHT_HIGHLANDS,
				VASHJIR_KELPTHAR_FOREST,
				VASHJIR_SHIMMERING_EXPANSE,
			},
		}),
		i(46109, {	-- Sea Turtle (MOUNT!)
			-- #if BEFORE 5.0.3
			maps_disp = {
				BOREAN_TUNDRA,
				CRYSTALSONG_FOREST,
				DEEPHOLM,
				DRAGONBLIGHT,
				GRIZZLY_HILLS,
				HOWLING_FJORD,
				MOUNT_HYJAL,
				SHOLAZAR_BASIN,
				TOL_BARAD_PENINSULA,
				TWILIGHT_HIGHLANDS,
				ULDUM,
			},
			-- #endif
		}),
		i(53062, {	-- Sharptooth
			description = CAN_BE_CAUGHT_IN_INLAND_WATERWAYS_DESCRIPTION,
			maps_disp = {
				DEEPHOLM,
				MOUNT_HYJAL,
				TWILIGHT_HIGHLANDS,
				ULDUM,
			},
		}),
		-- #if NOT ANYCLASSIC
		i(68050, {	-- Shatterscale Mightfish
			maps_disp = {
				MOUNT_HYJAL,
				TWILIGHT_HIGHLANDS,
			},
			description = [[~L.CAN_BE_CAUGHT_BY_FISHING_IN_LAVA_USING_DESCRIPTION]],
			provider = { "i", 68049 },	-- Heat-Treated Spinning Lure
			-- #if AFTER TWW
			collectible = false,	-- remove when Blizzard fix fish collection
			-- #endif
		}),
		-- #endif
		i(53067, {	-- Striped Lurker
			description = CAN_BE_CAUGHT_IN_INLAND_WATERWAYS_DESCRIPTION,
			maps_disp = {
				MOUNT_HYJAL,
				TWILIGHT_HIGHLANDS,
			},
		}),
		-- #if NOT ANYCLASSIC
		i(22739, {	-- Tome of Polymorph: Turtle (CI!)
			maps_disp = {
				DEEPHOLM,
				MOUNT_HYJAL,
				TOL_BARAD_PENINSULA,
				TWILIGHT_HIGHLANDS,
				ULDUM,
			},
		}),
		-- #endif
		-- Schools:
		o(202781, {	-- Algaefin Rockfish School
			description = PLEASE_LET_US_IN_THE_ATT_DISCORD_KNOW_DESCRIPTION,
			maps = { TWILIGHT_HIGHLANDS },
			timeline = { REMOVED_4_3_0 },
		}),
		-- Recipe:
		filter(RECIPES, {
			i(34109, {	-- Weather-Beaten Journal (RECIPE!)
				description = [[~L.CAN_BE_FISHED_FROM_SCHOOLS_DESCRIPTION]],
			}),
		}),
	}),
	prof(HERBALISM, {
		header(HEADERS.Spell, 2366, {	-- Herb Gathering
			i(52985, {	-- Azshara's Veil
				-- #if AFTER WOD
				cost = { { "i", 108362, 10 } },	-- 10x Azshara's Veil Stem
				-- #endif
				description = [[~L.CAN_BE_FOUND_NEAR_AND_IN_WATERS_DESCRIPTION]],
			}),
			i(108362, { timeline = { ADDED_6_0_2 } }),	-- Azshara's Veil Stem
			i(52983, {	-- Cinderbloom
				-- #if AFTER WOD
				cost = { { "i", 108360, 10 } },	-- 10x Cinderbloom Petal
				-- #endif
				description = [[~L.MOUNT_HYJAL_IS_THE_BETTER_PLACE_TO_LOOK_DESCRIPTION]],
			}),
			i(108360, { timeline = { ADDED_6_0_2 } }),	-- Cinderbloom Petal
			i(52986, {	-- Heartblossom
				-- #if AFTER WOD
				cost = { { "i", 108363, 10 } },	-- 10x Heartblossom Petal
				-- #endif
			}),
			i(108363, { timeline = { ADDED_6_0_2 } }),	-- Heartblossom Petal
			i(63122),	-- Lifegiving Seed
			i(52984, {	-- Stormvine
				-- #if AFTER WOD
				cost = { { "i", 108361, 10 } },	-- 10x Stormvine Stalk
				-- #endif
				coords = {
					{ 22.7, 65.4, VASHJIR_ABYSSAL_DEPTHS },	-- Abandoned Reef
					{ 41.0, 36.2, VASHJIR_ABYSSAL_DEPTHS },	-- The Scalding Chasm
					{ 50.4, 35.4, VASHJIR_SHIMMERING_EXPANSE },	-- Silver Tide Trench, beneath
					{ 38.3, 64.1, VASHJIR_SHIMMERING_EXPANSE },	-- Quel'Dormir Gardens
				},
				description = [[~L.CAN_BE_FOUND_NEAR_THE_BASE_OF_VEGETATION_DESCRIPTION]],
			}),
			i(108361, { timeline = { ADDED_6_0_2 } }),	-- Stormvine Stalk
			i(52987, {	-- Twilight Jasmine
				-- #if AFTER WOD
				cost = { { "i", 108364, 10 } },	-- 10x Twilight Jasmine Petal
				-- #endif
				providers = {
					-- #if AFTER 4.1.0
					{ "i", 69817 },	-- Hive Queen's Honeycomb
					-- #endif
				},
			}),
			i(108364, { timeline = { ADDED_6_0_2 } }),	-- Twilight Jasmine Petal
			i(52988, {	-- Whiptail
				-- #if AFTER WOD
				cost = { { "i", 108365, 10 } },	-- 10x Whiptail Stem
				-- #endif
				coords = {
					{ 39.8, 49.2, TOL_BARAD },	-- Croc swamp
					{ 56.2, 22.6, ULDUM },	-- Vir'naal Oasis, northeast of Ramkahen
					{ 49.7, 32.2, ULDUM },	-- Vir'naal Oasis, west of Ramkahen
					{ 56.6, 48.9, ULDUM },	-- Vir'naal River
					{ 62.0, 77.9, ULDUM },	-- Vir'naal River Delta
				},
			}),
			i(108365, { timeline = { ADDED_6_0_2 } }),	-- Whiptail Stem
		}),
	}),
	prof(INSCRIPTION, {
		-- Inks and reagents:
		header(HEADERS.Spell, 51005, {	-- Milling
			i(61979, {	-- Ashen Pigment
				providers = {
					{ "o", 202749 },	-- Azshara's Veil
					{ "o", 202747 },	-- Cinderbloom
					{ "o", 202750 },	-- Heartblossom
					{ "o", 202748 },	-- Stormvine
					{ "o", 202751 },	-- Twilight Jasmine
					{ "o", 202752 },	-- Whiptail
				},
			}),
			i(61980, {	-- Burning Embers
				providers = {
					{ "o", 202749 },	-- Azshara's Veil
					{ "o", 202747 },	-- Cinderbloom
					{ "o", 202750 },	-- Heartblossom
					{ "o", 202748 },	-- Stormvine
					{ "o", 202751 },	-- Twilight Jasmine
					{ "o", 202752 },	-- Whiptail
				},
			}),
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(257696),	-- Gilnean Map (DECOR!)
			i(257695),	-- Gilnean Postbox (DECOR!)
			i(245623),	-- Gilnean Rocking Chair (DECOR!)
			i(245622),	-- Gilnean Wall Shelf (DECOR!)
			i(245621),	-- Gilnean Wooden Table (DECOR!)
		})),
		filter(REAGENTS, {
			i(61978),	-- Blackfallow Ink
			i(61981),	-- Inferno Ink
		}),
		-- Non-reagent crafts:
		i(62237, {	-- Adventurer's Journal
			-- #if CATA
			description = USING_THIS_ITEM_WILL_PROVIDE_YOU_WITH_A_DESCRIPTION,
			-- #endif
			timeline = { ADDED_4_0_3, DELETED_5_0_4 },
		}),
		-- #if AFTER WOD
		header(HEADERS.Spell, 165466, {	-- Research: Blackfallow Ink
			r(64260, {timeline={ADDED_3_1_0}}),	-- Glyph of Mutilate / Glyph of Disguise[MOP+]
			r(64262, {timeline={ADDED_3_1_0,REMOVED_7_0_3}}),	-- Glyph of Totem of Wrath / Glyph of Shamanistic Rage[CATA+]
		}),
		-- #endif
		filter(GLYPHS, {
			i(43390, {timeline={ ADDED_3_0_2, REMOVED_7_0_3 }}),	-- Glyph of Drain Soul / Glyph of Soul Consumption [MOP+]
			i(41540, {timeline={ ADDED_3_0_2, REMOVED_7_0_3 }}),	-- Glyph of Strength of Earth Totem / Glyph of Lava Lash [3.0.3+]
			i(43335, {timeline={ ADDED_3_0_2, REMOVED_7_0_3 }}),	-- Glyph of the Wild / Glyph of Charm Woodland Creature [MOP+]
			i(45776, {timeline={ ADDED_3_1_0, REMOVED_7_0_3 }}),	-- Glyph of Totem of Wrath / Glyph of Shamanistic Rage [CATA+]
			--
			-- #if NOT ANYCLASSIC
			-- Danny Donkey: These glyphs were vanilla crafts on retail until an unknown point after MoP.
			i(45768, {timeline={ ADDED_3_1_0 }}),					-- Glyph of Disguise [MOP+] / Glyph of Mutilate
			i(43334, {timeline={ ADDED_3_0_2 }}),					-- Glyph of the Ursol Chameleon [MOP+] / Glyph of Challenging Roar
			--
			-- Danny Donkey: These glyphs were WotLK crafts on retail until an unknown point after MoP.
			i(87881, {timeline={ ADDED_5_0_4 }}),					-- Glyph of Crackling Tiger Lightning
			i(42751, {timeline={ ADDED_3_0_2 }}),					-- Glyph of Crittermorph [MOP+] / Glyph of Molten Armour
			i(49084, {timeline={ ADDED_3_2_0 }}),					-- Glyph of Thunder Strike [MOP+] / Glyph of Command
			--
			-- Danny Donkey: These glyphs were MoP crafts on retail until an unknown point after MoP.
			i(80588, {timeline={ ADDED_5_0_4 }}),					-- Glyph of Burning Anger
			i(87392, {timeline={ ADDED_5_0_4 }}),					-- Glyph of Shadowy Friends
			i(79538, {timeline={ ADDED_5_0_4 }}),					-- Glyph of the Heavens
			-- #endif
		}),
		filter(HELD_IN_OFF_HAND, {
			i(62236),	-- Battle Tome
			i(62231),	-- Book of Blood
			i(62235),	-- Divine Companion
			i(62234),	-- Dungeoneering Guide
			i(62233),	-- Lord Rottington's Pressed Wisp Book
		}),
		filter(MISC, {
			i(62251),	-- Runescroll of Fortitude II
			i(63303),	-- Scroll of Agility IX
			i(63305),	-- Scroll of Intellect IX
			i(63308),	-- Scroll of Protection IX
			i(63306),	-- Scroll of Stamina IX
			i(63304),	-- Scroll of Strength IX
			i(63307),	-- Scroll of Versatility IX
		}),
		-- #if BEFORE 5.0.4
		n(RELICS, {
			i(62240, {	-- Etched Horn
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			i(62241, {	-- Manual of the Planes
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			i(62243, {	-- Notched Jawbone
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			i(62242, {	-- Runed Dragonscale
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			i(62245, {	-- Silver Inlaid Leaf
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			i(62244, {	-- Tattooed Eyeball
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			-- #if ANYCLASSIC
			-- Blizzard did a dumb when they implemented Cata Classic
			i(75079, {	-- Vicious Charm of Triumph
				timeline = { ADDED_4_0_3, REMOVED_4_2_0, DELETED_5_0_4 },
			}),
			applyclassicphase(CATA_PHASE_HOUR_OF_TWILIGHT, i(226180, {	-- Vicious Charm of Triumph
				timeline = { ADDED_4_3_0, DELETED_5_0_4 },
			})),
			i(75066, {	-- Vicious Eyeball of Dominance
				timeline = { ADDED_4_0_3, REMOVED_4_2_0, DELETED_5_0_4 },
			}),
			applyclassicphase(CATA_PHASE_HOUR_OF_TWILIGHT, i(226178, {	-- Vicious Eyeball of Dominance
				timeline = { ADDED_4_3_0, DELETED_5_0_4 },
			})),
			i(75069, {	-- Vicious Jawbone of Conquest
				timeline = { ADDED_4_0_3, REMOVED_4_2_0, DELETED_5_0_4 },
			}),
			applyclassicphase(CATA_PHASE_HOUR_OF_TWILIGHT, i(226179, {	-- Vicious Jawbone of Conquest
				timeline = { ADDED_4_3_0, DELETED_5_0_4 },
			})),
			-- #else
			i(75079, {	-- Vicious Charm of Triumph
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			i(75066, {	-- Vicious Eyeball of Dominance
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			i(75069, {	-- Vicious Jawbone of Conquest
				timeline = { ADDED_4_0_3, DELETED_5_0_4 },
			}),
			-- #endif
		}),
		-- #endif
		-- #if AFTER 5.0.1
		filter(STAVES, {
			i(87565, {	-- Key to the Planes
				timeline = { ADDED_5_0_4 },
			}),
			i(87562, {	-- Rosethorn Staff
				timeline = { ADDED_5_0_4 },
			}),
			i(87566, {	-- Runed Staff
				timeline = { ADDED_5_0_4 },
			}),
			i(87561, {	-- Silver Inlaid Staff
				timeline = { ADDED_5_0_4 },
			}),
		}),
		-- #endif
		category(106, {	-- Tarot Cards
			header(HEADERS.Spell, 86615, {	-- Darkmoon Card of Destruction
				i(61988),	-- Ace of Embers
				i(61989),	-- Two of Embers
				i(61990),	-- Three of Embers
				i(61991),	-- Four of Embers
				i(61992),	-- Five of Embers
				i(61993),	-- Six of Embers
				i(61994),	-- Seven of Embers
				i(61995),	-- Eight of Embers

				i(61996),	-- Ace of Stones
				i(61997),	-- Two of Stones
				i(61998),	-- Three of Stones
				i(61999),	-- Four of Stones
				i(62000),	-- Five of Stones
				i(62001),	-- Six of Stones
				i(62002),	-- Seven of Stones
				i(62003),	-- Eight of Stones

				i(62004),	-- Ace of the Winds
				i(62005),	-- Two of the Winds
				i(62006),	-- Three of the Winds
				i(62007),	-- Four of the Winds
				i(62008),	-- Five of the Winds
				i(62009),	-- Six of the Winds
				i(62010),	-- Seven of the Winds
				i(62011),	-- Eight of the Winds

				i(62012),	-- Ace of Waves
				i(62013),	-- Two of Waves
				i(62014),	-- Three of Waves
				i(62015),	-- Four of Waves
				i(62016),	-- Five of Waves
				i(62017),	-- Six of Waves
				i(62018),	-- Seven of Waves
				i(62019),	-- Eight of Waves
			}),
			i(60838, {	-- Mysterious Fortune Card
				timeline = { ADDED_4_0_3 },
				groups = {
					i(60839),	-- Fortune Card
					i(60840),	-- Fortune Card
					i(60841),	-- Fortune Card
					i(60842),	-- Fortune Card
					i(60843),	-- Fortune Card
					i(60844),	-- Fortune Card
					i(60845),	-- Fortune Card
					i(62246),	-- Fortune Card
					i(62247),	-- Fortune Card
					i(62552),	-- Fortune Card
					i(62553),	-- Fortune Card
					i(62554),	-- Fortune Card
					i(62555),	-- Fortune Card
					i(62556),	-- Fortune Card
					i(62557),	-- Fortune Card
					i(62558),	-- Fortune Card
					i(62559),	-- Fortune Card
					i(62560),	-- Fortune Card
					i(62561),	-- Fortune Card
					i(62562),	-- Fortune Card
					i(62563),	-- Fortune Card
					i(62564),	-- Fortune Card
					i(62565),	-- Fortune Card
					i(62566),	-- Fortune Card
					i(62567),	-- Fortune Card
					i(62568),	-- Fortune Card
					i(62569),	-- Fortune Card
					i(62570),	-- Fortune Card
					i(62571),	-- Fortune Card
					i(62572),	-- Fortune Card
					i(62573),	-- Fortune Card
					i(62574),	-- Fortune Card
					i(62575),	-- Fortune Card
					i(62576),	-- Fortune Card
					i(62577),	-- Fortune Card
					i(62578),	-- Fortune Card
					i(62579),	-- Fortune Card
					i(62580),	-- Fortune Card
					i(62581),	-- Fortune Card
					i(62582),	-- Fortune Card
					i(62583),	-- Fortune Card
					i(62584),	-- Fortune Card
					i(62585),	-- Fortune Card
					i(62586),	-- Fortune Card
					i(62587),	-- Fortune Card
					i(62588),	-- Fortune Card
					i(62589),	-- Fortune Card
					i(62590),	-- Fortune Card
					i(62591),	-- Fortune Card
					i(62598),	-- Fortune Card
					i(62599),	-- Fortune Card
					i(62600),	-- Fortune Card
					i(62601),	-- Fortune Card
					i(62602),	-- Fortune Card
					i(62603),	-- Fortune Card
					i(62604),	-- Fortune Card
					i(62605),	-- Fortune Card
					i(62606),	-- Fortune Card
				},
			}),
		}),
	}),
	prof(JEWELCRAFTING, {
		header(HEADERS.Spell, 31252, {	-- Prospecting
			i(52179),	-- Alicite
			i(52195),	-- Amberjewel
			i(52177),	-- Carnelian
			i(52194),	-- Demonseye
			i(52192),	-- Dream Emerald
			i(52193),	-- Ember Topaz
			i(52181),	-- Hessonite
			i(52190),	-- Inferno Ruby
			i(52182),	-- Jasper
			i(52180),	-- Nightstone
			i(52191),	-- Ocean Sapphire
			i(52178),	-- Zephyrite
		}),
		filter(COSMETIC, {
			i(52487),	-- Jeweler's Amber Monocle
			i(52485),	-- Jeweler's Ruby Monocle
			i(52486),	-- Jeweler's Sapphire Monocle
			i(52489, {	-- Rhinestone Sunglasses
				timeline = { ADDED_4_3_0 },
				-- #if BEFORE SL
				collectible = false,
				description = KEEP_THIS_SOMEWHERE_UNTIL_THE_APPEARANCE_CAN_BE_DESCRIPTION
				-- #endif
			}),
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(257406),	-- Smoke Lamp (DECOR!)
			i(249143),	-- Smoke Sconce (DECOR!)
		})),
		filter(GEMS, {
			n(SPECIAL, {
				i(52255),	-- Bold Chimera's Eye
				i(52257),	-- Brilliant Chimera's Eye
				i(52258),	-- Delicate Chimera's Eye
				i(52259),	-- Flashing Chimera's Eye
				i(52269),	-- Fractured Chimera's Eye
				i(52267),	-- Mystic Chimera's Eye
				i(52260),	-- Precise Chimera's Eye
				i(52268),	-- Quick Chimera's Eye
				i(52264),	-- Rigid Chimera's Eye
				i(52266),	-- Smooth Chimera's Eye
				i(52261),	-- Solid Chimera's Eye
				i(52262),	-- Sparkling Chimera's Eye
				i(52263),	-- Stormy Chimera's Eye
				i(52265),	-- Subtle Chimera's Eye
			}),
			n(QUALITY_UNCOMMON, {
				i(52105),	-- Accurate Nightstone
				i(52115),	-- Adept Hessonite
				i(52117),	-- Artful Hessonite
				i(52081),	-- Bold Carnelian
				i(52084),	-- Brilliant Carnelian
				i(52109),	-- Deadly Hessonite
				i(52097),	-- Defender's Nightstone
				i(52112),	-- Deft Hessonite
				i(52082),	-- Delicate Carnelian
				i(52101),	-- Etched Nightstone
				i(52111),	-- Fierce Hessonite
				i(52116),	-- Fine Hessonite
				i(52083),	-- Flashing Carnelian
				i(52124),	-- Forceful Jasper
				i(52094),	-- Fractured Alicite
				i(52102),	-- Glinting Nightstone
				i(52099),	-- Guardian's Nightstone
				i(52108),	-- Inscribed Hessonite
				i(52121),	-- Jagged Jasper
				i(52118),	-- Keen Hessonite
				i(52125),	-- Lightning Jasper
				i(52092),	-- Mystic Alicite
				i(52120),	-- Nimble Jasper
				i(52152),	-- Perfect Accurate Nightstone
				i(52142),	-- Perfect Adept Hessonite
				i(52140),	-- Perfect Artful Hessonite
				i(52176),	-- Perfect Bold Carnelian
				i(52173),	-- Perfect Brilliant Carnelian
				i(52148),	-- Perfect Deadly Hessonite
				i(52160),	-- Perfect Defender's Nightstone
				i(52145),	-- Perfect Deft Hessonite
				i(52175),	-- Perfect Delicate Carnelian
				i(52156),	-- Perfect Etched Nightstone
				i(52146),	-- Perfect Fierce Hessonite
				i(52141),	-- Perfect Fine Hessonite
				i(52174),	-- Perfect Flashing Carnelian
				i(52133),	-- Perfect Forceful Jasper
				i(52163),	-- Perfect Fractured Alicite
				i(52155),	-- Perfect Glinting Nightstone
				i(52158),	-- Perfect Guardian's Nightstone
				i(52149),	-- Perfect Inscribed Hessonite
				i(52136),	-- Perfect Jagged Jasper
				i(52139),	-- Perfect Keen Hessonite
				i(52132),	-- Perfect Lightning Jasper
				i(52165),	-- Perfect Mystic Alicite
				i(52137),	-- Perfect Nimble Jasper
				i(52135),	-- Perfect Piercing Jasper
				i(52151),	-- Perfect Polished Hessonite
				i(52147),	-- Perfect Potent Hessonite
				i(52172),	-- Perfect Precise Carnelian
				i(52131),	-- Perfect Puissant Jasper
				i(52157),	-- Perfect Purified Nightstone
				i(52164),	-- Perfect Quick Alicite
				i(52144),	-- Perfect Reckless Hessonite
				i(52138),	-- Perfect Regal Jasper
				i(52154),	-- Perfect Retaliating Nightstone
				i(52168),	-- Perfect Rigid Zephyrite
				i(52129),	-- Perfect Sensei's Jasper
				i(52161),	-- Perfect Shifting Nightstone
				i(52143),	-- Perfect Skillful Hessonite
				i(52166),	-- Perfect Smooth Alicite
				i(52171),	-- Perfect Solid Zephyrite
				i(52162),	-- Perfect Sovereign Nightstone
				i(52170),	-- Perfect Sparkling Zephyrite
				i(52134),	-- Perfect Steady Jasper
				i(52169),	-- Perfect Stormy Zephyrite
				i(52167),	-- Perfect Subtle Alicite
				i(52159),	-- Perfect Timeless Nightstone
				i(52153),	-- Perfect Veiled Nightstone
				i(52130),	-- Perfect Zen Jasper
				i(52122),	-- Piercing Jasper
				i(52106),	-- Polished Hessonite
				i(52110),	-- Potent Hessonite
				i(52085),	-- Precise Carnelian
				i(52126),	-- Puissant Jasper
				i(52100),	-- Purified Nightstone
				i(52093),	-- Quick Alicite
				i(52113),	-- Reckless Hessonite
				i(52119),	-- Regal Jasper
				i(52103),	-- Retaliating Nightstone
				i(52089),	-- Rigid Zephyrite
				i(52128),	-- Sensei's Jasper
				i(52096),	-- Shifting Nightstone
				i(52114),	-- Skillful Hessonite
				i(52091),	-- Smooth Alicite
				i(52086),	-- Solid Zephyrite
				i(52095),	-- Sovereign Nightstone
				i(52087),	-- Sparkling Zephyrite
				i(52123),	-- Steady Jasper
				i(52088),	-- Stormy Zephyrite
				i(52090),	-- Subtle Alicite
				i(52098),	-- Timeless Nightstone
				i(52104),	-- Veiled Nightstone
				i(52127),	-- Zen Jasper
			}),
			n(QUALITY_RARE, {
				i(52203),	-- Accurate Demonseye
				i(52204),	-- Adept Ember Topaz
				i(68778, {timeline = {ADDED_4_0_6}}),	-- Agile Shadowspirit Diamond
				i(52205),	-- Artful Ember Topaz
				i(52294),	-- Austere Shadowspirit Diamond
				i(52206),	-- Bold Inferno Ruby
				i(52292),	-- Bracing Shadowspirit Diamond
				i(52207),	-- Brilliant Inferno Ruby
				i(68780, {timeline = {ADDED_4_0_6}}),	-- Burning Shadowspirit Diamond
				i(52291),	-- Chaotic Shadowspirit Diamond
				i(52209),	-- Deadly Ember Topaz
				i(52210),	-- Defender's Demonseye
				i(52211),	-- Deft Ember Topaz
				i(52212),	-- Delicate Inferno Ruby
				i(52298),	-- Destructive Shadowspirit Diamond
				i(52295),	-- Effulgent Shadowspirit Diamond
				i(52296),	-- Ember Shadowspirit Diamond
				i(52300),	-- Enigmatic Shadowspirit Diamond
				i(52213),	-- Etched Demonseye
				i(52293),	-- Eternal Shadowspirit Diamond
				i(52214),	-- Fierce Ember Topaz
				i(52215),	-- Fine Ember Topaz
				i(52216),	-- Flashing Inferno Ruby
				i(52289),	-- Fleet Shadowspirit Diamond
				i(52218),	-- Forceful Dream Emerald
				i(52302),	-- Forlorn Shadowspirit Diamond
				i(52219),	-- Fractured Amberjewel
				i(52220),	-- Glinting Demonseye
				i(52221),	-- Guardian's Demonseye
				i(52301),	-- Impassive Shadowspirit Diamond
				i(52222),	-- Inscribed Ember Topaz
				i(52223),	-- Jagged Dream Emerald
				i(52224),	-- Keen Ember Topaz
				i(52225),	-- Lightning Dream Emerald
				i(68357),	-- Lucent Ember Topaz
				i(52226),	-- Mystic Amberjewel
				i(52227),	-- Nimble Dream Emerald
				i(52228),	-- Piercing Dream Emerald
				i(52229),	-- Polished Ember Topaz
				i(52239),	-- Potent Ember Topaz
				i(52299),	-- Powerful Shadowspirit Diamond
				i(52230),	-- Precise Inferno Ruby
				i(52231),	-- Puissant Dream Emerald
				i(52236),	-- Purified Demonseye
				i(52232),	-- Quick Amberjewel
				i(52208),	-- Reckless Ember Topaz
				i(52233),	-- Regal Dream Emerald
				i(52249),	-- Resolute Ember Topaz
				i(68358),	-- Resplendent Ember Topaz
				i(52234),	-- Retaliating Demonseye
				i(68779, {timeline = {ADDED_4_0_6}}),	-- Reverberating Shadowspirit Diamond
				i(52297),	-- Revitalizing Shadowspirit Diamond
				i(52235),	-- Rigid Ocean Sapphire
				i(52237),	-- Sensei's Dream Emerald
				i(52238),	-- Shifting Demonseye
				i(52240),	-- Skillful Ember Topaz
				i(52241),	-- Smooth Amberjewel
				i(52242),	-- Solid Ocean Sapphire
				i(52243),	-- Sovereign Demonseye
				i(52244),	-- Sparkling Ocean Sapphire
				i(52245),	-- Steady Dream Emerald
				i(52246),	-- Stormy Ocean Sapphire
				i(52247),	-- Subtle Amberjewel
				i(52248),	-- Timeless Demonseye
				i(52217),	-- Veiled Demonseye
				i(68741, {timeline = {ADDED_4_0_6}}),	-- Vivid Dream Emerald
				i(68356),	-- Willful Ember Topaz
				i(52250),	-- Zen Dream Emerald
			}),
			applyclassicphase(CATA_PHASE_HOUR_OF_TWILIGHT, n(QUALITY_EPIC, {
				timeline = { ADDED_4_3_0 },
				groups = {
					i(71863),	-- Accurate Shadow Spinel
					i(71852),	-- Adept Lava Coral
					i(71854),	-- Artful Lava Coral
					i(71828),	-- Balanced Elven Peridot
					i(71883),	-- Bold Queen's Garnet
					i(71881),	-- Brilliant Queen's Garnet
					i(71847),	-- Champion's Lava Coral
					i(71841),	-- Crafty Lava Coral
					i(71840),	-- Deadly Lava Coral
					i(71872),	-- Defender's Shadow Spinel
					i(71848),	-- Deft Lava Coral
					i(71879),	-- Delicate Queen's Garnet
					i(71833),	-- Energized Elven Peridot
					i(71866),	-- Etched Shadow Spinel
					i(71851),	-- Fierce Lava Coral
					i(71855),	-- Fine Lava Coral
					i(71882),	-- Flashing Queen's Garnet
					i(71836),	-- Forceful Elven Peridot
					i(71877),	-- Fractured Lightstone
					i(71862),	-- Glinting Shadow Spinel
					i(71870),	-- Guardian's Shadow Spinel
					i(71826),	-- Infused Elven Peridot
					i(71843),	-- Inscribed Lava Coral
					i(71834),	-- Jagged Elven Peridot
					i(71853),	-- Keen Lava Coral
					i(71824),	-- Lightning Elven Peridot
					i(71857),	-- Lucent Lava Coral
					i(71822),	-- Misty Elven Peridot
					i(71867),	-- Mysterious Shadow Spinel
					i(71878),	-- Mystic Lightstone
					i(71837),	-- Nimble Elven Peridot
					i(71823),	-- Piercing Elven Peridot
					i(71844),	-- Polished Lava Coral
					i(71842),	-- Potent Lava Coral
					i(71880),	-- Precise Queen's Garnet
					i(71838),	-- Puissant Elven Peridot
					i(71868),	-- Purified Shadow Spinel
					i(71876),	-- Quick Lightstone
					i(71831),	-- Radiant Elven Peridot
					i(71850),	-- Reckless Lava Coral
					i(71835),	-- Regal Elven Peridot
					i(71845),	-- Resolute Lava Coral
					i(71861),	-- Resplendent Lava Coral
					i(71865),	-- Retaliating Shadow Spinel
					i(71817),	-- Rigid Deepholm Iolite
					i(71825),	-- Sensei's Elven Peridot
					i(71832),	-- Shattered Elven Peridot
					i(71869),	-- Shifting Shadow Spinel
					i(71856),	-- Skillful Lava Coral
					i(71874),	-- Smooth Lightstone
					i(71820),	-- Solid Deepholm Iolite
					i(71873),	-- Sovereign Shadow Spinel
					i(71819),	-- Sparkling Deepholm Iolite
					i(71860),	-- Splendid Lava Coral
					i(71846),	-- Stalwart Lava Coral
					i(71839),	-- Steady Elven Peridot
					i(71818),	-- Stormy Deepholm Iolite
					i(71875),	-- Subtle Lightstone
					i(71858),	-- Tenuous Lava Coral
					i(71871),	-- Timeless Shadow Spinel
					i(71830),	-- Turbid Elven Peridot
					i(71864),	-- Veiled Shadow Spinel
					i(71829),	-- Vivid Elven Peridot
					i(71849),	-- Wicked Lava Coral
					i(71859),	-- Willful Lava Coral
					i(71827),	-- Zen Elven Peridot
				}
			})),
		}),
		filter(FINGER_F, {
			i(52318),	-- Band of Blades
			bloodthirsty(i(70072)),	-- Bloodthirsty Amberjewel Band
			bloodthirsty(i(70073)),	-- Bloodthirsty Ruby Signet
			bloodthirsty(i(70071)),	-- Bloodthirsty Sapphire Ring
			i(52348),	-- Elementium Destroyer's Ring
			i(52320),	-- Elementium Moebius Band
			i(52308),	-- Hessonite Band
			i(52316),	-- Hessonite Band
			i(52306),	-- Jasper Ring
			i(52310),	-- Jasper Ring
			i(69852, {timeline = {ADDED_4_1_0}}),	-- Punisher's Band
			i(52319),	-- Ring of Warring Elements
			-- #if ANYCLASSIC
			-- Blizzard did a dumb when they implemented Cata Classic
			dragonsoul(i(226184)),	-- Vicious Amberjewel Band
			dragonsoul(i(226186)),	-- Vicious Ruby Signet
			dragonsoul(i(226185)),	-- Vicious Sapphire Ring
			bloodied(i(75068)),	-- Vicious Amberjewel Band
			bloodied(i(75071)),	-- Vicious Ruby Signet
			bloodied(i(75067)),	-- Vicious Sapphire Ring
			-- #else
			dragonsoul(i(75068)),	-- Vicious Amberjewel Band
			dragonsoul(i(75071)),	-- Vicious Ruby Signet
			dragonsoul(i(75067)),	-- Vicious Sapphire Ring
			-- #endif
		}),
		filter(MISC, {
			i(52304),	-- Fire Prism
			i(204356, {timeline={ADDED_10_0_7}}),	-- Illustrious Gemdust
			i(52490, {timeline={ADDED_4_3_0}}),	-- Stardust
		}),
		filter(NECK_F, {
			i(52307),	-- Alicite Pendant
			i(52312),	-- Alicite Pendant
			bloodthirsty(i(70075)),	-- Bloodthirsty Amberjewel Pendant
			bloodthirsty(i(70076)),	-- Bloodthirsty Ruby Choker
			bloodthirsty(i(70074)),	-- Bloodthirsty Sapphire Necklace
			i(52350),	-- Brazen Elementium Medallion
			i(52323),	-- Elementium Guardian
			i(52321),	-- Entwined Elementium Choker
			i(52322),	-- Eye of Many Deaths
			i(52309),	-- Nightstone Choker
			i(52314),	-- Nightstone Choker
			-- #if ANYCLASSIC
			-- Blizzard did a dumb when they implemented Cata Classic
			dragonsoul(i(226188)),	-- Vicious Amberjewel Pendant
			dragonsoul(i(226187)),	-- Vicious Ruby Choker
			dragonsoul(i(226189)),	-- Vicious Sapphire Necklace
			bloodied(i(75075)),	-- Vicious Amberjewel Pendant
			bloodied(i(75078)),	-- Vicious Ruby Choker
			bloodied(i(75074)),	-- Vicious Sapphire Necklace
			-- #else
			dragonsoul(i(75075)),	-- Vicious Amberjewel Pendant
			dragonsoul(i(75078)),	-- Vicious Ruby Choker
			dragonsoul(i(75074)),	-- Vicious Sapphire Necklace
			-- #endif
		}),
		n(WEAPONS, {
			i(52492),	-- Carnelian Spikes
			i(52493),	-- The Perforator
		}),
	}),
	prof(LEATHERWORKING, {
		n(ARMOR, {
			n(BACK, {
				-- Crieve NOTE: These cloaks were available with Firelands. We'll see if they get removed later.
				applyclassicphase(CATA_PHASE_RAGE_OF_THE_FIRELANDS, i(70068, {	-- Bloodthirsty Fur Cloak
					timeline = {
						ADDED_4_2_0,
						-- #if CATA
						REMOVED_5_0_4,
						-- #else
						REMOVED_4_3_0,
						-- #endif
					},
				})),
				applyclassicphase(CATA_PHASE_RAGE_OF_THE_FIRELANDS, i(70069, {	-- Bloodthirsty Hide Cloak
					timeline = {
						ADDED_4_2_0,
						-- #if CATA
						REMOVED_5_0_4,
						-- #else
						REMOVED_4_3_0,
						-- #endif
					},
				})),
				i(56518),	-- Cloak of Beasts
				i(56519),	-- Cloak of War
				i(56489),	-- Hardened Scale Cloak
				i(56548),	-- Razor-Edged Cloak
				i(56480),	-- Savage Cloak
				i(56549),	-- Twilight Dragonscale Cloak
				-- #if ANYCLASSIC
				-- Blizzard did a dumb when they implemented Cata Classic, making Dragon Soul PVP cloaks available at launch
				-- and adding new, higher ilvl, cloaks which never got added to the game
				i(226181, { timeline = { CREATED_4_4_0 } }),	-- Vicious Fur Cloak
				i(226183, { timeline = { CREATED_4_4_0 } }),	-- Vicious Hide Cloak
				i(75076, {	-- Vicious Fur Cloak
					timeline = {
						ADDED_4_0_3_LAUNCH,
						-- #if CATA
						REMOVED_5_0_4,
						-- #else
						REMOVED_4_2_0,
						-- #endif
					},
				}),
				i(75077, {	-- Vicious Hide Cloak
					timeline = {
						ADDED_4_0_3_LAUNCH,
						-- #if CATA
						REMOVED_5_0_4,
						-- #else
						REMOVED_4_2_0,
						-- #endif
					},
				}),
				-- #else
				dragonsoul(i(75076)),	-- Vicious Fur Cloak
				dragonsoul(i(75077)),	-- Vicious Hide Cloak
				-- #endif
			}),
			filter(LEATHER, {
				i(56562),	-- Assassin's Chestplate
				i(56537),	-- Belt of Nefarious Whispers
				dragonsoul(i(71985)),	-- Bladeshadow Leggings
				dragonsoul(i(71994)),	-- Bladeshadow Wristguards
				bloodied(i(56542)),	-- Bloodied Leather Belt
				bloodied(i(56530)),	-- Bloodied Leather Boots
				bloodied(i(56522)),	-- Bloodied Leather Bracers
				bloodied(i(56554)),	-- Bloodied Leather Chest
				bloodied(i(56523)),	-- Bloodied Leather Gloves
				bloodied(i(56543)),	-- Bloodied Leather Helm
				bloodied(i(56555)),	-- Bloodied Leather Legs
				bloodied(i(56531)),	-- Bloodied Leather Shoulders
				bloodied(i(56521)),	-- Bloodied Wyrmhide Belt
				bloodied(i(56529)),	-- Bloodied Wyrmhide Boots
				bloodied(i(56520)),	-- Bloodied Wyrmhide Bracers
				bloodied(i(56541)),	-- Bloodied Wyrmhide Chest
				bloodied(i(56528)),	-- Bloodied Wyrmhide Gloves
				bloodied(i(56553)),	-- Bloodied Wyrmhide Helm
				bloodied(i(56552)),	-- Bloodied Wyrmhide Legs
				bloodied(i(56540)),	-- Bloodied Wyrmhide Shoulders
				bloodthirsty(i(70020)),	-- Bloodthirsty Leather Belt
				bloodthirsty(i(70021)),	-- Bloodthirsty Leather Boots
				bloodthirsty(i(70022)),	-- Bloodthirsty Leather Bracers
				bloodthirsty(i(70023)),	-- Bloodthirsty Leather Chest
				bloodthirsty(i(70024)),	-- Bloodthirsty Leather Gloves
				bloodthirsty(i(70025)),	-- Bloodthirsty Leather Helm
				bloodthirsty(i(70026)),	-- Bloodthirsty Leather Legs
				bloodthirsty(i(70027)),	-- Bloodthirsty Leather Shoulders
				bloodthirsty(i(70028)),	-- Bloodthirsty Wyrmhide Belt
				bloodthirsty(i(70029)),	-- Bloodthirsty Wyrmhide Boots
				bloodthirsty(i(70030)),	-- Bloodthirsty Wyrmhide Bracers
				bloodthirsty(i(70031)),	-- Bloodthirsty Wyrmhide Chest
				bloodthirsty(i(70032)),	-- Bloodthirsty Wyrmhide Gloves
				bloodthirsty(i(70033)),	-- Bloodthirsty Wyrmhide Helm
				bloodthirsty(i(70034)),	-- Bloodthirsty Wyrmhide Legs
				bloodthirsty(i(70035)),	-- Bloodthirsty Wyrmhide Shoulders
				dragonsoul(i(71995)),	-- Bracers of Flowing Serenity
				i(56561),	-- Chestguard of Nature's Fury
				firelands(i(69942)),	-- Clutches of Evil
				i(56499),	-- Darkbrand Belt
				i(56491),	-- Darkbrand Boots
				i(56483),	-- Darkbrand Bracers
				i(56509),	-- Darkbrand Chestguard
				i(56484),	-- Darkbrand Gloves
				i(56505),	-- Darkbrand Helm
				i(56513),	-- Darkbrand Leggings
				i(56495),	-- Darkbrand Shoulders
				firelands(i(69952)),	-- Ethereal Footfalls
				firelands(i(69943)),	-- Heavenly Gloves of the Moon
				dragonsoul(i(71986)),	-- Leggings of Nature's Champion
				i(56536),	-- Lightning Lash
				firelands(i(69951)),	-- Treads of the Craft
				dragonsoul(i(75127)),	-- Vicious Leather Belt
				dragonsoul(i(75130)),	-- Vicious Leather Boots
				dragonsoul(i(75131)),	-- Vicious Leather Bracers
				dragonsoul(i(75103)),	-- Vicious Leather Chest
				dragonsoul(i(75104)),	-- Vicious Leather Gloves
				dragonsoul(i(75105)),	-- Vicious Leather Helm
				dragonsoul(i(75112)),	-- Vicious Leather Legs
				dragonsoul(i(75113)),	-- Vicious Leather Shoulders
				dragonsoul(i(75117)),	-- Vicious Wyrmhide Belt
				dragonsoul(i(75101)),	-- Vicious Wyrmhide Boots
				dragonsoul(i(75106)),	-- Vicious Wyrmhide Bracers
				dragonsoul(i(75107)),	-- Vicious Wyrmhide Chest
				dragonsoul(i(75109)),	-- Vicious Wyrmhide Gloves
				dragonsoul(i(75111)),	-- Vicious Wyrmhide Helm
				dragonsoul(i(75080)),	-- Vicious Wyrmhide Legs
				dragonsoul(i(75099)),	-- Vicious Wyrmhide Shoulders
			}),
			filter(MAIL, {
				bloodied(i(56546)),	-- Bloodied Dragonscale Belt
				bloodied(i(56534)),	-- Bloodied Dragonscale Boots
				bloodied(i(56526)),	-- Bloodied Dragonscale Bracers
				bloodied(i(56559)),	-- Bloodied Dragonscale Chest
				bloodied(i(56535)),	-- Bloodied Dragonscale Gloves
				bloodied(i(56547)),	-- Bloodied Dragonscale Helm
				bloodied(i(56558)),	-- Bloodied Dragonscale Legs
				bloodied(i(56527)),	-- Bloodied Dragonscale Shoulders
				bloodied(i(56533)),	-- Bloodied Scale Belt
				bloodied(i(56532)),	-- Bloodied Scale Boots
				bloodied(i(56524)),	-- Bloodied Scale Bracers
				bloodied(i(56556)),	-- Bloodied Scale Chest
				bloodied(i(56525)),	-- Bloodied Scale Gloves
				bloodied(i(56557)),	-- Bloodied Scale Helm
				bloodied(i(56545)),	-- Bloodied Scale Legs
				bloodied(i(56544)),	-- Bloodied Scale Shoulders
				bloodthirsty(i(70044)),	-- Bloodthirsty Charscale Belt
				bloodthirsty(i(70045)),	-- Bloodthirsty Charscale Boots
				bloodthirsty(i(70046)),	-- Bloodthirsty Charscale Bracers
				bloodthirsty(i(70047)),	-- Bloodthirsty Charscale Chest
				bloodthirsty(i(70048)),	-- Bloodthirsty Charscale Gloves
				bloodthirsty(i(70049)),	-- Bloodthirsty Charscale Helm
				bloodthirsty(i(70050)),	-- Bloodthirsty Charscale Legs
				bloodthirsty(i(70051)),	-- Bloodthirsty Charscale Shoulders
				bloodthirsty(i(70036)),	-- Bloodthirsty Dragonscale Belt
				bloodthirsty(i(70037)),	-- Bloodthirsty Dragonscale Boots
				bloodthirsty(i(70038)),	-- Bloodthirsty Dragonscale Bracers
				bloodthirsty(i(70039)),	-- Bloodthirsty Dragonscale Chest
				bloodthirsty(i(70040)),	-- Bloodthirsty Dragonscale Gloves
				bloodthirsty(i(70041)),	-- Bloodthirsty Dragonscale Helm
				bloodthirsty(i(70042)),	-- Bloodthirsty Dragonscale Legs
				bloodthirsty(i(70043)),	-- Bloodthirsty Dragonscale Shoulders
				dragonsoul(i(71996)),	-- Bracers of the Hunter-Killer
				i(56539),	-- Corded Viper Belt
				dragonsoul(i(71988)),	-- Deathscale Leggings
				firelands(i(69939)),	-- Dragonfire Gloves
				i(56564),	-- Dragonkiller Tunic
				firelands(i(69949)),	-- Earthen Scale Sabatons
				firelands(i(69950)),	-- Footwraps of Quenched Fire
				firelands(i(69941)),	-- Gloves of Unforgiving Flame
				dragonsoul(i(71987)),	-- Rended Earth Leggings
				i(56538),	-- Stormleather Sash
				dragonsoul(i(71997)),	-- Thundering Deathscale Wristguards
				i(56482),	-- Tsunami Belt
				i(56494),	-- Tsunami Boots
				i(56481),	-- Tsunami Bracers
				i(56504),	-- Tsunami Chestguard
				i(56490),	-- Tsunami Gloves
				i(56512),	-- Tsunami Helm
				i(56508),	-- Tsunami Leggings
				i(56498),	-- Tsunami Shoulders
				i(56563),	-- Twilight Scale Chestguard
				dragonsoul(i(75083)),	-- Vicious Charscale Belt
				dragonsoul(i(75092)),	-- Vicious Charscale Boots
				dragonsoul(i(75094)),	-- Vicious Charscale Bracers
				dragonsoul(i(75084)),	-- Vicious Charscale Chest
				dragonsoul(i(75085)),	-- Vicious Charscale Gloves
				dragonsoul(i(75090)),	-- Vicious Charscale Helm
				dragonsoul(i(75097)),	-- Vicious Charscale Legs
				dragonsoul(i(75061)),	-- Vicious Charscale Shoulders
				dragonsoul(i(75100)),	-- Vicious Dragonscale Belt
				dragonsoul(i(75110)),	-- Vicious Dragonscale Boots
				dragonsoul(i(75114)),	-- Vicious Dragonscale Bracers
				dragonsoul(i(75115)),	-- Vicious Dragonscale Chest
				dragonsoul(i(75081)),	-- Vicious Dragonscale Gloves
				dragonsoul(i(75102)),	-- Vicious Dragonscale Helm
				dragonsoul(i(75108)),	-- Vicious Dragonscale Legs
				dragonsoul(i(75116)),	-- Vicious Dragonscale Shoulders
			}),
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(264712),	-- Gilnean Spare Saddle (DECOR!)
			i(264677),	-- Rolled Scarab Rug (DECOR!)
			i(257806),	-- Scaled Twilight Mosaic (DECOR!)
		})),
		filter(MISC, {
			i(56551),	-- Charscale Leg Armor
			i(56550),	-- Dragonscale Leg Armor
			i(71720, {timeline = { ADDED_4_2_0 }}),	-- Drakehide Leg Armor
			i(56517),	-- Heavy Savage Armor Kit
			i(56516),	-- Heavy Savage Leather
			moltenfront(i(70136)),	-- Royal Scribe's Satchel
			i(56477),	-- Savage Armor Kit
			i(52976),	-- Savage Leather
			i(56502),	-- Scorched Leg Armor
			moltenfront(i(70137)),	-- Triple-Reinforced Mining Bag
			i(56503),	-- Twilight Leg Armor
		}),
	}),
	prof(MINING, {
		-- #if NOT ANYCLASSIC
		filter(BATTLE_PETS, {
			i(67282, {	-- Elementium Geode (PET!)
				description = [[~L.ELEMENTIUM_VEINS_DROP_RATE_AND_RICH_ELEMENTIUM_VEINS_DESCRIPTION]],
				requireSkill = MINING,
			}),
		}),
		-- #endif
		header(HEADERS.Spell, 2575, {	-- Mining
			i(52185, {	-- Elementium Ore
				-- #if AFTER WOD
				cost = { { "i", 108308, 10 } },	-- 10x Elementium Ore Nugget
				-- #endif
				providers = {
					{ "i", 67539 },	-- Tiny Treasure Chest
				},
			}),
			i(108308, { timeline = {ADDED_6_0_2} }),	-- Elementium Ore Nugget
			i(53038, {	-- Obsidium Ore
				-- #if AFTER WOD
				cost = { { "i", 108307, 10 } },	-- 10x Obsidium Ore Nugget
				-- #endif
			}),
			i(108307, { timeline = {ADDED_6_0_2} }),	-- Obsidium Ore Nugget
			i(52183, {	-- Pyrite Ore
				-- #if AFTER WOD
				cost = { { "i", 108309, 10 } },	-- 10x Pyrite Ore Nugget
				-- #endif
				providers = {
					{ "i", 67539 },	-- Tiny Treasure Chest
				},
			}),
			i(108309, { timeline = {ADDED_6_0_2} }),	-- Pyrite Ore Nugget
			-- Not Ore --
			--[[	No need to list Tradegoods w/ many other sources
			-- Uncommon gem
			i(52179),	-- Alicite
			i(52177),	-- Carnelian
			i(52181),	-- Hessonite
			i(52182),	-- Jasper
			i(52180),	-- Nightstone
			i(52178),	-- Zephyrite
			--]]
		}),
		header(HEADERS.Spell, 2656, {	-- Smelting
			i(52186),	-- Elementium Bar
			i(53039),	-- Hardened Elementium Bar
			i(54849),	-- Obsidium Bar
			i(51950),	-- Pyrium Bar
		}),
	}),
	prof(SKINNING, {
		-- Danny Donkey: Not much here right now, skinned mats is planned to get here soon(tm).
		groups = {
			i(67495),	-- Strange Bloated Stomach
		},
	}),
	prof(TAILORING, {
		n(ARMOR, {
			i(54504),	-- Belt of the Depths
			i(54441),	-- Black Embersilk Gown
			bloodthirsty(i(70062)),	-- Bloodthirsty Embersilk Belt
			bloodthirsty(i(70061)),	-- Bloodthirsty Embersilk Boots
			bloodthirsty(i(70063)),	-- Bloodthirsty Embersilk Bracers
			bloodthirsty(i(70070)),	-- Bloodthirsty Embersilk Cape
			bloodthirsty(i(70067)),	-- Bloodthirsty Embersilk Cowl
			bloodthirsty(i(70065)),	-- Bloodthirsty Embersilk Gloves
			bloodthirsty(i(70066)),	-- Bloodthirsty Embersilk Pants
			bloodthirsty(i(70060)),	-- Bloodthirsty Embersilk Robe
			bloodthirsty(i(70064)),	-- Bloodthirsty Embersilk Shoulders
			bloodthirsty(i(70052)),	-- Bloodthirsty Fireweave Belt
			bloodthirsty(i(70053)),	-- Bloodthirsty Fireweave Boots
			bloodthirsty(i(70054)),	-- Bloodthirsty Fireweave Bracers
			bloodthirsty(i(70055)),	-- Bloodthirsty Fireweave Cowl
			bloodthirsty(i(70056)),	-- Bloodthirsty Fireweave Gloves
			bloodthirsty(i(70057)),	-- Bloodthirsty Fireweave Pants
			bloodthirsty(i(70058)),	-- Bloodthirsty Fireweave Robe
			bloodthirsty(i(70059)),	-- Bloodthirsty Fireweave Shoulders
			firelands(i(69954)),	-- Boots of the Black Flame
			dragonsoul(i(71989)),	-- Bracers of Unconquered Power
			i(54505),	-- Breeches of Mended Nightmares
			i(54471),	-- Deathsilk Belt
			i(54477),	-- Deathsilk Boots
			i(54473),	-- Deathsilk Bracers
			i(54476),	-- Deathsilk Cowl
			i(54478),	-- Deathsilk Gloves
			i(54472),	-- Deathsilk Leggings
			i(54475),	-- Deathsilk Robe
			i(54474),	-- Deathsilk Shoulders
			firelands(i(69945)),	-- Don Tayo's Inferno Mittens
			i(54503),	-- Dreamless Belt
			dragonsoul(i(71990)),	-- Dreamwraps of the Light
			bloodied(i(54500)),	-- Emberfire Belt
			bloodied(i(54499)),	-- Emberfire Boots
			bloodied(i(54501)),	-- Emberfire Bracers
			bloodied(i(54496)),	-- Emberfire Cowl
			bloodied(i(54497)),	-- Emberfire Gloves
			bloodied(i(54498)),	-- Emberfire Pants
			bloodied(i(54495)),	-- Emberfire Robe
			bloodied(i(54502)),	-- Emberfire Shoulders
			firelands(i(69953)),	-- Endless Dream Walkers
			bloodied(i(54489)),	-- Fireweave Belt
			bloodied(i(54490)),	-- Fireweave Boots
			bloodied(i(54488)),	-- Fireweave Bracers
			bloodied(i(54493)),	-- Fireweave Cowl
			bloodied(i(54492)),	-- Fireweave Gloves
			bloodied(i(54491)),	-- Fireweave Pants
			bloodied(i(54494)),	-- Fireweave Robe
			bloodied(i(54487)),	-- Fireweave Shoulders
			i(54506),	-- Flame-Ascended Pantaloons
			firelands(i(69944)),	-- Grips of Altered Reality
			i(54451),	-- High Society Top Hat
			dragonsoul(i(71980)),	-- Lavaquake Legwraps
			i(54481),	-- Spiritmend Belt
			i(54482),	-- Spiritmend Boots
			i(54480),	-- Spiritmend Bracers
			i(54485),	-- Spiritmend Cowl
			i(54484),	-- Spiritmend Gloves
			i(54483),	-- Spiritmend Leggings
			i(54486),	-- Spiritmend Robe
			i(54479),	-- Spiritmend Shoulders
			dragonsoul(i(75096)),	-- Vicious Embersilk Belt
			dragonsoul(i(75095)),	-- Vicious Embersilk Boots
			dragonsoul(i(75098)),	-- Vicious Embersilk Bracers
			-- #if ANYCLASSIC
			-- Blizzard did a dumb when they implemented Cata Classic, making Dragon Soul PVP cloaks available at launch
			-- and adding a new, higher ilvl, cloak which never got added to the game
			i(226182, { timeline = { CREATED_4_4_0 } }),	-- Vicious Embersilk Cape
			bloodied(i(75065)),	-- Vicious Embersilk Cape
			-- #else
			dragonsoul(i(75065)),	-- Vicious Embersilk Cape
			-- #endif
			dragonsoul(i(75073)),	-- Vicious Embersilk Cowl
			dragonsoul(i(75070)),	-- Vicious Embersilk Gloves
			dragonsoul(i(75072)),	-- Vicious Embersilk Pants
			dragonsoul(i(75093)),	-- Vicious Embersilk Robe
			dragonsoul(i(75064)),	-- Vicious Embersilk Shoulders
			dragonsoul(i(75086)),	-- Vicious Fireweave Belt
			dragonsoul(i(75087)),	-- Vicious Fireweave Boots
			dragonsoul(i(75089)),	-- Vicious Fireweave Bracers
			dragonsoul(i(75062)),	-- Vicious Fireweave Cowl
			dragonsoul(i(75063)),	-- Vicious Fireweave Gloves
			dragonsoul(i(75082)),	-- Vicious Fireweave Pants
			dragonsoul(i(75088)),	-- Vicious Fireweave Robe
			dragonsoul(i(75091)),	-- Vicious Fireweave Shoulders
			dragonsoul(i(71981)),	-- World Mender's Pants
		}),
		n(ARMOR_ENCHANTMENTS, {
			i(54447),	-- Enchanted Spellthread
			i(54449),	-- Ghostly Spellthread
			i(54448),	-- Powerful Enchanted Spellthread
			i(54450),	-- Powerful Ghostly Spellthread
		}),
		filter(BAGS, {
			i(54443),	-- Embersilk Bag
			i(54446),	-- Hyjal Expedition Bag
			i(54444),	-- Illusionary Bag
			moltenfront(i(70138)),	-- Luxurious Silk Gem Bag
			i(54445),	-- Otherworldly Bag
		}),
		n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
			i(257402),	-- "Unity of Thorns" Tapestry (DECOR!)
			i(245618),	-- Surwich Expedition Tent (DECOR!)
		})),
		filter(MISC, {
			-- #if AFTER BFA
			i(53051),	-- Dense Embersilk Bandage
			i(53049),	-- Embersilk Bandage
			-- #endif
			i(54442),	-- Embersilk Net
			-- #if AFTER BFA
			i(53050),	-- Heavy Embersilk Bandage
			-- #endif
		}),
		filter(REAGENTS, {
			i(53643),	-- Bolt of Embersilk Cloth
			i(54440),	-- Dreamcloth
		}),
	}),
}))));
