---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local INSIDE_THE_SUPPORT_CRECHE_DESCRIPTION = createLocalizationString({
	readable = "Inside The Support Creche.",
	constant = "INSIDE_THE_SUPPORT_CRECHE_DESCRIPTION",
	export = true,
	text = {
		en = "Inside The Support Creche.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在支援育幼所内。",
		-- TODO: tw = "",
	},
});
local IN_AN_UNDERWATER_CAVE_WESTERN_WAYPOINT_IS_THE_DESCRIPTION = createLocalizationString({
	readable = "In an underwater Cave. Western waypoint is the entrance.",
	constant = "IN_AN_UNDERWATER_CAVE_WESTERN_WAYPOINT_IS_THE_DESCRIPTION",
	export = true,
	text = {
		en = "In an underwater Cave. Western waypoint is the entrance.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在水下洞穴中。西侧路径点是入口。",
		-- TODO: tw = "",
	},
});
local CAN_SPAWN_ANYWHERE_ON_THE_ISLE_DESCRIPTION = createLocalizationString({
	readable = "Can spawn anywhere on the isle.",
	constant = "CAN_SPAWN_ANYWHERE_ON_THE_ISLE_DESCRIPTION",
	export = true,
	text = {
		en = "Can spawn anywhere on the isle.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在岛上任意地点刷新。",
		-- TODO: tw = "",
	},
});
local INSIDE_THE_WAR_CRECHE_DESCRIPTION = createLocalizationString({
	readable = "Inside the War Creche.",
	constant = "INSIDE_THE_WAR_CRECHE_DESCRIPTION",
	export = true,
	text = {
		en = "Inside the War Creche.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在战争育幼所内。",
		-- TODO: tw = "",
	},
});
local THE_LEFT_COORDINATES_IS_THE_ENTRANCE_POINT_TO_DESCRIPTION = createLocalizationString({
	readable = "The left coordinates is the entrance point to the cave, the mob is in the middle of the...",
	constant = "THE_LEFT_COORDINATES_IS_THE_ENTRANCE_POINT_TO_DESCRIPTION",
	export = true,
	text = {
		en = "The left coordinates is the entrance point to the cave, the mob is in the middle of the cave.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "左侧坐标是洞穴入口，怪物在洞穴中央。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THE_FORBIDDEN_REACH, {
	timeline = { ADDED_10_0_7 },
	groups = {
		n(RARES, sharedData({
			isDaily = true,
		},{
			n(COMMON_BOSS_DROPS, {
				currency(2122),	-- Storm Sigil
				i(192772, {	-- Ancient Salamanther (MOUNT!)
					crs = {
						200681,	-- Bonesifter Marwak
						200610,	-- Duzalgor <Guardian of the Noxious Brood>
						200537,	-- Gahz'raxes
						200717,	-- Galakhad
						200721,	-- Grugoth the Hullcrusher <Scourge of the Coast>
						200579,	-- Ishyra
						200885,	-- Lady Shaz'ra
						203353,	-- Loot Specialist <Venture Co. Acquisitions>
						201181,	-- Mad-Eye Carrey
						200956,	-- Ookbeard <Irontide "Captain">
						200978,	-- Pyrachniss
						200600,	-- Reisa the Drowned
						200904,	-- Veltrax
						200584,	-- Vraken the Hunter
						200911,	-- Volcanakk
						200960,	-- Warden Entrix
						201013,	-- Wyrmslayer Angvardi
					},
				}),
			}),
			n(200740, {	-- Agni Blazehoof
				coord = { 56.0, 39.4, THE_FORBIDDEN_REACH },
				questID = 73166,
				cost = { { "i", 203407, 1 } },	-- 1x Draconic Suppression Powder
				groups = {
					bo(74331, true),
					dailyReward(74935, {
						i(204226),	-- Blazehoof Ashes
					}),
				},
			}),
			n(200743, {	-- Amephyst
				coord = { 31.0, 60.0, THE_FORBIDDEN_REACH },
				questID = 73168,
				cost = { { "i", 203413, 1 } },	-- 1x Crystal Tuning Fork
				groups = {
					bo(74333, true),
					dailyReward(74936, {
						i(204222),	-- Conductive Ametrine Shard
					}),
					i(204219),	-- Design: Unstable Elementium (RECIPE!)
				},
			}),
			n(200737, {	-- Arcantrix
				coord = { 49.2, 41.8, THE_FORBIDDEN_REACH },
				questID = 73163,
				cost = { { "i", 203412, 1 } },	-- 1x Arcane Dispelling Rune
				groups = {
					bo(74328, true),
					dailyReward(74932, {
						i(204229),	-- Glimmering Rune of Arcantrix
					}),
				},
			}),
			n(200681, {	-- Bonesifter Marwak
				coord = { 41.9, 57.1, THE_FORBIDDEN_REACH },
				questID = 73150,
				groups = {
					bo(74341, true),
					i(193374),	-- Ashenwing (PET!)
				},
			}),
			n(200610, {	-- Duzalgor <Guardian of the Noxious Brood>
				description = INSIDE_THE_SUPPORT_CRECHE_DESCRIPTION,
				coord = { 41.1, 43.9, 2101 },
				questID = 73118,
				groups = {
					bo(74340, true),
				},
			}),
			n(200725, {	-- Faunos <Lord of Fleece>
				coord = { 45.6, 37.2, THE_FORBIDDEN_REACH },
				questID = 73158,
				cost = { { "i", 203417, 1 } },	-- 1x Razor-Sharp Animal Bone
				groups = {
					bo(74322, true),
					dailyReward(74930, {
						i(204231),	-- Kingly Sheepskin Pelt
					}),
				},
			}),
			n(200739, {	-- Fimbol
				coord = { 61.2, 26.8, THE_FORBIDDEN_REACH },
				questID = 73165,
				cost = { { "i", 203411, 1 } },	-- 1x Gnomish Voicebox
				groups = {
					bo(74330, true),
					dailyReward(74934, {
						i(204227),	-- Everflowing Antifreeze
					}),
				},
			}),
			n(200537, {	-- Gahz'raxes
				description = IN_AN_UNDERWATER_CAVE_WESTERN_WAYPOINT_IS_THE_DESCRIPTION,
				coords = {
					{ 25.5, 38.0, THE_FORBIDDEN_REACH },	-- Gahz
					{ 26.8, 41.3, THE_FORBIDDEN_REACH },	-- Cave Entrance
				},
				questID = 73095,
				groups = {
					bo(74337, true),
				},
			}),
			n(200717, {	-- Galakhad
				coord = { 44.0, 78.2, THE_FORBIDDEN_REACH },
				questID = 73152,
				groups = {
					bo(74342, true),
				},
			}),
			n(200722, {	-- Gareed
				coord = { 31.2, 53.6, THE_FORBIDDEN_REACH },
				questID = 73153,
				cost = { { "i", 203415, 1 } },	-- 1x Traditional Morqut Kite
				groups = {
					bo(74321, true),
					dailyReward(74929, {
						i(204225),	-- Perfect Windfeather
					}),
				},
			}),
			n(200721, {	-- Grugoth the Hullcrusher <Scourge of the Coast>
				coord = { 42.9, 90.6, THE_FORBIDDEN_REACH },
				questID = 73154,
				groups = {
					bo(74343, true),
				},
			}),
			n(200579, {	-- Ishyra
				coord = { 39.6, 2.4, THE_FORBIDDEN_REACH },
				questID = 73100,
				groups = {
					bo(74338, true),
				},
			}),
			n(200738, {	-- Kangalo
				coord = { 56.6, 59.0, THE_FORBIDDEN_REACH },
				questID = 73164,
				cost = { { "i", 203416, 1 } },	-- 1x Dormant Lifebloom Seeds
				groups = {
					bo(74329, true),
					dailyReward(74933, {
						i(204228),	-- Undigested Hochenblume Petal
					}),
				},
			}),
			n(200885, {	-- Lady Shaz'ra
				coord = { 59.8, 58.8, THE_FORBIDDEN_REACH },
				questID = 73222,
				groups = {
					bo(74344, true),
					i(197628),	-- Windborne Velocidrake: Plated Neck (MM!)
				},
			}),
			n(203353, {	-- Loot Specialist <Venture Co. Acquisitions>
				description = CAN_SPAWN_ANYWHERE_ON_THE_ISLE_DESCRIPTION,
				-- coord = { X, Y, THE_FORBIDDEN_REACH },
				-- questID = ,
				groups = {
					i(197000),	-- Cliffside Wylderdrake: Coiled Horns (MM!)
				},
			}),
			n(200742, {	-- Luttrok
				coord = { 56.0, 51.6, THE_FORBIDDEN_REACH },
				questID = 73167,
				cost = { { "i", 203409, 1 } },	-- 1x Sparkling Spice Pouch
				groups = {
					bo(74332, true),
					i(193235),	-- Luvvy (PET!)
				},
			}),
			n(201181, {	-- Mad-Eye Carrey
				crs = {
					201182,	-- First Mate Ovdah
					201184,	-- Navigator Bi-Yun
				},
				coord = { 71.2, 39.1, THE_FORBIDDEN_REACH },
				questID = 74283,
				groups = {
					bo(74346, true),
				},
			}),
			n(200621, {	-- Manathema
				coord = { 55.4, 36.4, THE_FORBIDDEN_REACH },
				questID = 73136,
				cost = { { "i", 203410, 1 } },	-- 1x Glowing Crystal Bookmark
				groups = {
					bo(74306, true),
					dailyReward(74927, {
						i(204224),	-- Speck of Arcane Awareness
					}),
				},
			}),
			n(200956, {	-- Ookbeard <Irontide "Captain">
				coord = { 26.6, 41.5, THE_FORBIDDEN_REACH },
				questID = 73366,
				groups = {
					bo(74349, true),
					i(197636),	-- Windborne Velocidrake: Shrieker Pattern (MM!)
				},
			}),
			n(200978, {	-- Pyrachniss
				description = INSIDE_THE_WAR_CRECHE_DESCRIPTION,
				coord = { 67.3, 56.3, 2102 },
				questID = 73385,
				groups = {
					bo(74350, true),
					i(197590),	-- Windborne Velocidrake: Small Head Fin (MM!)
				},
			}),
			n(200600, {	-- Reisa the Drowned
				description = [[~L.IN_A_CAVE_6F95A_DESCRIPTION]],
				coord = { 46.9, 9.8, THE_FORBIDDEN_REACH },
				questID = 73117,
				groups = {
					bo(74339, true),
				},
			}),
			n(200620, {	-- Sir Pinchalot
				coord = { 23.6, 66.4, THE_FORBIDDEN_REACH },
				questID = 73129,
				cost = { { "i", 203419, 1 } },	-- 1x Elusive Croaking Crab
				groups = {
					bo(74305, true),
				},
			}),
			n(200622, {	-- Snarfang
				coord = { 37.0, 47.0, THE_FORBIDDEN_REACH },
				questID = 73138,
				cost = { { "i", 203414, 1 } },	-- 1x Reinforced Pristine Leather
				groups = {
					bo(74307, true),
					dailyReward(74928, {
						i(204232),	-- Slyvern Alpha Claw
					}),
					i(204636),	-- Snarfang's Stomach Sac
				},
			}),
			n(200619, {	-- Tectonus
				coord = { 43.2, 49.6, THE_FORBIDDEN_REACH },
				questID = 73127,
				cost = { { "i", 203418, 1 } },	-- 1x Amplified Quaking Stone
				groups = {
					bo(74300, true),
					dailyReward(74926, {
						i(204233),	-- Impenetrable Elemental Core
					}),
				},
			}),
			n(200730, {	-- Tidesmith Zarviss
				coord = { 80.0, 59.0, THE_FORBIDDEN_REACH },
				questID = 73161,
				cost = { { "i", 203408, 1 } },	-- 1x Ancient Ceremonial Trident
				groups = {
					bo(74325, true),
					dailyReward(74931, {
						i(204230),	-- Dense Seaforged Javelin
					}),
				},
			}),
			n(200904, {	-- Veltrax
				coord = { 76.4, 64.6, THE_FORBIDDEN_REACH },
				questID = 73229,
				groups = {
					bo(74345, true),
				},
			}),
			n(200584, {	-- Vraken the Hunter
				coord = { 59.9, 42.9, THE_FORBIDDEN_REACH },
				questID = 73111,
				groups = {
					bo(74336, true),
					i(193364),	-- Scruffles (PET!)
				},
			}),
			n(200911, {	-- Volcanakk
				description = THE_LEFT_COORDINATES_IS_THE_ENTRANCE_POINT_TO_DESCRIPTION,
				coords = {
					{ 74.51, 54.61, THE_FORBIDDEN_REACH },	-- Entrance
					{ 78.51, 49.61, THE_FORBIDDEN_REACH },	-- Mob itself
				},
				questID = 73225,
				groups = {
					bo(74351, true),
					i(197617),	-- Windborne Velocidrake: Heavy Scales (MM!)
				},
			}),
			n(200960, {	-- Warden Entrix
				description = INSIDE_THE_WAR_CRECHE_DESCRIPTION,
				coord = { 42.0, 83.8, 2102 },
				questID = 73367,
				groups = {
					bo(74348, true),
					i(191930),	-- Wakyn (PET!)
				},
			}),
			n(201013, {	-- Wyrmslayer Angvardi
				crs = { 201310 },	-- Nidharr
				coord = { 63.6, 25.5, THE_FORBIDDEN_REACH },
				questID = 73409,
				groups = {
					bo(74347, true),
					i(197609),	-- Windborne Velocidrake: White Horns (MM!)
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THE_FORBIDDEN_REACH, {
			n(RARES, {
				timeline = { ADDED_10_0_7 },
				groups = {
					q(74937),	-- Sir Pinchalot secondary kill questID
					q(74938),	-- Luttrok secondary kill questID
				},
			}),
		}),
	}),
}));
