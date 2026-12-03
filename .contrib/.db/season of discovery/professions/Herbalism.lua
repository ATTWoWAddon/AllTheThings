-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
root(ROOTS.Professions, prof(HERBALISM, bubbleDownSelf({ requireSkill = HERBALISM }, {
	n(GATHERING_HEADER, {
		o(142141, {	-- Arthas' Tears (Scourge)
			learnedAt = 220,
			maps = {
				EASTERN_PLAGUELANDS,
				WESTERN_PLAGUELANDS,
			},
			sym = gather(8836),	-- Arthas' Tears
		}),
		o(176642, {	-- Arthas' Tears (Felwood)
			learnedAt = 220,
			maps = { FELWOOD },
			sym = gather(
				8836,	-- Arthas' Tears
				11514	-- Fel Creep
			),
		}),
		o(176589, {	-- Black Lotus
			description = "Black Lotus is a rare spawn, and can spawn in place of other herbs.",
			learnedAt = 300,
			maps = {
				BURNING_STEPPES,
				SILITHUS,
				WINTERSPRING,
				EASTERN_PLAGUELANDS,
			},
			sym = gather(
				13468,	-- Black Lotus
				234012	-- Hive Thistle
			),
		}),
		o(142143, {	-- Blindweed
			learnedAt = 235,
			maps = {
				SWAMP_OF_SORROWS,
				UNGORO_CRATER,
			},
			sym = gather(8839),	-- Blindweed
		}),
		o(1621, {	-- Briarthorn
			learnedAt = 70,
			maps = {
				REDRIDGE_MOUNTAINS,
				DUSKWOOD,
				SILVERPINE_FOREST,
				WESTFALL,
				HILLSBRAD_FOOTHILLS,
				WETLANDS,
				ASHENVALE,
				LOCH_MODAN,
				DARKSHORE,
				STONETALON_MOUNTAINS,
			},
			sym = gather(
				2450,	-- Briarthorn
				2452	-- Swiftthistle
			),
		}),
		o(3729, {	-- Briarthorn (The Barrens)
			-- Note: This node get replaced by o(1621) at an unknown point between MOP and TWW.
			learnedAt = 70,
			maps = { THE_BARRENS },
			sym = gather(
				2450,	-- Briarthorn
				2452,	-- Swiftthistle
				5056	-- Root Sample
			),
		}),
		o(1622, {	-- Bruiseweed
			learnedAt = 100,
			maps = {
				STONETALON_MOUNTAINS,
				REDRIDGE_MOUNTAINS,
				DUSKWOOD,
				ASHENVALE,
				HILLSBRAD_FOOTHILLS,
				WETLANDS,
				WESTFALL,
				THOUSAND_NEEDLES,
				DESOLACE,
				LOCH_MODAN,
				SILVERPINE_FOREST,
				DARKSHORE,
				ARATHI_HIGHLANDS,
			},
			sym = gather(2453),	-- Bruiseweed
		}),
		o(3730, {	-- Bruiseweed (The Barrens/Stonetalon Mountains)
			-- Note: This node get replaced by o(1622) at an unknown point between MOP and TWW.
			learnedAt = 100,
			maps = { THE_BARRENS },
			sym = gather(
				2453,	-- Bruiseweed
				5056	-- Root Sample
			),
		}),
		o(2044, {	-- Dragon's Teeth [CATA+] / Wintersbite
			learnedAt = 195,
			maps = { HILLSBRAD_FOOTHILLS },
			sym = gather(3819),	-- Wintersbite
		}),
		o(176584, {	-- Dreamfoil
			learnedAt = 270,
			maps = {
				AZSHARA,
				EASTERN_PLAGUELANDS,
				UNGORO_CRATER,
				BURNING_STEPPES,
				WESTERN_PLAGUELANDS,
				SILITHUS,
			},
			sym = gather(
				13463,	-- Dreamfoil
				234012	-- Hive Thistle
			),
		}),
		o(176639, {	-- Dreamfoil (Felwood)
			learnedAt = 270,
			maps = { FELWOOD },
			sym = gather(
				13463,	-- Dreamfoil
				11514	-- Fel Creep
			),
		}),
		o(1619, {	-- Earthroot
			learnedAt = 15,
			maps = {
				TIRISFAL_GLADES,
				TELDRASSIL,
				DUN_MOROGH,
				ELWYNN_FOREST,
				REDRIDGE_MOUNTAINS,
				MULGORE,
				DUROTAR,
				DARKSHORE,
				SILVERPINE_FOREST,
				WESTFALL,
				LOCH_MODAN,
			},
			sym = gather(2449),	-- Earthroot
		}),
		o(3726, {	-- Earthroot (The Barrens)
			-- Note: This node get replaced by o(1619) at an unknown point between MOP and TWW.
			learnedAt = 15,
			maps = { THE_BARRENS },
			sym = gather(
				2449,	-- Earthroot
				5056	-- Root Sample
			),
		}),
		o(2042, {	-- Fadeleaf
			learnedAt = 160,
			maps = {
				DUSTWALLOW_MARSH,
				HILLSBRAD_FOOTHILLS,
				STRANGLETHORN_VALE,
				SWAMP_OF_SORROWS,
				ARATHI_HIGHLANDS,
				BADLANDS,
				THE_HINTERLANDS,
			},
			sym = gather(3818),	-- Fadeleaf
		}),
		o(2866, {	-- Firebloom
			learnedAt = 205,
			maps = {
				SEARING_GORGE,
				TANARIS,
				BLASTED_LANDS,
				BADLANDS,
			},
			sym = gather(4625),	-- Firebloom
		}),
		o(142144, {	-- Ghost Mushroom
			coords = {
				{ 58.0, 41.2, THE_HINTERLANDS },
				{ 55.8, 68.1, THE_HINTERLANDS },
				{ 57.0, 81.0, THE_HINTERLANDS },
			},
			learnedAt = 245,
			maps = {
				THE_HINTERLANDS,
				DESOLACE,
			},
			sym = gather(8845),	-- Ghost Mushroom
		}),
		o(176583, {	-- Golden Sansam
			learnedAt = 260,
			maps = {
				AZSHARA,
				UNGORO_CRATER,
				EASTERN_PLAGUELANDS,
				THE_HINTERLANDS,
				BURNING_STEPPES,
				FERALAS,
				SILITHUS,
			},
			sym = gather(
				13464,	-- Golden Sansam
				234012	-- Hive Thistle
			),
		}),
		o(176638, {	-- Golden Sansam (Felwood)
			learnedAt = 260,
			maps = { FELWOOD },
			sym = gather(
				13464,	-- Golden Sansam
				11514	-- Fel Creep
			),
		}),
		o(2046, {	-- Goldthorn
			learnedAt = 170,
			maps = {
				STRANGLETHORN_VALE,
				FERALAS,
				DUSTWALLOW_MARSH,
				ARATHI_HIGHLANDS,
				SWAMP_OF_SORROWS,
				HILLSBRAD_FOOTHILLS,
				THE_HINTERLANDS,
				BADLANDS,
				AZSHARA,
			},
			sym = gather(3821),	-- Goldthorn
		}),
		o(1628, {	-- Grave Moss
			coords = {
				{ 20.0, 40.0, DUSKWOOD },	-- Raven Hill Cemetery
				{ 50.0, 58.0, DESOLACE },
				{ 80.0, 71.0, DUSKWOOD },
			},
			learnedAt = 120,
			maps = {
				DESOLACE,
				DUSKWOOD,
				WETLANDS,
			},
			sym = gather(3369),	-- Grave Moss
		}),
		o(142145, {	-- Gromsblood
			coords = {
				{ 84.1, 71.65, ASHENVALE },	-- Felfire Hill
				{ 53.5, 46.5, BLASTED_LANDS },
				{ 50.0, 80.0, DESOLACE },
			},
			learnedAt = 250,
			maps = {
				BLASTED_LANDS,
				DESOLACE,
				ASHENVALE,
			},
			sym = gather(8846),	-- Gromsblood
		}),
		o(176637, {	-- Gromsblood (Felwood)
			learnedAt = 250,
			maps = { FELWOOD },
			sym = gather(
				8846,	-- Gromsblood
				11514	-- Fel Creep
			),
		}),
		o(176588, {	-- Icecap
			learnedAt = 290,
			maps = { WINTERSPRING },
			sym = gather(13467),	-- Icecap
		}),
		o(2043, {	-- Khadgar's Whisker
			learnedAt = 185,
			maps = {
				STRANGLETHORN_VALE,
				FERALAS,
				ARATHI_HIGHLANDS,
				SWAMP_OF_SORROWS,
				DUSTWALLOW_MARSH,
				HILLSBRAD_FOOTHILLS,
				BADLANDS,
				AZSHARA,
				THE_HINTERLANDS,
			},
			sym = gather(3358),	-- Khadgar's Whisker
		}),
		o(1624, {	-- Kingsblood
			learnedAt = 125,
			maps = {
				STRANGLETHORN_VALE,
				WETLANDS,
				HILLSBRAD_FOOTHILLS,
				ASHENVALE,
				STONETALON_MOUNTAINS,
				ARATHI_HIGHLANDS,
				DUSKWOOD,
				SWAMP_OF_SORROWS,
				THOUSAND_NEEDLES,
				DUSTWALLOW_MARSH,
				THE_BARRENS,
				BADLANDS,
				DESOLACE,
			},
			sym = gather(3356),	-- Kingsblood
		}),
		o(2041, {	-- Liferoot
			learnedAt = 150,
			maps = {
				DUSTWALLOW_MARSH,
				STRANGLETHORN_VALE,
				SWAMP_OF_SORROWS,
				WETLANDS,
				HILLSBRAD_FOOTHILLS,
				DESOLACE,
				ASHENVALE,
				FERALAS,
				ARATHI_HIGHLANDS,
				THE_HINTERLANDS,
			},
			sym = gather(3357),	-- Liferoot
		}),
		o(1620, {	-- Mageroyal
			learnedAt = 50,
			maps = {
				SILVERPINE_FOREST,
				LOCH_MODAN,
				WESTFALL,
				REDRIDGE_MOUNTAINS,
				DARKSHORE,
				WETLANDS,
				ASHENVALE,
				TELDRASSIL,
				DUSKWOOD,
				STONETALON_MOUNTAINS,
				HILLSBRAD_FOOTHILLS,
				DUROTAR,
			},
			sym = gather(
				785,	-- Mageroyal
				2452	-- Swiftthistle
			),
		}),
		o(3727, {	-- Mageroyal (The Barrens)
			-- Note: This node get replaced by o(1620) at an unknown point between MOP and TWW.
			learnedAt = 50,
			maps = { THE_BARRENS },
			sym = gather(
				785,	-- Mageroyal
				2452,	-- Swiftthistle
				5056	-- Root Sample
			),
		}),
		o(176586, {	-- Mountain Silversage
			learnedAt = 280,
			maps = {
				WINTERSPRING,
				EASTERN_PLAGUELANDS,
				AZSHARA,
				UNGORO_CRATER,
				BURNING_STEPPES,
				SILITHUS,
				WESTERN_PLAGUELANDS,
			},
			sym = gather(
				13465,	-- Mountain Silversage
				234012	-- Hive Thistle
			),
		}),
		o(176640, {	-- Mountain Silversage (Felwood)
			learnedAt = 280,
			maps = { FELWOOD },
			sym = gather(
				13465,	-- Mountain Silversage
				11514	-- Fel Creep
			),
		}),
		o(1618, {	-- Peacebloom
			maps = {
				DUROTAR,
				TIRISFAL_GLADES,
				TELDRASSIL,
				DUN_MOROGH,
				MULGORE,
				ELWYNN_FOREST,
				SILVERPINE_FOREST,
				LOCH_MODAN,
				WESTFALL,
				DARKSHORE,
			},
			sym = gather(2447),	-- Peacebloom
		}),
		o(3724, {	-- Peacebloom (The Barrens)
			-- Note: This node get replaced by o(1618) at an unknown point between MOP and TWW.
			maps = { THE_BARRENS },
			sym = gather(
				2447,	-- Peacebloom
				5056	-- Root Sample
			),
		}),
		o(142140, {	-- Purple Lotus
			learnedAt = 210,
			maps = {
				AZSHARA,
				THE_HINTERLANDS,
				FERALAS,
				TANARIS,
				STRANGLETHORN_VALE,
				ASHENVALE,
			},
			sym = gather(
				8831,	-- Purple Lotus
				8153	-- Wildvine
			),
		}),
		o(1617, {	-- Silverleaf
			maps = {
				TIRISFAL_GLADES,
				ELWYNN_FOREST,
				TELDRASSIL,
				MULGORE,
				DUN_MOROGH,
				DUROTAR,
				SILVERPINE_FOREST,
				LOCH_MODAN,
				WESTFALL,
				DARKSHORE,
			},
			sym = gather(765),	-- Silverleaf
		}),
		o(3725, {	-- Silverleaf (The Barrens)
			-- Note: This node get replaced by o(1617) at an unknown point between MOP and TWW.
			maps = { THE_BARRENS },
			sym = gather(
				765,	-- Silverleaf
				5056	-- Root Sample
			),
		}),
		o(176587, {	-- Sorrowmoss [CATA+] / Plaguebloom
			learnedAt = 285,
			maps = {
				EASTERN_PLAGUELANDS,
				WESTERN_PLAGUELANDS,
			},
			sym = gather(13466),	-- Plaguebloom
		}),
		o(176641, {	-- Plaguebloom (Felwood)
			learnedAt = 285,
			maps = { FELWOOD },
			sym = gather(
				13466,	-- Plaguebloom
				11514	-- Fel Creep
			),
		}),
		o(2045, {	-- Stranglekelp
			learnedAt = 85,
			maps = {
				STRANGLETHORN_VALE,
				WESTFALL,
				WETLANDS,
				HILLSBRAD_FOOTHILLS,
				ASHENVALE,
				DARKSHORE,
				DESOLACE,
				SWAMP_OF_SORROWS,
				THE_BARRENS,
				THE_HINTERLANDS,
				SILVERPINE_FOREST,
				AZSHARA,
				FERALAS,
				DUSTWALLOW_MARSH,
				TANARIS,
			},
			sym = gather(3820),	-- Stranglekelp
		}),
		o(142142, {	-- Sungrass
			learnedAt = 230,
			maps = {
				FERALAS,
				AZSHARA,
				THE_HINTERLANDS,
				UNGORO_CRATER,
				WESTERN_PLAGUELANDS,
				EASTERN_PLAGUELANDS,
				BLASTED_LANDS,
				SILITHUS,
				BURNING_STEPPES,
			},
			sym = gather(
				8838,	-- Sungrass
				234012	-- Hive Thistle
			),
		}),
		o(176636, {	-- Sungrass (Felwood)
			learnedAt = 230,
			maps = { FELWOOD },
			sym = gather(
				8838,	-- Sungrass
				11514	-- Fel Creep
			),
		}),
		o(1623, {	-- Wild Steelbloom
			learnedAt = 115,
			maps = {
				STRANGLETHORN_VALE,
				STONETALON_MOUNTAINS,
				ARATHI_HIGHLANDS,
				WETLANDS,
				THOUSAND_NEEDLES,
				HILLSBRAD_FOOTHILLS,
				DUSKWOOD,
				THE_BARRENS,
				BADLANDS,
				DESOLACE,
				ASHENVALE,
			},
			sym = gather(3355),	-- Wild Steelbloom
		}),
		o(439557, {	-- Nightmare Moss
			maps = { DUSKWOOD },
			sym = gather(219399),	-- Nightmare Moss
		}),
		o(439627, {	-- Dreamroot
			maps = { ASHENVALE },
			sym = gather(219444),	-- Dreamroot
		}),
		o(439762, {	-- Star Lotus
			maps = { THE_HINTERLANDS },
			sym = gather(219454),	-- Star Lotus
		}),
		o(439810, {	-- Moonroot
			maps = { FERALAS },
			sym = gather(219514),	-- Moonroot
		}),
	}),
})));
