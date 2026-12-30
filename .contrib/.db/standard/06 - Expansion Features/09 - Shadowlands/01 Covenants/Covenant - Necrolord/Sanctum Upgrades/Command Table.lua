-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_NEC" }, {
	n(NECROLORD, {
		n(SANCTUM_UPGRADES, {
			icon = 3641396,
			groups = {
				n(COMMAND_TABLE, {
					n(TIER_ONE, {
						icon = 3675495,
						groups = {
							n_TrainingFollowers({
								follower(1243),	-- Maldraxxus Plaguesinger
								follower(1314),	-- Maldraxxus Plaguesinger
								follower(1315),	-- Maldraxxus Plaguesinger
								follower(1324),	-- Maldraxxus Plaguesinger
								follower(1242),	-- Maldraxxus Shock Trooper
								follower(1312),	-- Maldraxxus Shock Trooper
								follower(1313),	-- Maldraxxus Shock Trooper
								follower(1321),	-- Maldraxxus Shock Trooper
							}),
							n(QUESTS, {
								q(64465, {	-- Adventurer: Enceladus
									description = [[~L.REQUIRES_RENOWN_D6993_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1335),	-- Enceladus
									},
								}),
								q(64466, {	-- Adventurer: Deathfang
									description = [[~L.REQUIRES_RENOWN_14D25_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1336),	-- Deathfang
									},
								}),
								q(62312, {	-- Adventurer: Gunn Gorgebone
									description = [[~L.REQUIRES_RENOWN_4517A_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1301),	-- Gunn Gorgebone
									},
								}),
								q(62314, {	-- Adventurer: Khaliiq
									description = [[~L.REQUIRES_RENOWN_A1D44_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1303),	-- Khaliiq
									},
								}),
								q(64464, {	-- Adventurer: Lyra Hailstorm
									description = [[~L.REQUIRES_RENOWN_07F42_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1334),	-- Lyra Hailstorm
									},
								}),
								q(62315, {	-- Adventurer: Plaguey
									description = [[~L.REQUIRES_RENOWN_579E3_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1304),	-- Plaguey
									},
								}),
								q(62316, {	-- Adventurer: Rathan
									description = [[~L.REQUIRES_RENOWN_346A6_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1305),	-- Rathan
									},
								}),
								q(62313, {	-- Adventurer: Rencissa the Dynamo
									description = [[~L.REQUIRES_RENOWN_6F503_DESCRIPTION]],
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1302),	-- Rencissa the Dynamo
									},
								}),
								q(62309, {	-- Adventurer: Secutor Mevix
									description = [[~L.REQUIRES_RENOWN_A512A_DESCRIPTION]],
									sourceQuests = { 59603 },	-- In Shadowlands Service
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
									groups = {
										follower(1300),	-- Secutor Mevix
									},
								}),
								q(59603, {	-- In Shadowlands Service
									sourceQuests = { 63054 },	-- Strength in Numbers
									provider = { "n", 165321 },	-- Merick Feldscar
									coord = { 38.8, 48.2, SEAT_OF_THE_PRIMUS },
								}),
								q(63054, {	-- Strength in Numbers
									provider = { "n", 161909 },	-- Arkadia Moa
									coord = { 52.4, 38.4, SEAT_OF_THE_PRIMUS },
									groups = {
										objective(1, {	-- 0/1 Command Table activated
											provider = { "o", 364975 },	-- Prime Scroll
											coord = { 41.5, 46.3, SEAT_OF_THE_PRIMUS },
										}),
									},
								}),
							}),
							n(REWARDS, {
								currency(1828, {customCollect = IGNORED_VALUE}),	-- Soul Ash
								i(183744),	-- Superior Parts
							}),
						},
					}),
				}),
			},
		}),
	}),
})));
