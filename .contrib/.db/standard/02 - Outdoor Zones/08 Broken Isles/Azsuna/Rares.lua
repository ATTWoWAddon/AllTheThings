---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CLICK_ON_THE_UNBOUND_RIFT_IN_LEY_RUINS_DESCRIPTION = createLocalizationString({
	readable = "Click on the Unbound Rift in Ley-Ruins of Zarkhenar to start the event. Arcavellus will...",
	constant = "CLICK_ON_THE_UNBOUND_RIFT_IN_LEY_RUINS_DESCRIPTION",
	export = true,
	text = {
		en = "Click on the Unbound Rift in Ley-Ruins of Zarkhenar to start the event. Arcavellus will spawn after a few waves of enemies.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "点击扎肯那尔魔网废墟中的无束裂隙以开始事件。数波敌人之后，阿卡维鲁斯会刷新。",
		-- TODO: tw = "",
	},
});
local DUE_TO_PHASING_ISSUES_YOU_WILL_BE_UNABLE_DESCRIPTION = createLocalizationString({
	readable = "Due to phasing issues, you will be unable to kill Beacher if a Kvaldir WQ is up in the...",
	constant = "DUE_TO_PHASING_ISSUES_YOU_WILL_BE_UNABLE_DESCRIPTION",
	export = true,
	text = {
		en = "Due to phasing issues, you will be unable to kill Beacher if a Kvaldir WQ is up in the area it patrols.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由于位面问题，如果克瓦迪尔世界任务在比彻巡逻的区域刷新，你将无法击杀比彻。",
		-- TODO: tw = "",
	},
});
local SPEAK_TO_TEHD_TO_START_THE_ENCOUNTER_DESCRIPTION = createLocalizationString({
	readable = "Speak to Tehd to start the encounter.",
	constant = "SPEAK_TO_TEHD_TO_START_THE_ENCOUNTER_DESCRIPTION",
	export = true,
	text = {
		en = "Speak to Tehd to start the encounter.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与泰德交谈以开始遭遇战。",
		-- TODO: tw = "",
	},
});
local CLICK_CACHE_OF_INFERNALS_IN_FARONAAR_TO_START_DESCRIPTION = createLocalizationString({
	readable = "Click Cache of Infernals in Faronaar to start the event. Infernal Lord will spawn after...",
	constant = "CLICK_CACHE_OF_INFERNALS_IN_FARONAAR_TO_START_DESCRIPTION",
	export = true,
	text = {
		en = "Click Cache of Infernals in Faronaar to start the event. Infernal Lord will spawn after a few waves of small infernals.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "点击法罗纳尔的地狱火储藏箱以开始事件。几波小地狱火之后，地狱火领主会刷新。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, AZSUNA, {
	n(RARES, sharedData({
		-- #IF AFTER 11.2.5
		isDaily = true,	-- Daily during Legion Remix 2025, and thereafter
		-- #endif
	}, {
		n(107657, {	-- Arcanist Shal'iman
			questID = 42505,
			coord = { 35.4, 33.8, AZSUNA },
			groups = {
				i(141868),	-- Shal'imanacles
			},
		}),
		n(109641, {	-- Arcanor Prime
			questID = 45494,
			-- coord = { , , AZSUNA },
			isDaily = IGNORED_VALUE,
		}),
		n(90244, {	-- Arcavellus
			description = CLICK_ON_THE_UNBOUND_RIFT_IN_LEY_RUINS_DESCRIPTION,
			questID = 37932,
			coord = { 59.8, 11.9, AZSUNA },
			groups = {
				i(129085),	-- Arcavellus' Unbound Spaulders
			},
		}),
		n(91187, {	-- Beacher
			description = DUE_TO_PHASING_ISSUES_YOU_WILL_BE_UNABLE_DESCRIPTION,
			questID = 38238,
			coord = { 32.4, 29.6, AZSUNA },
			groups = {
				i(129067),	-- Sand-Blasted Pauldrons
			},
		}),
		n(107327, {	-- Bilebrain
			questID = 42417,
			coord = { 29.4, 53.4, AZSUNA },
			groups = {
				i(129079),	-- Bile-Resistant Boots
			},
		}),
		n(107127, {	-- Brawlgoth
			questID = 42450,
			coord = { 55.1, 45.7, AZSUNA },
			groups = {
				i(129086),	-- Brawlgoth's Choker
			},
		}),
		n(91100, {	-- Brogozog
			description = SPEAK_TO_TEHD_TO_START_THE_ENCOUNTER_DESCRIPTION,
			questID = 38212,
			coord = { 59.2, 46.3, AZSUNA },
			groups = {
				i(129068),	-- Legion Lord's Spaulder
			},
		}),
		n(107105, {	-- Broodmother Lizax
			questID = 44670,
			coord = { 33.2, 41.6, AZSUNA },
			groups = {
				i(141869),	-- Broodmother Armor
			},
		}),
		n(91289, {	-- Cailyn Paledoom
			questID = 38268,
			coord = { 52.4, 22.8, AZSUNA },
			groups = {
				i(129063),	-- Darkbane Visage
			},
		}),
		n(89846, {	-- Captain Volo'ren
			questID = 37821,
			coord = { 53.4, 43.9, AZSUNA },
			groups = {
				i(129066),	-- Nar'thalas Guard Mantle
			},
		}),
		n(106990, {	-- Chief Bitterbrine
			questID = 42221,
			coord = { 65.5, 56.8, AZSUNA },
			isDaily = IGNORED_VALUE,
			groups = {
				i(129073),	-- Bitterbrine's Signet Ring
			},
		}),
		n(109677, {	-- Chief Treasurer Jabrill
			questID = 45491,
			coord = { 58.9, 76.6, AZSUNA },
			isDaily = IGNORED_VALUE,
		}),
		n(107266, {
			questID = 44673,
			coord = { 27.8, 51.0, AZSUNA },
			timeline = {
				ADDED_8_0_1,
				REMOVED_8_3_0,	-- as of 8.3, no sign of him or his world quest for a very long time
				ADDED_9_2_0,	-- confirmed on 2022-04-02
			},
			groups = {
				i(141871),	-- Soraax's Gauntlets of Command
			},
		}),
		n(90057, {	-- Daggerbeak
			questID = 37869,
			coord = { 51.1, 31.6, AZSUNA },
			groups = {
				i(129084),	-- Daggerbeak's Nesting Legguards
			},
		}),
		n(112637, {	-- Devious Sunrunner
			questID = 44081,
			coord = { 50.5, 52.0, AZSUNA },
			crs = { 112636 },	-- Sinister Leyrunner
		}),
		n(91579, {	-- Doomlord Kazrok
			description = SPEAK_TO_TEHD_TO_START_THE_ENCOUNTER_DESCRIPTION,
			questID = 38352,	-- Kazrok
			coord = { 43.4, 28.2, AZSUNA },
			groups = {
				i(129056),	-- Dreadlord's Hamstring
			},
		}),
		n(105938, {	-- Felwing (Felbats)
			description = SPEAK_TO_TEHD_TO_START_THE_ENCOUNTER_DESCRIPTION,
			questID = 42069,
			coord = { 43.5, 24.6, AZSUNA },
			groups = {
				i(129087),	-- Smooth Felwing Wraps
			},
		}),
		n(89884, {	-- Flog the Captain-Eater
			questID = 37824,
			coord = { 45.1, 57.8, AZSUNA },
			groups = {
				i(129090),	-- Bosun's Acid-Bleached Cape
			},
		}),
		n(89816, {	-- Golza the Iron Fin
			questID = 37820,
			coord = { 65.0, 40.0, AZSUNA },
			groups = {
				i(129091),	-- Golza's Iron Fin
			},
		}),
		n(107136, {	-- Houndmaster Stroxis
			questID = 42286,
			coord = { 30.8, 47.8, AZSUNA },
			groups = {
				i(141873),	-- Felstalker Leash Belt
			},
		}),
		n(90803, {	-- Infernal Lord
			description = CLICK_CACHE_OF_INFERNALS_IN_FARONAAR_TO_START_DESCRIPTION,
			provider = { "o", 240222 },	-- Cache of Infernals
			questID = 38037,
			coord = { 35.2, 50.4, AZSUNA },
			groups = {
				i(129083),	-- Greathelm of Infernal Lords
			},
		}),
		n(107269, {	-- Inquisitor Tivos
			questID = 42376,
			coord = { 28.8, 52.5, AZSUNA },
			groups = {
				i(141874),	-- Inquisitor's Corrupted Cincture
			},
		}),
		n(111939, {	-- Lysanis Shadesoul
			questID = 43956,
			coord = { 43.4, 89.5, AZSUNA },
		}),
		n(89865, {	-- Mrrgrl the Tide Reaver
			questID = 37823,
			coord = { 50.0, 34.6, AZSUNA },
			groups = {
				i(129072),	-- The Violaceous Pearl
			},
		}),
		n(90217, {	-- Normantis the Deposed
			questID = 37928,
			coord = { 49.6, 8.60, AZSUNA },
			groups = {
				i(129061),	-- Cowl of Azure Vengeance
			},
		}),
		n(90901, {	-- Pridelord Meowl
			questID = 38061,
			coord = { 56.1, 29.0, AZSUNA },
			groups = {
				i(138395),	-- Meowl's Mane
			},
		}),
		n(109504, {	-- Ragemaw
			questID = 44108,
			coord = { 34.7, 49.7, AZSUNA },
			groups = {
				i(129075),	-- Ragemaw's Hide
			},
		}),
		n(89016, {	-- Ravyn-Drath
			questID = 37537,
			coord = { 41.1, 41.7, AZSUNA },
			groups = {
				i(129080),	-- Alpha Seal Handwraps
			},
		}),
		n(90505, {	-- Syphonus
			questID = 37989,
			coord = { 67.2, 51.9, AZSUNA },
			groups = {
				i(129064),	-- Arcanetic Plate Greaves
			},
		}),
		n(108136, {	-- The Muscle
			questID = 44671,
			coord = { 58.6, 79.6, AZSUNA },
			groups = {
				i(129081),	-- The Heavyweight Belt
			},
		}),
		n(89850, {	-- The Oracle
			questID = 37822,
			coord = { 59.6, 55.2, AZSUNA },
			groups = {
				i(129065),	-- The Shadow Oracle's Leggings
			},
		}),
		n(91113, {	-- Tide Behemoth
			questID = 38217,
			coord = { 61.3, 62.0, AZSUNA },
			crs = {
				91114,	-- Vignette 2 NPC
				91115,	-- Vignette 3 NPC
			},
			groups = {
				i(129062),	-- Scale Helm of the Frigid Depths
			},
		}),
		n(89650, {	-- Valiyaka the Stormbringer
			questID = 37726,
			coord = { 47.4, 34.4, AZSUNA },
			groups = {
				i(129082),	-- Valiyaka's Weathered Handwraps
			},
		}),
		n(107113, {	-- Vorthax
			questID = 42280,
			coord = { 36.5, 44.0, AZSUNA },
			groups = {
				i(141875),	-- Hauberk of the Wrathblade
			},
		}),
		n(90164, {	-- Warbringer Mox'na
			questID = 37909,
			coords = {
				{ 47.4, 53.0, AZSUNA },
				{ 50.2, 55.6, AZSUNA },
			},
			groups = {
				i(129069),	-- Stalker Collar Bracers
			},
		}),
		-- TODO:
		-- n(101596, {	-- Charfeather }),
		-- n(108255, {	-- Coura, Mistress of Arcana }),
		-- n(109702, {	-- Deepclaw }),
		-- n(109584, {	-- Fjordun }),
		-- n(109630, {	-- Immolian }),
		-- n(103975, {	-- Jade Darkhaven }),
		-- n(109653, {	-- Marblub the Massive }),
		-- n(93622, {	-- Mortiferous }),
		-- n(111434, {	-- Sea King Tidross }),
		-- n(109594, {	-- Stormfeather }),
		-- o(254087, {	-- The Dreadblades
		-- 	i(128872),	-- Rogue Outlaw Hidden Appearance
		-- }),
		-- n(109620, {	-- The Whisperer }),
		-- n(110824, {	-- Tideclaw }),
		-- n(102064, {	-- Torrentius }),
		-- n(109575, {	-- Valakar the Thirsty }),
	})),
});
