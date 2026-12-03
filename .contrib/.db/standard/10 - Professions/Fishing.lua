root(ROOTS.Professions, prof(FISHING, bubbleDownSelf({ requireSkill = FISHING }, {
	n(ACHIEVEMENTS, {
		applyclassicphase(WRATH_PHASE_ONE, ach(1516, {	-- Accomplished Angler
			-- Meta Achievement
			sym = {{"meta_achievement",
				1561,		-- 1000 Fish
				1243,		-- Fish Don't Leave Footprints
				130,		-- Grand Master Fisherman / Northrend Fisherman
				306,		-- Master Angler of Azeroth
				726,		-- Mr. Pinchy's Magical Crawdad Box
				1517,		-- Northrend Angler
				905,		-- Old Man Barlowned
				878,		-- One That Didn't Get Away
				1225,		-- Outland Angler
				2096,		-- The Coin Master
				150,		-- The Fishing Diplomat
				144,		-- The Lurker Above
				153,		-- The Old Gnome and the Sea
				1257,		-- The Scavenger
			}},
			timeline = { ADDED_3_0_3 },
			groups = {
				title(51),	-- Salty <Name>
			},
		})),
		ach(1556, {	-- 25 Fish
			timeline = { ADDED_3_0_2 },
			rank = 25,
		}),
		ach(1557, {	-- 50 Fish
			timeline = { ADDED_3_0_2 },
			rank = 50,
		}),
		ach(1558, {	-- 100 Fish
			timeline = { ADDED_3_0_2 },
			rank = 100,
		}),
		ach(1559, {	-- 250 Fish
			timeline = { ADDED_3_0_2 },
			rank = 250,
		}),
		ach(1560, {	-- 500 Fish
			timeline = { ADDED_3_0_2 },
			rank = 500,
		}),
		ach(1561, {	-- 1000 Fish
			timeline = { ADDED_3_0_2 },
			rank = 1000,
		}),
		ach(1243, {	-- Fish Don't Leave Footprints
			-- #if BEFORE WRATH
			timeline = { ADDED_2_3_0 },
			spellID = 43308,	-- Find Fish
			-- #else
			timeline = { ADDED_3_0_2 },
			-- #endif
		}),
		ach(878, {	-- One That Didn't Get Away (automated)
			-- #IF ANYCLASSIC
			providers = {
				{ "i", 6295 },	-- 15 Pound Mud Snapper
				{ "i", 13913 },	-- 22 Pound Lobster
				{ "i", 13905 },	-- 29 Pound Salmon
				{ "i", 6364 },	-- 32 Pound Catfish
				{ "i", 13887 },	-- 52 Pound Redgill
				{ "i", 13880 },	-- 68 Pound Grouper
				{ "i", 13917 },	-- 103 Pound Mightfish
				-- #if AFTER WRATH
				{ "i", 44703 },	-- Dark Herring
				-- #endif
				{ "i", 19808 },	-- Rockhide Strongfish
				{ "i", 6360 },	-- Steelscale Crushfish
			},
			-- #ENDIF
			timeline = { ADDED_3_0_2 },	-- NOTE: Players didn't actually get credit for this... Sigh.
		}),
		ach(5478, {	-- The Limnologist
			-- sym = {{ "achievement_criteria" }},
			timeline = { ADDED_4_0_3_LAUNCH },
		}),
		ach(5479, {	-- The Oceanographer
			-- sym = {{ "achievement_criteria" }},
			timeline = { ADDED_4_0_3_LAUNCH },
		}),
		ach(153, {	-- The Old Gnome and the Sea
			timeline = { ADDED_3_0_2 },
			_noautomation = true,
		}),
		ach(1257, {	-- The Scavenger
			timeline = { ADDED_3_0_2 },
			groups = {
				crit(3873, {	-- Bloodsail Wreckage
					provider = { "o", 180901 },	-- Bloodsail Wreckage
					maps = {
						-- #if AFTER CATA
						THE_CAPE_OF_STRANGLETHORN,
						NORTHERN_STRANGLETHORN,
						-- #else
						STRANGLETHORN_VALE,
						-- #endif
					},
				}),
				crit(3876, {	-- Floating Wreckage
					provider = { "o", 180751 },	-- Floating Wreckage
					maps = {
						-- #if AFTER CATA
						BLASTED_LANDS,
						EASTERN_PLAGUELANDS,
						SWAMP_OF_SORROWS,
						TANARIS,
						THOUSAND_NEEDLES,
						-- #else
						AZSHARA,
						FERALAS,
						TANARIS,
						-- #endif
					},
				}),
				crit(3874, {	-- Schooner Wreckage
					provider = { "o", 180662 },	-- Schooner Wreckage
					maps = {
						-- #if AFTER CATA
						ARATHI_HIGHLANDS,
						ASHENVALE,
						-- #endif
						HILLSBRAD_FOOTHILLS,
						STONETALON_MOUNTAINS,
						WETLANDS,
					},
				}),
				crit(3872, {	-- Steam Pump Flotsam
					provider = { "o", 182952 },	-- Steam Pump Flotsam
					maps = { ZANGARMARSH },
				}),
				crit(3875, {	-- Waterlogged Wreckage
					provider = { "o", 180685 },	-- Waterlogged Wreckage
					maps = {
						-- #if AFTER CATA
						DESOLACE,
						DUSTWALLOW_MARSH,
						FERALAS,
						WESTERN_PLAGUELANDS,
						-- #else
						ALTERAC_MOUNTAINS,
						ARATHI_HIGHLANDS,
						DESOLACE,
						DUSTWALLOW_MARSH,
						STRANGLETHORN_VALE,
						-- #endif
					},
				}),
			},
		}),
		applyclassicphase(WRATH_PHASE_ONE, ach(3218, {	-- Turtles All the Way Down
			provider = { "i", 46109 },	-- Sea Turtle
			timeline = { ADDED_3_0_3 },
		})),
	}),
	expansion(EXPANSION.CLASSIC, {
		ach(126, {	-- Journeyman Fisherman
			-- #if NOT ANYCLASSIC
			timeline = { ADDED_3_0_2 },
			-- #endif
		}),
		ach(127, {	-- Expert Fisherman
			-- #if NOT ANYCLASSIC
			timeline = { ADDED_3_0_2 },
			-- #endif
		}),
		ach(128, {	-- Artisan Fisherman
			-- #if NOT ANYCLASSIC
			timeline = { ADDED_3_0_2 },
			-- #endif
		}),
		ach(150, {	-- The Fishing Diplomat
			timeline = { ADDED_3_0_2 },
			maps = { ORGRIMMAR, STORMWIND_CITY },
		}),
		n(GATHERING_HEADER, {
			o(180683, {	-- Firefin Snapper School
				maps = {
					ARATHI_HIGHLANDS,
					ASHENVALE,
					AZSHARA,
					BLASTED_LANDS,
					DARKSHORE,
					DESOLACE,
					DUSTWALLOW_MARSH,
					FERALAS,
					HILLSBRAD_FOOTHILLS,
					SILVERPINE_FOREST,
					SWAMP_OF_SORROWS,
					TANARIS,
					-- #if BEFORE 4.0.3
					THE_BARRENS,
					-- #else
					NORTHERN_BARRENS,
					SOUTHERN_BARRENS,
					THOUSAND_NEEDLES,
					-- #endif
					THE_HINTERLANDS,
					WESTFALL,
					WETLANDS,
				},
				sym = gather({
					6359,	-- Firefin Snapper
					21150,	-- Iron Bound Trunk
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
				}),
			}),
			-- These Firefin Snapper school IDs needs to be confirmed in game.
			o(180657, {	-- Firefin Snapper School 2
				sym = gather(6359),	-- Firefin Snapper
			}),
			o(180752, {	-- Firefin Snapper School 4
				sym = gather(6359),	-- Firefin Snapper
			}),
			o(180902, {	-- Firefin Snapper School 5
				sym = gather(6359),	-- Firefin Snapper
			}),
			o(180684, {	-- Greater Sagefish School
				maps = {
					-- #if BEFORE 4.0.3
					ALTERAC_MOUNTAINS,
					STRANGLETHORN_VALE,
					-- #else
					ARATHI_HIGHLANDS,
					BLASTED_LANDS,
					DESOLACE,
					DUSTWALLOW_MARSH,
					EASTERN_PLAGUELANDS,
					FERALAS,
					MOONGLADE,
					STONETALON_MOUNTAINS,
					THE_HINTERLANDS,
					UNGORO_CRATER,
					WESTERN_PLAGUELANDS,
					-- #endif
				},
				sym = gather({
					21153,	-- Raw Greater Sagefish
					21150,	-- Iron Bound Trunk
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
				}),
			}),
			o(216761, {	-- Mixed Ocean School
				maps = {
					NORTHERN_STRANGLETHORN,
					THE_CAPE_OF_STRANGLETHORN,
				},
				timeline = { ADDED_5_1_0 },
				sym = gather(
					6359,	-- Firefin Snapper
					21150,	-- Iron Bound Trunk
					6358,	-- Oily Blackmouth
					21151,	-- Rumsey Rum Black Label
					3820	-- Stranglekelp
				),
			}),
			o(180682, {	-- Oily Blackmouth School
				maps = {
					ARATHI_HIGHLANDS,
					ASHENVALE,
					AZSHARA,
					BLASTED_LANDS,
					DARKSHORE,
					DESOLACE,
					DUSTWALLOW_MARSH,
					FERALAS,
					HILLSBRAD_FOOTHILLS,
					SILVERPINE_FOREST,
					SWAMP_OF_SORROWS,
					TANARIS,
					-- #if BEFORE 4.0.3
					THE_BARRENS,
					-- #else
					NORTHERN_BARRENS,
					SOUTHERN_BARRENS,
					THOUSAND_NEEDLES,
					-- #endif
					THE_HINTERLANDS,
					WESTFALL,
					WETLANDS,
				},
				sym = gather({
					6358,	-- Oily Blackmouth
					21150,	-- Iron Bound Trunk
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
				}),
			}),
			-- The following pre-5.1.0 Sagefish school IDs needs to be confirmed in game.
			o(180656, {	-- Sagefish School
				-- #if BEFORE 4.0.3
				coord = { 50.0, 40.0, STONETALON_MOUNTAINS },	-- Mirkfallon Lake
				-- #endif
				timeline = { REMOVED_5_1_0 },
				sym = gather(
					21071,	-- Raw Sagefish
					21151	-- Rumsey Rum Black Label
				),
			}),
			o(180663, {	-- Sagefish School
				-- #if BEFORE 4.0.3
				coord = { 50.0, 40.0, STONETALON_MOUNTAINS },	-- Mirkfallon Lake
				-- #endif
				timeline = { REMOVED_5_1_0 },
				sym = gather(
					21071,	-- Raw Sagefish
					21151	-- Rumsey Rum Black Label
				),
			}),
			o(216764, {	-- Sagefish School
				maps = {
					ASHENVALE,
					HILLSBRAD_FOOTHILLS,
					LOCH_MODAN,
					SILVERPINE_FOREST,
					DUSKWOOD,
					REDRIDGE_MOUNTAINS,
					WETLANDS,
				},
				timeline = { ADDED_5_1_0 },
				sym = gather(
					21071,	-- Raw Sagefish
					21151,	-- Rumsey Rum Black Label
					3820,	-- Stranglekelp
					21113	-- Watertight Trunk
				),
			}),
			o(180658, {	-- School of Deviate Fish
				coords = {
					-- #if AFTER 4.0.3
					{ 56.0, 80.6, NORTHERN_BARRENS },	-- The Stagnant Oasis
					{ 39.9, 74.9, NORTHERN_BARRENS },	-- Lushwater Oasis
					{ 37.3, 45.9, NORTHERN_BARRENS },	-- The Forgotten Oasis
					-- #else
					{ 56.0, 43.0, THE_BARRENS },	-- The Stagnant Oasis
					{ 46.0, 38.0, THE_BARRENS },	-- Lushwater Oasis
					{ 45.0, 22.0, THE_BARRENS },	-- The Forgotten Oasis
					-- #endif
				},
				sym = gather({
					6522,	-- Deviate Fish
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
					20708,	-- Tightly Sealed Trunk
				}),
			}),
			o(180712, {	-- Stonescale Eel Swarm
				maps = {
					TANARIS,
					-- #if BEFORE 4.0.3
					AZSHARA,
					FERALAS,
					THE_HINTERLANDS,
					STRANGLETHORN_VALE,
					-- #else
					BLASTED_LANDS,
					SWAMP_OF_SORROWS,
					-- #endif
				},
				sym = gather({
					13422,	-- Stonescale Eel
					21228,	-- Mithril Bound Trunk
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
				}),
			}),
			-- Wreckages:
			o(180901, {	-- Bloodsail Wreckage
				maps = {
					-- #if AFTER 4.0.3
					NORTHERN_STRANGLETHORN,
					THE_CAPE_OF_STRANGLETHORN,
					-- #else
					STRANGLETHORN_VALE,
					-- #endif
				},
				sym = gather({
					21150,	-- Iron Bound Trunk
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
				}),
			}),
			o(180655, {	-- Floating Debris
				maps = {
					DARKSHORE,
					DUSKWOOD,
					REDRIDGE_MOUNTAINS,
					SILVERPINE_FOREST,
					WESTFALL,
					-- #if BEFORE 4.0.3
					THE_BARRENS,
					-- #else
					AZSHARA,
					NORTHERN_BARRENS,
					-- #endif
				},
				sym = gather({
					21151,	-- Rumsey Rum Black Label
					20709,	-- Rumsey Rum Light
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
					20708,	-- Tightly Sealed Trunk
				}),
			}),
			o(180751, {	-- Floating Wreckage
				maps = {
					BLASTED_LANDS,
					EASTERN_PLAGUELANDS,
					SWAMP_OF_SORROWS,
					TANARIS,
					-- #if AFTER 4.0.3
					THOUSAND_NEEDLES,
					-- #endif
				},
				sym = gather({
					21228,	-- Mithril Bound Trunk
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
				}),
			}),
			o(180662, {	-- Schooner Wreckage / Pre WotLK: Floating Wreckage
				maps = {
					ASHENVALE,
					HILLSBRAD_FOOTHILLS,
					STONETALON_MOUNTAINS,
					WETLANDS,
				},
				sym = gather({
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
					21113,	-- Watertight Trunk
				}),
			}),
			o(180685, {	-- Waterlogged Wreckage / Pre WotLK: Floating Wreckage
				maps = {
					TANARIS,
					-- #if BEFORE 4.0.3
					STRANGLETHORN_VALE,
					-- #else
					DESOLACE,
					DUSTWALLOW_MARSH,
					FERALAS,
					WESTERN_PLAGUELANDS,
					-- #endif
				},
				sym = gather({
					-- #if AFTER CATA
					21164,	-- Bloated Rockscale Cod
					-- #endif
					21150,	-- Iron Bound Trunk
					21151,	-- Rumsey Rum Black Label
					-- #if AFTER CATA
					3820,	-- Stranglekelp
					-- #endif
				}),
			}),
		}),
	}),
	applyclassicphase(TBC_PHASE_ONE, expansion(EXPANSION.TBC, {
		timeline = {
			-- #if NOT ANYCLASSIC
			ADDED_3_0_2,
			-- #else
			ADDED_2_0_5,
			-- #endif
		},
		groups = {
			ach(129),	-- Master Fisherman / Outland Fisherman
			ach(1225, {	-- Outland Angler
				maps = { NAGRAND, TEROKKAR_FOREST, ZANGARMARSH },
				timeline = { ADDED_3_0_2 },
			}),
			n(GATHERING_HEADER, {
				o(182959, {	-- Bluefish School
					maps = { NAGRAND },
					sym = gather(
						27437,	-- Icefin Bluefish
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27442,	-- Goldenscale Vendorfish
						27515,	-- Huge Spotted Feltail
						27511,	-- Inscribed Scrollcase
						22578	-- Mote of Water
					),
				}),
				o(182954, {	-- Brackish Mixed School
					maps = {
						TEROKKAR_FOREST,
						ZANGARMARSH,
					},
					sym = gather(
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27438,	-- Golden Darter
						27442,	-- Goldenscale Vendorfish
						27515,	-- Huge Spotted Feltail
						27511,	-- Inscribed Scrollcase
						22578,	-- Mote of Water
						27425	-- Spotted Feltail
					),
				}),
				o(182957, {	-- Highland Mixed School
					coords = {
						{ 59.6, 59.85, TEROKKAR_FOREST },	-- Lake Ere'Noru
						{ 46.6, 40.7, TEROKKAR_FOREST },	-- Lake Jorune
						{ 66.0, 78.3, TEROKKAR_FOREST },	-- Skettis
					},
					sym = gather(
						53064,	-- Highland Guppy
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27439,	-- Furious Crawdad
						27438,	-- Golden Darter
						27442,	-- Goldenscale Vendorfish
						27515,	-- Huge Spotted Feltail
						27511,	-- Inscribed Scrollcase
						22578,	-- Mote of Water
						27388	-- Mr. Pinchy
					),
				}),
				o(182958, {	-- Mudfish School
					maps = { NAGRAND },
					sym = gather(
						27435,	-- Figluster's Mudfish
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27442,	-- Goldenscale Vendorfish
						27515,	-- Huge Spotted Feltail
						27511,	-- Inscribed Scrollcase
						22578	-- Mote of Water
					),
				}),
				o(182951, {	-- Pure Water (fishing school)
					maps = { NAGRAND },
					sym = gather(
						22578,	-- Mote of Water
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27442,	-- Goldenscale Vendorfish
						27515,	-- Huge Spotted Feltail
						27511	-- Inscribed Scrollcase
					),
				}),
				o(182956, {	-- School of Darter
					maps = { TEROKKAR_FOREST },
					sym = gather(
						27438,	-- Golden Darter
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27442,	-- Goldenscale Vendorfish
						27515,	-- Huge Spotted Feltail
						27511,	-- Inscribed Scrollcase
						22578	-- Mote of Water
					),
				}),
				o(182953, {	-- Sporefish School
					maps = { ZANGARMARSH },
					sym = gather(
						27429,	-- Zangarian Sporefish
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27442,	-- Goldenscale Vendorfish
						27515,	-- Huge Spotted Feltail
						27511,	-- Inscribed Scrollcase
						22578	-- Mote of Water
					),
				}),
				o(182952, {	-- Steam Pump Flotsam
					maps = { ZANGARMARSH },
					sym = gather(
						27513,	-- Curious Crate
						27516,	-- Enormous Barbed Gill Trout
						27442,	-- Goldenscale Vendorfish
						27481,	-- Heavy Supply Crate
						27515,	-- Huge Spotted Feltail
						27511,	-- Inscribed Scrollcase
						22578,	-- Mote of Water
						34469	-- Strange Engine Part
					),
				}),
			}),
		},
	})),
	expansion(EXPANSION.WRATH, applyclassicphase(WRATH_PHASE_ONE, {
		ach(130),	-- Grand Master Fisherman
		ach(1517, {	-- Northrend Angler
			maps = { BOREAN_TUNDRA, DRAGONBLIGHT, HOWLING_FJORD, GRIZZLY_HILLS, CRYSTALSONG_FOREST, SHOLAZAR_BASIN },
		}),
		n(GATHERING_HEADER, {
			o(192051, {	-- Borean Man O' War School
				description = "Can be found on the seaside.",
				maps = { BOREAN_TUNDRA },
				sym = gather({
					41805,	-- Borean Man O' War
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192053, {	-- Deep Sea Monsterbelly School
				coords = {
					{ 31.1, 67.6, BOREAN_TUNDRA },	-- Outside Unu'pe
					{ 33.5, 66.6, BOREAN_TUNDRA },	-- Outside Death's Advance
					{ 50.1, 69.7, DRAGONBLIGHT },	-- Path of the Titans on the Sea
					{ 82.9, 90.3, HOWLING_FJORD },	-- Outside Baelgun's Excavation Site
				},
				description = "Have shared spawn with Moonglow Cuttlefish Schools. Borean Tundra have most schools.",
				sym = gather({
					41800,	-- Deep Sea Monsterbelly
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192048, {	-- Dragonfin Angelfish School
				coords = {
					{ 40.1, 67.7, DRAGONBLIGHT },	-- Lake Indu'le
					{ 91.0, 28.6, DRAGONBLIGHT },	-- Drak'Mar Lake
					{ 89.9, 38.5, DRAGONBLIGHT },	-- Dragonspine Tributary by Onslaught Base Camp
					{ 92.9, 48.2, DRAGONBLIGHT },	-- Dragonspine Tributary by Northern Carrion Fields
					{ 92.8, 58.2, DRAGONBLIGHT },	-- Dragonspine Tributary by Southern Carrion Fields
					{ 92.0, 69.0, DRAGONBLIGHT },	-- Dragonspine Tributary by Eldritch Heights
				},
				sym = gather({
					41807,	-- Dragonfin Angelfish
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192049, {	-- Fangtooth Herring School
				description = "Can be found in inland waters.",
				maps = { HOWLING_FJORD },
				sym = gather({
					41810,	-- Fangtooth Herring
					37705,	-- Crystallized Water
					44703,	-- Dark Herring
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192050, {	-- Glacial Salmon School
				description = "Can be found in inland waters.",
				maps = { GRIZZLY_HILLS },
				sym = gather({
					41809,	-- Glacial Salmon
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192059, {	-- Glassfin Minnow School
				maps = { CRYSTALSONG_FOREST },
				sym = gather({
					41814,	-- Glassfin Minnow
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192052, {	-- Imperial Manta Ray School
				description = "Schools can be found on the seaside.",
				maps = {
					BOREAN_TUNDRA,
					DRAGONBLIGHT,
					GRIZZLY_HILLS,
					HOWLING_FJORD,
				},
				sym = gather({
					41802,	-- Imperial Manta Ray
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192054, {	-- Moonglow Cuttlefish School
				coords = {
					{ 31.1, 67.6, BOREAN_TUNDRA },	-- Outside Unu'pe
					{ 33.5, 66.6, BOREAN_TUNDRA },	-- Outside Death's Advance
					{ 50.1, 69.7, DRAGONBLIGHT },	-- Path of the Titans on the Sea
					{ 82.9, 90.3, HOWLING_FJORD },	-- Outside Baelgun's Excavation Site
				},
				description = "Have shared spawn with Deep Sea Monsterbelly Schools. Borean Tundra have most schools.",
				sym = gather({
					41801,	-- Moonglow Cuttlefish
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192046, {	-- Musselback Sculpin School
				coord = { 51.6, 45.0, BOREAN_TUNDRA },	-- Lake Kum'uya
				sym = gather({
					41806,	-- Musselback Sculpin
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(192057, {	-- Nettlefish School
				maps = { SHOLAZAR_BASIN },
				sym = gather({
					41813,	-- Nettlefish
					37705,	-- Crystallized Water
					44505,	-- Dustbringer
					45902,	-- Phantom Ghostfish (Dalaran Fishing daily quest objective)
					40199,	-- Pygmy Suckerfish
					44475,	-- Reinforced Crate
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
				}),
			}),
			o(194479, {	-- Pool of Blood (Dalaran Fishing daily quest objective)
				maps = { BOREAN_TUNDRA },
				sym = gather(
					45905,	-- Bloodtooth Frenzy (Dalaran Fishing daily quest objective)
					46109	-- Sea Turtle
				),
			}),
		}),
	})),
	expansion(EXPANSION.CATA, {
		n(ACHIEVEMENTS, {
			ach(4917),	-- Cataclysmic Fisherman
			ach(5851, {	-- Gone Fishin' (A)
				timeline = { ADDED_4_2_0 },
				-- #if BEFORE 5.0.4
				races = ALLIANCE_ONLY,
				-- #endif
				sym = {{"meta_achievement",
					5848,	-- Fish or Cut Bait: Darnassus
					5847,	-- Fish or Cut Bait: Ironforge
					5476,	-- Fish or Cut Bait: Stormwind
					-- #if AFTER 5.0.4
					5477,	-- Fish or Cut Bait: Orgrimmar
					5850,	-- Fish or Cut Bait: Undercity
					5849,	-- Fish or Cut Bait: Thunder Bluff
					-- #endif
				}},
			}),
			-- #if BEFORE 5.0.4
			ach(5852, {	-- Gone Fishin' (H)
				timeline = { ADDED_4_2_0, REMOVED_5_0_4 },
				races = HORDE_ONLY,
				sym = {{"meta_achievement",
					5850,	-- Fish or Cut Bait: Undercity
					5849,	-- Fish or Cut Bait: Thunder Bluff
					5477,	-- Fish or Cut Bait: Orgrimmar
				}},
			}),
			-- #endif
		}),
		container(67414, {	-- Bag of Shiny Things
			description = "Fishing Daily Quest Reward",
			timeline = { ADDED_4_0_1 },
			provider = { "i", 112623 },	-- Pack of Fishing Supplies
			groups = {
				i(44983),	-- Strand Crawler (PET!)
				i(33820),	-- Weather-Beaten Fishing Hat
				i(45991),	-- Bone Fishing Pole
				i(45992),	-- Jeweled Fishing Pole
				i(67410),	-- Very Unlucky Rock
				i(67388),	-- String of Alligator Teeth
			},
		}),
		n(GATHERING_HEADER, {
			o(202778, {	-- Albino Cavefish School
				coords = {
					{ 68.3, 69.9, DEEPHOLM },	-- Lower Silvermarsh
					{ 69.4, 68.1, DEEPHOLM },	-- Lower Silvermarsh cave entrance
					{ 71.8, 63.1, DEEPHOLM },	-- Upper Silvermarsh
					{ 76.8, 41.9, DEEPHOLM },	-- Crimson Expanse
					{ 27.2, 34.8, DEEPHOLM },	-- Needlerock Chasm
				},
				description = "Can also spawn in the cavern beneath Upper Silvermarsh, with entrance from Lower Silvermarsh.",
				sym = gather({
					53065,	-- Albino Cavefish
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
					22739,	-- Tome of Polymorph: Turtle
					52326,	-- Volatile Water
				}),
			}),
			o(202779, {	-- Blackbelly Mudfish School
				description = "Can be found in inland waterways.",
				maps = { ULDUM },
				sym = gather({
					53066,	-- Blackbelly Mudfish
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
					22739,	-- Tome of Polymorph: Turtle
					52326,	-- Volatile Water
				}),
			}),
			o(208311, {	-- Deepsea Sagefish School
				description = "Can be found on the seaside.",
				maps = { TWILIGHT_HIGHLANDS },
				timeline = { ADDED_4_3_0 },
				sym = gather({
					53072,	-- Deepsea Sagefish
					52985,	-- Azshara's Veil
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
					22739,	-- Tome of Polymorph: Turtle
					52326,	-- Volatile Water
				}),
			}),
			o(202780, {	-- Fathom Eel Swarm
				description = "Can be found on the seaside.",
				maps = {
					TOL_BARAD_PENINSULA,
					ULDUM,
				},
				sym = gather({
					53070,	-- Fathom Eel
					52985,	-- Azshara's Veil
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
					22739,	-- Tome of Polymorph: Turtle
					52326,	-- Volatile Water
				}),
			}),
			o(202777, {	-- Highland Guppy School
				description = "Can be found in inland waterways.",
				maps = { TWILIGHT_HIGHLANDS },
				sym = gather({
					53064,	-- Highland Guppy
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
					22739,	-- Tome of Polymorph: Turtle
					52326,	-- Volatile Water
				}),
			}),
			o(202776, {	-- Mountain Trout School
				coords = {
					{ 69.6, 68.9, MOUNT_HYJAL },	-- Gates of Sothann
					{ 29.1, 33.0, MOUNT_HYJAL },	-- Shrine of Goldrinn
					{ 41.2, 29.8, MOUNT_HYJAL },	-- The Verdant Thicket
					{ 52.6, 17.3, MOUNT_HYJAL },	-- Hyjal Barrow Dens (entrance)
					{ 60.8, 25.9, MOUNT_HYJAL },	-- Nordrassil
				},
				sym = gather({
					53063,	-- Mountain Trout
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
					22739,	-- Tome of Polymorph: Turtle
					52326,	-- Volatile Water
				}),
			}),
			o(207734, {	-- Pool of Fire (Fishing school)
				coords = {
					{ 52.4, 77.0, MOUNT_HYJAL },	-- The Throne of Flame
					{ 41.0, 79.1, TWILIGHT_HIGHLANDS },	-- Cannon's Inferno
				},
				sym = gather(52325),	-- Volatile Fire
			}),
			o(207724, {	-- Shipwreck Debris
				maps = { TOL_BARAD_PENINSULA },
				sym = gather({
					52985,	-- Azshara's Veil
					-- #if BEFORE 5.0.3
					46109,	-- Sea Turtle
					-- #endif
					67597,	-- Sealed Crate
					22739,	-- Tome of Polymorph: Turtle
					52326,	-- Volatile Water
				}),
			}),
		}),
	}),
	expansion(EXPANSION.MOP, {
		n(ACHIEVEMENTS, {
			ach(6839),	-- Zen Master Fisherman
			ach(7611, {	-- Pandarian Angler
				sym = {{ "achievement_criteria" }},
			}),
		}),
		n(QUESTS, {
			applyclassicphase(MOP_PHASE_ESCALATION, i(97981, {	-- Impeccably Sharp Tooth (QI!)
				timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH },
				-- Wouter NOTE: in MoP Classic, this started dropping in Phase 2 (Landfall) already
				-- #if BEFORE 5.5.3
				description = "This is not supposed to be in the game until Phase 4 and doesn't work yet, keep it in your bank until then.",
				-- #elseif BEFORE LEGION
				description = "Drops from fishing pools in Pandaria.",
				-- #endif
			})),
		}),
		n(GATHERING_HEADER, {
			o(218633, {	-- Brew Frenzied Emperor Salmon
				maps = { MAP.VALLEY_OF_THE_FOUR_WINDS },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74859,	-- Emperor Salmon
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94934,	-- Tiny Green Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218648, {	-- Crowded Redbelly Mandarin
				maps = { MAP.TOWNLONG_STEPPES },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74860,	-- Redbelly Mandarin
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94933,	-- Tiny Blue Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(212163, {	-- Emperor Salmon School
				maps = {
					MAP.VALLEY_OF_THE_FOUR_WINDS,
					MAP.KRASARANG_WILDS,
					MAP.TOWNLONG_STEPPES,
				},
				sym = gather(
					74859,	-- Emperor Salmon
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94934	-- Tiny Green Carp
				),
			}),
			o(212169, {	-- Giant Mantis Shrimp Swarm
				maps = {
					MAP.KRASARANG_WILDS,
					MAP.THE_JADE_FOREST,
					MAP.ISLE_OF_THUNDER,
					MAP.KUN_LAI_SUMMIT,
					MAP.DREAD_WASTES,
					MAP.TIMELESS_ISLE,
					MAP.TOWNLONG_STEPPES,
					MAP.ISLE_OF_GIANTS,
				},
				sym = gather(
					74857,	-- Giant Mantis Shrimp
					46109,	-- Sea Turtle
					86545,	-- Mimic Octopus
					94935	-- Tiny White Carp
				),
			}),
			o(218652, {	-- Glimmering Jewel Danio Pool
				maps = { MAP.TIMELESS_ISLE },
				timeline = { ADDED_5_4_0 },
				sym = gather(
					74863,	-- Jewel Danio
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94933,	-- Tiny Blue Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218629, {	-- Glowing Jade Lungfish
				maps = { MAP.THE_JADE_FOREST },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74856,	-- Jade Lungfish
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94934,	-- Tiny Green Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(212171, {	-- Jade Lungfish School
				maps = { MAP.THE_JADE_FOREST },
				sym = gather(
					74856,	-- Jade Lungfish
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94934	-- Tiny Green Carp
				),
			}),
			o(221548, {	-- Jewel Danio School
				maps = { MAP.TIMELESS_ISLE },
				timeline = { ADDED_5_4_0 },
				sym = gather(
					74863,	-- Jewel Danio
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94933,	-- Tiny Blue Carp
					104034	-- Purse of Timeless Coins
				),
			}),
			o(212172, {	-- Krasarang Paddlefish School
				maps = {
					MAP.VALLEY_OF_THE_FOUR_WINDS,
					MAP.KRASARANG_WILDS,
				},
				sym = gather(
					74865,	-- Krasarang Paddlefish
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94934	-- Tiny Green Carp
				),
			}),
			o(218634, {	-- Large Pool of Brew Frenzied Emperor Salmon
				maps = { MAP.VALLEY_OF_THE_FOUR_WINDS },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74859,	-- Emperor Salmon
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94934,	-- Tiny Green Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218649, {	-- Large Pool of Crowded Redbelly Mandarin
				maps = { MAP.TOWNLONG_STEPPES },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74860,	-- Redbelly Mandarin
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94933,	-- Tiny Blue Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218653, {	-- Large Pool of Glimmering Jewel Danio
				maps = { MAP.TIMELESS_ISLE },
				timeline = { ADDED_5_4_0 },
				sym = gather(
					74863,	-- Jewel Danio
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94933,	-- Tiny Blue Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218630, {	-- Large Pool of Glowing Jade Lungfish
				maps = { MAP.THE_JADE_FOREST },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74856,	-- Jade Lungfish
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94934,	-- Tiny Green Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218651, {	-- Large Pool of Sha-Touched Spinefish
				maps = { MAP.KUN_LAI_SUMMIT },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					46109,	-- Sea Turtle
					86544,	-- Spinefish Alpha
					94932,	-- Tiny Red Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218636, {	-- Large Pool of Tiger Gourami Slush
				maps = { MAP.KUN_LAI_SUMMIT },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74861,	-- Tiger Gourami
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94935,	-- Tiny White Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218539, {	-- Large Swarm of Migrated Reef Octopus
				maps = { MAP.THE_JADE_FOREST },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74864,	-- Reef Octopus
					46109,	-- Sea Turtle
					86545,	-- Mimic Octopus
					94935,	-- Tiny White Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218632, {	-- Large Swarm of Panicked Paddlefish
				maps = { MAP.KRASARANG_WILDS },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					46109,	-- Sea Turtle
					74865,	-- Krasarang Paddlefish
					86542,	-- Flying Tiger Gourami
					94934,	-- Tiny Green Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218576, {	-- Large Tangled Mantis Shrimp Cluster
				maps = { MAP.DREAD_WASTES },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					46109,	-- Sea Turtle
					74857,	-- Giant Mantis Shrimp
					86545,	-- Mimic Octopus
					94935,	-- Tiny White Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(221549, {	-- Redbelly Mandarin School
				maps = { MAP.TOWNLONG_STEPPES },
				sym = gather(
					74860,	-- Redbelly Mandarin
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94933	-- Tiny Blue Carp
				),
			}),
			o(212174, {	-- Reef Octopus Swarm
				maps = {
					MAP.KRASARANG_WILDS,
					MAP.THE_JADE_FOREST,
					MAP.ISLE_OF_THUNDER,
					MAP.KUN_LAI_SUMMIT,
					MAP.DREAD_WASTES,
					MAP.TIMELESS_ISLE,
					MAP.TOWNLONG_STEPPES,
					MAP.ISLE_OF_GIANTS,
				},
				sym = gather(
					74864,	-- Reef Octopus
					46109,	-- Sea Turtle
					86545,	-- Mimic Octopus
					94935,	-- Tiny White Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218650, {	-- Sha-Touched Spinefish
				maps = { MAP.KUN_LAI_SUMMIT },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					46109,	-- Sea Turtle
					86544,	-- Spinefish Alpha
					94932,	-- Tiny Red Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(214547, {	-- Shipwreck Debris
				maps = { MAP.KRASARANG_WILDS },
				sym = gather(80830),	-- Rusty Shipwreck Debris
			}),
			o(212177, {	-- Spinefish School
				maps = {
					MAP.KUN_LAI_SUMMIT,
					MAP.DREAD_WASTES,
					MAP.TOWNLONG_STEPPES,
				},
				sym = gather(
					46109,	-- Sea Turtle
					86544,	-- Spinefish Alpha
					94932	-- Tiny Red Carp
				),
			}),
			o(218631, {	-- Swarm of Panicked Paddlefish
				maps = { MAP.KRASARANG_WILDS },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					46109,	-- Sea Turtle
					74865,	-- Krasarang Paddlefish
					86542,	-- Flying Tiger Gourami
					94934,	-- Tiny Green Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(218577, {	-- Tangled Mantis Shrimp Cluster
				maps = { MAP.DREAD_WASTES },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					46109,	-- Sea Turtle
					74857,	-- Giant Mantis Shrimp
					86545,	-- Mimic Octopus
					94935,	-- Tiny White Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
			o(212175, {	-- Tiger Gourami School
				maps = {
					MAP.KUN_LAI_SUMMIT,
					MAP.THE_VEILED_STAIR,
				},
				sym = gather(
					74861,	-- Tiger Gourami
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94935	-- Tiny White Carp
				),
			}),
			o(218635, {	-- Tiger Gourami Slush
				maps = { MAP.KUN_LAI_SUMMIT },
				timeline = { ADDED_5_3_0 },
				sym = gather(
					74861,	-- Tiger Gourami
					46109,	-- Sea Turtle
					86542,	-- Flying Tiger Gourami
					94935,	-- Tiny White Carp
					97981	-- Impeccably Sharp Tooth
				),
			}),
		}),
	}),
	expansion(EXPANSION.WOD, {
		n(ACHIEVEMENTS, {
			ach(9503),	-- Draenor Fisherman
			ach(9462),	-- Draenor Angler
			ach(9456),	-- Abyssal Gulper Eel Angler
			ach(9457),	-- Blackwater Whiptail Angler
			ach(9458),	-- Blind Lake Sturgeon Angler
			ach(9547, {	-- Everything Is Awesome!
				cost = {{"i", 118414, 20}},	-- 20x Awesomefish
			}),
			ach(9459),	-- Fat Sleeper Angler
			ach(9455),	-- Fire Ammonite Angler
			ach(9460),	-- Jawless Skulker Angler
			ach(9461),	-- Sea Scorpion Angler
		}),
		n(GATHERING_HEADER, {
			o(229072, {	-- Abyssal Gulper School
				maps = { MAP.SPIRES_OF_ARAK },
				sym = gather(
					111659,	-- Small Abyssal Gulper Eel
					111664,	-- Abyssal Gulper Eel
					111671	-- Enormous Abyssal Gulper Eel
				),
			}),
			o(229073, {	-- Blackwater Whiptail School
				maps = { MAP.TALADOR },
				sym = gather(
					111663,	-- Blackwater Whiptail
					111662,	-- Small Blackwater Whiptail
					111670,	-- Enormous Blackwater Whiptail
					116817	-- Blackwater Whiptail Lunker
				),
			}),
			o(229069, {	-- Blind Lake Sturgeon School
				maps = { MAP.DRAENOR_SHADOWMOON_VALLEY },
				sym = gather(
					111667,	-- Blind Lake Sturgeon
					111652,	-- Small Blind Lake Sturgeon
					111674,	-- Enormous Blind Lake Sturgeon
					116820	-- Blind Lake Lunker
				),
			}),
			o(229068, {	-- Fat Sleeper School
				maps = { MAP.DRAENOR_NAGRAND },
				sym = gather(
					111668,	-- Fat Sleeper
					111651,	-- Small Fat Sleeper
					111675,	-- Enormous Fat Sleeper
					116821	-- Fat Sleeper Lunker
				),
			}),
			o(243325, {	-- Felmouth Frenzy School
				maps = { MAP.TANAAN_JUNGLE },
				timeline = { ADDED_6_2_0 },
				sym = gather(
					127991,	-- Felmouth Frenzy
					127994	-- Felmouth Frenzy Lunker
				),
			}),
			o(229070, {	-- Fire Ammonite School
				maps = { MAP.FROSTFIRE_RIDGE },
				sym = gather(
					111656,	-- Small Fire Ammonite
					110291,	-- Fire Ammonite Bait
					111673,	-- Enormous Fire Ammonite
					116819	-- Fire Ammonite Lunker
				),
			}),
			o(229067, {	-- Jawless Skulker School
				maps = { MAP.GORGROND },
				sym = gather(
					111669,	-- Jawless Skulker
					111650,	-- Small Jawless Skulker
					111676,	-- Enormous Jawless Skulker
					116822	-- Jawless Skulker Lunker
				),
			}),
			o(236756, {	-- Oily Abyssal Gulper School
				maps = { MAP.SPIRES_OF_ARAK },
				sym = gather(
					111659,	-- Small Abyssal Gulper Eel
					111664,	-- Abyssal Gulper Eel
					111671,	-- Enormous Abyssal Gulper Eel
					118046	-- Rubber Duck
				),
			}),
			o(237295, {	-- Oily Sea Scorpion School
				maps = { MAP.SPIRES_OF_ARAK },
				sym = gather(
					111665,	-- Sea Scorpion
					111658,	-- Small Sea Scorpion
					111672,	-- Enormous Sea Scorpion
					118046	-- Rubber Duck
				),
			}),
			o(237342, {	-- Savage Piranha Pool
				sym = gather(118565),	-- Savage Piranha
			}),
			o(229071, {	-- Sea Scorpion School
				maps = {
					MAP.DRAENOR_NAGRAND,
					MAP.SPIRES_OF_ARAK,
					MAP.TALADOR,
					MAP.DRAENOR_SHADOWMOON_VALLEY,
					MAP.FROSTFIRE_RIDGE,
					MAP.TANAAN_JUNGLE,
					MAP.GORGROND,
				},
				sym = gather(
					111665,	-- Sea Scorpion
					111658,	-- Small Sea Scorpion
					111672,	-- Enormous Sea Scorpion
					122696	-- Sea Scorpion Lunker
				),
			}),
		}),
	}),
	expansion(EXPANSION.LEGION, {
		n(ACHIEVEMENTS, {
			ach(10594),	-- Legion Fisherman
			ach(10595, {	-- A Cast Above the Rest
				maps = { AZSUNA, VALSHARAH, HIGHMOUNTAIN, STORMHEIM, BROKEN_SHORE, SURAMAR, BROKEN_ISLES },
			}),
			ach(10596, {	-- Bigger Fish to Fry
				_noautomation = true,
				groups = {
					crit(29912, {	-- Ancient Black Barracuda
						maps = { AZSUNA, VALSHARAH, HIGHMOUNTAIN, STORMHEIM, BROKEN_SHORE, SURAMAR, BROKEN_ISLES },
						provider = { "i", 133742 },
					}),
					crit(29909, {	-- Ancient Highmountain Salmon
						maps = { HIGHMOUNTAIN },
						provider = { "i", 133733 },
					}),
					crit(29921, {	-- Ancient Mossgill
						maps = { VALSHARAH },
						provider = { "i", 133730 },
					}),
					crit(29910, {	-- Axefish
						maps = { AZSUNA },
						provider = { "i", 133740 },
					}),
					crit(29908, {	-- Coldriver Carp
						maps = { HIGHMOUNTAIN },
						provider = { "i", 133732 },
					}),
					crit(29905, {	-- Ghostly Queenfish
						maps = { AZSUNA },
						provider = { "i", 133727 },
					}),
					crit(29914, {	-- Graybelly Lobster
						maps = { STORMHEIM },
						provider = { "i", 133735 },
					}),
					crit(29903, {	-- Leyshimmer Blenny
						maps = { AZSUNA, VALSHARAH, HIGHMOUNTAIN, STORMHEIM, BROKEN_SHORE, SURAMAR, BROKEN_ISLES },
						provider = { "i", 133725 },
					}),
					crit(29916, {	-- Magic-Eater Frog
						maps = { SURAMAR },
						provider = { "i", 133737 },
					}),
					crit(29907, {	-- Mountain Puffer
						maps = { HIGHMOUNTAIN },
						provider = { "i", 133731 },
					}),
					crit(29904, {	-- Nar'thalas Hermit
						maps = { AZSUNA },
						provider = { "i", 133726 },
					}),
					crit(29913, {	-- Oodelfjisk
						maps = { STORMHEIM },
						provider = { "i", 133734 },
					}),
					crit(29911, {	-- Seabottom Squid
						maps = { AZSUNA, VALSHARAH, HIGHMOUNTAIN, STORMHEIM, BROKEN_SHORE, SURAMAR, BROKEN_ISLES },
						provider = { "i", 133741 },
					}),
					crit(29918, {	-- Tainted Runescale Koi
						maps = { SURAMAR },
						provider = { "i", 133739 },
					}),
					crit(29915, {	-- Thundering Stormray
						maps = { STORMHEIM },
						provider = { "i", 133736 },
					}),
					crit(29917, {	-- Seerspine Puffer
						maps = { SURAMAR },
						provider = { "i", 133738 },
					}),
					crit(29919, {	-- Terrorfin
						maps = { VALSHARAH },
						provider = { "i", 133728 },
					}),
					crit(29920, {	-- Thorned Flounder
						maps = { VALSHARAH },
						provider = { "i", 133729 },
					}),
				},
			}),
			ach(11725, {	-- Fisherfriend of the Isles
				description = "The Fishing Masters are on a daily rotation, so only one is up at a time. The order is:\n\n1. Sha'leth\n2. Impus\n3. Ilyssia of the Waters\n4. Keeper Raynae\n5. Akule Riverhorn\n6. Corbyn\n\nMake sure you're close enough to the Fishing Master to get the |cFFFFD700Something's Fishy|r buff, or you won't be able to fish up the items (the buff may not show up until you dismount).\n\nThe quickest way to reach Best Friend is to fish in a group.\n",
				timeline = { ADDED_7_3_0 },
				groups = {
					i(152583),	-- Underlight Emerald (CI!)
					crit(36343, {	-- Ilyssia of the Waters
						_npcs = { 120266 },
					}),
					crit(36344, {	-- Corbyn
						_npcs = { 120458 },
					}),
					crit(36345, {	-- Akule Riverhorn
						_npcs = { 120457 },
					}),
					crit(36346, {	-- Impus
						_npcs = { 120460 },
					}),
					crit(36347, {	-- Sha'leth
						_npcs = { 120459 },
					}),
					crit(36348, {	-- Keeper Raynae
						_npcs = { 120456 },
					}),
				},
			}),
			ach(10598),	-- Fishing 'Round the Isles (automated)
			ach(10597),	-- Legion Aquaculture
		}),
		filter(MISC, {
			i(133715, {	-- Ancient Vrykul Ring
				description = "This item will give you a buff that will allow you to see and fish from Oodelfjisk schools.",
				maps = { STORMHEIM },
				groups = {
					i(133734),	-- Oodelfjisk
					i(139661),	-- Oodelfjisk [AP]
				},
			}),
			i(133724, {	-- Decayed Whale Blubber
				description = "Using the item will place a whale blob in front of you, as the item describes. Cast your line, and shortly after a silithid wasp will fly down and hover over the whale blubber. Click on the fly to add Ravenous Fly to your inventory.",
				maps = { AZSUNA, VALSHARAH, HIGHMOUNTAIN, STORMHEIM, BROKEN_SHORE, SURAMAR, BROKEN_ISLES },
				groups = {
					i(133795, {	-- Ravenous Fly
						description = "You must be in |cffffffffThe Great Sea|r when you use this item to catch the respective rare fish.",
						groups = {
							i(133742),	-- Ancient Black Barracuda
							i(139669),	-- Ancient Black Barracuda [AP]
						},
					}),
				}
			}),
			i(133720, {	-- Demonic Detritus
				description = "This item will allow you to catch the rare fish Tainted Runescale Koi in Suramar.",
				maps = { SURAMAR },
				groups = {
					i(133739),	-- Tainted Runescale Koi
					i(139666),	-- Tainted Runescale Koi [AP]
				},
			}),
			i(133708, {	-- Drowned Thistleleaf
				description = "This item will summon a Drowned Thistleleaf, which grants the buff Blessing of the Thistleleaf, increasing your chance to fish up Thorned Flounder.",
				maps = { VALSHARAH },
				groups = {
					i(133729),	-- Thorned Flounder
					i(139656),	-- Thorned Flounder [AP]
				},
			}),
			i(133717, {	-- Enchanted Lure
				description = "This item will allow you to catch the rare fish Magic-Eater Frog in Suramar.",
				maps = { SURAMAR },
				groups = {
					i(133737),	-- Magic-Eater Frog
					i(139664),	-- Magic-Eater Frog [AP]
				},
			}),
			i(133712, {	-- Frost Worm
				description = "This item will allow you to catch the rare fish Coldriver Carp in Highmountain.",
				maps = { HIGHMOUNTAIN },
				groups = {
					i(133732),	-- Coldriver Carp
					i(139659),	-- Coldriver Carp [AP]
				},
			}),
			i(133709, {	-- Funky Sea Snail
				description = "When the short buff expires, this item will disappear from your inventory and a Bitestone Fishbrul will spawn. Kill it for the lure.",
				maps = { HIGHMOUNTAIN },
				groups = {
					n(102347, {	-- Bitestone Fishbrul
						i(133710, {	-- Salmon Lure
							description = "This item will allow you to catch the rare fish Ancient Highmountain Salmon in Highmountain.",
							groups = {
								i(133733),	-- Ancient Highmountain Salmon
								i(139660),	-- Ancient Highmountain Salmon [AP]
							},
						}),
					}),
				},
			}),
			i(133721, {	-- Message in a Bottle
				description = "I hope that someone gets my...\nI hope that someone gets my...\nMESSAGE IN A BOOOOTTTLE, yeah.",
				maps = { AZSUNA, VALSHARAH, HIGHMOUNTAIN, STORMHEIM, BROKEN_SHORE, SURAMAR, BROKEN_ISLES },
				groups = {
					i(133722, {	-- Axefish Lure
						description = "You must be in |cffffffffThe Great Sea|r when you use this item to catch the respective rare fish.",
						groups = {
							i(133740),	-- Axefish
							i(139667),	-- Axefish [AP]
						},
					}),
				},
			}),
			i(133713, {	-- Moosehorn Hook
				description = "An important note - if you use this item with another bait active (or vice versa) the new buff WILL REPLACE the previous one. As such, it's best to wait until your bait buff expires before using this item. This does not apply to Arcane Lure, which can be used concurrently with any other bait/lure.",
				maps = { STORMHEIM },
				groups = {
					i(133714, {	-- Silverscale Minnow
						description = "This item will allow you to catch the rare fish Thundering Stormray in Stormheim.",
						groups = {
							i(133736),	-- Thundering Stormray
							i(139663),	-- Thundering Stormray [AP]
						},
					}),
				},
			}),
			i(133707, {	-- Nightmare Nightcrawler
				description = "This item will allow you to catch the rare fish Terrorfin in Val'sharah.",
				maps = { VALSHARAH },
				groups = {
					i(133728),	-- Terrorfin
					i(139655),	-- Terrorfin [AP]
				},
			}),
			i(133703, {	-- Pearlescent Conch
				description = "This item will allow you to catch the rare fish Nar'thalas Hermit in Azsuna.",
				maps = { AZSUNA },
				groups = {
					i(133726),	-- Nar'thalas Hermit
					i(139653),	-- Nar'thalas Hermit [AP]
				},
			}),
			i(133705, {	-- Rotten Fishbone
				description = "This item will attract a Lorlathil Druid that will cast The Cat's Meow buff on you, increasing your chance to fish up Ancient Mossgill.",
				maps = { VALSHARAH },
				groups = {
					n(102349, {	-- Lorlathil Druid
						i(133730),	-- Ancient Mossgill
						i(139657),	-- Ancient Mossgill [AP]
					}),
				},
			}),
			i(133704, {	-- Rusty Queenfish Brooch
				description = "This item will give you a buff that will allow you to see and fish from Ghostly Queenfish schools.",
				maps = { AZSUNA },
				groups = {
					i(133727),	-- Ghostly Queenfish
					i(139654),	-- Ghostly Queenfish [AP]
				},
			}),
			i(133701, {	-- Skrog Toenail
				description = "Upon expiration of the Skrog Toenail buff, a Murloc mob will appear. Kill it for the lure.",
				maps = { AZSUNA },
				groups = {
					n(102338, {	-- Salteye Skrog-Hunter
						i(133702, {	-- Aromatic Murloc Slime
							description = "This item will allow you to catch the rare fish Leyshimmer Blenny in Azsuna.",
							groups = {
								i(133725),	-- Leyshimmer Blenny
								i(139652),	-- Leyshimmer Blenny [AP]
							},
						}),
					}),
				},
			}),
			i(133719, {	-- Sleeping Murloc
				description = "Using this item will awaken a Confused Seerspine Murloc, which will run around briefly and drop some Seerspine Puffers (as well as other fish) nearby. Run over the fish to pick them up.\n\nIf you use this item on top of a pillar, the murloc won't have anywhere to run and it will be easier to pick up all the fish it drops.\n",
				maps = { SURAMAR },
				groups = {
					n(102350, {	-- Confused Seerspine Murloc
						i(133738),	-- Seerspine Puffer
						i(139665),	-- Seerspine Puffer [AP]
					}),
				},
			}),
			i(133716, {	-- Soggy Drakescale
				description = "This item will allow you to catch the rare fish Graybelly Lobster in Stormheim.",
				maps = { STORMHEIM },
				groups = {
					i(133735),	-- Graybelly Lobster
					i(139662),	-- Graybelly Lobster [AP]
				},
			}),
			i(133723, {	-- Stunned, Angry Shark
				description = "This item will spawn a Landlocked Shark, which will drop 7-9 Seabottom Squid when killed. Note that this item only has a 1-minute duration in your bags, and it will disappear if you don't use it by then!\n\nYou must be in |cffffffffThe Great Sea|r to catch this.",
				maps = { AZSUNA, VALSHARAH, HIGHMOUNTAIN, STORMHEIM, BROKEN_SHORE, SURAMAR, BROKEN_ISLES },
				groups = {
					n(102359, {	-- Landlocked Shark
						i(133741),	-- Seabottom Squid
						i(139668),	-- Seabottom Squid [AP]
					}),
				},
			}),
			i(133711, {	-- Swollen Murloc Egg
				description = "This item will spawn a Swamprock Tadpole that grants the Blessing of the Murlocs buff, increasing your chance to fish up Mountain Puffer.",
				maps = { HIGHMOUNTAIN },
				groups = {
					n(102339, {	-- Swamprock Tadpole
						description = "Casts the Blessing of the Murlocs buff on you, increasing your chance to fish up Mountain Puffer.",
						groups = {
							i(133731),	-- Mountain Puffer
							i(139658),	-- Mountain Puffer [AP]
						},
					}),
				},
			}),
		}),
		n(QUESTS, {
			q(40960, {	-- Luminous Pearl
				provider = { "i", 133887 },	-- Luminous Pearl
			}),
			q(40961, {	-- The Dalaran Fountain
				sourceQuest = 40960,	-- Luminous Pearl
				qg = 90417,	-- Archmage Khadgar
				coord = { 28.8, 48.6, LEGION_DALARAN },
			}),
			q(41010, {	-- Fish Frenzy
				description = "If you can't find Nat Pagle to give you this quest, going into the bank just south of the fountain seems to force him to spawn right on you.",
				sourceQuest = 40961,	-- The Dalaran Fountain
				qg = 102639,	-- Nat Pagle
				maps = { LEGION_DALARAN },	-- TODO replace with coord?
				groups = {
					artifact(841),	-- Base Skin
				},
			}),
		}),
	}),
	expansion(EXPANSION.BFA, {
		n(ACHIEVEMENTS, {
			ach(12753, {	-- Kul Tiran Fisherman [A]
				races = ALLIANCE_ONLY,
			}),
			ach(12754, {	-- Zandalari Fisherman [H]
				races = HORDE_ONLY,
			}),
			ach(12757),	-- Angling for Battle
			ach(12990),	-- Catchin' Some Rays
			ach(12756),	-- Fish Me In the Moonlight
			ach(12755, {	-- Scent of the Sea
				cost = {{"i", 160711, 100}},	-- 100x Aromatic Fish Oil
			}),
			ach(13502, {	-- Secret Fish and Where to Find Them
				description = "First, acquire the Secret Fish Goggles from Danielle Anglers in Mechagon.\n\nWhen you use the goggles, you gain a 1-hour buff that allows you to see Secret Fish, which appear in bubbles around your character. When you see one, approach it and click on it, and you'll get a fish. That fish will be a BfA, or zone-relevant common fish, or one of the requirements for this achievement (assuming you fulfill the requirements for each fish).",
				provider = { "i", 167698 },	-- Secret Fish Goggles
				timeline = { ADDED_8_2_0 },
				groups = {
					i(168016),	-- Hyper-Compressed Ocean (TOY!)
					crit(44803, {	-- Ancient Mana Fin
						itemID = 167708,	-- Ancient Mana Fin
						description = "Found in Suramar City Harbor.",
					}),
					crit(44804, {	-- Barbed Fjord Fin
						itemID = 167710,	-- Barbed Fjord Fin
						description = "Found in Howling Fjord.",
					}),
					crit(44805, {	-- Camouflaged Snark
						itemID = 167717,	-- Camouflaged Snark
						description = "Can be caught anywhere at any time.",
					}),
					crit(44806, {	-- Collectable Saltfin
						itemID = 167718,	-- Collectable Saltfin
						description = "Can be caught anywhere at any time.",
					}),
					crit(44807, {	-- Dead Fel Bone
						itemID = 167711,	-- Dead Fel Bone
						description = "Found in Krokuun and the Antoran Wastes on Argus.",
					}),
					crit(44821, {	-- Deadeye Wally
						itemID = 167727,	-- Deadeye Wally
						description = "Can be caught anywhere, but only while you're dead.",
					}),
					crit(44808, {	-- Deceptive Maw
						itemID = 167729,	-- Deceptive Maw
						description = "Can be caught anywhere at any time.",
					}),
					crit(44809, {	-- Drowned Goldfish
						itemID = 167709,	-- Drowned Goldfish
						description = "Found at around |cffffffff46, 50|r, at the Drowned Lands in Stormsong Valley.",
						coord = { 46.0, 50.0, STORMSONG_VALLEY },
					}),
					crit(44810, {	-- Elusive Moonfish
						itemID = 167715,	-- Elusive Moonfish
						description = "Can be caught anywhere at night, from 9:30pm to 8am.",
					}),
					crit(44811, {	-- Golden Sunsoaker
						itemID = 167719,	-- Golden Sunsoaker
						description = "Can be caught anywhere during the day, from 8am to 9:30pm.",
					}),
					crit(44812, {	-- Inconspicuous Catfish
						itemID = 167730,	-- Inconspicuous Catfish
						description = "Can be caught anywhere at any time.",
					}),
					crit(44813, {	-- Invisible Smelt
						itemID = 167721,	-- Invisible Smelt
						description = "Can be caught anywhere at any time.",
					}),
					crit(44815, {	-- Jade Story Fish
						itemID = 167706,	-- Jade Story Fish
						description = "Found in the Jade Forest.",
					}),
					crit(44816, {	-- Kirin Tor Clown
						itemID = 167707,	-- Kirin Tor Clown
						description = "Found in Dalaran (Broken Isles or Northrend).",
					}),
					crit(44817, {	-- Mechanized Mackerel
						itemID = 167705,	-- Mechanized Mackerel
						description = "Found in Mechagon.",
					}),
					crit(44814, {	-- Prisoner Fish
						itemID = 167722,	-- Prisoner Fish
						description = "Found in Tol Barad (PvP area).",
					}),
					crit(44818, {	-- Queen's Delight
						itemID = 167728,	-- Queen's Delight
						description = "Found in Nazjatar.",
					}),
					crit(44819, {	-- Quiet Floater
						itemID = 167726,	-- Quiet Floater
						description = "Can be caught anywhere, but only while you're dead.",
					}),
					crit(44820, {	-- Rotted Blood Cod
						itemID = 167712,	-- Rotted Blood Cod
						description = "Found in Zul'Nazman, Nazmir (the area surrounding Uldir).",
					}),
					crit(44822, {	-- Thunderous Flounder
						itemID = 167723,	-- Thunderous Flounder
						description = "Found on the Isle of Thunder.",
					}),
					crit(44828, {	-- Tortollan Tank Dweller
						itemID = 167724,	-- Tortollan Tank Dweller
						description = "Found in Anyport, Drustvar, inside the Tortollan inn named 'The Drunk Tank.'",
						coord = { 19.6, 42.8, DRUSTVAR },
					}),
					crit(44823, {	-- Travelling Goby
						itemID = 167714,	-- Travelling Goby
						description = "Can be caught anywhere at any time.",
					}),
					crit(44824, {	-- Unseen Mimmic
						itemID = 167716,	-- Unseen Mimmic
						description = "Can be caught anywhere at any time.",
					}),
					crit(44825, {	-- Spiritual Salmon
						itemID = 167725,	-- Spiritual Salmon
						description = "Can be caught anywhere, but only while you're dead.",
					}),
					crit(44826, {	-- Veiled Ghost
						itemID = 167713,	-- Veiled Ghost
						description = "Can be caught anywhere, but only while you're dead.",
					}),
					crit(44827, {	-- Very Tiny Whale
						itemID = 167720,	-- Very Tiny Whale
						description = "Can be caught anywhere at any time.",
					}),
					crit(45754, {	-- Green Roughy
						itemID = 169884,	-- Green Roughy
						description = "Can be caught anywhere, but requires the |cffffffff[Painted Green]|r buff from Mechagon. Head over to the painting station at |cffffffff63, 42|r and get the buff.",
						coord = { 63.0, 42.0, MECHAGON },
					}),
					crit(45755, {	-- Displaced Scrapfin
						itemID = 169870,	-- Displaced Scrapfin
						description = "Can be caught in Alternate Mechagon. Wait for Chromie to give you the quest 'The Other Place', or craft a Personal Time Displacer from Mechagon Tinkering.",
					}),
					crit(45952, {	-- Thin Air Flounder
						itemID = 169897,	-- Thin Air Flounder
						description = "Found at Neverest Pinnacle atop Kun-Lai Summit.",
					}),
					crit(45953, {	-- Well Lurker
						itemID = 169898,	-- Well Lurker
						description = "Found in Mount Hyjal, in the lake under Nordrassil.",
					}),
				},
			}),
		}),
		container(168016, {	-- Hyper-Compressed Ocean (TOY!)
			crs = { 152121 },	-- Hyper-Compressed Ocean NPC
			timeline = { ADDED_8_2_0 },
			-- Confirmed Drops
			sym = {{"select","itemID",
				7187,	-- VanCleef's Boots
				139408,	-- Deck Sandals
				139407,	-- Diver's Chain Boots
				139405,	-- Kul'Tiras Marine Issue Boots
				139406,	-- Sea Dog Boots
			}},
			groups = {
				i(7188),	-- Stormwind Guard Shield
			},
		}),
	}),
	expansion(EXPANSION.SL, {
		n(ACHIEVEMENTS, {
			ach(14333),	-- Shadowlands Fisherman
		}),
	}),
	expansion(EXPANSION.DF, {
		n(ACHIEVEMENTS, {
			ach(16632),	-- Dragon Isles Fisherman
			ach(17207, {	-- Discombobberlated
				provider = { "i", 136377 },	-- Oversized Bobber
				timeline = { ADDED_10_0_5 },
				groups = {
					i(202207),	-- Reusable Oversized Bobber (TOY!)
				},
			}),
		}),
		n(QUESTS, {
			q(72252, {	-- Dragon Isles Fishing [A]
				description = "This quest can only be picked up PRIOR to learning Dragon Isles Fishing. You must not have any items in your profession equipment slot.",
				sourceQuests = { 67700 },	-- To the Dragon Isles! [A]
				provider = { "n", 191150 },	-- Danielle Anglers
				coord = { 81.3, 31.3, THE_WAKING_SHORES },
				races = ALLIANCE_ONLY,
				lockCriteria = { 1, "spellID", 366253 },	-- Dragon Isles Fishing
			}),
			q(72253, {	-- Dragon Isles Fishing [H]
				description = "This quest can only be picked up PRIOR to learning Dragon Isles Fishing. You must not have any items in your profession equipment slot.",
				sourceQuests = { 65444 },	-- To the Dragon Isles! [H]
				provider = { "n", 190524 },	-- Mora Cloudwalker <Fishing Trainer>
				coord = { 81.0, 29.0, THE_WAKING_SHORES },
				races = HORDE_ONLY,
				lockCriteria = { 1, "spellID", 366253 },	-- Dragon Isles Fishing
			}),
			q(72729, {	-- The Great Swog
				provider = { "i", 202105 },	-- Rusted Coin of the Isles
			}),
		}),
	}),
	expansion(EXPANSION.TWW, {
		n(ACHIEVEMENTS, {
			ach(40494, {	-- 10 Algari Anglerthread
				cost = {{"i", 225770, 10}},	-- 10x Algari Anglerthread
			}),
			ach(40495, {	-- 20 Algari Anglerthread
				cost = {{"i", 225770, 20}},	-- 20x Algari Anglerthread
			}),
			ach(40497, {	-- 30 Algari Anglerthread
				cost = {{"i", 225770, 30}},	-- 30x Algari Anglerthread
			}),
			ach(40499, {	-- 40 Algari Anglerthread
				cost = {{"i", 225770, 40}},	-- 40x Algari Anglerthread
			}),
			ach(40502, {	-- 50 Algari Anglerthread
				cost = {{"i", 225770, 50}},	-- 50x Algari Anglerthread
			}),
			ach(40496, {	-- 60 Algari Anglerthread
				cost = {{"i", 225770, 60}},	-- 60x Algari Anglerthread
			}),
			ach(40498, {	-- 70 Algari Anglerthread
				cost = {{"i", 225770, 70}},	-- 70x Algari Anglerthread
			}),
			ach(40500, {	-- 80 Algari Anglerthread
				cost = {{"i", 225770, 80}},	-- 80x Algari Anglerthread
			}),
			ach(40503, {	-- 90 Algari Anglerthread
				cost = {{"i", 225770, 90}},	-- 90x Algari Anglerthread
			}),
			ach(40501, {	-- 100 Algari Anglerthread
				cost = {{"i", 225770, 100}},	-- 100x Algari Anglerthread
			}),
			ach(40476, {	-- 10 Algari Seekerthread
				cost = {{"i", 225771, 10}},	-- 10x Algari Seekerthread
			}),
			ach(40480, {	-- 20 Algari Seekerthread
				cost = {{"i", 225771, 20}},	-- 20x Algari Seekerthread
			}),
			ach(40484, {	-- 30 Algari Seekerthread
				cost = {{"i", 225771, 30}},	-- 30x Algari Seekerthread
			}),
			ach(40485, {	-- 40 Algari Seekerthread
				cost = {{"i", 225771, 40}},	-- 40x Algari Seekerthread
			}),
			ach(40487, {	-- 50 Algari Seekerthread
				cost = {{"i", 225771, 50}},	-- 50x Algari Seekerthread
			}),
			ach(40488, {	-- 60 Algari Seekerthread
				cost = {{"i", 225771, 60}},	-- 60x Algari Seekerthread
			}),
			ach(40489, {	-- 70 Algari Seekerthread
				cost = {{"i", 225771, 70}},	-- 70x Algari Seekerthread
			}),
			ach(40490, {	-- 80 Algari Seekerthread
				cost = {{"i", 225771, 80}},	-- 80x Algari Seekerthread
			}),
			ach(40491, {	-- 90 Algari Seekerthread
				cost = {{"i", 225771, 90}},	-- 90x Algari Seekerthread
			}),
			ach(40492, {	-- 100 Algari Seekerthread
				cost = {{"i", 225771, 100}},	-- 100x Algari Seekerthread
			}),
			ach(19415, {	-- Algari Fisherman
				cost = {{"i", 224752, 20}},	-- 20x Soaked Journal Entry
			}),
		}),
		filter(MISC, {
			i(226392, {	-- Careless Dasher's Treasure
				currency(3055),
			}),
			i(225768),	-- Crusty Darkmoon Card
		}),
	}),
	expansion(EXPANSION.MID, {
		n(ACHIEVEMENTS, {
			ach(42797, {	-- Fishing at Midnight
				cost = {
					{ "i", 262649, 30 },	-- 30x An Angler's Deep Dive
					{ "i", 262787, 30 },	-- 30x Dredged Journal Entry
					{ "i", 254875, 3 },	-- 3x Muck-Covered Writings
				},
				timeline = { ADDED_12_0_1_LAUNCH },
				groups = { i(264002) },	-- Midnight Fisher's Shop Sign (DECOR!)
			}),
			ach(63510, {	-- The Briny Best
				timeline = { ADDED_12_1_0 },
				groups = {
					title(779),	-- Briny <Name>
				},
			}),
		}),
		filter(RECIPES, {
			i(244791),	-- Recipe: Amani Angler's Ward
			i(244817),	-- Recipe: Blood Hunter Lure
			i(244816),	-- Recipe: Lucky Loa Lure
			i(244815),	-- Recipe: Ominous Octopus Lure
		}),
		n(TREASURES, {
			o(540505, {	-- Patient Treasure
				description = "Has a chance to spawn nearby while fishing.",
				maps = { MAP.MIDNIGHT.QUELTHALAS },
			}),
		}),
	}),
})));
