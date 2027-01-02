-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local GO_UP_AND_GIVE_THIS_MOB_A_BIG_DESCRIPTION = createLocalizationString({
	readable = "Go up and give this mob a BIG HUG...just kidding; stay out of its melee range.",
	constant = "GO_UP_AND_GIVE_THIS_MOB_A_BIG_DESCRIPTION",
	export = true,
	text = {
		en = "Go up and give this mob a BIG HUG...just kidding; stay out of its melee range.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "上去给这个怪物一个大大的拥抱……开玩笑的；远离它的近战范围。",
		-- TODO: tw = "",
	},
});
local MUST_OBTAIN_STACKS_OF_SPRAY_WATER_FROM_THE_DESCRIPTION = createLocalizationString({
	readable = "Must obtain 250 stacks of Spray Water from the geysers before Tortos.",
	constant = "MUST_OBTAIN_STACKS_OF_SPRAY_WATER_FROM_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Must obtain 250 stacks of Spray Water from the geysers before Tortos.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须在托托斯之前从间歇泉获得 250 层喷水效果。",
		-- TODO: tw = "",
	},
});
local QUEUE_FOR_HALLS_OF_FLESH_SHAPING_LFR_AT_DESCRIPTION = createLocalizationString({
	readable = "1. Queue for Halls of Flesh-Shaping LFR at Mogu'Shan Palace in the Vale of Eternal Blos...",
	constant = "QUEUE_FOR_HALLS_OF_FLESH_SHAPING_LFR_AT_DESCRIPTION",
	export = true,
	text = {
		en = "1. Queue for Halls of Flesh-Shaping LFR at Mogu'Shan Palace in the Vale of Eternal Blossoms. If you can't see the LFR queue NPC, speak to Zidormi outside to change phase.\n2. Kill Durumu and loot Durumu's Glass Pupil, then use the item, it doesn't matter where you target the throw.\n3. Wait for the candles around the edge of the platform to spawn in, then head for the purple circle with the cauldrons and the book.\n4. Click the book to get started. :)\n\nYou'll be shown a puzzle that connects some of the candles with coloured beams. You have to count how many beams there are of each colour and click the corresponding cauldron colour that many times.\ne.g 2 candles are connected with 1 beam of green light. Click the green cauldron once.\nYou can keep track of your clicks in your buffs. Once you have the numbers right, click the book to proceed. If you're wrong, the book will knock you over and reset your buffs but will not reset the whole chain of puzzles. You can also right-click off the buff if you overshoot to avoid resetting all of them.\nAs the puzzles progress and get more complicated, the purple cauldron will start giving you more than 1 stack of the purple buff when you click it. This is to help you get to the higher numbers faster. Be careful when you start spam clicking!\n\nTo calculate the higher purple numbers:\nThere are a couple different methods to count them, however the easiest way is using the automatic calculator linked in the WoWhead comments for this item.\n\nThanks to Fiamma from WoWhead for the comment.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "1. 在锦绣谷的魔古山宫殿排队进入随机团队副本“血肉塑造大厅”。如果看不到随机团队的排队角色，请与外面的希多尔米交谈来切换位面。\n2. 击败杜鲁姆并拾取杜鲁姆的玻璃瞳孔，然后使用该物品，投掷的目标位置并不重要。\n3. 等待平台边缘的蜡烛出现，然后前往带有大锅和书本的紫色圆圈处。\n4. 点击书本开始。 :)\n\n你会看到一个谜题，其中一些蜡烛由彩色光束相连。你需要数出每种颜色光束的数量，然后点击对应颜色的大锅那么多次。\n例如，2 根蜡烛由 1 道绿色光束相连，就点击绿色大锅一次。\n你可以在增益效果中查看已点击的次数。数字正确后，点击书本继续。如果点错了，书本会把你击倒并重置你的增益效果，但不会重置整个谜题链。如果点多了，也可以右键点击取消增益效果，以免全部重置。\n随着谜题推进、难度提高，紫色大锅在点击后会开始给予超过 1 层的紫色增益效果。这是为了帮你更快达到较大的数字。开始连续狂点时请小心！\n\n要计算较大的紫色数字：\n有几种不同的方法，不过最简单的是使用该物品的 Wowhead 评论区中提供的自动计算器。\n\n感谢 Wowhead 的Fiamma提供此评论。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_IS_AWARDED_AS_A_CONSOLATION_PRIZE_354E5_DESCRIPTION = createLocalizationString({
	readable = "This item is awarded as a consolation prize to players who did not win loot after defea...",
	constant = "THIS_ITEM_IS_AWARDED_AS_A_CONSOLATION_PRIZE_354E5_DESCRIPTION",
	export = true,
	text = {
		en = "This item is awarded as a consolation prize to players who did not win loot after defeating a boss encounter in the Raid Finder mode of Throne of Thunder.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品会作为安慰奖发放给在随机团队模式“雷电王座”中击败首领后未赢得战利品的玩家。",
		-- TODO: tw = "",
	},
});
local THESE_CAN_DROP_FROM_ANY_OF_THE_BOSSES_E50A5_DESCRIPTION = createLocalizationString({
	readable = "These can drop from any of the bosses.",
	constant = "THESE_CAN_DROP_FROM_ANY_OF_THE_BOSSES_E50A5_DESCRIPTION",
	export = true,
	text = {
		en = "These can drop from any of the bosses.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些物品可能由任意首领掉落。",
		-- TODO: tw = "",
	},
});
local THIS_ONLY_DROPS_IN_LFR_DESCRIPTION = createLocalizationString({
	readable = "This only drops in LFR.",
	constant = "THIS_ONLY_DROPS_IN_LFR_DESCRIPTION",
	export = true,
	text = {
		en = "This only drops in LFR.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此物品仅在随机团队副本中掉落。",
		-- TODO: tw = "",
	},
});
local AWARDED_FROM_COMPLETING_THE_WEEKLY_RAID_QUEST_THIS_DESCRIPTION = createLocalizationString({
	readable = "Awarded from completing the Weekly Raid Quest. This bag contains gold, flasks, reagents...",
	constant = "AWARDED_FROM_COMPLETING_THE_WEEKLY_RAID_QUEST_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded from completing the Weekly Raid Quest.\n\nThis bag contains gold, flasks, reagents, epic necklaces, and has chance to drop a Primal Egg.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成每周团队副本任务后获得。\n\n这个袋子包含金币、合剂、材料、史诗项链，并且有几率掉落原始之卵。",
		-- TODO: tw = "",
	},
});
local THESE_CAN_DROP_FROM_ANY_OF_THE_BOSSES_58F1B_DESCRIPTION = createLocalizationString({
	readable = "These can drop from any of the bosses other than Ra-den.",
	constant = "THESE_CAN_DROP_FROM_ANY_OF_THE_BOSSES_58F1B_DESCRIPTION",
	export = true,
	text = {
		en = "These can drop from any of the bosses other than Ra-den.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些物品可能由除莱登以外的任意首领掉落。",
		-- TODO: tw = "",
	},
});

local TOKENS = {
	RAIDFINDER = {
		CONQUEROR = {	-- Paladin, Priest, Warlock
			HELM = 95880,	-- Helm of the Crackling Conqueror
			SHOULDERS = 95956,	-- Shoulders of the Crackling Conqueror
			CHEST = 95823,	-- Chest of the Crackling Conqueror
			GAUNTLETS = 95856,	-- Gauntlets of the Crackling Conqueror
			LEGS = 95888,	-- Leggings of the Crackling Conqueror
		},
		PROTECTOR = {	-- Warrior, Hunter, Shaman, Monk
			HELM = 95881,	-- Helm of the Crackling Protector
			SHOULDERS = 95957,	-- Shoulders of the Crackling Protector
			CHEST = 95824,	-- Chest of the Crackling Protector
			GAUNTLETS = 95857,	-- Gauntlets of the Crackling Protector
			LEGS = 95889,	-- Leggings of the Crackling Protector
		},
		VANQUISHER = {	-- Rogue, Death Knight, Mage, Druid
			HELM = 95879,	-- Helm of the Crackling Vanquisher
			SHOULDERS = 95955,	-- Shoulders of the Crackling Vanquisher
			CHEST = 95822,	-- Chest of the Crackling Vanquisher
			GAUNTLETS = 95855,	-- Gauntlets of the Crackling Vanquisher
			LEGS = 95887,	-- Leggings of the Crackling Vanquisher
		},
	},
	NORMAL = {
		CONQUEROR = {	-- Paladin, Priest, Warlock
			HELM = 95577,	-- Helm of the Crackling Conqueror
			SHOULDERS = 95578,	-- Shoulders of the Crackling Conqueror
			CHEST = 95574,	-- Chest of the Crackling Conqueror
			GAUNTLETS = 95575,	-- Gauntlets of the Crackling Conqueror
			LEGS = 95576,	-- Leggings of the Crackling Conqueror
		},
		PROTECTOR = {	-- Warrior, Hunter, Shaman, Monk
			HELM = 95582,	-- Helm of the Crackling Protector
			SHOULDERS = 95583,	-- Shoulders of the Crackling Protector
			CHEST = 95579,	-- Chest of the Crackling Protector
			GAUNTLETS = 95580,	-- Gauntlets of the Crackling Protector
			LEGS = 95581,	-- Leggings of the Crackling Protector
		},
		VANQUISHER = {	-- Rogue, Death Knight, Mage, Druid
			HELM = 95571,	-- Helm of the Crackling Vanquisher
			SHOULDERS = 95573,	-- Shoulders of the Crackling Vanquisher
			CHEST = 95569,	-- Chest of the Crackling Vanquisher
			GAUNTLETS = 95570,	-- Gauntlets of the Crackling Vanquisher
			LEGS = 95572,	-- Leggings of the Crackling Vanquisher
		},
	},
	HEROIC = {
		CONQUEROR = {	-- Paladin, Priest, Warlock
			HELM = 96624,	-- Helm of the Crackling Conqueror
			SHOULDERS = 96700,	-- Shoulders of the Crackling Conqueror
			CHEST = 96567,	-- Chest of the Crackling Conqueror
			GAUNTLETS = 96600,	-- Gauntlets of the Crackling Conqueror
			LEGS = 96632,	-- Leggings of the Crackling Conqueror
		},
		PROTECTOR = {	-- Warrior, Hunter, Shaman, Monk
			HELM = 96625,	-- Helm of the Crackling Protector
			SHOULDERS = 96701,	-- Shoulders of the Crackling Protector
			CHEST = 96568,	-- Chest of the Crackling Protector
			GAUNTLETS = 96601,	-- Gauntlets of the Crackling Protector
			LEGS = 96633,	-- Leggings of the Crackling Protector
		},
		VANQUISHER = {	-- Rogue, Death Knight, Mage, Druid
			HELM = 96623,	-- Helm of the Crackling Vanquisher
			SHOULDERS = 96699,	-- Shoulders of the Crackling Vanquisher
			CHEST = 96566,	-- Chest of the Crackling Vanquisher
			GAUNTLETS = 96599,	-- Gauntlets of the Crackling Vanquisher
			LEGS = 96631,	-- Leggings of the Crackling Vanquisher
		},
	},
};

-- #if MOP
local CUTTING_EDGE_ONUPDATE = FUNCTION_TEMPLATES.GenerateOnUpdateRemovedWithPhase(MOP_PHASE_SIEGE_OF_ORGRIMMAR, 50400);
-- #endif

root(ROOTS.Instances, expansion(EXPANSION.MOP, {
	applyclassicphase(MOP_PHASE_RISE_OF_THE_THUNDER_KING, inst(362, {	-- Throne of Thunder
		coord = { 63.4, 32.6, ISLE_OF_THUNDER },	-- Throne of Thunder
		timeline = { ADDED_5_2_0 },
		maps = {
			508,	-- Overgrown Statuary
			509,	-- Royal Amphitheater
			510,	-- Forgotten Depths
			511,	-- Roost of Ji-Kun
			512,	-- Halls of Flesh-Shaping
			513,	-- Hall of Kings
			514,	-- Pinnacle of Storms
			515,	-- Hidden Cell
		},
		sharedLockout = 1,
		isRaid = true,
		groups = {
			n(ACHIEVEMENTS, {
				ach(8069, {	-- Last Stand of the Zandalari
					crit(22912, {	-- Jin'rokh the Breaker
						_encounter = { 827, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(22984, {	-- Horridon
						_encounter = { 819, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(22963, {	-- Council of Elders
						_encounter = { 816, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
				}),
				ach(8070, {	-- Forgotten Depths
					crit(22985, {	-- Tortos
						_encounter = { 825, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(22986, {	-- Megaera
						_encounter = { 821, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(22987, {	-- Ji-Kun
						_encounter = { 828, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
				}),
				ach(8071, {	-- Halls of Flesh-Shaping
					crit(22988, {	-- Durumu the Forgotten
						_encounter = { 818, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(22989, {	-- Primordius
						_encounter = { 820, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(22990, {	-- Dark Animus
						_encounter = { 824, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
				}),
				ach(8072, {	-- Pinnacle of Storms
					crit(22991, {	-- Iron Qon
						_encounter = { 817, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(22965, {	-- Twin Empyreans
						_encounter = { 829, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
					crit(23317, {	-- Lei Shen
						_encounter = { 832, DIFFICULTY.LEGACY_RAID.MULTI.ALL },
					}),
				}),
				ach(8124, {	-- Glory of the Thundering Raider
					-- Meta Achievement
					sym = {{"meta_achievement",
						8056,	-- Heroic: Jin'rokh the Breaker
						8057,	-- Heroic: Horridon
						8058,	-- Heroic: Council of Elders
						8059,	-- Heroic: Tortos
						8060,	-- Heroic: Megaera
						8061,	-- Heroic: Ji-Kun
						8062,	-- Heroic: Durumu the Forgotten
						8063,	-- Heroic: Primordius
						8064,	-- Heroic: Dark Animus
						8065,	-- Heroic: Iron Qon
						8066,	-- Heroic: Twin Empyreans
						8094,	-- Lightning Overload
						8038,	-- Cretaceous Collector
						8073,	-- Cage Match
						8077,	-- One-Up
						8082,	-- Head Case
						8097,	-- Soft Hands
						8098,	-- You Said Crossing the Streams Was Bad
						8037,	-- Genetically Unmodified Organism
						8081,	-- Ritualist Who?
						8087,	-- Can't Touch This
						8086,	-- From Dusk 'til Dawn
						8090,	-- A Complete Circuit
					}},
					groups = {
						i(93662),	-- Armored Skyscreamer (MOUNT!)
					},
				}),
				ach(11758, {timeline = {ADDED_7_2_0}}),	-- Thunderwear
				ach(8210),	-- Shado-Pan Assault

				-- Guild Achievements
				ach(8140),	-- Throne of Thunder Guild Run
			}),
			n(FACTIONS, {
				faction(FACTION_SHADO_PAN_ASSAULT, {	-- Shado-Pan Assault
					icon = 645204,
				}),
			}),
			n(VENDORS, {
				-- #if NOT ANYCLASSIC
				n(RAID_FINDER_VENDOR, {
					provider = { "n", 70346 },	-- Ao Pye <Shado-Pan Assault Quartermaster>
					coord = { 38.0, 64.6, TOWNLONG_STEPPES },
					groups = {
						cl(WARRIOR, {
							-- DPS
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95986)),	-- Helmet of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95990)),	-- Pauldrons of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95987)),	-- Battleplate of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95988)),	-- Gauntlets of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95989)),	-- Legplates of the Last Mogu

							-- Tank
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95993)),	-- Faceguard of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95995)),	-- Shoulderguards of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95991)),	-- Chestguard of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95992)),	-- Handguards of the Last Mogu
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95994)),	-- Legguards of the Last Mogu
						}),
						cl(PALADIN, {
							-- DPS
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.HELM, i(95912)),	-- Lightning Emperor's Helmet
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.SHOULDERS, i(95914)),	-- Lightning Emperor's Pauldrons
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.CHEST, i(95910)),	-- Lightning Emperor's Battleplate
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.GAUNTLETS, i(95911)),	-- Lightning Emperor's Gauntlets
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.LEGS, i(95913)),	-- Lightning Emperor's Legplates

							-- Healer
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.HELM, i(95917)),	-- Lightning Emperor's Headguard
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.SHOULDERS, i(95919)),	-- Lightning Emperor's Mantle
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.CHEST, i(95915)),	-- Lightning Emperor's Breastplate
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.GAUNTLETS, i(95916)),	-- Lightning Emperor's Gloves
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.LEGS, i(95918)),	-- Lightning Emperor's Greaves

							-- Tank
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.HELM, i(95922)),	-- Lightning Emperor's Faceguard
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.SHOULDERS, i(95924)),	-- Lightning Emperor's Shoulderguards
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.CHEST, i(95920)),	-- Lightning Emperor's Chestguard
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.GAUNTLETS, i(95921)),	-- Lightning Emperor's Handguards
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.LEGS, i(95923)),	-- Lightning Emperor's Legguards
						}),
						cl(DEATHKNIGHT, {
							-- DPS
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95827)),			-- Helmet of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95829)),	-- Pauldrons of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95825)),	-- Breastplate of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95826)),	-- Gauntlets of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95828)),			-- Greaves of the All-Consuming Maw

							-- Tank
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95832)),			-- Faceguard of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95834)),	-- Shoulderguards of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95830)),	-- Chestguard of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95831)),	-- Handguards of the All-Consuming Maw
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95833)),			-- Legguards of the All-Consuming Maw
						}),
						cl(HUNTER, {
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95884)),	-- Saurok Stalker's Headguard
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95886)),	-- Saurok Stalker's Spaulders
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95882)),	-- Saurok Stalker's Tunic
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95883)),	-- Saurok Stalker's Gloves
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95885)),	-- Saurok Stalker's Legguards
						}),
						cl(ROGUE, {
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95937)),			-- Nine-Tailed Helmet
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95939)),	-- Nine-Tailed Spaulders
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95935)),	-- Nine-Tailed Tunic
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95936)),	-- Nine-Tailed Gloves
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95938)),			-- Nine-Tailed Legguards
						}),
						cl(PRIEST, {
							-- DPS
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.HELM, i(95931)),	-- Hood of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.SHOULDERS, i(95934)),	-- Shoulderguards of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.CHEST, i(95933)),	-- Raiment of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.GAUNTLETS, i(95930)),	-- Gloves of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.LEGS, i(95932)),	-- Leggings of the Exorcist

							-- Healer
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.HELM, i(95926)),	-- Cowl of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.SHOULDERS, i(95929)),	-- Mantle of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.CHEST, i(95928)),	-- Robes of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.GAUNTLETS, i(95925)),	-- Handwraps of the Exorcist
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.LEGS, i(95927)),	-- Legwraps of the Exorcist
						}),
						cl(SHAMAN, {
							-- DPS (Enhance)
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95947)),	-- Helmet of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95949)),	-- Spaulders of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95945)),	-- Cuirass of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95946)),	-- Grips of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95948)),	-- Legguards of the Witch Doctor

							-- DPS (Elemental)
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95952)),	-- Headpiece of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95954)),	-- Shoulderwraps of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95950)),	-- Hauberk of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95951)),	-- Gloves of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95953)),	-- Kilt of the Witch Doctor

							-- Healer
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95942)),	-- Faceguard of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95944)),	-- Mantle of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95940)),	-- Tunic of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95941)),	-- Handwraps of the Witch Doctor
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95943)),	-- Legwraps of the Witch Doctor
						}),
						cl(MAGE, {
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95891)),			-- Hood of the Chromatic Hydra
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95894)),	-- Mantle of the Chromatic Hydra
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95893)),	-- Robes of the Chromatic Hydra
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95890)),	-- Gloves of the Chromatic Hydra
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95892)),			-- Leggings of the Chromatic Hydra
						}),
						cl(MONK, {
							-- DPS
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95897)),	-- Fire-Charm Headpiece
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95899)),	-- Fire-Charm Spaulders
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95895)),	-- Fire-Charm Tunic
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95896)),	-- Fire-Charm Grips
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95898)),	-- Fire-Charm Leggings

							-- Healer
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95901)),	-- Fire-Charm Helm
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95904)),	-- Fire-Charm Mantle
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95903)),	-- Fire-Charm Vest
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95900)),	-- Fire-Charm Handwraps
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95902)),	-- Fire-Charm Legwraps

							-- Tank
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.HELM, i(95907)),	-- Fire-Charm Crown
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.SHOULDERS, i(95909)),	-- Fire-Charm Shoulderguards
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.CHEST, i(95905)),	-- Fire-Charm Chestguard
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.GAUNTLETS, i(95906)),	-- Fire-Charm Gauntlets
							tokencost(TOKENS.RAIDFINDER.PROTECTOR.LEGS, i(95908)),	-- Fire-Charm Legguards
						}),
						cl(WARLOCK, {
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.HELM, i(95982)),	-- Hood of the Thousandfold Hells
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.SHOULDERS, i(95985)),	-- Mantle of the Thousandfold Hells
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.CHEST, i(95984)),	-- Robes of the Thousandfold Hells
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.GAUNTLETS, i(95981)),	-- Gloves of the Thousandfold Hells
							tokencost(TOKENS.RAIDFINDER.CONQUEROR.LEGS, i(95983)),	-- Leggings of the Thousandfold Hells
						}),
						cl(DRUID, {
							-- DPS (Boomkin)
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95846)),			-- Cover of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95849)),	-- Shoulderwraps of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95848)),	-- Vestment of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95845)),	-- Gloves of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95847)),			-- Leggings of the Haunted Forest

							-- DPS (Feral)
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95837)),			-- Headpiece of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95839)),	-- Spaulders of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95835)),	-- Raiment of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95836)),	-- Grips of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95838)),			-- Legguards of the Haunted Forest

							-- Healer
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95841)),			-- Helm of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95844)),	-- Mantle of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95843)),	-- Robes of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95840)),	-- Handwraps of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95842)),			-- Legwraps of the Haunted Forest

							-- Tank
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.HELM, i(95852)),			-- Headguard of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.SHOULDERS, i(95854)),	-- Shoulderguards of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.CHEST, i(95850)),	-- Tunic of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.GAUNTLETS, i(95851)),	-- Handguards of the Haunted Forest
							tokencost(TOKENS.RAIDFINDER.VANQUISHER.LEGS, i(95853)),			-- Breeches of the Haunted Forest
						}),
					},
				}),
				-- #endif
				n(RAID_NORMAL_VENDOR, {
					provider = { "n", 70346 },	-- Ao Pye <Shado-Pan Assault Quartermaster>
					coord = { 38.0, 64.6, TOWNLONG_STEPPES },
					groups = {
						cl(WARRIOR, {
							-- DPS
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95330)),	-- Helmet of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95334)),	-- Pauldrons of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95331)),	-- Battleplate of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95332)),	-- Gauntlets of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95333)),	-- Legplates of the Last Mogu

							-- Tank
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95337)),	-- Faceguard of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95339)),	-- Shoulderguards of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95335)),	-- Chestguard of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95336)),	-- Handguards of the Last Mogu
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95338)),	-- Legguards of the Last Mogu
						}),
						cl(PALADIN, {
							-- DPS
							tokencost(TOKENS.NORMAL.CONQUEROR.HELM, i(95282)),	-- Lightning Emperor's Helmet
							tokencost(TOKENS.NORMAL.CONQUEROR.SHOULDERS, i(95284)),	-- Lightning Emperor's Pauldrons
							tokencost(TOKENS.NORMAL.CONQUEROR.CHEST, i(95280)),	-- Lightning Emperor's Battleplate
							tokencost(TOKENS.NORMAL.CONQUEROR.GAUNTLETS, i(95281)),	-- Lightning Emperor's Gauntlets
							tokencost(TOKENS.NORMAL.CONQUEROR.LEGS, i(95283)),	-- Lightning Emperor's Legplates

							-- Healer
							tokencost(TOKENS.NORMAL.CONQUEROR.HELM, i(95287)),	-- Lightning Emperor's Headguard
							tokencost(TOKENS.NORMAL.CONQUEROR.SHOULDERS, i(95289)),	-- Lightning Emperor's Mantle
							tokencost(TOKENS.NORMAL.CONQUEROR.CHEST, i(95285)),	-- Lightning Emperor's Breastplate
							tokencost(TOKENS.NORMAL.CONQUEROR.GAUNTLETS, i(95286)),	-- Lightning Emperor's Gloves
							tokencost(TOKENS.NORMAL.CONQUEROR.LEGS, i(95288)),	-- Lightning Emperor's Greaves

							-- Tank
							tokencost(TOKENS.NORMAL.CONQUEROR.HELM, i(95292)),	-- Lightning Emperor's Faceguard
							tokencost(TOKENS.NORMAL.CONQUEROR.SHOULDERS, i(95294)),	-- Lightning Emperor's Shoulderguards
							tokencost(TOKENS.NORMAL.CONQUEROR.CHEST, i(95290)),	-- Lightning Emperor's Chestguard
							tokencost(TOKENS.NORMAL.CONQUEROR.GAUNTLETS, i(95291)),	-- Lightning Emperor's Handguards
							tokencost(TOKENS.NORMAL.CONQUEROR.LEGS, i(95293)),	-- Lightning Emperor's Legguards
						}),
						cl(DEATHKNIGHT, {
							-- DPS
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95227)),			-- Helmet of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95229)),	-- Pauldrons of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95225)),	-- Breastplate of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95226)),	-- Gauntlets of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95228)),			-- Greaves of the All-Consuming Maw

							-- Tank
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95232)),			-- Faceguard of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95234)),	-- Shoulderguards of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95230)),	-- Chestguard of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95231)),	-- Handguards of the All-Consuming Maw
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95233)),			-- Legguards of the All-Consuming Maw
						}),
						cl(HUNTER, {
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95257)),	-- Saurok Stalker's Headguard
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95259)),	-- Saurok Stalker's Spaulders
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95255)),	-- Saurok Stalker's Tunic
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95256)),	-- Saurok Stalker's Gloves
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95258)),	-- Saurok Stalker's Legguards
						}),
						cl(ROGUE, {
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95307)),			-- Nine-Tailed Helmet
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95309)),	-- Nine-Tailed Spaulders
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95305)),	-- Nine-Tailed Tunic
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95306)),	-- Nine-Tailed Gloves
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95308)),			-- Nine-Tailed Legguards
						}),
						cl(PRIEST, {
							-- DPS
							tokencost(TOKENS.NORMAL.CONQUEROR.HELM, i(95301)),	-- Hood of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.SHOULDERS, i(95304)),	-- Shoulderguards of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.CHEST, i(95303)),	-- Raiment of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.GAUNTLETS, i(95300)),	-- Gloves of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.LEGS, i(95302)),	-- Leggings of the Exorcist

							-- Healer
							tokencost(TOKENS.NORMAL.CONQUEROR.HELM, i(95296)),	-- Cowl of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.SHOULDERS, i(95299)),	-- Mantle of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.CHEST, i(95298)),	-- Robes of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.GAUNTLETS, i(95295)),	-- Handwraps of the Exorcist
							tokencost(TOKENS.NORMAL.CONQUEROR.LEGS, i(95297)),	-- Legwraps of the Exorcist
						}),
						cl(SHAMAN, {
							-- DPS (Enhance)
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95317)),	-- Helmet of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95319)),	-- Spaulders of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95315)),	-- Cuirass of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95316)),	-- Grips of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95318)),	-- Legguards of the Witch Doctor

							-- DPS (Elemental)
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95322)),	-- Headpiece of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95324)),	-- Shoulderwraps of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95320)),	-- Hauberk of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95321)),	-- Gloves of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95323)),	-- Kilt of the Witch Doctor

							-- Healer
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95312)),	-- Faceguard of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95314)),	-- Mantle of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95310)),	-- Tunic of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95311)),	-- Handwraps of the Witch Doctor
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95313)),	-- Legwraps of the Witch Doctor
						}),
						cl(MAGE, {
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95261)),			-- Hood of the Chromatic Hydra
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95264)),	-- Mantle of the Chromatic Hydra
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95263)),	-- Robes of the Chromatic Hydra
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95260)),	-- Gloves of the Chromatic Hydra
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95262)),			-- Leggings of the Chromatic Hydra
						}),
						cl(MONK, {
							-- DPS
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95267)),	-- Fire-Charm Headpiece
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95269)),	-- Fire-Charm Spaulders
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95265)),	-- Fire-Charm Tunic
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95266)),	-- Fire-Charm Grips
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95268)),	-- Fire-Charm Leggings

							-- Healer
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95271)),	-- Fire-Charm Helm
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95274)),	-- Fire-Charm Mantle
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95273)),	-- Fire-Charm Vest
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95270)),	-- Fire-Charm Handwraps
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95272)),	-- Fire-Charm Legwraps

							-- Tank
							tokencost(TOKENS.NORMAL.PROTECTOR.HELM, i(95277)),	-- Fire-Charm Crown
							tokencost(TOKENS.NORMAL.PROTECTOR.SHOULDERS, i(95279)),	-- Fire-Charm Shoulderguards
							tokencost(TOKENS.NORMAL.PROTECTOR.CHEST, i(95275)),	-- Fire-Charm Chestguard
							tokencost(TOKENS.NORMAL.PROTECTOR.GAUNTLETS, i(95276)),	-- Fire-Charm Gauntlets
							tokencost(TOKENS.NORMAL.PROTECTOR.LEGS, i(95278)),	-- Fire-Charm Legguards
						}),
						cl(WARLOCK, {
							tokencost(TOKENS.NORMAL.CONQUEROR.HELM, i(95326)),	-- Hood of the Thousandfold Hells
							tokencost(TOKENS.NORMAL.CONQUEROR.SHOULDERS, i(95329)),	-- Mantle of the Thousandfold Hells
							tokencost(TOKENS.NORMAL.CONQUEROR.CHEST, i(95328)),	-- Robes of the Thousandfold Hells
							tokencost(TOKENS.NORMAL.CONQUEROR.GAUNTLETS, i(95325)),	-- Gloves of the Thousandfold Hells
							tokencost(TOKENS.NORMAL.CONQUEROR.LEGS, i(95327)),	-- Leggings of the Thousandfold Hells
						}),
						cl(DRUID, {
							-- DPS (Boomkin)
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95246)),			-- Cover of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95249)),	-- Shoulderwraps of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95248)),	-- Vestment of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95245)),	-- Gloves of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95247)),			-- Leggings of the Haunted Forest

							-- DPS (Feral)
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95237)),			-- Headpiece of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95239)),	-- Spaulders of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95235)),	-- Raiment of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95236)),	-- Grips of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95238)),			-- Legguards of the Haunted Forest

							-- Healer
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95241)),			-- Helm of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95244)),	-- Mantle of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95243)),	-- Robes of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95240)),	-- Handwraps of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95242)),			-- Legwraps of the Haunted Forest

							-- Tank
							tokencost(TOKENS.NORMAL.VANQUISHER.HELM, i(95252)),			-- Headguard of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.SHOULDERS, i(95254)),	-- Shoulderguards of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.CHEST, i(95250)),	-- Tunic of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.GAUNTLETS, i(95251)),	-- Handguards of the Haunted Forest
							tokencost(TOKENS.NORMAL.VANQUISHER.LEGS, i(95253)),			-- Breeches of the Haunted Forest
						}),
					},
				}),
				n(RAID_HEROIC_VENDOR, {
					provider = { "n", 70346 },	-- Ao Pye <Shado-Pan Assault Quartermaster>
					coord = { 38.0, 64.6, TOWNLONG_STEPPES },
					groups = {
						cl(WARRIOR, {
							-- DPS
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96730)),	-- Helmet of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96734)),	-- Pauldrons of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96731)),	-- Battleplate of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96732)),	-- Gauntlets of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96733)),	-- Legplates of the Last Mogu

							-- Tank
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96737)),	-- Faceguard of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96739)),	-- Shoulderguards of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96735)),	-- Chestguard of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96736)),	-- Handguards of the Last Mogu
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96738)),	-- Legguards of the Last Mogu
						}),
						cl(PALADIN, {
							-- DPS
							tokencost(TOKENS.HEROIC.CONQUEROR.HELM, i(96656)),	-- Lightning Emperor's Helmet
							tokencost(TOKENS.HEROIC.CONQUEROR.SHOULDERS, i(96658)),	-- Lightning Emperor's Pauldrons
							tokencost(TOKENS.HEROIC.CONQUEROR.CHEST, i(96654)),	-- Lightning Emperor's Battleplate
							tokencost(TOKENS.HEROIC.CONQUEROR.GAUNTLETS, i(96655)),	-- Lightning Emperor's Gauntlets
							tokencost(TOKENS.HEROIC.CONQUEROR.LEGS, i(96657)),	-- Lightning Emperor's Legplates

							-- Healer
							tokencost(TOKENS.HEROIC.CONQUEROR.HELM, i(96661)),	-- Lightning Emperor's Headguard
							tokencost(TOKENS.HEROIC.CONQUEROR.SHOULDERS, i(96663)),	-- Lightning Emperor's Mantle
							tokencost(TOKENS.HEROIC.CONQUEROR.CHEST, i(96659)),	-- Lightning Emperor's Breastplate
							tokencost(TOKENS.HEROIC.CONQUEROR.GAUNTLETS, i(96660)),	-- Lightning Emperor's Gloves
							tokencost(TOKENS.HEROIC.CONQUEROR.LEGS, i(96662)),	-- Lightning Emperor's Greaves

							-- Tank
							tokencost(TOKENS.HEROIC.CONQUEROR.HELM, i(96666)),	-- Lightning Emperor's Faceguard
							tokencost(TOKENS.HEROIC.CONQUEROR.SHOULDERS, i(96668)),	-- Lightning Emperor's Shoulderguards
							tokencost(TOKENS.HEROIC.CONQUEROR.CHEST, i(96664)),	-- Lightning Emperor's Chestguard
							tokencost(TOKENS.HEROIC.CONQUEROR.GAUNTLETS, i(96665)),	-- Lightning Emperor's Handguards
							tokencost(TOKENS.HEROIC.CONQUEROR.LEGS, i(96667)),	-- Lightning Emperor's Legguards
						}),
						cl(DEATHKNIGHT, {
							-- DPS
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96571)),			-- Helmet of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96573)),	-- Pauldrons of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96569)),	-- Breastplate of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96570)),	-- Gauntlets of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96572)),			-- Greaves of the All-Consuming Maw

							-- Tank
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96576)),			-- Faceguard of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96578)),	-- Shoulderguards of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96574)),	-- Chestguard of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96575)),	-- Handguards of the All-Consuming Maw
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96577)),			-- Legguards of the All-Consuming Maw
						}),
						cl(HUNTER, {
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96628)),	-- Saurok Stalker's Headguard
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96630)),	-- Saurok Stalker's Spaulders
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96626)),	-- Saurok Stalker's Tunic
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96627)),	-- Saurok Stalker's Gloves
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96629)),	-- Saurok Stalker's Legguards
						}),
						cl(ROGUE, {
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96681)),			-- Nine-Tailed Helmet
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96683)),	-- Nine-Tailed Spaulders
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96679)),	-- Nine-Tailed Tunic
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96680)),	-- Nine-Tailed Gloves
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96682)),			-- Nine-Tailed Legguards
						}),
						cl(PRIEST, {
							-- DPS
							tokencost(TOKENS.HEROIC.CONQUEROR.HELM, i(96675)),	-- Hood of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.SHOULDERS, i(96678)),	-- Shoulderguards of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.CHEST, i(96677)),	-- Raiment of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.GAUNTLETS, i(96674)),	-- Gloves of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.LEGS, i(96676)),	-- Leggings of the Exorcist

							-- Healer
							tokencost(TOKENS.HEROIC.CONQUEROR.HELM, i(96670)),	-- Cowl of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.SHOULDERS, i(96673)),	-- Mantle of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.CHEST, i(96672)),	-- Robes of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.GAUNTLETS, i(96669)),	-- Handwraps of the Exorcist
							tokencost(TOKENS.HEROIC.CONQUEROR.LEGS, i(96671)),	-- Legwraps of the Exorcist
						}),
						cl(SHAMAN, {
							-- DPS (Enhance)
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96691)),	-- Helmet of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96693)),	-- Spaulders of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96689)),	-- Cuirass of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96690)),	-- Grips of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96692)),	-- Legguards of the Witch Doctor

							-- DPS (Elemental)
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96696)),	-- Headpiece of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96698)),	-- Shoulderwraps of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96694)),	-- Hauberk of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96695)),	-- Gloves of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96697)),	-- Kilt of the Witch Doctor

							-- Healer
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96686)),	-- Faceguard of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96688)),	-- Mantle of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96684)),	-- Tunic of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96685)),	-- Handwraps of the Witch Doctor
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96687)),	-- Legwraps of the Witch Doctor
						}),
						cl(MAGE, {
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96635)),			-- Hood of the Chromatic Hydra
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96638)),	-- Mantle of the Chromatic Hydra
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96637)),	-- Robes of the Chromatic Hydra
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96634)),	-- Gloves of the Chromatic Hydra
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96636)),			-- Leggings of the Chromatic Hydra
						}),
						cl(MONK, {
							-- DPS
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96641)),	-- Fire-Charm Headpiece
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96643)),	-- Fire-Charm Spaulders
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96639)),	-- Fire-Charm Tunic
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96640)),	-- Fire-Charm Grips
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96642)),	-- Fire-Charm Leggings

							-- Healer
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96645)),	-- Fire-Charm Helm
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96648)),	-- Fire-Charm Mantle
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96647)),	-- Fire-Charm Vest
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96644)),	-- Fire-Charm Handwraps
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96646)),	-- Fire-Charm Legwraps

							-- Tank
							tokencost(TOKENS.HEROIC.PROTECTOR.HELM, i(96651)),	-- Fire-Charm Crown
							tokencost(TOKENS.HEROIC.PROTECTOR.SHOULDERS, i(96653)),	-- Fire-Charm Shoulderguards
							tokencost(TOKENS.HEROIC.PROTECTOR.CHEST, i(96649)),	-- Fire-Charm Chestguard
							tokencost(TOKENS.HEROIC.PROTECTOR.GAUNTLETS, i(96650)),	-- Fire-Charm Gauntlets
							tokencost(TOKENS.HEROIC.PROTECTOR.LEGS, i(96652)),	-- Fire-Charm Legguards
						}),
						cl(WARLOCK, {
							tokencost(TOKENS.HEROIC.CONQUEROR.HELM, i(96726)),	-- Hood of the Thousandfold Hells
							tokencost(TOKENS.HEROIC.CONQUEROR.SHOULDERS, i(96729)),	-- Mantle of the Thousandfold Hells
							tokencost(TOKENS.HEROIC.CONQUEROR.CHEST, i(96728)),	-- Robes of the Thousandfold Hells
							tokencost(TOKENS.HEROIC.CONQUEROR.GAUNTLETS, i(96725)),	-- Gloves of the Thousandfold Hells
							tokencost(TOKENS.HEROIC.CONQUEROR.LEGS, i(96727)),	-- Leggings of the Thousandfold Hells
						}),
						cl(DRUID, {
							-- DPS (Boomkin)
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96590)),			-- Cover of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96593)),	-- Shoulderwraps of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96592)),	-- Vestment of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96589)),	-- Gloves of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96591)),			-- Leggings of the Haunted Forest

							-- DPS (Feral)
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96581)),			-- Headpiece of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96583)),	-- Spaulders of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96579)),	-- Raiment of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96580)),	-- Grips of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96582)),			-- Legguards of the Haunted Forest

							-- Healer
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96585)),			-- Helm of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96588)),	-- Mantle of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96587)),	-- Robes of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96584)),	-- Handwraps of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96586)),			-- Legwraps of the Haunted Forest

							-- Tank
							tokencost(TOKENS.HEROIC.VANQUISHER.HELM, i(96596)),			-- Headguard of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.SHOULDERS, i(96598)),	-- Shoulderguards of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.CHEST, i(96594)),	-- Tunic of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.GAUNTLETS, i(96595)),	-- Handguards of the Haunted Forest
							tokencost(TOKENS.HEROIC.VANQUISHER.LEGS, i(96597)),			-- Breeches of the Haunted Forest
						}),
					},
				}),
			}),
			d(DIFFICULTY.LEGACY_RAID.MULTI.ALL, {
				-- #if AFTER 6.0.1
				crs = { 80633 },	-- Lorewalker Han <Raid Finder Storyteller>
				coord = { 83.0, 30.6, VALE_OF_ETERNAL_BLOSSOMS },
				-- #endif
				groups = {
					n(COMMON_BOSS_DROPS, sharedData({ timeline = { ADDED_5_2_0, REMOVED_6_0_2 } }, {
						i(94593),	-- Secrets of the Empire
						i(94594),	-- Titan Runestone
					})),
					n(ZONE_DROPS, {
						i(98136, {	-- Gastropod Shell (TOY!)
							description = GO_UP_AND_GIVE_THIS_MOB_A_BIG_DESCRIPTION,
							crs = { 68220 },	-- Gastropod
						}),
						i(94125, {	-- Living Sandling (PET!)
							crs = { 69944 },	-- Sand Elemental
						}),
					}),
					e(827, {	-- Jin'rokh the Breaker
						crs = { 69465 },	-- Jin'rokh the Breaker
					}),
					e(819, {	-- Horridon
						crs = { 68476 },	-- Horridon
						groups = {
							i(94574),	-- Pygmy Direhorn (PET!)
						},
					}),
					e(816, {	-- Council of Elders
						crs = {
							69131,	-- Frost King Malakk
							69132,	-- High Priestess Mar'li
							69134,	-- Kazra'jin
							69078,	-- Sul the Sandcrawler
						},
					}),
					e(825, {	-- Tortos
						crs = { 67977 },	-- Tortos
						groups = {
							i(98132, {	-- Shado-Pan Geyser Gun (TOY!)
								description = MUST_OBTAIN_STACKS_OF_SPRAY_WATER_FROM_THE_DESCRIPTION,
								timeline = { ADDED_5_3_0 },
							}),
						},
					}),
					e(821, {	-- Megaera
						crs = {
							70248,	-- Arcane Head <Head of Megaera>
							70212,	-- Flaming Head <Head of Megaera>
							70235,	-- Frozen Head <Head of Megaera>
							68065,	-- Megaera <Terror of the Depths>
							70247,	-- Venomous Head <Head of Megaera>
						},
					}),
					e(828, {	-- Ji-Kun
						crs = { 69712 },	-- Ji-Kun
						groups = {
							i(94835),	-- Ji-Kun Hatchling (PET!)
						},
					}),
					e(818, {	-- Durumu the Forgotten
						crs = { 68036 },	-- Durumu the Forgotten
						groups = {
							header(HEADERS.Item, 212750, {	-- Grimoire of the Ancient Observer
								description = QUEUE_FOR_HALLS_OF_FLESH_SHAPING_LFR_AT_DESCRIPTION,
								cost = {{"i",211949,1}},	-- Durumu's Glass Pupil
								timeline = { ADDED_10_2_5 },
								groups = {
									o(420873, {	-- Ritual Book
										i(212750),	-- Grimoire of the Ancient Observer (CI!)
									}),
								},
							}),
							i(211949, {	-- Durumu's Glass Pupil
								timeline = { ADDED_10_2_5 },
								classes = { WARLOCK },
							}),
						},
					}),
					e(820, {	-- Primordius
						crs = { 69017 },	-- Primordius
						groups = {
							-- #if AFTER 8.0.1
							-- CRIEVE NOTE: This item used to be a Normal/Heroic pet only, unlike its counterpart Living Fluid which was only LFR. (and still is)
							i(97960, {	-- Viscous Horror (PET!)
								timeline = { ADDED_5_3_0 },
							}),
							-- #endif
						},
					}),
					e(824, {	-- Animus
						crs = {
							69756,	-- Anima Orb
							69427,	-- Dark Animus
						},
						groups = {
							i(94152),	-- Son of Animus (PET!)
						},
					}),
					e(817, {	-- Iron Qon
						crs = {
							68081,	-- Dam'ren <The Frozen Sage>
							68078,	-- Iron Qon <Master of Quilen>
							68080,	-- Quet'zal <The Stormcaller>
							68079,	-- Ro'shak <The Molten Flare>
						},
					}),
					e(829, {	-- Twin Empyreans
						crs = {
							68904,	-- Suen <Mistress of Anger>
							68905,	-- Lu'lin <Mistress of Solitude>
						},
					}),
					e(832, {	-- Lei Shen
						crs = { 68397 },	-- Lei Shen
						groups = {
							i(94867),	-- Heart of the Thunder King
						},
					}),
				},
			}),
			-- #if NOT ANYCLASSIC
			d(DIFFICULTY.LEGACY_RAID.FINDER, {
				-- #if AFTER 6.0.1
				crs = { 80633 },	-- Lorewalker Han <Raid Finder Storyteller>
				coord = { 83.0, 30.6, VALE_OF_ETERNAL_BLOSSOMS },
				-- #endif
				groups = {
					i(95343, {	-- Treasures of the Thunder
						description = THIS_ITEM_IS_AWARDED_AS_A_CONSOLATION_PRIZE_354E5_DESCRIPTION,
						timeline = { ADDED_5_0_4, REMOVED_8_0_1 },
						sym = {MOP_SYM_PETS},
						groups = {
							i(95972),	-- Abandoned Zandalari Arrowlinks
							i(95976),	-- Abandoned Zandalari Bucklebreaker
							i(95961),	-- Abandoned Zandalari Firecord
							i(95975),	-- Abandoned Zandalari Goreplate
							i(95974),	-- Abandoned Zandalari Greatbelt
							i(95971),	-- Abandoned Zandalari Moonstrap
							i(95962),	-- Abandoned Zandalari Shadowgirdle
							i(95970),	-- Abandoned Zandalari Silentbelt
							i(95973),	-- Abandoned Zandalari Waterchain
							i(95979),	-- Columnbreaker Stompers
							i(95966),	-- Deeproot Treads
							i(95965),	-- Home-Warding Slippers
							i(95978),	-- Locksmasher Greaves
							i(95958),	-- Necklace of the Terra-Cotta Archer
							i(95964),	-- Necklace of the Terra-Cotta Invoker
							i(95969),	-- Necklace of the Terra-Cotta Mender
							i(95980),	-- Necklace of the Terra-Cotta Protector
							i(95977),	-- Necklace of the Terra-Cotta Vanquisher
							i(95960),	-- Scalehide Spurs
							i(95963),	-- Silentflame Sandals
							i(95959),	-- Spiderweb Tabi
							i(95967),	-- Spiritbound Boots
							i(95968),	-- Vaultwalker Sabatons
						},
					}),
					n(COMMON_BOSS_DROPS, {
						description = THESE_CAN_DROP_FROM_ANY_OF_THE_BOSSES_E50A5_DESCRIPTION,
						crs = {
							69465,	-- Jin'rokh the Breaker
							68476,	-- Horridon
							69131,	-- Frost King Malakk
							69132,	-- High Priestess Mar'li
							69134,	-- Kazra'jin
							69078,	-- Sul the Sandcrawler
							67977,	-- Tortos
							70212,	-- Flaming Head
							70247,	-- Venomous Head
							70235,	-- Frozen Head
							68065,	-- Megaera
							69712,	-- Ji-Kun
							68036,	-- Durumu the Forgotten
							69017,	-- Primordius
							69427,	-- Dark Animus
							68078,	-- Iron Qon
							68079,	-- Ro'shak
							68080,	-- Quet'zal
							68081,	-- Dam'ren
							68904,	-- Suen <Mistress of Anger>
							68905,	-- Lu'lin <Mistress of Solitude>
							68397,	-- Lei Shen
						},
						groups = {
							i(95870),	-- Abandoned Spaulders of Arrowflight
							i(95871),	-- Abandoned Spaulders of Renewal
							i(95877),	-- Bo-Ris, Horror in the Night
							i(95862),	-- Darkwood Spiritstaff
							i(95876),	-- Do-tharak, the Swordbreaker
							i(95868),	-- Forgotten Mantle of the Moon
							i(95869),	-- Forgotten Mantle of the Sun
							i(95860),	-- Fyn's Flickering Dagger
							i(95875),	-- Greatsword of Frozen Hells
							i(95858),	-- Invocation of the Dawn
							i(95867),	-- Jerthud, Graceful Hand of the Savior
							i(95863),	-- Lost Shoulders of Fire
							i(95864),	-- Lost Shoulders of Healing
							i(95865),	-- Lost Shoulders of Fluidity
							i(95859),	-- Miracoran, the Vehement Chord
							i(95866),	-- Nadagast's Exsanguinator
							i(95872),	-- Reconstructed Holy Shoulderplates
							i(95873),	-- Reconstructed Furious Shoulderplates
							i(95874),	-- Reconstructed Bloody Shoulderplates
							i(97129),	-- Tia-Tia, the Scything Star
							i(95878),	-- Visage of the Doomed
							i(95861),	-- Zeeg's Ancient Kegsmasher
						},
					}),
					header(HEADERS.Achievement, 8069, {	-- Last Stand of the Zandalari
						e(827, {	-- Jin'rokh the Breaker
							crs = { 69465 },	-- Jin'rokh the Breaker
							groups = {
								i(95635),	-- Al'set's Tormented Leggings
								i(95631),	-- Bracers of Constant Implosion
								i(95630),	-- Chestplate of Violent Detonation
								i(95629),	-- Cloudbreaker Greatbelt
								i(95639),	-- Drape of Booming Nights
								i(95636),	-- Fissure-Split Shoulderwraps
								i(95643),	-- Ghostbinder Greatboots
								i(95642),	-- Infinitely Conducting Bracers
								i(95644),	-- Ionized Yojamban Carapace
								i(95633),	-- Jin'rokh's Soulcrystal
								i(95638),	-- Jin'rokh's Dreamshard
								i(95634),	-- Lightningweaver Gauntlets
								i(95626),	-- Lightning-Eye Hood
								i(95625),	-- Renataki's Soul Charm
								i(95637),	-- Robes of Static Bursts
								i(95624),	-- Sign of the Bloodied God
								i(95640),	-- Soulblade of the Breaking Storm
								i(95627),	-- Spearman's Jingling Leggings
								i(95628),	-- Static-Shot Shoulderguards
								i(95632),	-- Worldbreaker's Stormscythe
							},
						}),
						e(819, {	-- Horridon
							crs = { 68476 },	-- Horridon
							groups = {
								i(95664),	-- Armplates of the Vanquished Abomination
								i(95648),	-- Bindings of Multiplicative Strikes
								i(95651),	-- Bloodlord's Bloodsoaked Legplates
								i(95657),	-- Dinomancer's Spiritbinding Spire
								i(95655),	-- Flamecaster's Burning Crown
								i(95650),	-- Frozen Warlord's Bracers
								i(95653),	-- Horn-Rimmed Doomcloak
								i(95641),	-- Horridon's Last Gasp
								i(95658),	-- Horridon's Tusk Fragment
								i(95647),	-- Jalak's Maelstrom Staff
								i(95663),	-- Legguards of Scintillating Scales
								i(95659),	-- Petrified Eye of the Basilisk
								i(95652),	-- Puncture-Proof Greathelm
								i(95661),	-- Roots of Rampaging Earth
								i(95654),	-- Spark of Zandalar
								i(95662),	-- Spaulders of Dinomancy
								i(95649),	-- Sul'lithuz Sandmail
								i(95646),	-- Talisman of Living Poison
								i(95656),	-- Vaccinator's Armwraps
								i(95660),	-- Venomlord's Totemic Wand
								i(95645),	-- Wastewalker's Sandblasted Drape
							},
						}),
						e(816, {	-- Council of Elders
							crs = {
								69131,	-- Frost King Malakk
								69132,	-- High Priestess Mar'li
								69134,	-- Kazra'jin
								69078,	-- Sul the Sandcrawler
							},
							groups = {
								i(95856),	-- Gauntlets of the Crackling Conqueror
								i(95857),	-- Gauntlets of the Crackling Protector
								i(95855),	-- Gauntlets of the Crackling Vanquisher
								i(95670),	-- Amun-Thoth, Sul's Spiritrending Talons
								i(95665),	-- Bad Juju
								i(95677),	-- Fortitude of the Zandalari
								i(95672),	-- Gaze of Gara'jal
								i(95666),	-- Kura-Kura, Kazra'jin's Skullcleaver
								i(95673),	-- Loa-Ridden Bracers
								i(95667),	-- Mar'li's Bloodstained Sandals
								i(95674),	-- Overloaded Bladebreaker Cuirass
								i(95671),	-- Robes of Treacherous Ground
								i(95676),	-- Talisman of Angry Spirits
								i(95669),	-- Wushoolay's Final Choice
								i(95668),	-- Zandalari Robes of the Final Rite
								i(95675),	-- Zerat, Malakk's Soulburning Greatsword
							},
						}),
					}),
					header(HEADERS.Achievement, 8070, {	-- Forgotten Depths
						e(825, {	-- Tortos
							crs = { 67977 },	-- Tortos
							groups = {
								i(95685),	-- Amulet of the Primal Turtle
								i(95688),	-- Azure Shell Bracers
								i(95681),	-- Beady-Eye Bracers
								i(95687),	-- Beakbreaker Greatcloak
								i(95690),	-- Crystal-Claw Gloves
								i(95680),	-- Grips of Vampiric Cruelty
								i(95682),	-- Quakestompers
								i(95696),	-- Refreshing Abalone Girdle
								i(95694),	-- Robes of Concussive Shocks
								i(95679),	-- Rockfall Ribwraps
								i(95678),	-- Shattered Tortoiseshell Longbow
								i(95686),	-- Shellsplitter Greataxe
								i(95684),	-- Shell-Coated Wristplates
								i(95691),	-- Shimmershell Cape
								i(95683),	-- Shoulderguards of Centripetal Destruction
								i(95695),	-- Spaulders of Quaking Fear
								i(95689),	-- Stonegaze Hood
								i(95692),	-- Tortos' Discarded Shell
								i(95697),	-- Tortos' Shellseizers
								i(95693),	-- Vampire Bat-Hide Bracers
							},
						}),
						e(821, {	-- Megaera
							crs = {
								70252,	-- Arcane Head <Head of Megaera>
								70212,	-- Flaming Head <Head of Megaera>
								70235,	-- Frozen Head <Head of Megaera>
								70247,	-- Venomous Head <Head of Megaera>
							},
							groups = {
								i(95711),	-- Breath of the Hydra
								i(95715),	-- Chain of Consuming Magic
								i(95710),	-- Fetish of the Hydra
								i(95708),	-- Frostborn Wristwraps
								i(95707),	-- Gleaming-Eye Shoulderpads
								i(95701),	-- Grips of Cinderflesh
								i(95713),	-- Hood of Smoldering Flesh
								i(95705),	-- Hydraskull Choker
								i(95716),	-- Ice-Scored Treads
								i(95712),	-- Inscribed Bag of Hydra-Spawn
								i(95714),	-- Links of the Bifurcated Tongue
								i(95698),	-- Megaera's Poisoned Fang
								i(95709),	-- Megaera's Shining Eye
								i(95702),	-- Plated Toothbreaker Girdle
								i(95700),	-- Poisonblood Bladeshoulders
								i(95699),	-- Quadra-Head Brooch
								i(95703),	-- Rot-Proof Greatplate
								i(95706),	-- Sandals of Arcane Fury
								i(95704),	-- Spinescale Seal
							},
						}),
						e(828, {	-- Ji-Kun
							crs = { 69712 },	-- Ji-Kun
							groups = {
								i(95888),	-- Leggings of the Crackling Conqueror
								i(95889),	-- Leggings of the Crackling Protector
								i(95887),	-- Leggings of the Crackling Vanquisher
								i(95718),	-- Cord of Cacophonous Cawing
								i(95723),	-- Crown of Potentiated Birth
								i(95725),	-- Egg-Shard Grips
								i(95726),	-- Fabled Feather of Ji-Kun
								i(95721),	-- Featherflight Belt
								i(95720),	-- Giorgio's Caduceus of Pure Moods
								i(95722),	-- Grasp of the Ruthless Mother
								i(95727),	-- Ji-Kun's Rising Winds
								i(95717),	-- Pinionfeather Greatcloak
								i(95719),	-- Robe of Midnight Down
								i(95724),	-- Talonrender Chestplate
							},
						}),
					}),
					header(HEADERS.Achievement, 8071, {	-- Halls of Flesh-Shaping
						e(818, {	-- Durumu the Forgotten
							crs = { 68036 },	-- Durumu the Forgotten
							groups = {
								i(95731),	-- Aberrant Chestguard of Torment
								i(95735),	-- Artery Rippers
								i(95732),	-- Caustic Spike Bracers
								i(95740),	-- Chilblain Spaulders
								i(95729),	-- Crimson Bloom Legguards
								i(95741),	-- Deadly Glare Cape
								i(95728),	-- Durumu's Baleful Gaze
								i(95742),	-- Durumu's Captive Eyeball
								i(95737),	-- Durumu's Severed Tentacle
								i(95746),	-- Iceshatter Gauntlets
								i(95739),	-- Leggings of Pulsing Blood
								i(95733),	-- Legplates of the Dark Parasite
								i(95747),	-- Legplates of Re-Emergence
								i(95738),	-- Lifedrainer's Sordid Grip
								i(95730),	-- Links of the Disintegrator
								i(95736),	-- Reinforced Mirror-Sheen Cloak
								i(95743),	-- Ritual Dagger of the Mind's Eye
								i(95744),	-- Sandals of the Starving Eye
								i(95734),	-- Treads of the Blind Eye
								i(95745),	-- Vein-Cover Bracers
							},
						}),
						e(820, {	-- Primordius
							crs = { 69017 },	-- Primordius
							groups = {
								i(97959, {	-- Living Fluid (PET!)
									description = THIS_ONLY_DROPS_IN_LFR_DESCRIPTION,
									timeline = { ADDED_5_3_0 },
								}),
								i(95758),	-- Acid-Spine Bonemace
								i(95756),	-- Band of the Scaled Tyrant
								i(95753),	-- Black Blood Legplates
								i(95766),	-- Bonemender Bracers
								i(95750),	-- Bracers of Mutagenic Fervor
								i(95762),	-- Bracers of Fragile Bone
								i(95765),	-- Clear-Mind Helm
								i(95749),	-- Gloves of Cushioned Air
								i(95768),	-- Greatshield of the Gloaming
								i(95760),	-- Helix-Breaker Gloves
								i(95755),	-- Hydra-Scale Bloodcloak
								i(95761),	-- Leggings of Ebon Veins
								i(95764),	-- Leggings of the Malformed Sapling
								i(95754),	-- Metabolically Boosted Shoulderplates
								i(95752),	-- Pathogenic Gauntlets
								i(95757),	-- Primordius' Talisman of Rage
								i(95759),	-- Robes of Mutagenic Blood
								i(95767),	-- Spaulders of Primordial Growth
								i(95763),	-- Stolen Relic of Zuldazar
								i(95751),	-- Synapse-String Handguards
								i(95748),	-- Talisman of Bloodlust
							},
						}),
						e(824, {	-- Dark Animus
							crs = {
								69756,	-- Anima Orb
								69427,	-- Dark Animus
							},
							groups = {
								i(95823),	-- Chest of the Crackling Conqueror
								i(95824),	-- Chest of the Crackling Protector
								i(95822),	-- Chest of the Crackling Vanquisher
								i(95776),	-- Anima-Ringed Fingers
								i(95774),	-- Athame of the Sanguine Ritual
								i(95772),	-- Cha-Ye's Essence of Brilliance
								i(95773),	-- Constantly Accelerating Cloak
								i(95778),	-- Crown of the Golden Golem
								i(95779),	-- Delicate Vial of the Sanguinaire
								i(95769),	-- Gore-Soaked Gear
								i(95770),	-- Hand of the Dark Animus
								i(95771),	-- Hood of the Crimson Wake
								i(95777),	-- Matter-Swapped Legplates
								i(95775),	-- Worldbinder Leggings
							},
						}),
					}),
					header(HEADERS.Achievement, 8072, {	-- Pinnacle of Storms
						e(817, {	-- Iron Qon
							crs = {
								68081,	-- Dam'ren <The Frozen Sage>
								68078,	-- Iron Qon <Master of Quilen>
								68080,	-- Quet'zal <The Stormcaller>
								68079,	-- Ro'shak <The Molten Flare>
							},
							groups = {
								i(95956),	-- Shoulders of the Crackling Conqueror
								i(95957),	-- Shoulders of the Crackling Protector
								i(95955),	-- Shoulders of the Crackling Vanquisher
								i(95784),	-- Dam'ren's Frozen Footguards
								i(95780),	-- Iron Qon's Boot Knife
								i(95786),	-- Orb of Arcing Lightning
								i(95790),	-- Qon's Flaming Scimitar
								i(95782),	-- Quet'zal's Crackling Cord
								i(95789),	-- Rein-Binder's Fists
								i(95785),	-- Ro'shak's Remembrance
								i(95788),	-- Ro'shak's Molten Chain
								i(95783),	-- Saddle-Scarred Leggings
								i(95787),	-- Spurs of the Storm Cavalry
								i(95781),	-- Voice of the Quilen
							},
						}),
						e(829, {	-- Twin Empyreans
							crs = {
								68904,	-- Suen <Mistress of Anger>
								68905,	-- Lu'lin <Mistress of Solitude>
							},
							groups = {
								i(95880),	-- Helm of the Crackling Conqueror
								i(95881),	-- Helm of the Crackling Protector
								i(95879),	-- Helm of the Crackling Vanquisher
								i(95796),	-- Bracers of the Midnight Comet
								i(95801),	-- Fingers of the Night
								i(95799),	-- Gaze of the Twins
								i(95797),	-- Girdle of Night and Day
								i(95800),	-- Moonjade Necklace
								i(95793),	-- Passionfire Choker
								i(95792),	-- Robes of the Moon Lotus
								i(95794),	-- Shield of Twinned Despair
								i(95795),	-- Suen-Wo, Spire of the Falling Sun
								i(95798),	-- Tidal Force Treads
								i(95791),	-- Wu-Lai, Bladed Fan of the Consorts
							},
						}),
						e(832, {	-- Lei Shen
							crs = { 68397 },	-- Lei Shen
							groups = {
								i(95805),	-- Conduit-Breaker Chain Leggings
								i(95806),	-- Doomed Crown of Lei Shen
								i(95804),	-- Fusion Slasher Chestguard
								i(95813),	-- Gloves of the Maimed Vizier
								i(95819),	-- Grips of Slicing Electricity
								i(95820),	-- Leggings of the Violent Gale
								i(95807),	-- Legplates of the Lightning Throne
								i(95808),	-- Legplates of Whipping Ionization
								i(95812),	-- Legwraps of Cardinality
								i(95818),	-- Lei Shen's Orb of Command
								i(95821),	-- Lei Shen's Grounded Carapace
								i(95817),	-- Lightning-Imbued Chalice
								i(95802),	-- Rune of Re-Origination
								i(95803),	-- Shan-Dun, Breaker of Hope
								i(95811),	-- Soul Barrier
								i(95816),	-- Soul Prism of Lei Shen
								i(95815),	-- Torall, Rod of the Shattered Throne
								i(95810),	-- Ultimate Protection of the Emperor
								i(95814),	-- Unerring Vision of Lei Shen
								i(95809),	-- Uroe, Harbinger of Terror
							},
						}),
					}),
				},
			}),
			-- #endif
			d(DIFFICULTY.LEGACY_RAID.MULTI.NORMAL_HEROIC, {
				i(97153, {	-- Spoils of the Thunder King
					description = AWARDED_FROM_COMPLETING_THE_WEEKLY_RAID_QUEST_THIS_DESCRIPTION,
					groups = {
						i(95215),	-- Abandoned Zandalari Bucklebreaker
						i(95202),	-- Necklace of the Terra-Cotta Archer
						i(95203),	-- Necklace of the Terra-Cotta Invoker
						i(95204),	-- Necklace of the Terra-Cotta Mender
						i(95206),	-- Necklace of the Terra-Cotta Protector
						i(95219),	-- Spiderweb Tabi
						i(94295),	-- Primal Egg
					},
				}),
				n(QUESTS, sharedData({
					isWeekly = true,
					groups = {
						i(97153),	-- Spoils of the Thunder King
					},
				}, {
					q(32711, {	-- Agony and Anima
						provider = { "n", 70243 },	-- Archritualist Kelada
						groups = {
							objective(1, {	-- 0/1 Archritualist Kelada slain
								provider = { "n", 70243 },	-- Archritualist Kelada
							}),
						},
					}),
					q(32716, {	-- Eyes of the Thunder King
						qgs = {
							70249,	-- Focused Eye
							70238,	-- Unblinking Eye
						},
						groups = {
							objective(1, {	-- 0/2 Unblinking Eye slain
								provider = { "n", 70238 },	-- Unblinking Eye
							}),
							objective(2, {	-- 0/2 Focused Eye slain
								provider = { "n", 70249 },	-- Focused Eye
							}),
						},
					}),
					q(32715, {	-- Requiem for a Queen
						provider = { "n", 70440 },	-- Monara <The Last Queen>
						groups = {
							objective(1, {	-- 0/1 Monara slain
								provider = { "n", 70440 },	-- Monara <The Last Queen>
							}),
						},
					}),
					q(32713, {	-- Rocks Fall, People Die
						provider = { "n", 70430 },	-- Rocky Horror
						groups = {
							objective(1, {	-- 0/1 Rocky Horror slain
								provider = { "n", 70430 },	-- Rocky Horror
							}),
						},
					}),
					q(32710, {	-- Something Fouls is Afoot
						provider = { "n", 70429 },	-- Flesh'rok the Diseased <Primordial Saurok Horror>
						groups = {
							objective(1, {	-- 0/1 Flesh'rok the Diseased slain
								provider = { "n", 70429 },	-- Flesh'rok the Diseased <Primordial Saurok Horror>
							}),
						},
					}),
					q(32714, {	-- Taming the Tempest
						provider = { "n", 70276 },	-- No'ku Stormsayer <Lord of Tempest>
						groups = {
							objective(1, {	-- 0/1 No'ku Stormsayer slain
								provider = { "n", 70276 },	-- No'ku Stormsayer <Lord of Tempest>
							}),
						},
					}),
					q(32712, {	-- Zao'cho the Wicked
						provider = { "n", 69843 },	-- Zao'cho <The Emperor's Shield>
						groups = {
							objective(1, {	-- 0/1 Zao'cho slain
								provider = { "n", 69843 },	-- Zao'cho <The Emperor's Shield>
							}),
						},
					}),
				})),
				n(ZONE_DROPS, {
					i(95207),	-- Abandoned Zandalari Firecord
					i(95208),	-- Abandoned Zandalari Shadowgirdle
					i(95209),	-- Abandoned Zandalari Silentbelt
					i(95210),	-- Abandoned Zandalari Moonstrap
					i(95211),	-- Abandoned Zandalari Arrowlinks
					i(95212),	-- Abandoned Zandalari Waterchain
					i(95213),	-- Abandoned Zandalari Greatbelt
					i(95214),	-- Abandoned Zandalari Goreplate
					i(95215),	-- Abandoned Zandalari Bucklebreaker
					i(95218),	-- Columnbreaker Stompers
					i(95221),	-- Deeproot Treads
					i(95224),	-- Home-Warding Slippers
					i(95217),	-- Locksmasher Greaves
					i(95202),	-- Necklace of the Terra-Cotta Archer
					i(95203),	-- Necklace of the Terra-Cotta Invoker
					i(95204),	-- Necklace of the Terra-Cotta Mender
					i(95205),	-- Necklace of the Terra-Cotta Vanquisher
					i(95206),	-- Necklace of the Terra-Cotta Protector
					i(95220),	-- Scalehide Spurs
					i(95223),	-- Silentflame Sandals
					i(95219),	-- Spiderweb Tabi
					i(95222),	-- Spiritbound Boots
					i(95216),	-- Vaultwalker Sabatons
					n(THUNDERFORGED, {
						i(96333),	-- Abandoned Zandalari Firecord
						i(96334),	-- Abandoned Zandalari Shadowgirdle
						i(96342),	-- Abandoned Zandalari Silentbelt
						i(96343),	-- Abandoned Zandalari Moonstrap
						i(96344),	-- Abandoned Zandalari Arrowlinks
						i(96345),	-- Abandoned Zandalari Waterchain
						i(96346),	-- Abandoned Zandalari Greatbelt
						i(96347),	-- Abandoned Zandalari Goreplate
						i(96348),	-- Abandoned Zandalari Bucklebreaker
						i(96351),	-- Columnbreaker Stompers
						i(96338),	-- Deeproot Treads
						i(96337),	-- Home-Warding Slippers
						i(96350),	-- Locksmasher Greaves
						i(96330),	-- Necklace of the Terra-Cotta Archer
						i(96336),	-- Necklace of the Terra-Cotta Invoker
						i(96341),	-- Necklace of the Terra-Cotta Mender
						i(96349),	-- Necklace of the Terra-Cotta Vanquisher
						i(96352),	-- Necklace of the Terra-Cotta Protector
						i(96332),	-- Scalehide Spurs
						i(96335),	-- Silentflame Sandals
						i(96331),	-- Spiderweb Tabi
						i(96339),	-- Spiritbound Boots
						i(96340),	-- Vaultwalker Sabatons
					}),
				}),
				e(827, {	-- Jin'rokh the Breaker
					crs = { 69465 },	-- Jin'rokh the Breaker
					groups = {
						ach(8094),	-- Lightning Overload
					},
				}),
				e(819, {	-- Horridon
					crs = { 68476 },	-- Horridon
					groups = {
						ach(8038),	-- Cretaceous Collector
						i(93666),	-- Spawn of Horridon (MOUNT!)
					},
				}),
				e(816, {	-- Council of Elders
					crs = {
						69131,	-- Frost King Malakk
						69132,	-- High Priestess Mar'li
						69134,	-- Kazra'jin
						69078,	-- Sul the Sandcrawler
					},
					groups = {
						ach(8073),	-- Cage Match
					},
				}),
				e(825, {	-- Tortos
					crs = { 67977 },	-- Tortos
					groups = {
						ach(8077),	-- One-Up
					},
				}),
				e(821, {	-- Megaera
					crs = {
						70248,	-- Arcane Head <Head of Megaera>
						70212,	-- Flaming Head <Head of Megaera>
						70235,	-- Frozen Head <Head of Megaera>
						68065,	-- Megaera <Terror of the Depths>
						70247,	-- Venomous Head <Head of Megaera>
					},
					groups = {
						ach(8082, {	-- Head Case
							crit(22744, {	-- Flaming
								crs = { 70212 },
							}),
							crit(22746, {	-- Frozen
								crs = { 70235 },
							}),
							crit(22747, {	-- Venomous
								crs = { 70247 },
							}),
						}),
					},
				}),
				e(828, {	-- Ji-Kun
					crs = { 69712 },	-- Ji-Kun
					groups = {
						ach(8097),	-- Soft Hands
						i(95059),	-- Clutch of Ji-Kun (MOUNT!)
					},
				}),
				e(818, {	-- Durumu the Forgotten
					crs = { 68036 },	-- Durumu the Forgotten
					groups = {
						ach(8098),	-- You Said Crossing the Streams Was Bad
					},
				}),
				e(820, {	-- Primordius
					crs = { 69017 },	-- Primordius
					groups = {
						ach(8037),	-- Genetically Unmodified Organism
						-- #if BEFORE 8.0.1
						-- CRIEVE NOTE: This item used to be a Normal/Heroic pet only, unlike its counterpart Living Fluid which was only LFR. (and still is)
						i(97960, {	-- Viscous Horror (PET!)
							timeline = { ADDED_5_3_0 },
						}),
						-- #endif
					},
				}),
				e(824, {	-- Animus
					crs = {
						69756,	-- Anima Orb
						69427,	-- Dark Animus
					},
					groups = {
						ach(8081, {	-- Ritualist Who?
							crit(22765, {	-- Aridian
								cr = 69726,
							}),
							crit(22766, {	-- Auton
								cr = 69718,
							}),
							crit(22767, {	-- Bandril
								cr = 69728,
							}),
							crit(22768, {	-- Drahvin
								cr = 69727,
							}),
							crit(22769, {	-- Drashig
								cr = 69731,
							}),
							crit(22770, {	-- Fendahl
								cr = 69734,
							}),
							crit(22771, {	-- Gond
								cr = 69729,
							}),
							crit(22772, {	-- Jagaroth
								cr = 69721,
							}),
							crit(22773, {	-- Kroll
								cr = 69710,
							}),
							crit(22774, {	-- Kitling
								cr = 69716,
							}),
							crit(22775, {	-- Malus
								cr = 69733,
							}),
							crit(22776, {	-- Mandrel
								cr = 69737,
							}),
							crit(22777, {	-- Megara
								cr = 69719,
							}),
							crit(22778, {	-- Morok
								cr = 69722,
							}),
							crit(22779, {	-- Ogri
								cr = 69735,
							}),
							crit(22780, {	-- Ogron
								cr = 69730,
							}),
							crit(22781, {	-- Rill
								cr = 69725,
							}),
							crit(22782, {	-- Rutan
								cr = 69736,
							}),
							crit(22783, {	-- Sirian
								cr = 69720,
							}),
							crit(22784, {	-- Tetrap
								cr = 69738,
							}),
							crit(22785, {	-- Thal
								cr = 69709,
							}),
							crit(22786, {	-- Voord
								cr = 69723,
							}),
							crit(22787, {	-- Wirrn
								cr = 69732,
							}),
							crit(22788, {	-- Xeron
								cr = 69724,
							}),
						}),
					},
				}),
				e(817, {	-- Iron Qon
					crs = {
						68081,	-- Dam'ren <The Frozen Sage>
						68078,	-- Iron Qon <Master of Quilen>
						68080,	-- Quet'zal <The Stormcaller>
						68079,	-- Ro'shak <The Molten Flare>
					},
					groups = {
						ach(8087, {	-- Can't Touch This
							crit(22791),	-- Burning Cinders
							crit(22792),	-- Frozen Blood
							crit(22793),	-- Storm Cloud
							crit(22794),	-- Frozen Solid!
							crit(22795),	-- Rushing Winds
						}),
					},
				}),
				e(829, {	-- Twin Empyreans
					crs = {
						68904,	-- Suen <Mistress of Anger>
						68905,	-- Lu'lin <Mistress of Solitude>
					},
					groups = {
						ach(8086),	-- From Dusk 'til Dawn
					},
				}),
				e(832, {	-- Lei Shen
					crs = { 68397 },	-- Lei Shen
					groups = {
						ach(8249, {	-- Ahead of the Curve: Lei Shen
							timeline = { REMOVED_5_4_0 },
							-- #if MOP
							OnUpdate = CUTTING_EDGE_ONUPDATE,
							-- #endif
						}),
						ach(8090, {	-- A Complete Circuit
							crit(22797),	-- Static Shock Conduit Disabled First
							crit(22996),	-- Diffusion Chain Conduit Disabled First
							crit(22997),	-- Overcharge Conduit Disabled First
							crit(22998),	-- Bouncing Bolt Conduit Disabled First
						}),
					},
				}),
			}),
			d(DIFFICULTY.LEGACY_RAID.MULTI.NORMAL, {
				ignoreBonus = true,
				groups = {
					n(COMMON_BOSS_DROPS, {
						description = THESE_CAN_DROP_FROM_ANY_OF_THE_BOSSES_E50A5_DESCRIPTION,
						crs = {
							69465,	-- Jin'rokh the Breaker
							68476,	-- Horridon
							69131,	-- Frost King Malakk
							69132,	-- High Priestess Mar'li
							69134,	-- Kazra'jin
							69078,	-- Sul the Sandcrawler
							67977,	-- Tortos
							70248,	-- Arcane Head
							70212,	-- Flaming Head
							70235,	-- Frozen Head
							68065,	-- Megaera
							70247,	-- Venomous Head
							69712,	-- Ji-Kun
							68036,	-- Durumu the Forgotten
							69017,	-- Primordius
							69427,	-- Dark Animus
							68078,	-- Iron Qon
							68079,	-- Ro'shak
							68080,	-- Quet'zal
							68081,	-- Dam'ren
							68904,	-- Suen <Mistress of Anger>
							68905,	-- Lu'lin <Mistress of Solitude>
							68397,	-- Lei Shen
						},
						groups = {
							i(95060),	-- Abandoned Spaulders of Arrowflight
							i(95064),	-- Abandoned Spaulders of Renewal
							i(95498),	-- Bo-Ris, Horror in the Night
							i(95507),	-- Darkwood Spiritstaff
							i(95502),	-- Do-tharak, the Swordbreaker
							i(95062),	-- Forgotten Mantle of the Sun
							i(95065),	-- Forgotten Mantle of the Moon
							i(95501),	-- Fyn's Flickering Dagger
							i(95505),	-- Greatsword of Frozen Hells
							i(95499),	-- Invocation of the Dawn
							i(95500),	-- Jerthud, Graceful Hand of the Savior
							i(95061),	-- Lost Shoulders of Fire
							i(95066),	-- Lost Shoulders of Healing
							i(95067),	-- Lost Shoulders of Fluidity
							i(95503),	-- Miracoran, the Vehement Chord
							i(95506),	-- Nadagast's Exsanguinator
							i(95063),	-- Reconstructed Furious Shoulderplates
							i(95068),	-- Reconstructed Bloody Shoulderplates
							i(95069),	-- Reconstructed Holy Shoulderplates
							i(97126),	-- Tia-Tia, the Scything Star
							i(95516),	-- Visage of the Doomed
							i(95504),	-- Zeeg's Ancient Kegsmasher
							n(THUNDERFORGED, {
								i(96242),	-- Abandoned Spaulders of Arrowflight
								i(96243),	-- Abandoned Spaulders of Renewal
								i(96249),	-- Bo-Ris, Horror in the Night
								i(96234),	-- Darkwood Spiritstaff
								i(96248),	-- Do-tharak, the Swordbreaker
								i(96240),	-- Forgotten Mantle of the Moon
								i(96241),	-- Forgotten Mantle of the Sun
								i(96232),	-- Fyn's Flickering Dagger
								i(96247),	-- Greatsword of Frozen Hells
								i(96230),	-- Invocation of the Dawn
								i(96239),	-- Jerthud, Graceful Hand of the Savior
								i(96235),	-- Lost Shoulders of Fire
								i(96236),	-- Lost Shoulders of Healing
								i(96237),	-- Lost Shoulders of Fluidity
								i(96231),	-- Miracoran, the Vehement Chord
								i(96238),	-- Nadagast's Exsanguinator
								i(96244),	-- Reconstructed Holy Shoulderplates
								i(96245),	-- Reconstructed Furious Shoulderplates
								i(96246),	-- Reconstructed Bloody Shoulderplates
								i(97128),	-- Tia-Tia, the Scything Star
								i(96250),	-- Visage of the Doomed
								i(96233),	-- Zeeg's Ancient Kegsmasher
							}),
						},
					}),
					e(827, {	-- Jin'rokh the Breaker
						crs = { 69465 },	-- Jin'rokh the Breaker
						groups = {
							i(94739),	-- Al'set's Tormented Leggings
							i(94727),	-- Bracers of Constant Implosion
							i(94723),	-- Chestplate of Violent Detonation
							i(94726),	-- Cloudbreaker Greatbelt
							i(94735),	-- Drape of Booming Nights
							i(94733),	-- Fissure-Split Shoulderwraps
							i(94736),	-- Ghostbinder Greatboots
							i(94732),	-- Infinitely Conducting Bracers
							i(94734),	-- Ionized Yojamban Carapace
							i(94729),	-- Jin'rokh's Soulcrystal
							i(94738),	-- Jin'rokh's Dreamshard
							i(94737),	-- Lightningweaver Gauntlets
							i(94724),	-- Lightning-Eye Hood
							i(94512),	-- Renataki's Soul Charm
							i(94731),	-- Robes of Static Bursts
							i(95510),	-- Sign of the Bloodied God
							i(94730),	-- Soulblade of the Breaking Storm
							i(94728),	-- Spearman's Jingling Leggings
							i(94725),	-- Static-Shot Shoulderguards
							i(94722),	-- Worldbreaker's Stormscythe
							n(THUNDERFORGED, {
								i(96007),	-- Al'set's Tormented Leggings
								i(96003),	-- Bracers of Constant Implosion
								i(96002),	-- Chestplate of Violent Detonation
								i(96001),	-- Cloudbreaker Greatbelt
								i(96011),	-- Drape of Booming Nights
								i(96008),	-- Fissure-Split Shoulderwraps
								i(96015),	-- Ghostbinder Greatboots
								i(96014),	-- Infinitely Conducting Bracers
								i(96016),	-- Ionized Yojamban Carapace
								i(96005),	-- Jin'rokh's Soulcrystal
								i(96010),	-- Jin'rokh's Dreamshard
								i(96006),	-- Lightningweaver Gauntlets
								i(95998),	-- Lightning-Eye Hood
								i(95997),	-- Renataki's Soul Charm
								i(96009),	-- Robes of Static Bursts
								i(95996),	-- Sign of the Bloodied God
								i(96012),	-- Soulblade of the Breaking Storm
								i(95999),	-- Spearman's Jingling Leggings
								i(96000),	-- Static-Shot Shoulderguards
								i(96004),	-- Worldbreaker's Stormscythe
							}),
						},
					}),
					e(819, {	-- Horridon
						crs = { 68476 },	-- Horridon
						groups = {
							i(94751),	-- Armplates of the Vanquished Abomination
							i(94743),	-- Bindings of Multiplicative Strikes
							i(94747),	-- Bloodlord's Bloodsoaked Legplates
							i(94749),	-- Dinomancer's Spiritbinding Spire
							i(94752),	-- Flamecaster's Burning Crown
							i(94742),	-- Frozen Warlord's Bracers
							i(94745),	-- Horn-Rimmed Doomcloak
							i(94514),	-- Horridon's Last Gasp
							i(94754),	-- Horridon's Tusk Fragment
							i(94740),	-- Jalak's Maelstrom Staff
							i(94975),	-- Legguards of Scintillating Scales
							i(95514),	-- Petrified Eye of the Basilisk
							i(94744),	-- Puncture-Proof Greathelm
							i(94756),	-- Roots of Rampaging Earth
							i(94526),	-- Spark of Zandalar
							i(94753),	-- Spaulders of Dinomancy
							i(94741),	-- Sul'lithuz Sandmail
							i(94746),	-- Talisman of Living Poison
							i(94750),	-- Vaccinator's Armwraps
							i(94755),	-- Venomlord's Totemic Wand
							i(94748),	-- Wastewalker's Sandblasted Drape
							n(THUNDERFORGED, {
								i(96036),	-- Armplates of the Vanquished Abomination
								i(96020),	-- Bindings of Multiplicative Strikes
								i(96023),	-- Bloodlord's Bloodsoaked Legplates
								i(96029),	-- Dinomancer's Spiritbinding Spire
								i(96027),	-- Flamecaster's Burning Crown
								i(96022),	-- Frozen Warlord's Bracers
								i(96025),	-- Horn-Rimmed Doomcloak
								i(96013),	-- Horridon's Last Gasp
								i(96030),	-- Horridon's Tusk Fragment
								i(96019),	-- Jalak's Maelstrom Staff
								i(96035),	-- Legguards of Scintillating Scales
								i(96031),	-- Petrified Eye of the Basilisk
								i(96024),	-- Puncture-Proof Greathelm
								i(96033),	-- Roots of Rampaging Earth
								i(96026),	-- Spark of Zandalar
								i(96034),	-- Spaulders of Dinomancy
								i(96021),	-- Sul'lithuz Sandmail
								i(96018),	-- Talisman of Living Poison
								i(96028),	-- Vaccinator's Armwraps
								i(96032),	-- Venomlord's Totemic Wand
								i(96017),	-- Wastewalker's Sandblasted Drape
							}),
						},
					}),
					e(816, {	-- Council of Elders
						crs = {
							69131,	-- Frost King Malakk
							69132,	-- High Priestess Mar'li
							69134,	-- Kazra'jin
							69078,	-- Sul the Sandcrawler
						},
						groups = {
							i(95575),	-- Gauntlets of the Crackling Conqueror
							i(95580),	-- Gauntlets of the Crackling Protector
							i(95570),	-- Gauntlets of the Crackling Vanquisher
							i(94760),	-- Amun-Thoth, Sul's Spiritrending Talons
							i(94523),	-- Bad Juju
							i(94516),	-- Fortitude of the Zandalari
							i(94763),	-- Gaze of Gara'jal
							i(94759),	-- Kura-Kura, Kazra'jin's Skullcleaver
							i(94767),	-- Loa-Ridden Bracers
							i(94762),	-- Mar'li's Bloodstained Sandals
							i(94764),	-- Overloaded Bladebreaker Cuirass
							i(94765),	-- Robes of Treacherous Ground
							i(94766),	-- Talisman of Angry Spirits
							i(94513),	-- Wushoolay's Final Choice
							i(94761),	-- Zandalari Robes of the Final Rite
							i(94758),	-- Zerat, Malakk's Soulburning Greatsword
							n(THUNDERFORGED, {
								i(96042),	-- Amun-Thoth, Sul's Spiritrending Talons
								i(96037),	-- Bad Juju
								i(96049),	-- Fortitude of the Zandalari
								i(96044),	-- Gaze of Gara'jal
								i(96038),	-- Kura-Kura, Kazra'jin's Skullcleaver
								i(96045),	-- Loa-Ridden Bracers
								i(96039),	-- Mar'li's Bloodstained Sandals
								i(96046),	-- Overloaded Bladebreaker Cuirass
								i(96043),	-- Robes of Treacherous Ground
								i(96048),	-- Talisman of Angry Spirits
								i(96041),	-- Wushoolay's Final Choice
								i(96040),	-- Zandalari Robes of the Final Rite
								i(96047),	-- Zerat, Malakk's Soulburning Greatsword
							}),
						},
					}),
					e(825, {	-- Tortos
						crs = { 67977 },	-- Tortos
						groups = {
							i(94776),	-- Amulet of the Primal Turtle
							i(94781),	-- Azure Shell Bracers
							i(94775),	-- Beady-Eye Bracers
							i(94774),	-- Beakbreaker Greatcloak
							i(94780),	-- Crystal-Claw Gloves
							i(94777),	-- Grips of Vampiric Cruelty
							i(94772),	-- Quakestompers
							i(94784),	-- Refreshing Abalone Girdle
							i(94779),	-- Robes of Concussive Shocks
							i(94770),	-- Rockfall Ribwraps
							i(94769),	-- Shattered Tortoiseshell Longbow
							i(94768),	-- Shellsplitter Greataxe
							i(94771),	-- Shell-Coated Wristplates
							i(94785),	-- Shimmershell Cape
							i(94773),	-- Shoulderguards of Centripetal Destruction
							i(94783),	-- Spaulders of Quaking Fear
							i(94782),	-- Stonegaze Hood
							i(94778),	-- Tortos' Discarded Shell
							i(94787),	-- Tortos' Shellseizers
							i(94786),	-- Vampire Bat-Hide Bracers
							n(THUNDERFORGED, {
								i(96057),	-- Amulet of the Primal Turtle
								i(96060),	-- Azure Shell Bracers
								i(96053),	-- Beady-Eye Bracers
								i(96059),	-- Beakbreaker Greatcloak
								i(96062),	-- Crystal-Claw Gloves
								i(96052),	-- Grips of Vampiric Cruelty
								i(96054),	-- Quakestompers
								i(96068),	-- Refreshing Abalone Girdle
								i(96066),	-- Robes of Concussive Shocks
								i(96051),	-- Rockfall Ribwraps
								i(96050),	-- Shattered Tortoiseshell Longbow
								i(96058),	-- Shellsplitter Greataxe
								i(96056),	-- Shell-Coated Wristplates
								i(96063),	-- Shimmershell Cape
								i(96055),	-- Shoulderguards of Centripetal Destruction
								i(96067),	-- Spaulders of Quaking Fear
								i(96061),	-- Stonegaze Hood
								i(96064),	-- Tortos' Discarded Shell
								i(96069),	-- Tortos' Shellseizers
								i(96065),	-- Vampire Bat-Hide Bracers
							}),
						},
					}),
					e(821, {	-- Megaera
						crs = {
							70248,	-- Arcane Head <Head of Megaera>
							70212,	-- Flaming Head <Head of Megaera>
							70235,	-- Frozen Head <Head of Megaera>
							68065,	-- Megaera <Terror of the Depths>
							70247,	-- Venomous Head <Head of Megaera>
						},
						groups = {
							i(94521),	-- Breath of the Hydra
							i(94797),	-- Chain of Consuming Magic
							i(94796),	-- Fetish of the Hydra
							i(94804),	-- Frostborn Wristwraps
							i(94801),	-- Gleaming-Eye Shoulderpads
							i(94790),	-- Grips of Cinderflesh
							i(94800),	-- Hood of Smoldering Flesh
							i(94793),	-- Hydraskull Choker
							i(94798),	-- Ice-Scored Treads
							i(94520),	-- Inscribed Bag of Hydra-Spawn
							i(94802),	-- Links of the Bifurcated Tongue
							i(94788),	-- Megaera's Poisoned Fang
							i(94803),	-- Megaera's Shining Eye
							i(94792),	-- Plated Toothbreaker Girdle
							i(94791),	-- Poisonblood Bladeshoulders
							i(94794),	-- Quadra-Head Brooch
							i(94789),	-- Rot-Proof Greatplate
							i(94799),	-- Sandals of Arcane Fury
							i(94795),	-- Spinescale Seal
							n(THUNDERFORGED, {
								i(96083),	-- Breath of the Hydra
								i(96087),	-- Chain of Consuming Magic
								i(96082),	-- Fetish of the Hydra
								i(96080),	-- Frostborn Wristwraps
								i(96079),	-- Gleaming-Eye Shoulderpads
								i(96073),	-- Grips of Cinderflesh
								i(96085),	-- Hood of Smoldering Flesh
								i(96077),	-- Hydraskull Choker
								i(96088),	-- Ice-Scored Treads
								i(96084),	-- Inscribed Bag of Hydra-Spawn
								i(96086),	-- Links of the Bifurcated Tongue
								i(96070),	-- Megaera's Poisoned Fang
								i(96081),	-- Megaera's Shining Eye
								i(96074),	-- Plated Toothbreaker Girdle
								i(96072),	-- Poisonblood Bladeshoulders
								i(96071),	-- Quadra-Head Brooch
								i(96075),	-- Rot-Proof Greatplate
								i(96078),	-- Sandals of Arcane Fury
								i(96076),	-- Spinescale Seal
							}),
						},
					}),
					e(828, {	-- Ji-Kun
						crs = { 69712 },	-- Ji-Kun
						groups = {
							i(95576),	-- Leggings of the Crackling Conqueror
							i(95581),	-- Leggings of the Crackling Protector
							i(95572),	-- Leggings of the Crackling Vanquisher
							i(94813),	-- Cord of Cacophonous Cawing
							i(94809),	-- Crown of Potentiated Birth
							i(94807),	-- Egg-Shard Grips
							i(94515),	-- Fabled Feather of Ji-Kun
							i(94811),	-- Featherflight Belt
							i(94805),	-- Giorgio's Caduceus of Pure Moods
							i(94808),	-- Grasp of the Ruthless Mother
							i(94527),	-- Ji-Kun's Rising Winds
							i(94812),	-- Pinionfeather Greatcloak
							i(94806),	-- Robe of Midnight Down
							i(94810),	-- Talonrender Chestplate
							n(THUNDERFORGED, {
								i(96090),	-- Cord of Cacophonous Cawing
								i(96095),	-- Crown of Potentiated Birth
								i(96097),	-- Egg-Shard Grips
								i(96098),	-- Fabled Feather of Ji-Kun
								i(96093),	-- Featherflight Belt
								i(96092),	-- Giorgio's Caduceus of Pure Moods
								i(96094),	-- Grasp of the Ruthless Mother
								i(96099),	-- Ji-Kun's Rising Winds
								i(96089),	-- Pinionfeather Greatcloak
								i(96091),	-- Robe of Midnight Down
								i(96096),	-- Talonrender Chestplate
							}),
						},
					}),
					e(818, {	-- Durumu the Forgotten
						crs = { 68036 },	-- Durumu the Forgotten
						groups = {
							i(94818),	-- Aberrant Chestguard of Torment
							i(94821),	-- Artery Rippers
							i(94820),	-- Caustic Spike Bracers
							i(94928),	-- Chilblain Spaulders
							i(94816),	-- Crimson Bloom Legguards
							i(94929),	-- Deadly Glare Cape
							i(94814),	-- Durumu's Baleful Gaze
							i(94931),	-- Durumu's Captive Eyeball
							i(95511),	-- Durumu's Severed Tentacle
							i(94924),	-- Iceshatter Gauntlets
							i(94923),	-- Leggings of Pulsing Blood
							i(94815),	-- Legplates of the Dark Parasite
							i(94930),	-- Legplates of Re-Emergence
							i(94925),	-- Lifedrainer's Sordid Grip
							i(94819),	-- Links of the Disintegrator
							i(94822),	-- Reinforced Mirror-Sheen Cloak
							i(94922),	-- Ritual Dagger of the Mind's Eye
							i(94927),	-- Sandals of the Starving Eye
							i(94817),	-- Treads of the Blind Eye
							i(94926),	-- Vein-Cover Bracers
							n(THUNDERFORGED, {
								i(96103),	-- Aberrant Chestguard of Torment
								i(96107),	-- Artery Rippers
								i(96104),	-- Caustic Spike Bracers
								i(96112),	-- Chilblain Spaulders
								i(96101),	-- Crimson Bloom Legguards
								i(96113),	-- Deadly Glare Cape
								i(96100),	-- Durumu's Baleful Gaze
								i(96109),	-- Durumu's Severed Tentacle
								i(96114),	-- Durumu's Captive Eyeball
								i(96118),	-- Iceshatter Gauntlets
								i(96111),	-- Leggings of Pulsing Blood
								i(96105),	-- Legplates of the Dark Parasite
								i(96119),	-- Legplates of Re-Emergence
								i(96110),	-- Lifedrainer's Sordid Grip
								i(96102),	-- Links of the Disintegrator
								i(96108),	-- Reinforced Mirror-Sheen Cloak
								i(96115),	-- Ritual Dagger of the Mind's Eye
								i(96116),	-- Sandals of the Starving Eye
								i(96106),	-- Treads of the Blind Eye
								i(96117),	-- Vein-Cover Bracers
							}),
						},
					}),
					e(820, {	-- Primordius
						crs = { 69017 },	-- Primordius
						groups = {
							i(94937),	-- Acid-Spine Bonemace
							i(95513),	-- Band of the Scaled Tyrant
							i(94944),	-- Black Blood Legplates
							i(94952),	-- Bonemender Bracers
							i(94940),	-- Bracers of Mutagenic Fervor
							i(94948),	-- Bracers of Fragile Bone
							i(94949),	-- Clear-Mind Helm
							i(94939),	-- Gloves of Cushioned Air
							i(94945),	-- Greatshield of the Gloaming
							i(94947),	-- Helix-Breaker Gloves
							i(94942),	-- Hydra-Scale Bloodcloak
							i(94946),	-- Leggings of the Malformed Sapling
							i(94953),	-- Leggings of Ebon Veins
							i(94941),	-- Metabolically Boosted Shoulderplates
							i(94938),	-- Pathogenic Gauntlets
							i(94519),	-- Primordius' Talisman of Rage
							i(94951),	-- Robes of Mutagenic Blood
							i(94950),	-- Spaulders of Primordial Growth
							i(94525),	-- Stolen Relic of Zuldazar
							i(94943),	-- Synapse-String Handguards
							i(94522),	-- Talisman of Bloodlust
							n(THUNDERFORGED, {
								i(96130),	-- Acid-Spine Bonemace
								i(96128),	-- Band of the Scaled Tyrant
								i(96125),	-- Black Blood Legplates
								i(96138),	-- Bonemender Bracers
								i(96122),	-- Bracers of Mutagenic Fervor
								i(96134),	-- Bracers of Fragile Bone
								i(96137),	-- Clear-Mind Helm
								i(96121),	-- Gloves of Cushioned Air
								i(96140),	-- Greatshield of the Gloaming
								i(96132),	-- Helix-Breaker Gloves
								i(96127),	-- Hydra-Scale Bloodcloak
								i(96133),	-- Leggings of Ebon Veins
								i(96136),	-- Leggings of the Malformed Sapling
								i(96126),	-- Metabolically Boosted Shoulderplates
								i(96124),	-- Pathogenic Gauntlets
								i(96129),	-- Primordius' Talisman of Rage
								i(96131),	-- Robes of Mutagenic Blood
								i(96139),	-- Spaulders of Primordial Growth
								i(96135),	-- Stolen Relic of Zuldazar
								i(96123),	-- Synapse-String Handguards
								i(96120),	-- Talisman of Bloodlust
							}),
						},
					}),
					e(824, {	-- Animus
						crs = {
							69756,	-- Anima Orb
							69427,	-- Dark Animus
						},
						groups = {
							i(95574),	-- Chest of the Crackling Conqueror
							i(95579),	-- Chest of the Crackling Protector
							i(95569),	-- Chest of the Crackling Vanquisher
							i(94957),	-- Anima-Ringed Fingers
							i(94955),	-- Athame of the Sanguine Ritual
							i(94531),	-- Cha-Ye's Essence of Brilliance
							i(94960),	-- Constantly Accelerating Cloak
							i(94958),	-- Crown of the Golden Golem
							i(94518),	-- Delicate Vial of the Sanguinaire
							i(94961),	-- Gore-Soaked Gear
							i(94954),	-- Hand of the Dark Animus
							i(94959),	-- Hood of the Crimson Wake
							i(94956),	-- Matter-Swapped Legplates
							i(94962),	-- Worldbinder Leggings
							n(THUNDERFORGED, {
								i(96148),	-- Anima-Ringed Fingers
								i(96146),	-- Athame of the Sanguine Ritual
								i(96144),	-- Cha-Ye's Essence of Brilliance
								i(96145),	-- Constantly Accelerating Cloak
								i(96150),	-- Crown of the Golden Golem
								i(96151),	-- Delicate Vial of the Sanguinaire
								i(96141),	-- Gore-Soaked Gear
								i(96142),	-- Hand of the Dark Animus
								i(96143),	-- Hood of the Crimson Wake
								i(96149),	-- Matter-Swapped Legplates
								i(96147),	-- Worldbinder Leggings
							}),
						},
					}),
					e(817, {	-- Iron Qon
						crs = {
							68081,	-- Dam'ren <The Frozen Sage>
							68078,	-- Iron Qon <Master of Quilen>
							68080,	-- Quet'zal <The Stormcaller>
							68079,	-- Ro'shak <The Molten Flare>
						},
						groups = {
							i(95578),	-- Shoulders of the Crackling Conqueror
							i(95583),	-- Shoulders of the Crackling Protector
							i(95573),	-- Shoulders of the Crackling Vanquisher
							i(94968),	-- Dam'ren's Frozen Footguards
							i(94971),	-- Iron Qon's Boot Knife
							i(94965),	-- Orb of Arcing Lightning
							i(94964),	-- Qon's Flaming Scimitar
							i(94970),	-- Quet'zal's Crackling Cord
							i(94972),	-- Rein-Binder's Fists
							i(94969),	-- Ro'shak's Molten Chain
							i(95512),	-- Ro'shak's Remembrance
							i(94966),	-- Saddle-Scarred Leggings
							i(94967),	-- Spurs of the Storm Cavalry
							i(94963),	-- Voice of the Quilen
							n(THUNDERFORGED, {
								i(96156),	-- Dam'ren's Frozen Footguards
								i(96152),	-- Iron Qon's Boot Knife
								i(96158),	-- Orb of Arcing Lightning
								i(96162),	-- Qon's Flaming Scimitar
								i(96154),	-- Quet'zal's Crackling Cord
								i(96161),	-- Rein-Binder's Fists
								i(96157),	-- Ro'shak's Remembrance
								i(96160),	-- Ro'shak's Molten Chain
								i(96155),	-- Saddle-Scarred Leggings
								i(96159),	-- Spurs of the Storm Cavalry
								i(96153),	-- Voice of the Quilen
							}),
						},
					}),
					e(829, {	-- Twin Empyreans
						crs = {
							68904,	-- Suen <Mistress of Anger>
							68905,	-- Lu'lin <Mistress of Solitude>
						},
						groups = {
							i(95577),	-- Helm of the Crackling Conqueror
							i(95582),	-- Helm of the Crackling Protector
							i(95571),	-- Helm of the Crackling Vanquisher
							i(94979),	-- Bracers of the Midnight Comet
							i(94757),	-- Fingers of the Night
							i(94529),	-- Gaze of the Twins
							i(94978),	-- Girdle of Night and Day
							i(94981),	-- Moonjade Necklace
							i(94980),	-- Passionfire Choker
							i(94977),	-- Robes of the Moon Lotus
							i(95515),	-- Shield of Twinned Despair
							i(94974),	-- Suen-Wo, Spire of the Falling Sun
							i(94976),	-- Tidal Force Treads
							i(94973),	-- Wu-Lai, Bladed Fan of the Consorts
							n(THUNDERFORGED, {
								i(96168),	-- Bracers of the Midnight Comet
								i(96173),	-- Fingers of the Night
								i(96171),	-- Gaze of the Twins
								i(96169),	-- Girdle of Night and Day
								i(96172),	-- Moonjade Necklace
								i(96165),	-- Passionfire Choker
								i(96164),	-- Robes of the Moon Lotus
								i(96166),	-- Shield of Twinned Despair
								i(96167),	-- Suen-Wo, Spire of the Falling Sun
								i(96170),	-- Tidal Force Treads
								i(96163),	-- Wu-Lai, Bladed Fan of the Consorts
							}),
						},
					}),
					e(832, {	-- Lei Shen
						crs = { 68397 },	-- Lei Shen
						groups = {
							i(94986),	-- Conduit-Breaker Chain Leggings
							i(94984),	-- Doomed Crown of Lei Shen
							i(94987),	-- Fusion Slasher Chestguard
							i(94993),	-- Gloves of the Maimed Vizier
							i(94991),	-- Grips of Slicing Electricity
							i(94992),	-- Leggings of the Violent Gale
							i(94985),	-- Legplates of Whipping Ionization
							i(95535),	-- Legplates of the Lightning Throne
							i(94990),	-- Legwraps of Cardinality
							i(94989),	-- Lei Shen's Grounded Carapace
							i(95473),	-- Lei Shen's Orb of Command
							i(94530),	-- Lightning-Imbued Chalice
							i(94532),	-- Rune of Re-Origination
							i(94983),	-- Shan-Dun, Breaker of Hope
							i(94528),	-- Soul Barrier
							i(94994),	-- Soul Prism of Lei Shen
							i(94988),	-- Torall, Rod of the Shattered Throne
							i(95472),	-- Ultimate Protection of the Emperor
							i(94524),	-- Unerring Vision of Lei Shen
							i(94982),	-- Uroe, Harbinger of Terror
							n(THUNDERFORGED, {
								i(96177),	-- Conduit-Breaker Chain Leggings
								i(96178),	-- Doomed Crown of Lei Shen
								i(96176),	-- Fusion Slasher Chestguard
								i(96185),	-- Gloves of the Maimed Vizier
								i(96191),	-- Grips of Slicing Electricity
								i(96192),	-- Leggings of the Violent Gale
								i(96179),	-- Legplates of the Lightning Throne
								i(96180),	-- Legplates of Whipping Ionization
								i(96184),	-- Legwraps of Cardinality
								i(96190),	-- Lei Shen's Orb of Command
								i(96193),	-- Lei Shen's Grounded Carapace
								i(96189),	-- Lightning-Imbued Chalice
								i(96174),	-- Rune of Re-Origination
								i(96175),	-- Shan-Dun, Breaker of Hope
								i(96183),	-- Soul Barrier
								i(96188),	-- Soul Prism of Lei Shen
								i(96187),	-- Torall, Rod of the Shattered Throne
								i(96182),	-- Ultimate Protection of the Emperor
								i(96186),	-- Unerring Vision of Lei Shen
								i(96181),	-- Uroe, Harbinger of Terror
							}),
						},
					}),
				},
			}),
			d(DIFFICULTY.LEGACY_RAID.MULTI.HEROIC, {
				ignoreBonus = true,
				groups = {
					n(COMMON_BOSS_DROPS, {
						description = THESE_CAN_DROP_FROM_ANY_OF_THE_BOSSES_58F1B_DESCRIPTION,
						crs = {
							69465,	-- Jin'rokh the Breaker
							68476,	-- Horridon
							69131,	-- Frost King Malakk
							69132,	-- High Priestess Mar'li
							69134,	-- Kazra'jin
							69078,	-- Sul the Sandcrawler
							67977,	-- Tortos
							70248,	-- Arcane Head
							70212,	-- Flaming Head
							70235,	-- Frozen Head
							68065,	-- Megaera
							70247,	-- Venomous Head
							69712,	-- Ji-Kun
							68036,	-- Durumu the Forgotten
							69017,	-- Primordius
							69427,	-- Dark Animus
							68078,	-- Iron Qon
							68079,	-- Ro'shak
							68080,	-- Quet'zal
							68081,	-- Dam'ren
							68904,	-- Suen <Mistress of Anger>
							68905,	-- Lu'lin <Mistress of Solitude>
							68397,	-- Lei Shen
						},
						groups = {
							i(96614),	-- Abandoned Spaulders of Arrowflight
							i(96615),	-- Abandoned Spaulders of Renewal
							i(96621),	-- Bo-Ris, Horror in the Night
							i(96606),	-- Darkwood Spiritstaff
							i(96620),	-- Do-tharak, the Swordbreaker
							i(96612),	-- Forgotten Mantle of the Moon
							i(96613),	-- Forgotten Mantle of the Sun
							i(96604),	-- Fyn's Flickering Dagger
							i(96619),	-- Greatsword of Frozen Hells
							i(96602),	-- Invocation of the Dawn
							i(96611),	-- Jerthud, Graceful Hand of the Savior
							i(96607),	-- Lost Shoulders of Fire
							i(96608),	-- Lost Shoulders of Healing
							i(96609),	-- Lost Shoulders of Fluidity
							i(96603),	-- Miracoran, the Vehement Chord
							i(96610),	-- Nadagast's Exsanguinator
							i(96616),	-- Reconstructed Holy Shoulderplates
							i(96617),	-- Reconstructed Furious Shoulderplates
							i(96618),	-- Reconstructed Bloody Shoulderplates
							i(97127),	-- Tia-Tia, the Scything Star
							i(96622),	-- Visage of the Doomed
							i(96605),	-- Zeeg's Ancient Kegsmasher
							n(THUNDERFORGED, {
								i(96986),	-- Abandoned Spaulders of Arrowflight
								i(96987),	-- Abandoned Spaulders of Renewal
								i(96993),	-- Bo-Ris, Horror in the Night
								i(96978),	-- Darkwood Spiritstaff
								i(96992),	-- Do-tharak, the Swordbreaker
								i(96984),	-- Forgotten Mantle of the Moon
								i(96985),	-- Forgotten Mantle of the Sun
								i(96976),	-- Fyn's Flickering Dagger
								i(96991),	-- Greatsword of Frozen Hells
								i(96974),	-- Invocation of the Dawn
								i(96983),	-- Jerthud, Graceful Hand of the Savior
								i(96979),	-- Lost Shoulders of Fire
								i(96980),	-- Lost Shoulders of Healing
								i(96981),	-- Lost Shoulders of Fluidity
								i(96975),	-- Miracoran, the Vehement Chord
								i(96982),	-- Nadagast's Exsanguinator
								i(96988),	-- Reconstructed Holy Shoulderplates
								i(96989),	-- Reconstructed Furious Shoulderplates
								i(96990),	-- Reconstructed Bloody Shoulderplates
								i(97130),	-- Tia-Tia, the Scything Star
								i(96994),	-- Visage of the Doomed
								i(96977),	-- Zeeg's Ancient Kegsmasher
							}),
						},
					}),
					e(827, {	-- Jin'rokh the Breaker
						crs = { 69465 },	-- Jin'rokh the Breaker
						groups = {
							ach(8056),	-- Heroic: Jin'rokh the Breaker
							i(96379),	-- Al'set's Tormented Leggings
							i(96375),	-- Bracers of Constant Implosion
							i(96374),	-- Chestplate of Violent Detonation
							i(96373),	-- Cloudbreaker Greatbelt
							i(96383),	-- Drape of Booming Nights
							i(96380),	-- Fissure-Split Shoulderwraps
							i(96387),	-- Ghostbinder Greatboots
							i(96386),	-- Infinitely Conducting Bracers
							i(96388),	-- Ionized Yojamban Carapace
							i(96377),	-- Jin'rokh's Soulcrystal
							i(96382),	-- Jin'rokh's Dreamshard
							i(96378),	-- Lightningweaver Gauntlets
							i(96370),	-- Lightning-Eye Hood
							i(96369),	-- Renataki's Soul Charm
							i(96381),	-- Robes of Static Bursts
							i(96368),	-- Sign of the Bloodied God
							i(96384),	-- Soulblade of the Breaking Storm
							i(96371),	-- Spearman's Jingling Leggings
							i(96372),	-- Static-Shot Shoulderguards
							i(96376),	-- Worldbreaker's Stormscythe
							n(THUNDERFORGED, {
								i(96751),	-- Al'set's Tormented Leggings
								i(96747),	-- Bracers of Constant Implosion
								i(96746),	-- Chestplate of Violent Detonation
								i(96745),	-- Cloudbreaker Greatbelt
								i(96755),	-- Drape of Booming Nights
								i(96752),	-- Fissure-Split Shoulderwraps
								i(96759),	-- Ghostbinder Greatboots
								i(96758),	-- Infinitely Conducting Bracers
								i(96760),	-- Ionized Yojamban Carapace
								i(96749),	-- Jin'rokh's Soulcrystal
								i(96754),	-- Jin'rokh's Dreamshard
								i(96750),	-- Lightningweaver Gauntlets
								i(96742),	-- Lightning-Eye Hood
								i(96741),	-- Renataki's Soul Charm
								i(96753),	-- Robes of Static Bursts
								i(96740),	-- Sign of the Bloodied God
								i(96756),	-- Soulblade of the Breaking Storm
								i(96743),	-- Spearman's Jingling Leggings
								i(96744),	-- Static-Shot Shoulderguards
								i(96748),	-- Worldbreaker's Stormscythe
							}),
						},
					}),
					e(819, {	-- Horridon
						crs = { 68476 },	-- Horridon
						groups = {
							ach(8057),	-- Heroic: Horridon
							i(96408),	-- Armplates of the Vanquished Abomination
							i(96392),	-- Bindings of Multiplicative Strikes
							i(96395),	-- Bloodlord's Bloodsoaked Legplates
							i(96401),	-- Dinomancer's Spiritbinding Spire
							i(96399),	-- Flamecaster's Burning Crown
							i(96394),	-- Frozen Warlord's Bracers
							i(96397),	-- Horn-Rimmed Doomcloak
							i(96385),	-- Horridon's Last Gasp
							i(96402),	-- Horridon's Tusk Fragment
							i(96391),	-- Jalak's Maelstrom Staff
							i(96407),	-- Legguards of Scintillating Scales
							i(96403),	-- Petrified Eye of the Basilisk
							i(96396),	-- Puncture-Proof Greathelm
							i(96405),	-- Roots of Rampaging Earth
							i(96398),	-- Spark of Zandalar
							i(96406),	-- Spaulders of Dinomancy
							i(96393),	-- Sul'lithuz Sandmail
							i(96390),	-- Talisman of Living Poison
							i(96400),	-- Vaccinator's Armwraps
							i(96404),	-- Venomlord's Totemic Wand
							i(96389),	-- Wastewalker's Sandblasted Drape
							n(THUNDERFORGED, {
								i(96780),	-- Armplates of the Vanquished Abomination
								i(96764),	-- Bindings of Multiplicative Strikes
								i(96767),	-- Bloodlord's Bloodsoaked Legplates
								i(96773),	-- Dinomancer's Spiritbinding Spire
								i(96771),	-- Flamecaster's Burning Crown
								i(96766),	-- Frozen Warlord's Bracers
								i(96769),	-- Horn-Rimmed Doomcloak
								i(96757),	-- Horridon's Last Gasp
								i(96774),	-- Horridon's Tusk Fragment
								i(96763),	-- Jalak's Maelstrom Staff
								i(96779),	-- Legguards of Scintillating Scales
								i(96775),	-- Petrified Eye of the Basilisk
								i(96768),	-- Puncture-Proof Greathelm
								i(96777),	-- Roots of Rampaging Earth
								i(96770),	-- Spark of Zandalar
								i(96778),	-- Spaulders of Dinomancy
								i(96765),	-- Sul'lithuz Sandmail
								i(96762),	-- Talisman of Living Poison
								i(96772),	-- Vaccinator's Armwraps
								i(96776),	-- Venomlord's Totemic Wand
								i(96761),	-- Wastewalker's Sandblasted Drape
							}),
						},
					}),
					e(816, {	-- Council of Elders
						crs = {
							69131,	-- Frost King Malakk
							69132,	-- High Priestess Mar'li
							69134,	-- Kazra'jin
							69078,	-- Sul the Sandcrawler
						},
						groups = {
							ach(8058),	-- Heroic: Council of Elders
							i(96600),	-- Gauntlets of the Crackling Conqueror
							i(96601),	-- Gauntlets of the Crackling Protector
							i(96599),	-- Gauntlets of the Crackling Vanquisher
							i(96414),	-- Amun-Thoth, Sul's Spiritrending Talons
							i(96409),	-- Bad Juju
							i(96421),	-- Fortitude of the Zandalari
							i(96416),	-- Gaze of Gara'jal
							i(96410),	-- Kura-Kura, Kazra'jin's Skullcleaver
							i(96417),	-- Loa-Ridden Bracers
							i(96411),	-- Mar'li's Bloodstained Sandals
							i(96418),	-- Overloaded Bladebreaker Cuirass
							i(96415),	-- Robes of Treacherous Ground
							i(96420),	-- Talisman of Angry Spirits
							i(96413),	-- Wushoolay's Final Choice
							i(96412),	-- Zandalari Robes of the Final Rite
							i(96419),	-- Zerat, Malakk's Soulburning Greatsword
							n(THUNDERFORGED, {
								i(96786),	-- Amun-Thoth, Sul's Spiritrending Talons
								i(96781),	-- Bad Juju
								i(96793),	-- Fortitude of the Zandalari
								i(96788),	-- Gaze of Gara'jal
								i(96782),	-- Kura-Kura, Kazra'jin's Skullcleaver
								i(96789),	-- Loa-Ridden Bracers
								i(96783),	-- Mar'li's Bloodstained Sandals
								i(96790),	-- Overloaded Bladebreaker Cuirass
								i(96787),	-- Robes of Treacherous Ground
								i(96792),	-- Talisman of Angry Spirits
								i(96785),	-- Wushoolay's Final Choice
								i(96784),	-- Zandalari Robes of the Final Rite
								i(96791),	-- Zerat, Malakk's Soulburning Greatsword
							}),
						},
					}),
					e(825, {	-- Tortos
						crs = { 67977 },	-- Tortos
						groups = {
							ach(8059),	-- Heroic: Tortos
							i(96429),	-- Amulet of the Primal Turtle
							i(96432),	-- Azure Shell Bracers
							i(96425),	-- Beady-Eye Bracers
							i(96431),	-- Beakbreaker Greatcloak
							i(96434),	-- Crystal-Claw Gloves
							i(96424),	-- Grips of Vampiric Cruelty
							i(96426),	-- Quakestompers
							i(96440),	-- Refreshing Abalone Girdle
							i(96438),	-- Robes of Concussive Shocks
							i(96423),	-- Rockfall Ribwraps
							i(96422),	-- Shattered Tortoiseshell Longbow
							i(96430),	-- Shellsplitter Greataxe
							i(96428),	-- Shell-Coated Wristplates
							i(96435),	-- Shimmershell Cape
							i(96427),	-- Shoulderguards of Centripetal Destruction
							i(96439),	-- Spaulders of Quaking Fear
							i(96433),	-- Stonegaze Hood
							i(96436),	-- Tortos' Discarded Shell
							i(96441),	-- Tortos' Shellseizers
							i(96437),	-- Vampire Bat-Hide Bracers
							n(THUNDERFORGED, {
								i(96801),	-- Amulet of the Primal Turtle
								i(96804),	-- Azure Shell Bracers
								i(96797),	-- Beady-Eye Bracers
								i(96803),	-- Beakbreaker Greatcloak
								i(96806),	-- Crystal-Claw Gloves
								i(96796),	-- Grips of Vampiric Cruelty
								i(96798),	-- Quakestompers
								i(96812),	-- Refreshing Abalone Girdle
								i(96810),	-- Robes of Concussive Shocks
								i(96795),	-- Rockfall Ribwraps
								i(96794),	-- Shattered Tortoiseshell Longbow
								i(96802),	-- Shellsplitter Greataxe
								i(96800),	-- Shell-Coated Wristplates
								i(96807),	-- Shimmershell Cape
								i(96799),	-- Shoulderguards of Centripetal Destruction
								i(96811),	-- Spaulders of Quaking Fear
								i(96805),	-- Stonegaze Hood
								i(96808),	-- Tortos' Discarded Shell
								i(96813),	-- Tortos' Shellseizers
								i(96809),	-- Vampire Bat-Hide Bracers
							}),
						},
					}),
					e(821, {	-- Megaera (Flaming Head)
						crs = {
							70248,	-- Arcane Head <Head of Megaera>
							70212,	-- Flaming Head <Head of Megaera>
							70235,	-- Frozen Head <Head of Megaera>
							70247,	-- Venomous Head <Head of Megaera>
						},
						groups = {
							ach(8060),	-- Heroic: Megaera
							i(96455),	-- Breath of the Hydra
							i(96459),	-- Chain of Consuming Magic
							i(96454),	-- Fetish of the Hydra
							i(96452),	-- Frostborn Wristwraps
							i(96451),	-- Gleaming-Eye Shoulderpads
							i(96445),	-- Grips of Cinderflesh
							i(96457),	-- Hood of Smoldering Flesh
							i(96449),	-- Hydraskull Choker
							i(96460),	-- Ice-Scored Treads
							i(96456),	-- Inscribed Bag of Hydra-Spawn
							i(96458),	-- Links of the Bifurcated Tongue
							i(96442),	-- Megaera's Poisoned Fang
							i(96453),	-- Megaera's Shining Eye
							i(96446),	-- Plated Toothbreaker Girdle
							i(96444),	-- Poisonblood Bladeshoulders
							i(96443),	-- Quadra-Head Brooch
							i(96447),	-- Rot-Proof Greatplate
							i(96450),	-- Sandals of Arcane Fury
							i(96448),	-- Spinescale Seal
							n(THUNDERFORGED, {
								i(96827),	-- Breath of the Hydra
								i(96831),	-- Chain of Consuming Magic
								i(96826),	-- Fetish of the Hydra
								i(96824),	-- Frostborn Wristwraps
								i(96823),	-- Gleaming-Eye Shoulderpads
								i(96817),	-- Grips of Cinderflesh
								i(96829),	-- Hood of Smoldering Flesh
								i(96821),	-- Hydraskull Choker
								i(96832),	-- Ice-Scored Treads
								i(96828),	-- Inscribed Bag of Hydra-Spawn
								i(96830),	-- Links of the Bifurcated Tongue
								i(96814),	-- Megaera's Poisoned Fang
								i(96825),	-- Megaera's Shining Eye
								i(96818),	-- Plated Toothbreaker Girdle
								i(96816),	-- Poisonblood Bladeshoulders
								i(96815),	-- Quadra-Head Brooch
								i(96819),	-- Rot-Proof Greatplate
								i(96822),	-- Sandals of Arcane Fury
								i(96820),	-- Spinescale Seal
							}),
						},
					}),
					e(828, {	-- Ji-Kun
						crs = { 69712 },	-- Ji-Kun
						groups = {
							ach(8061),	-- Heroic: Ji-Kun
							i(96632),	-- Leggings of the Crackling Conqueror
							i(96633),	-- Leggings of the Crackling Protector
							i(96631),	-- Leggings of the Crackling Vanquisher
							i(96462),	-- Cord of Cacophonous Cawing
							i(96467),	-- Crown of Potentiated Birth
							i(96469),	-- Egg-Shard Grips
							i(96470),	-- Fabled Feather of Ji-Kun
							i(96465),	-- Featherflight Belt
							i(96464),	-- Giorgio's Caduceus of Pure Moods
							i(96466),	-- Grasp of the Ruthless Mother
							i(96471),	-- Ji-Kun's Rising Winds
							i(96461),	-- Pinionfeather Greatcloak
							i(96463),	-- Robe of Midnight Down
							i(96468),	-- Talonrender Chestplate
							n(THUNDERFORGED, {
								i(96834),	-- Cord of Cacophonous Cawing
								i(96839),	-- Crown of Potentiated Birth
								i(96841),	-- Egg-Shard Grips
								i(96842),	-- Fabled Feather of Ji-Kun
								i(96837),	-- Featherflight Belt
								i(96836),	-- Giorgio's Caduceus of Pure Moods
								i(96838),	-- Grasp of the Ruthless Mother
								i(96843),	-- Ji-Kun's Rising Winds
								i(96833),	-- Pinionfeather Greatcloak
								i(96835),	-- Robe of Midnight Down
								i(96840),	-- Talonrender Chestplate
							}),
						},
					}),
					e(818, {	-- Durumu the Forgotten
						crs = { 68036 },	-- Durumu the Forgotten
						groups = {
							ach(8062),	-- Heroic: Durumu the Forgotten
							i(96475),	-- Aberrant Chestguard of Torment
							i(96479),	-- Artery Rippers
							i(96476),	-- Caustic Spike Bracers
							i(96484),	-- Chilblain Spaulders
							i(96473),	-- Crimson Bloom Legguards
							i(96485),	-- Deadly Glare Cape
							i(96472),	-- Durumu's Baleful Gaze
							i(96486),	-- Durumu's Captive Eyeball
							i(96481),	-- Durumu's Severed Tentacle
							i(96490),	-- Iceshatter Gauntlets
							i(96483),	-- Leggings of Pulsing Blood
							i(96477),	-- Legplates of the Dark Parasite
							i(96491),	-- Legplates of Re-Emergence
							i(96482),	-- Lifedrainer's Sordid Grip
							i(96474),	-- Links of the Disintegrator
							i(96480),	-- Reinforced Mirror-Sheen Cloak
							i(96487),	-- Ritual Dagger of the Mind's Eye
							i(96488),	-- Sandals of the Starving Eye
							i(96478),	-- Treads of the Blind Eye
							i(96489),	-- Vein-Cover Bracers
							n(THUNDERFORGED, {
								i(96847),	-- Aberrant Chestguard of Torment
								i(96851),	-- Artery Rippers
								i(96848),	-- Caustic Spike Bracers
								i(96856),	-- Chilblain Spaulders
								i(96845),	-- Crimson Bloom Legguards
								i(96857),	-- Deadly Glare Cape
								i(96844),	-- Durumu's Baleful Gaze
								i(96853),	-- Durumu's Severed Tentacle
								i(96858),	-- Durumu's Captive Eyeball
								i(96862),	-- Iceshatter Gauntlets
								i(96855),	-- Leggings of Pulsing Blood
								i(96849),	-- Legplates of the Dark Parasite
								i(96863),	-- Legplates of Re-Emergence
								i(96854),	-- Lifedrainer's Sordid Grip
								i(96846),	-- Links of the Disintegrator
								i(96852),	-- Reinforced Mirror-Sheen Cloak
								i(96859),	-- Ritual Dagger of the Mind's Eye
								i(96860),	-- Sandals of the Starving Eye
								i(96850),	-- Treads of the Blind Eye
								i(96861),	-- Vein-Cover Bracers
							}),
						},
					}),
					e(820, {	-- Primordius
						crs = { 69017 },	-- Primordius
						groups = {
							ach(8063),	-- Heroic: Primordius
							i(96502),	-- Acid-Spine Bonemace
							i(96500),	-- Band of the Scaled Tyrant
							i(96497),	-- Black Blood Legplates
							i(96510),	-- Bonemender Bracers
							i(96494),	-- Bracers of Mutagenic Fervor
							i(96506),	-- Bracers of Fragile Bone
							i(96509),	-- Clear-Mind Helm
							i(96493),	-- Gloves of Cushioned Air
							i(96512),	-- Greatshield of the Gloaming
							i(96504),	-- Helix-Breaker Gloves
							i(96499),	-- Hydra-Scale Bloodcloak
							i(96505),	-- Leggings of Ebon Veins
							i(96508),	-- Leggings of the Malformed Sapling
							i(96498),	-- Metabolically Boosted Shoulderplates
							i(96496),	-- Pathogenic Gauntlets
							i(96501),	-- Primordius' Talisman of Rage
							i(96503),	-- Robes of Mutagenic Blood
							i(96511),	-- Spaulders of Primordial Growth
							i(96507),	-- Stolen Relic of Zuldazar
							i(96495),	-- Synapse-String Handguards
							i(96492),	-- Talisman of Bloodlust
							n(THUNDERFORGED, {
								i(96874),	-- Acid-Spine Bonemace
								i(96872),	-- Band of the Scaled Tyrant
								i(96869),	-- Black Blood Legplates
								i(96882),	-- Bonemender Bracers
								i(96866),	-- Bracers of Mutagenic Fervor
								i(96878),	-- Bracers of Fragile Bone
								i(96881),	-- Clear-Mind Helm
								i(96865),	-- Gloves of Cushioned Air
								i(96884),	-- Greatshield of the Gloaming
								i(96876),	-- Helix-Breaker Gloves
								i(96871),	-- Hydra-Scale Bloodcloak
								i(96877),	-- Leggings of Ebon Veins
								i(96880),	-- Leggings of the Malformed Sapling
								i(96870),	-- Metabolically Boosted Shoulderplates
								i(96868),	-- Pathogenic Gauntlets
								i(96873),	-- Primordius' Talisman of Rage
								i(96875),	-- Robes of Mutagenic Blood
								i(96883),	-- Spaulders of Primordial Growth
								i(96879),	-- Stolen Relic of Zuldazar
								i(96867),	-- Synapse-String Handguards
								i(96864),	-- Talisman of Bloodlust
							}),
						},
					}),
					e(824, {	-- Dark Animus
						crs = {
							69756,	-- Anima Orb
							69427,	-- Dark Animus
						},
						groups = {
							ach(8064),	-- Heroic: Dark Animus
							i(96567),	-- Chest of the Crackling Conqueror
							i(96568),	-- Chest of the Crackling Protector
							i(96566),	-- Chest of the Crackling Vanquisher
							i(96520),	-- Anima-Ringed Fingers
							i(96518),	-- Athame of the Sanguine Ritual
							i(96516),	-- Cha-Ye's Essence of Brilliance
							i(96517),	-- Constantly Accelerating Cloak
							i(96522),	-- Crown of the Golden Golem
							i(96523),	-- Delicate Vial of the Sanguinaire
							i(96513),	-- Gore-Soaked Gear
							i(96514),	-- Hand of the Dark Animus
							i(96515),	-- Hood of the Crimson Wake
							i(96521),	-- Matter-Swapped Legplates
							i(96519),	-- Worldbinder Leggings
							n(THUNDERFORGED, {
								i(96892),	-- Anima-Ringed Fingers
								i(96890),	-- Athame of the Sanguine Ritual
								i(96888),	-- Cha-Ye's Essence of Brilliance
								i(96889),	-- Constantly Accelerating Cloak
								i(96894),	-- Crown of the Golden Golem
								i(96895),	-- Delicate Vial of the Sanguinaire
								i(96885),	-- Gore-Soaked Gear
								i(96886),	-- Hand of the Dark Animus
								i(96887),	-- Hood of the Crimson Wake
								i(96893),	-- Matter-Swapped Legplates
								i(96891),	-- Worldbinder Leggings
							}),
						},
					}),
					e(817, {	-- Iron Qon
						crs = {
							68081,	-- Dam'ren <The Frozen Sage>
							68078,	-- Iron Qon <Master of Quilen>
							68080,	-- Quet'zal <The Stormcaller>
							68079,	-- Ro'shak <The Molten Flare>
						},
						groups = {
							ach(8065),	-- Heroic: Iron Qon
							i(96700),	-- Shoulders of the Crackling Conqueror
							i(96701),	-- Shoulders of the Crackling Protector
							i(96699),	-- Shoulders of the Crackling Vanquisher
							i(96528),	-- Dam'ren's Frozen Footguards
							i(96524),	-- Iron Qon's Boot Knife
							i(96530),	-- Orb of Arcing Lightning
							i(96534),	-- Qon's Flaming Scimitar
							i(96526),	-- Quet'zal's Crackling Cord
							i(96533),	-- Rein-Binder's Fists
							i(96529),	-- Ro'shak's Remembrance
							i(96532),	-- Ro'shak's Molten Chain
							i(96527),	-- Saddle-Scarred Leggings
							i(96531),	-- Spurs of the Storm Cavalry
							i(96525),	-- Voice of the Quilen
							n(THUNDERFORGED, {
								i(96900),	-- Dam'ren's Frozen Footguards
								i(96896),	-- Iron Qon's Boot Knife
								i(96902),	-- Orb of Arcing Lightning
								i(96906),	-- Qon's Flaming Scimitar
								i(96898),	-- Quet'zal's Crackling Cord
								i(96905),	-- Rein-Binder's Fists
								i(96901),	-- Ro'shak's Remembrance
								i(96904),	-- Ro'shak's Molten Chain
								i(96899),	-- Saddle-Scarred Leggings
								i(96903),	-- Spurs of the Storm Cavalry
								i(96897),	-- Voice of the Quilen
							}),
						},
					}),
					e(829, {	-- Twin Empyreans
						crs = {
							68904,	-- Suen <Mistress of Anger>
							68905,	-- Lu'lin <Mistress of Solitude>
						},
						groups = {
							ach(8066),	-- Heroic: Twin Empyreans
							i(96624),	-- Helm of the Crackling Conqueror
							i(96625),	-- Helm of the Crackling Protector
							i(96623),	-- Helm of the Crackling Vanquisher
							i(96540),	-- Bracers of the Midnight Comet
							i(96545),	-- Fingers of the Night
							i(96543),	-- Gaze of the Twins
							i(96541),	-- Girdle of Night and Day
							i(96544),	-- Moonjade Necklace
							i(96537),	-- Passionfire Choker
							i(96536),	-- Robes of the Moon Lotus
							i(96538),	-- Shield of Twinned Despair
							i(96539),	-- Suen-Wo, Spire of the Falling Sun
							i(96542),	-- Tidal Force Treads
							i(96535),	-- Wu-Lai, Bladed Fan of the Consorts
							n(THUNDERFORGED, {
								i(96912),	-- Bracers of the Midnight Comet
								i(96917),	-- Fingers of the Night
								i(96915),	-- Gaze of the Twins
								i(96913),	-- Girdle of Night and Day
								i(96916),	-- Moonjade Necklace
								i(96909),	-- Passionfire Choker
								i(96908),	-- Robes of the Moon Lotus
								i(96910),	-- Shield of Twinned Despair
								i(96911),	-- Suen-Wo, Spire of the Falling Sun
								i(96914),	-- Tidal Force Treads
								i(96907),	-- Wu-Lai, Bladed Fan of the Consorts
							}),
						},
					}),
					e(832, {	-- Lei Shen
						crs = { 68397 },	-- Lei Shen
						groups = {
							ach(8238, {	-- Cutting Edge: Lei Shen
								timeline = { REMOVED_5_4_0 },
								-- #if MOP
								OnUpdate = CUTTING_EDGE_ONUPDATE,
								-- #endif
							}),
							ach(8067, {	-- Heroic: Lei Shen
								title(222),	-- <Name>, Storm's End
							}),
							ach(8139),	-- Heroic: Lei Shen Guild Run
							i(96549),	-- Conduit-Breaker Chain Leggings
							i(96550),	-- Doomed Crown of Lei Shen
							i(96548),	-- Fusion Slasher Chestguard
							i(96557),	-- Gloves of the Maimed Vizier
							i(96563),	-- Grips of Slicing Electricity
							i(96564),	-- Leggings of the Violent Gale
							i(96551),	-- Legplates of the Lightning Throne
							i(96552),	-- Legplates of Whipping Ionization
							i(96556),	-- Legwraps of Cardinality
							i(96562),	-- Lei Shen's Orb of Command
							i(96565),	-- Lei Shen's Grounded Carapace
							i(96561),	-- Lightning-Imbued Chalice
							i(96546),	-- Rune of Re-Origination
							i(96547),	-- Shan-Dun, Breaker of Hope
							i(96555),	-- Soul Barrier
							i(96560),	-- Soul Prism of Lei Shen
							i(96559),	-- Torall, Rod of the Shattered Throne
							i(96554),	-- Ultimate Protection of the Emperor
							i(96558),	-- Unerring Vision of Lei Shen
							i(96553),	-- Uroe, Harbinger of Terror
							n(THUNDERFORGED, {
								i(96921),	-- Conduit-Breaker Chain Leggings
								i(96922),	-- Doomed Crown of Lei Shen
								i(96920),	-- Fusion Slasher Chestguard
								i(96929),	-- Gloves of the Maimed Vizier
								i(96935),	-- Grips of Slicing Electricity
								i(96936),	-- Leggings of the Violent Gale
								i(96923),	-- Legplates of the Lightning Throne
								i(96924),	-- Legplates of Whipping Ionization
								i(96928),	-- Legwraps of Cardinality
								i(96934),	-- Lei Shen's Orb of Command
								i(96937),	-- Lei Shen's Grounded Carapace
								i(96933),	-- Lightning-Imbued Chalice
								i(96918),	-- Rune of Re-Origination
								i(96919),	-- Shan-Dun, Breaker of Hope
								i(96927),	-- Soul Barrier
								i(96932),	-- Soul Prism of Lei Shen
								i(96931),	-- Torall, Rod of the Shattered Throne
								i(96926),	-- Ultimate Protection of the Emperor
								i(96930),	-- Unerring Vision of Lei Shen
								i(96925),	-- Uroe, Harbinger of Terror
							}),
						},
					}),
					e(831, {	-- Ra-den
						crs = { 69473 },	-- Ra-den
						groups = {
							ach(8260, {	-- Cutting Edge: Ra-den
								timeline = { REMOVED_5_4_0 },
								-- #if MOP
								OnUpdate = CUTTING_EDGE_ONUPDATE,
								-- #endif
							}),
							ach(8068),	-- Heroic: Ra-den
							ach(8258),	-- Heroic: Ra-den Guild Run
							ach(8089, {	-- I Thought He Was Supposed to Be Hard?
								timeline = { REMOVED_6_0_2 },
							}),
							ach(8257, {	-- Realm First! Ra-den
								timeline = { REMOVED_5_4_0 },
								-- #if MOP
								OnUpdate = CUTTING_EDGE_ONUPDATE,
								-- #endif
							}),
							i(95025),	-- Archaic Protector's Legguards
							i(95013),	-- Black Night Thundercloak
							i(95001),	-- Bubbling Anima Belt
							i(95038),	-- Carapace of the Core
							i(95035),	-- Chains of Counted Souls
							i(95033),	-- Chestguard of Coruscating Blades
							i(95028),	-- Cosmicfire Legwraps
							i(95002),	-- Cracklesnap Clasp
							i(94995),	-- Detonation Cord
							i(95003),	-- Flare-Forged Greatbelt
							i(95015),	-- Grey Wind Mistcloak
							i(95010),	-- Hypersensitive Sollerets
							i(95000),	-- Jingling Fetishgirdle
							i(95029),	-- Kilt of Perpetual Genuflection
							i(95030),	-- Leggings of the Discarded Warning
							i(95027),	-- Legguards of Awaked Repair
							i(95031),	-- Legguards of Surreal Visions
							i(95023),	-- Legplates of Lightning Blood
							i(95011),	-- Lightning-Walker Clawfeet
							i(94999),	-- Longdraw Chain Belt
							i(95036),	-- Nova-Binder Breastplate
							i(95037),	-- Planet-Birthed Cuirass
							i(95018),	-- Ra-den's Evolving Signet
							i(95019),	-- Ra-den's Summoning Band
							i(95020),	-- Ra-den's Contemplative Loop
							i(95021),	-- Ra-den's Swift Seal
							i(95022),	-- Ra-den's Ruinous Ring
							i(95014),	-- Red Sky Cloudcloak
							i(95032),	-- Robes of Contagious Time
							i(95040),	-- Robes of Nova
							i(95006),	-- Roots of Pain
							i(95012),	-- Sabatons of the Superior Being
							i(95034),	-- Scales of Shaped Flesh
							i(95026),	-- Sparkstring Chain Leggings
							i(95039),	-- Starburner Robes
							i(95004),	-- Starwalker Sandals
							i(94998),	-- Strap of Murderous Strikes
							i(95024),	-- Time-Lost Greaves
							i(95005),	-- Treads of Delicate Fascia
							i(95009),	-- Treads of the Sanguine Volley
							i(95007),	-- Twist-Toe Tabi
							i(94996),	-- Vita-Binder Wrap
							i(95016),	-- White Snow Skycloak
							i(94997),	-- Worldbender Waistband
							i(95008),	-- World-Mote Sabatons
							i(95017),	-- Yellow Dawn Lightningcloak
						},
					}),
				},
			}),
		},
	})),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MOP, {
	inst(362, {
		timeline = { ADDED_5_2_0 },
		groups = {
			q(32744),	-- Jin'rokh Dead - triggers on the first kill of the week
			q(32745),	-- Horridon Dead - triggers on the first kill of the week
			q(32746),	-- Zandalari Council Dead - triggers on the first kill of the week
			q(32747),	-- Tortos Dead - triggers on the first kill of the week
			q(32748),	-- Megaera Dead - triggers on the first kill of the week
			q(32749),	-- Ji'kun Dead - triggers on the first kill of the week
			q(32750),	-- Durumu Dead - triggers on the first kill of the week
			q(32751),	-- Primordius Dead - triggers on the first kill of the week
			q(32752),	-- Dark Animus Dead - triggers on the first kill of the week
			q(32754),	-- Iron Qon Dead - triggers on the first kill of the week
			q(32755),	-- Empyreal Queens Dead - triggers on the first kill of the week
			q(32756),	-- Lei Shen Dead - triggers on the first kill of the week
			q(32753),	-- Ra-den Dead - triggers on the first kill of the week
		},
	}),
}));
