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
				MAP.RAZORFEN_DOWNS,
				MAP.STRATHOLME,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(8836),	-- Arthas' Tears
		}),
		o(176642, {	-- Arthas' Tears (Felwood)
			learnedAt = 220,
			maps = { MAP.FELWOOD },
			sym = gather(8836),	-- Arthas' Tears
		}),
		o(176589, {	-- Black Lotus
			description = "Black Lotus is a rare spawn, and can spawn in place of other herbs.",
			learnedAt = 300,
			maps = {
				MAP.SILITHUS,
				MAP.BURNING_STEPPES,
				MAP.EASTERN_PLAGUELANDS,
				MAP.WINTERSPRING,
			},
			sym = gather(13468),	-- Black Lotus
		}),
		o(142143, {	-- Blindweed
			maps = { MAP.SWAMP_OF_SORROWS },
			learnedAt = 235,
			sym = gather(8839),	-- Blindweed
		}),
		o(1621, {	-- Briarthorn
			learnedAt = 70,
			maps = {
				MAP.DARKSHORE,
				MAP.DUSKWOOD,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STONETALON_MOUNTAINS,
				MAP.WETLANDS,
				MAP.ASHENVALE,
				MAP.REDRIDGE_MOUNTAINS,
				MAP.SILVERPINE_FOREST,
			},
			sym = gather(
				2450,	-- Briarthorn
				2452	-- Swiftthistle
			),
		}),
		o(3729, {	-- Briarthorn (The Barrens)
			-- Note: This node get replaced by o(1621) at an unknown point between MOP and TWW.
			learnedAt = 70,
			maps = {
				MAP.THE_BARRENS,
			},
			sym = gather(
				2450,	-- Briarthorn
				2452	-- Swiftthistle
			),
		}),
		o(1622, {	-- Bruiseweed
			learnedAt = 100,
			maps = {
				MAP.ASHENVALE,
				MAP.DUSKWOOD,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STONETALON_MOUNTAINS,
				MAP.REDRIDGE_MOUNTAINS,
				MAP.THOUSAND_NEEDLES,
				MAP.WETLANDS,
			},
			sym = gather(2453),	-- Bruiseweed
		}),
		o(3730, {	-- Bruiseweed (The Barrens/Stonetalon Mountains)
			-- Note: This node get replaced by o(1622) at an unknown point between MOP and TWW.
			learnedAt = 100,
			maps = {
				MAP.THE_BARRENS,
			},
			sym = gather(2453),	-- Bruiseweed
		}),
		o(2044, {	-- Dragon's Teeth [CATA+] / Wintersbite
			maps = { MAP.ALTERAC_MOUNTAINS },
			learnedAt = 195,
			sym = gather(3819),	-- Dragon's Teeth [CATA+] / Wintersbite
		}),
		o(176584, {	-- Dreamfoil
			learnedAt = 270,
			maps = {
				MAP.BURNING_STEPPES,
				MAP.SILITHUS,
				MAP.AZSHARA,
				MAP.EASTERN_PLAGUELANDS,
				MAP.UNGORO_CRATER,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(13463),	-- Dreamfoil
		}),
		o(176693, {	-- Dreamfoil (Felwood)
			learnedAt = 270,
			maps = { MAP.FELWOOD },
			sym = gather(13463),	-- Dreamfoil
		}),
		o(1619, {	-- Earthroot
			learnedAt = 15,
			maps = {
				MAP.DUN_MOROGH,
				MAP.DUROTAR,
				MAP.ELWYNN_FOREST,
				MAP.MULGORE,
				MAP.SILVERPINE_FOREST,
				MAP.TELDRASSIL,
				MAP.TIRISFAL_GLADES,
				MAP.WESTFALL,
				MAP.DARKSHORE,
				MAP.REDRIDGE_MOUNTAINS,
			},
			sym = gather(2449),	-- Earthroot
		}),
		o(3726, {	-- Earthroot (The Barrens)
			-- Note: This node get replaced by o(1619) at an unknown point between MOP and TWW.
			maps = { MAP.THE_BARRENS },
			learnedAt = 15,
			sym = gather(2449),	-- Earthroot
		}),
		o(2042, {	-- Fadeleaf
			learnedAt = 160,
			maps = {
				MAP.ALTERAC_MOUNTAINS,
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSTWALLOW_MARSH,
				MAP.STRANGLETHORN_VALE,
			},
			sym = gather(3818),	-- Fadeleaf
		}),
		o(2866, {	-- Firebloom
			learnedAt = 205,
			maps = {
				MAP.BADLANDS,
				MAP.SEARING_GORGE,
				MAP.TANARIS,
				MAP.BLASTED_LANDS,
			},
			sym = gather(4625),	-- Firebloom
		}),
		o(142144, {	-- Ghost Mushroom
			coords = {
				{ 58.0, 41.2, MAP.THE_HINTERLANDS },
				{ 55.8, 68.1, MAP.THE_HINTERLANDS },
				{ 57.0, 81.0, MAP.THE_HINTERLANDS },
			},
			learnedAt = 245,
			sym = gather(8845),	-- Ghost Mushroom
		}),
		o(176583, {	-- Golden Sansam
			learnedAt = 260,
			maps = {
				MAP.SILITHUS,
				MAP.UNGORO_CRATER,
				MAP.AZSHARA,
				MAP.BURNING_STEPPES,
				MAP.EASTERN_PLAGUELANDS,
				MAP.FERALAS,
				MAP.THE_HINTERLANDS,
			},
			sym = gather(13464),	-- Golden Sansam
		}),
		o(176638, {	-- Golden Sansam (Felwood)
			learnedAt = 260,
			maps = { MAP.FELWOOD },
			sym = gather(13464),	-- Golden Sansam
		}),
		o(2046, {	-- Goldthorn
			learnedAt = 170,
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSTWALLOW_MARSH,
				MAP.FERALAS,
				MAP.THE_HINTERLANDS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.STRANGLETHORN_VALE,
				MAP.SWAMP_OF_SORROWS,
			},
			sym = gather(3821),	-- Goldthorn
		}),
		o(1628, {	-- Grave Moss
			coords = {
				{ 20.0, 40.0, MAP.DUSKWOOD },	-- Raven Hill Cemetery
				{ 50.0, 58.0, MAP.DESOLACE },
				{ 80.0, 71.0, MAP.DUSKWOOD },
			},
			learnedAt = 120,
			sym = gather(3369),	-- Grave Moss
		}),
		o(142145, {	-- Gromsblood
			coords = {
				{ 84.1, 71.65, MAP.ASHENVALE },	-- Felfire Hill
				{ 53.5, 46.5, MAP.BLASTED_LANDS },
				{ 50.0, 80.0, MAP.DESOLACE },
			},
			learnedAt = 250,
			sym = gather(8846),	-- Gromsblood
		}),
		o(176637, {	-- Gromsblood (Felwood)
			learnedAt = 250,
			maps = { MAP.FELWOOD },
			sym = gather(8846),	-- Gromsblood
		}),
		o(176588, {	-- Icecap
			learnedAt = 290,
			maps = { MAP.WINTERSPRING },
			sym = gather(13467),	-- Icecap
		}),
		o(2043, {	-- Khadgar's Whisker
			learnedAt = 185,
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSTWALLOW_MARSH,
				MAP.FERALAS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.AZSHARA,
				MAP.BADLANDS,
				MAP.STRANGLETHORN_VALE,
				MAP.SWAMP_OF_SORROWS,
			},
			sym = gather(3358),	-- Khadgar's Whisker
		}),
		o(1624, {	-- Kingsblood
			learnedAt = 125,
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSKWOOD,
				MAP.WETLANDS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.ASHENVALE,
				MAP.BADLANDS,
				MAP.DESOLACE,
				MAP.DUSTWALLOW_MARSH,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STONETALON_MOUNTAINS,
				MAP.STRANGLETHORN_VALE,
				MAP.SWAMP_OF_SORROWS,
				MAP.THOUSAND_NEEDLES,
			},
			sym = gather(3356),	-- Kingsblood
		}),
		o(2041, {	-- Liferoot
			learnedAt = 150,
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.DUSTWALLOW_MARSH,
				MAP.THE_HINTERLANDS,
				MAP.WETLANDS,
				MAP.ALTERAC_MOUNTAINS,
				MAP.DESOLACE,
				MAP.FERALAS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STRANGLETHORN_VALE,
				MAP.SWAMP_OF_SORROWS,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(3357),	-- Liferoot
		}),
		o(1620, {	-- Mageroyal
			learnedAt = 50,
			maps = {
				MAP.DARKSHORE,
				MAP.LOCH_MODAN,
				MAP.SILVERPINE_FOREST,
				MAP.TELDRASSIL,
				MAP.WESTFALL,
				MAP.WETLANDS,
				MAP.ASHENVALE,
				MAP.REDRIDGE_MOUNTAINS,
			},
			sym = gather(
				785,	-- Mageroyal
				2452	-- Swiftthistle
			),
		}),
		o(3727, {	-- Mageroyal (The Barrens)
			-- Note: This node get replaced by o(1620) at an unknown point between MOP and TWW.
			learnedAt = 50,
			maps = {
				MAP.THE_BARRENS,
			},
			sym = gather(
				785,	-- Mageroyal
				2452	-- Swiftthistle
			),
		}),
		o(176586, {	-- Mountain Silversage
			learnedAt = 280,
			maps = {
				MAP.AZSHARA,
				MAP.BURNING_STEPPES,
				MAP.EASTERN_PLAGUELANDS,
				MAP.SILITHUS,
				MAP.UNGORO_CRATER,
				MAP.WINTERSPRING,
			},
			sym = gather(13465),	-- Mountain Silversage
		}),
		o(176640, {	-- Mountain Silversage (Felwood)
			learnedAt = 280,
			maps = { MAP.FELWOOD },
			sym = gather(13465),	-- Mountain Silversage
		}),
		o(1618, {	-- Peacebloom
			maps = {
				MAP.DARKSHORE,
				MAP.DUN_MOROGH,
				MAP.DUROTAR,
				MAP.ELWYNN_FOREST,
				MAP.LOCH_MODAN,
				MAP.MULGORE,
				MAP.SILVERPINE_FOREST,
				MAP.TELDRASSIL,
				MAP.TIRISFAL_GLADES,
				MAP.WESTFALL,
			},
			sym = gather(2447),	-- Peacebloom
		}),
		o(3724, {	-- Peacebloom (The Barrens)
			-- Note: This node get replaced by o(1618) at an unknown point between MOP and TWW.
			maps = {
				MAP.THE_BARRENS,
			},
			sym = gather(2447),	-- Peacebloom
		}),
		o(142140, {	-- Purple Lotus
			maps = {
				MAP.AZSHARA,
				MAP.FERALAS,
				MAP.STRANGLETHORN_VALE,
				MAP.TANARIS,
				MAP.THE_HINTERLANDS,
			},
			learnedAt = 210,
			sym = gather(
				8831,	-- Purple Lotus
				8153	-- Wildvine
			),
		}),
		o(1617, {	-- Silverleaf
			maps = {
				MAP.DARKSHORE,
				MAP.DUN_MOROGH,
				MAP.DUROTAR,
				MAP.ELWYNN_FOREST,
				MAP.LOCH_MODAN,
				MAP.MULGORE,
				MAP.SILVERPINE_FOREST,
				MAP.TELDRASSIL,
				MAP.TIRISFAL_GLADES,
				MAP.WESTFALL,
			},
			sym = gather(765),	-- Silverleaf
		}),
		o(3725, {	-- Silverleaf (The Barrens)
			-- Note: This node get replaced by o(1617) at an unknown point between MOP and TWW.
			maps = {
				MAP.THE_BARRENS,
			},
			sym = gather(765),	-- Silverleaf
		}),
		o(176587, {	-- Sorrowmoss [CATA+] / Plaguebloom
			learnedAt = 285,
			maps = {
				MAP.EASTERN_PLAGUELANDS,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(13466),	-- Sorrowmoss [CATA+] / Plaguebloom
		}),
		o(176641, {	-- Plaguebloom (Felwood)
			learnedAt = 285,
			maps = { MAP.FELWOOD },
			sym = gather(13466),	-- Sorrowmoss [CATA+] / Plaguebloom
		}),
		o(2045, {	-- Stranglekelp
			learnedAt = 85,
			maps = {
				MAP.ASHENVALE,
				MAP.DARKSHORE,
				MAP.DUSTWALLOW_MARSH,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.SILVERPINE_FOREST,
				MAP.SWAMP_OF_SORROWS,
				MAP.THE_HINTERLANDS,
				MAP.WESTFALL,
				MAP.WETLANDS,
				MAP.AZSHARA,
				MAP.DESOLACE,
				MAP.STRANGLETHORN_VALE,
				MAP.THE_BARRENS,
			},
			sym = gather(3820),	-- Stranglekelp
		}),
		o(142142, {	-- Sungrass
			learnedAt = 230,
			maps = {
				MAP.AZSHARA,
				MAP.BLASTED_LANDS,
				MAP.FERALAS,
				MAP.THE_HINTERLANDS,
				MAP.UNGORO_CRATER,
				MAP.WESTERN_PLAGUELANDS,
				MAP.EASTERN_PLAGUELANDS,
			},
			sym = gather(8838),	-- Sungrass
		}),
		o(176636, {	-- Sungrass (Felwood)
			learnedAt = 230,
			maps = { MAP.FELWOOD },
			sym = gather(8838),	-- Sungrass
		}),
		o(1623, {	-- Wild Steelbloom
			learnedAt = 115,
			maps = {
				MAP.STRANGLETHORN_VALE,
				MAP.THOUSAND_NEEDLES,
				MAP.ARATHI_HIGHLANDS,
				MAP.STONETALON_MOUNTAINS,
				MAP.WETLANDS,
			},
			sym = gather(3355),	-- Wild Steelbloom
		}),
		o(656160, {	-- Wilted Peacebloom
			maps = {
				MAP.DUN_MOROGH,
				MAP.DUROTAR,
				MAP.ELWYNN_FOREST,
				MAP.MULGORE,
				MAP.TELDRASSIL,
				MAP.TIRISFAL_GLADES,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			sym = gather(2447),	-- Peacebloom
		}),
	})),
});
