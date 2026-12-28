-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
profession(HERBALISM, {
	header(HEADERS.SpellWithRank, 2366, {	-- Herb Gathering (Apprentice)
		symselector = SymSelector.HERBALISM_APPRENTICE,
		groups = {
			r(2383, {	-- Find Herbs [Rank 1]
				rank = 1,
			}),
			r(2366, {	-- Herb Gathering (Apprentice)
				lvl = 5,
				rank = 1,
			}),
		},
	}),
	header(HEADERS.SpellWithRank, 2368, {	-- Herb Gathering (Journeyman)
		symselector = SymSelector.HERBALISM_JOURNEYMAN,
		groups = {
			r(2368, {	-- Herb Gathering (Journeyman)
				lvl = 10,
				rank = 2,
			}),
		},
	}),
	header(HEADERS.SpellWithRank, 3570, {	-- Herb Gathering (Expert)
		symselector = SymSelector.HERBALISM_EXPERT,
		groups = {
			r(3570, {	-- Herb Gathering (Expert)
				lvl = 20,
				rank = 3,
			}),
		},
	}),
	header(HEADERS.SpellWithRank, 11993, {	-- Herb Gathering (Artisan)
		symselector = SymSelector.HERBALISM_ARTISAN,
		groups = {
			r(11993, {	-- Herb Gathering (Artisan)
				lvl = 35,
				rank = 4,
			}),
		},
	}),
	n(GATHERING_HEADER, sharedData({ requireSkill = HERBALISM }, {
		o(142141, {	-- Arthas' Tears (Scourge)
			learnedAt = 220,
			maps = {
				MAP.EASTERN_PLAGUELANDS,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(
				8836,	-- Arthas' Tears
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176642, {	-- Arthas' Tears (Felwood)
			learnedAt = 220,
			maps = { MAP.FELWOOD },
			sym = gather(
				8836,	-- Arthas' Tears
				11514,	-- Fel Creep
				249424	-- Rosecap
			),
		}),
		o(176589, {	-- Black Lotus
			description = "Black Lotus is a rare spawn, and can spawn in place of other herbs.",
			learnedAt = 300,
			maps = {
				MAP.BURNING_STEPPES,
				MAP.SILITHUS,
				MAP.WINTERSPRING,
				MAP.EASTERN_PLAGUELANDS,
			},
			sym = gather(
				13468,	-- Black Lotus
				249274	-- Stranglevine
			),
		}),
		o(142143, {	-- Blindweed
			learnedAt = 235,
			maps = {
				MAP.SWAMP_OF_SORROWS,
				MAP.UNGORO_CRATER,
			},
			sym = gather(
				8839,	-- Blindweed
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(1621, {	-- Briarthorn
			learnedAt = 70,
			maps = {
				MAP.REDRIDGE_MOUNTAINS,
				MAP.SILVERPINE_FOREST,
				MAP.DUSKWOOD,
				MAP.WESTFALL,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.WETLANDS,
				MAP.ASHENVALE,
				MAP.LOCH_MODAN,
				MAP.DARKSHORE,
				MAP.STONETALON_MOUNTAINS,
			},
			sym = gather(
				2450,	-- Briarthorn
				2452,	-- Swiftthistle
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(3729, {	-- Briarthorn (The Barrens)
			-- Note: This node get replaced by o(1621) at an unknown point between MOP and TWW.
			learnedAt = 70,
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2450,	-- Briarthorn
				2452,	-- Swiftthistle
				249399,	-- Frilled Lichen
				5056	-- Root Sample
			),
		}),
		o(1622, {	-- Bruiseweed
			learnedAt = 100,
			maps = {
				MAP.REDRIDGE_MOUNTAINS,
				MAP.STONETALON_MOUNTAINS,
				MAP.ASHENVALE,
				MAP.DUSKWOOD,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.WETLANDS,
				MAP.WESTFALL,
				MAP.THOUSAND_NEEDLES,
				MAP.DESOLACE,
				MAP.LOCH_MODAN,
				MAP.SILVERPINE_FOREST,
				MAP.DARKSHORE,
				MAP.ARATHI_HIGHLANDS,
				MAP.THE_BARRENS,
			},
			sym = gather(
				2453,	-- Bruiseweed
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(3730, {	-- Bruiseweed (The Barrens/Stonetalon Mountains)
			-- Note: This node get replaced by o(1622) at an unknown point between MOP and TWW.
			learnedAt = 100,
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2453,	-- Bruiseweed
				249399,	-- Frilled Lichen
				5056	-- Root Sample
			),
		}),
		o(2044, {	-- Dragon's Teeth [CATA+] / Wintersbite
			learnedAt = 195,
			maps = { MAP.HILLSBRAD_FOOTHILLS },
			sym = gather(
				3819,	-- Wintersbite
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(176584, {	-- Dreamfoil
			learnedAt = 270,
			maps = {
				MAP.AZSHARA,
				MAP.EASTERN_PLAGUELANDS,
				MAP.UNGORO_CRATER,
				MAP.BURNING_STEPPES,
				MAP.WESTERN_PLAGUELANDS,
				MAP.SILITHUS,
			},
			sym = gather(
				13463,	-- Dreamfoil
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176639, {	-- Dreamfoil (Felwood)
			learnedAt = 270,
			maps = { MAP.FELWOOD },
			sym = gather(
				13463,	-- Dreamfoil
				13468,	-- Black Lotus
				11514	-- Fel Creep
			),
		}),
		o(1619, {	-- Earthroot
			learnedAt = 15,
			maps = {
				MAP.ZEPHRAS_ISLE,
				MAP.MULGORE,
				MAP.REDRIDGE_MOUNTAINS,
				MAP.TIRISFAL_GLADES,
				MAP.DUN_MOROGH,
				MAP.TELDRASSIL,
				MAP.ELWYNN_FOREST,
				MAP.DUROTAR,
				MAP.DARKSHORE,
				MAP.SILVERPINE_FOREST,
				MAP.THE_BARRENS,
				MAP.WESTFALL,
				MAP.LOCH_MODAN,
			},
			sym = gather(
				2449,	-- Earthroot
				249399,	-- Frilled Lichen
				268415	-- Commonplace Herb Seeds
			),
		}),
		o(3726, {	-- Earthroot (The Barrens)
			-- Note: This node get replaced by o(1619) at an unknown point between MOP and TWW.
			learnedAt = 15,
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2449,	-- Earthroot
				5056,	-- Root Sample
				249399	-- Frilled Lichen
			),
		}),
		o(2042, {	-- Fadeleaf
			learnedAt = 160,
			maps = {
				MAP.DUSTWALLOW_MARSH,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STRANGLETHORN_VALE,
				MAP.ARATHI_HIGHLANDS,
				MAP.SWAMP_OF_SORROWS,
				MAP.BADLANDS,
				MAP.THE_HINTERLANDS,
			},
			sym = gather(
				3818,	-- Fadeleaf
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(2866, {	-- Firebloom
			learnedAt = 205,
			maps = {
				MAP.SEARING_GORGE,
				MAP.TANARIS,
				MAP.BLASTED_LANDS,
				MAP.BADLANDS,
			},
			sym = gather(
				4625,	-- Firebloom
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(142144, {	-- Ghost Mushroom
			coords = {
				{ 58.0, 41.2, MAP.THE_HINTERLANDS },
				{ 55.8, 68.1, MAP.THE_HINTERLANDS },
				{ 57.0, 81.0, MAP.THE_HINTERLANDS },
			},
			learnedAt = 245,
			maps = {
				MAP.THE_HINTERLANDS,
				MAP.DESOLACE,
			},
			sym = gather(
				8845,	-- Ghost Mushroom
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176583, {	-- Golden Sansam
			learnedAt = 260,
			maps = {
				MAP.AZSHARA,
				MAP.UNGORO_CRATER,
				MAP.EASTERN_PLAGUELANDS,
				MAP.BURNING_STEPPES,
				MAP.THE_HINTERLANDS,
				MAP.SILITHUS,
				MAP.FERALAS,
			},
			sym = gather(
				13464,	-- Golden Sansam
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176638, {	-- Golden Sansam (Felwood)
			learnedAt = 260,
			maps = { MAP.FELWOOD },
			sym = gather(
				13464,	-- Golden Sansam
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(2046, {	-- Goldthorn
			learnedAt = 170,
			maps = {
				MAP.STRANGLETHORN_VALE,
				MAP.RIVERGLADES,
				MAP.FERALAS,
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSTWALLOW_MARSH,
				MAP.SWAMP_OF_SORROWS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.THE_HINTERLANDS,
				MAP.BADLANDS,
				MAP.AZSHARA,
			},
			sym = gather(
				3821,	-- Goldthorn
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(1628, {	-- Grave Moss
			coords = {
				{ 20.0, 40.0, MAP.DUSKWOOD },	-- Raven Hill Cemetery
				{ 50.0, 58.0, MAP.DESOLACE },
				{ 80.0, 71.0, MAP.DUSKWOOD },
			},
			learnedAt = 120,
			maps = {
				MAP.DESOLACE,
				MAP.DUSKWOOD,
				MAP.SHENDRALAS,
				MAP.WETLANDS,
			},
			sym = gather(
				3369,	-- Grave Moss
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(142145, {	-- Gromsblood
			coords = {
				{ 84.1, 71.65, MAP.ASHENVALE },	-- Felfire Hill
				{ 53.5, 46.5, MAP.BLASTED_LANDS },
				{ 50.0, 80.0, MAP.DESOLACE },
			},
			learnedAt = 250,
			maps = {
				MAP.BLASTED_LANDS,
				MAP.DESOLACE,
				MAP.ASHENVALE,
			},
			sym = gather(
				8846,	-- Gromsblood
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176637, {	-- Gromsblood (Felwood)
			learnedAt = 250,
			maps = { MAP.FELWOOD },
			sym = gather(
				8846,	-- Gromsblood
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(176588, {	-- Icecap
			learnedAt = 290,
			maps = { MAP.WINTERSPRING },
			sym = gather(
				13467,	-- Icecap
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(2043, {	-- Khadgar's Whisker
			learnedAt = 185,
			maps = {
				MAP.STRANGLETHORN_VALE,
				MAP.FERALAS,
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSTWALLOW_MARSH,
				MAP.SWAMP_OF_SORROWS,
				MAP.RIVERGLADES,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.BADLANDS,
				MAP.AZSHARA,
				MAP.THE_HINTERLANDS,
			},
			sym = gather(
				3358,	-- Khadgar's Whisker
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(1624, {	-- Kingsblood
			learnedAt = 125,
			maps = {
				MAP.STRANGLETHORN_VALE,
				MAP.RIVERGLADES,
				MAP.WETLANDS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.ASHENVALE,
				MAP.STONETALON_MOUNTAINS,
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSKWOOD,
				MAP.THOUSAND_NEEDLES,
				MAP.SWAMP_OF_SORROWS,
				MAP.THE_BARRENS,
				MAP.DUSTWALLOW_MARSH,
				MAP.BADLANDS,
				MAP.DESOLACE,
			},
			sym = gather(
				3356,	-- Kingsblood
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(2041, {	-- Liferoot
			learnedAt = 150,
			maps = {
				MAP.DUSTWALLOW_MARSH,
				MAP.STRANGLETHORN_VALE,
				MAP.SWAMP_OF_SORROWS,
				MAP.WETLANDS,
				MAP.RIVERGLADES,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.DESOLACE,
				MAP.ASHENVALE,
				MAP.ARATHI_HIGHLANDS,
				MAP.FERALAS,
				MAP.THE_HINTERLANDS,
			},
			sym = gather(
				3357,	-- Liferoot
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(1620, {	-- Mageroyal
			learnedAt = 50,
			maps = {
				MAP.REDRIDGE_MOUNTAINS,
				MAP.SILVERPINE_FOREST,
				MAP.LOCH_MODAN,
				MAP.WESTFALL,
				MAP.DARKSHORE,
				MAP.WETLANDS,
				MAP.ASHENVALE,
				MAP.ZEPHRAS_ISLE,
				MAP.TELDRASSIL,
				MAP.DUSKWOOD,
				MAP.STONETALON_MOUNTAINS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.DUROTAR,
			},
			sym = gather(
				785,	-- Mageroyal
				2452,	-- Swiftthistle
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(3727, {	-- Mageroyal (The Barrens)
			-- Note: This node get replaced by o(1620) at an unknown point between MOP and TWW.
			learnedAt = 50,
			maps = { MAP.THE_BARRENS },
			sym = gather(
				785,	-- Mageroyal
				2452,	-- Swiftthistle
				249399,	-- Frilled Lichen
				5056	-- Root Sample
			),
		}),
		o(176586, {	-- Mountain Silversage
			learnedAt = 280,
			maps = {
				MAP.WINTERSPRING,
				MAP.EASTERN_PLAGUELANDS,
				MAP.AZSHARA,
				MAP.UNGORO_CRATER,
				MAP.BURNING_STEPPES,
				MAP.SILITHUS,
				MAP.WESTERN_PLAGUELANDS,
				MAP.MOUNT_HYJAL,
			},
			sym = gather(
				13465,	-- Mountain Silversage
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176640, {	-- Mountain Silversage (Felwood)
			learnedAt = 280,
			maps = { MAP.FELWOOD },
			sym = gather(
				13465,	-- Mountain Silversage
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(1618, {	-- Peacebloom
			maps = {
				MAP.ZEPHRAS_ISLE,
				MAP.MULGORE,
				MAP.TIRISFAL_GLADES,
				MAP.DUROTAR,
				MAP.TELDRASSIL,
				MAP.DUN_MOROGH,
				MAP.ELWYNN_FOREST,
				MAP.SILVERPINE_FOREST,
				MAP.LOCH_MODAN,
				MAP.WESTFALL,
				MAP.DARKSHORE,
				MAP.THE_BARRENS,
			},
			sym = gather(
				2447,	-- Peacebloom
				268415	-- Commonplace Herb Seeds
			),
		}),
		o(3724, {	-- Peacebloom (The Barrens)
			-- Note: This node get replaced by o(1618) at an unknown point between MOP and TWW.
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2447,	-- Peacebloom
				5056	-- Root Sample
			),
		}),
		o(142140, {	-- Purple Lotus
			learnedAt = 210,
			maps = {
				MAP.AZSHARA,
				MAP.THE_HINTERLANDS,
				MAP.FERALAS,
				MAP.TANARIS,
				MAP.STRANGLETHORN_VALE,
				MAP.ASHENVALE,
			},
			sym = gather(
				8831,	-- Purple Lotus
				8153,	-- Wildvine
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(1617, {	-- Silverleaf
			maps = {
				MAP.ZEPHRAS_ISLE,
				MAP.MULGORE,
				MAP.TIRISFAL_GLADES,
				MAP.ELWYNN_FOREST,
				MAP.TELDRASSIL,
				MAP.DUN_MOROGH,
				MAP.DUROTAR,
				MAP.SILVERPINE_FOREST,
				MAP.LOCH_MODAN,
				MAP.WESTFALL,
				MAP.DARKSHORE,
				MAP.THE_BARRENS,
			},
			sym = gather(
				765,	-- Silverleaf
				268415	-- Commonplace Herb Seeds
			),
		}),
		o(3725, {	-- Silverleaf (The Barrens)
			-- Note: This node get replaced by o(1617) at an unknown point between MOP and TWW.
			maps = { MAP.THE_BARRENS },
			sym = gather(
				765,	-- Silverleaf
				5056	-- Root Sample
			),
		}),
		o(176587, {	-- Sorrowmoss [CATA+] / Plaguebloom
			learnedAt = 285,
			maps = {
				MAP.EASTERN_PLAGUELANDS,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(
				13466,	-- Plaguebloom
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176641, {	-- Plaguebloom (Felwood)
			learnedAt = 285,
			maps = { MAP.FELWOOD },
			sym = gather(
				13466,	-- Plaguebloom
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(2045, {	-- Stranglekelp
			learnedAt = 85,
			maps = {
				MAP.STRANGLETHORN_VALE,
				MAP.WETLANDS,
				MAP.WESTFALL,
				MAP.ASHENVALE,
				MAP.DESOLACE,
				MAP.DARKSHORE,
				MAP.THE_BARRENS,
				MAP.AZSHARA,
				MAP.FERALAS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.DUSTWALLOW_MARSH,
				MAP.THE_HINTERLANDS,
				MAP.SILVERPINE_FOREST,
				MAP.TANARIS,
				MAP.RIVERGLADES,
				MAP.SWAMP_OF_SORROWS,
			},
			sym = gather(
				3820,	-- Stranglekelp
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(142142, {	-- Sungrass
			learnedAt = 230,
			maps = {
				MAP.FERALAS,
				MAP.AZSHARA,
				MAP.THE_HINTERLANDS,
				MAP.UNGORO_CRATER,
				MAP.EASTERN_PLAGUELANDS,
				MAP.WESTERN_PLAGUELANDS,
				MAP.BLASTED_LANDS,
				MAP.SILITHUS,
				MAP.BURNING_STEPPES,
			},
			sym = gather(
				8838,	-- Sungrass
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(176636, {	-- Sungrass (Felwood)
			learnedAt = 230,
			maps = { MAP.FELWOOD },
			sym = gather(
				8838,	-- Sungrass
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(1623, {	-- Wild Steelbloom
			learnedAt = 115,
			maps = {
				MAP.STRANGLETHORN_VALE,
				MAP.STONETALON_MOUNTAINS,
				MAP.ARATHI_HIGHLANDS,
				MAP.RIVERGLADES,
				MAP.WETLANDS,
				MAP.THOUSAND_NEEDLES,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.THE_BARRENS,
				MAP.DUSKWOOD,
				MAP.BADLANDS,
				MAP.ASHENVALE,
				MAP.DESOLACE,
			},
			sym = gather(
				3355,	-- Wild Steelbloom
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(656160, {	-- Wilted Peacebloom
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MULGORE,
				MAP.TELDRASSIL,
				MAP.ELWYNN_FOREST,
				MAP.TIRISFAL_GLADES,
				MAP.DUROTAR,
				MAP.DUN_MOROGH,
			},
			sym = gather(2447),	-- Peacebloom
		}),
		o(656161, {	-- Stunted Silverleaf
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MULGORE,
				MAP.TELDRASSIL,
				MAP.ELWYNN_FOREST,
				MAP.TIRISFAL_GLADES,
				MAP.DUROTAR,
				MAP.DUN_MOROGH,
			},
			sym = gather(765),	-- Silverleaf
		}),
		o(657380, {	-- Silverleaf
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.ZEPHRAS_ISLE,
				MAP.MULGORE,
				MAP.TIRISFAL_GLADES,
				MAP.DUROTAR,
				MAP.SILVERPINE_FOREST,
			},
			sym = gather(
				765,	-- Silverleaf
				268415	-- Commonplace Herb Seeds
			),
		}),
		o(657382, {	-- Peacebloom
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.ZEPHRAS_ISLE,
				MAP.MULGORE,
				MAP.DUROTAR,
				MAP.TIRISFAL_GLADES,
				MAP.SILVERPINE_FOREST,
			},
			sym = gather(
				2447,	-- Peacebloom
				268415	-- Commonplace Herb Seeds
			),
		}),
		o(657383, {	-- Earthroot
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.ZEPHRAS_ISLE,
				MAP.MULGORE,
				MAP.DUROTAR,
				MAP.TIRISFAL_GLADES,
				MAP.SILVERPINE_FOREST,
			},
			sym = gather(2449),	-- Earthroot
		}),
		o(657384, {	-- Mageroyal
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SILVERPINE_FOREST,
				MAP.ASHENVALE,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STONETALON_MOUNTAINS,
				MAP.ZEPHRAS_ISLE,
				MAP.WESTFALL,
				MAP.WETLANDS,
				MAP.DUROTAR,
			},
			sym = gather(
				785,	-- Mageroyal
				2452,	-- Swiftthistle
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(657385, {	-- Briarthorn
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SILVERPINE_FOREST,
				MAP.STONETALON_MOUNTAINS,
				MAP.WESTFALL,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.WETLANDS,
				MAP.ASHENVALE,
			},
			sym = gather(
				2450,	-- Briarthorn
				2452,	-- Swiftthistle
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(657386, {	-- Bruiseweed
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.STONETALON_MOUNTAINS,
				MAP.DESOLACE,
				MAP.ASHENVALE,
				MAP.SILVERPINE_FOREST,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.WESTFALL,
				MAP.THOUSAND_NEEDLES,
				MAP.ARATHI_HIGHLANDS,
				MAP.WETLANDS,
			},
			sym = gather(
				2453,	-- Bruiseweed
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(657387, {	-- Wild Steelbloom
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.RIVERGLADES,
				MAP.STONETALON_MOUNTAINS,
				MAP.THOUSAND_NEEDLES,
				MAP.THE_BARRENS,
				MAP.BADLANDS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STRANGLETHORN_VALE,
				MAP.WETLANDS,
				MAP.ASHENVALE,
				MAP.ARATHI_HIGHLANDS,
				MAP.DESOLACE,
			},
			sym = gather(
				3355,	-- Wild Steelbloom
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(657388, {	-- Kingsblood
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.RIVERGLADES,
				MAP.STONETALON_MOUNTAINS,
				MAP.THOUSAND_NEEDLES,
				MAP.BADLANDS,
				MAP.STRANGLETHORN_VALE,
				MAP.DESOLACE,
				MAP.THE_BARRENS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.DUSTWALLOW_MARSH,
				MAP.ASHENVALE,
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSKWOOD,
				MAP.WETLANDS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.SWAMP_OF_SORROWS,
			},
			sym = gather(
				3356,	-- Kingsblood
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(657389, {	-- Grave Moss
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SHENDRALAS,
				MAP.DESOLACE,
				MAP.THE_BARRENS,
			},
			sym = gather(
				3369,	-- Grave Moss
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(657390, {	-- Liferoot
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.DUSTWALLOW_MARSH,
				MAP.ASHENVALE,
				MAP.ARATHI_HIGHLANDS,
				MAP.RIVERGLADES,
				MAP.STRANGLETHORN_VALE,
				MAP.SWAMP_OF_SORROWS,
				MAP.WETLANDS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.DESOLACE,
				MAP.ALTERAC_MOUNTAINS,
				MAP.FERALAS,
			},
			sym = gather(
				3357,	-- Liferoot
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(657391, {	-- Fadeleaf
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.DUSTWALLOW_MARSH,
				MAP.SWAMP_OF_SORROWS,
				MAP.STRANGLETHORN_VALE,
				MAP.THE_HINTERLANDS,
				MAP.ARATHI_HIGHLANDS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.BADLANDS,
			},
			sym = gather(
				3818,	-- Fadeleaf
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(657392, {	-- Khadgar's Whisker
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.DUSTWALLOW_MARSH,
				MAP.SWAMP_OF_SORROWS,
				MAP.STRANGLETHORN_VALE,
				MAP.FERALAS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.BADLANDS,
				MAP.RIVERGLADES,
				MAP.THE_HINTERLANDS,
				MAP.ARATHI_HIGHLANDS,
			},
			sym = gather(
				3358,	-- Khadgar's Whisker
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(657393, {	-- Wintersbite
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.ALTERAC_MOUNTAINS },
			sym = gather(
				3819,	-- Wintersbite
				249424,	-- Rosecap
				268417	-- Unusual Herb Seeds
			),
		}),
		o(657394, {	-- Stranglekelp
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.DESOLACE,
				MAP.RIVERGLADES,
				MAP.THE_BARRENS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.SILVERPINE_FOREST,
				MAP.WESTFALL,
				MAP.THE_HINTERLANDS,
				MAP.ASHENVALE,
				MAP.STRANGLETHORN_VALE,
				MAP.DUSTWALLOW_MARSH,
				MAP.TANARIS,
				MAP.FERALAS,
			},
			sym = gather(
				3820,	-- Stranglekelp
				249399,	-- Frilled Lichen
				268416	-- Uncommon Herb Seeds
			),
		}),
		o(657395, {	-- Firebloom
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SEARING_GORGE,
				MAP.TANARIS,
				MAP.BLASTED_LANDS,
				MAP.BADLANDS,
			},
			sym = gather(
				4625,	-- Firebloom
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657396, {	-- Purple Lotus
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.THE_HINTERLANDS,
				MAP.FERALAS,
				MAP.AZSHARA,
				MAP.STRANGLETHORN_VALE,
				MAP.TANARIS,
				MAP.ASHENVALE,
				MAP.BADLANDS,
			},
			sym = gather(
				8831,	-- Purple Lotus
				8153,	-- Wildvine
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657397, {	-- Goldthorn
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.DUSTWALLOW_MARSH,
				MAP.STRANGLETHORN_VALE,
				MAP.RIVERGLADES,
				MAP.FERALAS,
				MAP.ARATHI_HIGHLANDS,
				MAP.SWAMP_OF_SORROWS,
				MAP.THE_HINTERLANDS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.BADLANDS,
			},
			sym = gather(
				3821,	-- Goldthorn
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657398, {	-- Arthas' Tears
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.WESTERN_PLAGUELANDS,
				MAP.EASTERN_PLAGUELANDS,
			},
			sym = gather(
				8836,	-- Arthas' Tears
				249424,	-- Rosecap
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657399, {	-- Sungrass
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.FERALAS,
				MAP.UNGORO_CRATER,
				MAP.THE_HINTERLANDS,
				MAP.AZSHARA,
				MAP.BLASTED_LANDS,
				MAP.EASTERN_PLAGUELANDS,
				MAP.SILITHUS,
				MAP.WESTERN_PLAGUELANDS,
				MAP.BURNING_STEPPES,
			},
			sym = gather(
				8838,	-- Sungrass
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657400, {	-- Blindweed
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SWAMP_OF_SORROWS,
				MAP.UNGORO_CRATER,
			},
			sym = gather(
				8839,	-- Blindweed
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657401, {	-- Ghost Mushroom
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.THE_HINTERLANDS },
			sym = gather(
				8845,	-- Ghost Mushroom
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657402, {	-- Gromsblood
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.DESOLACE,
				MAP.BLASTED_LANDS,
			},
			sym = gather(
				8846,	-- Gromsblood
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657403, {	-- Golden Sansam
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.THE_HINTERLANDS,
				MAP.EASTERN_PLAGUELANDS,
				MAP.SILITHUS,
				MAP.BURNING_STEPPES,
				MAP.FERALAS,
				MAP.AZSHARA,
				MAP.UNGORO_CRATER,
			},
			sym = gather(
				13464,	-- Golden Sansam
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657404, {	-- Dreamfoil
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MOUNT_HYJAL,
				MAP.UNGORO_CRATER,
				MAP.BURNING_STEPPES,
				MAP.AZSHARA,
				MAP.SILITHUS,
				MAP.EASTERN_PLAGUELANDS,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(
				13463,	-- Dreamfoil
				249274	-- Stranglevine
			),
		}),
		o(657405, {	-- Mountain Silversage
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MOUNT_HYJAL,
				MAP.EASTERN_PLAGUELANDS,
				MAP.AZSHARA,
				MAP.BURNING_STEPPES,
				MAP.WINTERSPRING,
				MAP.WESTERN_PLAGUELANDS,
				MAP.SILITHUS,
				MAP.UNGORO_CRATER,
			},
			sym = gather(
				13465,	-- Mountain Silversage
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657406, {	-- Icecap
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.WINTERSPRING },
			sym = gather(
				13467,	-- Icecap
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657408, {	-- Plaguebloom
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.EASTERN_PLAGUELANDS,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(
				13466,	-- Plaguebloom
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				268418	-- Scarce Herb Seeds
			),
		}),
		o(657409, {	-- Black Lotus
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MOUNT_HYJAL,
				MAP.BURNING_STEPPES,
				MAP.WINTERSPRING,
				MAP.EASTERN_PLAGUELANDS,
				MAP.SILITHUS,
			},
			sym = gather(
				13468,	-- Black Lotus
				249274	-- Stranglevine
			),
		}),
		o(657410, {	-- Demonsage
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.MOUNT_HYJAL },
			sym = gather(
				248821,	-- Demonsage
				13465,	-- Mountain Silversage
				249274,	-- Stranglevine
				248822	-- Death Lotus
			),
		}),
		o(657411, {	-- Marefoil
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.MOUNT_HYJAL },
			sym = gather(
				248823,	-- Marefoil
				13468,	-- Black Lotus
				13463,	-- Dreamfoil
				249274,	-- Stranglevine
				248822	-- Death Lotus
			),
		}),
		o(657454, {	-- Wilted Peacebloom
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MULGORE,
				MAP.TIRISFAL_GLADES,
				MAP.DUROTAR,
			},
			sym = gather(2447),	-- Peacebloom
		}),
		o(657455, {	-- Stunted Silverleaf
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MULGORE,
				MAP.DUROTAR,
				MAP.TIRISFAL_GLADES,
			},
			sym = gather(765),	-- Silverleaf
		}),
		o(657456, {	-- Peacebloom (The Barrens)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2447,	-- Peacebloom
				5056	-- Root Sample
			),
		}),
		o(657457, {	-- Silverleaf (The Barrens)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.THE_BARRENS },
			sym = gather(
				765,	-- Silverleaf
				5056	-- Root Sample
			),
		}),
		o(657458, {	-- Earthroot (The Barrens)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2449,	-- Earthroot
				5056,	-- Root Sample
				249399	-- Frilled Lichen
			),
		}),
		o(657459, {	-- Mageroyal (The Barrens)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.THE_BARRENS },
			sym = gather(
				785,	-- Mageroyal
				2452,	-- Swiftthistle
				5056,	-- Root Sample
				249399	-- Frilled Lichen
			),
		}),
		o(657460, {	-- Briarthorn (The Barrens)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2450,	-- Briarthorn
				2452,	-- Swiftthistle
				249399,	-- Frilled Lichen
				5056	-- Root Sample
			),
		}),
		o(657461, {	-- Bruiseweed (The Barrens)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2453,	-- Bruiseweed
				249399,	-- Frilled Lichen
				5056	-- Root Sample
			),
		}),
		o(657462, {	-- Sungrass (Felwood)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.FELWOOD },
			sym = gather(
				8838,	-- Sungrass
				249274	-- Stranglevine
			),
		}),
		o(657463, {	-- Gromsblood (Felwood)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.FELWOOD },
			sym = gather(
				8846,	-- Gromsblood
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(657464, {	-- Golden Sansam (Felwood)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.FELWOOD },
			sym = gather(
				13464,	-- Golden Sansam
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(657465, {	-- Dreamfoil (Felwood)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.FELWOOD },
			sym = gather(
				13463,	-- Dreamfoil
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(657466, {	-- Mountain Silversage (Felwood)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.FELWOOD },
			sym = gather(
				13465,	-- Mountain Silversage
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(657467, {	-- Plaguebloom (Felwood)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.FELWOOD },
			sym = gather(
				13466,	-- Plaguebloom
				13468,	-- Black Lotus
				249274,	-- Stranglevine
				11514	-- Fel Creep
			),
		}),
		o(657468, {	-- Arthas' Tears (Felwood)
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.FELWOOD },
			sym = gather(
				8836,	-- Arthas' Tears
				249424,	-- Rosecap
				11514	-- Fel Creep
			),
		}),
		o(566786, {	-- Demonsage
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.MOUNT_HYJAL },
			sym = gather(
				248821,	-- Demonsage
				13468,	-- Black Lotus
				13465,	-- Mountain Silversage
				249274,	-- Stranglevine
				248822	-- Death Lotus
			),
		}),
		o(566788, {	-- Marefoil
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.MOUNT_HYJAL },
			sym = gather(
				248823,	-- Marefoil
				13468,	-- Black Lotus
				13463,	-- Dreamfoil
				249274,	-- Stranglevine
				248822	-- Death Lotus
			),
		}),
	})),
});
