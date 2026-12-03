-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
root(ROOTS.Professions, prof(MINING, bubbleDownSelf({ requireSkill = MINING }, {
	n(GATHERING_HEADER, {
		-- Copper
		o(1731, {	-- Copper Vein
			maps = {
				THE_BARRENS,
				DUN_MOROGH,
				ELWYNN_FOREST,
				DUROTAR,
				LOCH_MODAN,
				TIRISFAL_GLADES,
				MULGORE,
				DARKSHORE,
				WESTFALL,
				REDRIDGE_MOUNTAINS,
				SILVERPINE_FOREST,
				STONETALON_MOUNTAINS,
				DUSKWOOD,
				THOUSAND_NEEDLES,
				ASHENVALE,
				HILLSBRAD_FOOTHILLS,
				WETLANDS,
			},
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				1210,	-- Shadowgem
				818,	-- Tigerseye
				774	-- Malachite
			),
		}),
		o(2055, {	-- Copper Vein (Redridge Mountains - Rethban Ore)
		-- Note: This node reportedly was replaced by o(1731) with Cata during retail, but the same is not happening on classic Cata+
			coord = { 20.7, 27.0, REDRIDGE_MOUNTAINS },	-- Rethban Caverns
			maps = { REDRIDGE_MOUNTAINS },
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				2798,	-- Rethban Ore
				774,	-- Malachite
				1210,	-- Shadowgem
				818	-- Tigerseye
			),
		}),
		o(103713, {	-- Copper Vein (The Barrens - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 47.9, 87.2, THE_BARRENS },	-- Bael Modan Excavation
			races = HORDE_ONLY,
			maps = { THE_BARRENS },
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				774,	-- Malachite
				818,	-- Tigerseye
				1210	-- Shadowgem
			),
		}),
		o(3763, {	-- Copper Vein (The Barrens - Blood Shard)
			-- Note: This node get replaced by o(1731) at an unknown point between MOP and TWW.
			maps = { THE_BARRENS },
			sym = gather(
				2770,	-- Copper Ore
				2835,	-- Rough Stone
				5075,	-- Blood Shard
				1210,	-- Shadowgem
				774,	-- Malachite
				818	-- Tigerseye
			),
		}),
		-- Dark Iron Ore
		o(165658, {	-- Dark Iron Deposit
			learnedAt = 230,
			maps = {
				BURNING_STEPPES,
				SEARING_GORGE,
			},
			sym = gather(
				11370,	-- Dark Iron Ore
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
				DESOLACE,
				ARATHI_HIGHLANDS,
				STRANGLETHORN_VALE,
				BADLANDS,
				HILLSBRAD_FOOTHILLS,
				THE_HINTERLANDS,
				TANARIS,
				THOUSAND_NEEDLES,
				SWAMP_OF_SORROWS,
				AZSHARA,
				SEARING_GORGE,
				DUSTWALLOW_MARSH,
				FERALAS,
				ASHENVALE,
				DUSKWOOD,
				BURNING_STEPPES,
				WESTERN_PLAGUELANDS,
				STONETALON_MOUNTAINS,
				SILITHUS,
				WINTERSPRING,
				BLASTED_LANDS,
				WETLANDS,
				UNGORO_CRATER,
			},
			sym = gather(
				2776,	-- Gold Ore
				1529,	-- Jade
				3864,	-- Citrine
				1705	-- Lesser Moonstone
			),
		}),
		o(150080, {	-- Gold Vein (Blasted Lands - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 50.4, 10.3, BLASTED_LANDS },	-- Nethergarde Mine
			learnedAt = 155,
			races = HORDE_ONLY,
			maps = { BLASTED_LANDS },
			sym = gather(2776),	-- Gold Ore
		}),
		o(181109, {	-- Gold Vein (Felwood)
			-- Note: This node get replaced by o(1734) at an unknown point between MOP and TWW.
			learnedAt = 155,
			maps = { FELWOOD },
			sym = gather(
				2776,	-- Gold Ore
				11513,	-- Tainted Vitriol
				7910,	-- Star Ruby
				7909	-- Aquamarine
			),
		}),
		o(73941, {	-- Ooze Covered Gold Vein
			coords = {
				{ 76.8, 61.5, FERALAS },	-- The Writhing Deep - west
				{ 73.5, 63.5, FERALAS },	-- The Writhing Deep - east
				{ 66.1, 86.2, THOUSAND_NEEDLES },	-- Sunken Dig Site.
			},
			learnedAt = 155,
			maps = {
				FERALAS,
				THOUSAND_NEEDLES,
			},
			sym = gather(2776),	-- Gold Ore
		}),
		-- ____________________________________________
		-- Iron
		o(1735, {	-- Iron Deposit
			learnedAt = 125,
			maps = {
				ARATHI_HIGHLANDS,
				DESOLACE,
				STRANGLETHORN_VALE,
				HILLSBRAD_FOOTHILLS,
				THOUSAND_NEEDLES,
				BADLANDS,
				ASHENVALE,
				SWAMP_OF_SORROWS,
				DUSTWALLOW_MARSH,
				DUSKWOOD,
				TANARIS,
				WETLANDS,
				FERALAS,
				STONETALON_MOUNTAINS,
				THE_HINTERLANDS,
			},
			sym = gather(
				2772,	-- Iron Ore
				2838,	-- Heavy Stone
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
				THE_HINTERLANDS,
				AZSHARA,
				TANARIS,
				DESOLACE,
				BADLANDS,
				SEARING_GORGE,
				STRANGLETHORN_VALE,
				FERALAS,
				ARATHI_HIGHLANDS,
				BURNING_STEPPES,
				WESTERN_PLAGUELANDS,
				HILLSBRAD_FOOTHILLS,
				SWAMP_OF_SORROWS,
				WINTERSPRING,
				SILITHUS,
				DUSTWALLOW_MARSH,
				BLASTED_LANDS,
				UNGORO_CRATER,
				EASTERN_PLAGUELANDS,
				STONETALON_MOUNTAINS,
				THOUSAND_NEEDLES,
			},
			sym = gather(
				3858,	-- Mithril Ore
				7912,	-- Solid Stone
				3864,	-- Citrine
				9262,	-- Black Vitriol
				7909,	-- Aquamarine
				7910	-- Star Ruby
			),
		}),
		o(150079, {	-- Mithril Deposit (Blasted Lands - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 50.4, 10.3, BLASTED_LANDS },	-- Nethergarde Mine
			learnedAt = 175,
			races = HORDE_ONLY,
			maps = { BLASTED_LANDS },
			sym = gather(
				3858,	-- Mithril Ore
				7912,	-- Solid Stone
				3864,	-- Citrine
				7067,	-- Elemental Earth
				7909,	-- Aquamarine
				9262	-- Black Vitriol
			),
		}),
		o(176645, {	-- Mithril Deposit (Felwood)
			-- Note: This node get replaced by o(2040) at an unknown point between MOP and TWW.
			learnedAt = 175,
			maps = { FELWOOD },
			sym = gather(
				3858,	-- Mithril Ore
				7912,	-- Solid Stone
				11513,	-- Tainted Vitriol
				9262,	-- Black Vitriol
				7909,	-- Aquamarine
				7910,	-- Star Ruby
				3864,	-- Citrine
				7067,	-- Elemental Earth
				7068	-- Elemental Fire
			),
		}),
		o(123310, {	-- Ooze Covered Mithril Deposit
			coords = {
				{ 76.8, 61.5, FERALAS },	-- The Writhing Deep - west
				{ 73.5, 63.5, FERALAS },	-- The Writhing Deep - east
				{ 66.1, 86.2, THOUSAND_NEEDLES },	-- Sunken Dig Site.
			},
			learnedAt = 175,
			maps = {
				FERALAS,
				THOUSAND_NEEDLES,
			},
			sym = gather(
				3858,	-- Mithril Ore
				7912,	-- Solid Stone
				9262,	-- Black Vitriol
				3864,	-- Citrine
				7909,	-- Aquamarine
				7067,	-- Elemental Earth
				7068	-- Elemental Fire
			),
		}),
		-- ____________________________________________
		-- Obsidian Chunk
		o(181069, {	-- Large Obsidian Chunk
			learnedAt = 305,
			maps = { SILITHUS },
			sym = gather(
				22202,	-- Small Obsidian Shard
				22203,	-- Large Obsidian Shard
				7076,	-- Essence of Earth
				12800	-- Azerothian Diamond
			),
		}),
		o(181068, {	-- Small Obsidian Chunk
			learnedAt = 305,
			maps = { SILITHUS },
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
			coord = { 66.1, 86.2, THOUSAND_NEEDLES },	-- Sunken Dig Site.
			maps = { THOUSAND_NEEDLES },
			sym = gather(2775),	-- Silver Ore
		}),
		o(1733, {	-- Silver Vein
			learnedAt = 75,
			maps = {
				ARATHI_HIGHLANDS,
				THOUSAND_NEEDLES,
				DESOLACE,
				ASHENVALE,
				STRANGLETHORN_VALE,
				HILLSBRAD_FOOTHILLS,
				THE_BARRENS,
				DUSKWOOD,
				REDRIDGE_MOUNTAINS,
				WETLANDS,
				LOCH_MODAN,
				BADLANDS,
				STONETALON_MOUNTAINS,
				DUSTWALLOW_MARSH,
				SILVERPINE_FOREST,
				DARKSHORE,
				SWAMP_OF_SORROWS,
				WESTFALL,
				TANARIS,
			},
			sym = gather(
				2775,	-- Silver Ore
				1206,	-- Moss Agate
				1210,	-- Shadowgem
				1705	-- Lesser Moonstone
			),
		}),
		o(105569, {	-- Silver Vein (The Barrens/Hillsbrad Foothills - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coords = {
				{ 27.5, 57.5, HILLSBRAD_FOOTHILLS },	-- Azureload Mine
				{ 47.9, 87.2, THE_BARRENS },	-- Bael Modan Excavation
			},
			learnedAt = 75,
			races = HORDE_ONLY,
			maps = {
				HILLSBRAD_FOOTHILLS,
				THE_BARRENS,
			},
			sym = gather(
				2775,	-- Silver Ore
				1206,	-- Moss Agate
				1705,	-- Lesser Moonstone
				1210	-- Shadowgem
			),
		}),
		-- ____________________________________________
		-- Thorium
		o(177388, {	-- Ooze Covered Rich Thorium Vein
			learnedAt = 275,
			maps = { SILITHUS },
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				12363,	-- Arcane Crystal
				12361,	-- Blue Sapphire
				12364,	-- Huge Emerald
				7910,	-- Star Ruby
				12800,	-- Azerothian Diamond
				12799	-- Large Opal
			),
		}),
		o(123848, {	-- Ooze Covered Thorium Vein
			learnedAt = 245,
			coord = { 50.0, 81.2, UNGORO_CRATER },	-- The Slithering Scar
			maps = {
				UNGORO_CRATER,
				FERALAS,
			},
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				12364,	-- Huge Emerald
				9262,	-- Black Vitriol
				12799,	-- Large Opal
				12361,	-- Blue Sapphire
				12800,	-- Azerothian Diamond
				7068	-- Elemental Fire
			),
		}),
		o(175404, {	-- Rich Thorium Vein
			learnedAt = 275,
			maps = {
				WINTERSPRING,
				EASTERN_PLAGUELANDS,
				AZSHARA,
				BURNING_STEPPES,
				UNGORO_CRATER,
				WESTERN_PLAGUELANDS,
			},
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				12363,	-- Arcane Crystal
				12364,	-- Huge Emerald
				12800,	-- Azerothian Diamond
				12799,	-- Large Opal
				12361,	-- Blue Sapphire
				7910	-- Star Ruby
			),
		}),
		o(324, {	-- Small Thorium Vein
			learnedAt = 245,
			maps = {
				UNGORO_CRATER,
				SILITHUS,
				BURNING_STEPPES,
				WINTERSPRING,
				WESTERN_PLAGUELANDS,
				EASTERN_PLAGUELANDS,
				BLASTED_LANDS,
				SEARING_GORGE,
				THE_HINTERLANDS,
				TANARIS,
				FERALAS,
			},
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				9262,	-- Black Vitriol
				7910,	-- Star Ruby
				12364,	-- Huge Emerald
				12799,	-- Large Opal
				12361,	-- Blue Sapphire
				12800	-- Azerothian Diamond
			),
		}),
		o(150082, {	-- Small Thorium Vein (Blasted Lands - Horde only)
			-- Note: This node get replaced by o(324) at an unknown point between MOP and TWW.
			learnedAt = 245,
			races = HORDE_ONLY,
			maps = { BLASTED_LANDS },
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				7068,	-- Elemental Fire
				7067,	-- Elemental Earth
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
			maps = { FELWOOD },
			sym = gather(
				10620,	-- Thorium Ore
				12365,	-- Dense Stone
				11513,	-- Tainted Vitriol
				9262,	-- Black Vitriol
				12800,	-- Azerothian Diamond
				7910,	-- Star Ruby
				12361,	-- Blue Sapphire
				12364,	-- Huge Emerald
				12799,	-- Large Opal
				7067,	-- Elemental Earth
				7068	-- Elemental Fire
			),
		}),
		-- ____________________________________________
		-- Tin
		o(1732, {	-- Tin Vein
			learnedAt = 65,
			maps = {
				ASHENVALE,
				REDRIDGE_MOUNTAINS,
				LOCH_MODAN,
				DUSKWOOD,
				WETLANDS,
				HILLSBRAD_FOOTHILLS,
				THOUSAND_NEEDLES,
				THE_BARRENS,
				STONETALON_MOUNTAINS,
				SILVERPINE_FOREST,
				DESOLACE,
				DARKSHORE,
				WESTFALL,
				ARATHI_HIGHLANDS,
				DUSTWALLOW_MARSH,
				STRANGLETHORN_VALE,
			},
			sym = gather(
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				1210,	-- Shadowgem
				1206,	-- Moss Agate
				1705	-- Lesser Moonstone
			),
		}),
		o(103711, {	-- Tin Vein (The Barrens/Hillsbrad Foothills - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coords = {
				{ 27.5, 57.5, HILLSBRAD_FOOTHILLS },	-- Azureload Mine
				{ 47.9, 87.2, THE_BARRENS },	-- Bael Modan Excavation
			},
			learnedAt = 65,
			races = HORDE_ONLY,
			maps = {
				HILLSBRAD_FOOTHILLS,
				THE_BARRENS,
			},
			sym = gather(
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				1705,	-- Lesser Moonstone
				1210,	-- Shadowgem
				1206	-- Moss Agate
			),
		}),
		o(2054, {	-- Tin Vein (Redridge Mountains - Rethban Ore)
			-- Note: This node get replaced by o(1732) at an unknown point between MOP and TWW.
			coord = { 20.7, 27.0, REDRIDGE_MOUNTAINS },	-- Rethban Caverns
			learnedAt = 65,
			maps = { REDRIDGE_MOUNTAINS },
			sym = gather(
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				2798,	-- Rethban Ore
				1206,	-- Moss Agate
				1210,	-- Shadowgem
				1705	-- Lesser Moonstone
			),
		}),
		o(3764, {	-- Tin Vein (The Barrens - Blood Shard)
			-- Note: This node get replaced by o(1732) at an unknown point between MOP and TWW.
			learnedAt = 65,
			maps = { THE_BARRENS },
			sym = gather(
				2771,	-- Tin Ore
				2836,	-- Coarse Stone
				5075,	-- Blood Shard
				1705,	-- Lesser Moonstone
				1210,	-- Shadowgem
				1206	-- Moss Agate
			),
		}),
		-- ____________________________________________
		-- Truesilver
		o(123309, {	-- Ooze Covered Truesilver Deposit
			coords = {
				{ 76.8, 61.5, FERALAS },	-- The Writhing Deep - west
				{ 73.5, 63.5, FERALAS },	-- The Writhing Deep - east
				{ 50.0, 81.2, UNGORO_CRATER },	-- The Slithering Scar
			},
			learnedAt = 230,
			maps = {
				SILITHUS,
				FERALAS,
				UNGORO_CRATER,
			},
			sym = gather(
				7911,	-- Truesilver Ore
				3864,	-- Citrine
				7909,	-- Aquamarine
				7910	-- Star Ruby
			),
		}),
		o(2047, {	-- Truesilver Deposit
			learnedAt = 230,
			maps = {
				THE_HINTERLANDS,
				WINTERSPRING,
				AZSHARA,
				BURNING_STEPPES,
				EASTERN_PLAGUELANDS,
				TANARIS,
				UNGORO_CRATER,
				SEARING_GORGE,
				WESTERN_PLAGUELANDS,
				SILITHUS,
				DESOLACE,
				BADLANDS,
				FERALAS,
				STRANGLETHORN_VALE,
				BLASTED_LANDS,
				ARATHI_HIGHLANDS,
				HILLSBRAD_FOOTHILLS,
				DUSTWALLOW_MARSH,
				SWAMP_OF_SORROWS,
			},
			sym = gather(
				7911,	-- Truesilver Ore
				7909,	-- Aquamarine
				3864,	-- Citrine
				7910	-- Star Ruby
			),
		}),
		o(150081, {	-- Truesilver Deposit (Blasted Lands - Horde only)
			-- Note: This node get removed at an unknown point between MOP and TWW.
			coord = { 50.4, 10.3, BLASTED_LANDS },	-- Nethergarde Mine
			learnedAt = 230,
			races = HORDE_ONLY,
			maps = { BLASTED_LANDS },
			sym = gather(7911),	-- Truesilver Ore
		}),
		o(181108, {	-- Truesilver Deposit (Felwood)
			-- Note: This node get replaced by o(2047) at an unknown point between MOP and TWW.
			learnedAt = 230,
			maps = { FELWOOD },
			sym = gather(
				7911,	-- Truesilver Ore
				11513,	-- Tainted Vitriol
				7909,	-- Aquamarine
				3864,	-- Citrine
				7910,	-- Star Ruby
				7067,	-- Elemental Earth
				7068	-- Elemental Fire
			),
		}),
		o(439558, {	-- Cold Iron Deposit
			maps = { DUSKWOOD },
			sym = gather(
				219401,	-- Cold Iron Ore
				2838,	-- Heavy Stone
				1529,	-- Jade
				1705,	-- Lesser Moonstone
				3864	-- Citrine
			),
		}),
		o(439628, {	-- Fool's Gold Vein
			maps = { ASHENVALE },
			sym = gather(
				219445,	-- Fool's Gold Dust
				1705,	-- Lesser Moonstone
				1529,	-- Jade
				3864	-- Citrine
			),
		}),
		o(439778, {	-- Starsilver Vein
			maps = { THE_HINTERLANDS },
			sym = gather(219486),	-- Starsilver Ore
		}),
		o(439815, {	-- Greater Moonstone Formation
			maps = { FERALAS },
			sym = gather(219515),	-- Greater Moonstone
		}),
	}),
})));
