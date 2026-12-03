root(ROOTS.Professions, prof(FISHING, bubbleDownSelf({ requireSkill = FISHING }, {
	ach(126),	-- Journeyman Fisherman
	ach(127),	-- Expert Fisherman
	ach(128),	-- Artisan Fisherman,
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
				THE_BARRENS,
				THE_HINTERLANDS,
				WESTFALL,
				WETLANDS,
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
				ALTERAC_MOUNTAINS,
				STRANGLETHORN_VALE,
			},
			sym = gather(
				21153,	-- Raw Greater Sagefish
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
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
				THE_BARRENS,
				THE_HINTERLANDS,
				WESTFALL,
				WETLANDS,
			},
			sym = gather(
				6358,	-- Oily Blackmouth
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		-- The following pre-5.1.0 Sagefish school IDs needs to be confirmed in game.
		o(180656, {	-- Sagefish School
			coord = { 50.0, 40.0, STONETALON_MOUNTAINS },	-- Mirkfallon Lake
			sym = gather(
				21071,	-- Raw Sagefish
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180663, {	-- Sagefish School
			coord = { 50.0, 40.0, STONETALON_MOUNTAINS },	-- Mirkfallon Lake
			sym = gather(
				21071,	-- Raw Sagefish
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180658, {	-- School of Deviate Fish
			coords = {
				{ 56.0, 43.0, THE_BARRENS },	-- The Stagnant Oasis
				{ 46.0, 38.0, THE_BARRENS },	-- Lushwater Oasis
				{ 45.0, 22.0, THE_BARRENS },	-- The Forgotten Oasis
			},
			sym = gather(
				6522,	-- Deviate Fish
				21151,	-- Rumsey Rum Black Label
				20708	-- Tightly Sealed Trunk
			),
		}),
		o(180712, {	-- Stonescale Eel Swarm
			maps = {
				TANARIS,
				AZSHARA,
				FERALAS,
				THE_HINTERLANDS,
				STRANGLETHORN_VALE,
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
				STRANGLETHORN_VALE,
			},
			sym = gather(
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180655, {	-- Floating Debris
			maps = {
				DARKSHORE,
				DUSKWOOD,
				REDRIDGE_MOUNTAINS,
				SILVERPINE_FOREST,
				WESTFALL,
				THE_BARRENS,
			},
			sym = gather(
				21151,	-- Rumsey Rum Black Label
				20709,	-- Rumsey Rum Light
				20708	-- Tightly Sealed Trunk
			),
		}),
		o(180751, {	-- Floating Wreckage
			maps = {
				BLASTED_LANDS,
				EASTERN_PLAGUELANDS,
				SWAMP_OF_SORROWS,
				TANARIS,
			},
			sym = gather(
				21228,	-- Mithril Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
		o(180662, {	-- Schooner Wreckage / Pre WotLK: Floating Wreckage
			maps = {
				ASHENVALE,
				HILLSBRAD_FOOTHILLS,
				STONETALON_MOUNTAINS,
				WETLANDS,
			},
			sym = gather(
				21151,	-- Rumsey Rum Black Label
				21113	-- Watertight Trunk
			),
		}),
		o(180685, {	-- Waterlogged Wreckage / Pre WotLK: Floating Wreckage
			maps = {
				TANARIS,
				STRANGLETHORN_VALE,
			},
			sym = gather(
				21150,	-- Iron Bound Trunk
				21151	-- Rumsey Rum Black Label
			),
		}),
	}),
})));
