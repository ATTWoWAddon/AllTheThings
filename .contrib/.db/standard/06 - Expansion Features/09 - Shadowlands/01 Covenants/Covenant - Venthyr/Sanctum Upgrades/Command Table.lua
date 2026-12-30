-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_VEN" }, {
	n(VENTHYR, {
		n(SANCTUM_UPGRADES, {
			icon = 3641397,
			groups = {
				n(COMMAND_TABLE, {
					n(TIER_ONE, {
						icon = 3675495,
						groups = {
							n_TrainingFollowers({
								follower(1238),	-- Venthyr Nightblade
								follower(1246),	-- Venthyr Nightblade
								follower(1247),	-- Venthyr Nightblade
								follower(1322),	-- Venthyr Nightblade
								follower(1239),	-- Venthyr Soulcaster
								follower(1248),	-- Venthyr Soulcaster
								follower(1249),	-- Venthyr Soulcaster
								follower(1323),	-- Venthyr Soulcaster
							}),
							n(QUESTS, {
								q(59319, {	-- Advancing Our Efforts
									sourceQuests = { 63064 },	-- Sanctum Upgrade: Adventures Scouting Map
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
								}),
								q(63064, {	-- Sanctum Upgrade: Adventures Scouting Map
									provider = { "n", 172605 },	-- Foreman Flatfinger
									coord = { 55.4, 27.0, SINFALL_REACHES },
									groups = {
										objective(1, {	-- 0/1 Command Table activated
											provider = { "o", 364983 },	-- Scroll of Dark Empowerment
											coord = { 56.0, 57.3, SINFALL_REACHES },
										}),
									},
								}),
								q(61792, {	-- Adventurer: Bogdan
									description = [[~L.REQUIRES_RENOWN_346A6_DESCRIPTION]],
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1253),	-- Bogdan
									},
								}),
								q(64467, {	-- Adventurer: Chachi the Artiste
									description = [[~L.REQUIRES_RENOWN_07F42_DESCRIPTION]],
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1345),	-- Chachi the Artists
									},
								}),
								q(61789, {	-- Adventurer: Lost Sybille
									description = [[~L.REQUIRES_RENOWN_A1D44_DESCRIPTION]],
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1254),	-- Lost Sybille
									},
								}),
								q(64469, {	-- Adventurer: Lucia
									description = [[~L.REQUIRES_RENOWN_14D25_DESCRIPTION]],
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1347),	-- Lucia
									},
								}),
								q(64468, {	-- Adventurer: Madame Iza
									description = [[~L.REQUIRES_RENOWN_D6993_DESCRIPTION]],
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1346),	-- Madame Iza
									},
								}),
								q(61729, {	-- Adventurer: Rahel
									description = [[~L.REQUIRES_RENOWN_A512A_DESCRIPTION]],
									sourceQuests = { 63064 },	-- Sanctum Upgrade: Adventures Scouting Map
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1250),	-- Rahel
									},
								}),
								q(61786, {	-- Adventurer: Stonehead
									description = [[~L.REQUIRES_RENOWN_4517A_DESCRIPTION]],
									sourceQuests = { 58444 },	-- Return to Sinfall
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									-- TODO: does this also require 58327, "Snacks for Stonehead"?  (quest text references you being friends with him)
									groups = {
										follower(1251),	-- Stonehead
									},
								}),
								q(61788, {	-- Adventurer: Simone
									description = [[~L.REQUIRES_RENOWN_6F503_DESCRIPTION]],
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1252),	-- Simone
									},
								}),
								q(61790, {	-- Adventurer: Vulca
									description = [[~L.REQUIRES_RENOWN_579E3_DESCRIPTION]],
									provider = { "n", 164741 },	-- Tactician Sakaa
									coord = { 57.8, 58.6, SINFALL_REACHES },
									groups = {
										follower(1255),	-- Vulca
									},
								}),
							}),
							n(REWARDS, {
								currency(1828, {customCollect = IGNORED_VALUE}),	-- Soul Ash
							}),
						},
					}),
				}),
			},
		}),
	}),
})));
