---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local JUMP_ON_HIM_TIMES_DESCRIPTION = createLocalizationString({
	readable = "Jump on him 10 times.",
	constant = "JUMP_ON_HIM_TIMES_DESCRIPTION",
	export = true,
	text = {
		en = "Jump on him 10 times.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "跳到他身上10次。",
		-- TODO: tw = "",
	},
});
local FLIES_ABOVE_THE_CHASM_BETWEEN_THE_COREWAY_LANDING_DESCRIPTION = createLocalizationString({
	readable = "Flies above the chasm between the Coreway Landing and The Archaedas Gate.",
	constant = "FLIES_ABOVE_THE_CHASM_BETWEEN_THE_COREWAY_LANDING_DESCRIPTION",
	export = true,
	text = {
		en = "Flies above the chasm between the Coreway Landing and The Archaedas Gate.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在核心通道登陆点与阿扎达斯之门之间的峡谷上方飞行。",
		-- TODO: tw = "",
	},
});
local ATTACK_NEARBY_PROTOSHARDS_IN_ORDER_TO_PROVOKE_THE_DESCRIPTION = createLocalizationString({
	readable = "Attack nearby Protoshards in order to provoke the Mother into attacking you.",
	constant = "ATTACK_NEARBY_PROTOSHARDS_IN_ORDER_TO_PROVOKE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Attack nearby Protoshards in order to provoke the Mother into attacking you.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "攻击附近的原始碎片，以激怒母体主动攻击你。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(RARES, sharedData({ isDaily = true }, {
		--[[n(COMMON_BOSS_DROPS, {
			isDaily = IGNORED_VALUE,
			crs = {
			},
			groups = {
			},
		}),--]]
		n(262574, {	-- Aurak the Earthen-Bane
			coord = { 23.0, 46.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99293,
			groups = {
				i(288653),	-- Titan Attendant's Enforcer
				hqt_bonusRenown(99762, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Aurak the Earthen-Bane
			},
		}),
		--n(XXXXXX, {	-- Deep-Lost Captive	// Currently bugged. Requires 25 skill of Midnight Mining, Mine is maxed
		--	coord = { 84.6, 63.3, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		--	questID = XXXXX,
		--	groups = {
		--		i(XXXXX),	-- 
		--		hqt_bonusRenown(XXXXX, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Deep-Lost Captive
		--	},
		--}),
		n(262579, {	-- Famished of Maragaz
			coord = { 58.1, 71.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			cr = 262640,	-- Famished of Maragaz
			questID = 99302,
			groups = {
				i(288652),	-- Ruined Maragaz Shortsword
				hqt_bonusRenown(99767, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Famished of Maragaz
			},
		}),
		n(262569, {	-- Fractzhon <The Quarrysire>
			coord = { 67.0, 67.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 98211,
			groups = {
				i(288639),	-- Glowworm Galoshes
				hqt_bonusRenown(99725, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Fractzhon
			},
		}),
		n(262573, {	-- Gloog
			description = JUMP_ON_HIM_TIMES_DESCRIPTION,
			coord = { 18.7, 74.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99315,
			groups = {
				i(288658),	-- Warglaive of Pain
				hqt_bonusRenown(99761, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Gloog
			},
		}),
		n(262664, {	-- Kyanaxx
			description = FLIES_ABOVE_THE_CHASM_BETWEEN_THE_COREWAY_LANDING_DESCRIPTION,
			coords = {
				{ 39.9, 51.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				{ 52.7, 58.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				{ 64.2, 48.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			},
			questID = 100135,
			groups = {
				i(290287),	-- Core of Kyanaxx (QS!)
				i(291851),	-- Wandering Drake's Boots
				hqt_bonusRenown(100220, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Kyanaxx
			},
		}),
		n(262567, {	-- Lenticle, the Manifest Abyss
			coord = { 81.1, 50.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 98207,
			groups = {
				i(288648),	-- Lenticle's Right Hand
				hqt_bonusRenown(99716, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Lenticle
			},
		}),
		n(262577, {	-- Lombercrysh
			coord = { 31.4, 55.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99299,
			groups = {
				i(288636),	-- Azerite-Soaked Shoulderpads
				i(288633),	-- Remains of Lombercrysh
				hqt_bonusRenown(99765, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Lombercrysh
			},
		}),
		n(262570, {	-- Obsid the Fractured
			coord = { 71.5, 85.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99314,
			groups = {
				i(288644),	-- Crystal-Gorger's Bracelets
				hqt_bonusRenown(99732, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Obsid the Fractured
			},
		}),
		n(262581, {	-- Pressurewrought
			coord = { 24.3, 36.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99305,
			groups = {
				i(288649),	-- Mantleglass Labrys
				hqt_bonusRenown(99769, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Pressurewrought
			},
		}),
		n(262571, {	-- Protocrystallis <Mother of Quartz>
			description = ATTACK_NEARBY_PROTOSHARDS_IN_ORDER_TO_PROVOKE_THE_DESCRIPTION,
			coord = { 55.9, 67.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 98214,
			groups = {
				i(288642),	-- Mantleglass Chainrobe
				hqt_bonusRenown(99736, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Mother of Quartz
			},
		}),
		n(262576, {	-- Riftbender Tozhae
			coord = { 38.3, 30.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99298,
			groups = {
				i(288647),	-- Riftbender's Plate Wristguards
				hqt_bonusRenown(99764, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Riftbender Tozhae
			},
		}),
		n(262575, {	-- Riftwatcher Chorlius
			coord = { 66.9, 30.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99297,
			groups = {
				i(288643),	-- Riftwatcher's Mail Spaulders
				hqt_bonusRenown(99763, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Riftwatcher Chorlius
			},
		}),
		n(262578, {	-- Slabslate
			coord = { 30.4, 22.3, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99316,
			groups = {
				i(288631),	-- Drape of the Worldcore Wanderer
				hqt_bonusRenown(99766, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Slabslate
			},
		}),
		-- The Kai-Maea-Ragh
		n(262572, {	-- The Unsleeping Crag
			coord = { 37.7, 70.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99285,
			groups = {
				i(288655),	-- Sleepless Crag's Toothpick
				hqt_bonusRenown(99760, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: The Unsleeping Crag
			},
		}),
	})),
});
