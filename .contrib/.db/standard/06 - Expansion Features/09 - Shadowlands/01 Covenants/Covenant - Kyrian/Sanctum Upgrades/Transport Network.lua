-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_DESCRIPTION = createLocalizationString({
	readable = "Part of the Kyrian Rank 1 Transport Network.",
	constant = "PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_DESCRIPTION",
	export = true,
	text = {
		en = "Part of the Kyrian Rank 1 Transport Network.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "格里恩1级运输网络的一部分。",
		-- TODO: tw = "",
	},
});
local PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_66FAE_DESCRIPTION = createLocalizationString({
	readable = "Part of the Kyrian Rank 2 Transport Network.",
	constant = "PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_66FAE_DESCRIPTION",
	export = true,
	text = {
		en = "Part of the Kyrian Rank 2 Transport Network.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "格里恩2级运输网络的一部分。",
		-- TODO: tw = "",
	},
});
local PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_THIS_DESCRIPTION = createLocalizationString({
	readable = "Part of the Kyrian Rank 2 Transport Network. This is summoned by your steward",
	constant = "PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "Part of the Kyrian Rank 2 Transport Network.\n\nThis is summoned by your steward",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "格里恩2级运输网络的一部分。\n\n由你的执事召唤",
		-- TODO: tw = "",
	},
});
local PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_D4705_DESCRIPTION = createLocalizationString({
	readable = "Part of the Kyrian Rank 3 Transport Network.",
	constant = "PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_D4705_DESCRIPTION",
	export = true,
	text = {
		en = "Part of the Kyrian Rank 3 Transport Network.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "格里恩3级运输网络的一部分。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_KYR" }, {
	n(KYRIAN, {
		n(SANCTUM_UPGRADES, {
			icon = 3641395,
			groups = {
				n(TRANSPORT_NETWORK, {
					icon = 3854018,
					groups = sharedData({ icon = 3854018 }, {
						n(TIER_ONE, {
							n(FLIGHT_PATHS, {
								fp(2626, {	-- Hero's Rest, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_DESCRIPTION,
									cr = 171037,	-- Eternal Gateway
									coord = { 51.8, 46.8, BASTION },
								}),
								fp(2630, {	-- Aspirant's Rest, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_DESCRIPTION,
									cr = 171091,	-- Eternal Gateway
									coord = { 48.3, 72.8, BASTION },
								}),
								fp(2625, {	-- Elysian Hold, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_DESCRIPTION,
									cr = 171036,	-- Eternal Gateway
									coord = { 48.7, 61.8, ARCHONS_RISE },
								}),
								fp(2631, {	-- Xandaria's Vigil, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_DESCRIPTION,
									cr = 171097,	-- Eternal Gateway
									coord = { 40.7, 55.2, BASTION },
								}),
							}),
							n(QUESTS, {
								q(63053, {	-- At a Moment's Notice
									sourceQuests = { 63052 },	-- Step of Faith
									provider = { "n", 175907 },	-- Khamsius
									coord = { 48.9, 62.7, ARCHONS_RISE },
									groups = {
										objective(1, {	-- 0/1 Travel using the Eternal Gateway
											provider = { "n", 171036 },	-- Eternal Gateway
										}),
										objective(2, {	-- 0/1 Take an Eternal Gateway to Elysian Hold
											providers = {
												{ "n", 171037 },	-- Eternal Gateway
												{ "n", 171097 },	-- Eternal Gateway
												{ "n", 171102 },	-- Eternal Gateway
												{ "n", 171104 },	-- Eternal Gateway
												{ "n", 171091 },	-- Eternal Gateway
												{ "n", 171101 },	-- Eternal Gateway
												{ "n", 171103 },	-- Eternal Gateway
												{ "n", 171105 },	-- Eternal Gateway
											},
										}),
									},
								}),
								q(63052, {	-- Step of Faith
									provider = { "n", 167745 },	-- Haephus
									coord = { 42.6, 53.1, ARCHONS_RISE },
									groups = {
										objective(1, {	-- 0/1 Transport Network activated
											provider = { "o", 364942 },	-- Elysian Scroll
											coord = { 47.6, 60.8, ARCHONS_RISE },
										}),
									},
								}),
							}),
						}),
						n(TIER_TWO, {
							n(FLIGHT_PATHS, {
								fp(2634, {	-- Seat of Eternal Hymns, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_66FAE_DESCRIPTION,
									cr = 171103,	-- Eternal Gateway
									coord = { 58.4, 31.0, BASTION },
								}),
								fp(2633, {	-- Temple of Purity, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_66FAE_DESCRIPTION,
									cr = 171102,	-- Eternal Gateway
									coord = { 59.4, 77.1, BASTION },
								}),
								fp(2632, {	-- Sagehaven, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_66FAE_DESCRIPTION,
									cr = 171101,	-- Eternal Gateway
									coord = { 44.2, 33.0, BASTION },
								}),
								fp(2682, {	-- Elysian Beacon, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_THIS_DESCRIPTION,
									crs = {
										171108,	-- Eternal Gateway
										166663,	-- Steward
									},
									maps = { BASTION },
								}),
							}),
						}),
						n(TIER_THREE, {
							n(FLIGHT_PATHS, {
								fp(2636, {	-- Terrace of The Collectors, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_D4705_DESCRIPTION,
									cr = 171105,	-- Eternal Gateway
									coord = { 35.4, 21.9, BASTION },
								}),
								fp(2635, {	-- Temple of Humility, Bastion
									description = PART_OF_THE_KYRIAN_RANK_TRANSPORT_NETWORK_D4705_DESCRIPTION,
									cr = 171104,	-- Eternal Gateway
									coord = { 66.6, 47.9, BASTION },
								}),
							}),
						}),
					}),
				}),
			},
		}),
	}),
})));
