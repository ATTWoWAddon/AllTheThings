-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
profession(FISHING, {
	header(HEADERS.SpellWithRank, 7620, {	-- Fishing (Apprentice)
		symselector = SymSelector.FISHING_APPRENTICE,
		groups = {
			r(7620, {	-- Fishing (Apprentice)
				lvl = 5,
				rank = 1,
			}),
			r(7738),	-- Fishing Poles
		},
	}),
	header(HEADERS.SpellWithRank, 7731, {	-- Fishing (Journeyman)
		symselector = SymSelector.FISHING_JOURNEYMAN,
		groups = {
			r(7731, {	-- Fishing (Journeyman)
				lvl = 10,
				rank = 2,
			}),
		},
	}),
	n(GATHERING_HEADER, sharedData({ requireSkill = FISHING }, {
		o(180683, {	-- Firefin Snapper School
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.ASHENVALE,
				MAP.AZSHARA,
				MAP.BLASTED_LANDS,
				MAP.DARKSHORE,
				MAP.DESOLACE,
				MAP.DUSTWALLOW_MARSH,
				MAP.FERALAS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.SILVERPINE_FOREST,
				MAP.SWAMP_OF_SORROWS,
				MAP.TANARIS,
				MAP.THE_BARRENS,
				MAP.THE_HINTERLANDS,
				MAP.WESTFALL,
				MAP.WETLANDS,
			},
			sym = gather(
				6359,	-- Firefin Snapper
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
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
				MAP.ALTERAC_MOUNTAINS,
				MAP.STRANGLETHORN_VALE,
			},
			sym = gather(
				21153,	-- Raw Greater Sagefish
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180682, {	-- Oily Blackmouth School
			maps = {
				MAP.ARATHI_HIGHLANDS,
				MAP.ASHENVALE,
				MAP.AZSHARA,
				MAP.BLASTED_LANDS,
				MAP.DARKSHORE,
				MAP.DESOLACE,
				MAP.DUSTWALLOW_MARSH,
				MAP.FERALAS,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.SILVERPINE_FOREST,
				MAP.SWAMP_OF_SORROWS,
				MAP.TANARIS,
				MAP.THE_BARRENS,
				MAP.THE_HINTERLANDS,
				MAP.WESTFALL,
				MAP.WETLANDS,
			},
			sym = gather(
				6358,	-- Oily Blackmouth
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		-- The following pre-5.1.0 Sagefish school IDs needs to be confirmed in game.
		o(180656, {	-- Sagefish School
			coord = { 50.0, 40.0, MAP.STONETALON_MOUNTAINS },	-- Mirkfallon Lake
			sym = gather(
				21071,	-- Raw Sagefish
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180663, {	-- Sagefish School
			coord = { 50.0, 40.0, MAP.STONETALON_MOUNTAINS },	-- Mirkfallon Lake
			sym = gather(
				21071,	-- Raw Sagefish
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(216764, {	-- Sagefish School
			maps = {
				MAP.ASHENVALE,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.LOCH_MODAN,
				MAP.SILVERPINE_FOREST,
				MAP.DUSKWOOD,
				MAP.REDRIDGE_MOUNTAINS,
				MAP.WETLANDS,
			},
			sym = gather(21071),	-- Raw Sagefish
			timeline = { ADDED_5_1_0 },
		}),
		o(180658, {	-- School of Deviate Fish
			coords = {
				{ 56.0, 43.0, MAP.THE_BARRENS },	-- The Stagnant Oasis
				{ 46.0, 38.0, MAP.THE_BARRENS },	-- Lushwater Oasis
				{ 45.0, 22.0, MAP.THE_BARRENS },	-- The Forgotten Oasis
			},
			sym = gather(
				6522,	-- Deviate Fish
				21151,	-- Rumsey Rum Black Label
				20708	-- Tightly Sealed Trunk
			),
		}),
		o(180712, {	-- Stonescale Eel Swarm
			maps = {
				MAP.TANARIS,
				MAP.AZSHARA,
				MAP.FERALAS,
				MAP.THE_HINTERLANDS,
				MAP.STRANGLETHORN_VALE,
			},
			sym = gather(
				13422,	-- Stonescale Eel
				21228,	-- Mithril Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		-- Wreckages:
		o(180901, {	-- Bloodsail Wreckage
			maps = {
				MAP.STRANGLETHORN_VALE,
			},
			sym = gather(
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180655, {	-- Floating Debris
			maps = {
				MAP.DARKSHORE,
				MAP.DUSKWOOD,
				MAP.REDRIDGE_MOUNTAINS,
				MAP.SILVERPINE_FOREST,
				MAP.WESTFALL,
				MAP.THE_BARRENS,
			},
			sym = gather(
				21151,	-- Rumsey Rum Black Label
				20709,	-- Rumsey Rum Light
				20708	-- Tightly Sealed Trunk
			),
		}),
		o(180751, {	-- Floating Wreckage
			maps = {
				MAP.BLASTED_LANDS,
				MAP.EASTERN_PLAGUELANDS,
				MAP.SWAMP_OF_SORROWS,
				MAP.TANARIS,
			},
			sym = gather(
				21228,	-- Mithril Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180662, {	-- Schooner Wreckage / Pre WotLK: Floating Wreckage
			maps = {
				MAP.ASHENVALE,
				MAP.HILLSBRAD_FOOTHILLS,
				MAP.STONETALON_MOUNTAINS,
				MAP.WETLANDS,
			},
			sym = gather(
				21151,	-- Rumsey Rum Black Label
				21113	-- Watertight Trunk
			),
		}),
		o(180685, {	-- Waterlogged Wreckage / Pre WotLK: Floating Wreckage
			maps = {
				MAP.TANARIS,
				MAP.STRANGLETHORN_VALE,
			},
			sym = gather(
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
	})),
});
