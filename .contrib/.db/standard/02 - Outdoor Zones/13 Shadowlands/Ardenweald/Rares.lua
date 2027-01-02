---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THE_RARE_RUNS_LAPS_THROUGH_THE_WATER_YOU_DESCRIPTION = createLocalizationString({
	readable = "The rare runs laps through the water. You can hop on its back slow it and periodically...",
	constant = "THE_RARE_RUNS_LAPS_THROUGH_THE_WATER_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "The rare runs laps through the water. You can hop on its back slow it and periodically stun it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这只稀有生物会在水中来回绕圈。你可以跳到它背上使其减速，并定期将其击晕。",
		-- TODO: tw = "",
	},
});
local AT_THE_BACK_OF_THE_CAVE_DESTROY_QUIVERING_DESCRIPTION = createLocalizationString({
	readable = "At the back of the cave. Destroy Quivering Gorm Eggs and defeat the Angry Egg-Tenders u...",
	constant = "AT_THE_BACK_OF_THE_CAVE_DESTROY_QUIVERING_DESCRIPTION",
	export = true,
	text = {
		en = "At the back of the cave. Destroy |cFFFFFFFFQuivering Gorm Eggs|r and defeat the Angry Egg-Tenders until the rare spawns.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在洞穴深处。摧毁|cFFFFFFFF颤动的戈尔姆卵|r并击败愤怒的护卵者，直到这只稀有生物刷新。",
		-- TODO: tw = "",
	},
});
local IN_A_CAVE_BEHIND_A_WATERFALL_DESCRIPTION = createLocalizationString({
	readable = "In a cave behind a waterfall.",
	constant = "IN_A_CAVE_BEHIND_A_WATERFALL_DESCRIPTION",
	export = true,
	text = {
		en = "In a cave behind a waterfall.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在瀑布后面的洞穴里。",
		-- TODO: tw = "",
	},
});
local KILL_MOBS_ON_TOP_OF_THE_DUST_CLOUD_DESCRIPTION = createLocalizationString({
	readable = "Kill mobs on top of the dust cloud. Eventually, Watcher Ver'lo will yell a warning abou...",
	constant = "KILL_MOBS_ON_TOP_OF_THE_DUST_CLOUD_DESCRIPTION",
	export = true,
	text = {
		en = "Kill mobs on top of the dust cloud. Eventually, Watcher Ver'lo will yell a warning about something moving underground, at which point you've almost killed enough to force the rare to spawn.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击杀尘土云上方的怪物。最终，观察者维尔洛会大声警告地下有东西在移动，这时你已经差不多杀够了，足以迫使稀有生物刷新。",
		-- TODO: tw = "",
	},
});
local KILL_DERANGED_GUARDIANS_AND_BRISTLECONE_TERRORS_UNTIL_CHOMPY_DESCRIPTION = createLocalizationString({
	readable = "Kill Deranged Guardians and Bristlecone Terrors until Chompy spawns. Gormtamer Tizo wil...",
	constant = "KILL_DERANGED_GUARDIANS_AND_BRISTLECONE_TERRORS_UNTIL_CHOMPY_DESCRIPTION",
	export = true,
	text = {
		en = "Kill Deranged Guardians and Bristlecone Terrors until Chompy spawns. Gormtamer Tizo will spawn after Chompy is killed.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击杀疯癫的守护者和刚鬃恐兽，直到咀嚼者刷新。击杀咀嚼者后，驯戈尔姆者提佐将会刷新。",
		-- TODO: tw = "",
	},
});
local THE_HORN_CAN_RANDOMLY_SPAWN_AT_ONE_OF_DESCRIPTION = createLocalizationString({
	readable = "The horn can randomly spawn at one of many locations in Ardenweald. When the horn is us...",
	constant = "THE_HORN_CAN_RANDOMLY_SPAWN_AT_ONE_OF_DESCRIPTION",
	export = true,
	text = {
		en = "The horn can randomly spawn at one of many locations in Ardenweald. When the horn is used, the Mystic Rainbowhorn will spawn at |cFFFFFFFF65.7, 28.1|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这根号角会随机刷新在炽蓝仙野的众多地点之一。使用号角后，神秘彩虹角兽将在|cFFFFFFFF65.7, 28.1|r处刷新。",
		-- TODO: tw = "",
	},
});
local SHOWS_UP_AS_MYSTERIOUS_MUSHROOM_RING_ON_THE_DESCRIPTION = createLocalizationString({
	readable = "Shows up as 'Mysterious Mushroom Ring' on the minimap. Requires 3 players. All 3 must s...",
	constant = "SHOWS_UP_AS_MYSTERIOUS_MUSHROOM_RING_ON_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Shows up as 'Mysterious Mushroom Ring' on the minimap. Requires 3 players.\n\nAll 3 must stand in the Ring of Dance. Player 1 /dances with Player 2, Player 2 /dances with Player 3, and Player 3 /dances with Player 1.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在小地图上显示为“神秘蘑菇环”。需要 3 名玩家。\n\n3 名玩家都必须站在舞蹈之环内。玩家1与玩家2使用/dances，玩家2与玩家3使用/dances，玩家3与玩家1使用/dances。",
		-- TODO: tw = "",
	},
});
local SHARED_SPAWN_WITH_ROTBRIAR_SCRAPPERS_DESCRIPTION = createLocalizationString({
	readable = "Shared spawn with Rotbriar Scrappers.",
	constant = "SHARED_SPAWN_WITH_ROTBRIAR_SCRAPPERS_DESCRIPTION",
	export = true,
	text = {
		en = "Shared spawn with Rotbriar Scrappers.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与腐棘拾荒者共享刷新。",
		-- TODO: tw = "",
	},
});
local USE_EITHER_A_PINCH_OF_FAERIE_DUST_DROPPED_DESCRIPTION = createLocalizationString({
	readable = "Use either a Pinch of Faerie Dust (dropped by the mobs in the area) or the buff from Ba...",
	constant = "USE_EITHER_A_PINCH_OF_FAERIE_DUST_DROPPED_DESCRIPTION",
	export = true,
	text = {
		en = "Use either a |cff16bf0dPinch of Faerie Dust|r (dropped by the mobs in the area) or the buff from |cFFFFFFFFBasket of Enchanted Wings|r to fly up to the rare. When you get close enough, it will fly down and be attackable.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用|cff16bf0d一撮仙灵之尘|r（由该区域的怪物掉落）或|cFFFFFFFF附魔之翼篮|r提供的增益效果飞向这只稀有生物。当你足够靠近时，它会飞下来并变为可攻击状态。",
		-- TODO: tw = "",
	},
});
local POKE_THE_DORMANT_BLOSSOMS_REPEATEDLY_TO_SUMMON_THE_DESCRIPTION = createLocalizationString({
	readable = "Poke the Dormant Blossoms repeatedly to summon the rare.",
	constant = "POKE_THE_DORMANT_BLOSSOMS_REPEATEDLY_TO_SUMMON_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Poke the Dormant Blossoms repeatedly to summon the rare.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "反复戳休眠花苞即可召唤这只稀有生物。",
		-- TODO: tw = "",
	},
});
local USE_SOULSHAPE_TO_CROSS_THE_BARRIER_DESCRIPTION = createLocalizationString({
	readable = "Use soulshape to cross the barrier.",
	constant = "USE_SOULSHAPE_TO_CROSS_THE_BARRIER_DESCRIPTION",
	export = true,
	text = {
		en = "Use soulshape to cross the barrier.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用灵魂变形穿过屏障。",
		-- TODO: tw = "",
	},
});
local YOU_CAN_USE_VARIOUS_TOYS_DARKMOON_CANNON_PHIAL_DESCRIPTION = createLocalizationString({
	readable = "You can use various toys (Darkmoon Cannon, Phial of Ravenous Slime), pet abilities, and...",
	constant = "YOU_CAN_USE_VARIOUS_TOYS_DARKMOON_CANNON_PHIAL_DESCRIPTION",
	export = true,
	text = {
		en = "You can use various toys (Darkmoon Cannon, Phial of Ravenous Slime), pet abilities, and AoE abilities to pull this rare. If you need help not falling asleep, pulling a nearby Greater Ardenmoth can apply a poison that will give you a few more seconds by waking you up with each tick.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你可以使用各种玩具（暗月大炮、贪食软泥小瓶）、宠物技能和范围伤害技能来拉这只稀有生物。如果你需要帮助以免睡着，拉一只附近的巨型炽蓝仙蛾会施加一种毒素，每次跳伤都会把你唤醒，从而为你多争取几秒钟。",
		-- TODO: tw = "",
	},
});
local PULL_ON_THE_WRIGGLING_TENDRIL_TO_SPAWN_THE_DESCRIPTION = createLocalizationString({
	readable = "Pull on the Wriggling Tendril to spawn the rare.",
	constant = "PULL_ON_THE_WRIGGLING_TENDRIL_TO_SPAWN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Pull on the Wriggling Tendril to spawn the rare.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "拉动扭动的卷须即可召唤这只稀有生物。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, ARDENWEALD, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(RARES, sharedData({
			isDaily = true,
		}, {
			n(164477, {	-- Deathbinder Hroth
				coord = { 34.6, 68.0, ARDENWEALD },
				questID = 59226,
				groups = {
					i(180166),	-- Deathbinder's Staff
				},
			}),
			n(164238, {	-- Deifir the Untamed
				description = THE_RARE_RUNS_LAPS_THROUGH_THE_WATER_YOU_DESCRIPTION,
				coord = { 47.6, 24.6, ARDENWEALD },
				questID = 59201,
				groups = {
					i(180631),	-- Gorm Needler (PET!)
				},
			}),
			n(163229, {	-- Dustbrawl
				coord = { 48.6, 76.8, ARDENWEALD },
				questID = 58987,
				groups = {
					i(181395)	-- Dustbreak Maul
				},
			}),
			n(167851, {	-- Egg-Tender Leh'go
				description = AT_THE_BACK_OF_THE_CAVE_DESTROY_QUIVERING_DESCRIPTION,
				crs = { 171827 },	-- Angry Egg-Tender
				coord = { 58.5, 31.8, ARDENWEALD },
				questID = 60266,
				groups = {
					i(179539),	-- Kelox's Eggbeater
				},
			}),
			n(171688, {	-- Faeflayer
				description = IN_A_CAVE_BEHIND_A_WATERFALL_DESCRIPTION,
				coord = { 68.4, 29.4, ARDENWEALD },
				questID = 61184,
				groups = {
					i(180144),	-- Faeflayer's Hatchet
				},
			}),
			n(163370, {	-- Gormbore
				description = KILL_MOBS_ON_TOP_OF_THE_DUST_CLOUD_DESCRIPTION,
				coord = { 53.8, 75.8, ARDENWEALD },
				questID = 59006,
				groups = {
					i(183196),	-- Lavender Nibbler (PET!)
				},
			}),
			n(164107, {	-- Gormtamer Tizo
				description = KILL_DERANGED_GUARDIANS_AND_BRISTLECONE_TERRORS_UNTIL_CHOMPY_DESCRIPTION,
				crs = { 164110 },	-- Chompy
				coord = { 28.4, 55.3, ARDENWEALD },
				questID = 59145,
				groups = {
					i(180725),	-- Spinemaw Gladechewer (MOUNT!)
				},
			}),
			n(164547, {	-- Mystic Rainbowhorn
				description = THE_HORN_CAN_RANDOMLY_SPAWN_AT_ONE_OF_DESCRIPTION,
				provider = { "o", 345446 },	-- Great Horn of the Runestag
				coord = { 65.7, 28.1, ARDENWEALD },
				questID = 59235,
				groups = {
					i(182179),	-- Runestag Soul
					i(179586),	-- Elderwood Piercer
				},
			}),
			n(164112, {	-- Humon'gozz
				crs = { 164122 },	-- Rapidly Growing Mushroom/Humon'gozz (npcID stays the same after it morphs from the mushroom into Humon'gozz)
				coord = { 32.6, 31.0, ARDENWEALD },
				questID = 59157,
				cost = { { "i", 175247, 1 } },	-- 1x Unusually Large Mushroom
				groups = {
					i(182650),	-- Arboreal Gulper (MOUNT!)
				},
			}),
			n(160448, {	-- Hunter Vivanna <The Wild Hunt>
				coord = { 67.8, 51.2, ARDENWEALD },
				questID = 59221,
				groups = {
					i(183091),	-- Lifewoven Bracelet (QI!)
					i(180163),	-- Blackthorn Harvester
					i(180143),	-- Darkreach Hacker
					i(179593),	-- Darkreach Mask
					i(180155),	-- Darkreach Splitter
					i(180142),	-- Deadstone Hatchet
					i(179596),	-- Drust Mask of Dominance
					i(180153),	-- Drustwrought Executioner
					i(180162),	-- Drustwrought Scythe
					i(180156),	-- Witherscorn Greataxe
					i(179594),	-- Witherscorn Guise
					i(180145),	-- Witherscorn Handaxe
					i(180165),	-- Witherscorn Reaper
				},
			}),
			n(164093, {	-- Macabre
				description = SHOWS_UP_AS_MYSTERIOUS_MUSHROOM_RING_ON_THE_DESCRIPTION,
				coords = {
					{ 32.9, 44.4, ARDENWEALD },
					{ 36.4, 48.1, ARDENWEALD },
					{ 47.9, 40.2, ARDENWEALD },
				},
				questID = 59140,
				groups = {
					i(180644),	-- Rocky (PET!)
				},
			}),
			n(165053, {	-- Mymaen
				description = SHARED_SPAWN_WITH_ROTBRIAR_SCRAPPERS_DESCRIPTION,
				coord = { 62.2, 24.8, ARDENWEALD },
				questID = 59431,
				groups = {
					i(179502),	-- Ripvine Barb
				},
			}),
			n(164391, {	-- Old Ardeite
				description = USE_EITHER_A_PINCH_OF_FAERIE_DUST_DROPPED_DESCRIPTION,
				coord = { 52.0, 58.8, ARDENWEALD },
				questID = 59208,
				groups = {
					i(180643),	-- Chirpy Valeshrieker (PET!)
				},
			}),
			n(167726, {	-- Rootwrithe
				description = POKE_THE_DORMANT_BLOSSOMS_REPEATEDLY_TO_SUMMON_THE_DESCRIPTION,
				crs = {
					167928,	-- Dormant Blossom
					167929,	-- Dormant Blossom
					167916,	-- Dormant Blossom
				},
				coord = { 64.6, 44.0, ARDENWEALD },
				questID = 60273,
				groups = {
					i(179603),	-- Nettlehusk Barrier
				},
			}),
			n(167724, {	-- Rotbriar Boggart
				coord = { 65.6, 24.0, ARDENWEALD },
				crs = { 171684 },	-- Daffodil
				questID = 60258,
				groups = {
					i(175729),	-- Rotbriar Sprout
				},
			}),
			n(164415, {	-- Skuld Vit
				description = USE_SOULSHAPE_TO_CROSS_THE_BARRIER_DESCRIPTION,
				coord = { 37.4, 59.6, ARDENWEALD },
				questID = 59220,
				groups = {
					i(182183),	-- Wolfhawk Soul
					i(180146),	-- Axe of Broken Wills
				},
			}),
			n(171451, {	-- Soultwister Cero
				coord = { 72.4, 51.6, ARDENWEALD },
				questID = 61177,
				groups = {
					i(180164),	-- Soultwister's Scythe
				},
			}),
			n(167721, {	-- The Slumbering Emperor
				description = YOU_CAN_USE_VARIOUS_TOYS_DARKMOON_CANNON_PHIAL_DESCRIPTION,
				coord = { 59.2, 46.6, ARDENWEALD },
				questID = 60290,
				groups = {
					i(183828),	-- Friendly Bugs
					i(175711),	-- Slumberwood Band
				},
			}),
			n(164147, {	-- Wrigglemortis
				description = PULL_ON_THE_WRIGGLING_TENDRIL_TO_SPAWN_THE_DESCRIPTION,
				crs = { 164179 },	-- Wriggling Tendril
				coord = { 58.0, 61.6, ARDENWEALD },
				questID = 59170,
				groups = {
					i(181396),	-- Thornsweeper Scythe
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(ARDENWEALD, {
			n(RARES, {
				q(62267),	-- Gormbore secondary quest
				q(62269),	-- Macabre secondary quest
				q(62270),	-- Old Ardeite secondary quest
				q(62271),	-- Deifir the Untamed secondary quest
				q(61198),	-- Triggers when successfully completing the pre-req sequence for the Shimmermist Runner rare
			}),
		}),
	}),
}));
