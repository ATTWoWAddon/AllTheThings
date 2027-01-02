---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_SOMEONE_WITH_RENOWN_WITH_THE_CARTELS_OF_DESCRIPTION = createLocalizationString({
	readable = "Requires someone with Renown 6 with the Cartels of Undermine and in possession of a 'Ca...",
	constant = "REQUIRES_SOMEONE_WITH_RENOWN_WITH_THE_CARTELS_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Requires someone with Renown 6 with the Cartels of Undermine and in possession of a 'Canister of Darkfuse Solution' to interact with the De-Pollution Station X1119 to start an event to spawn it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要一名与安德麦财阀名望达到 6 并持有“暗熔溶液罐”的玩家，与除污站 X1119 互动来启动事件，使其刷新。",
		-- TODO: tw = "",
	},
});
local CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_DESCRIPTION = createLocalizationString({
	readable = "Can be summoned by anyone who has a contract with the Steamwheedle Cartel.",
	constant = "CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_DESCRIPTION",
	export = true,
	text = {
		en = "Can be summoned by anyone who has a contract with the Steamwheedle Cartel.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任何与热砂港财阀签有契约的人都可以召唤。",
		-- TODO: tw = "",
	},
});
local CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_3E4F4_DESCRIPTION = createLocalizationString({
	readable = "Can be summoned by anyone who has a contract with the Bilgewater Cartel.",
	constant = "CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_3E4F4_DESCRIPTION",
	export = true,
	text = {
		en = "Can be summoned by anyone who has a contract with the Bilgewater Cartel.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任何与锈水财阀签有契约的人都可以召唤。",
		-- TODO: tw = "",
	},
});
local CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_22591_DESCRIPTION = createLocalizationString({
	readable = "Can be summoned by anyone who has a contract with the Venture Co.",
	constant = "CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_22591_DESCRIPTION",
	export = true,
	text = {
		en = "Can be summoned by anyone who has a contract with the Venture Co.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任何与风险投资公司签有契约的人都可以召唤。",
		-- TODO: tw = "",
	},
});
local CAN_BE_SUMMONED_BY_ANYOME_WHO_HAS_A_DESCRIPTION = createLocalizationString({
	readable = "Can be summoned by anyome who has a contract with the Blackwater Cartel.",
	constant = "CAN_BE_SUMMONED_BY_ANYOME_WHO_HAS_A_DESCRIPTION",
	export = true,
	text = {
		en = "Can be summoned by anyome who has a contract with the Blackwater Cartel.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任何与黑水财阀签有契约的人都可以召唤。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, UNDERMINE, {
	n(RARES, {
		n(COMMON_BOSS_DROPS, {
			crs = {
				231012,	-- Candy Stickemup
				230828,	-- Chief Foreman Gutso
				231310,	-- Darkfuse Precipitant
				230746,	-- Ephemeral Agent Lathyd
				230840,	-- Flyboy Snooty
				234499,	-- Giovante
				-- 230935,	-- Grease
				-- 230936,	-- Grime
				231017,	-- Grimewick
				234480,	-- M.A.G.N.O.
				230995,	-- Nitro
				230934,	-- Ratspit
				230979,	-- S.A.L.
				230931,	-- Scrapbeak
				233471,	-- Scrapchewer
				-- 230947,	-- Slimesby
				230800,	-- Slugger the Smart
				231288,	-- Swigs Farsight
				230940,	-- Tally Doublespeak
				230793,	-- The Junk-Wall
				230951,	-- Thwack
				230946,	-- V.V. Goosworth
				233472,	-- Voltstrike the Charged
			},
			groups = {
				i(234415),	-- Handcrank Casing
				i(234386),	-- Handcrank Fuel Injector
				i(234381),	-- Handcrank Fuel Tank
				i(234417),	-- Handcrank Gears
				i(234420),	-- Handcrank Mounting System
				i(234741),	-- Miscellaneous Mechanica
				i(234416),	-- Steamboil Casing
				i(234387),	-- Steamboil Fuel Injector
				i(234380),	-- Steamboil Fuel Tank
				i(234418),	-- Steamboil Gears
				i(234419),	-- Steamboil Mounting System
			},
		}),
		n(QUESTS, {
			-- Renown 6 + one of cartel hqt locked
			-- TODO: as of 59241 kills count and quest also counted as completed, despite you cannot pop them by yourself, unless you are with proper contract
			q(85013, {	-- Darkfuse Precipitant
				provider = { "n", 231329 },	-- De-Pollution Station X1119
				coord = { 41.2, 91.4, UNDERMINE },
				isWeekly = true,
				groups = {
					objective(2, {	-- 0/1 Darkfuse Precipitant slain
						provider = { "n", 231310 },	-- Darkfuse Precipitant
						coord = { 41.4, 92.0, UNDERMINE },
					}),
				},
			}),
			q(86414, {	-- Magno-Scrapper 9000
				-- sourceQuests = { 84951 },	-- HQT: Bilgewater Cartel weekly contract
				provider = { "n", 234819 },	-- Ragzy Cashgrab
				coord = { 40.0, 22.4, UNDERMINE },
				isWeekly = true,
				groups = {
					objective(2, {	-- 0/1 M.A.G.N.O. slain
						provider = { "n", 234480 },	-- M.A.G.N.O.
						coord = { 39.8, 22.0, UNDERMINE },
					}),
					o(503440),	-- Discarded Goods
				},
			}),
			q(86390, {	-- Noggenfogger Nuisance
				-- sourceQuests = { 84952 },	-- HQT: Steamwheedle Cartel weekly contract
				provider = { "n", 234751 },	-- Noggenfogger Recall Technician
				coord = { 32.0, 76.5, UNDERMINE },
				isWeekly = true,
				groups = {
					objective(2, {	-- 0/1 Giovante slain
						provider = { "n", 234499 },	-- Giovante <Unwitting Trial>
						coord = { 31.2, 75.6, UNDERMINE },
					}),
				},
			}),
			q(86428, {	-- Voltstrike the Charged
				-- sourceQuests = { 84954 },	-- HQT: Blackwater Cartel weekly contract
				provider = { "n", 234834 },	-- Boatwright Frankle
				coord = { 61.4, 25.2, UNDERMINE },
				isWeekly = true,
				groups = {
					objective(2, {	-- 0/1 Voltstrike the Charged slain
						provider = { "n", 233472 },	-- Voltstrike the Charged
						coord = { 62.8, 26.2, UNDERMINE },
					}),
					i(234971),	-- Chunk of Charged Glass (QI!)
					o(503450),	-- Chunk of Charged Glass
				},
			}),
			q(86431, {	-- Scrapchewer
				-- sourceQuests = { 84953 },	-- HQT: Venture Co. weekly contract
				provider = { "n", 236035 },	-- Scrapminer Krazzik
				coord = { 56.7, 79.0, UNDERMINE },
				isWeekly = true,
				groups = {
					objective(2, {	-- 0/1 Scrapchewer slain
						provider = { "n", 233471 },	-- Scrapchewer <Workplace Liability>
						coord = { 57.0, 78.8, UNDERMINE },
					}),
					i(234970),	-- Partially-Drained Battery (QI!)
					o(508727),	-- Partially-Drained Battery
				},
			}),
		}),
		n(231012, {	-- Candy Stickemup
			coord = { 42.2, 76.7, UNDERMINE },
			questID = 84927,	-- Candy Stickemup
			isDaily = true,
			groups = {
				i(235347),	-- 100% Sharp Glimmerblade
				i(235348),	-- Back Alley Shank
				i(235304),	-- Gutter Rat Mask
				i(235310),	-- Flashy Patchwork Trousers
				i(235327),	-- Mend-and-Match Shoulderpads
				i(235320),	-- S.1.Z.Z.L.E.S.T.E.P Boots
			},
		}),
		n(230828, {	-- Chief Foreman Gutso
			coord = { 59.5, 84.7, UNDERMINE },
			questID = 84907,
			isWeekly = true,
			groups = {
				i(235357),	-- Bulletscar Barricade
				i(235300),	-- Cloak of Mecha Shards
				i(235351),	-- Hypersteel CX4 Greatsword
				i(235311),	-- Rocket-Powered Shoulderguards
			},
		}),
		n(231310, {	-- Darkfuse Precipitant
			description = REQUIRES_SOMEONE_WITH_RENOWN_WITH_THE_CARTELS_OF_DESCRIPTION,
			crs = {
				231329,	-- De-Pollution Station X1119
				231336,	-- Vignette Bunny [DNT]
			},
			cost = { { "i", 229823, 1 } },	-- Canister of Darkfuse Solution
			coord = { 41.2, 91.4, UNDERMINE },
			questID = 90492,
			isWeekly = true,
			groups = {
				i(229955),	-- Darkfuse Spy-Eye (MOUNT!)
				i(235832),	-- Oil-Splattered Cloak
				i(235467),	-- Ominous Oil Residue
				i(235834),	-- Rocketgrip Turboslicer
				i(235833),	-- Serrated Slickgrip
			},
		}),
		n(230746, {	-- Ephemeral Agent Lathyd
			coord = { 26.5, 68.4, UNDERMINE },
			questID = 84877,
			isWeekly = true,
			groups = {
				i(235309),	-- Gloomshroud Robe
				i(235352),	-- Netherflare Wand
				i(235350),	-- Void-forged Cudgel
			},
		}),
		n(230840, {	-- Flyboy Snooty
			coord = { 60.6, 9.6, UNDERMINE },
			questID = 84911,
			isWeekly = true,
			groups = {
				i(235300),	-- Cloak of Mecha Shards
				i(235351),	-- Hypersteel CX4 Greatsword
				i(235315),	-- Rocketstep Boots
				i(235312),	-- Snooty's Aviator Bindings
				i(235316),	-- Whirly-Giggle Windwhir Wrap
			},
		}),
		n(234499, {	-- Giovante
			description = CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_DESCRIPTION,
			coord = { 32.0, 76.5, UNDERMINE },
			crs = { 234751 },	-- Noggenfogger Recall Technician
			questID = 90489,
			isWeekly = true,
			groups = {
				i(235824),	-- Flame Sputterer
				i(235310),	-- Flashy Patchwork Trousers
				i(235327),	-- Mend-and-Match Shoulderpads
				i(235320),	-- S.1.Z.Z.L.E.S.T.E.P Boots
				i(235823),	-- Scrap-Plated Pants
			},
		}),
		n(231017, {	-- Grimewick
			coord = { 67.5, 33.5, UNDERMINE },
			questID = 84928,
			isDaily = true,
			groups = {
				i(235323),	-- Blastshell Bracers
				i(235303),	-- Seafused Brimstone Band
				i(235319),	-- Tidebomb Chestpiece
			},
		}),
		n(234480, {	-- M.A.G.N.O. (Aurumensis)
			description = CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_3E4F4_DESCRIPTION,
			coord = { 36.7, 26.3, UNDERMINE },
			crs = {
				234819,	-- Magno-Scrapper 9000
			},
			questID = 90488,
			isWeekly = true,
			groups = {
				i(235835),	-- Braided Wire Wrap
				i(235300),	-- Cloak of Mecha Shards
				i(235351),	-- Hypersteel CX4 Greatsword
				i(235836),	-- Gas-Powered Chainblade
			},
		}),
		n(230995, {	-- Nitro
			coord = { 47.0, 55.7, UNDERMINE },
			questID = 84926,	-- Nitro
			isDaily = true,
			groups = {
				i(235318),	-- Ironfang Plate Legguards
				i(235325),	-- Rusthide Gloves
				i(235324),	-- Scavenger's Lost Bind
			},
		}),
		n(230934, {	-- Ratspit
			crs = {
				230935,	-- Grease
				230936,	-- Grime
			},
			coord = { 25.3, 36.7, UNDERMINE },
			questID = 84918,	-- Court of Rats
			isDaily = true,
			groups = {
				i(235308),	-- Filthtread Boots
				i(235359),	-- Ratfang Toxin
				i(235326),	-- Ratspit's Heirloom Wristwraps
			},
		}),
		n(230979, {	-- S.A.L.
			coord = { 41.8, 25.3, UNDERMINE },
			questID = 84922,
			isDaily = true,
			groups = {
				i(235300),	-- Cloak of Mecha Shards
				i(235351),	-- Hypersteel CX4 Greatsword
				i(235322),	-- Junkyard Clawguards
				i(235315),	-- Rocketstep Boots
				i(235356),	-- Sapper's Spark Reactor
				i(235302),	-- Shockwave Pendant
			},
		}),
		n(230931, {	-- Scrapbeak
			coord = { 68.6, 81.2, UNDERMINE },
			questID = 84917,	-- Scrapbeak
			isDaily = true,
			groups = {
				i(235301),	-- Drape of the Dazzling Feather
				i(235321),	-- Feather-Spike Girdle
				i(235305),	-- Golfer's Truestrike Gloves
			},
		}),
		n(233471, {	-- Scrapchewer
			description = CAN_BE_SUMMONED_BY_ANYONE_WHO_HAS_A_22591_DESCRIPTION,
			coord = { 56.8, 79.0, UNDERMINE },
			crs = {
				234911,	-- Vignette Bunny [DNT]
				234832,	-- Krazzik's Drill Rig
			},
			questID = 90491,
			isWeekly = true,
			groups = {
				i(235831),	-- Battery-Powered Longshank
				i(235830),	-- Unstable Missilecaps
				i(235829),	-- Welded Scrap Hood
			},
		}),
		n(230947, {	-- Slimesby (has its own criteria, so listing it to allow automation to nest the criteria into it, seems to only drop junk items however)
			crs = { 230946 },	-- V.V. Goosworth
			coord = { 36.9, 78.2, UNDERMINE },
		}),
		n(230800, {	-- Slugger the Smart
			coord = { 52.3, 40.8, UNDERMINE },
			questID = 84895,
			isWeekly = true,
			groups = {
				i(235347),	-- 100% Sharp Glimmerblade
				i(235310),	-- Flashy Patchwork Trousers
				i(235327),	-- Mend-and-Match Shoulderpads
				i(235320),	-- S.1.Z.Z.L.E.S.T.E.P Boots
				i(235349),	-- Shadowfume Club
			},
		}),
		n(231288, {	-- Swigs Farsight
			coord = { 41.3, 43.6, UNDERMINE },
			questID = 85004,	-- Swigs Farsight
			isDaily = true,
			groups = {
				i(235347),	-- 100% Sharp Glimmerblade
				i(235310),	-- Flashy Patchwork Trousers
				i(235314),	-- Knightrider's Steelfists
				i(235327),	-- Mend-and-Match Shoulderpads
				i(235320),	-- S.1.Z.Z.L.E.S.T.E.P Boots
				i(235307),	-- Smoketrail Belt
			},
		}),
		n(230940, {	-- Tally Doublespeak
			coord = { 36.2, 43.3, UNDERMINE },
			questID = 84919,	-- Tally Doublespeak
			isDaily = true,
			groups = {
				i(235328),	-- Boots of the Silver Tongue
				i(235310),	-- Flashy Patchwork Trousers
				i(235355),	-- Gossi-blin's Baton
				i(235327),	-- Mend-and-Match Shoulderpads
				i(235320),	-- S.1.Z.Z.L.E.S.T.E.P Boots
			},
		}),
		n(230793, {	-- The Junk-Wall
			coord = { 63.6, 50.3, UNDERMINE },
			questID = 84884,	-- Junk Wall
			isWeekly = true,
			groups = {
				i(235300),	-- Cloak of Mecha Shards
				i(235351),	-- Hypersteel CX4 Greatsword
				i(235315),	-- Rocketstep Boots
				i(235354),	-- Scrapblaster Lance
				i(235313),	-- Shockproof Helm
			},
		}),
		n(230951, {	-- Thwack
			coord = { 54.1, 50.3, UNDERMINE },
			questID = 84921,	-- Thwack
			isDaily = true,
			groups = {
				i(235347),	-- 100% Sharp Glimmerblade
				i(235317),	-- Chestplate of the Ultimatum
				i(235353),	-- Debtsmasher Axe
				i(235310),	-- Flashy Patchwork Trousers
				i(235327),	-- Mend-and-Match Shoulderpads
				i(235320),	-- S.1.Z.Z.L.E.S.T.E.P Boots
			},
		}),
		n(230946, {	-- V.V. Goosworth
			crs = { 230947 },	-- Slimesby
			coord = { 36.9, 78.2, UNDERMINE },
			questID = 84920,
			isDaily = true,
			groups = {
				i(235347),	-- 100% Sharp Glimmerblade
				i(235329),	-- Cowl of Acidic Mire
				i(235310),	-- Flashy Patchwork Trousers
				i(235327),	-- Mend-and-Match Shoulderpads
				i(235306),	-- Ooze-fused Mantle
				i(235320),	-- S.1.Z.Z.L.E.S.T.E.P Boots
			},
		}),
		n(233472, {	-- Voltstrike the Charged
			description = CAN_BE_SUMMONED_BY_ANYOME_WHO_HAS_A_DESCRIPTION,
			crs = { 234889 },	-- Vignette Bunny
			coord = { 62.7, 26.1, UNDERMINE },
			questID = 90490,
			isWeekly = true,
			groups = {
				i(235373),	-- Abyssal Volt
				i(235826),	-- Electric Wristrags
				i(235828),	-- Electrocution Warning
				i(235827),	-- Statically Charged Vest
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(UNDERMINE, {
			timeline = { ADDED_11_1_0 },
			groups = {
				n(RARES, {	-- Orphaned Cartel Rare HQTs, used to trigger on each kill, no longer trigger at all?
					q(85010),	-- Related to killing Darkfuse Precipitant
					q(86298),	-- Related to killing M.A.G.N.O.
					q(86307),	-- Related to killing Giovante
					q(85777),	-- Related to killing Voltstrike
					q(85778),	-- Related to killing Scrapchewer
				}),
			},
		}),
	}),
}));
