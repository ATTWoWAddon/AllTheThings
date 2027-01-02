-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_RENOWN_MUST_CHOOSE_NEMEA_IN_THE_PRIDE_DESCRIPTION = createLocalizationString({
	readable = "Requires Renown 4. Must choose Nemea in the Pride or Unit quest to get this follower.",
	constant = "REQUIRES_RENOWN_MUST_CHOOSE_NEMEA_IN_THE_PRIDE_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Renown 4. Must choose Nemea in the Pride or Unit quest to get this follower.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要名望4。必须在“狮群还是灵豹”任务中选择涅美娅才能获得此随从。",
		-- TODO: tw = "",
	},
});
local REQUIRES_RENOWN_MUST_CHOOSE_PELODIS_IN_THE_PRIDE_DESCRIPTION = createLocalizationString({
	readable = "Requires Renown 4. Must choose Pelodis in the Pride or Unit quest to get this follower.",
	constant = "REQUIRES_RENOWN_MUST_CHOOSE_PELODIS_IN_THE_PRIDE_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Renown 4. Must choose Pelodis in the Pride or Unit quest to get this follower.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要名望4。必须在“狮群还是灵豹”任务中选择佩罗迪斯才能获得此随从。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_KYR" }, {
	n(KYRIAN, {
		n(SANCTUM_UPGRADES, {
			icon = 3641395,
			groups = {
				n(COMMAND_TABLE, {
					n(TIER_ONE, {
						icon = 3675495,
						groups = {
							n_TrainingFollowers({
								follower(1241),	-- Kyrian Halberdier
								follower(1291),	-- Kyrian Halberdier
								follower(1292),	-- Kyrian Halberdier
								follower(1319),	-- Kyrian Halberdier
								follower(1240),	-- Kyrian Phalanx
								follower(1289),	-- Kyrian Phalanx
								follower(1290),	-- Kyrian Phalanx
								follower(1320),	-- Kyrian Phalanx
							}),
							n(QUESTS, {
								q(57900, {	-- Across the Shadowlands
									sourceQuests = { 57899 },	-- More Work?
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1259),	-- Pelagos
									},
								}),
								q(61863, {	-- Adventurer: Apolon
									description = [[~L.REQUIRES_RENOWN_A1D44_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1276),	-- Apolon
									},
								}),
								q(64463, {	-- Adventurer: Auric Spiritguide
									description = [[~L.REQUIRES_RENOWN_14D25_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1343),	-- Auric Spiritguide
									},
								}),
								q(61864, {	-- Adventurer: Bron
									description = [[~L.REQUIRES_RENOWN_579E3_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1275),	-- Bron
									},
								}),
								q(61862, {	-- Adventurer: Clora
									description = [[~L.REQUIRES_RENOWN_6F503_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1273),	-- Clora
									},
								}),
								q(64462, {	-- Adventurer: Cromas the Mystic
									description = [[~L.REQUIRES_RENOWN_D6993_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1342),	-- Cromas the Mystic
									},
								}),
								q(61865, {	-- Adventurer: Disciple Kosmas
									description = [[~L.REQUIRES_RENOWN_346A6_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1274),	-- Disciple Kosmas
									},
								}),
								q(64461, {	-- Adventurer: Hermestes
									description = [[~L.REQUIRES_RENOWN_07F42_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1341),	-- Hermestes
									},
								}),
								q(61859, {	-- Adventurer: Nemea
									description = REQUIRES_RENOWN_MUST_CHOOSE_NEMEA_IN_THE_PRIDE_DESCRIPTION,
									sourceQuests = {
										58103,	-- Pride or Unit
										57900,	-- Across the Shadowlands
									},
									altQuests = { 61860 },	-- Adventurer: Pelodis
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									DisablePartySync = true,
									groups = {
										follower(1270),	-- Nemea
									},
								}),
								q(61860, {	-- Adventurer: Pelodis
									description = REQUIRES_RENOWN_MUST_CHOOSE_PELODIS_IN_THE_PRIDE_DESCRIPTION,
									sourceQuests = {
										58103,	-- Pride or Unit
										57900,	-- Across the Shadowlands
									},
									altQuests = { 61859 },	-- Adventurer: Nemea
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									DisablePartySync = true,
									groups = {
										follower(1271),	-- Pelodis
									},
								}),
								q(61861, {	-- Adventurer: Sika
									description = [[~L.REQUIRES_RENOWN_4517A_DESCRIPTION]],
									sourceQuests = { 57900 },	-- Across the Shadowlands
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									groups = {
										follower(1272),	-- Sika
									},
								}),
								q(57899, {	-- More Work?
									provider = { "n", 167745 },	-- Haephus
									coord = { 42.6, 53.1, ARCHONS_RISE },
									groups = {
										objective(1, {	-- 0/1 Command Table activated
											provider = { "o", 364917 },	-- Elysian Scroll
											coord = { 43.6, 42.6, ARCHONS_RISE },
										}),
									},
								}),
								q(63068, {	-- Settling Disputes
									description = [[~L.REQUIRES_RENOWN_A512A_DESCRIPTION]],
									sourceQuests = { 57899 },	-- More Work?
									altQuests = { 59674 },	-- A Friendly Rivalry
									provider = { "n", 160389 },	-- Koros
									coord = { 43.8, 40.7, ARCHONS_RISE },
									isBreadcrumb = true,
									-- TODO: is altQuests necessary or do they complete each other?
									-- quest is unavailable until you build your command table
								}),
							}),
							n(REWARDS, {
								currency(1828, {customCollect = IGNORED_VALUE}),	-- Soul Ash
								currency(MEDALLION_OF_SERVICE),
							}),
						},
					}),
				}),
			},
		}),
	}),
})));
