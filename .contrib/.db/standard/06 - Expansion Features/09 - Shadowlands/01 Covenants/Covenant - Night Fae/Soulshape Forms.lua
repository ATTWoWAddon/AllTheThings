-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local AFTER_OBTAINING_THE_CAT_SOUL_GRAB_A_SPECTRAL_DESCRIPTION = createLocalizationString({
	readable = "After obtaining the Cat Soul, grab a Spectral Feed located at 63.75, 61.69 in Revendret...",
	constant = "AFTER_OBTAINING_THE_CAT_SOUL_GRAB_A_SPECTRAL_DESCRIPTION",
	export = true,
	text = {
		en = "After obtaining the Cat Soul, grab a |cFFFFFFFFSpectral Feed|r located at |cFFFFFFFF63.75, 61.69|r in Revendreth. Then return to Heart of the Forest with it, and go to the Queen's Conservatory portal downstairs.\nFind |cFFFFFFFFMa'oh|r next to the portal and |cFFFFFFFF/meow|r at them. Then use the |cFFFFFFFFSpectral Feed|r from your inventory while targeting them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "获得猫之精魂后，前往雷文德斯，在|cFFFFFFFF63.75, 61.69|r处拾取一份|cFFFFFFFF幽灵饲料|r。然后带着它返回森林之心，前往楼下通往女王温室的传送门。\n在传送门旁边找到|cFFFFFFFF玛欧|r，对它输入 |cFFFFFFFF/meow|r 表情。接着在选中它为目标时，从背包中使用|cFFFFFFFF幽灵饲料|r。",
		-- TODO: tw = "",
	},
});
local TALK_TO_CHOOFA_IN_THE_COVENANT_SANCTUM_DESCRIPTION = createLocalizationString({
	readable = "Talk to Choofa in the covenant sanctum.",
	constant = "TALK_TO_CHOOFA_IN_THE_COVENANT_SANCTUM_DESCRIPTION",
	export = true,
	text = {
		en = "Talk to Choofa in the covenant sanctum.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与盟约圣所里的丘法交谈。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_RATED_PVP_DESCRIPTION = createLocalizationString({
	readable = "Drops from rated PvP.",
	constant = "DROPS_FROM_RATED_PVP_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from rated PvP.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "评级玩家对战掉落。",
		-- TODO: tw = "",
	},
});
local EMOTE_PET_ON_THE_LITTLE_CORGI_NAMED_SPARKLE_DESCRIPTION = createLocalizationString({
	readable = "Emote /pet on the little corgi named Sparkle running around the night fae covenant sanc...",
	constant = "EMOTE_PET_ON_THE_LITTLE_CORGI_NAMED_SPARKLE_DESCRIPTION",
	export = true,
	text = {
		en = "Emote |cFFFFFFFF/pet|r on the little corgi named Sparkle running around the night fae covenant sanctum.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "对法夜盟约圣所中四处奔跑的小柯基“闪光”做出|cFFFFFFFF/pet|r表情。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_MYTHIC_DUNGEONS_DESCRIPTION = createLocalizationString({
	readable = "Drops from Mythic Dungeons.",
	constant = "DROPS_FROM_MYTHIC_DUNGEONS_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Mythic Dungeons.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "史诗地下城掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_PVP_DESCRIPTION = createLocalizationString({
	readable = "Drops from PvP.",
	constant = "DROPS_FROM_PVP_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from PvP.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "玩家对战掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_RANDOM_BATTLEGROUNDS_DESCRIPTION = createLocalizationString({
	readable = "Drops from random battlegrounds.",
	constant = "DROPS_FROM_RANDOM_BATTLEGROUNDS_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from random battlegrounds.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "随机战场掉落。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_NFA" }, {
	n(NIGHT_FAE, {
		n(SOULSHAPES, {
			q(65010, {	-- Alpaca Soul
				qs = 187882,	-- Alpaca Soul (QS!)
			}),
			q(62422, {	-- Ardenmoth Soul
				qs = 182165,	-- Ardenmoth Soul (QS!)
			}),
			applyevent(EVENTS.TIMEWALKING_WARLORDS_OF_DRAENOR_DUNGEON_EVENT, q(65025, {	-- Boar Soul
				provider = { "i", 187905 },	-- Boar Soul
			})),
			petbattle(q(64984, {	-- Bunny Soul
				provider = { "i", 187858 },	-- Bunny Soul
			})),
			q(64961, {	-- Cat Soul
				qs = 187819,	-- Cat Soul (QS!)
			}),
			q(64982, {	-- Cat (Well-Fed) Soul
				name = "Cat (Well-Fed) Soul",
				description = AFTER_OBTAINING_THE_CAT_SOUL_GRAB_A_SPECTRAL_DESCRIPTION,
				icon = 656577,
				sourceQuest = 64961,	-- Cat Soul
				qg = 182093,	-- Ma'oh
				coord = { 58.4, 70.5, THE_ROOTS },	-- Heart of the Forest
				cost = { { "i", 187811, 1 } },	-- Spectral Feed
			}),
			q(64941, {	-- Chicken Soul
				qs = 187813,	-- Chicken Soul (QS!)
			}),
			q(64939, {	-- Choofa/Squirrel Soul
				name = "Choofa/Squirrel Soul",
				description = TALK_TO_CHOOFA_IN_THE_COVENANT_SANCTUM_DESCRIPTION,
				icon = 645526,
			}),
			applyevent(EVENTS.TIMEWALKING_MISTS_OF_PANDARIA_DUNGEON_EVENT, q(65024, {	-- Cloud Serpent Soul
				provider = { "i", 187904 },	-- Cloud Serpent Soul
			})),
			pvp(q(64651, {	-- Cobra Soul
				description = DROPS_FROM_RATED_PVP_DESCRIPTION,
				provider = { "i", 182167 },	-- Cobra Soul
			})),
			q(64938, {	-- Corgi Soul
				name = "Corgi Soul",
				description = EMOTE_PET_ON_THE_LITTLE_CORGI_NAMED_SPARKLE_DESCRIPTION,
				icon = 1339013,
				crs = { 174608 },	-- Sparkle
			}),
			q(62424, {	-- Crane Soul
				qs = 182168,	-- Crane Soul (QS!)
			}),
			q(64990, {	-- Cricket Soul
				qs = 187871,	-- Cricket Soul (QS!)
			}),
			q(63607, {	-- Direhorn Soul
				qs = 185051,	-- Direhorn Soul (QS!)
			}),
			q(65021, {	-- Eagle Soul
				qs = 187901,	-- Eagle Soul (QS!)
			}),
			q(62428, {	-- Equine Soul
				qs = 182172,	-- Equine Soul (QS!)
			}),
			q(64994, {	-- Frog Soul
				qs = 187877,	-- Frog Soul (QS!)
			}),
			q(65008, {	-- Goat Soul
				qs = 187880,	-- Goat Soul (QS!)
			}),
			pvp(q(62426, {	-- Gryphon Soul
				description = DROPS_FROM_RATED_PVP_DESCRIPTION,
				provider = { "i", 182170 },	-- Gryphon Soul
			})),
			q(62421, {	-- Gulper Soul
				qs = 181314,	-- Gulper Soul (QS!)
			}),
			q(63608, {	-- Hippo Soul
				qs = 185052,	-- Hippo Soul (QS!)
			}),
			q(62427, {	-- Hippogryph Soul
				qs = 182171,	-- Hippogryph Soul (QS!)
			}),
			q(64650, {	-- Hyena Soul
				description = DROPS_FROM_MYTHIC_DUNGEONS_DESCRIPTION,
				qs = 182173,	-- Hyena Soul (QS!)
			}),
			applyevent(EVENTS.TIMEWALKING_NORTHREND_DUNGEON_EVENT, q(65023, {	-- Jormungar Soul
				provider = { "i", 187903 },	-- Jormungar Soul
			})),
			applyevent(EVENTS.TIMEWALKING_CATACLYSM_DUNGEON_EVENT, q(63609, {	-- Kodo Soul
				provider = { "i", 185053 },	-- Kodo Soul
			})),
			q(62429, {	-- Leonine Soul
				qs = 182174,	-- Leonine Soul (QS!)
			}),
			q(62438, {	-- Lupine Soul
				qs = 182182,	-- Lupine Soul (QS!)
			}),
			q(63610, {	-- Mammoth Soul
				qs = 185054,	-- Mammoth Soul (QS!)
			}),
			q(62430, {	-- Moose Soul
				qs = 182175,	-- Moose Soul (QS!)
			}),
			q(64959, {	-- Otter Soul
				qs = 187818,	-- Otter Soul (QS!)
			}),
			applyevent(EVENTS.TIMEWALKING_LEGION_DUNGEON_EVENT, q(65026, {	-- Owl Soul
				provider = { "i", 187906 },	-- Owl Soul
			})),
			q(62432, {	-- Owlcat Soul
				qs = 182177,	-- Owlcat Soul (QS!)
				-- crs = { 175732 },	-- Sylvanas Windrunner
			}),
			q(64989, {	-- Porcupine Soul
				qs = 187870,	-- Porcupine Soul (QS!)
			}),
			q(64992, {	-- Prairie Dog Soul
				qs = 187873,	-- Prairie Dog Soul (QS!)
			}),
			q(65009, {	-- Ram Soul
				qs = 187881,	-- Ram Soul (QS!)
			}),
			q(62433, {	-- Raptor Soul
				qs = 182178,	-- Raptor Soul (QS!)
				-- crs = { 169769 },	-- Mueh'zala
			}),
			q(64985, {	-- Rat Soul
				qs = 187859,	-- Rat Soul (QS!)
			}),
			q(62434, {	-- Runestag Soul
				qs = 182179,	-- Runestag Soul (QS!)
				-- crs = { 164547 },	-- Mystic Rainbowhorn
			}),
			q(64995, {	-- Saurid Soul
				qs = 187878,	-- Saurid Soul (QS!)
			}),
			q(63605, {	-- Saurolisk Soul
				qs = 185049,	-- Saurolisk Soul (QS!)
			}),
			q(64993, {	-- Saurolisk Hatchling Soul
				qs = 187876,	-- Saurolisk Hatchling Soul (QS!)
			}),
			q(62431, {	-- Shadowstalker Soul
				qs = 182176,	-- Shadowstalker Soul (QS!)
				-- crs = { 168647 },	-- Valfir the Unrelenting
			}),
			pvp(q(63604, {	-- Shoveltusk Soul
				description = DROPS_FROM_PVP_DESCRIPTION,	-- Comp Stomp 2 Nov 2021
				provider = { "i", 185048 },	-- Shoveltusk Soul
			})),
			q(62436, {	-- Shrieker Soul
				qs = 182185,	-- Shrieker Soul (QS!)
				-- crs = { 164501 },	-- Mistcaller
			}),
			q(64988, {	-- Snake Soul
				qs = 187862,	-- Snake Soul (QS!)
			}),
			q(62420, {	-- Snapper Soul
				qs = 181313,	-- Snapper Soul (QS!)
			}),
			q(63606, {	-- Spider Soul
				qs = 185050,	-- Spider Soul (QS!)
			}),
			applyevent(EVENTS.TIMEWALKING_OUTLAND_DUNGEON_EVENT, q(65022, {	-- Sporebat Soul
				provider = { "i", 187902 },	-- Sporebat Soul
			})),
			q(62435, {	-- Stag Soul
				qs = 182180,	-- Stag Soul (QS!)
			}),
			q(62437, {	-- Tiger Soul
				qs = 182181,	-- Tiger Soul (QS!)
			}),
			applyevent(EVENTS.PILGRIMS_BOUNTY, q(65467, {	-- Turkey Soul
				provider = { "i", 189705 },	-- Turkey Soul
			})),
			q(62423, {	-- Ursine Soul
				qs = 182166,	-- Ursine Soul (QS!)
			}),
			q(62425, {	-- Veilwing Soul
				qs = 182169,	-- Veilwing Soul (QS!)
			}),
			q(62439, {	-- Wolfhawk Soul
				qs = 182183,	-- Wolfhawk Soul (QS!)
				-- crs = { 164415 },	-- Skuld Vit
			}),
			pvp(q(62440, {	-- Wyvern Soul
				description = DROPS_FROM_RANDOM_BATTLEGROUNDS_DESCRIPTION,
				provider = { "i", 182184 },	-- Wyvern Soul
			})),
			q(63603, {	-- Yak Soul
				qs = 185047,	-- Yak Soul (QS!)
			}),
			-- #if AFTER 9.2.0
			q(65514, {	-- Armadillo Soul
				qs = 189986,	-- Armadillo Soul (QS!)
			}),
			q(65509, {	-- Bat Soul
				qs = 189977,	-- Bat Soul (QS!)
			}),
			q(65518, {	-- Bee Soul
				qs = 189990,	-- Bee Soul (QS!)
			}),
			q(65510, {	-- Brutosaur Soul
				qs = 189980,	-- Brutosaur Soul (QS!)
			}),
			q(65640, {	-- Cervid Soul
				qs = 190337,	-- Cervid Soul (QS!)
			}),
			q(65504, {	-- Dragonhawk Soul
				qs = 189971,	-- Dragonhawk Soul (QS!)
			}),
			q(65507, {	-- Elekk Soul
				qs = 189975,	-- Elekk Soul (QS!)
			}),
			q(65513, {	-- Gromit Soul
				qs = 189983,	-- Gromit Soul (QS!)
			}),
			q(65517, {	-- Penguin Soul
				qs = 189989,	-- Penguin Soul (QS!)
			}),
			q(65515, {	-- Pig Soul
				qs = 189987,	-- Pig Soul (QS!)
			}),
			q(65506, {	-- Ray Soul
				qs = 189973,	-- Ray Soul (QS!)
			}),
			q(65505, {	-- Scorpid Soul
				qs = 189972,	-- Scorpid Soul (QS!)
			}),
			q(65516, {	-- Sheep Soul
				qs = 189988,	-- Sheep Soul (QS!)
			}),
			q(65512, {	-- Silithid Soul
				qs = 189982,	-- Silithid Soul (QS!)
			}),
			q(65519, {	-- Snail Soul
				qs = 189991,	-- Snail Soul (QS!)
			}),
			q(65508, {	-- Tallstrider Soul
				qs = 189976,	-- Tallstrider Soul (QS!)
			}),
			-- #endif
		}),
	}),
})));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	n(NIGHT_FAE,  bubbleDown({ customCollect = "SL_COV_NFA" }, {
		n(SOULSHAPES, {
			q(65029),	-- when learning about 'random' soulshape selection option (spellID 360630)
		}),
	})),
}));
