---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local RUN_THROUGH_ALL_THREE_RUNES_TO_SUMMON_THE_DESCRIPTION = createLocalizationString({
	readable = "Run through all three runes to summon the rare. He will give you a debuff that will ins...",
	constant = "RUN_THROUGH_ALL_THREE_RUNES_TO_SUMMON_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Run through all three runes to summon the rare. He will give you a debuff that will instantly kill you, ignoring immunities, unless you kill him before it expires or you walk into Doom Stars.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "依次跑过全部三枚符文，以召唤该稀有精英。他会给你施加一个减益效果，除非你在效果结束前击杀他，或者走进末日之星，否则该效果会无视免疫效果将你瞬间击杀。",
		-- TODO: tw = "",
	},
});
local COLLECT_IMP_MEAT_FROM_FELSPAWN_IMPS_AND_COMBINE_DESCRIPTION = createLocalizationString({
	readable = "Collect 100 Imp Meat from Felspawn Imps and combine them to create a Disgusting Feast....",
	constant = "COLLECT_IMP_MEAT_FROM_FELSPAWN_IMPS_AND_COMBINE_DESCRIPTION",
	export = true,
	text = {
		en = "Collect 100 |cFFFFD700Imp Meat|r from Felspawn Imps and combine them to create a |cFFFFD700Disgusting Feast|r. Place the feast at the cave's northern fel pool to summon the rare.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "从魔化小鬼身上收集100个|cFFFFD700小鬼肉|r，将它们合成为|cFFFFD700令人作呕的盛宴|r。把盛宴放在洞穴北部的邪能池旁，以召唤该稀有精英。",
		-- TODO: tw = "",
	},
});
local THE_GRIMOIRE_ONLY_DROPS_WHEN_RADIX_IS_IN_DESCRIPTION = createLocalizationString({
	readable = "The grimoire only drops when Radix is in stasis and you have to rightclick to activate...",
	constant = "THE_GRIMOIRE_ONLY_DROPS_WHEN_RADIX_IS_IN_DESCRIPTION",
	export = true,
	text = {
		en = "The grimoire only drops when Radix is in stasis and you have to rightclick to activate him.\nIf Radix is already active and has no loot, not even greys, then you can't loot the grimoire for this day.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这本魔典只会在拉迪克斯处于停滞状态时掉落，而你需要右键点击才能激活他。\n如果拉迪克斯已经处于激活状态，并且没有战利品，连灰色物品都没有，那你当天就无法拾取这本魔典了。",
		-- TODO: tw = "",
	},
});
local IN_ORDER_TO_REACH_THIS_RARE_YOU_MUST_DESCRIPTION = createLocalizationString({
	readable = "In order to reach this rare you must use the Observer's Locus Resonator, purchaseable f...",
	constant = "IN_ORDER_TO_REACH_THIS_RARE_YOU_MUST_DESCRIPTION",
	export = true,
	text = {
		en = "In order to reach this rare you must use the Observer's Locus Resonator, purchaseable from Orix the All-Seer, use someone else's portal, or use an item like Falling Flame with a Goblin Glider to help you land in the correct place.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要到达该稀有精英处，你必须使用观察者的定位共鸣器（可从全视者奥里克斯处购买）、使用其他人的传送门，或者使用类似坠落烈焰的物品并搭配地精滑翔器工具包，帮助你在正确的位置着陆。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, ARGUS, ANTORAN_WASTES, {
	n(RARES, {
		n(127090, {	-- Admiral Rel'var
			questID = 48817,
			isDaily = true,
			coord = { 73.6, 71.8, ANTORAN_WASTES },
			sym = {
				{"select","mapID",ANTORAN_WASTES},	-- get Antoran Wastes
				{"find","headerID",SPECIAL},	-- get Special
				{"find","filterID",CLOTH},{"pop"},	-- get Cloth
			},
			groups = {
				i(153324),	-- Eredath Vigilant's Bastion
			},
		}),
		n(127096, {	-- All-Seer Xanarian
			questID = 48818,
			isDaily = true,
			coord = { 76.0, 56.2, ANTORAN_WASTES },
			groups = {
				i(153123),	-- Cracked Radinax Control Gem
			},
		}),
		n(122958, {	-- Blistermaw
			modelScale = 0.80,
			questID = 49183,
			isDaily = true,
			coord = { 61.8, 37.6, ANTORAN_WASTES },
			groups = {
				i(152905),	-- Crimson Slavermaw (MOUNT!)
			},
		}),
		n(127376, {	-- Chief Alchemist Munculus
			questID = 48865,
			isDaily = true,
			coord = { 61.2, 21.6, ANTORAN_WASTES },
			groups = {
				i(153113),	-- Demon's Soulstone
			},
		}),
		n(127084, {	-- Commander Texlaz
			questID = 48816,
			isDaily = true,
			coord = { 80.5, 62.7, ANTORAN_WASTES },
			crs = { 126680 },	-- portal to rare
			groups = {
				i(153123),	-- Cracked Radinax Control Gem (Green Item)
			},
		}),
		n(127703, {	-- Doomcaster Suprax
			description = RUN_THROUGH_ALL_THREE_RUNES_TO_SUMMON_THE_DESCRIPTION,
			questID = 48968,
			isDaily = true,
			coord = { 58.0, 12.0, ANTORAN_WASTES },
			groups = {
				i(153194),	-- Legion Communication Orb (TOY!)
			},
		}),
		n(122999, {	-- Gar'zoth
			questID = 49241,
			isDaily = true,
			coord = { 56.0, 45.8, ANTORAN_WASTES },
			groups = {
				i(153113),	-- Demon's Soulstone
			},
		}),
		n(127288, {	-- Houndmaster Kerrax
			modelScale = 0.73,
			questID = 48821,
			isDaily = true,
			coord = { 63.8, 22.0, ANTORAN_WASTES },
			groups = {
				i(152790),	-- Vile Fiend (MOUNT!)
			},
		}),
		n(126946, {	-- Inquisitor Vethroz
			questID = 48815,
			isDaily = true,
			coord = { 60.6, 48.6, ANTORAN_WASTES },
			groups = {
				i(151543),	-- Technique: Glyph of Fel-Touched Shards (RECIPE!)
			},
		}),
		n(126254, {	-- Lieutenant Xakaar
			questID = 48813,
			isDaily = true,
			coord = { 62.6, 54.4, ANTORAN_WASTES },
			groups = {
				i(153113),	-- Demon's Soulstone
			},
		}),
		n(122947, {	-- Mistress Il'thendra
			questID = 49240,
			isDaily = true,
			coord = { 57.6, 33.6, ANTORAN_WASTES },
			sym = {
				{"select","mapID",KROKUUN},	-- get Krokuun
				{"find","headerID",SPECIAL},	-- get Special
				{"find","filterID",PLATE},{"pop"},	-- get Plate
			},
			groups = {
				i(153327),	-- Mystic Wakener's Dagger
			},
		}),
		n(127705, {	-- Mother Rosula
			description = COLLECT_IMP_MEAT_FROM_FELSPAWN_IMPS_AND_COMBINE_DESCRIPTION,
			modelScale = 0.63,
			questID = 48970,
			isDaily = true,
			coords = {
				{ 65.5, 26.6, ANTORAN_WASTES },	-- Cave Entrance
				{ 66.6, 17.8, ANTORAN_WASTES },	-- Inside the Cave
			},
			cost = {
				{ "i", 152999, 100 },	-- 100x Imp Meat
				{ "i", 153013, 1 },	-- Disgusting Feast
			},
			crs = { 126073 },	-- Felspawn Imp
			groups = {
				i(153252),	-- Rebellious Imp (PET!)
			},
		}),
		n(126040, {	-- Puscilla
			questID = 48809,
			isDaily = true,
			coord = { 64.0, 20.8, ANTORAN_WASTES },
			groups = {
				i(152903),	-- Biletooth Gnasher (MOUNT!)
			},
		}),
		n(126196, {	-- Radix
			coord  = { 72.5, 67.5, ANTORAN_WASTES },
			groups = {
				i(212778, {	-- Grimoire of the Vile Tyrant (CI!)
					description = THE_GRIMOIRE_ONLY_DROPS_WHEN_RADIX_IS_IN_DESCRIPTION,
					timeline = { ADDED_10_2_5 },
				}),
			},
		}),
		n(127706, {	-- Rezira the Seer
			description = IN_ORDER_TO_REACH_THIS_RARE_YOU_MUST_DESCRIPTION,
			questID = 48971,
			isDaily = true,
			coord = { 65.4, 81.4, ANTORAN_WASTES },
			cost = { { "i", 153226, 1 } },	-- 1x Observer's Locus Resonator
			groups = {
				i(153293),	-- Sightless Eye (TOY!)
			},
		}),
		n(127700, {	-- Squadron Commander Vishax
			description = [[~L.COLLECT_SMASHED_PORTAL_GENERATOR_CONDUCTIVE_SHEATH_ARC_CIRCUIT_DESCRIPTION]],
			modelScale = 0.63,
			questID = 48967,
			isDaily = true,
			coord = { 77.5, 74.7, ANTORAN_WASTES },	-- Vishax's Portal
			crs = { 127943 },	-- Vishax's Portal
			groups = {
				i(153253),	-- S.F.E. Interceptor (TOY!)
			},
		}),
		n(127581, {	-- The Many-Faced Devourer
			sourceQuests = { 48870 },	-- The Many-Faced Devourer
			modelScale = 0.63,
			questID = 48966,
			isDaily = true,
			coord = { 54.8, 39.1, ANTORAN_WASTES },
			crs = { 127577 },	-- Bone Effigy
			groups = {
				i(153195),	-- Uuna (PET!)
			},
		}),
		n(126208, {	-- Varga
			modelScale = 0.63,
			questID = 48812,
			isDaily = true,
			coord = { 65.0, 51.6, ANTORAN_WASTES },
			groups = {
				i(153190),	-- Fel-Spotted Egg
			},
		}),
		n(126115, {	-- Ven'orn
			description = [[~L.INSIDE_THE_CAVE_DESCRIPTION]],
			questID = 48811,
			isDaily = true,
			coord = { 66.4, 54.2, ANTORAN_WASTES },
			groups = {
				i(153113),	-- Demon's Soulstone
			},
		}),
		n(127300, {	-- Void Warden Valsuran
			questID = 48824,
			isDaily = true,
			coord = { 55.6, 21.8, ANTORAN_WASTES },
			sym = {
				{"select","mapID",ANTORAN_WASTES},	-- get Antoran Wastes
				{"find","headerID",SPECIAL},	-- get Special
				{"find","filterID",CLOTH},{"pop"},	-- get Cloth
			},
			groups = {
				i(153319),	-- Ardent Vindicator's Greatmace
			},
		}),
		n(126199, {	-- Vrax'thul
			questID = 48810,
			isDaily = true,
			coord = { 53.0, 36.6, ANTORAN_WASTES },
			groups = {
				i(152903),	-- Biletooth Gnasher (MOUNT!)
			},
		}),
		n(127291, {	-- Watcher Aival
			questID = 48822,
			isDaily = true,
			coord = { 53.2, 28.4, ANTORAN_WASTES },
			groups = {
				i(153113),	-- Demon's Soulstone
			},
		}),
		n(127118, {	-- Worldsplitter Skuul
			questID = 48820,
			isDaily = true,
			coord = { 51.6, 54.6, ANTORAN_WASTES },
			sym = {
				{"select","mapID",ANTORAN_WASTES},	-- get Antoran Wastes
				{"find","headerID",SPECIAL},	-- get Special
				{"find","filterID",CLOTH},{"pop"},	-- get Cloth
			},
			groups = {
				i(153312),	-- Praetor's Ornamental Greatsword
			},
		}),
		n(126338, {	-- Wrath-Lord Yarez
			modelScale = 0.65,
			questID = 48814,
			isDaily = true,
			coord = { 61.6, 65.0, ANTORAN_WASTES },
			groups = {
				i(153126),	-- Micro-Artillery Controller (TOY!)
			},
		}),
	}),
});
