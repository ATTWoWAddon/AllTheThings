-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
profession(MINING, {
	header(HEADERS.SpellWithRank, 2575, {	-- Mining (Apprentice)
		symselector = SymSelector.MINING_APPRENTICE,
		groups = {
			r(2580, {	-- Find Minerals [Rank 1]
				rank = 1,
			}),
			r(2575, {	-- Mining (Apprentice)
				lvl = 5,
				rank = 1,
			}),
			r(2656),	-- Mining Journal \ Smelting
			r(2657),	-- Smelt Copper
		},
	}),
	header(HEADERS.SpellWithRank, 2576, {	-- Mining (Journeyman)
		symselector = SymSelector.MINING_JOURNEYMAN,
		groups = {
			r(2576, {	-- Mining (Journeyman)
				lvl = 10,
				rank = 2,
			}),
			r(2659),	-- Smelt Bronze
			r(2658),	-- Smelt Silver
			r(3304),	-- Smelt Tin
		},
	}),
	header(HEADERS.SpellWithRank, 3564, {	-- Mining (Expert)
		symselector = SymSelector.MINING_EXPERT,
		groups = {
			r(3564, {	-- Mining (Expert)
				lvl = 20,
				rank = 3,
			}),
			r(3308),	-- Smelt Gold
			r(3307),	-- Smelt Iron
			r(10097),	-- Smelt Mithril
			r(3569),	-- Smelt Steel
		},
	}),
	header(HEADERS.SpellWithRank, 10248, {	-- Mining (Artisan)
		symselector = SymSelector.MINING_ARTISAN,
		groups = {
			r(10248, {	-- Mining (Artisan)
				lvl = 35,
				rank = 4,
			}),
			r(16153),	-- Smelt Thorium
			r(10098),	-- Smelt Truesilver
		},
	}),
	n(GATHERING_HEADER, sharedData({ requireSkill = MINING }, {
		-- Copper
		o(1731, {	-- Copper Vein
			maps = {
				MAP.ZEPHRAS_ISLE,
				MAP.MULGORE,
				MAP.THE_BARRENS,
				MAP.DUN_MOROGH,
				MAP.ELWYNN_FOREST,
				MAP.REDRIDGE_MOUNTAINS,
				MAP.TIRISFAL_GLADES,
				MAP.DUROTAR,
				MAP.LOCH_MODAN,
				MAP.DARKSHORE,
				MAP.WESTFALL,
				MAP.SILVERPINE_FOREST,
				MAP.STONETALON_MOUNTAINS,
				MAP.DUSKWOOD,
				MAP.THOUSAND_NEEDLES,
				MAP.ASHENVALE,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.WETLANDS,
			},
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				249391,	-- Pyrite
				1210,	-- Shadowgem
				818,	-- Tigerseye
				774	-- Malachite
			),
		}),
		o(2055, {	-- Copper Vein (Redridge Mountains - Rethban Ore)
		-- Note: This node reportedly was replaced by o(1731) with Cata during retail, but the same is not happening on classic Cata+
			coord = { 20.7, 27.0, MAP.REDRIDGE_MOUNTAINS },	-- Rethban Caverns
			maps = { MAP.REDRIDGE_MOUNTAINS },
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				2798,	-- Rethban Ore
				249391,	-- Pyrite
				818,	-- Tigerseye
				1210	-- Shadowgem
			),
		}),
		o(103713, {	-- Copper Vein (The Barrens - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 47.9, 87.2, MAP.THE_BARRENS },	-- Bael Modan Excavation
			races = HORDE_ONLY,
			maps = { MAP.THE_BARRENS },
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				249391,	-- Pyrite
				818,	-- Tigerseye
				1210,	-- Shadowgem
				774	-- Malachite
			),
		}),
		o(3763, {	-- Copper Vein (The Barrens - Blood Shard)
			-- Note: This node get replaced by o(1731) at an unknown point between MOP and TWW.
			maps = { MAP.THE_BARRENS },
			sym = gather(
				5075,	-- Blood Shard
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				249391,	-- Pyrite
				1210,	-- Shadowgem
				774,	-- Malachite
				818	-- Tigerseye
			),
		}),
		-- Dark Iron Ore
		o(165658, {	-- Dark Iron Deposit
			learnedAt = 230,
			maps = {
				MAP.BURNING_STEPPES,
				MAP.SEARING_GORGE,
			},
			sym = gather(
				11370,	-- Dark Iron Ore
				249426,	-- Pitchblende
				9262,	-- Black Vitriol
				11382	-- Blood of the Mountain
			),
		}),
		-- ____________________________________________
		-- Gold
		o(1734, {	-- Gold Vein
			description = "Gold Vein is a rare spawn in place of Iron Deposits and Mithril Deposits.",
			learnedAt = 155,
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.STRANGLETHORN_VALE,
				MAP.BADLANDS,
				MAP.TANARIS,
				MAP.THOUSAND_NEEDLES,
				MAP.THE_HINTERLANDS,
				MAP.DESOLACE,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.SEARING_GORGE,
				MAP.FERALAS,
				MAP.AZSHARA,
				MAP.WESTERN_PLAGUELANDS,
				MAP.BURNING_STEPPES,
				MAP.DUSKWOOD,
				MAP.STONETALON_MOUNTAINS,
				MAP.WETLANDS,
				MAP.SILITHUS,
				MAP.SWAMP_OF_SORROWS,
				MAP.DUSTWALLOW_MARSH,
				MAP.ASHENVALE,
				MAP.WINTERSPRING,
				MAP.EASTERN_PLAGUELANDS,
				MAP.UNGORO_CRATER,
				MAP.RIVERGLADES,
				MAP.BLASTED_LANDS,
			},
			sym = gather(
				2776,	-- Gold Ore
				249425,	-- Bauxite
				1705,	-- Lesser Moonstone
				1529,	-- Jade
				3864	-- Citrine
			),
		}),
		o(150080, {	-- Gold Vein (Blasted Lands - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 50.4, 10.3, MAP.BLASTED_LANDS },	-- Nethergarde Mine
			learnedAt = 155,
			races = HORDE_ONLY,
			maps = { MAP.BLASTED_LANDS },
		}),
		o(181109, {	-- Gold Vein (Felwood)
			-- Note: This node get replaced by o(1734) at an unknown point between MOP and TWW.
			learnedAt = 155,
			maps = { MAP.FELWOOD },
			sym = gather(
				2776,	-- Gold Ore
				11513	-- Tainted Vitriol
			),
		}),
		o(73941, {	-- Ooze Covered Gold Vein
			coords = {
				{ 76.8, 61.5, MAP.FERALAS },	-- The Writhing Deep - west
				{ 73.5, 63.5, MAP.FERALAS },	-- The Writhing Deep - east
				{ 66.1, 86.2, MAP.THOUSAND_NEEDLES },	-- Sunken Dig Site.
			},
			learnedAt = 155,
			maps = {
				MAP.FERALAS,
				MAP.THOUSAND_NEEDLES,
			},
			sym = gather(2776),	-- Gold Ore
		}),
		-- ____________________________________________
		-- Iron
		o(1735, {	-- Iron Deposit
			learnedAt = 125,
			maps = {
				MAP.RIVERGLADES,
				MAP.ARATHI_HIGHLANDS,
				MAP.DESOLACE,
				MAP.STRANGLETHORN_VALE,
				MAP.THOUSAND_NEEDLES,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.BADLANDS,
				MAP.ASHENVALE,
				MAP.SWAMP_OF_SORROWS,
				MAP.DUSTWALLOW_MARSH,
				MAP.DUSKWOOD,
				MAP.TANARIS,
				MAP.WETLANDS,
				MAP.FERALAS,
				MAP.STONETALON_MOUNTAINS,
				MAP.SHENDRALAS,
			},
			sym = gather(
				2772,	-- Iron Ore
				2838,	-- Heavy Stone
				249391,	-- Pyrite
				1529,	-- Jade
				1705,	-- Lesser Moonstone
				3864	-- Citrine
			),
		}),
		-- ____________________________________________
		-- Mithril
		o(2040, {	-- Mithril Deposit
			learnedAt = 175,
			maps = {
				MAP.THE_HINTERLANDS,
				MAP.TANARIS,
				MAP.DESOLACE,
				MAP.AZSHARA,
				MAP.BADLANDS,
				MAP.SEARING_GORGE,
				MAP.STRANGLETHORN_VALE,
				MAP.FERALAS,
				MAP.ARATHI_HIGHLANDS,
				MAP.BURNING_STEPPES,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.WESTERN_PLAGUELANDS,
				MAP.SILITHUS,
				MAP.DUSTWALLOW_MARSH,
				MAP.EASTERN_PLAGUELANDS,
				MAP.SWAMP_OF_SORROWS,
				MAP.WINTERSPRING,
				MAP.BLASTED_LANDS,
				MAP.UNGORO_CRATER,
				MAP.SHENDRALAS,
				MAP.STONETALON_MOUNTAINS,
				MAP.RIVERGLADES,
				MAP.THOUSAND_NEEDLES,
			},
			sym = gather(
				3858,	-- Mithril Ore
				7912,	-- Solid Stone
				249425,	-- Bauxite
				9262,	-- Black Vitriol
				7909,	-- Aquamarine
				3864,	-- Citrine
				7910	-- Star Ruby
			),
		}),
		o(150079, {	-- Mithril Deposit (Blasted Lands - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 50.4, 10.3, MAP.BLASTED_LANDS },	-- Nethergarde Mine
			learnedAt = 175,
			races = HORDE_ONLY,
			maps = { MAP.BLASTED_LANDS },
			sym = gather(
				3864,	-- Citrine
				7909,	-- Aquamarine
				9262	-- Black Vitriol
			),
		}),
		o(176645, {	-- Mithril Deposit (Felwood)
			-- Note: This node get replaced by o(2040) at an unknown point between MOP and TWW.
			learnedAt = 175,
			maps = { MAP.FELWOOD },
			sym = gather(
				3858,	-- Mithril Ore
				7912,	-- Solid Stone
				11513,	-- Tainted Vitriol
				249425,	-- Bauxite
				9262,	-- Black Vitriol
				7909,	-- Aquamarine
				7910,	-- Star Ruby
				3864	-- Citrine
			),
		}),
		o(123310, {	-- Ooze Covered Mithril Deposit
			coords = {
				{ 76.8, 61.5, MAP.FERALAS },	-- The Writhing Deep - west
				{ 73.5, 63.5, MAP.FERALAS },	-- The Writhing Deep - east
				{ 66.1, 86.2, MAP.THOUSAND_NEEDLES },	-- Sunken Dig Site.
			},
			learnedAt = 175,
			maps = {
				MAP.FERALAS,
				MAP.THOUSAND_NEEDLES,
			},
			sym = gather(
				3858,	-- Mithril Ore
				7912,	-- Solid Stone
				249425,	-- Bauxite
				7909,	-- Aquamarine
				3864,	-- Citrine
				7910,	-- Star Ruby
				9262	-- Black Vitriol
			),
		}),
		-- ____________________________________________
		-- Obsidian Chunk
		o(181069, {	-- Large Obsidian Chunk
			learnedAt = 305,
			maps = { MAP.SILITHUS },
			sym = gather(
				22202,	-- Small Obsidian Shard
				22203,	-- Large Obsidian Shard
				7076,	-- Essence of Earth
				12800	-- Azerothian Diamond
			),
		}),
		o(181068, {	-- Small Obsidian Chunk
			learnedAt = 305,
			maps = { MAP.SILITHUS },
			sym = gather(
				22202,	-- Small Obsidian Shard
				7076,	-- Essence of Earth
				22203,	-- Large Obsidian Shard
				12364,	-- Huge Emerald
				12800	-- Azerothian Diamond
			),
		}),
		-- ____________________________________________
		-- Silver
		o(73940, {	-- Ooze Covered Silver Vein
			learnedAt = 75,
			coord = { 66.1, 86.2, MAP.THOUSAND_NEEDLES },	-- Sunken Dig Site.
			maps = { MAP.THOUSAND_NEEDLES },
			sym = gather(2775),	-- Silver Ore
		}),
		o(1733, {	-- Silver Vein
			learnedAt = 75,
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.THOUSAND_NEEDLES,
				MAP.THE_BARRENS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STRANGLETHORN_VALE,
				MAP.REDRIDGE_MOUNTAINS,
				MAP.DESOLACE,
				MAP.STONETALON_MOUNTAINS,
				MAP.WETLANDS,
				MAP.ASHENVALE,
				MAP.DUSKWOOD,
				MAP.BADLANDS,
				MAP.LOCH_MODAN,
				MAP.DARKSHORE,
				MAP.WESTFALL,
				MAP.SILVERPINE_FOREST,
				MAP.RIVERGLADES,
				MAP.SWAMP_OF_SORROWS,
				MAP.TANARIS,
				MAP.DUSTWALLOW_MARSH,
				MAP.FERALAS,
			},
			sym = gather(
				2775,	-- Silver Ore
				249391,	-- Pyrite
				1206,	-- Moss Agate
				1210,	-- Shadowgem
				1705	-- Lesser Moonstone
			),
		}),
		o(105569, {	-- Silver Vein (The Barrens/Hillsbrad Foothills - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coords = {
				{ 27.5, 57.5, MAP.HILLSBRAD_FOOTHILLS },	-- Azureload Mine
				{ 47.9, 87.2, MAP.THE_BARRENS },	-- Bael Modan Excavation
			},
			learnedAt = 75,
			races = HORDE_ONLY,
			maps = {
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.THE_BARRENS,
			},
			sym = gather(
				2775,	-- Silver Ore
				1206,	-- Moss Agate
				249391,	-- Pyrite
				1705,	-- Lesser Moonstone
				1210	-- Shadowgem
			),
		}),
		-- ____________________________________________
		-- Thorium
		o(177388, {	-- Ooze Covered Rich Thorium Vein
			learnedAt = 275,
			maps = { MAP.SILITHUS },
			sym = gather(
				10620,	-- Thorium Ore
				12364,	-- Huge Emerald
				12365,	-- Dense Stone
				249426,	-- Pitchblende
				12363	-- Arcane Crystal
			),
		}),
		o(123848, {	-- Ooze Covered Thorium Vein
			learnedAt = 245,
			coord = { 50.0, 81.2, MAP.UNGORO_CRATER },	-- The Slithering Scar
			maps = {
				MAP.UNGORO_CRATER,
				MAP.FERALAS,
			},
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				249426,	-- Pitchblende
				12800,	-- Azerothian Diamond
				7910,	-- Star Ruby
				9262,	-- Black Vitriol
				12361,	-- Blue Sapphire
				12364	-- Huge Emerald
			),
		}),
		o(175404, {	-- Rich Thorium Vein
			learnedAt = 275,
			maps = {
				MAP.MOUNT_HYJAL,
				MAP.EASTERN_PLAGUELANDS,
				MAP.WINTERSPRING,
				MAP.AZSHARA,
				MAP.BURNING_STEPPES,
				MAP.UNGORO_CRATER,
				MAP.WESTERN_PLAGUELANDS,
			},
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				249426,	-- Pitchblende
				12363,	-- Arcane Crystal
				12364,	-- Huge Emerald
				12799,	-- Large Opal
				12800,	-- Azerothian Diamond
				7910,	-- Star Ruby
				12361	-- Blue Sapphire
			),
		}),
		o(324, {	-- Small Thorium Vein
			learnedAt = 245,
			maps = {
				MAP.EASTERN_PLAGUELANDS,
				MAP.UNGORO_CRATER,
				MAP.SILITHUS,
				MAP.BURNING_STEPPES,
				MAP.WINTERSPRING,
				MAP.WESTERN_PLAGUELANDS,
				MAP.BLASTED_LANDS,
				MAP.SEARING_GORGE,
				MAP.THE_HINTERLANDS,
				MAP.TANARIS,
			},
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				249426,	-- Pitchblende
				9262,	-- Black Vitriol
				12800,	-- Azerothian Diamond
				12799,	-- Large Opal
				12364,	-- Huge Emerald
				7910,	-- Star Ruby
				12361	-- Blue Sapphire
			),
		}),
		o(150082, {	-- Small Thorium Vein (Blasted Lands - Horde only)
			-- Note: This node get replaced by o(324) at an unknown point between MOP and TWW.
			learnedAt = 245,
			races = HORDE_ONLY,
			maps = { MAP.BLASTED_LANDS },
			sym = gather(
				9262,	-- Black Vitriol
				12364,	-- Huge Emerald
				12799,	-- Large Opal
				12361,	-- Blue Sapphire
				7910,	-- Star Ruby
				12800	-- Azerothian Diamond
			),
		}),
		o(176643, {	-- Small Thorium Vein (Felwood)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			learnedAt = 245,
			maps = { MAP.FELWOOD },
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				11513,	-- Tainted Vitriol
				249426,	-- Pitchblende
				12364,	-- Huge Emerald
				12361,	-- Blue Sapphire
				9262,	-- Black Vitriol
				12800,	-- Azerothian Diamond
				7910	-- Star Ruby
			),
		}),
		-- ____________________________________________
		-- Tin
		o(1732, {	-- Tin Vein
			learnedAt = 65,
			maps = {
				MAP.REDRIDGE_MOUNTAINS,
				MAP.ASHENVALE,
				MAP.THE_BARRENS,
				MAP.LOCH_MODAN,
				MAP.WETLANDS,
				MAP.DUSKWOOD,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.THOUSAND_NEEDLES,
				MAP.SILVERPINE_FOREST,
				MAP.STONETALON_MOUNTAINS,
				MAP.DESOLACE,
				MAP.DARKSHORE,
				MAP.WESTFALL,
				MAP.ARATHI_HIGHLANDS,
				MAP.RIVERGLADES,
				MAP.STRANGLETHORN_VALE,
				MAP.DUSTWALLOW_MARSH,
			},
			sym = gather(
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				249391,	-- Pyrite
				1206,	-- Moss Agate
				1210,	-- Shadowgem
				1705	-- Lesser Moonstone
			),
		}),
		o(103711, {	-- Tin Vein (The Barrens/Hillsbrad Foothills - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coords = {
				{ 27.5, 57.5, MAP.HILLSBRAD_FOOTHILLS },	-- Azureload Mine
				{ 47.9, 87.2, MAP.THE_BARRENS },	-- Bael Modan Excavation
			},
			learnedAt = 65,
			races = HORDE_ONLY,
			maps = {
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.THE_BARRENS,
			},
			sym = gather(
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				249391,	-- Pyrite
				1206,	-- Moss Agate
				1705,	-- Lesser Moonstone
				1210	-- Shadowgem
			),
		}),
		o(2054, {	-- Tin Vein (Redridge Mountains - Rethban Ore)
			-- Note: This node get replaced by o(1732) at an unknown point between MOP and TWW.
			coord = { 20.7, 27.0, MAP.REDRIDGE_MOUNTAINS },	-- Rethban Caverns
			learnedAt = 65,
			maps = { MAP.REDRIDGE_MOUNTAINS },
			sym = gather(
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				2798,	-- Rethban Ore
				249391,	-- Pyrite
				1206,	-- Moss Agate
				1210,	-- Shadowgem
				1705	-- Lesser Moonstone
			),
		}),
		o(3764, {	-- Tin Vein (The Barrens - Blood Shard)
			-- Note: This node get replaced by o(1732) at an unknown point between MOP and TWW.
			learnedAt = 65,
			maps = { MAP.THE_BARRENS },
			sym = gather(
				5075,	-- Blood Shard
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				249391,	-- Pyrite
				1210,	-- Shadowgem
				1206,	-- Moss Agate
				1705	-- Lesser Moonstone
			),
		}),
		-- ____________________________________________
		-- Truesilver
		o(123309, {	-- Ooze Covered Truesilver Deposit
			coords = {
				{ 76.8, 61.5, MAP.FERALAS },	-- The Writhing Deep - west
				{ 73.5, 63.5, MAP.FERALAS },	-- The Writhing Deep - east
				{ 50.0, 81.2, MAP.UNGORO_CRATER },	-- The Slithering Scar
			},
			learnedAt = 230,
			maps = {
				MAP.SILITHUS,
				MAP.UNGORO_CRATER,
				MAP.FERALAS,
			},
			sym = gather(
				7911,	-- Truesilver Ore
				3864,	-- Citrine
				7909	-- Aquamarine
			),
		}),
		o(2047, {	-- Truesilver Deposit
			learnedAt = 230,
			maps = {
				MAP.WINTERSPRING,
				MAP.THE_HINTERLANDS,
				MAP.BURNING_STEPPES,
				MAP.UNGORO_CRATER,
				MAP.EASTERN_PLAGUELANDS,
				MAP.AZSHARA,
				MAP.TANARIS,
				MAP.WESTERN_PLAGUELANDS,
				MAP.BADLANDS,
				MAP.SEARING_GORGE,
				MAP.STRANGLETHORN_VALE,
				MAP.SILITHUS,
				MAP.FERALAS,
				MAP.BLASTED_LANDS,
				MAP.DESOLACE,
				MAP.ARATHI_HIGHLANDS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.DUSTWALLOW_MARSH,
				MAP.SWAMP_OF_SORROWS,
				MAP.STONETALON_MOUNTAINS,
			},
			sym = gather(
				7911,	-- Truesilver Ore
				249426,	-- Pitchblende
				7909,	-- Aquamarine
				7910,	-- Star Ruby
				3864	-- Citrine
			),
		}),
		o(150081, {	-- Truesilver Deposit (Blasted Lands - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 50.4, 10.3, MAP.BLASTED_LANDS },	-- Nethergarde Mine
			learnedAt = 230,
			races = HORDE_ONLY,
			maps = { MAP.BLASTED_LANDS },
		}),
		o(181108, {	-- Truesilver Deposit (Felwood)
			-- Note: This node get replaced by o(2047) at an unknown point between MOP and TWW.
			learnedAt = 230,
			maps = { MAP.FELWOOD },
			sym = gather(
				7911,	-- Truesilver Ore
				11513,	-- Tainted Vitriol
				3864,	-- Citrine
				249426	-- Pitchblende
			),
		}),
		o(656332, {	-- Chunk of Amber
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.TELDRASSIL },
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				779,	-- Shiny Seashell
				275842,	-- Fossilized Insect
				275843,	-- Tuft of Hair
				7096,	-- Plucked Feather
				4877	-- Stone Arrowhead
			),
		}),
		o(656333, {	-- Large Chunk of Amber
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.TELDRASSIL },
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				249391,	-- Pyrite
				779,	-- Shiny Seashell
				7096,	-- Plucked Feather
				275843,	-- Tuft of Hair
				4877,	-- Stone Arrowhead
				275842,	-- Fossilized Insect
				818,	-- Tigerseye
				774,	-- Malachite
				1210	-- Shadowgem
			),
		}),
		o(562111, {	-- Poor Copper Vein
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.MULGORE,
				MAP.DUROTAR,
				MAP.DUN_MOROGH,
				MAP.ELWYNN_FOREST,
				MAP.TIRISFAL_GLADES,
				MAP.ZEPHRAS_ISLE,
			},
			sym = gather(
				2770,	-- Copper Ore
				2835	-- Rough Stone
			),
		}),
		o(566779, {	-- Heavy Thorium Vein
			learnedAt = 300,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.MOUNT_HYJAL },
			sym = gather(
				248815,	-- Heavy Thorium Ore
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				249426,	-- Pitchblende
				248819,	-- Fel Crystal
				248820,	-- Torbernite
				12799,	-- Large Opal
				12361,	-- Blue Sapphire
				12364,	-- Huge Emerald
				12800	-- Azerothian Diamond
			),
		}),
	})),
});
