-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
root(ROOTS.Professions, prof(MINING, bubbleDownSelf({ requireSkill = MINING }, {
	-- #if AFTER 3.0.2
	n(DISCOVERY, {
		r(53120, {timeline = {ADDED_3_0_2, REMOVED_6_0_2}, rank = 1 }),	-- Toughness [Rank 1]
		r(53121, {timeline = {ADDED_3_0_2, REMOVED_6_0_2}, rank = 2 }),	-- Toughness [Rank 2]
		r(53122, {timeline = {ADDED_3_0_2, REMOVED_6_0_2}, rank = 3 }),	-- Toughness [Rank 3]
		r(53123, {timeline = {ADDED_3_0_2, REMOVED_6_0_2}, rank = 4 }),	-- Toughness [Rank 4]
		r(53124, {timeline = {ADDED_3_0_2, REMOVED_6_0_2}, rank = 5 }),	-- Toughness [Rank 5]
		r(53040, {timeline = {ADDED_3_0_3, REMOVED_6_0_2}, rank = 6 }),	-- Toughness [Rank 6]
		r(74496, {timeline = {ADDED_4_0_3_LAUNCH, REMOVED_6_0_2}, rank = 7 }),	-- Toughness [Rank 7]
		r(102163, {timeline = {ADDED_5_0_4, REMOVED_6_0_2}, rank = 8 }),	-- Toughness [Rank 8]
	}),
	-- #endif
	expansion(EXPANSION.CLASSIC, {
		n(ACHIEVEMENTS, {
			timeline = { ADDED_10_1_7 },
			groups = {
				ach(18841),	-- Doing Your Share (automated)
			},
		}),
		n(GATHERING_HEADER, {
			-- Copper
			o(1731, {	-- Copper Vein
				maps = {
					DARKSHORE,
					DUN_MOROGH,
					DUROTAR,
					ELWYNN_FOREST,
					LOCH_MODAN,
					MULGORE,
					SILVERPINE_FOREST,
					TIRISFAL_GLADES,
					WESTFALL,
					-- #if AFTER CATA
					AZSHARA,
					NORTHERN_BARRENS,
					-- #else
					THE_BARRENS,
					-- #endif
					-- #if AFTER TBC
					AZUREMYST_ISLE,
					BLOODMYST_ISLE,
					EVERSONG_WOODS,
					-- #endif
				},
				sym = gather({
					2770,	-- Copper Ore
					2835,	-- Rough Stone
					-- #if BEFORE TBC
					774,	-- Malachite
					1210,	-- Shadowgem
					818,	-- Tigerseye
					-- #endif
				}),
			}),
			-- #if ANYCLASSIC
			o(2055, {	-- Copper Vein (Redridge Mountains - Rethban Ore)
			-- Note: This node reportedly was replaced by o(1731) with Cata during retail, but the same is not happening on classic Cata+
				coord = { 20.7, 27.0, REDRIDGE_MOUNTAINS },	-- Rethban Caverns
			}),
			o(103713, {	-- Copper Vein (The Barrens - Horde only)
				-- Note: This node get removed at an unknown point between MOP and TWW.
				-- #if BEFORE CATA
				coord = { 47.9, 87.2, THE_BARRENS },	-- Bael Modan Excavation
				-- #endif
				races = HORDE_ONLY,
			}),
			o(3763, {	-- Copper Vein (The Barrens - Blood Shard)
				-- Note: This node get replaced by o(1731) at an unknown point between MOP and TWW.
				maps = {
					-- #if AFTER CATA
					NORTHERN_BARRENS,
					-- #else
					THE_BARRENS,
					-- #endif
				},
			}),
			-- #endif
			o(181248, {	-- Copper Vein (Ghostlands - Underlight Ore)
				coord = { 30.0, 50.0, GHOSTLANDS },
				timeline = { ADDED_2_0_1 },
			}),
			-- Dark Iron Ore
			o(165658, {	-- Dark Iron Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 230,
				-- #endif
				maps = {
					BLACKROCK_DEPTHS,
					MOLTEN_CORE,
					-- #if BEFORE CATA
					BURNING_STEPPES,
					SEARING_GORGE,
					-- #endif
				},
				sym = gather(
					11370,	-- Dark Iron Ore
					11382	-- Blood of the Mountain
				),
			}),
			-- ____________________________________________
			-- Gold
			o(1734, {	-- Gold Vein
				description = "Gold Vein is a rare spawn in place of Iron Deposits and Mithril Deposits.",
				-- #if BEFORE 6.0.0
				learnedAt = 155,
				-- #endif
				maps = {
					ARATHI_HIGHLANDS,
					BADLANDS,
					BURNING_STEPPES,
					DESOLACE,
					FERALAS,
					SEARING_GORGE,
					TANARIS,
					-- #if AFTER CATA
					EASTERN_PLAGUELANDS,
					FERALAS,
					SOUTHERN_BARRENS,
					THE_CAPE_OF_STRANGLETHORN,
					THE_HINTERLANDS,
					WESTERN_PLAGUELANDS,
					-- #else
					ALTERAC_MOUNTAINS,
					AZSHARA,
					FELWOOD,
					STRANGLETHORN_VALE,
					THOUSAND_NEEDLES,
					-- #endif
				},
				-- #if AFTER CATA
				coord = { 44.1, 37.2, THOUSAND_NEEDLES },	-- Splithoof Hold cave
				-- #endif
				sym = gather({
					2776,	-- Gold Ore
					108296,	-- Gold Ore Nugget
					-- #if BEFORE TBC
					3864,	-- Citrine
					1529,	-- Jade
					1705,	-- Lesser Moonstone
					-- #endif
				}),
			}),
			-- #if ANYCLASSIC
			o(150080, {	-- Gold Vein (Blasted Lands - Horde only)
				-- Note: This node get removed at an unknown point between MOP and TWW.
				coord = { 50.4, 10.3, BLASTED_LANDS },	-- Nethergarde Mine
				-- #if BEFORE 6.0.0
				learnedAt = 155,
				-- #endif
				races = HORDE_ONLY,
			}),
			o(181109, {	-- Gold Vein (Felwood)
				-- Note: This node get replaced by o(1734) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 155,
				-- #endif
				maps = { FELWOOD },
			}),
			-- #endif
			o(73941, {	-- Ooze Covered Gold Vein
				coords = {
					{ 76.8, 61.5, FERALAS },	-- The Writhing Deep - west
					{ 73.5, 63.5, FERALAS },	-- The Writhing Deep - east
					{ 66.1, 86.2, THOUSAND_NEEDLES },	-- Sunken Dig Site.
				},
				-- #if BEFORE 6.0.0
				learnedAt = 155,
				-- #endif
				sym = gather(
					2776,	-- Gold Ore
					108296	-- Gold Ore Nugget
				),
			}),
			-- ____________________________________________
			-- Iron
			o(1735, {	-- Iron Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 125,
				-- #endif
				maps = {
					ARATHI_HIGHLANDS,
					BADLANDS,
					DESOLACE,
					-- #if AFTER CATA
					EASTERN_PLAGUELANDS,
					FERALAS,
					SOUTHERN_BARRENS,
					THE_CAPE_OF_STRANGLETHORN,
					THE_HINTERLANDS,
					WESTERN_PLAGUELANDS,
					-- #else
					ALTERAC_MOUNTAINS,
					STRANGLETHORN_VALE,
					THOUSAND_NEEDLES,
					-- #endif
				},
				sym = gather({
					2772,	-- Iron Ore
					108297,	-- Iron Ore Nugget
					2838,	-- Heavy Stone
					-- #if BEFORE TBC
					3864,	-- Citrine
					1529,	-- Jade
					1705,	-- Lesser Moonstone
					-- #endif
				}),
			}),
			-- ____________________________________________
			-- Mithril
			o(2040, {	-- Mithril Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 175,
				-- #endif
				maps = {
					ARATHI_HIGHLANDS,
					BADLANDS,
					BURNING_STEPPES,
					FERALAS,
					SEARING_GORGE,
					TANARIS,
					-- #if AFTER CATA
					EASTERN_PLAGUELANDS,
					THOUSAND_NEEDLES,
					-- #else
					AZSHARA,
					-- #endif
					-- #if NOT ANYCLASSIC
					FELWOOD,
					-- #endif
				},
				sym = gather({
					3858,	-- Mithril Ore
					108300,	-- Mithril Ore Nugget
					7912,	-- Solid Stone
					9262,	-- Black Vitriol
					-- #if BEFORE TBC
					7909,	-- Aquamarine
					3864,	-- Citrine
					7910,	-- Star Ruby
					-- #endif
				}),
			}),
			-- #if ANYCLASSIC
			o(150079, {	-- Mithril Deposit (Blasted Lands - Horde only)
				-- Note: This node get removed at an unknown point between MOP and TWW.
				coord = { 50.4, 10.3, BLASTED_LANDS },	-- Nethergarde Mine
				-- #if BEFORE 6.0.0
				learnedAt = 175,
				-- #endif
				races = HORDE_ONLY,
			}),
			o(176645, {	-- Mithril Deposit (Felwood)
				-- Note: This node get replaced by o(2040) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 175,
				-- #endif
				maps = { FELWOOD },
			}),
			-- #endif
			o(123310, {	-- Ooze Covered Mithril Deposit
				coords = {
					{ 76.8, 61.5, FERALAS },	-- The Writhing Deep - west
					{ 73.5, 63.5, FERALAS },	-- The Writhing Deep - east
					{ 66.1, 86.2, THOUSAND_NEEDLES },	-- Sunken Dig Site.
				},
				-- #if BEFORE 6.0.0
				learnedAt = 175,
				-- #endif
			}),
			-- ____________________________________________
			-- Obsidian Chunk
			o(181069, {	-- Large Obsidian Chunk
				-- #if BEFORE 6.0.0
				learnedAt = 305,
				-- #endif
				maps = {
					RUINS_OF_AHNQIRAJ,
					TEMPLE_OF_AHNQIRAJ,
					-- #if BEFORE CATA
					SILITHUS,
					-- #endif
				},
				sym = gather(
					108297,	-- Iron Ore Nugget
					108294	-- Silver Ore Nugget
				),
			}),
			o(181068, {	-- Small Obsidian Chunk
				-- #if BEFORE 6.0.0
				learnedAt = 305,
				-- #endif
				maps = {
					RUINS_OF_AHNQIRAJ,
					TEMPLE_OF_AHNQIRAJ,
					-- #if BEFORE CATA
					SILITHUS,
					-- #endif
				},
				sym = gather(
					108297,	-- Iron Ore Nugget
					108294	-- Silver Ore Nugget
				),
			}),
			-- ____________________________________________
			-- Silver
			o(73940, {	-- Ooze Covered Silver Vein
				-- #if BEFORE 6.0.0
				learnedAt = 75,
				-- #endif
				coord = { 66.1, 86.2, THOUSAND_NEEDLES },	-- Sunken Dig Site.
				sym = gather(
					2775,	-- Silver Ore
					108294	-- Silver Ore Nugget
				),
			}),
			o(1733, {	-- Silver Vein
				-- #if BEFORE 6.0.0
				learnedAt = 75,
				-- #endif
				maps = {
					ARATHI_HIGHLANDS,
					ASHENVALE,
					BADLANDS,
					DESOLACE,
					DUSKWOOD,
					HILLSBRAD_FOOTHILLS,
					STONETALON_MOUNTAINS,
					WETLANDS,
					-- #if BEFORE CATA
					ALTERAC_MOUNTAINS,
					REDRIDGE_MOUNTAINS,
					STRANGLETHORN_VALE,
					THOUSAND_NEEDLES,
					-- #else
					EASTERN_PLAGUELANDS,
					FERALAS,
					NORTHERN_STRANGLETHORN,
					SOUTHERN_BARRENS,
					THE_CAPE_OF_STRANGLETHORN,
					THE_HINTERLANDS,
					WESTERN_PLAGUELANDS,
					-- #endif
				},
				sym = gather({
					2775,	-- Silver Ore
					108294,	-- Silver Ore Nugget
					-- #if BEFORE TBC
					1705,	-- Lesser Moonstone
					1206,	-- Moss Agate
					1210,	-- Shadowgem
					-- #endif
				}),
			}),
			-- #if ANYCLASSIC
			o(105569, {	-- Silver Vein (The Barrens/Hillsbrad Foothills - Horde only)
				-- Note: This node get removed at an unknown point between MOP and TWW.
				coords = {
					-- #if AFTER CATA
					{ 33.5, 72.0, HILLSBRAD_FOOTHILLS },	-- Azureload Mine
					-- #else
					{ 27.5, 57.5, HILLSBRAD_FOOTHILLS },	-- Azureload Mine
					{ 47.9, 87.2, THE_BARRENS },	-- Bael Modan Excavation
					-- #endif
				},
				-- #if BEFORE 6.0.0
				learnedAt = 75,
				-- #endif
				races = HORDE_ONLY,
			}),
			-- #endif
			-- ____________________________________________
			-- Thorium
			o(177388, {	-- Ooze Covered Rich Thorium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 275,
				-- #endif
				maps = { SILITHUS },
				sym = gather({
					10620,	-- Thorium Ore
					108298,	-- Thorium Ore Nugget
					12365,	-- Dense Stone
					12363,	-- Arcane Crystal
					-- #if BEFORE TBC
					12800,	-- Azerothian Diamond
					12361,	-- Blue Sapphire
					12364,	-- Huge Emerald
					12799,	-- Large Opal
					7910,	-- Star Ruby
					-- #endif
				}),
			}),
			o(123848, {	-- Ooze Covered Thorium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 245,
				-- #endif
				coord = { 50.0, 81.2, UNGORO_CRATER },	-- The Slithering Scar
				sym = gather({
					10620,	-- Thorium Ore
					108298,	-- Thorium Ore Nugget
					12365,	-- Dense Stone
					12363,	-- Arcane Crystal
					-- #if BEFORE TBC
					12800,	-- Azerothian Diamond
					12361,	-- Blue Sapphire
					12364,	-- Huge Emerald
					12799,	-- Large Opal
					7910,	-- Star Ruby
					-- #endif
				}),
			}),
			o(175404, {	-- Rich Thorium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 275,
				-- #endif
				maps = {
					UNGORO_CRATER,
					WINTERSPRING,
					-- #if AFTER CATA
					BLASTED_LANDS,
					SILITHUS,
					SWAMP_OF_SORROWS,
					-- #else
					AZSHARA,
					BURNING_STEPPES,
					EASTERN_PLAGUELANDS,
					-- #endif
				},
				sym = gather({
					10620,	-- Thorium Ore
					108298,	-- Thorium Ore Nugget
					12365,	-- Dense Stone
					12363,	-- Arcane Crystal
					-- #if BEFORE TBC
					12800,	-- Azerothian Diamond
					12361,	-- Blue Sapphire
					12364,	-- Huge Emerald
					12799,	-- Large Opal
					7910,	-- Star Ruby
					-- #endif
				}),
			}),
			o(324, {	-- Small Thorium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 245,
				-- #endif
				maps = {
					SILITHUS,
					UNGORO_CRATER,
					WINTERSPRING,
					-- #if AFTER CATA
					BLASTED_LANDS,
					SWAMP_OF_SORROWS,
					-- #else
					AZSHARA,
					BURNING_STEPPES,
					EASTERN_PLAGUELANDS,
					WESTERN_PLAGUELANDS,
					-- #endif
				},
				sym = gather({
					10620,	-- Thorium Ore
					108298,	-- Thorium Ore Nugget
					12365,	-- Dense Stone
					9262,	-- Black Vitriol
					-- #if BEFORE TBC
					12800,	-- Azerothian Diamond
					12361,	-- Blue Sapphire
					12364,	-- Huge Emerald
					12799,	-- Large Opal
					7910,	-- Star Ruby
					-- #endif
				}),
			}),
			-- #if ANYCLASSIC
			o(150082, {	-- Small Thorium Vein (Blasted Lands - Horde only)
				-- Note: This node get replaced by o(324) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 245,
				-- #endif
				maps = { BLASTED_LANDS },
				races = HORDE_ONLY,
			}),
			o(176643, {	-- Small Thorium Vein (Felwood)
				-- Note: This node get removed at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 245,
				-- #endif
				maps = { FELWOOD },
			}),
			-- #endif
			-- ____________________________________________
			-- Tin
			o(1732, {	-- Tin Vein
				-- #if BEFORE 6.0.0
				learnedAt = 65,
				-- #endif
				maps = {
					ASHENVALE,
					HILLSBRAD_FOOTHILLS,
					STONETALON_MOUNTAINS,
					-- #if BEFORE CATA
					REDRIDGE_MOUNTAINS,
					THOUSAND_NEEDLES,
					-- #else
					NORTHERN_STRANGLETHORN,
					-- #endif
					WETLANDS,
				},
				sym = gather({
					2771,	-- Tin Ore
					108295,	-- Tin Ore Nugget
					2836,	-- Coarse Stone
					-- #if BEFORE TBC
					1705,	-- Lesser Moonstone
					1206,	-- Moss Agate
					1210,	-- Shadowgem
					-- #endif
				}),
			}),
			-- #if ANYCLASSIC
			o(103711, {	-- Tin Vein (The Barrens/Hillsbrad Foothills - Horde only)
				-- Note: This node get removed at an unknown point between MOP and TWW.
				coords = {
					-- #if AFTER CATA
					{ 33.5, 72.0, HILLSBRAD_FOOTHILLS },	-- Azureload Mine
					-- #else
					{ 27.5, 57.5, HILLSBRAD_FOOTHILLS },	-- Azureload Mine
					{ 47.9, 87.2, THE_BARRENS },	-- Bael Modan Excavation
					-- #endif
				},
				-- #if BEFORE 6.0.0
				learnedAt = 65,
				-- #endif
				races = HORDE_ONLY,
			}),
			o(2054, {	-- Tin Vein (Redridge Mountains - Rethban Ore)
				-- Note: This node get replaced by o(1732) at an unknown point between MOP and TWW.
				coord = { 20.7, 27.0, REDRIDGE_MOUNTAINS },	-- Rethban Caverns
				-- #if BEFORE 6.0.0
				learnedAt = 65,
				-- #endif
			}),
			o(3764, {	-- Tin Vein (The Barrens - Blood Shard)
				-- Note: This node get replaced by o(1732) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 65,
				-- #endif
				maps = {
					-- #if AFTER CATA
					NORTHERN_BARRENS,
					-- #else
					THE_BARRENS,
					-- #endif
				},
			}),
			-- #endif
			o(181249, {	-- Tin Vein (Ghostlands - Underlight Ore)
				coord = { 30.0, 50.0, GHOSTLANDS },
				timeline = { ADDED_2_0_1 },
				-- #if BEFORE 6.0.0
				learnedAt = 65,
				-- #endif
			}),
			-- ____________________________________________
			-- Truesilver
			o(123309, {	-- Ooze Covered Truesilver Deposit
				coords = {
					-- #if BEFORE CATA
					{ 76.8, 61.5, FERALAS },	-- The Writhing Deep - west
					{ 73.5, 63.5, FERALAS },	-- The Writhing Deep - east
					-- #endif
					{ 50.0, 81.2, UNGORO_CRATER },	-- The Slithering Scar
				},
				-- #if BEFORE 6.0.0
				learnedAt = 230,
				-- #endif
				maps = { SILITHUS },
				sym = gather(
					7911,	-- Truesilver Ore
					108299	-- Truesilver Ore Nugget
				),
			}),
			o(2047, {	-- Truesilver Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 230,
				-- #endif
				maps = {
					BADLANDS,
					BURNING_STEPPES,
					EASTERN_PLAGUELANDS,
					FERALAS,
					SEARING_GORGE,
					TANARIS,
					UNGORO_CRATER,
					WINTERSPRING,
					-- #if AFTER CATA
					BLASTED_LANDS,
					FELWOOD,
					SILITHUS,
					SWAMP_OF_SORROWS,
					THOUSAND_NEEDLES,
					-- #else
					AZSHARA,
					-- #endif
				},
				sym = gather({
					7911,	-- Truesilver Ore
					108299,	-- Truesilver Ore Nugget
					-- #if BEFORE TBC
					7909,	-- Aquamarine
					3864,	-- Citrine
					7910,	-- Star Ruby
					-- #endif
				}),
			}),
			-- #if ANYCLASSIC
			o(150081, {	-- Truesilver Deposit (Blasted Lands - Horde only)
				-- Note: This node get removed at an unknown point between MOP and TWW.
				coord = { 50.4, 10.3, BLASTED_LANDS },	-- Nethergarde Mine
				-- #if BEFORE 6.0.0
				learnedAt = 230,
				-- #endif
				races = HORDE_ONLY,
			}),
			o(181108, {	-- Truesilver Deposit (Felwood)
				-- Note: This node get replaced by o(2047) at an unknown point between MOP and TWW.
				-- #if BEFORE 6.0.0
				learnedAt = 230,
				-- #endif
				maps = { FELWOOD },
			}),
			-- #endif
		}),
	}),
	expansion(EXPANSION.TBC, {
		n(GATHERING_HEADER, {
			-- Nodes
			o(181556, {	-- Adamantite Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 325,
				-- #endif
				maps = {
					BLADES_EDGE_MOUNTAINS,
					ISLE_OF_QUELDANAS,
					NAGRAND,
					NETHERSTORM,
					SHADOWMOON_VALLEY,
					TEROKKAR_FOREST,
					ZANGARMARSH,
				},
				sym = gather(
					23425,	-- Adamantite Ore
					108302,	-- Adamantite Ore Nugget
					23427	-- Eternium Ore
				),
			}),
			o(181555, {	-- Fel Iron Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 300,
				-- #endif
				maps = {
					BLADES_EDGE_MOUNTAINS,
					HELLFIRE_PENINSULA,
					NAGRAND,
					NETHERSTORM,
					SHADOWMOON_VALLEY,
					TEROKKAR_FOREST,
					ZANGARMARSH,
				},
				sym = gather(
					23424,	-- Fel Iron Ore
					108301	-- Fel Iron Ore Nugget
				),
			}),
			o(181557, {	-- Khorium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 350,
				-- #endif
				maps = {
					AUCHINDOUN_AUCHENAI_CRYPTS,
					AUCHINDOUN_MANA_TOMBS,
					AUCHINDOUN_SETHEKK_HALLS,
					AUCHINDOUN_SHADOW_LABYRINTH,
					BLADES_EDGE_MOUNTAINS,
					COILFANG_RESERVOIR_SLAVE_PENS,
					COILFANG_RESERVOIR_STEAMVAULT,
					COILFANG_RESERVOIR_UNDERBOG,
					ISLE_OF_QUELDANAS,
					NAGRAND,
					NETHERSTORM,
					SHADOWMOON_VALLEY,
					TEROKKAR_FOREST,
				},
				sym = gather(
					23427,	-- Eternium Ore
					23426,	-- Khorium Ore
					108304	-- Khorium Ore Nugget
				),
			}),
			o(181569, {	-- Rich Adamantite Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 350,
				-- #endif
				maps = {
					BLADES_EDGE_MOUNTAINS,
					ISLE_OF_QUELDANAS,
					NAGRAND,
					NETHERSTORM,
					SHADOWMOON_VALLEY,
					TEROKKAR_FOREST,
					ZANGARMARSH,
				},
				sym = gather(
					23425,	-- Adamantite Ore
					108302,	-- Adamantite Ore Nugget
					23427	-- Eternium Ore
				),
			}),
			o(181570, {	-- Rich Adamantite Deposit (Another ID for deposits exclusive to Nagrand.)
				-- #if BEFORE 6.0.0
				learnedAt = 350,
				-- #endif
				maps = { NAGRAND },
				sym = gather(
					23425,	-- Adamantite Ore
					23427	-- Eternium Ore
				),
			}),
		}),
	}),
	expansion(EXPANSION.WRATH, {
		n(GATHERING_HEADER, {
			-- Nodes
			o(189978, {	-- Cobalt Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 350,
				-- #endif
				maps = {
					BOREAN_TUNDRA,
					DRAGONBLIGHT,
					GRIZZLY_HILLS,
					HOWLING_FJORD,
					ZULDRAK,
				},
				sym = gather(
					36909,	-- Cobalt Ore
					108305	-- Cobalt Ore Nugget
				),
			}),
			o(189979, {	-- Rich Cobalt Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 375,
				-- #endif
				maps = {
					BOREAN_TUNDRA,
					DRAGONBLIGHT,
					GRIZZLY_HILLS,
					HOWLING_FJORD,
					ZULDRAK,
				},
				sym = gather(
					36909,	-- Cobalt Ore
					108305	-- Cobalt Ore Nugget
				),
			}),
			o(189981, {	-- Rich Saronite Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 425,
				-- #endif
				maps = {
					DRAGONBLIGHT,
					ICECROWN,
					SHOLAZAR_BASIN,
					THE_STORM_PEAKS,
					WINTERGRASP,
				},
				sym = gather(
					36912,	-- Saronite Ore
					108306	-- Saronite Ore Nugget
				),
			}),
			o(189980, {	-- Saronite Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 400,
				-- #endif
				maps = {
					DRAGONBLIGHT,
					ICECROWN,
					SHOLAZAR_BASIN,
					THE_STORM_PEAKS,
					WINTERGRASP,
				},
				sym = gather(
					36912,	-- Saronite Ore
					108306	-- Saronite Ore Nugget
				),
			}),
			o(191133, {	-- Titanium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 450,
				-- #endif
				maps = {
					DRAGONBLIGHT,
					ICECROWN,
					SHOLAZAR_BASIN,
					THE_STORM_PEAKS,
					WINTERGRASP,
				},
				sym = gather(
					36910,	-- Titanium Ore
					108391	-- Titanium Ore Nugget
				),
			}),
		}),
	}),
	expansion(EXPANSION.CATA, {
		n(GATHERING_HEADER, {
			-- Nodes
			o(202738, {	-- Elementium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 475,
				-- #endif
				maps = {
					TOL_BARAD,
					TOL_BARAD_PENINSULA,
					TWILIGHT_HIGHLANDS,
					ULDUM,
				},
				sym = gather({
					52185,	-- Elementium Ore
					108308,	-- Elementium Ore Nugget
					-- #if NOT ANYCLASSIC
					67282,	-- Elementium Geode (PET!)
					-- #endif
				}),
			}),
			o(202736, {	-- Obsidium Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 425,
				-- #endif
				maps = {
					DEEPHOLM,
					MOUNT_HYJAL,
					VASHJIR_ABYSSAL_DEPTHS,
					VASHJIR_KELPTHAR_FOREST,
					VASHJIR_SHIMMERING_EXPANSE,
				},
				sym = gather(
					53038,	-- Obsidium Ore
					108307	-- Obsidium Ore Nugget
				),
			}),
			o(202737, {	-- Pyrite Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 525,
				-- #endif
				maps = {
					TWILIGHT_HIGHLANDS,
					ULDUM,
				},
				sym = gather(
					52183,	-- Pyrite Ore
					108309	-- Pyrite Ore Nugget
				),
			}),
			o(202741, {	-- Rich Elementium Vein
				-- #if BEFORE 6.0.0
				learnedAt = 500,
				-- #endif
				maps = {
					TOL_BARAD,
					TOL_BARAD_PENINSULA,
					TWILIGHT_HIGHLANDS,
					ULDUM,
				},
				sym = gather({
					52185,	-- Elementium Ore
					108308,	-- Elementium Ore Nugget
					-- #if NOT ANYCLASSIC
					67282,	-- Elementium Geode (PET!)
					-- #endif
				}),
			}),
			o(202739, {	-- Rich Obsidium Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 450,
				-- #endif
				maps = {
					DEEPHOLM,
					MOUNT_HYJAL,
					VASHJIR_ABYSSAL_DEPTHS,
					VASHJIR_KELPTHAR_FOREST,
					VASHJIR_SHIMMERING_EXPANSE,
				},
				sym = gather(
					53038,	-- Obsidium Ore
					108307	-- Obsidium Ore Nugget
				),
			}),
			o(202740, {	-- Rich Pyrite Deposit
				-- #if BEFORE 6.0.0
				learnedAt = 525,
				-- #endif
				maps = {
					TOL_BARAD,
					TOL_BARAD_PENINSULA,
				},
				sym = gather(
					52183,	-- Pyrite Ore
					108309	-- Pyrite Ore Nugget
				),
			}),
		}),
	}),
	expansion(EXPANSION.LEGION, {
		n(ACHIEVEMENTS, timelineSelf({ timeline = { ADDED_10_1_7 } }, {
			ach(18839),	-- Broken Isles Mining Techniques (automated)
		})),
		header(HEADERS.Spell, 247850, {	-- Empyrium Deposit [Rank 3]
			providers = {
				{ "o", 272768 },	-- Empyrium Deposit
				{ "o", 272778 },	-- Rich Empyrium Deposit
			},
			timeline = { ADDED_7_3_0 },
			maps = {
				ANTORAN_WASTES,
				KROKUUN,
				EREDATH,
			},
			groups = {
				q(48034, {	-- Empyrium Deposit Chunk
					provider = { "i", 151860 },	-- Empyrium Deposit Chunk
					groups = {
						r(247848),	-- Empyrium Deposit [Rank 1]
					},
				}),
				q(48035, {	-- Angling For a Better Strike
					sourceQuests = { 48034 },	-- Empyrium Deposit Chunk
					provider = { "i", 151861 },	-- Empyrium Dust
					groups = {
						r(247849),	-- Empyrium Deposit [Rank 2]
					},
				}),
				q(48036, {	-- Precision Perfected
					sourceQuests = { 48035 },	-- Angling For a Better Strike
					provider = { "i", 151862 },	-- Unusable Empyrium Core
					groups = {
						r(247850),	-- Empyrium Deposit [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 247853, {	-- Empyrium Seam [Rank 3]
			provider = { "o", 272780 },	-- Empyrium Seam
			timeline = { ADDED_7_3_0 },
			maps = {
				ANTORAN_WASTES,
				KROKUUN,
				EREDATH,
			},
			groups = {
				q(48037, {	-- Empyrium Seam Chunk
					provider = { "i", 151863 },	-- Empyrium Seam Chunk
					groups = {
						r(247851),	-- Empyrium Seam [Rank 1]
					},
				}),
				q(48038, {	-- Don't Just Pick At It
					sourceQuests = { 48037 },	-- Empyrium Seam Chunk
					provider = { "i", 151864 },	-- Embedded Empyrium Ore
					groups = {
						r(247852),	-- Empyrium Seam [Rank 2]
					},
				}),
				q(48039, {	-- Balancing the Break
					sourceQuests = { 48038 },	-- Don't Just Pick At It
					provider = { "i", 151865 },	-- Empyrium Bits
					groups = {
						r(247853),	-- Empyrium Seam [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 184494, {	-- Felslate Deposit [Rank 3]
			providers = {
				{ "o", 241743 },	-- Felslate Deposit
				{ "o", 245325 },	-- Rich Felslate Deposit
			},
			maps = {
				AZSUNA,
				SURAMAR,
				STORMHEIM,
				VALSHARAH,
				HIGHMOUNTAIN,
				BROKEN_SHORE,
			},
			groups = {
				q(38795, {	-- Felslate Deposit Sample
					provider = { "i", 124496 },	-- Felslate Deposit Sample
					groups = {
						r(184492),	-- Felslate Deposit [Rank 1]
					},
				}),
				q(38800, {	-- Rin'thissa's Eye
					sourceQuests = {
						38799,	-- Darkheart Thicket: Nal'ryssa's Sisters
						38795,	-- Felslate Deposit Sample
					},
					provider = { "i", 124499 },	-- Ore-Bound Eye
					groups = {
						r(184493),	-- Felslate Deposit [Rank 2]
					},
				}),
				q(38803, {	-- Rin'thissa
					sourceQuests = { 38800 },	-- Rin'thissa's Eye
					provider = { "n", 93893 },	-- Rin'thissa
					coord = { 31.8, 65.8, SURAMAR },
					groups = {
						r(184494),	-- Felslate Deposit [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 184498, {	-- Felslate Seam [Rank 3]
			provider = { "o", 255344 },	-- Felslate Seam
			maps = {
				AZSUNA,
				SURAMAR,
				STORMHEIM,
				VALSHARAH,
				HIGHMOUNTAIN,
				BROKEN_SHORE,
			},
			groups = {
				q(38796, {	-- Felslate Seam Sample
					provider = { "i", 124497 },	-- Felslate Seam Sample
					groups = {
						r(184496),	-- Felslate Seam [Rank 1]
					},
				}),
				q(38801, {	-- Lyrelle's Right Arm
					sourceQuests = {
						38799,	-- Darkheart Thicket: Nal'ryssa's Sisters
						38796,	-- Felslate Seam Sample
					},
					provider = { "i", 124500 },	-- Severed Arm
					groups = {
						r(184497),	-- Felslate Seam [Rank 2]
					},
				}),
				q(38804, {	-- Lyrelle
					sourceQuests = { 38801 },	-- Lyrelle's Right Arm
					provider = { "n", 93776 },	-- Lyrelle
					coord = { 28.0, 26.4, SURAMAR },
					groups = {
						r(184498),	-- Felslate Seam [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 191970, {	-- Infernal Brimstone [Rank 3]
			symselector=SymSelector.LEGION_MINING_INFERNAL_BRIMSTONE_R3,
			crs = { 93237 },	-- Brimstone Destroyer
			maps = {
				AZSUNA,
				SURAMAR,
				STORMHEIM,
				VALSHARAH,
				HIGHMOUNTAIN,
				BROKEN_SHORE,
			},
			groups = {
				q(38806, {	-- Infernal Brimstone Sample
					provider = { "i", 124502 },	-- Infernal Brimstone Sample
					groups = {
						r(184504),	-- Infernal Brimstone [Rank 1]
					},
				}),
				q(38807, {	-- Infernal Brimstone Analysis
					description = "Need Rank 2 in all other mining ranks.",
					sourceQuests = {
						38806,	-- Infernal Brimstone Sample
						38800,	-- Rin'thissa's Eye
						38801,	-- Lyrelle's Right Arm
						38789,	-- Rethu's Journal
						38790,	-- Rethu's Pick
						38802,	-- Ondri's Still-Beating Heart
						38791,	-- Rethu's Horn
					},
					provider = { "n", 93189 },	-- Mama Diggs <Mining Trainer>
					coord = { 46.2, 26.4, LEGION_DALARAN },
					groups = {
						r(184505),	-- Infernal Brimstone [Rank 2]
						i(128392),	-- Deepholm Mineral Analysis (QI!)
						i(128396),	-- Obsidian Forest Analysis (QI!)
						i(128405),	-- Saronite Composition Analysis (QI!)
					},
				}),
				q(39790, {	-- Infernal Brimstone Theory
					sourceQuests = { 38807 },	-- Infernal Brimstone Analysis
					provider = { "n", 93189 },	-- Mama Diggs <Mining Trainer>
					coord = { 46.2, 26.4, LEGION_DALARAN },
					groups = {
						i(128852),	-- Infernal Brimstone Sample (QI!)
					},
				}),
				q(39763, {	-- For Whom the Fel Tolls
					sourceQuests = { 39790 },	-- Infernal Brimstone Theory
					provider = { "n", 97360 },	-- Matthew Rabis <Feral Warlock>
					coord = { 47.2, 56.0, LEGION_THE_UNDERBELLY },
					groups = {
						i(128813),	-- Fel Energy Core (QI!)
					},
				}),
				q(39817, {	-- The Brimstone's Secret
					sourceQuests = { 39763 },	-- For Whom the Fel Tolls
					provider = { "n", 97360 },	-- Matthew Rabis <Feral Warlock>
					coord = { 47.2, 56.0, LEGION_THE_UNDERBELLY },
				}),
				q(39830, {	-- Hellfire Citadel: Hellfire and Brimstone
					sourceQuests = { 39817 },	-- The Brimstone's Secret
					provider = { "n", 93189 },	-- Mama Diggs <Mining Trainer>
					coord = { 46.2, 26.4, LEGION_DALARAN },
					maps = { 661, 662, 663, 664, 665, 666, 667, 668, 669, 670 },	-- Hellfire Citadel
					groups = {
						r(191970),	-- Infernal Brimstone [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 184457, {	-- Leystone Deposit [Rank 3]
			providers = {
				{ "o", 241726 },	-- Leystone Deposit
				{ "o", 245324 },	-- Rich Leystone Deposit
			},
			maps = {
				AZSUNA,
				SURAMAR,
				STORMHEIM,
				VALSHARAH,
				HIGHMOUNTAIN,
				BROKEN_SHORE,
			},
			groups = {
				q(38777, {	-- Leystone Deposit Sample
					provider = { "i", 124489 },	-- Leystone Deposit Sample
					groups = {
						r(184454),	-- Leystone Deposit [Rank 1]
					},
				}),
				q(38789, {	-- Rethu's Journal
					sourceQuests = {
						38777,	-- Leystone Deposit Sample
						38787,	-- The Legend of Rethu Ironhorn
					},
					provider = { "i", 124492 },	-- Torn Journal Page
					groups = {
						r(184456),	-- Leystone Deposit [Rank 2]
					},
				}),
				q(38792, {	-- Rethu's Lesson
					sourceQuests = { 38789 },	-- Rethu's Journal
					provider = { "n", 93735 },	-- Rethu Ironhorn
					coord = { 37.8, 48.6, SURAMAR },
					groups = {
						r(184457),	-- Leystone Deposit [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 184486, {	-- Leystone Seam [Rank 3]
			provider = { "o", 253280 },	-- Leystone Seam
			maps = {
				AZSUNA,
				SURAMAR,
				STORMHEIM,
				VALSHARAH,
				HIGHMOUNTAIN,
				BROKEN_SHORE,
			},
			groups = {
				q(38784, {	-- Leystone Seam Sample
					provider = { "i", 124490 },	-- Leystone Seam Sample
					groups = {
						r(184484),	-- Leystone Seam [Rank 1]
					},
				}),
				q(38790, {	-- Rethu's Pick
					sourceQuests = {
						38784,	-- Leystone Seam Sample
						38787,	-- The Legend of Rethu Ironhorn
					},
					provider = { "i", 124493 },	-- Battered Mining Pick
					groups = {
						r(184485),	-- Leystone Seam [Rank 2]
					},
				}),
				q(38793, {	-- Rethu's Experience
					sourceQuests = { 38790 },	-- Rethu's Pick
					provider = { "n", 93735 },	-- Rethu Ironhorn
					coord = { 37.8, 48.6, SURAMAR },
					groups = {
						r(184486),	-- Leystone Seam [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 184502, {	-- Living Felslate [Rank 3]
			crs = { 93619 },	-- Infernal Brutalizer
			maps = {
				AZSUNA,
				SURAMAR,
				STORMHEIM,
				VALSHARAH,
				HIGHMOUNTAIN,
				BROKEN_SHORE,
			},
			groups = {
				q(38797, {	-- Living Felslate Sample
					provider = { "i", 124498 },	-- Living Felslate Sample
					groups = {
						r(184500),	-- Living Felslate [Rank 1]
					},
				}),
				q(38802, {	-- Ondri's Still-Beating Heart
					sourceQuests = {
						38799,	-- Darkheart Thicket: Nal'ryssa's Sisters
						38797,	-- Living Felslate Sample
					},
					provider = { "i", 124501 },	-- Ore-Choked Heart
					groups = {
						r(184501),	-- Living Felslate [Rank 2]
					},
				}),
				q(38805, {	-- Ondri
					sourceQuests = { 38802 },	-- Ondri's Still-Beating Heart
					provider = { "n", 93777 },	-- Ondri
					coord = { 28.2, 57.0, SURAMAR },
					groups = {
						r(184502),	-- Living Felslate [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 184490, {	-- Living Leystone [Rank 3]
			description = "Best spot is in Valsharah during the 'Leystone Basilisks' World Quest.",
			crs = {
				104877,	-- Leystone Basilisk (Mining Proc)
				103514,	-- Leystone Basilisk (WQ Valsharah)
			},
			maps = {
				AZSUNA,
				SURAMAR,
				STORMHEIM,
				VALSHARAH,
				HIGHMOUNTAIN,
				BROKEN_SHORE,
			},
			groups = {
				q(38785, {	-- Living Leystone Sample
					provider = { "i", 124491 },	-- Living Leystone Sample
					groups = {
						r(184488),	-- Living Leystone [Rank 1]
					},
				}),
				q(38791, {	-- Rethu's Horn
					sourceQuests = {
						38785,	-- Living Leystone Sample
						38787,	-- The Legend of Rethu Ironhorn
					},
					provider = { "i", 124494 },	-- Chunk of Horn
					groups = {
						r(184489),	-- Living Leystone [Rank 2]
					},
				}),
				q(38794, {	-- Rethu's Sacrifice
					sourceQuests = { 38791 },	-- Rethu's Horn
					provider = { "n", 93735 },	-- Rethu Ironhorn
					groups = {
						r(184490),	-- Living Leystone [Rank 3]
					},
				}),
			},
		}),
		n(QUESTS, {
			q(38901, {	-- The Felsmiths
				description = "You must complete all of the Rank 1 Felslate mining techniques before this quest will become available.\n\nWARNING: Completion of the chain is required for Rank 2 Quest Items to drop.",
				sourceQuests = {
					38795,	-- Felslate Deposit Sample
					38796,	-- Felslate Seam Sample
					38797	-- Living Felslate Sample
				},
				provider = { "n", 93189 },	-- Mama Diggs <Mining Trainer>
				coord = { 46.2, 26.4, LEGION_DALARAN },
			}),
			q(38798, {	-- A Shred of Your Humanity
				sourceQuests = { 38901 },	-- The Felsmiths
				provider = { "n", 92264 },	-- Felsmith Nal'ryssa <Blacksmithing Trainer>
				coord = { 30.0, 53.4, SURAMAR },
			}),
			q(38799, {	-- Darkheart Thicket: Nal'ryssa's Sisters
				sourceQuests = { 38798 },	-- A Shred of Your Humanity
				provider = { "n", 92264 },	-- Felsmith Nal'ryssa <Blacksmithing Trainer>
				coord = { 30.0, 53.4, SURAMAR },
				maps = { 733 },	-- Darkheart Thicket
				groups = {
					i(126947),	-- Nal'ryssa's Spare Mining Supplies
					i(126940),	-- Lyrelle's Signet Ring (QI!)
				},
			}),
			q(38888, {	-- The Highmountain Tauren
				description = "You must complete all of the Rank 1 Leystone mining techniques before this quest will become available.\n\nWARNING: Completion of the chain is required for Rank 2 Quest Items to drop.",
				sourceQuests = {
					38777,	-- Leystone Deposit Sample
					38784,	-- Leystone Seam Sample
					38785	-- Living Leystone Sample
				},
				provider = { "n", 93189 },	-- Mama Diggs <Mining Trainer>
				coord = { 46.2, 26.4, LEGION_DALARAN },
			}),
			q(38786, {	-- Where Respect is Due
				sourceQuests = { 38888 },	-- The Highmountain Tauren
				provider = { "n", 93691 },	-- Ronos Ironhorn <Mining Trainer>
				coord = { 55.0, 84.0, HIGHMOUNTAIN },
				groups = {
					i(128769),	-- Glass-Extracted Leystone (QI!)
					i(128767),	-- Ronos' Pick (QI!)
				},
			}),
			q(38787, {	-- The Legend of Rethu Ironhorn
				sourceQuests = { 38786 },	-- Where Respect is Due
				provider = { "n", 93691 },	-- Ronos Ironhorn <Mining Trainer>
				coord = { 55.0, 84.0, HIGHMOUNTAIN },
			}),
		}),
	}),
	expansion(EXPANSION.BFA, {
		n(ACHIEVEMENTS, {
			ach(18840, {	-- Fourth War Mining Techniques
				timeline = { ADDED_10_1_7 },
				groups = {
					crit(61525, {	-- Monelite Deposit
						sourceQuests = {
							48761,	-- Spiderphobia
							51964,	-- Insufferable Bloodsuckers
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61526, {	-- Storm Silver Deposit
						sourceQuests = {
							48768,	-- Brined Justice [A]
							52015,	-- Brined Justice [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61527, {	-- Platinum Deposit
						sourceQuests = {
							52050,	-- A More Challenging Career
							52055,	-- An Ore for an Eye
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61528, {	-- Monelite Seam
						sourceQuests = {
							48767,	-- Seams Familiar
							51971,	-- An Exquisite Brooch
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61529, {	-- Storm Silver Seam
						sourceQuests = {
							51889,	-- The Wrath of Grapes [A]
							52043,	-- The Wrath of Grapes [H]
						},
					}),
					crit(61530, {	-- Osmenite Deposit
						sourceQuests = {
							56103,	-- Ounces of Osmenite [A]
							56431,	-- Ounces of Osmenite [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61531, {	-- Osmenite Seam
						sourceQuests = {
							56126,	-- Seams to be a Problem [A]
							56432,	-- Seams to be a Problem [H]
						},
						sourceQuestNumRequired = 1,
					}),
				},
			}),
		}),
		header(HEADERS.Spell, 253335, {	-- Monelite Deposit [Rank 3]
			providers = {
				{ "o", 276616 },	-- Monelite Deposit
				{ "o", 276621 },	-- Rich Monelite Deposit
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
				q(48752, {	-- A Need For Coal
					description = "Requires 50 Kul'Tiran Mining.",
					provider = { "n", 136091 },	-- Myra Cabot
					coord = { 75.01, 7.61, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(253334),	-- Monelite Deposit [Rank 2]
						o(291242, {	-- Barrel of Coal
							coords = {
								{ 78.2, 49.0, TIRAGARDE_SOUND },
								{ 79.0, 48.2, TIRAGARDE_SOUND },
								{ 79.2, 47.3, TIRAGARDE_SOUND },
								{ 79.4, 49.7, TIRAGARDE_SOUND },
								{ 79.7, 47.4, TIRAGARDE_SOUND },
								{ 79.7, 50.5, TIRAGARDE_SOUND },
								{ 79.8, 46.0, TIRAGARDE_SOUND },
								{ 79.8, 47.5, TIRAGARDE_SOUND },
								{ 80.0, 49.6, TIRAGARDE_SOUND },
								{ 80.1, 48.8, TIRAGARDE_SOUND },
								{ 80.5, 49.6, TIRAGARDE_SOUND },
								{ 80.6, 46.7, TIRAGARDE_SOUND },
								{ 80.8, 49.0, TIRAGARDE_SOUND },
							},
							groups = { i(160902) },	-- Ashvane Coal (QI!)
						}),
					},
				}),
				q(51962, {	-- Lumbering Away
					description = "Requires 50 Zandalari Mining",
					provider = { "n", 122694 },	-- Secott the Goldsmith
					coord = { 44.0, 39.0, DAZARALOR },
					requireSkill = MINING,
					races = HORDE_ONLY,
					groups = {
						r(253334),	-- Monelite Deposit [Rank 2]
						i(160941),	-- Dry Firewood (QI!)
					},
				}),
				q(48761, {	-- Spiderphobia
					description = "Requires 130 Kul'Tiran Mining.",
					sourceQuests = { 48752 },	-- A Need For Coal
					provider = { "n", 136091 },	-- Myra Cabot
					coord = { 75.01, 7.61, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(253335),	-- Monelite Deposit [Rank 3]
					},
				}),
				q(51964, {	-- Insufferable Bloodsuckers
					description = "Requires 130 Zandalari Mining",
					sourceQuests = { 51962 },	-- Lumbering Away
					provider = { "n", 122694 },	-- Secott the Goldsmith
					coord = { 44.0, 39.0, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(253335),	-- Monelite Deposit [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 253344, {	-- Monelite Seam [Rank 3]
			provider = { "o", 276619 },	-- Monelite Seam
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
				q(48764, {	-- Don't Pick a Fight
					description = "Requires 50 Kul'Tiran Mining.",
					provider = { "n", 136091 },	-- Myra Cabot
					coord = { 75.01, 7.61, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(253343),	-- Monelite Seam [Rank 2]
						i(160904),	-- Myra's Favorite Pick (QI!)
					},
				}),
				q(51965, {	-- Lending a Hand
					description = "Requires 50 Zandalari Mining",
					provider = { "n", 122694 },	-- Secott the Goldsmith
					coord = { 44.0, 39.0, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(253343),	-- Monelite Seam [Rank 2]
						i(160943),	-- Secott's Old Hand (QI!)
					},
				}),
				q(48767, {	-- Seams Familiar
					description = "This can drop from |cFFFFD700Monelite Seam|r at any mining level. You can only turn it in at Level 150 Kul Tiran Mining.",
					sourceQuests = { 48764 },	-- Don't Pick a Fight
					provider = { "i", 160905 },	-- Lost Anchor Necklace
					races = ALLIANCE_ONLY,
					groups = {
						r(253344),	-- Monelite Seam [Rank 3]
					},
				}),
				q(51971, {	-- An Exquisite Brooch
					description = "This can drop from |cFFFFD700Monelite Seam|r at any mining level. You can only turn it in at Level 150 Zandalari Mining.",
					sourceQuests = { 51965 },	-- Lending a Hand
					provider = { "i", 160944 },	-- An Exquisite Brooch
					coord = { 44.0, 39.0, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(253344),	-- Monelite Seam [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 296147, {	-- Osmenite Deposit [Rank 3]
			providers = {
				{ "o", 325875 },	-- Osmenite Deposit
				{ "o", 325873 },	-- Rich Osmenite Deposit
			},
			timeline = { ADDED_8_2_0 },
			maps = { NAZJATAR },
			groups = {
				q(56103, {	-- Ounces of Osmenite [A]
					provider = { "i", 168939 },	-- Osmenite Shards [A]
					races = ALLIANCE_ONLY,
					groups = {
						r(296147),	-- Osmenite Deposit [Rank 3]
					},
				}),
				q(56431, {	-- Ounces of Osmenite [H]
					provider = { "i", 169597 },	-- Osmenite Shards [H]
					races = HORDE_ONLY,
					groups = {
						r(296147),	-- Osmenite Deposit [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 296143, {	-- Osmenite Seam [Rank 3]
			provider = { "o", 325874 },	-- Osmenite Seam
			timeline = { ADDED_8_2_0 },
			maps = { NAZJATAR },
			groups = {
				q(56126, {	-- Seams to be a Problem [A]
					provider = { "i", 168954 },	-- Osmenite Dust [A]
					races = ALLIANCE_ONLY,
					groups = {
						r(296143),	-- Osmenite Seam [Rank 3]
					},
				}),
				q(56432, {	-- Seams to be a Problem [H]
					provider = { "i", 169598 },	-- Osmenite Dust [H]
					races = HORDE_ONLY,
					groups = {
						r(296143),	-- Osmenite Seam [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 253341, {	-- Platinum Deposit [Rank 3]
			providers = {
				{ "o", 276618 },	-- Platinum Deposit
				{ "o", 276623 },	-- Rich Platinum Deposit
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
				q(52044, {	-- An Exceptional Platinum Shard [A]
					description = "This can drop from |cFFFFD700Platinum Deposits|r and |cFFFFD700Rich Platinum Deposits|r at any mining level. You can only turn it in at Level 150 Kul Tiran Mining.",
					provider = { "i", 161078 },	-- Exceptional Platinum Shard [A]
					races = ALLIANCE_ONLY,
					groups = {
						r(253340),	-- Platinum Deposit [Rank 2]
					},
				}),
				q(52046, {	-- An Exceptional Platinum Shard [H]
					description = "This can drop from |cFFFFD700Platinum Deposits|r and |cFFFFD700Rich Platinum Deposits|r at any mining level. You can only turn it in at Level 150 Zandalari Mining.",
					provider = { "i", 161079 },	-- Exceptional Platinum Shard [H]
					races = HORDE_ONLY,
					groups = {
						r(253340),	-- Platinum Deposit [Rank 2]
					},
				}),
				q(52049, {	-- X Marks the Plat!
					description = "This can drop from |cFFFFD700Platinum Deposits|r and |cFFFFD700Rich Platinum Deposits|r at any mining level. You can only turn it in at Level 150 Kul Tiran Mining.",
					sourceQuests = { 52044 },	-- An Exceptional Platinum Shard [A]
					provider = { "i", 161085 },	-- Tattered Map
					races = ALLIANCE_ONLY,
					groups = {
						i(161085),	-- Tattered Map (QI!)
					},
				}),
				q(52053, {	-- The Platinum Map
					description = "This can drop from |cFFFFD700Platinum Deposits|r and |cFFFFD700Rich Platinum Deposits|r at any mining level. You can only turn it in at Level 150 Zandalari Mining.",
					sourceQuests = { 52046 },	-- An Exceptional Platinum Shard [H]
					provider = { "i", 161088 },	-- Platinum Map
					races = HORDE_ONLY,
				}),
				q(52050, {	-- A More Challenging Career
					sourceQuests = { 52049 },	-- X Marks the Plat!
					provider = { "n", 139746 },	-- First Mate Cinderfuse
					coord = { 19.76, 44.54, DRUSTVAR },
					races = ALLIANCE_ONLY,
					groups = {
						r(253341),	-- Platinum Deposit [Rank 3]
						i(161082),	-- Platinum Nugget (QI!)
					},
				}),
				q(52055, {	-- An Ore for an Eye
					sourceQuests = { 52053 },	-- The Platinum Map
					provider = { "n", 139792 },	-- Ta'mil Nadu
					coord = { 27.6, 69.8, VOLDUN },
					races = HORDE_ONLY,
					groups = {
						r(253341),	-- Platinum Deposit [Rank 3]
						i(161082),	-- Platinum Nugget (QI!)
					},
				}),
			},
		}),
		header(HEADERS.Spell, 253338, {	-- Storm Silver Deposit [Rank 3]
			providers = {
				{ "o", 276617 },	-- Storm Silver Deposit
				{ "o", 276622 },	-- Rich Storm Silver Deposit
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
				q(51568, {	-- Ritualistic Preparations [A]
					description = "Requires 50 Kul'Tiran Mining\n73.4, 8.4 in Boralus is location of the Forge\n41.8, 30.0 in Tiragarde Sound is the location to get the Blessing",
					provider = { "n", 136091 },	-- Myra Cabot
					coords = {
						{ 75.0, 7.6, BORALUS },	-- Trainer Location
						{ 73.4, 8.4, BORALUS },	-- Forge
						{ 41.8, 30.0, BORALUS },	-- Ingot Blessing
					},
					races = ALLIANCE_ONLY,
					groups = {
						r(253337),	-- Storm Silver Deposit [Rank 2]
						i(160974),	-- Sanctified Storm Silver Ingots (QI!)
						i(161133),	-- Unsanctified Storm Silver Ingots (QI!)
						i(160440),	-- Unsanctified Storm Silver Ore (QI!)
					},
				}),
				q(52014, {	-- Ritualistic Preparations [H]
					description = "Requires 50 Zandalari Mining\n44.0, 38.3 in Daza'alor is location of the Forge\n52.8, 95.6 in Daza'alor harbor is the location to get the Blessing",
					provider = { "n", 122694 },	-- Secott the Goldsmith
					coords = {
						{ 44.0, 39.0, DAZARALOR },	-- Trainer Location
						{ 44.0, 38.3, DAZARALOR },	-- Forge
						{ 52.8, 95.6, DAZARALOR },	-- Ingot Blessing
					},
					races = HORDE_ONLY,
					groups = {
						r(253337),	-- Storm Silver Deposit [Rank 2]
						i(160974),	-- Sanctified Storm Silver Ingots (QI!)
						i(161133),	-- Unsanctified Storm Silver Ingots (QI!)
						i(160440),	-- Unsanctified Storm Silver Ore (QI!)
					},
				}),
				q(48768, {	-- Brined Justice [A]
					description = "Requires 135 Kul'Tiran Mining.",
					sourceQuests = { 51568 },	-- Ritualistic Preparations [A]
					provider = { "n", 136091 },	-- Myra Cabot
					coord = { 75.01, 7.61, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						r(253338),	-- Storm Silver Deposit [Rank 3]
						i(160453),	-- Stolen Storm Silver Bar (QI!)
					},
				}),

				q(52015, {	-- Brined Justice [H]
					description = "Requires 135 Zandalari Mining",
					sourceQuests = { 52014 },	-- Ritualistic Preparations [H]
					provider = { "n", 122694 },	-- Secott the Goldsmith
					coord = { 44.0, 39.0, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(253338),	-- Storm Silver Deposit [Rank 3]
						i(160453),	-- Stolen Storm Silver Bar (QI!)
					},
				}),
			},
		}),
		header(HEADERS.Spell, 253347, {	-- Storm Silver Seam [Rank 3]
			provider = { "o", 276620 },	-- Storm Silver Seam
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
				q(48770, {	-- Three Sheets to the Wind [A]
					description = "Requires 125 Kul'Tiran Mining\n75.25, 14.33 in Boralus is Harold Atkey Location\n75.51, 23.21 in Boralus is Franklin the Drunk Location\nWhen you visit Harold you want to buy \"Brennadam Apple Brand\".",
					provider = { "n", 136091 },	-- Myra Cabot
					coords = {
						{ 75.0, 7.61, BORALUS },	-- Trainer Location
						{ 75.2, 14.3, BORALUS },	-- Harold Atkey
						{ 75.5, 23.2, BORALUS },	-- Franklin The Drunk
					},
					races = ALLIANCE_ONLY,
					groups = {
						r(253346),	-- Storm Silver Seam [Rank 2]
					},
				}),
				q(52016, {	-- Three Sheets to the Wind [H]
					description = "Requires 125 Zandalari Mining",
					provider = { "n", 122694 },	-- Secott the Goldsmith
					coord = { 44.0, 39.0, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(253346),	-- Storm Silver Seam [Rank 2]
					},
				}),
				q(51380, {	-- Back to Franklin
					description = "Requires 150 Kul'Tiran Mining.",
					sourceQuests = { 48770 },	-- Three Sheets to the Wind [A]
					provider = { "n", 136091 },	-- Myra Cabot
					coord = { 75.01, 7.61, BORALUS },
					races = ALLIANCE_ONLY,
				}),
				q(52017, {	-- Back to Biru
					description = "Requires 150 Zandalari Mining",
					sourceQuests = { 52016 },	-- Three Sheets to the Wind [H]
					provider = { "n", 122694 },	-- Secott the Goldsmith
					coord = { 44.0, 39.0, DAZARALOR },
					races = HORDE_ONLY,
				}),
				q(51889, {	-- The Wrath of Grapes [A]
					description = "Requires 150 Kul'Tiran Mining.",
					sourceQuests = { 51380 },	-- Back to Franklin
					provider = { "n", 139375 },	-- Franklin The Drunk
					coords = {
						{ 75.6, 23.5, BORALUS },	-- Franklin the Drunk
						{ 69.3, 13.0, BORALUS },	-- Hilock of Eggs
						{ 74.0, 12.7, BORALUS },	-- Jar of Pickle Juice [Inside Inn]
						{ 70.4, 9.67, BORALUS },	-- Mountain of Bacon
						{ 72.5, 11.6, BORALUS },	-- Pile of Sausages
					},
					races = ALLIANCE_ONLY,
					groups = {
						r(253347),	-- Storm Silver Seam [Rank 3]
						i(160998),	-- Hillock of Eggs (QI!)
						i(160995),	-- Jar of Pickle Juice (QI!)
						i(160996),	-- Mountain of Bacon (QI!)
						i(160997),	-- Pile of Sausages (QI!)
					},
				}),
				q(52043, {	-- The Wrath of Grapes [H]
					description = "Requires 150 Zandalari Mining",
					sourceQuests = { 52017 },	-- Back to Biru
					provider = { "n", 139634 },	-- Biru The Drunk
					coord = { 52.7, 84.3, DAZARALOR },
					races = HORDE_ONLY,
					groups = {
						r(253347),	-- Storm Silver Seam [Rank 3]
						i(160998),	-- Hillock of Eggs (QI!)
						i(160995),	-- Jar of Pickle Juice (QI!)
						i(160996),	-- Mountain of Bacon (QI!)
						i(160997),	-- Pile of Sausages (QI!)
					},
				}),
			},
		}),
	}),
	expansion(EXPANSION.DF, {
		n(ACHIEVEMENTS, {
			timeline = { ADDED_10_1_7 },
			groups = {
				ach(18820, {	-- Geologist's Ledger: Dragon Isles
					-- Meta Achievement
					sym = {{"meta_achievement",
						18819,	-- Geologist's Ledger - Draconium
						18818,	-- Geologist's Ledger - Serevite
						18821,	-- Geologist's Ledger - Overloaded Elements
					}},
					groups = {
						crit(61388, {	-- Iridescent Ore Recovered
							provider = { "i", 201301 },	-- Iridescent Ore
						}),
						crit(61389, {	-- Elementally Charged Stone Recovered
							provider = { "i", 202011 },	-- Elementally Charged Stone
						}),
					},
				}),
				ach(18819, {	-- Geologist's Ledger - Draconium
					crit(61370, {	-- Draconium Deposit
						providers = {
							{ "o", 379252 },	-- Draconium Deposit
							{ "o", 379248 },	-- Draconium Deposit
						},
						_quests = { 71951 },	-- Draconium Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61371, {	-- Rich Draconium Deposit
						providers = {
							{ "o", 379263 },	-- Rich Draconium Deposit
							{ "o", 379267 },	-- Rich Draconium Deposit
						},
						_quests = { 71952 },	-- Rich Draconium Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61372, {	-- Molten Draconium Deposit
						provider = { "o", 375235 },	-- Molten Draconium Deposit
						_quests = { 71954 },	-- Molten Draconium Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61373, {	-- Hardened Draconium Deposit
						provider = { "o", 375234 },	-- Hardened Draconium Deposit
						_quests = { 71956 },	-- Hardened Draconium Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61374, {	-- Titan-Touched Draconium Deposit
						provider = { "o", 375238 },	-- Titan-Touched Draconium Deposit
						_quests = { 71958 },	-- Titan-Touched Draconium Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61375, {	-- Primal Draconium Deposit
						provider = { "o", 375239 },	-- Primal Draconium Deposit
						_quests = { 71960 },	-- Primal Draconium Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61376, {	-- Infurious Draconium Deposit
						provider = { "o", 375240 },	-- Infurious Draconium Deposit
						_quests = { 71962 },	-- Infurious Draconium Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61377, {	-- Draconium Seam
						provider = { "o", 379272 },	-- Draconium Seam
						_quests = { 72347 },	-- Draconium Seam
						maps = {
							THE_FORBIDDEN_REACH,
							ZARALEK_CAVERN,
						},
					}),
					crit(61378, {	-- Metamorphic Draconium
						provider = { "o", 390138 },	-- Metamorphic Draconium
						_quests = { 75140 },	-- Metamorphic Draconium
						-- worth coords since it cannot actually be found throughout the entire zone it seems
						coords = {
							{ 29.7, 41.4, ZARALEK_CAVERN },
							{ 29.9, 42.2, ZARALEK_CAVERN },
							{ 30.6, 50.4, ZARALEK_CAVERN },
							{ 30.8, 41.3, ZARALEK_CAVERN },
							{ 31.2, 44.5, ZARALEK_CAVERN },
							{ 31.9, 42.3, ZARALEK_CAVERN },
							{ 32.5, 43.1, ZARALEK_CAVERN },
							{ 32.7, 44.0, ZARALEK_CAVERN },
							{ 33.1, 45.1, ZARALEK_CAVERN },
							{ 33.6, 41.8, ZARALEK_CAVERN },
							{ 33.7, 44.4, ZARALEK_CAVERN },
							{ 34.3, 54.0, ZARALEK_CAVERN },
							{ 34.7, 49.0, ZARALEK_CAVERN },
							{ 35.3, 43.4, ZARALEK_CAVERN },
							{ 35.3, 51.8, ZARALEK_CAVERN },
							{ 36.0, 42.2, ZARALEK_CAVERN },
							{ 49.5, 40.4, ZARALEK_CAVERN },
						},
					}),
				}),
				ach(18818, {	-- Geologist's Ledger - Serevite
					crit(61362, {	-- Rich Serevite Deposit
						providers = {
							{ "o", 381104 },	-- Rich Serevite Deposit
							{ "o", 381105 },	-- Rich Serevite Deposit
						},
						_quests = { 71950 },	-- Rich Serevite Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61363, {	-- Molten Serevite Deposit
						provider = { "o", 381516 },	-- Molten Serevite Deposit
						_quests = { 71953 },	-- Molten Serevite Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61364, {	-- Hardened Serevite Deposit
						provider = { "o", 381515 },	-- Hardened Serevite Deposit
						_quests = { 71955 },	-- Hardened Serevite Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61365, {	-- Titan-Touched Serevite Deposit
						provider = { "o", 381517 },	-- Titan-Touched Serevite Deposit
						_quests = { 71957 },	-- Titan-Touched Serevite Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61366, {	-- Primal Serevite Deposit
						provider = { "o", 381518 },	-- Primal Serevite Deposit
						_quests = { 71959 },	-- Primal Serevite Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61367, {	-- Infurious Serevite Deposit
						provider = { "o", 381519 },	-- Infurious Serevite Deposit
						_quests = { 71961 },	-- Infurious Serevite Deposit
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61368, {	-- Serevite Seam
						provider = { "o", 381106 },	-- Serevite Seam
						_quests = { 72346 },	-- Serevite Seam
						maps = {
							THE_FORBIDDEN_REACH,
							ZARALEK_CAVERN,
						},
					}),
					crit(61369, {	-- Metamorphic Serevite
						provider = { "o", 390137 },	-- Metamorphic Serevite
						_quests = { 75139 },	-- Metamorphic Serevite
						maps = { ZARALEK_CAVERN },
					}),
				}),
				ach(18821, {	-- Geologist's Ledger - Overloaded Elements
					crit(61382, {	-- Overload Molten Node
						providers = {
							{ "o", 375235 },	-- Molten Draconium Deposit
							{ "o", 381516 },	-- Molten Serevite Deposit
						},
						_quests = { 71963 },	-- Overload Molten Node
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61383, {	-- Overload Hardened Node
						providers = {
							{ "o", 375234 },	-- Hardened Draconium Deposit
							{ "o", 381515 },	-- Hardened Serevite Deposit
						},
						_quests = { 71964 },	-- Overload Hardened Node
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61384, {	-- Overload Titan-Touched Node
						providers = {
							{ "o", 375238 },	-- Titan-Touched Draconium Deposit
							{ "o", 381517 },	-- Titan-Touched Serevite Deposit
						},
						_quests = { 71965 },	-- Overload Titan-Touched Node
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61385, {	-- Overload Primal Node
						providers = {
							{ "o", 375239 },	-- Primal Draconium Deposit
							{ "o", 381518 },	-- Primal Serevite Deposit
						},
						_quests = { 71966 },	-- Overload Primal Node
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61386, {	-- Overload Infurious Node
						providers = {
							{ "o", 375240 },	-- Infurious Draconium Deposit
							{ "o", 381519 },	-- Infurious Serevite Deposit
						},
						_quests = { 71967 },	-- Overload Infurious Node
						maps = {
							OHNAHRAN_PLAINS,
							THALDRASZUS,
							THE_AZURE_SPAN,
							THE_WAKING_SHORES,
							ZARALEK_CAVERN,
						},
					}),
					crit(61387, {	-- Overload Metamorphic Node
						providers = {
							{ "o", 390138 },	-- Metamorphic Draconium
							{ "o", 390137 },	-- Metamorphic Serevite
						},
						_quests = { 75137 },	-- Overload Metamorphic Node
						maps = { ZARALEK_CAVERN },
					}),
				}),
			},
		}),
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.DF.MINING, 1 }}
		},{
			pn(57291),	-- Draconium
			pn(57343),	-- Hardened
			pn(57261),	-- Industrialization
			pn(57345),	-- Mastering the Elements
			pn(57293),	-- Metallurgy
			pn(57263),	-- Mining Process
			pn(57344),	-- Molten
			pn(57341),	-- Primal
			pn(57292),	-- Serevite
			pn(57260),	-- Sorting
			pn(57262),	-- Surveying
			pn(57342),	-- Titan-Touched
		})),
		n(QUESTS, {
			q(70028, {	-- Artisan's Supply: Salt Deposits
				provider = { "n", 187261 },	-- Grun Ashbeard
				coord = { 76.3, 34.6, THE_WAKING_SHORES },
				cost = {{ "i", 197754, 5 }},	-- 5x Salt Deposit
				_drop = { "g" },
			}),
			q(70258, {	-- Hidden Profession Master Mining
				name = "Hidden Profession Master: Mining",
				provider = { "n", 194843 },	-- Bridgette Holdug
				coord = { 61.4, 76.9, THALDRASZUS },
			}),
			q(70192, {	-- Specialized Secrets: Mining
				sourceQuests = { 69979 },	-- A Worthy Hunt
				provider = { "n", 193110 },	-- Khadin
				coord = { 51.8, 33.0, OHNAHRAN_PLAINS },
				cost = {{ "i", 191784, 1 }},	-- Dragon Shard of Knowledge
				isRepeatable = true,
				groups = {
					i(190456),	-- Artisan's Mettle
				},
			}),
		}),
		n(QUESTS, sharedData({
			sharedDescription = "Requires 25 Skill.",
			provider = { "n", 185553 },	-- Sekita the Burrower
			coord = { 39.0, 51.2, VALDRAKKEN },
			maxReputation = { FACTION_ARTISANS_CONSORTIUM_DRAGON_ISLES_BRANCH, 5 },
			isWeekly = true,
			groups = {
				i(199122),	-- Mining Field Notes
			},
		},{
			q(72156),	-- A Fiery Flight
			q(70617),	-- All Mine, Mine, Mine
			q(70618),	-- The Call of the Forge
			q(72157),	-- The Weight of Earth
		})),
		filter(RECIPES, {
			description = "These are learned by specialization.",
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.DF.MINING, 1 }} }, {
				r(388213, {timeline = {ADDED_10_0_5}}),	-- Overload Elemental Deposit
				r(383793),	-- Refine Draconium++
				r(383795),	-- Refine Draconium+++
				r(383796),	-- Refine Khaz'gorite++
				r(383797),	-- Refine Khaz'gorite+++
				r(383649),	-- Refine Serevite++
				r(383792),	-- Refine Serevite+++
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.DF.MINING),
			},
		},{
			i(199122),	-- Mining Field Notes
			q(74106, {	-- DF Inscription Order: Mining
				name = "DF Inscription Order: Mining",
				description = "Requires a crafting order from Inscription.",
				provider = { "i", 194708 },	-- Draconic Treatise on Mining
			}),
			q(72160, {	-- DF Weekly Mining Knowledgepoint #1
				name = "DF Weekly Mining Knowledgepoint #1",
				provider = { "i", 201300 },	-- Iridescent Ore Fragments
			}),
			q(72161, {	-- DF Weekly Mining Knowledgepoint #2
				name = "DF Weekly Mining Knowledgepoint #2",
				provider = { "i", 201300 },	-- Iridescent Ore Fragments
			}),
			q(72162, {	-- DF Weekly Mining Knowledgepoint #3
				name = "DF Weekly Mining Knowledgepoint #3",
				provider = { "i", 201300 },	-- Iridescent Ore Fragments
			}),
			q(72163, {	-- DF Weekly Mining Knowledgepoint #4
				name = "DF Weekly Mining Knowledgepoint #4",
				provider = { "i", 201300 },	-- Iridescent Ore Fragments
			}),
			q(72164, {	-- DF Weekly Mining Knowledgepoint #5
				name = "DF Weekly Mining Knowledgepoint #5",
				provider = { "i", 201300 },	-- Iridescent Ore Fragments
			}),
			q(72165, {	-- DF Weekly Mining Knowledgepoint #6
				name = "DF Weekly Mining Knowledgepoint #6",
				provider = { "i", 201301 },	-- Iridescent Ore
			}),
		})),
	}),
	expansion(EXPANSION.TWW, {
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.TWW.MINING, 1 }}
		},{
			pn(100083),	-- Aqirite
			pn(100084),	-- Bismuth
			pn(100161),	-- Crystallized
			pn(100082),	-- Ironclaw
			pn(100162),	-- Mastering the Mysterious
			pn(100111),	-- Mining Fundamentals
			pn(100159),	-- Outlawed Techniques
			pn(100085),	-- Plethora of Ore
			pn(100110),	-- Rich Deposits
			pn(100109),	-- Seams
			pn(100158),	-- Webbed
			pn(100160),	-- Weeping
		})),
		n(QUESTS, sharedData({
			sharedDescription = "Requires 25 Skill.",
			provider = { "n", 219097 },	-- Tarib <Mining Trainer>
			coord = { 52.6, 52.6, DORNOGAL },
			isWeekly = true,
			groups = {
				i(224818),	-- Algari Mining Notes
			},
		},{
			q(83103),	-- Acquiring Aqirite
			q(83102),	-- Bismuth is Business
			q(83104),	-- Identifying Ironclaw
			q(83106),	-- Null Pebble Excavation
			q(83105),	-- Rush-order Requisition
		})),
		filter(RECIPES, {
			description = "These are learned by specialization.",
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.TWW.MINING, 1 }} }, {
				r(442330),	-- Refine Aqirite++
				r(442331),	-- Refine Aqirite+++
				r(442328),	-- Refine Bismuth++
				r(442329),	-- Refine Bismuth+++
				r(442332),	-- Refine Ironclaw Ore++
				r(442333),	-- Refine Ironclaw Ore+++
			}),
		}),
		n(QUESTS, sharedData({
			isWeekly = true,
			maxReputation = { FACTION_ARTISANS_CONSORTIUM_DRAGON_ISLES_BRANCH, 5 },
			groups = {
				i(224818),	-- Algari Mining Notes
			},
		},{
			q(83103, {	-- Acquiring Aqirite
				provider = { "n", 219097 },	-- Tarib <Mining Trainer>
				coord = { 52.6, 52.6, DORNOGAL },
			}),
		})),
		n(QUESTS, {
			q(91420, {	-- Swap Meet
				description = "Obtained the first time you harvest Desolate Deposit.",
				providers = {
					{ "i", 246504 },	-- Inscrutable Ore (QS!)
					{ "o", 523491 },	-- Desolate Deposit
					{ "o", 523512 },	-- Rich Desolate Deposit
				},
				timeline = { ADDED_11_2_0 },
			}),
		}),
		n(TREASURES, {
			o(455957, {	-- Arathi Precision Drill
				coord = { 46.1, 64.4, HALLOWFALL },
				questID = 83910,
				groups = {
					i(226336),	-- Arathi Precision Drill
				},
			}),
			o(455956, {	-- Devout Archaeologist's Excavator
				coord = { 43.1, 56.8, HALLOWFALL },
				questID = 83911,
				groups = {
					i(226337),	-- Devout Archaeologist's Excavator
				},
			}),
			o(455960, {	-- Dornogal Chisel
				coord = { 36.6, 79.3, DORNOGAL },
				questID = 83907,
				groups = {
					i(226333),	-- Dornogal Chisel
				},
			}),
			o(455959, {	-- Earthen Excavator's Shovel
				coord = { 49.4, 27.5, THE_RINGING_DEEPS },
				questID = 83908,
				groups = {
					i(226334),	-- Earthen Excavator's Shovel
				},
			}),
			o(455961, {	-- Earthen Miner's Gavel
				coord = { 58.2, 62.0, ISLE_OF_DORN },
				questID = 83906,
				groups = {
					i(226332),	-- Earthen Miner's Gavel
				},
			}),
			o(455955, {	-- Heavy Spider Crusher
				coord = { 46.8, 21.7, NERUBAR },
				questID = 83912,
				groups = {
					i(226338),	-- Heavy Spider Crusher
				},
			}),
			o(455954, {	-- Nerubian Mining Supplies
				coord = { 48.0, 40.6, NERUBAR_LOWER },
				questID = 83913,
				groups = {
					i(226339),	-- Nerubian Mining Supplies
				},
			}),
			o(455958, {	-- Regenerating Ore
				coord = { 66.2, 66.2, THE_RINGING_DEEPS },
				questID = 83909,
				groups = {
					i(226335),	-- Regenerating Ore
				},
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.TWW.MINING),
			},
		},{
			q(83733, {	-- TWW Inscription Order: Mining
				name = "TWW Inscription Order: Mining",
				description = "Requires a crafting order from Inscription.",
				provider = { "i", 222553 },	-- Algari Treatise on Mining
			}),
			q(83054, {	-- TWW Weekly Mining Knowledgepoint #1
				name = "TWW Weekly Mining Knowledgepoint #1",
				provider = { "i", 224583 },	-- Slab of Slate
			}),
			q(83053, {	-- TWW Weekly Mining Knowledgepoint #2
				name = "TWW Weekly Mining Knowledgepoint #2",
				provider = { "i", 224583 },	-- Slab of Slate
			}),
			q(83052, {	-- TWW Weekly Mining Knowledgepoint #3
				name = "TWW Weekly Mining Knowledgepoint #3",
				provider = { "i", 224583 },	-- Slab of Slate
			}),
			q(83051, {	-- TWW Weekly Mining Knowledgepoint #4
				name = "TWW Weekly Mining Knowledgepoint #4",
				provider = { "i", 224583 },	-- Slab of Slate
			}),
			q(83050, {	-- TWW Weekly Mining Knowledgepoint #5
				name = "TWW Weekly Mining Knowledgepoint #5",
				provider = { "i", 224583 },	-- Slab of Slate
			}),
			q(83049, {	-- TWW Weekly Mining Knowledgepoint #6
				name = "TWW Weekly Mining Knowledgepoint #6",
				provider = { "i", 224584 },	-- Erosion-Polished Slate
			}),
		})),
	}),
	expansion(EXPANSION.MID, {
		n(ACHIEVEMENTS, {
			ach(42791, {	-- Mining at Midnight
				i(264172),	-- Midnight Miner's Shop Sign (DECOR!)
			}),
			ach(62248),	-- Mining-on-Demand
			ach(62251, {	-- Dedicated to the Craft: Mining
				-- Meta Achievement
				sym = {{"meta_achievement",
					42791,	-- Mining at Midnight
					62248,	-- Mining-on-Demand
				}},
				groups = {
					title(750),	-- Thalassian Miner <Name>
				},
			}),
		}),
		n(GATHERING_HEADER, {
			o(523295, {	-- Brilliant Silver
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.ATAL_AMAN,
					MAP.THE_RING_OF_GLORY,
					MAP.SHADOWGUARD_POINT,
					MAP.THE_GULF_OF_MEMORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.THE_DARKWAY,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.THE_GRUDGE_PIT,
					MAP.GNARLDOR_ISLE,
				},
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523298, {	-- Brilliant Silver Seam
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.EVERSONG_WOODS,
				},
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(660374, {	-- Cursed Brilliant Silver
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(656001, {	-- Cursed Refulgent Copper
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237507,	-- Cloudy Quartz
					237366,	-- Dazzling Thorium
					237506	-- Septarian Nodule
				),
			}),
			o(660376, {	-- Cursed Umbral Tin
				maps = { MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237366,	-- Dazzling Thorium
					237496,	-- Igneous Rock Specimen
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523303, {	-- Lightfused Brilliant Silver
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_DARKWAY,
				},
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523284, {	-- Lightfused Refulgent Copper
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_DARKWAY,
					MAP.THE_SHADOW_ENCLAVE,
				},
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523294, {	-- Lightfused Umbral Tin
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_DARKWAY,
					MAP.THE_SHADOW_ENCLAVE,
				},
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523299, {	-- Primal Brilliant Silver
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523285, {	-- Primal Refulgent Copper
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523291, {	-- Primal Umbral Tin
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523281, {	-- Refulgent Copper
				maps = {
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.THE_RING_OF_GLORY,
					MAP.THE_GULF_OF_MEMORY,
					MAP.SHADOWGUARD_POINT,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.THE_DARKWAY,
					MAP.ATAL_AMAN,
					MAP.GNARLDOR_ISLE,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237507,	-- Cloudy Quartz
					237366,	-- Dazzling Thorium
					237506	-- Septarian Nodule
				),
			}),
			o(523283, {	-- Refulgent Copper Seam
				maps = {
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
				},
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237507,	-- Cloudy Quartz
					237366,	-- Dazzling Thorium
					237506	-- Septarian Nodule
				),
			}),
			o(523297, {	-- Rich Brilliant Silver
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_GRUDGE_PIT,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.THE_GULF_OF_MEMORY,
					MAP.ATAL_AMAN,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.SHADOWGUARD_POINT,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.GNARLDOR_ISLE,
				},
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523282, {	-- Rich Refulgent Copper
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.GNARLDOR_ISLE,
					MAP.THE_RING_OF_GLORY,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.THE_GRUDGE_PIT,
					MAP.THE_DARKWAY,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523289, {	-- Rich Umbral Tin
				maps = {
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.HARANDAR,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_DARKWAY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.ATAL_AMAN,
					MAP.SHADOWGUARD_POINT,
					MAP.GNARLDOR_ISLE,
					MAP.THE_GRUDGE_PIT,
					MAP.MIDNIGHT.THE_COILED_ISLE,
				},
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523288, {	-- Umbral Tin
				maps = {
					MAP.MIDNIGHT.THE_COILED_ISLE,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.THE_SHADOW_ENCLAVE,
					MAP.THE_RING_OF_GLORY,
					MAP.SHADOWGUARD_POINT,
					MAP.THE_GULF_OF_MEMORY,
					MAP.THE_DARKWAY,
					MAP.GNARLDOR_ISLE,
					MAP.THE_GRUDGE_PIT,
				},
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523290, {	-- Umbral Tin Seam
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.HARANDAR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
				},
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523301, {	-- Voidbound Brilliant Silver
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.SHADOWGUARD_POINT,
					MAP.SUNKILLER_SANCTUM,
				},
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523287, {	-- Voidbound Refulgent Copper
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.SUNKILLER_SANCTUM,
					MAP.SHADOWGUARD_POINT,
				},
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237507,	-- Cloudy Quartz
					237366,	-- Dazzling Thorium
					237506	-- Septarian Nodule
				),
			}),
			o(523293, {	-- Voidbound Umbral Tin
				maps = {
					MAP.MIDNIGHT.VOIDSTORM,
					MAP.MIDNIGHT.ZULAMAN,
					MAP.SHADOWGUARD_POINT,
					MAP.SUNKILLER_SANCTUM,
					MAP.MIDNIGHT.EVERSONG_WOODS,
				},
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523300, {	-- Wild Brilliant Silver
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
					MAP.ATAL_AMAN,
				},
				sym = gather(
					237364,	-- Brilliant Silver Ore+
					237365,	-- Brilliant Silver Ore++
					237496,	-- Igneous Rock Specimen
					237366,	-- Dazzling Thorium
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
			o(523286, {	-- Wild Refulgent Copper
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.ATAL_AMAN,
					MAP.THE_RING_OF_GLORY,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
				},
				sym = gather(
					237359,	-- Refulgent Copper Ore+
					237361,	-- Refulgent Copper Ore++
					237496,	-- Igneous Rock Specimen
					237507,	-- Cloudy Quartz
					237366,	-- Dazzling Thorium
					237506	-- Septarian Nodule
				),
			}),
			o(523292, {	-- Wild Umbral Tin
				maps = {
					MAP.MIDNIGHT.ZULAMAN,
					MAP.THE_RING_OF_GLORY,
					MAP.ATAL_AMAN,
					MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR,
					MAP.MIDNIGHT.EVERSONG_WOODS,
				},
				sym = gather(
					237362,	-- Umbral Tin Ore+
					237363,	-- Umbral Tin Ore++
					237366,	-- Dazzling Thorium
					237496,	-- Igneous Rock Specimen
					237507,	-- Cloudy Quartz
					237506	-- Septarian Nodule
				),
			}),
		}),
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.MID.MINING, 1 }}
		},{
			pn(105565),	-- Brilliant Silver
			pn(105525),	-- Lightfused
			pn(105475),	-- Meticulous Mining
			pn(105526),	-- Over-LODED
			pn(105568),	-- Plentiful Ores
			pn(105523),	-- Primal
			pn(105567),	-- Refulgent Copper
			pn(105474),	-- Rich Deposits
			pn(105473),	-- Seams
			pn(105566),	-- Umbral Tin
			pn(105522),	-- Voidbound
			pn(105524),	-- Wild
		})),
		n(QUESTS, sharedData({
			sharedDescription = "Requires 25 Skill.",
			provider = { "n", 241455 },	-- Belil <Mining Trainer>
			coord = { 42.6, 52.9, MAP.MIDNIGHT.SILVERMOON_CITY },
			isWeekly = true,
			groups = {
				i(263463),	-- Thalassian Miner's Notes
			},
		},{
			q(93706),	-- Aggressive Tin-dencies
			q(93708),	-- Conductive Metals
			q(93705),	-- Copper for Your Thoughts?
			q(93707),	-- It's Called Silvermoon
			q(93709),	-- Stocking the Staples
		})),
		filter(RECIPES, {
			description = "These are learned by specialization.",
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.MID.MINING, 1 }} }, {
				r(1225392),	-- Overload Infused Deposit
			}),
		}),
		n(TREASURES, {
			o(525908, {	-- Amani Expert's Chisel
				coord = { 33.6, 65.4, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
				questID = 89149,
				groups = { i(238601) },	-- Amani Expert's Chisel
			}),
			o(525909, {	-- Glimmering Void Pearl
				coord = { 28.8, 38.5, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				questID = 89148,
				groups = { i(238600) },	-- Glimmering Void Pearl
			}),
			o(525911, {	-- Lost Voidstorm Satchel
				coord = { 54.2, 51.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				questID = 89146,
				groups = { i(238598) },	-- Lost Voidstorm Satchel
			}),
			o(525913, {	-- Miner's Guide to Voidstorm
				coord = { 30.5, 69.1, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				questID = 89144,
				groups = { i(238596) },	-- Miner's Guide to Voidstorm
			}),
			o(525910, {	-- Solid Ore Punchers
				coord = { 38.0, 45.4, MAP.MIDNIGHT.EVERSONG_WOODS },
				questID = 89147,
				groups = { i(238599) },	-- Solid Ore Punchers
			}),
			o(525906, {	-- Spare Expedition Torch
				coord = { 38.8, 65.9, MAP.MIDNIGHT.HARANDAR },
				questID = 89151,
				groups = { i(238603) },	-- Spare Expedition Torch
			}),
			o(525912, {	-- Spelunker's Lucky Charm
				coord = { 42.0, 46.5, MAP.MIDNIGHT.ZULAMAN },
				questID = 89145,
				groups = { i(238597) },	-- Spelunker's Lucky Charm
			}),
			o(525907, {	-- Star Metal Deposit
				coord = { 34.2, 76.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				questID = 89150,
				groups = { i(238602) },	-- Star Metal Deposit
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.MID.MINING),
			},
		},{
			q(95135, {	-- MID Inscription Order: Mining
				name = "MID Inscription Order: Mining",
				description = "Requires a crafting order from Inscription.",
				provider = { "i", 245762 },	-- Thalassian Treatise on Mining
			}),
			q(88673, {	-- Midnight Weekly Mining Knowledgepoint #1
				name = "Midnight Weekly Mining Knowledgepoint #1",
				provider = { "i", 237496 },	-- Igneous Rock Specimen
			}),
			q(88674, {	-- Midnight Weekly Mining Knowledgepoint #2
				name = "Midnight Weekly Mining Knowledgepoint #2",
				provider = { "i", 237496 },	-- Igneous Rock Specimen
			}),
			q(88675, {	-- Midnight Weekly Mining Knowledgepoint #3
				name = "Midnight Weekly Mining Knowledgepoint #3",
				provider = { "i", 237496 },	-- Igneous Rock Specimen
			}),
			q(88676, {	-- Midnight Weekly Mining Knowledgepoint #4
				name = "Midnight Weekly Mining Knowledgepoint #4",
				provider = { "i", 237496 },	-- Igneous Rock Specimen
			}),
			q(88677, {	-- Midnight Weekly Mining Knowledgepoint #5
				name = "Midnight Weekly Mining Knowledgepoint #5",
				provider = { "i", 237496 },	-- Igneous Rock Specimen
			}),
			q(88678, {	-- Midnight Weekly Mining Knowledgepoint #6
				name = "Midnight Weekly Mining Knowledgepoint #6",
				provider = { "i", 237506 },	-- Septarian Nodule
			}),
		})),
	}),
})));
