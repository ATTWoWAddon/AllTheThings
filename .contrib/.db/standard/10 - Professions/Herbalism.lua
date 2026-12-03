-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
local function LifebloodRank(rankID)
	-- #if BEFORE CATA
	local rankID = rankID-1
	-- #endif
	return rankID
end
root(ROOTS.Professions, prof(HERBALISM, bubbleDownSelf({ requireSkill = HERBALISM }, {
	n(DISCOVERY, {
		timeline = { ADDED_3_0_2, REMOVED_6_0_2 },
		groups = {
			r(81708, {	-- Lifeblood [Rank 1] [CATA]
				rank = 1,
				timeline = { ADDED_4_0_3_LAUNCH, REMOVED_6_0_2 }
			}),
			r(55428, {	-- Lifeblood [Rank 1] / Rank 2 [CATA]
				rank = LifebloodRank(2),
			}),
			r(55480, {	-- Lifeblood [Rank 2] / Rank 3 [CATA]
				rank = LifebloodRank(3),
			}),
			r(55500, {	-- Lifeblood [Rank 3] / Rank 4 [CATA]
				rank = LifebloodRank(4),
			}),
			r(55501, {	-- Lifeblood [Rank 4] / Rank 5 [CATA]
				rank = LifebloodRank(5),
			}),
			r(55502, {	-- Lifeblood [Rank 5] / Rank 6 [CATA]
				rank = LifebloodRank(6),
			}),
			r(55503, {	-- Lifeblood [Rank 6] / Rank 7 [CATA]
				rank = LifebloodRank(7),
				timeline = { ADDED_3_0_3, REMOVED_6_0_2 }
			}),
			r(74497, {	-- Lifeblood [Rank 8] [CATA]
				rank = 8,
				timeline = { ADDED_4_0_3_LAUNCH, REMOVED_6_0_2 }
			}),
			r(121279, {	-- Lifeblood [Rank 9] [MOP]
				rank = 9,
				timeline = { ADDED_5_0_4, REMOVED_6_0_2 }
			}),
		},
	}),
	expansion(EXPANSION.CLASSIC, {
		n(GATHERING_HEADER, {
			o(142141, {	-- Arthas' Tears (Scourge)
				-- #if BEFORE 6.0.0
				learnedAt = 220,
				-- #endif
				timeline = { REMOVED_4_0_3 },
				-- #if BEFORE CATA
				maps = {
					EASTERN_PLAGUELANDS,
					WESTERN_PLAGUELANDS,
				},
				sym = gather(8836),	-- Arthas' Tears
				-- #else
				maps = {
					RAZORFEN_DOWNS,
					WESTERN_PLAGUELANDS,
					EASTERN_PLAGUELANDS,
					FELWOOD,
				},
				sym = gather(8836),	-- Arthas' Tears
				-- #endif
			}),
			o(176642, {	-- Arthas' Tears (Felwood)
				-- #if BEFORE 6.0.0
				learnedAt = 220,
				-- #endif
				timeline = { REMOVED_4_0_3 },
				maps = { FELWOOD },
				sym = gather(
					8836,	-- Arthas' Tears
					11514	-- Fel Creep
				),
			}),
			o(176589, {	-- Black Lotus
				-- #if NOT ANYCLASSIC
				description = "Black Lotus is a rare spawn, and can spawn in place of other herbs.",
				-- #else
				description = "Black Lotus is a rare spawn, and can spawn in place of other herbs. Please let us know in the ATT discord if the listed zones does not reflect the current spawn locations.",
				-- #endif
				-- #if BEFORE 8.0.0
				learnedAt = 300,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					BURNING_STEPPES,
					SILITHUS,
					WINTERSPRING,
					EASTERN_PLAGUELANDS,
				},
				sym = gather(13468),	-- Black Lotus
				-- #else
				maps = {
					SILITHUS,
					BLASTED_LANDS,
					EASTERN_PLAGUELANDS,
					WINTERSPRING,
				},
				sym = gather(13468),	-- Black Lotus
				-- #endif
			}),
			o(253069, {	-- Blacker Lotus
				description = "Blacker Lotus is a special node at the given coords which can take days to respawn. This location also has a group of un-gatherable Black Lotuses.",
				coord = { 74.8, 54.5, EASTERN_PLAGUELANDS },	-- Light's Hope Chapel
				-- #if BEFORE 8.0.0
				learnedAt = 300,
				-- #endif
				timeline = { ADDED_7_0_3 },
				maps = { EASTERN_PLAGUELANDS },
				sym = gather(13468),	-- Black Lotus
			}),
			o(142143, {	-- Blindweed
				-- #if AFTER CATA
				coords = {
					{ 75.3, 46.2, FERALAS },	-- Wildwind Lake
					{ 72.1, 52.85, FERALAS },	-- Lower Wilds
					{ 64.9, 58.1, FERALAS },	-- Darkmist Ruins
					{ 62.9, 51.5, FERALAS },	-- Verdantis River
					{ 49.35, 23.2, FERALAS },	-- The Twin Colossals
					{ 46.65, 18.9, FERALAS },	-- The Twin Colossals
					{ 48.05, 13.3, FERALAS },	-- Southwestern Jademir Lake
					{ 52.8, 13.9, FERALAS },	-- Southeastern Jademir Lake
					{ 53.5, 7.5, FERALAS },	-- Northeastern Jademir Lake
					{ 49.2, 5.9, FERALAS },	-- Northwestern Jademir Lake
				},
				-- #else
				-- #endif
				-- #if BEFORE 6.0.0
				learnedAt = 235,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					SWAMP_OF_SORROWS,
					UNGORO_CRATER,
				},
				sym = gather(8839),	-- Blindweed
				-- #else
				maps = {
					FERALAS,
					ZANGARMARSH,
					WESTERN_PLAGUELANDS,
					THE_HINTERLANDS,
					UNGORO_CRATER,
					SWAMP_OF_SORROWS,
				},
				sym = gather(
					8839,	-- Blindweed
					108336,	-- Blindweed Stem
					24401	-- Unidentified Plant Parts
				),
				-- #endif
			}),
			o(1621, {	-- Briarthorn
				-- #if BEFORE 6.0.0
				learnedAt = 70,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					HILLSBRAD_FOOTHILLS,
					DUSKWOOD,
					AZSHARA,
					DARKSHORE,
					REDRIDGE_MOUNTAINS,
					NORTHERN_BARRENS,
					WETLANDS,
					WESTFALL,
					BLOODMYST_ISLE,
					LOCH_MODAN,
					STONETALON_MOUNTAINS,
					GHOSTLANDS,
					SILVERPINE_FOREST,
					ASHENVALE,
				},
				sym = gather(
					2450,	-- Briarthorn
					2452,	-- Swiftthistle
					5056	-- Root Sample
				),
				-- #endif
			}),
			-- #if ANYCLASSIC
			o(3729, {	-- Briarthorn (The Barrens)
				-- Note: This node get replaced by o(1621) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 70,
				-- #endif
				maps = { THE_BARRENS },
				sym = gather(
					2450,	-- Briarthorn
					2452,	-- Swiftthistle
					5056	-- Root Sample
				),
			}),
			-- #endif
			o(1622, {	-- Bruiseweed
				-- #if BEFORE 6.0.0
				learnedAt = 100,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					NORTHERN_STRANGLETHORN,
					DUSKWOOD,
					REDRIDGE_MOUNTAINS,
					WETLANDS,
					ASHENVALE,
					STONETALON_MOUNTAINS,
					WESTFALL,
					THE_HINTERLANDS,
					HILLSBRAD_FOOTHILLS,
					ARATHI_HIGHLANDS,
					GHOSTLANDS,
					BLOODMYST_ISLE,
					LOCH_MODAN,
					NORTHERN_BARRENS,
					THOUSAND_NEEDLES,
					WAILING_CAVERNS,
					SILVERPINE_FOREST,
				},
				sym = gather(2453),	-- Bruiseweed
				-- #endif
			}),
			-- #if ANYCLASSIC
			o(3730, {	-- Bruiseweed (The Barrens/Stonetalon Mountains)
				-- Note: This node get replaced by o(1622) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 100,
				-- #endif
				maps = { THE_BARRENS },
				sym = gather(
					2453,	-- Bruiseweed
					5056	-- Root Sample
				),
			}),
			-- #endif
			o(2044, {	-- Dragon's Teeth [CATA+] / Wintersbite
				-- #if AFTER CATA
				coord = { 33.5, 52.7, BADLANDS },	-- Scar of the Worldbreaker
				-- #else
				-- #endif
				-- #if BEFORE 6.0.0
				learnedAt = 195,
				-- #endif
				-- #if BEFORE CATA
				maps = { HILLSBRAD_FOOTHILLS },
				sym = gather(3819),	-- Dragon's Teeth
				-- #else
				maps = { BADLANDS },
				sym = gather(
					3819,	-- Dragon's Teeth
					108329	-- Dragon's Teeth Stem
				),
				-- #endif
			}),
			o(176584, {	-- Dreamfoil
				-- #if BEFORE 6.0.0
				learnedAt = 270,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					AZSHARA,
					EASTERN_PLAGUELANDS,
					UNGORO_CRATER,
					BURNING_STEPPES,
					WESTERN_PLAGUELANDS,
					SILITHUS,
				},
				sym = gather(13463),	-- Dreamfoil
				-- #else
				maps = {
					BLASTED_LANDS,
					SILITHUS,
					FELWOOD,
					HELLFIRE_PENINSULA,
					BURNING_STEPPES,
					ZANGARMARSH,
					UNGORO_CRATER,
					EASTERN_PLAGUELANDS,
					AZSHARA,
					WESTERN_PLAGUELANDS,
					DIRE_MAUL,
				},
				sym = gather(
					13463,	-- Dreamfoil
					108339	-- Dreamfoil Blade
				),
				-- #endif
			}),
			o(176693, {	-- Dreamfoil (Felwood)
				-- #if BEFORE 6.0.0
				learnedAt = 270,
				-- #endif
				maps = { FELWOOD },
				timeline = { REMOVED_4_0_3 },
				-- #if BEFORE CATA
				sym = gather(13463),	-- Dreamfoil
				-- #endif
			}),
			o(1619, {	-- Earthroot
				-- #if BEFORE 6.0.0
				learnedAt = 15,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					DUROTAR,
					SILVERPINE_FOREST,
					TIRISFAL_GLADES,
					ELWYNN_FOREST,
					REDRIDGE_MOUNTAINS,
					TELDRASSIL,
					MULGORE,
					DUN_MOROGH,
					EVERSONG_WOODS,
					GHOSTLANDS,
					AZUREMYST_ISLE,
					THE_LOST_ISLES,
					BLOODMYST_ISLE,
					WESTFALL,
					GILNEAS,
					LOCH_MODAN,
					AZSHARA,
					NORTHERN_BARRENS,
				},
				sym = gather(2449),	-- Earthroot
				-- #endif
			}),
			-- #if ANYCLASSIC
			o(3726, {	-- Earthroot (The Barrens)
				-- Note: This node get replaced by o(1619) at an unknown point between MOP and TWW.
				-- #if AFTER CATA
				coords = {
					{ 65.8, 13.5, NORTHERN_BARRENS },
					{ 67.0, 23.2, NORTHERN_BARRENS },
					{ 66.7, 52.5, NORTHERN_BARRENS },
				},
				-- #else
				-- #endif
				-- #if BEFORE 6.0.0
				learnedAt = 15,
				-- #endif
				maps = { THE_BARRENS },
				sym = gather(
					2449,	-- Earthroot
					5056	-- Root Sample
				),
			}),
			-- #endif
			o(2042, {	-- Fadeleaf
				-- #if BEFORE 6.0.0
				learnedAt = 160,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					FERALAS,
					STRANGLETHORN_VALE,
					DUSTWALLOW_MARSH,
					ARATHI_HIGHLANDS,
					WESTERN_PLAGUELANDS,
					SCARLET_MONASTERY,
					SWAMP_OF_SORROWS,
					THE_HINTERLANDS,
					TELDRASSIL,
					BADLANDS,
				},
				sym = gather(
					3818,	-- Fadeleaf
					108328	-- Fadeleaf Petal
				),
				-- #endif
			}),
			o(2866, {	-- Firebloom
				-- #if BEFORE 6.0.0
				learnedAt = 205,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					SEARING_GORGE,
					TANARIS,
					BLASTED_LANDS,
					BADLANDS,
				},
				sym = gather(4625),	-- Firebloom
				-- #else
				maps = {
					SEARING_GORGE,
					TANARIS,
					BURNING_STEPPES,
					BADLANDS,
					BLASTED_LANDS,
				},
				sym = gather(
					4625,	-- Firebloom
					108332	-- Firebloom Petal
				),
				-- #endif
			}),
			o(206085, {	-- Frozen Herb (Hillsbrad Foothills)
				coord = { 47.0, 26.0, HILLSBRAD_FOOTHILLS },	-- Alterac Mountains
				description = "Found all over Alterac Mountains",
				-- #if BEFORE 6.0.0
				learnedAt = 125,
				-- #endif
				timeline = { ADDED_4_0_3 },
				maps = { HILLSBRAD_FOOTHILLS },
				sym = gather(
					2450,	-- Briarthorn
					2453,	-- Bruiseweed
					785	-- Mageroyal
				),
			}),
			o(142144, {	-- Ghost Mushroom
				coords = {
					-- #if AFTER CATA
					{ 64.3, 16.3, UNGORO_CRATER },	-- Fungal Rock
					-- #else
					{ 58.0, 41.2, THE_HINTERLANDS },
					{ 55.8, 68.1, THE_HINTERLANDS },
					{ 57.0, 81.0, THE_HINTERLANDS },
					-- #endif
					-- #if AFTER TBC
					{ 74.4, 92.2, ZANGARMARSH },	-- Funggor Cavern
					{ 17.25, 9.2, ZANGARMARSH },	-- Ango'rosh Stronghold cave
					-- #endif
				},
				-- #if BEFORE 6.0.0
				learnedAt = 245,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					THE_HINTERLANDS,
					DESOLACE,
				},
				sym = gather(8845),	-- Ghost Mushroom
				-- #else
				maps = {
					UNGORO_CRATER,
					THE_HINTERLANDS,
					ZANGARMARSH,
					DESOLACE,
				},
				sym = gather(
					8845,	-- Ghost Mushroom
					108337	-- Ghost Mushroom Cap
				),
				-- #endif
			}),
			o(176583, {	-- Golden Sansam
				-- #if BEFORE 6.0.0
				learnedAt = 260,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					AZSHARA,
					UNGORO_CRATER,
					EASTERN_PLAGUELANDS,
					THE_HINTERLANDS,
					BURNING_STEPPES,
					FERALAS,
					SILITHUS,
				},
				sym = gather(13464),	-- Golden Sansam
				-- #else
				maps = {
					SWAMP_OF_SORROWS,
					FELWOOD,
					SILITHUS,
					HELLFIRE_PENINSULA,
					ZANGARMARSH,
					UNGORO_CRATER,
					BADLANDS,
					BLASTED_LANDS,
					NETHERSTORM,
					AZSHARA,
					THE_HINTERLANDS,
					DARKSHORE,
				},
				sym = gather(
					13464,	-- Golden Sansam
					108340	-- Golden Sansam Leaf
				),
				-- #endif
			}),
			o(176638, {	-- Golden Sansam (Felwood)
				-- #if BEFORE 6.0.0
				learnedAt = 260,
				-- #endif
				timeline = { REMOVED_4_0_3 },
				maps = { FELWOOD },
				sym = gather(
					13464,	-- Golden Sansam
					11514	-- Fel Creep
				),
			}),
			o(2046, {	-- Goldthorn
				-- #if BEFORE 6.0.0
				learnedAt = 170,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					ARATHI_HIGHLANDS,
					THE_HINTERLANDS,
					DUSTWALLOW_MARSH,
					STRANGLETHORN_VALE,
					SOUTHERN_BARRENS,
					FERALAS,
					SCARLET_MONASTERY,
					DESOLACE,
					SWAMP_OF_SORROWS,
					HILLSBRAD_FOOTHILLS,
					BADLANDS,
				},
				sym = gather(
					3821,	-- Goldthorn
					108331	-- Goldthorn Bramble
				),
				-- #endif
			}),
			o(1628, {	-- Grave Moss
				coords = {
					{ 20.0, 40.0, DUSKWOOD },	-- Raven Hill Cemetery
					-- #if BEFORE CATA
					{ 50.0, 58.0, DESOLACE },
					{ 80.0, 71.0, DUSKWOOD },
					-- #endif
				},
				-- #if BEFORE 6.0.0
				learnedAt = 120,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					DESOLACE,
					DUSKWOOD,
					WETLANDS,
				},
				sym = gather(3369),	-- Grave Moss
				-- #else
				maps = {
					DUSKWOOD,
					SCARLET_MONASTERY,
					ARATHI_HIGHLANDS,
					WETLANDS,
				},
				sym = gather(
					3369,	-- Grave Moss
					108327	-- Grave Moss Leaf
				),
				-- #endif
			}),
			o(142145, {	-- Gromsblood
				coords = {
					{ 84.1, 71.65, ASHENVALE },	-- Felfire Hill
					{ 53.5, 46.5, BLASTED_LANDS },
					{ 50.0, 80.0, DESOLACE },
				},
				-- #if BEFORE 6.0.0
				learnedAt = 250,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					BLASTED_LANDS,
					DESOLACE,
					ASHENVALE,
				},
				sym = gather(8846),	-- Gromsblood
				-- #else
				maps = {
					FELWOOD,
					BLASTED_LANDS,
					DIRE_MAUL,
					DESOLACE,
				},
				sym = gather(
					8846,	-- Gromsblood
					108338	-- Gromsblood Leaf
				),
				-- #endif
			}),
			o(176637, {	-- Gromsblood (Felwood)
				-- #if BEFORE 6.0.0
				learnedAt = 250,
				-- #endif
				timeline = { REMOVED_4_0_3 },
				maps = { FELWOOD },
				sym = gather(
					8846,	-- Gromsblood
					11514	-- Fel Creep
				),
			}),
			o(176588, {	-- Icecap
				-- #if BEFORE 6.0.0
				learnedAt = 290,
				-- #endif
				-- #if BEFORE CATA
				maps = { WINTERSPRING },
				sym = gather(13467),	-- Icecap
				-- #else
				maps = { WINTERSPRING },
				sym = gather(
					13467,	-- Icecap
					108343	-- Icecap Petal
				),
				-- #endif
			}),
			o(2043, {	-- Khadgar's Whisker
				-- #if BEFORE 6.0.0
				learnedAt = 185,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					EASTERN_PLAGUELANDS,
					WESTERN_PLAGUELANDS,
					FERALAS,
					STRANGLETHORN_VALE,
					ARATHI_HIGHLANDS,
					DUSTWALLOW_MARSH,
					THE_HINTERLANDS,
					DESOLACE,
					SOUTHERN_BARRENS,
					SWAMP_OF_SORROWS,
				},
				sym = gather(
					3358,	-- Khadgar's Whisker
					108326	-- Khadgar's Whisker Stem
				),
				-- #endif
			}),
			o(1624, {	-- Kingsblood
				-- #if BEFORE 6.0.0
				learnedAt = 125,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					NORTHERN_STRANGLETHORN,
					WETLANDS,
					WESTERN_PLAGUELANDS,
					ARATHI_HIGHLANDS,
					SOUTHERN_BARRENS,
					DESOLACE,
					THE_HINTERLANDS,
					DUSKWOOD,
					DUSTWALLOW_MARSH,
					STRANGLETHORN_VALE,
					FERALAS,
					SCARLET_MONASTERY,
					HILLSBRAD_FOOTHILLS,
					STONETALON_MOUNTAINS,
					BADLANDS,
					SWAMP_OF_SORROWS,
					NORTHERN_BARRENS,
					THOUSAND_NEEDLES,
				},
				sym = gather(
					3356,	-- Kingsblood
					108324	-- Kingsblood Petal
				),
				-- #endif
			}),
			o(2041, {	-- Liferoot
				-- #if BEFORE 6.0.0
				learnedAt = 150,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					EASTERN_PLAGUELANDS,
					WESTERN_PLAGUELANDS,
					NORTHERN_STRANGLETHORN,
					DUSTWALLOW_MARSH,
					WETLANDS,
					ARATHI_HIGHLANDS,
					THOUSAND_NEEDLES,
					STRANGLETHORN_VALE,
					THE_HINTERLANDS,
					SWAMP_OF_SORROWS,
					ASHENVALE,
					DESOLACE,
					SOUTHERN_BARRENS,
					SCARLET_MONASTERY,
					FERALAS,
					NETHERSTORM,
				},
				sym = gather(
					3357,	-- Liferoot
					108325	-- Liferoot Stem
				),
				-- #endif
			}),
			o(1620, {	-- Mageroyal
				-- #if BEFORE 6.0.0
				learnedAt = 50,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					HILLSBRAD_FOOTHILLS,
					DARKSHORE,
					SILVERPINE_FOREST,
					NORTHERN_BARRENS,
					AZSHARA,
					LOCH_MODAN,
					WESTFALL,
					REDRIDGE_MOUNTAINS,
					WETLANDS,
					BLOODMYST_ISLE,
					STONETALON_MOUNTAINS,
					GHOSTLANDS,
					DUSKWOOD,
					TELDRASSIL,
					ASHENVALE,
				},
				sym = gather(
					785,	-- Mageroyal
					2452,	-- Swiftthistle
					5056	-- Root Sample
				),
				-- #endif
			}),
			-- #if ANYCLASSIC
			o(3727, {	-- Mageroyal (The Barrens)
				-- Note: This node get replaced by o(1620) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 50,
				-- #endif
				maps = { THE_BARRENS },
				sym = gather(
					785,	-- Mageroyal
					2452,	-- Swiftthistle
					5056	-- Root Sample
				),
			}),
			-- #endif
			o(176586, {	-- Mountain Silversage
				-- #if BEFORE 6.0.0
				learnedAt = 280,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					WINTERSPRING,
					EASTERN_PLAGUELANDS,
					AZSHARA,
					UNGORO_CRATER,
					BURNING_STEPPES,
					SILITHUS,
					WESTERN_PLAGUELANDS,
				},
				sym = gather(13465),	-- Mountain Silversage
				-- #else
				maps = {
					WINTERSPRING,
					HELLFIRE_PENINSULA,
					UNGORO_CRATER,
					BLASTED_LANDS,
					SILITHUS,
					EASTERN_PLAGUELANDS,
					FELWOOD,
					AZSHARA,
				},
				sym = gather(
					13465,	-- Mountain Silversage
					108341	-- Mountain Silversage Stalk
				),
				-- #endif
			}),
			o(176640, {	-- Mountain Silversage (Felwood)
				-- #if BEFORE 6.0.0
				learnedAt = 280,
				-- #endif
				timeline = { REMOVED_4_0_3 },
				maps = { FELWOOD },
				sym = gather(
					13465,	-- Mountain Silversage
					11514	-- Fel Creep
				),
			}),
			o(1618, {	-- Peacebloom
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					DUROTAR,
					TELDRASSIL,
					TIRISFAL_GLADES,
					AZUREMYST_ISLE,
					MULGORE,
					DUN_MOROGH,
					EVERSONG_WOODS,
					GILNEAS,
					ELWYNN_FOREST,
					BLOODMYST_ISLE,
					THE_LOST_ISLES,
					GHOSTLANDS,
					LOCH_MODAN,
					WESTFALL,
					SILVERPINE_FOREST,
					AZSHARA,
				},
				sym = gather(2447),	-- Peacebloom
				-- #endif
			}),
			-- #if ANYCLASSIC
			o(3724, {	-- Peacebloom (The Barrens)
				-- Note: This node get replaced by o(1618) at an unknown point between MOP and TWW.
				maps = { THE_BARRENS },
				sym = gather(
					2447,	-- Peacebloom
					5056	-- Root Sample
				),
			}),
			-- #endif
			o(142140, {	-- Purple Lotus
				-- #if AFTER CATA
				coords = {
					{ 49.35, 30.85, FELWOOD },	-- Irontree Woods ruins
					{ 42.2, 36.1, FELWOOD },	-- Shatter Scale Vale northern ruins
					{ 39.45, 45.1, FELWOOD },	-- Shatter Scale Vale southern ruins
					{ 38.6, 67.5, FELWOOD },	-- Ruins of Constellas
					{ 56.95, 85.55, FELWOOD },	-- Morlos'Aran
				},
				-- #else
				-- #endif
				-- #if BEFORE 6.0.0
				learnedAt = 210,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = { FELWOOD },
				sym = gather(
					8831,	-- Purple Lotus
					8153,	-- Wildvine
					108333	-- Purple Lotus Petal
				),
				-- #endif
			}),
			o(1617, {	-- Silverleaf
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					ELWYNN_FOREST,
					TIRISFAL_GLADES,
					MULGORE,
					TELDRASSIL,
					EVERSONG_WOODS,
					DUN_MOROGH,
					AZUREMYST_ISLE,
					BLOODMYST_ISLE,
					DUROTAR,
					GHOSTLANDS,
					SILVERPINE_FOREST,
					GILNEAS,
					LOCH_MODAN,
					WESTFALL,
					THE_LOST_ISLES,
					DARKSHORE,
				},
				sym = gather(765),	-- Silverleaf
				-- #endif
			}),
			-- #if ANYCLASSIC
			o(3725, {	-- Silverleaf (The Barrens)
				-- Note: This node get replaced by o(1617) at an unknown point between MOP and TWW.
				maps = { THE_BARRENS },
				sym = gather(
					765,	-- Silverleaf
					5056	-- Root Sample
				),
			}),
			-- #endif
			o(176587, {	-- Sorrowmoss [CATA+] / Plaguebloom
				-- #if BEFORE 6.0.0
				learnedAt = 285,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					EASTERN_PLAGUELANDS,
					WESTERN_PLAGUELANDS,
				},
				sym = gather(13466),	-- Sorrowmoss
				-- #else
				maps = { SWAMP_OF_SORROWS },
				sym = gather(
					13466,	-- Sorrowmoss
					108342	-- Sorrowmoss Leaf
				),
				-- #endif
			}),
			o(176641, {	-- Plaguebloom (Felwood)
				-- #if BEFORE 6.0.0
				learnedAt = 285,
				-- #endif
				timeline = { REMOVED_4_0_3 },
				maps = { FELWOOD },
				sym = gather(
					13466,	-- Plaguebloom
					11514	-- Fel Creep
				),
			}),
			o(2045, {	-- Stranglekelp
				-- #if BEFORE 6.0.0
				learnedAt = 85,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					THOUSAND_NEEDLES,
					WESTFALL,
					WETLANDS,
					STRANGLETHORN_VALE,
					WESTERN_PLAGUELANDS,
					HILLSBRAD_FOOTHILLS,
					NORTHERN_STRANGLETHORN,
					THE_HINTERLANDS,
					SWAMP_OF_SORROWS,
					BLOODMYST_ISLE,
					DUSTWALLOW_MARSH,
					SILVERPINE_FOREST,
					DARKSHORE,
					GHOSTLANDS,
				},
				sym = gather(
					3820,	-- Stranglekelp
					108330	-- Stranglekelp Blade
				),
				-- #endif
			}),
			o(142142, {	-- Sungrass
				-- #if BEFORE 6.0.0
				learnedAt = 230,
				-- #endif
				-- #if BEFORE CATA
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
				sym = gather(8838),	-- Sungrass
				-- #else
				maps = {
					EASTERN_PLAGUELANDS,
					THOUSAND_NEEDLES,
					BADLANDS,
					BURNING_STEPPES,
					SILITHUS,
					SEARING_GORGE,
					TANARIS,
					UNGORO_CRATER,
					THE_HINTERLANDS,
					AZSHARA,
					FERALAS,
					WESTERN_PLAGUELANDS,
					BLASTED_LANDS,
					DUN_MOROGH,
					FELWOOD,
				},
				sym = gather(
					8838,	-- Sungrass
					108335	-- Sungrass Stalk
				),
				-- #endif
			}),
			o(176636, {	-- Sungrass (Felwood)
				-- #if BEFORE 6.0.0
				learnedAt = 230,
				-- #endif
				timeline = { REMOVED_4_0_3 },
				maps = { FELWOOD },
				sym = gather(
					8838,	-- Sungrass
					11514	-- Fel Creep
				),
			}),
			o(1623, {	-- Wild Steelbloom
				-- #if BEFORE 6.0.0
				learnedAt = 115,
				-- #endif
				-- #if BEFORE CATA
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
				-- #else
				maps = {
					ARATHI_HIGHLANDS,
					STONETALON_MOUNTAINS,
					NORTHERN_STRANGLETHORN,
					ASHENVALE,
					DESOLACE,
					WETLANDS,
					DUSKWOOD,
					THE_HINTERLANDS,
					HILLSBRAD_FOOTHILLS,
					STRANGLETHORN_VALE,
					THOUSAND_NEEDLES,
					BADLANDS,
				},
				sym = gather(
					3355,	-- Wild Steelbloom
					108323	-- Wild Steelbloom Petal
				),
				-- #endif
			}),
		}),
	}),
	expansion(EXPANSION.TBC, {
		n(GATHERING_HEADER, {
			-- Nodes
			o(181278, {	-- Ancient Lichen
				-- #if BEFORE 6.0.0
				learnedAt = 340,
				-- #endif
				-- #if BEFORE CATA
				sym = gather(
					22790,	-- Ancient Lichen
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					35229	-- Nether Residue
				),
				-- #else
				sym = gather(
					22790,	-- Ancient Lichen
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					108348	-- Ancient Lichen Petal
				),
				-- #endif
			}),
			o(183046, {	-- Blindweed
				timeline = { REMOVED_4_0_3 },
				maps = { ZANGARMARSH },
				sym = gather(
					8839,	-- Blindweed
					24401	-- Unidentified Plant Parts
				),
			}),
			o(181271, {	-- Dreaming Glory
				description = "Found near edges and highly uneven terrain.",
				-- #if BEFORE 6.0.0
				learnedAt = 315,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					NAGRAND,
					BLADES_EDGE_MOUNTAINS,
					NETHERSTORM,
					TEROKKAR_FOREST,
					HELLFIRE_PENINSULA,
					SHADOWMOON_VALLEY,
				},
				sym = gather(
					22786,	-- Dreaming Glory
					22575,	-- Mote of Life
					22794	-- Fel Lotus
				),
				-- #else
				maps = {
					NAGRAND,
					BLADES_EDGE_MOUNTAINS,
					TEROKKAR_FOREST,
					NETHERSTORM,
					HELLFIRE_PENINSULA,
					ZANGARMARSH,
					SHADOWMOON_VALLEY,
				},
				sym = gather(
					22786,	-- Dreaming Glory
					22575,	-- Mote of Life
					24401,	-- Unidentified Plant Parts
					22794,	-- Fel Lotus
					108345,	-- Dreaming Glory Petal
					35229	-- Nether Residue
				),
				-- #endif
			}),
			o(183045, {	-- Dreaming Glory
				timeline = { REMOVED_4_0_3 },
				maps = {
					ZANGARMARSH,
					TEROKKAR_FOREST,
				},
				sym = gather(
					22786,	-- Dreaming Glory
					24401,	-- Unidentified Plant Parts
					22575,	-- Mote of Life
					35229,	-- Nether Residue
					22794	-- Fel Lotus
				),
			}),
			o(181270, {	-- Felweed
				-- #if BEFORE 6.0.0
				learnedAt = 300,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					HELLFIRE_PENINSULA,
					NAGRAND,
					TEROKKAR_FOREST,
					BLADES_EDGE_MOUNTAINS,
					SHADOWMOON_VALLEY,
					NETHERSTORM,
				},
				sym = gather(
					22785,	-- Felweed
					22575,	-- Mote of Life
					22795,	-- Fel Blossom
					22794	-- Fel Lotus
				),
				-- #else
				maps = {
					NAGRAND,
					HELLFIRE_PENINSULA,
					ZANGARMARSH,
					TEROKKAR_FOREST,
					BLADES_EDGE_MOUNTAINS,
					SHADOWMOON_VALLEY,
					NETHERSTORM,
				},
				sym = gather(
					22785,	-- Felweed
					22575,	-- Mote of Life
					22795,	-- Fel Blossom
					24401,	-- Unidentified Plant Parts
					22794,	-- Fel Lotus
					108344,	-- Felweed Stalk
					35229	-- Nether Residue
				),
				-- #endif
			}),
			o(183044, {	-- Felweed
				timeline = { REMOVED_4_0_3 },
				maps = { ZANGARMARSH },
				sym = gather(
					22785,	-- Felweed
					24401,	-- Unidentified Plant Parts
					22575,	-- Mote of Life
					22795,	-- Fel Blossom
					22794	-- Fel Lotus
				),
			}),
			o(181276, {	-- Flame Cap
				-- #if BEFORE 6.0.0
				learnedAt = 335,
				-- #endif
				-- #if BEFORE CATA
				maps = { ZANGARMARSH },
				sym = gather(
					22788,	-- Flame Cap
					22794,	-- Fel Lotus
					35229	-- Nether Residue
				),
				-- #else
				maps = { ZANGARMARSH },
				sym = gather(
					22788,	-- Flame Cap
					22794	-- Fel Lotus
				),
				-- #endif
			}),
			o(181281, {	-- Mana Thistle
				-- #if BEFORE 6.0.0
				learnedAt = 375,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					TEROKKAR_FOREST,
					SHADOWMOON_VALLEY,
					NAGRAND,
					BLADES_EDGE_MOUNTAINS,
					NETHERSTORM,
					ISLE_OF_QUELDANAS,
				},
				sym = gather(
					22793,	-- Mana Thistle
					22575,	-- Mote of Life
					35229,	-- Nether Residue
					22794	-- Fel Lotus
				),
				-- #else
				maps = {
					TEROKKAR_FOREST,
					ISLE_OF_QUELDANAS,
					SHADOWMOON_VALLEY,
					NAGRAND,
					BLADES_EDGE_MOUNTAINS,
					NETHERSTORM,
				},
				sym = gather(
					22793,	-- Mana Thistle
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					35229	-- Nether Residue
				),
				-- #endif
			}),
			o(181279, {	-- Netherbloom
				-- #if BEFORE 6.0.0
				learnedAt = 350,
				-- #endif
				-- #if BEFORE CATA
				maps = { NETHERSTORM },
				sym = gather(
					22791,	-- Netherbloom
					22576,	-- Mote of Mana
					22794	-- Fel Lotus
				),
				-- #else
				maps = { NETHERSTORM },
				sym = gather(
					22791,	-- Netherbloom
					22576,	-- Mote of Mana
					22794,	-- Fel Lotus
					35229,	-- Nether Residue
					108349	-- Netherbloom Leaf
				),
				-- #endif
			}),
			o(185881, {	-- Netherdust Bush
				maps = { SHADOWMOON_VALLEY },
				sym = gather(
					32468,	-- Netherdust Pollen
					22576,	-- Mote of Mana
					22794,	-- Fel Lotus
					32506	-- Netherwing Egg
				),
			}),
			o(181280, {	-- Nightmare Vine
				description = "Although this can be found all over Shadowmoon Valley, the more efficient farm is the listed coordinates.",
				coords = {
					{ 63.9, 68.3, BLADES_EDGE_MOUNTAINS },	-- Death's Door
					{ 34.8, 40.4, BLADES_EDGE_MOUNTAINS },	-- Forge Camp: Wrath
					{ 29.2, 81.3, BLADES_EDGE_MOUNTAINS },	-- Forge Camp: Terror
					{ 62.7, 19.5, HELLFIRE_PENINSULA },	-- Throne of Kil'jaeden
				},
				-- #if BEFORE 6.0.0
				learnedAt = 365,
				-- #endif
				maps = SHADOWMOON_VALLEY,
				-- #if BEFORE CATA
				maps = { SHADOWMOON_VALLEY },
				sym = gather(
					22792,	-- Nightmare Vine
					22797,	-- Nightmare Seed
					22794,	-- Fel Lotus
					35229	-- Nether Residue
				),
				-- #else
				maps = {
					SHADOWMOON_VALLEY,
					BLADES_EDGE_MOUNTAINS,
					HELLFIRE_PENINSULA,
				},
				sym = gather(
					22792,	-- Nightmare Vine
					22794,	-- Fel Lotus
					108350,	-- Nightmare Vine Stem
					35229	-- Nether Residue
				),
				-- #endif
			}),
			o(181275, {	-- Ragveil
				-- #if BEFORE 6.0.0
				learnedAt = 325,
				-- #endif
				-- #if BEFORE CATA
				sym = gather(
					22787,	-- Ragveil
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					35229	-- Nether Residue
				),
				-- #else
				maps = { ZANGARMARSH },
				sym = gather(
					22787,	-- Ragveil
					24401,	-- Unidentified Plant Parts
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					108346	-- Ragveil Cap
				),
				-- #endif
			}),
			o(183043, {	-- Ragveil
				timeline = { REMOVED_4_0_3 },
				maps = { ZANGARMARSH },
				sym = gather(
					22787,	-- Ragveil
					24401,	-- Unidentified Plant Parts
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					35229	-- Nether Residue
				),
			}),
			o(181277, {	-- Terocone
				description = "Found near the base of trees.",
				coords = {
					{ 43.4, 55.8, SHADOWMOON_VALLEY },	-- Sketh'lon Base Camp
					{ 36.5, 32.5, SHADOWMOON_VALLEY },	-- Sketh'lon Wreckage
					{ 29.2, 81.3, BLADES_EDGE_MOUNTAINS },	-- Forge Camp: Terror
					{ 62.7, 19.5, HELLFIRE_PENINSULA },	-- Throne of Kil'jaeden
				},
				-- #if BEFORE 6.0.0
				learnedAt = 325,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					TEROKKAR_FOREST,
					SHADOWMOON_VALLEY,
				},
				sym = gather(
					22789,	-- Terocone
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					35229	-- Nether Residue
				),
				-- #else
				maps = {
					TEROKKAR_FOREST,
					SHADOWMOON_VALLEY,
				},
				sym = gather(
					22789,	-- Terocone
					22575,	-- Mote of Life
					22794,	-- Fel Lotus
					108347,	-- Terocone Leaf
					35229	-- Nether Residue
				),
				-- #endif
			}),
		}),
	}),
	expansion(EXPANSION.WRATH, {
		n(GATHERING_HEADER, {
			-- Nodes
			o(191019, {	-- Adder's Tongue
				-- #if BEFORE 6.0.0
				learnedAt = 400,
				-- #endif
				-- #if BEFORE CATA
				maps = { SHOLAZAR_BASIN },
				sym = gather(
					36903,	-- Adder's Tongue
					37704,	-- Crystallized Life
					36908	-- Frost Lotus
				),
				-- #else
				maps = {
					SHOLAZAR_BASIN,
					ULDUAR,
					GUNDRAK,
				},
				sym = gather(
					36903,	-- Adder's Tongue
					37704,	-- Crystallized Life
					36908,	-- Frost Lotus
					108353	-- Adder's Tongue Stem
				),
				-- #endif
			}),
			o(191303, {	-- Firethorn
				coord = { 70.6, 33.7, BOREAN_TUNDRA },	-- The Southern Geyser Fields
				-- #if BEFORE 6.0.0
				learnedAt = 360,
				-- #endif
				-- #if BEFORE CATA
				maps = { BOREAN_TUNDRA },
				sym = gather(
					39970,	-- Fire Leaf
					37704,	-- Crystallized Life
					36908	-- Frost Lotus
				),
				-- #else
				maps = { BOREAN_TUNDRA },
				sym = gather(
					39970,	-- Fire Leaf
					37704,	-- Crystallized Life
					36908,	-- Frost Lotus
					108359	-- Fire Leaf Bramble
				),
				-- #endif
			}),
			o(190176, {	-- Frost Lotus
				-- #if BEFORE CATA
				sym = gather(
					36908,	-- Frost Lotus
					37921,	-- Deadnettle
					37704	-- Crystallized Life
				),
				-- #else
				maps = { WINTERGRASP },
				sym = gather(
					36908,	-- Frost Lotus
					37921,	-- Deadnettle
					37704	-- Crystallized Life
				),
				-- #endif
			}),
			o(190173, {	-- Frozen Herb
				-- #if BEFORE CATA
				maps = { DRAGONBLIGHT },
				sym = gather(
					36901,	-- Goldclover
					36907,	-- Talandra's Rose
					36904	-- Tiger Lily
				),
				-- #else
				maps = {
					ZULDRAK,
					DRAGONBLIGHT,
					WINTERGRASP,
					HILLSBRAD_FOOTHILLS,
					THE_NEXUS,
				},
				sym = gather(
					36901,	-- Goldclover
					36907,	-- Talandra's Rose
					36904,	-- Tiger Lily
					2453,	-- Bruiseweed
					2450,	-- Briarthorn
					785	-- Mageroyal
				),
				-- #endif
			}),
			o(190174, {	-- Frozen Herb
				sym = gather(
					36901,	-- Goldclover
					36904,	-- Tiger Lily
					36907	-- Talandra's Rose
				),
			}),
			o(190175, {	-- Frozen Herb
				maps = {
					ZULDRAK,
					WINTERGRASP,
				},
				sym = gather(
					36901,	-- Goldclover
					36907,	-- Talandra's Rose
					36904	-- Tiger Lily
				),
			}),
			o(189973, {	-- Goldclover
				coords = {
					{ 48.8, 48.4, DRAGONBLIGHT },	-- Ruby Dragonshrine
					{ 63.5, 72.5, DRAGONBLIGHT },	-- Emerald Dragonshrine
				},
				description = "Found on grassy terrain.",
				-- #if BEFORE 6.0.0
				learnedAt = 350,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					HOWLING_FJORD,
					BOREAN_TUNDRA,
					SHOLAZAR_BASIN,
					GRIZZLY_HILLS,
				},
				sym = gather(
					36901,	-- Goldclover
					37921,	-- Deadnettle
					37704,	-- Crystallized Life
					36908	-- Frost Lotus
				),
				-- #else
				maps = {
					GRIZZLY_HILLS,
					HOWLING_FJORD,
					BOREAN_TUNDRA,
					SHOLAZAR_BASIN,
					AZJOL_NERUB,
					AHNKAHET_THE_OLD_KINGDOM,
					DRAGONBLIGHT,
					ULDUAR,
				},
				sym = gather(
					36901,	-- Goldclover
					37921,	-- Deadnettle
					37704,	-- Crystallized Life
					36908,	-- Frost Lotus
					108352	-- Goldclover Leaf
				),
				-- #endif
			}),
			o(190172, {	-- Icethorn
				-- #if BEFORE 6.0.0
				learnedAt = 435,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					THE_STORM_PEAKS,
					ICECROWN,
				},
				sym = gather(
					36906,	-- Icethorn
					37704,	-- Crystallized Life
					36908	-- Frost Lotus
				),
				-- #else
				maps = {
					THE_STORM_PEAKS,
					ICECROWN,
					WINTERGRASP,
				},
				sym = gather(
					36906,	-- Icethorn
					37704,	-- Crystallized Life
					36908,	-- Frost Lotus
					108356	-- Icethorn Bramble
				),
				-- #endif
			}),
			o(190171, {	-- Lichbloom
				-- #if BEFORE 6.0.0
				learnedAt = 425,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					THE_STORM_PEAKS,
					ICECROWN,
				},
				sym = gather(
					36905,	-- Lichbloom
					37704,	-- Crystallized Life
					36908	-- Frost Lotus
				),
				-- #else
				maps = {
					THE_STORM_PEAKS,
					ICECROWN,
					WINTERGRASP,
					ULDUAR,
				},
				sym = gather(
					36905,	-- Lichbloom
					37704,	-- Crystallized Life
					36908,	-- Frost Lotus
					108355	-- Lichbloom Stalk
				),
				-- #endif
			}),
			o(190170, {	-- Talandra's Rose
				description = "Found around the lower tiers of Zul'Drak.",
				coord = { 33.2, 66.7, ZULDRAK },	-- Lower Zul'Drak
				-- #if BEFORE 6.0.0
				learnedAt = 385,
				-- #endif
				-- #if BEFORE CATA
				maps = { ZULDRAK },
				sym = gather(
					36907,	-- Talandra's Rose
					37921,	-- Deadnettle
					37704,	-- Crystallized Life
					36908	-- Frost Lotus
				),
				-- #else
				maps = {
					ZULDRAK,
					ULDUAR,
					DRAKTHARON_KEEP,
					GUNDRAK,
					AHNKAHET_THE_OLD_KINGDOM,
				},
				sym = gather(
					36907,	-- Talandra's Rose
					37921,	-- Deadnettle
					37704,	-- Crystallized Life
					36908,	-- Frost Lotus
					108357	-- Talandra's Rose Petal
				),
				-- #endif
			}),
			o(190169, {	-- Tiger Lily
				description = "Found around inland waters and waterways.",
				coord = { 51.6, 45.0, BOREAN_TUNDRA },	-- Lake Kum'uya
				-- #if BEFORE 6.0.0
				learnedAt = 375,
				-- #endif
				-- #if BEFORE CATA
				maps = {
					SHOLAZAR_BASIN,
					HOWLING_FJORD,
					GRIZZLY_HILLS,
					BOREAN_TUNDRA,
				},
				sym = gather(
					36904,	-- Tiger Lily
					37921,	-- Deadnettle
					37704,	-- Crystallized Life
					36908	-- Frost Lotus
				),
				-- #else
				maps = {
					SHOLAZAR_BASIN,
					GRIZZLY_HILLS,
					HOWLING_FJORD,
					BOREAN_TUNDRA,
					AZJOL_NERUB,
					AHNKAHET_THE_OLD_KINGDOM,
				},
				sym = gather(
					36904,	-- Tiger Lily
					37921,	-- Deadnettle
					37704,	-- Crystallized Life
					36908,	-- Frost Lotus
					108354	-- Tiger Lily Petal
				),
				-- #endif
			}),
		}),
	}),
	expansion(EXPANSION.CATA, {
		n(GATHERING_HEADER, {
			o(202749, {	-- Azshara's Veil
				description = "Can be found near and in waters.",
				-- #if BEFORE 6.0.0
				learnedAt = 425,
				-- #endif
				maps = {
					TOL_BARAD_PENINSULA,
					MOUNT_HYJAL,
				},
				sym = gather(
					52985,	-- Azshara's Veil
					52329,	-- Volatile Life
					63122	-- Lifegiving Seed
				),
			}),
			o(202747, {	-- Cinderbloom
				description = "Mount Hyjal is the better place to look for these.",
				-- #if BEFORE 6.0.0
				learnedAt = 425,
				-- #endif
				maps = {
					DEEPHOLM,
					TWILIGHT_HIGHLANDS,
					MOUNT_HYJAL,
					ULDUM,
					TOL_BARAD_PENINSULA,
					TOL_BARAD,
					DUN_MOROGH,
				},
				sym = gather(
					52983,	-- Cinderbloom
					52329,	-- Volatile Life
					63122	-- Lifegiving Seed
				),
			}),
			o(202750, {	-- Heartblossom
				-- #if BEFORE 6.0.0
				learnedAt = 475,
				-- #endif
				maps = { DEEPHOLM },
				sym = gather(
					52986,	-- Heartblossom
					52329,	-- Volatile Life
					63122	-- Lifegiving Seed
				),
			}),
			o(202748, {	-- Stormvine
				coords = {
					{ 22.7, 65.4, VASHJIR_ABYSSAL_DEPTHS },	-- Abandoned Reef
					{ 41.0, 36.2, VASHJIR_ABYSSAL_DEPTHS },	-- The Scalding Chasm
					{ 50.4, 35.4, VASHJIR_SHIMMERING_EXPANSE },	-- Silver Tide Trench, beneath
					{ 38.3, 64.1, VASHJIR_SHIMMERING_EXPANSE },	-- Quel'Dormir Gardens
				},
				description = "Can be found near the base of vegetation and structures.",
				-- #if BEFORE 6.0.0
				learnedAt = 425,
				-- #endif
				maps = { MOUNT_HYJAL },
				sym = gather(
					52984,	-- Stormvine
					52329,	-- Volatile Life
					63122	-- Lifegiving Seed
				),
			}),
			o(202751, {	-- Twilight Jasmine
				-- #if BEFORE 6.0.0
				learnedAt = 525,
				-- #endif
				maps = { TWILIGHT_HIGHLANDS },
				sym = gather(
					52987,	-- Twilight Jasmine
					52329,	-- Volatile Life
					63122	-- Lifegiving Seed
				),
			}),
			o(202752, {	-- Whiptail
				coords = {
					{ 39.8, 49.2, TOL_BARAD },	-- Croc swamp
					{ 56.2, 22.6, ULDUM },	-- Vir'naal Oasis, northeast of Ramkahen
					{ 49.7, 32.2, ULDUM },	-- Vir'naal Oasis, west of Ramkahen
					{ 56.6, 48.9, ULDUM },	-- Vir'naal River
					{ 62.0, 77.9, ULDUM },	-- Vir'naal River Delta
				},
				-- #if BEFORE 6.0.0
				learnedAt = 500,
				-- #endif
				maps = {
					ULDUM,
					TOL_BARAD,
					DUN_MOROGH,
				},
				sym = gather(
					52988,	-- Whiptail
					52329,	-- Volatile Life
					63122	-- Lifegiving Seed
				),
			}),
		}),
	}),
	expansion(EXPANSION.MOP, {
		n(GATHERING_HEADER, {
			o(209355, {	-- Fool's Cap
				maps = {
					MAP.DREAD_WASTES,
					MAP.TOWNLONG_STEPPES,
					MAP.TIMELESS_ISLE,
					MAP.THE_JADE_FOREST,
					MAP.SCARLET_MONASTERY,
				},
				sym = gather(
					79011,	-- Fool's Cap
					97623,	-- Fool's Cap Spores
					72238	-- Golden Lotus
				),
			}),
			o(221547, {	-- Fool's Cap
				maps = { MAP.TIMELESS_ISLE },
				sym = gather(
					79011,	-- Fool's Cap
					97623,	-- Fool's Cap Spores
					72238	-- Golden Lotus
				),
			}),
			o(209354, {	-- Golden Lotus
				maps = {
					MAP.THE_JADE_FOREST,
					MAP.VALLEY_OF_THE_FOUR_WINDS,
					MAP.KUN_LAI_SUMMIT,
					MAP.DREAD_WASTES,
					MAP.TOWNLONG_STEPPES,
					MAP.NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS,
					MAP.VALE_OF_ETERNAL_BLOSSOMS,
					MAP.KRASARANG_WILDS,
					MAP.TIMELESS_ISLE,
					MAP.THE_VEILED_STAIR,
					MAP.SIEGE_OF_NIUZAO_TEMPLE,
					MAP.SHADOPAN_MONASTERY,
					MAP.TEMPLE_OF_THE_JADE_SERPENT,
				},
				sym = gather(72238),	-- Golden Lotus
			}),
			o(221545, {	-- Golden Lotus
				maps = { MAP.TIMELESS_ISLE },
				sym = gather(72238),	-- Golden Lotus
			}),
			o(209349, {	-- Green Tea Leaf
				maps = {
					MAP.THE_JADE_FOREST,
					MAP.VALLEY_OF_THE_FOUR_WINDS,
					MAP.KRASARANG_WILDS,
					MAP.TOWNLONG_STEPPES,
					MAP.KUN_LAI_SUMMIT,
					MAP.DREAD_WASTES,
					MAP.VALE_OF_ETERNAL_BLOSSOMS,
					MAP.TEMPLE_OF_THE_JADE_SERPENT,
					MAP.TIMELESS_ISLE,
					MAP.SIEGE_OF_NIUZAO_TEMPLE,
					MAP.SCARLET_MONASTERY,
					MAP.SCARLET_HALLS_TRAINING_GROUNDS,
					MAP.NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS,
				},
				sym = gather(
					72234,	-- Green Tea Leaf
					97619,	-- Torn Green Tea Leaf
					72238	-- Golden Lotus
				),
			}),
			o(221542, {	-- Green Tea Leaf
				maps = { MAP.TIMELESS_ISLE },
				sym = gather(
					72234,	-- Green Tea Leaf
					97619,	-- Torn Green Tea Leaf
					72238	-- Golden Lotus
				),
			}),
			o(209353, {	-- Rain Poppy
				maps = {
					MAP.THE_JADE_FOREST,
					MAP.VALE_OF_ETERNAL_BLOSSOMS,
					MAP.TIMELESS_ISLE,
					MAP.NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS,
				},
				sym = gather(
					72237,	-- Rain Poppy
					97620,	-- Rain Poppy Petal
					72238	-- Golden Lotus
				),
			}),
			o(221543, {	-- Rain Poppy
				maps = { MAP.TIMELESS_ISLE },
				sym = gather(
					72237,	-- Rain Poppy
					97620,	-- Rain Poppy Petal
					72238	-- Golden Lotus
				),
			}),
			o(214510, {	-- Sha-Touched Herb
				maps = {
					MAP.DREAD_WASTES,
					MAP.KUN_LAI_SUMMIT,
					MAP.VALLEY_OF_THE_FOUR_WINDS,
					MAP.THE_JADE_FOREST,
					MAP.TOWNLONG_STEPPES,
				},
				sym = gather(
					89639,	-- Desecrated Herb
					72234,	-- Green Tea Leaf
					79010,	-- Snow Lily
					79011,	-- Fool's Cap
					97624,	-- Desecrated Herb Pod
					72238,	-- Golden Lotus
					97622,	-- Snow Lily Petal
					97623,	-- Fool's Cap Spores
					97619	-- Torn Green Tea Leaf
				),
			}),
			o(209350, {	-- Silkweed
				maps = {
					MAP.VALLEY_OF_THE_FOUR_WINDS,
					MAP.KRASARANG_WILDS,
					MAP.THE_VEILED_STAIR,
					MAP.THE_JADE_FOREST,
					MAP.TIMELESS_ISLE,
				},
				sym = gather(
					72235,	-- Silkweed
					97621,	-- Silkweed Stem
					72238	-- Golden Lotus
				),
			}),
			o(221544, {	-- Silkweed
				maps = { MAP.TIMELESS_ISLE },
				sym = gather(
					72235,	-- Silkweed
					97621,	-- Silkweed Stem
					72238	-- Golden Lotus
				),
			}),
			o(209351, {	-- Snow Lily
				maps = {
					MAP.KUN_LAI_SUMMIT,
					MAP.SHADOPAN_MONASTERY,
					MAP.TOWNLONG_STEPPES,
				},
				sym = gather(
					79010,	-- Snow Lily
					97622,	-- Snow Lily Petal
					72238	-- Golden Lotus
				),
			}),
		}),
	}),
	expansion(EXPANSION.WOD, {
		n(GATHERING_HEADER, {
			o(228572, {	-- Fireweed
				maps = {
					MAP.SPIRES_OF_ARAK,
					MAP.FROSTFIRE_RIDGE,
					MAP.FROSTWALL,
				},
				sym = gather(
					109125,	-- Fireweed
					116053,	-- Draenic Seeds
					109625	-- Broken Fireweed Stem
				),
			}),
			o(235387, {	-- Fireweed
				maps = {
					MAP.LUNARFALL,
					MAP.FROSTWALL,
				},
				sym = gather(
					109125,	-- Fireweed
					116053	-- Draenic Seeds
				),
			}),
			o(237396, {	-- Fireweed
				sym = gather(
					116053,	-- Draenic Seeds
					109125,	-- Fireweed
					109625	-- Broken Fireweed Stem
				),
			}),
			o(228571, {	-- Frostweed
				maps = {
					MAP.DRAENOR_SHADOWMOON_VALLEY,
					MAP.SPIRES_OF_ARAK,
					MAP.LUNARFALL,
					MAP.TALADOR,
				},
				sym = gather(
					109124,	-- Frostweed
					116053,	-- Draenic Seeds
					109624	-- Broken Frostweed Stem
				),
			}),
			o(233117, {	-- Frostweed
				maps = {
					MAP.FROSTFIRE_RIDGE,
					MAP.FROSTWALL,
				},
				sym = gather(
					109124,	-- Frostweed
					116053,	-- Draenic Seeds
					109624	-- Broken Frostweed Stem
				),
			}),
			o(235376, {	-- Frostweed
				maps = {
					MAP.LUNARFALL,
					MAP.FROSTWALL,
				},
				sym = gather(
					109124,	-- Frostweed
					116053	-- Draenic Seeds
				),
			}),
			o(237398, {	-- Frostweed
				sym = gather(
					116053,	-- Draenic Seeds
					109124,	-- Frostweed
					109624	-- Broken Frostweed Stem
				),
			}),
			o(228573, {	-- Gorgrond Flytrap
				maps = {
					MAP.SPIRES_OF_ARAK,
					MAP.GORGROND,
				},
				sym = gather(
					109126,	-- Gorgrond Flytrap
					116053,	-- Draenic Seeds
					109626	-- Gorgrond Flytrap Ichor
				),
			}),
			o(235388, {	-- Gorgrond Flytrap
				maps = {
					MAP.LUNARFALL,
					MAP.FROSTWALL,
				},
				sym = gather(
					109126,	-- Gorgrond Flytrap
					116053	-- Draenic Seeds
				),
			}),
			o(237402, {	-- Gorgrond Flytrap
				sym = gather(
					116053,	-- Draenic Seeds
					109126,	-- Gorgrond Flytrap
					109626	-- Gorgrond Flytrap Ichor
				),
			}),
			o(228575, {	-- Nagrand Arrowbloom
				maps = {
					MAP.DRAENOR_NAGRAND,
					MAP.SPIRES_OF_ARAK,
					MAP.TALADOR,
				},
				sym = gather(
					116053,	-- Draenic Seeds
					109128,	-- Nagrand Arrowbloom
					109628	-- Nagrand Arrowbloom Petal
				),
			}),
			o(235390, {	-- Nagrand Arrowbloom
				maps = {
					MAP.LUNARFALL,
					MAP.FROSTWALL,
				},
				sym = gather(
					109128,	-- Nagrand Arrowbloom
					116053	-- Draenic Seeds
				),
			}),
			o(237406, {	-- Nagrand Arrowbloom
				sym = gather(
					116053,	-- Draenic Seeds
					109128,	-- Nagrand Arrowbloom
					109628	-- Nagrand Arrowbloom Petal
				),
			}),
			o(228574, {	-- Starflower
				maps = {
					MAP.DRAENOR_SHADOWMOON_VALLEY,
					MAP.SPIRES_OF_ARAK,
					MAP.LUNARFALL,
				},
				sym = gather(
					109127,	-- Starflower
					116053,	-- Draenic Seeds
					109627	-- Starflower Petal
				),
			}),
			o(235389, {	-- Starflower
				maps = {
					MAP.LUNARFALL,
					MAP.FROSTWALL,
				},
				sym = gather(
					109127,	-- Starflower
					116053	-- Draenic Seeds
				),
			}),
			o(237404, {	-- Starflower
				sym = gather(
					116053,	-- Draenic Seeds
					109127,	-- Starflower
					109627	-- Starflower Petal
				),
			}),
			o(228576, {	-- Talador Orchid
				maps = {
					MAP.TALADOR,
					MAP.SPIRES_OF_ARAK,
				},
				sym = gather(116053),	-- Draenic Seeds
			}),
			o(235391, {	-- Talador Orchid
				maps = {
					MAP.LUNARFALL,
					MAP.FROSTWALL,
				},
				sym = gather(116053),	-- Draenic Seeds
			}),
			o(237400, {	-- Talador Orchid
				maps = { MAP.SPIRES_OF_ARAK },
				sym = gather(116053),	-- Draenic Seeds
			}),
			o(243334, {	-- Withered Herb
				maps = { MAP.TANAAN_JUNGLE },
				sym = gather(
					116053,	-- Draenic Seeds
					109124,	-- Frostweed
					109128,	-- Nagrand Arrowbloom
					109127,	-- Starflower
					109125,	-- Fireweed
					109126,	-- Gorgrond Flytrap
					109625,	-- Broken Fireweed Stem
					109624,	-- Broken Frostweed Stem
					109626,	-- Gorgrond Flytrap Ichor
					109627,	-- Starflower Petal
					109628	-- Nagrand Arrowbloom Petal
				),
			}),
		}),
	}),
	expansion(EXPANSION.LEGION, {
		n(ACHIEVEMENTS, {
			ach(18837, {	-- Broken Isles Herbalism Techniques
				timeline = { ADDED_10_1_7 },
				groups = {
					crit(61501, {	-- Aethril
						sourceQuests = { 40017 },	-- A Slip of the Hand
					}),
					crit(61507, {	-- Astral Glory
						sourceQuests = { 48029 },	-- The Heart of It
					}),
					crit(61502, {	-- Dreamleaf
						sourceQuests = { 40023 },	-- The Last Straw
					}),
					crit(61506, {	-- Felwort
						sourceQuests = { 40042 },	-- The Emerald Nightmare: Felwort Mastery
					}),
					crit(61504, {	-- Fjarnskaggl
						sourceQuests = { 40033 },	-- Fjarnskaggl
					}),
					crit(61503, {	-- Foxflower
						sourceQuests = { 40028 },	-- The Pied Picker
					}),
					crit(61505, {	-- Starlight Rose
						sourceQuests = { 40039 },	-- Tharillon's Fall
					}),
				},
			}),
		}),
		n(GATHERING_HEADER, {
			o(244774, {	-- Aethril
				maps = {
					MAP.AZSUNA,
					MAP.BROKEN_SHORE,
					MAP.HIGHMOUNTAIN,
					MAP.STORMHEIM,
					MAP.VALSHARAH,
					MAP.SURAMAR,
				},
				sym = gather(
					124101,	-- Aethril
					129117,	-- Aethril Sample
					129284,	-- Aethril Seed
					129135	-- Ragged Strips of Silk
				),
			}),
			o(272782, {	-- Astral Glory
				maps = { MAP.EREDATH },
				timeline = { ADDED_7_3_0 },
				sym = gather(
					151565,	-- Astral Glory
					151856,	-- Withered Astral Glory
					153045,	-- Fel Lasher (PET!)
					151858,	-- Astral Glory Root Cluster
					151857	-- Adolescent Astral Glory
				),
			}),
			o(244775, {	-- Dreamleaf
				maps = {
					MAP.VALSHARAH,
					MAP.HIGHMOUNTAIN,
					MAP.STORMHEIM,
					MAP.AZSUNA,
					MAP.SURAMAR,
				},
				sym = gather(
					124102,	-- Dreamleaf
					129118,	-- Dreamleaf Sample
					129285	-- Dreamleaf Seed
				),
			}),
			o(244776, {	-- Dreamleaf
				maps = { MAP.VALSHARAH },
				sym = gather(
					124102,	-- Dreamleaf
					129118,	-- Dreamleaf Sample
					129136,	-- Blight-Twisted Herb
					129285	-- Dreamleaf Seed
				),
			}),
			o(269278, {	-- Fel-Encrusted Herb
				maps = { MAP.BROKEN_SHORE },
				sym = gather(
					124101,	-- Aethril
					124103,	-- Foxflower
					124102,	-- Dreamleaf
					124104	-- Fjarnskaggl
				),
			}),
			o(273052, {	-- Fel-Encrusted Herb
				maps = {
					MAP.KROKUUN,
					MAP.ANTORAN_WASTES,
				},
				timeline = { ADDED_7_3_0 },
				sym = gather(
					151565,	-- Astral Glory
					151856,	-- Withered Astral Glory
					151857,	-- Adolescent Astral Glory
					153045,	-- Fel Lasher (PET!)
					151858	-- Astral Glory Root Cluster
				),
			}),
			o(269887, {	-- Fel-Encrusted Herb Cluster
				maps = { MAP.BROKEN_SHORE },
				sym = gather(
					124102,	-- Dreamleaf
					124104,	-- Fjarnskaggl
					124101,	-- Aethril
					124103,	-- Foxflower
					129138,	-- Ram's-Horn Trowel
					129137	-- Nibbled Foxflower Stem
				),
			}),
			o(273053, {	-- Fel-Encrusted Herb Cluster
				maps = {
					MAP.KROKUUN,
					MAP.ANTORAN_WASTES,
				},
				timeline = { ADDED_7_3_0 },
				sym = gather(
					151565,	-- Astral Glory
					151856,	-- Withered Astral Glory
					151857,	-- Adolescent Astral Glory
					153045	-- Fel Lasher (PET!)
				),
			}),
			o(244786, {	-- Felwort
				maps = { MAP.HIGHMOUNTAIN },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(247999, {	-- Felwort
				maps = { MAP.HIGHMOUNTAIN },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248000, {	-- Felwort
				maps = { MAP.HIGHMOUNTAIN },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248001, {	-- Felwort
				maps = { MAP.AZSUNA },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248002, {	-- Felwort
				maps = { MAP.AZSUNA },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248003, {	-- Felwort
				maps = { MAP.AZSUNA },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248004, {	-- Felwort
				maps = { MAP.VALSHARAH },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248005, {	-- Felwort
				maps = { MAP.VALSHARAH },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248006, {	-- Felwort
				maps = { MAP.VALSHARAH },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248007, {	-- Felwort
				maps = { MAP.STORMHEIM },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248008, {	-- Felwort
				maps = { MAP.STORMHEIM },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248009, {	-- Felwort
				maps = { MAP.STORMHEIM },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248010, {	-- Felwort
				maps = { MAP.SURAMAR },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248011, {	-- Felwort
				maps = { MAP.SURAMAR },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(248012, {	-- Felwort
				maps = { MAP.SURAMAR },
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(252404, {	-- Felwort
				maps = {
					MAP.AZSUNA,
					MAP.HIGHMOUNTAIN,
					MAP.STORMHEIM,
					MAP.SURAMAR,
					MAP.VALSHARAH,
				},
				sym = gather(
					124106,	-- Felwort
					129289,	-- Felwort Seed
					129122	-- Felwort Sample
				),
			}),
			o(244777, {	-- Fjarnskaggl
				maps = {
					MAP.STORMHEIM,
					MAP.HIGHMOUNTAIN,
					MAP.AZSUNA,
					MAP.SURAMAR,
					MAP.VALSHARAH,
				},
				sym = gather(
					124104,	-- Fjarnskaggl
					129120,	-- Fjarnskaggl Sample
					129287,	-- Fjarnskaggl Seed
					129138	-- Ram's-Horn Trowel
				),
			}),
			o(241641, {	-- Foxflower
				maps = {
					MAP.HIGHMOUNTAIN,
					MAP.VALSHARAH,
					MAP.AZSUNA,
					MAP.STORMHEIM,
					MAP.SURAMAR,
				},
				sym = gather(
					124103,	-- Foxflower
					129137,	-- Nibbled Foxflower Stem
					129286	-- Foxflower Seed
				),
			}),
			o(244778, {	-- Starlight Rose
				maps = {
					MAP.SURAMAR,
					MAP.BROKEN_SHORE,
					MAP.HIGHMOUNTAIN,
					MAP.STORMHEIM,
					MAP.AZSUNA,
					MAP.VALSHARAH,
				},
				sym = gather(
					124105,	-- Starlight Rose
					129158,	-- Starlight Rosedust
					129121,	-- Starlight Rosedust
					129288,	-- Starlight Rose Seed
					129140	-- Jeweled Spade Handle
				),
			}),
		}),
		header(HEADERS.Spell, 193294, {	-- Aethril [Rank 3]
			provider = { "o", 244774 },	-- Aethril
			maps = { AZSUNA },
			groups = {
				q(40013, {	-- Aethril Sample
					provider = { "i", 129117 },	-- Aethril Sample
				}),
				q(40014, {	-- Spayed by the Spade
					sourceQuests = { 40013 },	-- Aethril Sample
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193292),	-- Aethril [Rank 1]
						i(129128),	-- Pristine Pistil (QI!)
						i(129131),	-- Stainless Stamen (QI!)
					},
				}),
				q(40015, {	-- Ragged Strips of Silk
					sourceQuests = { 40014 },	-- Spayed by the Spade
					provider = { "i", 129135 },	-- Ragged Strips of Silk
				}),
				q(40016, {	-- Desperation Breeds Ingenuity
					sourceQuests = { 40015 },	-- Ragged Strips of Silk
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193293),	-- Aethril [Rank 2]
						i(129153),	-- Chewed Aethril Stem
					},
				}),
				q(40017, {	-- A Slip of the Hand
					description = "Farm around 1000-4000 Aethrils to make this quest spawn.",
					sourceQuests = { 40016 },	-- Desperation Breeds Ingenuity
					groups = {
						r(193294),	-- Aethril [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 247814, {	-- Astral Glory [Rank 3]
			providers = {
				{ "o", 272782 },	-- Astral Glory
				{ "o", 273052 },	-- Fel-Encrusted Herb
				{ "o", 273053 },	-- Fel-Encrusted Herb Cluster
			},
			timeline = { ADDED_7_3_0 },
			maps = {
				ANTORAN_WASTES,
				KROKUUN,
				EREDATH,
			},
			groups = {
				q(48027, {	-- The Glory of Argus
					provider = { "i", 151856 },	-- Withered Astral Glory
					groups = {
						r(247812),	-- Astral Glory [Rank 1]
					},
				}),
				q(48028, {	-- Youthful Resistance
					sourceQuests = { 48027 },	-- The Glory of Argus
					provider = { "i", 151857 },	-- Adolescent Astral Glory
					groups = {
						r(247813),	-- Astral Glory [Rank 2]
					},
				}),
				q(48029, {	-- The Heart of It
					sourceQuests = { 48028 },	-- Youthful Resistance
					provider = { "i", 151858 },	-- Astral Glory Root Cluster
					groups = {
						r(247814),	-- Astral Glory [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 193297, {	-- Dreamleaf [Rank 3]
			providers = {
				{ "o", 244776 },	-- Dreamleaf
				{ "o", 244775 },	-- Dreamleaf
			},
			maps = { VALSHARAH },
			groups = {
				q(40018, {	-- Dreamleaf Sample
					provider = { "i", 129118 },	-- Dreamleaf Sample
				}),
				q(40019, {	-- An Empathetic Herb
					sourceQuests = { 40018 },	-- Dreamleaf Sample
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193295),	-- Dreamleaf [Rank 1]
						i(129151),	-- Blight-Infested Dreamleaf (QI!)
						i(129150),	-- Healthy Dreamleaf
					},
				}),
				q(40020, {	-- Twisted to Death
					sourceQuests = { 40019 },	-- An Empathetic Herb
					provider = { "i", 129136 },	-- Blight-Twisted Herb
				}),
				q(40021, {	-- One Dead Plant is One Too Many
					sourceQuests = { 40020 },	-- Twisted to Death
					provider = { "n", 98135 },	-- Wildcrafter Osme <Herbalism Trainer>
					groups = {
						r(193296),	-- Dreamleaf [Rank 2]
					},
				}),
				q(40022, {	-- Choked by Nightmare
					sourceQuests = { 40021 },	-- One Dead Plant is One Too Many
					provider = { "i", 129141 },	-- Blight-Choked Herb
				}),
				q(40023, {	-- The Last Straw
					description = "Farm around 1000-4000 Dreamleaves to make this quest spawn.",
					sourceQuests = { 40022 },	-- Choked by Nightmare
					provider = { "n", 98135 },	-- Wildcrafter Osme <Herbalism Trainer>
					coord = { 54.0, 73.9, VALSHARAH },
					groups = {
						r(193297),	-- Dreamleaf [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 193309, {	-- Felwort [Rank 3]
			providers = {
				{ "o", 244786 },	-- Felwort
				{ "o", 252404 },	-- Felwort
				{ "o", 247999 },	-- Felwort
				{ "o", 248001 },	-- Felwort
				{ "o", 248004 },	-- Felwort
				{ "o", 248010 },	-- Felwort
				{ "o", 248002 },	-- Felwort
				{ "o", 248011 },	-- Felwort
				{ "o", 248009 },	-- Felwort
				{ "o", 248012 },	-- Felwort
				{ "o", 248007 },	-- Felwort
				{ "o", 248005 },	-- Felwort
				{ "o", 248006 },	-- Felwort
				{ "o", 248003 },	-- Felwort
				{ "o", 248000 },	-- Felwort
				{ "o", 248008 },	-- Felwort
			},
			maps = {
				AZSUNA,
				HIGHMOUNTAIN,
				STORMHEIM,
				SURAMAR,
				VALSHARAH,
			},
			groups = {
				q(40040, {	-- Felwort Sample
					provider = { "i", 129122 },	-- Felwort Sample
					groups = {
						r(193307),	-- Felwort [Rank 1]
					},
				}),
				q(40041, {	-- Felwort Analysis
					description = "Available after obtaining All other herbs at Rank 1.",
					sourceQuests = {
						40040,	-- Felwort Sample
						40014,	-- Spayed by the Spade (Aethril)
						40019,	-- An Empathetic Herb (Dreamleaf)
						40029,	-- Fjarnskaggl Sample (Fjarnskaggl)
						40024,	-- Foxflower Sample (Foxflower)
						40035,	-- The Gentlest Touch (Starlight Rose)
					},
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193308),	-- Felwort [Rank 2]
						i(129213),	-- Dani Earthtouch's Analysis (QI!)
						i(129214),	-- Lohor's Analysis (QI!)
						i(129212),	-- Ryno Bloomfield's Analysis (QI!)
					},
				}),
				q(40042, {	-- The Emerald Nightmare: Felwort Mastery
					description = "Available after obtaining All other herbs at Rank 2.",
					sourceQuests = {
						40041,	-- Felwort Analysis
						40016,	-- Desperation Breeds Ingenuity (Aethril)
						40021,	-- One Dead Plant is One Too Many (Dreamleaf)
						40031,	-- Vrykul Herblore (Fjarnskaggl)
						40026,	-- Chase the Culprit (Foxflower)
						40037,	-- The Spade's Blade (Starlight Rose)
					},
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					maps = { 777, 778, 779, 780, 781, 782, 783, 784, 785, 786, 787, 788, 789, },	-- The Emerald Nightmare
					groups = {
						r(193309),	-- Felwort [Rank 3]
						i(136413),	-- Seed of Corruption (QI!)
					},
				}),
			},
		}),
		header(HEADERS.Spell, 193303, {	-- Fjarnskaggl [Rank 3]
			provider = { "o", 244777 },	-- Fjarnskaggl
			maps = { STORMHEIM },
			groups = {
				q(40029, {	-- Fjarnskaggl Sample
					provider = { "i", 129120 },	-- Fjarnskaggl Sample
					cost = {{ "i", 124104, 20 }},	-- 20x Fjarnskaggl
					groups = {
						r(193301),	-- Fjarnskaggl [Rank 1]
					},
				}),
				q(40030, {	-- Ram's-Horn Trowel
					sourceQuests = { 40029 },	-- Fjarnskaggl Sample
					provider = { "i", 129138 },	-- Ram's-Horn Trowel
				}),
				q(40031, {	-- Vrykul Herblore
					sourceQuests = { 40030 },	-- Ram's-Horn Trowel
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193302),	-- Fjarnskaggl [Rank 2]
						i(129202),	-- Herblore of the Ancients (QI!)
						i(129200),	-- The Fjarnskaggl Fjormula (QI!)
						i(129201),	-- The Tangled Beard (QI!)
					},
				}),
				q(40032, {	-- The Missing Page
					description = "Farm around 1000-4000 Fjarnskaggls to make this quest spawn.",
					sourceQuests = { 40031 },	-- Vrykul Herblore
					provider = { "i", 129142 },	-- Runed Journal Page
				}),
				q(40033, {	-- Fjarnskaggl
					sourceQuests = { 40032 },	-- The Missing Page
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					cost = {{ "i", 124104, 20 }},	-- 20x Fjarnskaggl
					groups = {
						r(193303),	-- Fjarnskaggl [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 193300, {	-- Foxflower [Rank 3]
			provider = { "o", 241641 },	-- Foxflower
			maps = { HIGHMOUNTAIN },
			groups = {
				q(40024, {	-- Foxflower Sample
					provider = { "i", 129119 },	-- Foxflower Sample
					cost = {{ "i", 124103, 20 }},	-- 20x Foxflower
					groups = {
						r(193298),	-- Foxflower [Rank 1]
					},
				}),
				q(40025, {	-- Teeny Bite Marks
					sourceQuests = { 40024 },	-- Foxflower Sample
					provider = { "i", 129137 },	-- Nibbled Foxflower Stem
				}),
				q(40026, {	-- Chase the Culprit
					sourceQuests = { 40025 },	-- Teeny Bite Marks
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193299),	-- Foxflower [Rank 2]
						i(129220),	-- Chewed Foxflower Bit (QI!)
					},
				}),
				q(40028, {	-- The Pied Picker
					description = "Farm around 1000-4000 Foxflowers to make this quest spawn.",
					sourceQuests = { 40026 },	-- Chase the Culprit
					provider = { "i", 129278 },	-- Foxflower Scent Gland
					groups = {
						r(193300),	-- Foxflower [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 193306, {	-- Starlight Rose [Rank 3]
			provider = { "o", 244778 },	-- Starlight Rose
			maps = { SURAMAR },
			groups = {
				q(40034, {	-- Starlight Rosedust
					provider = { "i", 129121 },	-- Starlight Rosedust
				}),
				q(40035, {	-- The Gentlest Touch
					sourceQuests = { 40034 },	-- Starlight Rosedust
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193304),	-- Starlight Rose [Rank 1]
					},
				}),
				q(40036, {	-- Jeweled Spade Handle
					sourceQuests = { 40035 },	-- The Gentlest Touch
					provider = { "i", 129140 },	-- Jeweled Spade Handle
				}),
				q(40037, {	-- The Spade's Blade
					sourceQuests = { 40036 },	-- Jeweled Spade Handle
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					groups = {
						r(193305),	-- Starlight Rose [Rank 2]
						i(129155),	-- Broken Herbalist's Blade (QI!)
					},
				}),
				q(40038, {	-- Insane Ramblings
					description = "Farm around 1000-4000 Starlight Roses to make this quest spawn.",
					sourceQuests = { 40037 },	-- The Spade's Blade
					provider = { "i", 129143 },	-- Scribbled Ramblings
				}),
				q(40039, {	-- Tharillon's Fall
					sourceQuests = { 40038 },	-- Insane Ramblings
					provider = { "n", 92464 },	-- Kuhuine Tenderstride <Herbalism Trainer>
					coord = { 42.9, 33.8, LEGION_DALARAN },
					cost = {{ "i", 129158, 20 }},	-- 20x Starlight Rosedust
					groups = {
						r(193306),	-- Starlight Rose [Rank 3]
						i(129209),	-- Tharillon's Notebook (QI!)
					},
				}),
			},
		}),
	}),
	expansion(EXPANSION.BFA, {
		n(ACHIEVEMENTS, {
			ach(18838, {	-- Fourth War Herbalism Techniques
				timeline = { ADDED_10_1_7 },
				groups = {
					crit(61510, {	-- Akunda's Bite
						sourceQuests = { 51404 },	-- What Happens Next
					}),
					crit(61514, {	-- Anchor Weed
						sourceQuests = {
							51361,	-- More Anchor Pods [A]
							51481,	-- More Anchor Pods [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61508, {	-- Riverbud
						sourceQuests = {
							48754,	-- Breaking the Food Chain [A]
							51243,	-- Breaking the Food Chain [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61513, {	-- Sea Stalk
						sourceQuests = {
							48769,	-- Gathering Mementos [A]
							51503,	-- Gathering Mementos [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61512, {	-- Siren's Pollen
						sourceQuests = {
							48755,	-- Pollen Punching [A]
							51452,	-- Pollen Punching [H]
						},
					}),
					crit(61509, {	-- Star Moss
						sourceQuests = {
							48757,	-- Ghost Busting [A]
							51478,	-- Ghost Busting [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61511, {	-- Winter's Kiss
						sourceQuests = { 48763 },	-- The Frigid Boon
					}),
					crit(61515, {	-- Zin'anthid
						sourceQuests = {
							56098,	-- Defensive in Death [A]
							56430,	-- Defensive in Death [H]
						},
						sourceQuestNumRequired = 1,
					}),
				},
			}),
		}),
		n(GATHERING_HEADER, {
			o(276237, {	-- Akunda's Bite
				maps = {
					MAP.VOLDUN,
					MAP.NAZMIR,
				},
				sym = gather(
					152507,	-- Akunda's Bite
					160117	-- Fully Charged Lightning Pod
				),
			}),
			o(276242, {	-- Anchor Weed
				maps = {
					MAP.NAZMIR,
					MAP.VOLDUN,
					MAP.TIRAGARDE_SOUND,
					MAP.STORMSONG_VALLEY,
					MAP.ZULDAZAR,
					MAP.DRUSTVAR,
					MAP.MECHAGON,
					MAP.DAZARALOR,
					MAP.BORALUS,
				},
				sym = gather(
					152510,	-- Anchor Weed
					160035	-- Enormous Anchor Pod
				),
			}),
			o(294125, {	-- Anchor Weed
				maps = {
					MAP.DRUSTVAR,
					MAP.TIRAGARDE_SOUND,
					MAP.STORMSONG_VALLEY,
				},
				sym = gather(
					152510,	-- Anchor Weed
					160035	-- Enormous Anchor Pod
				),
			}),
			o(276234, {	-- Riverbud
				maps = {
					MAP.TIRAGARDE_SOUND,
					MAP.STORMSONG_VALLEY,
					MAP.DRUSTVAR,
					MAP.MECHAGON,
				},
				sym = gather(152505),	-- Riverbud
			}),
			o(281870, {	-- Riverbud
				maps = {
					MAP.NAZMIR,
					MAP.ZULDAZAR,
					MAP.DAZARALOR,
					MAP.VOLDUN,
				},
				sym = gather(152505),	-- Riverbud
			}),
			o(276240, {	-- Sea Stalks
				maps = {
					MAP.TIRAGARDE_SOUND,
					MAP.STORMSONG_VALLEY,
					MAP.DRUSTVAR,
					MAP.MECHAGON,
					MAP.BORALUS,
				},
				sym = gather(152511),	-- Sea Stalk
			}),
			o(281872, {	-- Sea Stalks
				maps = {
					MAP.NAZMIR,
					MAP.ZULDAZAR,
					MAP.VOLDUN,
					MAP.DAZARALOR,
				},
				sym = gather(152511),	-- Sea Stalk
			}),
			o(276239, {	-- Siren's Sting
				maps = {
					MAP.TIRAGARDE_SOUND,
					MAP.DRUSTVAR,
					MAP.STORMSONG_VALLEY,
					MAP.MECHAGON,
					MAP.BORALUS,
				},
				sym = gather(
					152509,	-- Siren's Pollen
					159877,	-- Dead Pollen-Covered Bee
					159956	-- Disgustingly Damp Flower
				),
			}),
			o(281869, {	-- Siren's Sting
				maps = {
					MAP.NAZMIR,
					MAP.ZULDAZAR,
					MAP.VOLDUN,
					MAP.DAZARALOR,
				},
				sym = gather(
					152509,	-- Siren's Pollen
					160250,	-- Dead Pollen-Covered Bee
					160301	-- Disgustingly Damp Flower
				),
			}),
			o(276236, {	-- Star Moss
				maps = {
					MAP.TIRAGARDE_SOUND,
					MAP.DRUSTVAR,
					MAP.STORMSONG_VALLEY,
					MAP.BORALUS,
				},
				sym = gather(152506),	-- Star Moss
			}),
			o(281079, {	-- Star Moss
				maps = {
					MAP.TIRAGARDE_SOUND,
					MAP.DRUSTVAR,
					MAP.STORMSONG_VALLEY,
					MAP.BORALUS,
				},
				sym = gather(152506),	-- Star Moss
			}),
			o(281867, {	-- Star Moss
				maps = {
					MAP.VOLDUN,
					MAP.NAZMIR,
					MAP.ZULDAZAR,
					MAP.DAZARALOR,
				},
				sym = gather(152506),	-- Star Moss
			}),
			o(281868, {	-- Star Moss
				maps = {
					MAP.VOLDUN,
					MAP.NAZMIR,
					MAP.ZULDAZAR,
					MAP.DAZARALOR,
				},
				sym = gather(152506),	-- Star Moss
			}),
			o(276238, {	-- Winter's Kiss
				maps = {
					MAP.DRUSTVAR,
					MAP.TIRAGARDE_SOUND,
					MAP.STORMSONG_VALLEY,
				},
				sym = gather(
					152508,	-- Winter's Kiss
					160064	-- The Frigid Boon
				),
			}),
			o(326598, {	-- Zin'anthid
				maps = { MAP.NAZJATAR },
				timeline = { ADDED_8_2_0 },
				sym = gather(168487),	-- Zin'anthid
			}),
		}),
		header(HEADERS.Spell, 252413, {	-- Akunda's Bite [Rank 3]
			provider = { "o", 276237 },	-- Akunda's Bite
			maps = { VOLDUN },
			groups = {
				q(51398, {	-- An Unusual Mentor [A]
					description = "Requires 50 Kul Tiran Herbalism.",
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
				}),
				q(51432, {	-- An Unusual Mentor [H]
					description = "Requires 50 Zandalari Herbalism.",
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				q(51399, {	-- Foul Harvest
					sourceQuests = {
						51398,	-- An Unusual Mentor [A]
						51432,	-- An Unusual Mentor [H]
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 137572 },	-- Patu
					coord = { 62.21, 25.81, VOLDUN },
					groups = {
						i(160108),	-- Digested Akunda's Bite Seed (QI!)
					},
				}),
				q(51408, {	-- Giving Back to Nature
					sourceQuests = { 51399 },	-- Foul Harvest
					provider = { "n", 137572 },	-- Patu
					coord = { 62.21, 25.81, VOLDUN },
					groups = {
						r(252412),	-- Akunda's Bite [Rank 2]
						i(160187),	-- Akunda's Bite Sapling (QI!)
					},
				}),
				q(51404, {	-- What Happens Next
					description = "This can drop from |cFFFFD700Akunda's Bite|r at any herbalism level. You can only turn it in at Level 150 Kul Tiran / Zandalari Herbalism.",
					sourceQuests = { 51408 },	-- Giving Back to Nature
					provider = { "i", 160117 },	-- Fully Charged Lightning Pod
					groups = {
						r(252413),	-- Akunda's Bite [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 252426, {	-- Anchor Weed [Rank 3]
			providers = {
				{ "o", 294125 },	-- Anchor Weed
				{ "o", 276242 },	-- Anchor Weed
			},
			maps = {
				DRUSTVAR,
				NAZMIR,
				STORMSONG_VALLEY,
				TIRAGARDE_SOUND,
				VOLDUN,
				ZULDAZAR,
				-- #if AFTER 8.2.0
				MECHAGON,
				-- #endif
			},
			groups = {
				q(51016, {	-- Seeking More Knowledge
					description = "Requires 100 Kul Tiran Herbalism.",
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					maps = { 1015, 1016, 1017, 1018, 1029 },	-- Waycrest Manor
					races = ALLIANCE_ONLY,
					groups = {
						r(252425),	-- Anchor Weed [Rank 2]
						i(159960),	-- A Treatise on Anchor Weed (QI!)
					},
				}),
				q(51482, {	-- Seeking More Knowledge [H]
					description = "Requires 100 Zandalari Herbalism.",
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					maps = { 1015, 1016, 1017, 1018, 1029 },	-- Waycrest Manor
					races = HORDE_ONLY,
					groups = {
						r(252425),	-- Anchor Weed [Rank 2]
						i(159960),	-- A Treatise on Anchor Weed (QI!)
					},
				}),
				q(51360, {	-- Enormous Anchor Pod [A]
					description = "This can drop from |cFFFFD700Anchor Weed|r at any herbalism level. You can only turn it in at Level 150 Kul Tiran Herbalism.",
					sourceQuests = { 51016 },	-- Seeking More Knowledge [A]
					provider = { "i", 160035 },	-- Enormous Anchor Pod
					races = ALLIANCE_ONLY,
				}),
				q(51480, {	-- Enormous Anchor Pod [H]
					description = "This can drop from |cFFFFD700Anchor Weed|r at any herbalism level. You can only turn it in at Level 150 Zandalari Herbalism.",
					sourceQuests = { 51482 },	-- Seeking More Knowledge [H]
					provider = { "i", 160035 },	-- Enormous Anchor Pod
					races = HORDE_ONLY,
					groups = {
						i(160550),	-- Enormous Anchor Pod (QI!)
					},
				}),
				q(51361, {	-- More Anchor Pods [A]
					description = "Requires 150 Kul Tiran Herbalism.",
					sourceQuests = { 51360 },	-- Enormous Anchor Pod [A]
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252426),	-- Anchor Weed [Rank 3]
						i(160036),	-- Mature Anchor Pod (QI!)
					},
				}),
				q(51481, {	-- More Anchor Pods [H]
					description = "Requires 150 Zandalari Herbalism.",
					sourceQuests = { 51480 },	-- Enormous Anchor Pod [H]
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252426),	-- Anchor Weed [Rank 3]
						i(160036),	-- Mature Anchor Pod (QI!)
					},
				}),
			},
		}),
		header(HEADERS.Spell, 252407, {	-- Riverbud [Rank 3]
			providers = {
				{ "o", 281870 },	-- Riverbud
				{ "o", 276234 },	-- Riverbud
			},
			maps = {
				DRUSTVAR,
				NAZMIR,
				STORMSONG_VALLEY,
				TIRAGARDE_SOUND,
				VOLDUN,
				ZULDAZAR,
				-- #if AFTER 8.2.0
				MECHAGON,
				-- #endif
			},
			groups = {
				q(48753, {	-- Emergency Transplants [A]
					description = "Requires 50 Kul Tiran Herbalism.",
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252406),	-- Riverbud [Rank 2]
					},
				}),
				q(51230, {	-- Emergency Transplants [H]
					description = "Requires 50 Zandalari Herbalism.",
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252406),	-- Riverbud [Rank 2]
					},
				}),
				q(48754, {	-- Breaking the Food Chain [A]
					description = "Requires 150 Kul Tiran Herbalism.",
					sourceQuests = { 48753 },	-- Emergency Transplants [A]
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252407),	-- Riverbud [Rank 3]
					},
				}),
				q(51243, {	-- Breaking the Food Chain [H]
					description = "Requires 150 Zandalari Herbalism.",
					sourceQuests = { 51230 },	-- Emergency Transplants
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252407),	-- Riverbud [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 252423, {	-- Sea Stalk [Rank 3]
			providers = {
				{ "o", 276240 },	-- Sea Stalk
				{ "o", 281872 },	-- Sea Stalk
			},
			maps = {
				DRUSTVAR,
				NAZMIR,
				STORMSONG_VALLEY,
				TIRAGARDE_SOUND,
				VOLDUN,
				ZULDAZAR,
				-- #if AFTER 8.2.0
				MECHAGON,
				-- #endif
			},
			groups = {
				q(51365, {	-- Cultural Significance [A]
					description = "Requires 50 Kul Tiran Herbalism.",
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252422),	-- Sea Stalk [Rank 2]
					},
				}),
				q(51498, {	-- Cultural Significance [H]
					description = "Requires 50 Zandalari Herbalism.",
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252422),	-- Sea Stalk [Rank 2]
					},
				}),
				q(48769, {	-- Gathering Mementos [A]
					description = "Requires 150 Kul Tiran Herbalism.",
					sourceQuests = { 51365 },	-- Cultural Significance [A]
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252423),	-- Sea Stalk [Rank 3]
						i(160057),	-- Sailor's Cutlass (QI!)
					},
				}),
				q(51503, {	-- Gathering Mementos [H]
					description = "Requires 150 Zandalari Herbalism.",
					sourceQuests = { 51498 },	-- Cultural Significance [H]
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252423),	-- Sea Stalk [Rank 3]
						i(160314),	-- Sailor's Necklace (QI!)
					},
				}),
			},
		}),
		header(HEADERS.Spell, 252420, {	-- Siren's Pollen [Rank 3]
			providers = {
				{ "o", 276239 },	-- Siren's Sting
				{ "o", 281869 },	-- Siren's Sting
			},
			maps = {
				DRUSTVAR,
				NAZMIR,
				STORMSONG_VALLEY,
				TIRAGARDE_SOUND,
				VOLDUN,
				ZULDAZAR,
				-- #if AFTER 8.2.0
				MECHAGON,
				-- #endif
			},
			groups = {
				q(51312, {	-- Aromatic Pollenator [A]
					description = "This can drop from |cFFFFD700Siren's Pollen|r at any herbalism level. You can only turn it in at Level 50 Kul Tiran Herbalism.",
					provider = { "i", 159877 },	-- Dead Pollen-Covered Bee
					races = ALLIANCE_ONLY,
				}),
				q(51447, {	-- Aromatic Pollenator [H]
					description = "This can drop from |cFFFFD700Siren's Pollen|r at any herbalism level. You can only turn it in at Level 50 Zandalari Herbalism.",
					provider = { "i", 160250 },	-- Dead Pollen-Covered Bee
					races = HORDE_ONLY,
				}),
				q(51313, {	-- Learn From the Best [A]
					description = "Requires 50 Kul Tiran Herbalism.",
					sourceQuests = { 51312 },	-- Aromatic Pollenator [A]
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252419),	-- Siren's Pollen [Rank 2]
						i(159881),	-- Declan's Potion of Plant Shape (QI!)
					},
				}),
				q(51448, {	-- Learn From the Best [H]
					description = "Requires 50 Zandalari Herbalism.",
					sourceQuests = { 51447 },	-- Aromatic Pollenator [H]
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252419),	-- Siren's Pollen [Rank 2]
						i(160252),	-- Jahden's Potion of Plant Shape (QI!)
					},
				}),
				q(48758, {	-- Disgustingly Damp Flower [A]
					description = "This can drop from |cFFFFD700Siren's Pollen|r at any herbalism level. You can only turn it in at Level 150 Zandalari Herbalism.",
					sourceQuests = { 51313 },	-- Learn From the Best
					provider = { "i", 159956 },	-- Disgustingly Damp Flower
					races = ALLIANCE_ONLY,
				}),
				q(51451, {	-- Disgustingly Damp Flower [H]
					description = "This can drop from |cFFFFD700Siren's Pollen|r at any herbalism level. You can only turn it in at Level 150 Zandalari Herbalism.",
					sourceQuests = { 51448 },	-- Learn From the Best
					provider = { "i", 160301 },	-- Disgustingly Damp Flower
					races = HORDE_ONLY,
				}),
				q(48755, {	-- Pollen Punching [A]
					description = "Requires 150 Kul Tiran Herbalism.",
					sourceQuests = { 48758 },	-- Disgustingly Damp Flower [A]
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252420),	-- Siren's Pollen [Rank 3]
						i(159957),	-- Heaping Handful of Damp Pollen (QI!)
					},
				}),
				q(51452, {	-- Pollen Punching [H]
					description = "Requires 150 Zandalari Herbalism.",
					sourceQuests = { 48758 },	-- Disgustingly Damp Flower [H]
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252420),	-- Siren's Pollen [Rank 3]
						i(159957),	-- Heaping Handful of Damp Pollen (QI!)
					},
				}),
			},
		}),
		header(HEADERS.Spell, 252410, {	-- Star Moss [Rank 3]
			providers = {
				{ "o", 281868 },	-- Star Moss
				{ "o", 276236 },	-- Star Moss
				{ "o", 281079 },	-- Star Moss
				{ "o", 281867 },	-- Star Moss
			},
			maps = {
				DRUSTVAR,
				NAZMIR,
				STORMSONG_VALLEY,
				TIRAGARDE_SOUND,
				VOLDUN,
				ZULDAZAR,
			},
			groups = {
				q(48756, {	-- Here in Spirit [A]
					description = "Requires 50 Kul Tiran Herbalism.",
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(252409),	-- Star Moss [Rank 2]
						i(159830),	-- Fresh Star Moss (QI!)
					},
				}),
				q(51464, {	-- Here in Spirit [H]
					description = "Requires 50 Zandalari Herbalism.",
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252409),	-- Star Moss [Rank 2]
						i(159830),	-- Fresh Star Moss (QI!)
					},
				}),
				q(48757, {	-- Ghost Busting [A]
					description = "Requires 150 Kul Tiran Herbalism.",
					sourceQuests = { 48756 },	-- Here in Spirit [A]
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					groups = {
						r(252410),	-- Star Moss [Rank 3]
						i(159833),	-- Smoldering Bundle of Star Moss (QI!)
					},
				}),
				q(51478, {	-- Ghost Busting [H]
					description = "Requires 150 Zandalari Herbalism.",
					sourceQuests = { 51464 },	-- Here in Spirit [H]
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(252410),	-- Star Moss [Rank 3]
						i(160299),	-- Smoldering Bundle of Star Moss (QI!)
					},
				}),
			},
		}),
		header(HEADERS.Spell, 252417, {	-- Winter's Kiss [Rank 3]
			provider = { "o", 276238 },	-- Winter's Kiss
			maps = { DRUSTVAR },
			groups = {
				q(48762, {	-- Meet Sweetflower [A]
					description = "Requires 50 Kul Tiran Herbalism.",
					provider = { "n", 136096 },	-- Declan Senal
					coord = { 70.45, 5.13, BORALUS },
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
				}),
				q(51446, {	-- Meet Sweetflower [H]
					description = "Requires 50 Zandalari Herbalism.",
					provider = { "n", 122704 },	-- Jahden Fla
					coord = { 42.2, 35.6, DAZARALOR },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				q(51376, {	-- Can't Teach on an Empty Stomach
					sourceQuests = {
						48762,	-- Meet Sweetflower [A]
						51446,	-- Meet Sweetflower [H]
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 136141 },	-- Xun Xun Sweetflower
					coord = { 20.61, 45.61, DRUSTVAR },
					cost = {{ "i", 152546, 7 }},	-- 7x Lane Snapper
					groups = {
						r(252416),	-- Winter's Kiss [Rank 2]
					},
				}),
				q(48763, {	-- The Frigid Boon
					description = "This can drop from |cFFFFD700Winter's Kiss|r at any herbalism level. You can only turn it in at Level 150 Kul Tiran / Zandalari Herbalism.",
					sourceQuests = { 51376 },	-- Can't Teach on an Empty Stomach
					provider = { "i", 160064 },	-- The Frigid Boon
					groups = {
						r(252417),	-- Winter's Kiss [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 298144, {	-- Zin'anthid [Rank 3]
			provider = { "o", 326598 },	-- Zin'anthid
			timeline = { ADDED_8_2_0 },
			maps = { NAZJATAR },
			groups = {
				q(56098, {	-- Defensive in Death [A]
					provider = { "i", 168919 },	-- Zin'anthid Tentacle
					races = ALLIANCE_ONLY,
					groups = {
						r(298144),	-- Zin'anthid [Rank 3]
					},
				}),
				q(56430, {	-- Defensive in Death [H]
					provider = { "i", 169596 },	-- Zin'anthid Tentacle
					races = HORDE_ONLY,
					groups = {
						r(298144),	-- Zin'anthid [Rank 3]
					},
				}),
			},
		}),
	}),
	expansion(EXPANSION.SL, {
		n(GATHERING_HEADER, {
			o(336686, {	-- Death Blossom
				maps = { MAP.ARDENWEALD },
				sym = gather(169701),	-- Death Blossom
			}),
			o(351469, {	-- Death Blossom
				maps = { MAP.BASTION },
				sym = gather(169701),	-- Death Blossom
			}),
			o(351470, {	-- Death Blossom
				maps = { MAP.MALDRAXXUS },
				sym = gather(169701),	-- Death Blossom
			}),
			o(351471, {	-- Death Blossom
				maps = { MAP.REVENDRETH },
				sym = gather(169701),	-- Death Blossom
			}),
			o(375096, {	-- Death Blossom
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(169701),	-- Death Blossom
			}),
			o(375099, {	-- Death Blossom
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(169701),	-- Death Blossom
			}),
			o(375100, {	-- Death Blossom
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(169701),	-- Death Blossom
			}),
			o(375101, {	-- Death Blossom
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(169701),	-- Death Blossom
			}),
			o(375337, {	-- Elusive First Flower
				maps = { MAP.ZERETH_MORTIS },
				timeline = { ADDED_9_2_0 },
				sym = gather(187699),	-- First Flower
			}),
			o(375338, {	-- Elusive Nightshade
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(171315),	-- Nightshade
			}),
			o(370398, {	-- First Flower
				maps = { MAP.ZERETH_MORTIS },
				timeline = { ADDED_9_2_0 },
				sym = gather(187699),	-- First Flower
			}),
			o(375340, {	-- Lush Elusive First Flower
				maps = { MAP.ZERETH_MORTIS },
				timeline = { ADDED_9_2_0 },
				sym = gather(187699),	-- First Flower
			}),
			o(375341, {	-- Lush Elusive Nightshade
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(171315),	-- Nightshade
			}),
			o(370397, {	-- Lush First Flower
				maps = { MAP.ZERETH_MORTIS },
				timeline = { ADDED_9_2_0 },
				sym = gather(187699),	-- First Flower
			}),
			o(375071, {	-- Lush Nightshade
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(171315),	-- Nightshade
			}),
			o(336689, {	-- Marrowroot
				maps = { MAP.MALDRAXXUS },
				sym = gather(168589),	-- Marrowroot
			}),
			o(336691, {	-- Nightshade
				maps = {
					MAP.ARDENWEALD,
					MAP.BASTION,
					MAP.MALDRAXXUS,
					MAP.REVENDRETH,
				},
				sym = gather(
					171315,	-- Nightshade
					169697	-- Nightshade Petal
				),
			}),
			o(356537, {	-- Nightshade
				maps = {
					MAP.THE_MAW,
					MAP.KORTHIA,
				},
				sym = gather(171315),	-- Nightshade
			}),
			o(375097, {	-- Nightshade
				maps = { MAP.ZERETH_MORTIS },
				sym = gather(171315),	-- Nightshade
			}),
			o(336690, {	-- Rising Glory
				maps = { MAP.BASTION },
				sym = gather(168586),	-- Rising Glory
			}),
			o(336688, {	-- Vigil's Torch
				maps = { MAP.ARDENWEALD },
				sym = gather(170554),	-- Vigil's Torch
			}),
			o(336433, {	-- Widowbloom
				maps = { MAP.REVENDRETH },
				sym = gather(168583),	-- Widowbloom
			}),
		}),
	}),
	expansion(EXPANSION.DF, {
		n(ACHIEVEMENTS, {
			timeline = { ADDED_10_1_7 },
			groups = {
				ach(18828, {	-- Botanist's Log: Dragon Isles
					-- Meta Achievement
					sym = {{"meta_achievement",
						18824,	-- Botanist's Log - Bubble Poppy
						18822,	-- Botanist's Log - Hochenblume
						18829,	-- Botanist's Log - Overloaded Elements
						18823,	-- Botanist's Log - Saxifrage
						18825,	-- Botanist's Log - Writhebark
					}},
					groups = {
						crit(61434),	-- Infused Pollen Recovered
						crit(61433),	-- Dreambloom Recovered
					},
				}),
				ach(18824, {	-- Botanist's Log - Bubble Poppy
					crit(61406, {	-- Bubble Poppy
						providers = {
							{ "o", 375241 },	-- Bubble Poppy
							{ "o", 398755 },	-- Bubble Poppy
						},
						_quests = { 71972 },	-- Bubble Poppy
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61407, {	-- Lush Bubble Poppy
						providers = {
							{ "o", 381957 },	-- Lush Bubble Poppy
							{ "o", 398751 },	-- Lush Bubble Poppy
						},
						_quests = { 71973 },	-- Lush Bubble Poppy
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61408, {	-- Windswept Bubble Poppy
						provider = { "o", 375245 },	-- Windswept Bubble Poppy
						_quests = { 71978 },	-- Windswept Bubble Poppy
						maps = { OHNAHRAN_PLAINS },
					}),
					crit(61409, {	-- Frigid Bubble Poppy
						provider = { "o", 375244 },	-- Frigid Bubble Poppy
						_quests = { 71982 },	-- Frigid Bubble Poppy
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
						},
					}),
					crit(61410, {	-- Titan-Touched Bubble Poppy
						providers = {
							{ "o", 375242 },	-- Titan-Touched Bubble Poppy
							{ "o", 398759 },	-- Titan-Touched Bubble Poppy
						},
						_quests = { 71986 },	-- Titan-Touched Bubble Poppy
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61411, {	-- Decayed Bubble Poppy
						provider = { "o", 375246 },	-- Decayed Bubble Poppy
						_quests = { 71990 },	-- Decayed Bubble Poppy
						maps = { THE_AZURE_SPAN },
					}),
					crit(61412, {	-- Infurious Bubble Poppy
						providers = {
							{ "o", 375243 },	-- Infurious Bubble Poppy
							{ "o", 398764 },	-- Infurious Bubble Poppy
						},
						_quests = { 71994 },	-- Infurious Bubble Poppy
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61413, {	-- Lambent Bubble Poppy
						provider = { "o", 390142 },	-- Lambent Bubble Poppy
						_quests = { 75142 },	-- Lambent Bubble Poppy
						maps = { ZARALEK_CAVERN },
					}),
				}),
				ach(18822, {	-- Botanist's Log - Hochenblume
					crit(61391, {	-- Lush Hochenblume
						providers = {
							{ "o", 381960 },	-- Lush Hochenblume
							{ "o", 398753 },	-- Lush Hochenblume
						},
						_quests = { 71969 },	-- Lush Hochenblume
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61392, {	-- Windswept Hochenblume
						provider = { "o", 381213 },	-- Windswept Hochenblume
						_quests = { 71976 },	-- Windswept Hochenblume
						maps = { OHNAHRAN_PLAINS },
					}),
					crit(61393, {	-- Frigid Hochenblume
						provider = { "o", 381214 },	-- Frigid Hochenblume
						_quests = { 71980 },	-- Frigid Hochenblume
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
						},
					}),
					crit(61394, {	-- Titan-Touched Hochenblume
						providers = {
							{ "o", 381210 },	-- Titan-Touched Hochenblume
							{ "o", 398761 },	-- Titan-Touched Hochenblume
						},
						_quests = { 71984 },	-- Titan-Touched Hochenblume
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61395, {	-- Decayed Hochenblume
						provider = { "o", 381212 },	-- Decayed Hochenblume
						_quests = { 71988 },	-- Decayed Hochenblume
						maps = { THE_AZURE_SPAN },
					}),
					crit(61396, {	-- Infurious Hochenblume
						providers = {
							{ "o", 381211 },	-- Infurious Hochenblume
							{ "o", 398766 },	-- Infurious Hochenblume
						},
						_quests = { 71992 },	-- Infurious Hochenblume
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61397, {	-- Lambent Hochenblume
						provider = { "o", 390139 },	-- Lambent Hochenblume
						_quests = { 75141 },	-- Lambent Hochenblume
						maps = { ZARALEK_CAVERN },
					}),
				}),
				ach(18829, {	-- Botanist's Log - Overloaded Elements
					crit(61422, {	-- Overload Windswept Herb
						providers = {
							{ "o", 375245 },	-- Windswept Bubble Poppy
							{ "o", 381213 },	-- Windswept Hochenblume
							{ "o", 381202 },	-- Windswept Saxifrage
							{ "o", 381199 },	-- Windswept Writhebark
						},
						_quests = { 72342 },	-- Overload Windswept Herb
						maps = { OHNAHRAN_PLAINS },
					}),
					crit(61423, {	-- Overload Frigid Herb
						providers = {
							{ "o", 375244 },	-- Frigid Bubble Poppy
							{ "o", 381214 },	-- Frigid Hochenblume
							{ "o", 381201 },	-- Frigid Saxifrage
							{ "o", 381200 },	-- Frigid Writhebark
						},
						_quests = { 72343 },	-- Overload Frigid Herb
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
						},
					}),
					crit(61424, {	-- Overload Titan-Touched Herb
						providers = {
							{ "o", 375242 },	-- Titan-Touched Bubble Poppy
							{ "o", 398759 },	-- Titan-Touched Bubble Poppy
							{ "o", 381210 },	-- Titan-Touched Hochenblume
							{ "o", 398761 },	-- Titan-Touched Hochenblume
							{ "o", 381205 },	-- Titan-Touched Saxifrage
							{ "o", 398762 },	-- Titan-Touched Saxifrage
							{ "o", 381196 },	-- Titan-Touched Writhebark
							{ "o", 398760 },	-- Titan-Touched Writhebark
						},
						_quests = { 72344 },	-- Overload Titan-Touched Herb
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61425, {	-- Overload Decayed Herb
						providers = {
							{ "o", 375246 },	-- Decayed Bubble Poppy
							{ "o", 381212 },	-- Decayed Hochenblume
							{ "o", 381203 },	-- Decayed Saxifrage
							{ "o", 381198 },	-- Decayed Writhebark
						},
						_quests = { 72345 },	-- Overload Decayed Herb
						maps = { THE_AZURE_SPAN },
					}),
					crit(61426, {	-- Overload Infurious Herb
						providers = {
							{ "o", 375243 },	-- Infurious Bubble Poppy
							{ "o", 398764 },	-- Infurious Bubble Poppy
							{ "o", 381211 },	-- Infurious Hochenblume
							{ "o", 398766 },	-- Infurious Hochenblume
							{ "o", 381204 },	-- Infurious Saxifrage
							{ "o", 398767 },	-- Infurious Saxifrage
							{ "o", 381197 },	-- Infurious Writhebark
							{ "o", 398765 },	-- Infurious Writhebark
						},
						_quests = { 72348 },	-- Overload Infurious Herb
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61427, {	-- Overload Lambent Herb
						providers = {
							{ "o", 390142 },	-- Lambent Bubble Poppy
							{ "o", 390139 },	-- Lambent Hochenblume
							{ "o", 390140 },	-- Lambent Saxifrage
							{ "o", 390141 },	-- Lambent Writhebark
						},
						_quests = { 75138 },	-- Overload Lambent Herb
						maps = { ZARALEK_CAVERN },
					}),
				}),
				ach(18823, {	-- Botanist's Log - Saxifrage
					crit(61398, {	-- Saxifrage
						providers = {
							{ "o", 381207 },	-- Saxifrage
							{ "o", 398758 },	-- Saxifrage
						},
						_quests = { 71974 },	-- Saxifrage
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61399, {	-- Lush Saxifrage
						providers = {
							{ "o", 381959 },	-- Lush Saxifrage
							{ "o", 398754 },	-- Lush Saxifrage
						},
						_quests = { 71975 },	-- Lush Saxifrage
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61400, {	-- Windswept Saxifrage
						provider = { "o", 381202 },	-- Windswept Saxifrage
						_quests = { 71979 },	-- Windswept Saxifrage
						maps = { OHNAHRAN_PLAINS },
					}),
					crit(61401, {	-- Frigid Saxifrage
						provider = { "o", 381201 },	-- Frigid Saxifrage
						_quests = { 71983 },	-- Frigid Saxifrage
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
						},
					}),
					crit(61402, {	-- Titan-Touched Saxifrage
						providers = {
							{ "o", 381205 },	-- Titan-Touched Saxifrage
							{ "o", 398762 },	-- Titan-Touched Saxifrage
						},
						_quests = { 71987 },	-- Titan-Touched Saxifrage
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61403, {	-- Decayed Saxifrage
						provider = { "o", 381203 },	-- Decayed Saxifrage
						_quests = { 71991 },	-- Decayed Saxifrage
						maps = { THE_AZURE_SPAN },
					}),
					crit(61404, {	-- Infurious Saxifrage
						providers = {
							{ "o", 381204 },	-- Infurious Saxifrage
							{ "o", 398767 },	-- Infurious Saxifrage
						},
						_quests = { 72341 },	-- Infurious Saxifrage
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61405, {	-- Lambent Saxifrage
						provider = { "o", 390140 },	-- Lambent Saxifrage
						_quests = { 75143 },	-- Lambent Saxifrage
						maps = { ZARALEK_CAVERN },
					}),
				}),
				ach(18825, {	-- Botanist's Log - Writhebark
					crit(61414, {	-- Writhebark
						providers = {
							{ "o", 381154 },	-- Writhebark
							{ "o", 398756 },	-- Writhebark
						},
						_quests = { 71970 },	-- Writhebark
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61415, {	-- Lush Writhebark
						providers = {
							{ "o", 381958 },	-- Lush Writhebark
							{ "o", 398752 },	-- Lush Writhebark
						},
						_quests = { 71971 },	-- Lush Writhebark
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61416, {	-- Windswept Writhebark
						provider = { "o", 381199 },	-- Windswept Writhebark
						_quests = { 71977 },	-- Windswept Writhebark
						maps = { OHNAHRAN_PLAINS },
					}),
					crit(61417, {	-- Frigid Writhebark
						provider = { "o", 381200 },	-- Frigid Writhebark
						_quests = { 71981 },	-- Frigid Writhebark
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
						},
					}),
					crit(61418, {	-- Titan-Touched Writhebark
						providers = {
							{ "o", 381196 },	-- Titan-Touched Writhebark
							{ "o", 398760 },	-- Titan-Touched Writhebark
						},
						_quests = { 71985 },	-- Titan-Touched Writhebark
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61419, {	-- Decayed Writhebark
						provider = { "o", 381198 },	-- Decayed Writhebark
						_quests = { 71989 },	-- Decayed Writhebark
						maps = { THE_AZURE_SPAN },
					}),
					crit(61420, {	-- Infurious Writhebark
						providers = {
							{ "o", 381197 },	-- Infurious Writhebark
							{ "o", 398765 },	-- Infurious Writhebark
						},
						_quests = { 71993 },	-- Infurious Writhebark
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61421, {	-- Lambent Writhebark
						provider = { "o", 390141 },	-- Lambent Writhebark
						_quests = { 75144 },	-- Lambent Writhebark
						maps = { ZARALEK_CAVERN },
					}),
				}),
			},
		}),
		n(GATHERING_HEADER, {
			o(375241, {	-- Bubble Poppy
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191468,	-- Bubble Poppy++
					191467,	-- Bubble Poppy+
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191469,	-- Bubble Poppy+++
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398755, {	-- Bubble Poppy
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191468,	-- Bubble Poppy++
					197755,	-- Lava Beetle
					191469,	-- Bubble Poppy+++
					191467,	-- Bubble Poppy+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(407685, {	-- Bubble Poppy
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191468,	-- Bubble Poppy++
					197755,	-- Lava Beetle
					191467,	-- Bubble Poppy+
					191469,	-- Bubble Poppy+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(375246, {	-- Decayed Bubble Poppy
				maps = { MAP.THE_AZURE_SPAN },
				sym = gather(
					190330,	-- Rousing Decay
					191468,	-- Bubble Poppy++
					197755,	-- Lava Beetle
					191467,	-- Bubble Poppy+
					191469,	-- Bubble Poppy+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(381212, {	-- Decayed Hochenblume
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.THALDRASZUS,
				},
				sym = gather(
					190330,	-- Rousing Decay
					191461,	-- Hochenblume++
					197755,	-- Lava Beetle
					191460,	-- Hochenblume+
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381203, {	-- Decayed Saxifrage
				maps = {
					MAP.THALDRASZUS,
					MAP.THE_AZURE_SPAN,
				},
				sym = gather(
					190330,	-- Rousing Decay
					191465,	-- Saxifrage++
					197755,	-- Lava Beetle
					191464,	-- Saxifrage+
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381198, {	-- Decayed Writhebark
				maps = { MAP.THE_AZURE_SPAN },
				sym = gather(
					190330,	-- Rousing Decay
					191471,	-- Writhebark++
					191470,	-- Writhebark+
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(375244, {	-- Frigid Bubble Poppy
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191468,	-- Bubble Poppy++
					191467,	-- Bubble Poppy+
					197755,	-- Lava Beetle
					191469,	-- Bubble Poppy+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381214, {	-- Frigid Hochenblume
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191461,	-- Hochenblume++
					191460,	-- Hochenblume+
					197755,	-- Lava Beetle
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381201, {	-- Frigid Saxifrage
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.THE_FORBIDDEN_REACH,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
				},
				sym = gather(
					191465,	-- Saxifrage++
					191464,	-- Saxifrage+
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191466,	-- Saxifrage+++
					200506,	-- Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200507,	-- Decayed Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381200, {	-- Frigid Writhebark
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.OHNAHRAN_PLAINS,
				},
				sym = gather(
					191471,	-- Writhebark++
					191470,	-- Writhebark+
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(382075, {	-- Frozen Herb
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191470,	-- Writhebark+
					191467,	-- Bubble Poppy+
					191464,	-- Saxifrage+
					191460,	-- Hochenblume+
					191461,	-- Hochenblume++
					191471,	-- Writhebark++
					191468,	-- Bubble Poppy++
					191465,	-- Saxifrage++
					191472,	-- Writhebark+++
					191469,	-- Bubble Poppy+++
					191466,	-- Saxifrage+++
					191462	-- Hochenblume+++
				),
			}),
			o(381209, {	-- Hochenblume
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
					MAP.VALDRAKKEN,
				},
				sym = gather(
					191461,	-- Hochenblume++
					191460,	-- Hochenblume+
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191462,	-- Hochenblume+++
					200506,	-- Roused Seedling
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398757, {	-- Hochenblume
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191461,	-- Hochenblume++
					197755,	-- Lava Beetle
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					191460,	-- Hochenblume+
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(407703, {	-- Hochenblume
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191461,	-- Hochenblume++
					197755,	-- Lava Beetle
					191462,	-- Hochenblume+++
					191460,	-- Hochenblume+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200678,	-- Dreambloom
					200508	-- Propagating Roused Seedling
				),
			}),
			o(375243, {	-- Infurious Bubble Poppy
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191468,	-- Bubble Poppy++
					191467,	-- Bubble Poppy+
					197755,	-- Lava Beetle
					191469,	-- Bubble Poppy+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398764, {	-- Infurious Bubble Poppy
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191468,	-- Bubble Poppy++
					191469,	-- Bubble Poppy+++
					197755,	-- Lava Beetle
					191467,	-- Bubble Poppy+
					200677,	-- Dreambloom Petal
					200509,	-- Agitated Roused Seedling
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(381211, {	-- Infurious Hochenblume
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THE_FORBIDDEN_REACH,
					MAP.THALDRASZUS,
				},
				sym = gather(
					191461,	-- Hochenblume++
					197755,	-- Lava Beetle
					191460,	-- Hochenblume+
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398766, {	-- Infurious Hochenblume
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191461,	-- Hochenblume++
					191462,	-- Hochenblume+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191460,	-- Hochenblume+
					200506,	-- Roused Seedling
					200509,	-- Agitated Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(409408, {	-- Infurious Hochenblume
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191461,	-- Hochenblume++
					191462,	-- Hochenblume+++
					197755,	-- Lava Beetle
					191460,	-- Hochenblume+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507	-- Decayed Roused Seedling
				),
			}),
			o(381204, {	-- Infurious Saxifrage
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
					MAP.THE_AZURE_SPAN,
				},
				sym = gather(
					191465,	-- Saxifrage++
					191464,	-- Saxifrage+
					197755,	-- Lava Beetle
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508,	-- Propagating Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(398767, {	-- Infurious Saxifrage
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191465,	-- Saxifrage++
					191466,	-- Saxifrage+++
					197755,	-- Lava Beetle
					191464,	-- Saxifrage+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					200509	-- Agitated Roused Seedling
				),
			}),
			o(409407, {	-- Infurious Saxifrage
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191465,	-- Saxifrage++
					197755,	-- Lava Beetle
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					191464,	-- Saxifrage+
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200506,	-- Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381197, {	-- Infurious Writhebark
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.THE_FORBIDDEN_REACH,
					MAP.OHNAHRAN_PLAINS,
					MAP.THALDRASZUS,
					MAP.THE_WAKING_SHORES,
					MAP.VALDRAKKEN,
				},
				sym = gather(
					191471,	-- Writhebark++
					197755,	-- Lava Beetle
					191470,	-- Writhebark+
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398765, {	-- Infurious Writhebark
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191471,	-- Writhebark++
					191472,	-- Writhebark+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191470,	-- Writhebark+
					200506,	-- Roused Seedling
					202014,	-- Infused Pollen
					200507,	-- Decayed Roused Seedling
					200508,	-- Propagating Roused Seedling
					200509	-- Agitated Roused Seedling
				),
			}),
			o(409405, {	-- Infurious Writhebark
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191471,	-- Writhebark++
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					191470,	-- Writhebark+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(390142, {	-- Lambent Bubble Poppy
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191468,	-- Bubble Poppy++
					197755,	-- Lava Beetle
					191469,	-- Bubble Poppy+++
					191467,	-- Bubble Poppy+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200509,	-- Agitated Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200508	-- Propagating Roused Seedling
				),
			}),
			o(390139, {	-- Lambent Hochenblume
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191461,	-- Hochenblume++
					191462,	-- Hochenblume+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191460,	-- Hochenblume+
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(390140, {	-- Lambent Saxifrage
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191465,	-- Saxifrage++
					197755,	-- Lava Beetle
					191466,	-- Saxifrage+++
					191464,	-- Saxifrage+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					202014,	-- Infused Pollen
					200678	-- Dreambloom
				),
			}),
			o(390141, {	-- Lambent Writhebark
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191471,	-- Writhebark++
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					191470,	-- Writhebark+
					200506,	-- Roused Seedling
					200509,	-- Agitated Roused Seedling
					200507,	-- Decayed Roused Seedling
					200508,	-- Propagating Roused Seedling
					202014,	-- Infused Pollen
					200678	-- Dreambloom
				),
			}),
			o(381957, {	-- Lush Bubble Poppy
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191468,	-- Bubble Poppy++
					191467,	-- Bubble Poppy+
					197755,	-- Lava Beetle
					191469,	-- Bubble Poppy+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398751, {	-- Lush Bubble Poppy
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191468,	-- Bubble Poppy++
					191469,	-- Bubble Poppy+++
					197755,	-- Lava Beetle
					191467,	-- Bubble Poppy+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(407686, {	-- Lush Bubble Poppy
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191468,	-- Bubble Poppy++
					191469,	-- Bubble Poppy+++
					197755,	-- Lava Beetle
					191467,	-- Bubble Poppy+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(381960, {	-- Lush Hochenblume
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
					MAP.VALDRAKKEN,
				},
				sym = gather(
					191461,	-- Hochenblume++
					191460,	-- Hochenblume+
					197755,	-- Lava Beetle
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398753, {	-- Lush Hochenblume
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191461,	-- Hochenblume++
					191462,	-- Hochenblume+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191460,	-- Hochenblume+
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(407705, {	-- Lush Hochenblume
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191461,	-- Hochenblume++
					191462,	-- Hochenblume+++
					197755,	-- Lava Beetle
					191460,	-- Hochenblume+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(381959, {	-- Lush Saxifrage
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THALDRASZUS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191465,	-- Saxifrage++
					191464,	-- Saxifrage+
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191466,	-- Saxifrage+++
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398754, {	-- Lush Saxifrage
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191465,	-- Saxifrage++
					191466,	-- Saxifrage+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191464,	-- Saxifrage+
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(407706, {	-- Lush Saxifrage
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191465,	-- Saxifrage++
					197755,	-- Lava Beetle
					191464,	-- Saxifrage+
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200509,	-- Agitated Roused Seedling
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200678,	-- Dreambloom
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381958, {	-- Lush Writhebark
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.THALDRASZUS,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THE_FORBIDDEN_REACH,
					MAP.VALDRAKKEN,
				},
				sym = gather(
					191471,	-- Writhebark++
					191470,	-- Writhebark+
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398752, {	-- Lush Writhebark
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191471,	-- Writhebark++
					191472,	-- Writhebark+++
					197755,	-- Lava Beetle
					191470,	-- Writhebark+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508,	-- Propagating Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(407707, {	-- Lush Writhebark
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191471,	-- Writhebark++
					191472,	-- Writhebark+++
					197755,	-- Lava Beetle
					191470,	-- Writhebark+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(381207, {	-- Saxifrage
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THALDRASZUS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191465,	-- Saxifrage++
					191464,	-- Saxifrage+
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					191466,	-- Saxifrage+++
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398758, {	-- Saxifrage
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191465,	-- Saxifrage++
					197755,	-- Lava Beetle
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					191464,	-- Saxifrage+
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(407701, {	-- Saxifrage
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191465,	-- Saxifrage++
					197755,	-- Lava Beetle
					191464,	-- Saxifrage+
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					202014,	-- Infused Pollen
					200678	-- Dreambloom
				),
			}),
			o(384294, {	-- Self-Grown Bubble Poppy
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
				},
				sym = gather(
					191468,	-- Bubble Poppy++
					197755,	-- Lava Beetle
					191467,	-- Bubble Poppy+
					200677,	-- Dreambloom Petal
					191469,	-- Bubble Poppy+++
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200508,	-- Propagating Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(384299, {	-- Self-Grown Decayed Bubble Poppy
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THALDRASZUS,
				},
				sym = gather(
					190330,	-- Rousing Decay
					191468,	-- Bubble Poppy++
					191469,	-- Bubble Poppy+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					191467,	-- Bubble Poppy+
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(384296, {	-- Self-Grown Decayed Hochenblume
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THALDRASZUS,
				},
				sym = gather(
					190330,	-- Rousing Decay
					191461,	-- Hochenblume++
					191462,	-- Hochenblume+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					191460,	-- Hochenblume+
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(384297, {	-- Self-Grown Decayed Saxifrage
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THALDRASZUS,
				},
				sym = gather(
					190330,	-- Rousing Decay
					191465,	-- Saxifrage++
					191466,	-- Saxifrage+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					191464,	-- Saxifrage+
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(384298, {	-- Self-Grown Decayed Writhebark
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THALDRASZUS,
				},
				sym = gather(
					190330,	-- Rousing Decay
					191471,	-- Writhebark++
					191472,	-- Writhebark+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					191470,	-- Writhebark+
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(384291, {	-- Self-Grown Hochenblume
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
				},
				sym = gather(
					191461,	-- Hochenblume++
					197755,	-- Lava Beetle
					191460,	-- Hochenblume+
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(384295, {	-- Self-Grown Saxifrage
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
				},
				sym = gather(
					191465,	-- Saxifrage++
					197755,	-- Lava Beetle
					191464,	-- Saxifrage+
					200677,	-- Dreambloom Petal
					191466,	-- Saxifrage+++
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(384293, {	-- Self-Grown Writhebark
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
				},
				sym = gather(
					191471,	-- Writhebark++
					197755,	-- Lava Beetle
					191470,	-- Writhebark+
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(375242, {	-- Titan-Touched Bubble Poppy
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191468,	-- Bubble Poppy++
					191467,	-- Bubble Poppy+
					197755,	-- Lava Beetle
					191469,	-- Bubble Poppy+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200508,	-- Propagating Roused Seedling
					200509	-- Agitated Roused Seedling
				),
			}),
			o(398759, {	-- Titan-Touched Bubble Poppy
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191468,	-- Bubble Poppy++
					191469,	-- Bubble Poppy+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191467,	-- Bubble Poppy+
					200506,	-- Roused Seedling
					200507	-- Decayed Roused Seedling
				),
			}),
			o(381210, {	-- Titan-Touched Hochenblume
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_AZURE_SPAN,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191461,	-- Hochenblume++
					191460,	-- Hochenblume+
					197755,	-- Lava Beetle
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398761, {	-- Titan-Touched Hochenblume
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191461,	-- Hochenblume++
					191462,	-- Hochenblume+++
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191460,	-- Hochenblume+
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(381205, {	-- Titan-Touched Saxifrage
				maps = {
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191465,	-- Saxifrage++
					191464,	-- Saxifrage+
					197755,	-- Lava Beetle
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					202014,	-- Infused Pollen
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398762, {	-- Titan-Touched Saxifrage
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191465,	-- Saxifrage++
					191466,	-- Saxifrage+++
					197755,	-- Lava Beetle
					191464,	-- Saxifrage+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381196, {	-- Titan-Touched Writhebark
				maps = {
					MAP.THALDRASZUS,
					MAP.THE_WAKING_SHORES,
					MAP.THE_AZURE_SPAN,
				},
				sym = gather(
					191471,	-- Writhebark++
					191470,	-- Writhebark+
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398760, {	-- Titan-Touched Writhebark
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191471,	-- Writhebark++
					191472,	-- Writhebark+++
					197755,	-- Lava Beetle
					191470,	-- Writhebark+
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200509,	-- Agitated Roused Seedling
					200507,	-- Decayed Roused Seedling
					200508,	-- Propagating Roused Seedling
					202014	-- Infused Pollen
				),
			}),
			o(375245, {	-- Windswept Bubble Poppy
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THE_FORBIDDEN_REACH,
				},
				sym = gather(
					191468,	-- Bubble Poppy++
					191467,	-- Bubble Poppy+
					197755,	-- Lava Beetle
					191469,	-- Bubble Poppy+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508,	-- Propagating Roused Seedling
					200678	-- Dreambloom
				),
			}),
			o(381213, {	-- Windswept Hochenblume
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THE_FORBIDDEN_REACH,
					MAP.THALDRASZUS,
					MAP.VALDRAKKEN,
					MAP.THE_AZURE_SPAN,
				},
				sym = gather(
					191461,	-- Hochenblume++
					191460,	-- Hochenblume+
					197755,	-- Lava Beetle
					191462,	-- Hochenblume+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200678,	-- Dreambloom
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381202, {	-- Windswept Saxifrage
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THALDRASZUS,
					MAP.THE_FORBIDDEN_REACH,
					MAP.THE_AZURE_SPAN,
				},
				sym = gather(
					191465,	-- Saxifrage++
					191464,	-- Saxifrage+
					197755,	-- Lava Beetle
					191466,	-- Saxifrage+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					202014,	-- Infused Pollen
					200509,	-- Agitated Roused Seedling
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381199, {	-- Windswept Writhebark
				maps = {
					MAP.OHNAHRAN_PLAINS,
					MAP.THALDRASZUS,
					MAP.THE_WAKING_SHORES,
					MAP.THE_FORBIDDEN_REACH,
					MAP.VALDRAKKEN,
				},
				sym = gather(
					191471,	-- Writhebark++
					191470,	-- Writhebark+
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(381154, {	-- Writhebark
				maps = {
					MAP.THE_AZURE_SPAN,
					MAP.THALDRASZUS,
					MAP.OHNAHRAN_PLAINS,
					MAP.THE_WAKING_SHORES,
					MAP.THE_FORBIDDEN_REACH,
					MAP.VALDRAKKEN,
				},
				sym = gather(
					191471,	-- Writhebark++
					191470,	-- Writhebark+
					197755,	-- Lava Beetle
					200677,	-- Dreambloom Petal
					191472,	-- Writhebark+++
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200678,	-- Dreambloom
					200509,	-- Agitated Roused Seedling
					202014,	-- Infused Pollen
					200508	-- Propagating Roused Seedling
				),
			}),
			o(398756, {	-- Writhebark
				maps = { MAP.ZARALEK_CAVERN },
				sym = gather(
					191471,	-- Writhebark++
					197755,	-- Lava Beetle
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					191470,	-- Writhebark+
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					200678,	-- Dreambloom
					202014	-- Infused Pollen
				),
			}),
			o(407702, {	-- Writhebark
				maps = { MAP.EMERALD_DREAM },
				sym = gather(
					191471,	-- Writhebark++
					197755,	-- Lava Beetle
					191470,	-- Writhebark+
					191472,	-- Writhebark+++
					200677,	-- Dreambloom Petal
					200506,	-- Roused Seedling
					200507,	-- Decayed Roused Seedling
					200509,	-- Agitated Roused Seedling
					200508,	-- Propagating Roused Seedling
					202014,	-- Infused Pollen
					200678	-- Dreambloom
				),
			}),
		}),
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.DF.HERBALISM, 1 }}
		},{
			pn(59699),	-- Arboriculture
			pn(59651),	-- Botany
			pn(59701),	-- Bountiful Harvests
			pn(59650),	-- Conversance
			pn(59649),	-- Cultivation
			pn(59617),	-- Decayed
			pn(59697),	-- Floriculture
			pn(59619),	-- Frigid
			pn(59698),	-- Fungiculture
			pn(59700),	-- Horticulture
			pn(59621),	-- Mastering the Elements
			pn(59618),	-- Titan-Touched
			pn(59620),	-- Windswept
		})),
		n(QUESTS, {
			q(70364, {	-- Dragon Isles Herbalism
				description = "This quest can only be picked up PRIOR to learning Dragon Isles Herbalism.",
				provider = { "n", 192010 },	-- Szarostrasza <Herbalism Trainer>
				coord = { 57.4, 65.8, THE_WAKING_SHORES },
				lockCriteria = { 1,
					"spellID", 366242,	-- Dragon Isles Herbalism
					"questID", 72243,	-- Dragon Isles Herbalism
				},
			}),
			q(72243, {	-- Dragon Isles Herbalism
				description = "This quest can only be picked up PRIOR to learning Dragon Isles Herbalism.",
				provider = { "n", 192549 },	-- Feilin Kuan
				coord = { 76.8, 34.0, THE_WAKING_SHORES },
				lockCriteria = { 1,
					"spellID", 366242,	-- Dragon Isles Herbalism
					"questID", 70364,	-- Dragon Isles Herbalism
				},
			}),
			q(70026, {	-- Artisan's Supply: Lava Beetles
				provider = { "n", 192549 },	-- Feilin Kuan
				coord = { 76.8, 34.0, THE_WAKING_SHORES },
				cost = {{ "i", 197755, 5 }},	-- 5x Lava Beetle
				_drop = { "g" },
			}),
			q(70253, {	-- Hidden Profession Master Herbalism
				name = "Hidden Profession Master: Herbalism",
				provider = { "n", 194839 },	-- Hua Greenpaw
				coord = { 58.4, 50.0, OHNAHRAN_PLAINS },
			}),
			q(70190, {	-- Specialized Secrets: Herbalism
				sourceQuests = { 69979 },	-- A Worthy Hunt
				provider = { "n", 193110 },	-- Khadin
				coord = { 51.8, 33.0, OHNAHRAN_PLAINS },
				cost = {{ "i", 191784, 1 }},	-- 1x Dragon Shard of Knowledge
				isRepeatable = true,
				groups = {
					i(190456),	-- Artisan's Mettle
				},
			}),
		}),
		n(QUESTS, sharedData({
			sharedDescription = "Requires 25 Skill.",
			provider = { "n", 185549 },	-- Agrikus
			coord = { 38.2, 68.6, VALDRAKKEN },
			maxReputation = { FACTION_ARTISANS_CONSORTIUM_DRAGON_ISLES_BRANCH, 5 },
			isWeekly = true,
			groups = {
				i(199115),	-- Herbalism Field Notes
			},
		},{
			q(70614),	-- Bubble Craze
			q(70613),	-- Get Their Bark Before They Bite
			q(70616),	-- How Many??
			q(70615),	-- The Case of the Missing Herbs
		})),
		filter(RECIPES, {
			description = "These are learned by specialization.",
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.DF.HERBALISM, 1 }} }, {
				r(391088),	-- Refine Herbs++
				r(391089),	-- Refine Herbs+++
				r(390392, {timeline = {ADDED_10_0_5}}),	-- Overload Elemental Herb
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.DF.HERBALISM),
			},
		},{
			i(199115),	-- Herbalism Field Notes
			q(74107, {	-- DF Inscription Order: Herbalism
				name = "DF Inscription Order: Herbalism",
				description = "Requires a crafting order from Inscription.",
				provider = { "i", 194704 },	-- Draconic Treatise on Herbalism
			}),
			q(71857, {	-- DF Weekly Herbalism Knowledgepoint #1
				name = "DF Weekly Herbalism Knowledgepoint #1",
				provider = { "i", 200677 },	-- Dreambloom Petal
			}),
			q(71858, {	-- DF Weekly Herbalism Knowledgepoint #2
				name = "DF Weekly Herbalism Knowledgepoint #2",
				provider = { "i", 200677 },	-- Dreambloom Petal
			}),
			q(71859, {	-- DF Weekly Herbalism Knowledgepoint #3
				name = "DF Weekly Herbalism Knowledgepoint #3",
				provider = { "i", 200677 },	-- Dreambloom Petal
			}),
			q(71860, {	-- DF Weekly Herbalism Knowledgepoint #4
				name = "DF Weekly Herbalism Knowledgepoint #4",
				provider = { "i", 200677 },	-- Dreambloom Petal
			}),
			q(71861, {	-- DF Weekly Herbalism Knowledgepoint #5
				name = "DF Weekly Herbalism Knowledgepoint #5",
				provider = { "i", 200677 },	-- Dreambloom Petal
			}),
			q(71864, {	-- DF Weekly Herbalism Knowledgepoint #6
				name = "DF Weekly Herbalism Knowledgepoint #6",
				provider = { "i", 200678 },	-- Dreambloom
			}),
		})),
	}),
	expansion(EXPANSION.TWW, {
		n(GATHERING_HEADER, {
			o(414331, {	-- Altered Luredrop
				maps = {
					MAP.AZJ_KAHET,
					MAP.HALLOWFALL,
					MAP.UNDERMINE,
					MAP.THE_UNDERKEEP,
					MAP.TAK_RETHAN_ABYSS,
					MAP.THE_RINGING_DEEPS,
				},
				sym = gather(
					213611,	-- Writhing Sample
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414330, {	-- Altered Mycobloom
				maps = {
					MAP.AZJ_KAHET,
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
					MAP.TAK_RETHAN_ABYSS,
					MAP.THE_UNDERKEEP,
					MAP.UNDERMINE,
				},
				sym = gather(
					213611,	-- Writhing Sample
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414332, {	-- Altered Orbinid
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_RINGING_DEEPS,
					MAP.TAK_RETHAN_ABYSS,
					MAP.HALLOWFALL,
				},
				sym = gather(
					213611,	-- Writhing Sample
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414319, {	-- Arathor's Spear
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
					MAP.THE_PROSCENIUM,
				},
				sym = gather(
					210808,	-- Arathor's Spear+
					210809,	-- Arathor's Spear++
					210810,	-- Arathor's Spear+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414318, {	-- Blessing Blossom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
				},
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454081, {	-- Blessing Blossom
				maps = { MAP.THE_RINGING_DEEPS },
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454086, {	-- Blessing Blossom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414344, {	-- Camouflaged Arathor's Spear
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.THE_RINGING_DEEPS,
					MAP.HALLOWFALL,
				},
				sym = gather(
					210808,	-- Arathor's Spear+
					210809,	-- Arathor's Spear++
					210810,	-- Arathor's Spear+++
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224264,	-- Deepgrove Petal
					224265	-- Deepgrove Rose
				),
			}),
			o(414343, {	-- Camouflaged Blessing Blossom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.DORNOGAL,
				},
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					213197,	-- Null Lotus
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454078, {	-- Camouflaged Blessing Blossom
				maps = { MAP.THE_RINGING_DEEPS },
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224264,	-- Deepgrove Petal
					224265	-- Deepgrove Rose
				),
			}),
			o(454083, {	-- Camouflaged Blessing Blossom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224264,	-- Deepgrove Petal
					224265	-- Deepgrove Rose
				),
			}),
			o(414341, {	-- Camouflaged Luredrop
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.THE_DREAD_PIT,
					MAP.ISLE_OF_DORN,
					MAP.FUNGAL_FOLLY,
					MAP.UNDERMINE,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					213197,	-- Null Lotus
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454007, {	-- Camouflaged Luredrop
				maps = {
					MAP.HALLOWFALL,
					MAP.NIGHTFALL_SANCTUM,
					MAP.MYCOMANCER_CAVERN,
					MAP.SKITTERING_BREACH,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224264,	-- Deepgrove Petal
					224265	-- Deepgrove Rose
				),
			}),
			o(454051, {	-- Camouflaged Luredrop
				maps = {
					MAP.AZJ_KAHET,
					MAP.TAK_RETHAN_ABYSS,
					MAP.THE_UNDERKEEP,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					213197,	-- Null Lotus
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414340, {	-- Camouflaged Mycobloom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.FUNGAL_FOLLY,
					MAP.THE_DREAD_PIT,
					MAP.NIGHTFALL_SANCTUM,
					MAP.KRIEGVALS_REST,
					MAP.DORNOGAL,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224835,	-- Deepgrove Roots
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454065, {	-- Camouflaged Mycobloom
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.UNDERMINE,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454068, {	-- Camouflaged Mycobloom
				maps = {
					MAP.HALLOWFALL,
					MAP.THE_SINKHOLE,
					MAP.MYCOMANCER_CAVERN,
					MAP.SKITTERING_BREACH,
					MAP.NIGHTFALL_SANCTUM,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224264,	-- Deepgrove Petal
					224265	-- Deepgrove Rose
				),
			}),
			o(454073, {	-- Camouflaged Mycobloom
				maps = {
					MAP.AZJ_KAHET,
					MAP.EXCAVATION_SITE_9,
					MAP.TAK_RETHAN_ABYSS,
					MAP.THE_UNDERKEEP,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414342, {	-- Camouflaged Orbinid
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_RINGING_DEEPS,
					MAP.THE_SINKHOLE,
					MAP.HALLOWFALL,
					MAP.NIGHTFALL_SANCTUM,
					MAP.EXCAVATION_SITE_9,
					MAP.FUNGAL_FOLLY,
					MAP.UNDERMINE,
					MAP.MYCOMANCER_CAVERN,
					MAP.ISLE_OF_DORN,
					MAP.KRIEGVALS_REST,
				},
				sym = gather(
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					213197,	-- Null Lotus
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414329, {	-- Crystallized Arathor's Spear
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
					MAP.THE_PROSCENIUM,
				},
				sym = gather(
					213610,	-- Crystalline Powder
					210808,	-- Arathor's Spear+
					210809,	-- Arathor's Spear++
					210810,	-- Arathor's Spear+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214605,	-- Crystallized Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414328, {	-- Crystallized Blessing Blossom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
				},
				sym = gather(
					213610,	-- Crystalline Powder
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214605,	-- Crystallized Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414326, {	-- Crystallized Luredrop
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.AZJ_KAHET,
					MAP.HALLOWFALL,
					MAP.NIGHTFALL_SANCTUM,
					MAP.THE_DREAD_PIT,
					MAP.ISLE_OF_DORN,
					MAP.SKITTERING_BREACH,
					MAP.ARCHIVAL_ASSAULT,
					MAP.UNDERMINE,
					MAP.MYCOMANCER_CAVERN,
					MAP.FUNGAL_FOLLY,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					213610,	-- Crystalline Powder
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214605,	-- Crystallized Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414325, {	-- Crystallized Mycobloom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.THE_RINGING_DEEPS,
					MAP.HALLOWFALL,
					MAP.AZJ_KAHET,
					MAP.THE_DREAD_PIT,
					MAP.THE_SINKHOLE,
					MAP.KRIEGVALS_REST,
					MAP.SKITTERING_BREACH,
					MAP.NIGHTFALL_SANCTUM,
					MAP.ARCHIVAL_ASSAULT,
					MAP.THE_PROSCENIUM,
					MAP.THE_WATERWORKS,
					MAP.UNDERMINE,
					MAP.FUNGAL_FOLLY,
					MAP.MYCOMANCER_CAVERN,
				},
				sym = gather(
					213610,	-- Crystalline Powder
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214605,	-- Crystallized Verdant Seed
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(414327, {	-- Crystallized Orbinid
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_RINGING_DEEPS,
					MAP.HALLOWFALL,
					MAP.ARCHIVAL_ASSAULT,
					MAP.MYCOMANCER_CAVERN,
					MAP.NIGHTFALL_SANCTUM,
					MAP.THE_SINKHOLE,
					MAP.ISLE_OF_DORN,
					MAP.FUNGAL_FOLLY,
					MAP.KRIEGVALS_REST,
					MAP.UNDERMINE,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					213610,	-- Crystalline Powder
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214605,	-- Crystallized Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414339, {	-- Irradiated Arathor's Spear
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
					MAP.THE_PROSCENIUM,
				},
				sym = gather(
					213613,	-- Leyline Residue
					210808,	-- Arathor's Spear+
					210809,	-- Arathor's Spear++
					210810,	-- Arathor's Spear+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414338, {	-- Irradiated Blessing Blossom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.HALLOWFALL,
				},
				sym = gather(
					213613,	-- Leyline Residue
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454079, {	-- Irradiated Blessing Blossom
				maps = { MAP.THE_RINGING_DEEPS },
				sym = gather(
					213613,	-- Leyline Residue
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454084, {	-- Irradiated Blessing Blossom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					213613,	-- Leyline Residue
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214597,	-- Irradiated Verdant Seed
					213197,	-- Null Lotus
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414336, {	-- Irradiated Luredrop
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.ISLE_OF_DORN,
					MAP.ARCHIVAL_ASSAULT,
					MAP.FUNGAL_FOLLY,
					MAP.HALLOWFALL,
				},
				sym = gather(
					213613,	-- Leyline Residue
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454008, {	-- Irradiated Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					213613,	-- Leyline Residue
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					214597,	-- Irradiated Verdant Seed
					224265	-- Deepgrove Rose
				),
			}),
			o(454053, {	-- Irradiated Luredrop
				maps = { MAP.AZJ_KAHET },
				sym = gather(
					213613,	-- Leyline Residue
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					214597,	-- Irradiated Verdant Seed
					224265	-- Deepgrove Rose
				),
			}),
			o(414335, {	-- Irradiated Mycobloom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.KRIEGVALS_REST,
					MAP.HALLOWFALL,
					MAP.ARCHIVAL_ASSAULT,
					MAP.THE_PROSCENIUM,
				},
				sym = gather(
					213613,	-- Leyline Residue
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214597,	-- Irradiated Verdant Seed
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454066, {	-- Irradiated Mycobloom
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.EXCAVATION_SITE_9,
				},
				sym = gather(
					213613,	-- Leyline Residue
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454069, {	-- Irradiated Mycobloom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					213613,	-- Leyline Residue
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454074, {	-- Irradiated Mycobloom
				maps = { MAP.AZJ_KAHET },
				sym = gather(
					213613,	-- Leyline Residue
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(414337, {	-- Irradiated Orbinid
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.AZJ_KAHET,
					MAP.HALLOWFALL,
					MAP.ARCHIVAL_ASSAULT,
					MAP.FUNGAL_FOLLY,
					MAP.KRIEGVALS_REST,
					MAP.EXCAVATION_SITE_9,
				},
				sym = gather(
					213613,	-- Leyline Residue
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214597,	-- Irradiated Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414316, {	-- Luredrop
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.ISLE_OF_DORN,
					MAP.THE_DREAD_PIT,
					MAP.UNDERMINE,
					MAP.FUNGAL_FOLLY,
					MAP.ARCHIVAL_ASSAULT,
					MAP.HALLOWFALL,
					MAP.AZJ_KAHET,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(440162, {	-- Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(440164, {	-- Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					214561,	-- Verdant Seed
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(452971, {	-- Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(452973, {	-- Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(452975, {	-- Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					214561,	-- Verdant Seed
					224835	-- Deepgrove Roots
				),
			}),
			o(452977, {	-- Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					214561,	-- Verdant Seed
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454010, {	-- Luredrop
				maps = {
					MAP.HALLOWFALL,
					MAP.NIGHTFALL_SANCTUM,
					MAP.SKITTERING_BREACH,
					MAP.MYCOMANCER_CAVERN,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454055, {	-- Luredrop
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_UNDERKEEP,
					MAP.TAK_RETHAN_ABYSS,
					MAP.HALLOWFALL,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414324, {	-- Lush Arathor's Spear
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
					MAP.THE_PROSCENIUM,
				},
				sym = gather(
					210808,	-- Arathor's Spear+
					210809,	-- Arathor's Spear++
					210810,	-- Arathor's Spear+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414323, {	-- Lush Blessing Blossom
				maps = { MAP.ISLE_OF_DORN },
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454080, {	-- Lush Blessing Blossom
				maps = { MAP.THE_RINGING_DEEPS },
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454085, {	-- Lush Blessing Blossom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414321, {	-- Lush Luredrop
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.ISLE_OF_DORN,
					MAP.THE_DREAD_PIT,
					MAP.FUNGAL_FOLLY,
					MAP.ARCHIVAL_ASSAULT,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454009, {	-- Lush Luredrop
				maps = {
					MAP.HALLOWFALL,
					MAP.NIGHTFALL_SANCTUM,
					MAP.SKITTERING_BREACH,
					MAP.MYCOMANCER_CAVERN,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454054, {	-- Lush Luredrop
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_UNDERKEEP,
					MAP.TAK_RETHAN_ABYSS,
					MAP.HALLOWFALL,
				},
				sym = gather(
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414320, {	-- Lush Mycobloom
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.ARCHIVAL_ASSAULT,
					MAP.FUNGAL_FOLLY,
					MAP.KRIEGVALS_REST,
					MAP.THE_DREAD_PIT,
					MAP.EXCAVATION_SITE_9,
					MAP.THE_WATERWORKS,
					MAP.SIDESTREET_SLUICE,
					MAP.UNDERMINE,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454062, {	-- Lush Mycobloom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.THE_PROSCENIUM,
					MAP.ARCHIVAL_ASSAULT,
					MAP.FUNGAL_FOLLY,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454070, {	-- Lush Mycobloom
				maps = {
					MAP.HALLOWFALL,
					MAP.THE_SINKHOLE,
					MAP.SKITTERING_BREACH,
					MAP.NIGHTFALL_SANCTUM,
					MAP.MYCOMANCER_CAVERN,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454075, {	-- Lush Mycobloom
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_UNDERKEEP,
					MAP.TAK_RETHAN_ABYSS,
					MAP.HALLOWFALL,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(414322, {	-- Lush Orbinid
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_RINGING_DEEPS,
					MAP.HALLOWFALL,
					MAP.ARCHIVAL_ASSAULT,
					MAP.THE_SINKHOLE,
					MAP.NIGHTFALL_SANCTUM,
					MAP.FUNGAL_FOLLY,
					MAP.MYCOMANCER_CAVERN,
					MAP.KRIEGVALS_REST,
					MAP.ISLE_OF_DORN,
					MAP.TAK_RETHAN_ABYSS,
					MAP.EXCAVATION_SITE_9,
					MAP.UNDERMINE,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(527489, {	-- Lush Phantom Bloom
				maps = {
					MAP.KARESH,
					MAP.KARESH_TAZAVESH,
				},
				timeline = { ADDED_11_2_0 },
				sym = gather(
					239690,	-- Phantom Bloom+
					239691,	-- Phantom Bloom++
					239692,	-- Phantom Bloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					240194,	-- K'areshi Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414315, {	-- Mycobloom
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.UNDERMINE,
					MAP.ISLE_OF_DORN,
					MAP.THE_DREAD_PIT,
					MAP.KRIEGVALS_REST,
					MAP.EXCAVATION_SITE_9,
					MAP.FUNGAL_FOLLY,
					MAP.ARCHIVAL_ASSAULT,
					MAP.HALLOWFALL,
					MAP.MYCOMANCER_CAVERN,
					MAP.AZJ_KAHET,
					MAP.THE_WATERWORKS,
					MAP.SIDESTREET_SLUICE,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(440200, {	-- Mycobloom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(440204, {	-- Mycobloom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454063, {	-- Mycobloom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.FUNGAL_FOLLY,
					MAP.ARCHIVAL_ASSAULT,
					MAP.THE_PROSCENIUM,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454071, {	-- Mycobloom
				maps = {
					MAP.HALLOWFALL,
					MAP.THE_SINKHOLE,
					MAP.SKITTERING_BREACH,
					MAP.NIGHTFALL_SANCTUM,
					MAP.MYCOMANCER_CAVERN,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454076, {	-- Mycobloom
				maps = {
					MAP.AZJ_KAHET,
					MAP.TAK_RETHAN_ABYSS,
					MAP.THE_UNDERKEEP,
					MAP.HALLOWFALL,
				},
				sym = gather(
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(414317, {	-- Orbinid
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_RINGING_DEEPS,
					MAP.HALLOWFALL,
					MAP.THE_SINKHOLE,
					MAP.FUNGAL_FOLLY,
					MAP.TAK_RETHAN_ABYSS,
					MAP.EXCAVATION_SITE_9,
					MAP.MYCOMANCER_CAVERN,
					MAP.KRIEGVALS_REST,
					MAP.NIGHTFALL_SANCTUM,
					MAP.ISLE_OF_DORN,
					MAP.UNDERMINE,
					MAP.ARCHIVAL_ASSAULT,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(452948, {	-- Orbinid
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(452958, {	-- Orbinid
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					210804,	-- Orbinid+++
					213197,	-- Null Lotus
					224835	-- Deepgrove Roots
				),
			}),
			o(452959, {	-- Orbinid
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197	-- Null Lotus
				),
			}),
			o(452964, {	-- Orbinid
				maps = { MAP.HALLOWFALL },
				sym = gather(
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					214561,	-- Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835	-- Deepgrove Roots
				),
			}),
			o(527488, {	-- Phantom Bloom
				maps = {
					MAP.KARESH,
					MAP.KARESH_TAZAVESH,
				},
				timeline = { ADDED_11_2_0 },
				sym = gather(
					239690,	-- Phantom Bloom+
					239691,	-- Phantom Bloom++
					239692,	-- Phantom Bloom+++
					224264,	-- Deepgrove Petal
					214561,	-- Verdant Seed
					240194,	-- K'areshi Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(423363, {	-- Sporefused Arathor's Spear
				maps = {
					MAP.HALLOWFALL,
					MAP.THE_RINGING_DEEPS,
				},
				sym = gather(
					213612,	-- Viridescent Spores
					210808,	-- Arathor's Spear+
					210809,	-- Arathor's Spear++
					210810,	-- Arathor's Spear+++
					213197,	-- Null Lotus
					224264,	-- Deepgrove Petal
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(423364, {	-- Sporefused Blessing Blossom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					213612,	-- Viridescent Spores
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					214595,	-- Sporefused Verdant Seed
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454077, {	-- Sporefused Blessing Blossom
				maps = { MAP.THE_RINGING_DEEPS },
				sym = gather(
					213612,	-- Viridescent Spores
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454082, {	-- Sporefused Blessing Blossom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					213612,	-- Viridescent Spores
					210805,	-- Blessing Blossom+
					210806,	-- Blessing Blossom++
					210807,	-- Blessing Blossom+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(423366, {	-- Sporefused Luredrop
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.NIGHTFALL_SANCTUM,
					MAP.ISLE_OF_DORN,
					MAP.THE_UNDERKEEP,
					MAP.THE_DREAD_PIT,
					MAP.SKITTERING_BREACH,
					MAP.MYCOMANCER_CAVERN,
					MAP.HALLOWFALL,
					MAP.UNDERMINE,
					MAP.THE_WATERWORKS,
					MAP.TAK_RETHAN_ABYSS,
				},
				sym = gather(
					213612,	-- Viridescent Spores
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454006, {	-- Sporefused Luredrop
				maps = { MAP.HALLOWFALL },
				sym = gather(
					213612,	-- Viridescent Spores
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454050, {	-- Sporefused Luredrop
				maps = {
					MAP.AZJ_KAHET,
					MAP.HALLOWFALL,
				},
				sym = gather(
					213612,	-- Viridescent Spores
					210799,	-- Luredrop+
					210800,	-- Luredrop++
					210801,	-- Luredrop+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(423367, {	-- Sporefused Mycobloom
				maps = {
					MAP.ISLE_OF_DORN,
					MAP.THE_SINKHOLE,
					MAP.MYCOMANCER_CAVERN,
					MAP.NIGHTFALL_SANCTUM,
					MAP.THE_DREAD_PIT,
					MAP.TAK_RETHAN_ABYSS,
					MAP.SKITTERING_BREACH,
					MAP.HALLOWFALL,
					MAP.THE_UNDERKEEP,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					213612,	-- Viridescent Spores
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214595,	-- Sporefused Verdant Seed
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454064, {	-- Sporefused Mycobloom
				maps = {
					MAP.THE_RINGING_DEEPS,
					MAP.UNDERMINE,
					MAP.SIDESTREET_SLUICE,
				},
				sym = gather(
					213612,	-- Viridescent Spores
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214595,	-- Sporefused Verdant Seed
					213197,	-- Null Lotus
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
			o(454067, {	-- Sporefused Mycobloom
				maps = { MAP.HALLOWFALL },
				sym = gather(
					213612,	-- Viridescent Spores
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(454072, {	-- Sporefused Mycobloom
				maps = {
					MAP.AZJ_KAHET,
					MAP.EXCAVATION_SITE_9,
					MAP.HALLOWFALL,
				},
				sym = gather(
					213612,	-- Viridescent Spores
					210796,	-- Mycobloom+
					210797,	-- Mycobloom++
					210798,	-- Mycobloom+++
					224264,	-- Deepgrove Petal
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					213197,	-- Null Lotus
					224265	-- Deepgrove Rose
				),
			}),
			o(423368, {	-- Sporefused Orbinid
				maps = {
					MAP.AZJ_KAHET,
					MAP.THE_RINGING_DEEPS,
					MAP.HALLOWFALL,
					MAP.MYCOMANCER_CAVERN,
					MAP.NIGHTFALL_SANCTUM,
					MAP.THE_SINKHOLE,
					MAP.ISLE_OF_DORN,
					MAP.TAK_RETHAN_ABYSS,
					MAP.UNDERMINE,
					MAP.EXCAVATION_SITE_9,
					MAP.THE_WATERWORKS,
				},
				sym = gather(
					213612,	-- Viridescent Spores
					210802,	-- Orbinid+
					210803,	-- Orbinid++
					210804,	-- Orbinid+++
					224264,	-- Deepgrove Petal
					213197,	-- Null Lotus
					214595,	-- Sporefused Verdant Seed
					224835,	-- Deepgrove Roots
					224265	-- Deepgrove Rose
				),
			}),
		}),
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.TWW.HERBALISM, 1 }}
		},{
			pn(96296),	-- Altered
			pn(96357),	-- Blossom Browser
			pn(96248),	-- Botany
			pn(96358),	-- Bountiful Harvests
			pn(96356),	-- Carnivorous Connoisseur
			pn(96297),	-- Crystallized
			pn(96247),	-- Cultivation
			pn(96355),	-- Fungus Forager
			pn(96294),	-- Irradiated
			pn(96246),	-- Mulching
			pn(96354),	-- Orbinid Observer
			pn(96298),	-- Overloading the Underground
			pn(96353),	-- Spear Scavenger
			pn(96295),	-- Sporefused
		})),
		n(QUESTS, sharedData({
			sharedDescription = "Requires 25 Skill.",
			provider = { "n", 219101 },	-- Akdan <Herbalism Trainer>
			coord = { 44.8, 69.3, DORNOGAL },
			isWeekly = true,
			groups = {
				i(224817),	-- Algari Herbalism Notes
			},
		},{
			q(82970),	-- A Bloom and A Blossom
			q(82962),	-- A handful of Luredrops
			q(82965),	-- Light and Shadow
			q(82916),	-- When Fungi Bloom
		})),
		filter(RECIPES, {
			description = "These are learned by specialization.",
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.TWW.HERBALISM, 1 }} }, {
				r(442990),	-- Empowered Mulch
				r(442989),	-- Imbued Mulch
				r(442988),	-- Magical Mulch
				r(438811),	-- Refine Herbs++
				r(438812),	-- Refine Herbs+++
			}),
		}),
		n(QUESTS, sharedData({
			provider = { "n", 219101 },	-- Akdan <Herbalism Trainer>
			coord = { 44.8, 69.4, DORNOGAL },
			isWeekly = true,
			maxReputation = { FACTION_ARTISANS_CONSORTIUM_DRAGON_ISLES_BRANCH, 5 },
			groups = {
				i(224817),	-- Algari Herbalist's Notes
			},
		},{
			q(82965),	-- Light and Shadow
			q(82958),	-- Little Blessings
		})),
		n(QUESTS, {
			q(91451, {	-- Stalk Market
				description = "Obtained the first time you harvest Phantom Bloom.",
				providers = {
					{ "o", 527489 },	-- Lush Phantom Bloom
					{ "o", 527488 },	-- Phantom Bloom
				},
				timeline = { ADDED_11_2_0 },
				groups = { i(246582) },	-- Inscrutable Flora (QS!)
			}),
		}),
		n(TREASURES, {
			o(455993, {	-- Ancient Flower
				coord = { 57.5, 61.5, ISLE_OF_DORN },
				questID = 83874,
				groups = {
					i(226300),	-- Ancient Flower
				},
			}),
			o(455989, {	-- Arathi Garden Trowel
				coord = { 47.7, 63.3, HALLOWFALL },
				questID = 83878,
				groups = {
					i(226304),	-- Arathi Garden Trowel
				},
			}),
			o(455988, {	-- Arathi Herb Pruner
				coord = { 36.0, 55.0, HALLOWFALL },
				questID = 83879,
				groups = {
					i(226305),	-- Arathi Herb Pruner
				},
			}),
			o(455992, {	-- Dornogal Gardening Scythe
				coord = { 59.2, 23.5, DORNOGAL },
				questID = 83875,
				groups = {
					i(226301),	-- Dornogal Gardening Scythe
				},
			}),
			o(455991, {	-- Earthen Digging Fork
				coord = { 48.2, 35.0, THE_RINGING_DEEPS },
				questID = 83876,
				groups = {
					i(226302),	-- Earthen Digging Fork
				},
			}),
			o(455990, {	-- Fungarian Slicer's Knife
				coord = { 52.8, 65.8, THE_RINGING_DEEPS },
				questID = 83877,
				groups = {
					i(226303),	-- Fungarian Slicer's Knife
				},
			}),
			o(455986, {	-- Tunneler's Shovel
				coord = { 46.8, 16.1, NERUBAR },
				questID = 83881,
				groups = {
					i(226307),	-- Tunneler's Shovel
				},
			}),
			o(455987, {	-- Web-Entangled Lotus
				coord = { 54.6, 20.9, NERUBAR },
				questID = 83880,
				groups = {
					i(226306),	-- Web-Entangled Lotus
				},
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.TWW.HERBALISM),
			},
		},{
			i(224817),	-- Algari Herbalism Notes
			q(83729, {	-- TWW Inscription Order: Herbalism
				name = "TWW Inscription Order: Herbalism",
				description = "Requires a crafting order from Inscription.",
				provider = { "i", 222552 },	-- Algari Treatise on Herbalism
			}),
			q(81416, {	-- TWW Weekly Herbalism Knowledgepoint #1
				name = "TWW Weekly Herbalism Knowledgepoint #1",
				provider = { "i", 224264 },	-- Deepgrove Petal
			}),
			q(81417, {	-- TWW Weekly Herbalism Knowledgepoint #2
				name = "TWW Weekly Herbalism Knowledgepoint #2",
				provider = { "i", 224264 },	-- Deepgrove Petal
			}),
			q(81418, {	-- TWW Weekly Herbalism Knowledgepoint #3
				name = "TWW Weekly Herbalism Knowledgepoint #3",
				provider = { "i", 224264 },	-- Deepgrove Petal
			}),
			q(81419, {	-- TWW Weekly Herbalism Knowledgepoint #4
				name = "TWW Weekly Herbalism Knowledgepoint #4",
				provider = { "i", 224264 },	-- Deepgrove Petal
			}),
			q(81420, {	-- TWW Weekly Herbalism Knowledgepoint #5
				name = "TWW Weekly Herbalism Knowledgepoint #5",
				provider = { "i", 224264 },	-- Deepgrove Petal
			}),
			q(81421, {	-- TWW Weekly Herbalism Knowledgepoint #6
				name = "TWW Weekly Herbalism Knowledgepoint #6",
				provider = { "i", 224265 },	-- Deepgrove Rose
			}),
		})),
	}),
	expansion(EXPANSION.MID, {
		n(ACHIEVEMENTS, {
			ach(42793, {	-- Herbalism at Midnight
				i(264003),	-- Midnight Herbalist's Shop Sign (DECOR!)
			}),
			ach(62247),	-- Herbalism-on-Demand
			ach(62250, {	-- Dedicated to the Craft: Herbalism
				-- Meta Achievement
				sym = {{"meta_achievement",
					42793,	-- Herbalism at Midnight
					62247,	-- Herbalism-on-Demand
				}},
				groups = {
					title(751),	-- Thalassian Herbalist <Name>
				},
			}),
		}),
		n(GATHERING_HEADER, {
			o(516936, {	-- Argentleaf
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.ATAL_AMAN,
					MAP.PARHELION_PLAZA,
					MAP.COLLEGIATE_CALAMITY,
					MAP.THE_GRUDGE_PIT,
					MAP.THE_DARKWAY,
					MAP.THE_GULF_OF_MEMORY,
					MAP.GNARLDOR_ISLE,
					MAP.MIDNIGHT.SILVERMOON_CITY,
				},
				sym = gather(
					236776,	-- Argentleaf+
					237497,	-- Resilient Seed
					236777,	-- Argentleaf++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516935, {	-- Azeroot
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.ATAL_AMAN,
					MAP.COLLEGIATE_CALAMITY,
					MAP.THE_GRUDGE_PIT,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_RING_OF_GLORY,
					MAP.GNARLDOR_ISLE,
					MAP.PARHELION_PLAZA,
					MAP.MIDNIGHT.SILVERMOON_CITY,
				},
				sym = gather(
					236774,	-- Azeroot+
					237497,	-- Resilient Seed
					236775,	-- Azeroot++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(660380, {	-- Cursed Argentleaf
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					236776,	-- Argentleaf+
					236777,	-- Argentleaf++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(660381, {	-- Cursed Azeroot
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(660385, {	-- Cursed Mana Lily
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					236780,	-- Nocturnal Lotus
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(660387, {	-- Cursed Sanguithorn
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					236770,	-- Sanguithorn+
					236771,	-- Sanguithorn++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(660388, {	-- Cursed Tranquility Bloom
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					236761,	-- Tranquility Bloom+
					236767,	-- Tranquility Bloom++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516964, {	-- Lightfused Argentleaf
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.COLLEGIATE_CALAMITY,
					MAP.PARHELION_PLAZA,
					MAP.MIDNIGHT.SILVERMOON_CITY,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236776,	-- Argentleaf+
					236777,	-- Argentleaf++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					237498,	-- Glowing Resilient Seed
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516965, {	-- Lightfused Azeroot
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.PARHELION_PLAZA,
					MAP.COLLEGIATE_CALAMITY,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.SILVERMOON_CITY,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					237498,	-- Glowing Resilient Seed
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516963, {	-- Lightfused Mana Lily
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					237498,	-- Glowing Resilient Seed
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516966, {	-- Lightfused Sanguithorn
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.MIDNIGHT.HARANDAR,
					MAP.PARHELION_PLAZA,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.COLLEGIATE_CALAMITY,
				},
				sym = gather(
					236770,	-- Sanguithorn+
					236771,	-- Sanguithorn++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237498,	-- Glowing Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516967, {	-- Lightfused Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.SILVERMOON_CITY,
					MAP.PARHELION_PLAZA,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					236767,	-- Tranquility Bloom++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					237498,	-- Glowing Resilient Seed
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516985, {	-- Lush Argentleaf
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.COLLEGIATE_CALAMITY,
					MAP.THE_GRUDGE_PIT,
					MAP.THE_GULF_OF_MEMORY,
					MAP.PARHELION_PLAZA,
					MAP.GNARLDOR_ISLE,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.SILVERMOON_CITY,
				},
				sym = gather(
					236776,	-- Argentleaf+
					236777,	-- Argentleaf++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516986, {	-- Lush Azeroot
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.COLLEGIATE_CALAMITY,
					MAP.PARHELION_PLAZA,
					MAP.THE_GRUDGE_PIT,
					MAP.THE_GULF_OF_MEMORY,
					MAP.MIDNIGHT.SILVERMOON_CITY,
					MAP.GNARLDOR_ISLE,
					MAP.THE_RING_OF_GLORY,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516984, {	-- Lush Mana Lily
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_GRUDGE_PIT,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516987, {	-- Lush Sanguithorn
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.PARHELION_PLAZA,
					MAP.THE_GULF_OF_MEMORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.COLLEGIATE_CALAMITY,
				},
				sym = gather(
					236770,	-- Sanguithorn+
					236771,	-- Sanguithorn++
					237497,	-- Resilient Seed
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516988, {	-- Lush Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.ATAL_AMAN,
					MAP.GNARLDOR_ISLE,
					MAP.THE_GULF_OF_MEMORY,
					MAP.MIDNIGHT.SILVERMOON_CITY,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.PARHELION_PLAZA,
					MAP.THE_DARKWAY,
					MAP.THE_GRUDGE_PIT,
					MAP.COLLEGIATE_CALAMITY,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					236767,	-- Tranquility Bloom++
					237497,	-- Resilient Seed
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516937, {	-- Mana Lily
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.THE_GRUDGE_PIT,
					MAP.MIDNIGHT.SILVERMOON_CITY,
				},
				sym = gather(
					236778,	-- Mana Lily+
					237497,	-- Resilient Seed
					236779,	-- Mana Lily++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516976, {	-- Primal Argentleaf
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_GULF_OF_MEMORY,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					236776,	-- Argentleaf+
					236777,	-- Argentleaf++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					237500,	-- Primal Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516975, {	-- Primal Azeroot
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_GRUDGE_PIT,
					MAP.THE_GULF_OF_MEMORY,
				},
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					237500,	-- Primal Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516977, {	-- Primal Mana Lily
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237500,	-- Primal Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516974, {	-- Primal Sanguithorn
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_GULF_OF_MEMORY,
				},
				sym = gather(
					236770,	-- Sanguithorn+
					236771,	-- Sanguithorn++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237500,	-- Primal Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516973, {	-- Primal Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					236767,	-- Tranquility Bloom++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237500,	-- Primal Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516934, {	-- Sanguithorn
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.PARHELION_PLAZA,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.COLLEGIATE_CALAMITY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.SILVERMOON_CITY,
				},
				sym = gather(
					236770,	-- Sanguithorn+
					237497,	-- Resilient Seed
					236771,	-- Sanguithorn++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516932, {	-- Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.PARHELION_PLAZA,
					MAP.GNARLDOR_ISLE,
					MAP.MIDNIGHT.SILVERMOON_CITY,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_DARKWAY,
					MAP.THE_RING_OF_GLORY,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.COLLEGIATE_CALAMITY,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					237497,	-- Resilient Seed
					236767,	-- Tranquility Bloom++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612101, {	-- Transplanted Argentleaf
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					236776,	-- Argentleaf+
					237497,	-- Resilient Seed
					236777,	-- Argentleaf++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612104, {	-- Transplanted Azeroot
				maps = { MAP.MIDNIGHT.VOIDSTORM },
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612111, {	-- Transplanted Lush Argentleaf
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					236776,	-- Argentleaf+
					236777,	-- Argentleaf++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612114, {	-- Transplanted Lush Azeroot
				maps = { MAP.MIDNIGHT.VOIDSTORM },
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612113, {	-- Transplanted Lush Mana Lily
				maps = { MAP.MIDNIGHT.VOIDSTORM },
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612115, {	-- Transplanted Lush Sanguithorn
				maps = { MAP.MIDNIGHT.VOIDSTORM },
				sym = gather(
					236770,	-- Sanguithorn+
					237497,	-- Resilient Seed
					236771,	-- Sanguithorn++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612112, {	-- Transplanted Lush Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					236767,	-- Tranquility Bloom++
					237497,	-- Resilient Seed
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					236780,	-- Nocturnal Lotus
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612103, {	-- Transplanted Mana Lily
				maps = { MAP.MIDNIGHT.VOIDSTORM },
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					237497,	-- Resilient Seed
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612105, {	-- Transplanted Sanguithorn
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					236770,	-- Sanguithorn+
					237497,	-- Resilient Seed
					236771,	-- Sanguithorn++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(612102, {	-- Transplanted Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					237497,	-- Resilient Seed
					236767,	-- Tranquility Bloom++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516982, {	-- Voidbound Argentleaf
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.SHADOWGUARD_POINT,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
				},
				sym = gather(
					236776,	-- Argentleaf+
					236777,	-- Argentleaf++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516981, {	-- Voidbound Azeroot
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
				},
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516983, {	-- Voidbound Mana Lily
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
				},
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516980, {	-- Voidbound Sanguithorn
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					236770,	-- Sanguithorn+
					236771,	-- Sanguithorn++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516979, {	-- Voidbound Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					236767,	-- Tranquility Bloom++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516971, {	-- Wild Argentleaf
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.ATAL_AMAN,
					MAP.GNARLDOR_ISLE,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					236776,	-- Argentleaf+
					236777,	-- Argentleaf++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237499,	-- Wild Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516970, {	-- Wild Azeroot
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.GNARLDOR_ISLE,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
				},
				sym = gather(
					236774,	-- Azeroot+
					236775,	-- Azeroot++
					236780,	-- Nocturnal Lotus
					238465,	-- Thalassian Phoenix Plume
					238467,	-- Thalassian Phoenix Ember
					237499,	-- Wild Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516972, {	-- Wild Mana Lily
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.THE_RING_OF_GLORY,
				},
				sym = gather(
					236778,	-- Mana Lily+
					236779,	-- Mana Lily++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237499,	-- Wild Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516969, {	-- Wild Sanguithorn
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
				},
				sym = gather(
					236770,	-- Sanguithorn+
					236771,	-- Sanguithorn++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237499,	-- Wild Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
			o(516968, {	-- Wild Tranquility Bloom
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
				},
				sym = gather(
					236761,	-- Tranquility Bloom+
					236767,	-- Tranquility Bloom++
					238465,	-- Thalassian Phoenix Plume
					236780,	-- Nocturnal Lotus
					238467,	-- Thalassian Phoenix Ember
					237499,	-- Wild Resilient Seed
					238466	-- Thalassian Phoenix Tail
				),
			}),
		}),
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.MID.HERBALISM, 1 }}
		},{
			pn(104480),	-- Bloom Bringer
			pn(104421),	-- Botany
			pn(104481),	-- Bountiful Harvests
			pn(104419),	-- Cultivation
			pn(104706),	-- Lightfused
			pn(104476),	-- Lily Looter
			pn(104707),	-- Midnight Overload
			pn(104420),	-- Mulching
			pn(104704),	-- Primal
			pn(104478),	-- Root Rummager
			pn(104477),	-- Silver Searcher
			pn(104479),	-- Thorn Thresher
			pn(104703),	-- Voidbound
			pn(104705),	-- Wild
		})),
		n(QUESTS, sharedData({
			sharedDescription = "Requires 25 Skill.",
			provider = { "n", 243355 },	-- Botanist Nathera <Herbalism Trainer>
			coord = { 48.3, 51.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			isWeekly = true,
			groups = {
				i(263462),	-- Thalassian Herbalist's Notes
			},
		},{
			q(93701),	-- Brittle and Brilliant
			q(93700),	-- Experience Tranquility
			q(93702),	-- The Root of Life
			q(93703),	-- Sin'dorei Vices
			q(93704),	-- Traditional Harvests
		})),
		filter(RECIPES, {
			description = "These are learned by specialization.",
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.MID.HERBALISM, 1 }} }, {
				r(1221181),	-- Empowered Mulch
				r(1221172),	-- Green Thumb
				r(1221180),	-- Imbued Mulch
				r(1221179),	-- Magical Mulch
				r(1223014),	-- Overload Infused Herb
			}),
		}),
		n(TREASURES, {
			o(525974, {	-- A Spade
				coord = { 64.2, 30.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				questID = 89158,
				groups = { i(238472) },	-- A Spade
			}),
			o(525970, {	-- Bloomed Bud
				coord = { 38.3, 67.0, MAP.MIDNIGHT.HARANDAR },
				questID = 89162,
				groups = {
					i(238468),	-- Bloomed Bud
				},
			}),
			o(525975, {	-- Harvester's Sickle
				coord = { 76.1, 51.1, MAP.MIDNIGHT.HARANDAR },
				questID = 89157,
				groups = {
					i(238473),	-- Harvester's Sickle
				},
			}),
			o(525973, {	-- Lightbloom Root
				coord = { 36.7, 25.1, MAP.MIDNIGHT.HARANDAR },
				questID = 89159,
				groups = {
					i(238471),	-- Lightbloom Root
				},
			}),
			o(525976, {	-- Peculiar Lotus
				coord = { 34.7, 57.0, MAP.MIDNIGHT.VOIDSTORM },
				questID = 89156,
				groups = {
					i(238474),	-- Peculiar Lotus
				},
			}),
			o(525977, {	-- Planting Shovel
				coord = { 51.1, 55.7, MAP.MIDNIGHT.HARANDAR },
				questID = 89155,
				groups = {
					i(238475),	-- Planting Shovel
				},
			}),
			o(525972, {	-- Simple Leaf Pruners
				coord = { 49.0, 75.9, MAP.MIDNIGHT.SILVERMOON_CITY },
				questID = 89160,
				groups = {
					i(238470),	-- Simple Leaf Pruners
				},
			}),
			o(525971, {	-- Sweeping Harvester's Scythe
				coord = { 41.9, 46.0, MAP.MIDNIGHT.ZULAMAN},
				questID = 89161,
				groups = {
					i(238469),	-- Sweeping Harvester's Scythe
				},
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.MID.HERBALISM),
			},
		},{
			q(95130, {	-- MID Inscription Order: Herbalism
				name = "MID Inscription Order: Herbalism",
				description = "Requires a crafting order from Inscription.",
				provider = { "i", 245761 },	-- Thalassian Treatise on Herbalism
			}),
			q(81425, {	-- Midnight Weekly Herbalism Knowledgepoint #1
				name = "Midnight Weekly Herbalism Knowledgepoint #1",
				provider = { "i", 238465 },	-- Thalassian Phoenix Plume
			}),
			q(81426, {	-- Midnight Weekly Herbalism Knowledgepoint #2
				name = "Midnight Weekly Herbalism Knowledgepoint #2",
				provider = { "i", 238465 },	-- Thalassian Phoenix Plume
			}),
			q(81427, {	-- Midnight Weekly Herbalism Knowledgepoint #3
				name = "Midnight Weekly Herbalism Knowledgepoint #3",
				provider = { "i", 238465 },	-- Thalassian Phoenix Plume
			}),
			q(81428, {	-- Midnight Weekly Herbalism Knowledgepoint #4
				name = "Midnight Weekly Herbalism Knowledgepoint #4",
				provider = { "i", 238465 },	-- Thalassian Phoenix Plume
			}),
			q(81429, {	-- Midnight Weekly Herbalism Knowledgepoint #5
				name = "Midnight Weekly Herbalism Knowledgepoint #5",
				provider = { "i", 238465 },	-- Thalassian Phoenix Plume
			}),
			q(81430, {	-- Midnight Weekly Herbalism Knowledgepoint #6
				name = "Midnight Weekly Herbalism Knowledgepoint #6",
				provider = { "i", 238466 },	-- Thalassian Phoenix Tail
			}),
		})),
	}),
})));
