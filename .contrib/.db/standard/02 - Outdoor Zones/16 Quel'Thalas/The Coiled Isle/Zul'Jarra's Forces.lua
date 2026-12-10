---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_COILED_ISLE, {
	n(FACTIONS, {
		header(HEADERS.Faction, FACTION_ZULJARRAS_FORCES, {
			icon = 7903180,
			groups = {
				faction(FACTION_ZULJARRAS_FORCES),
				n(ACHIEVEMENTS, {
					ach(63838, {	-- Zul'jarra's Forces Champion
						minReputation = { FACTION_ZULJARRAS_FORCES, 20 },	-- Zul'Jarra's Forces, Renown 20
					}),
				}),
				title(778, {	-- <Name>, Hash'ura of Zul'jarra
					minReputation = { FACTION_ZULJARRAS_FORCES, 20 },	-- Zul'Jarra's Forces, Renown 20
				}),
				n(QUESTS, sharedData({
					provider = { "n", 268228 },	-- Jan'sari the Watchful <Renown Quartermaster>
					coord = { 58.8, 45.0, MAP.MIDNIGHT.THE_COILED_ISLE },
				}, bubbleDownRep(FACTION_ZULJARRAS_FORCES, {
					{		-- RENOWN 1 --
					}, {	-- RENOWN 2 --
						q(97382, {
							i(276642),	-- Corroded Cursebreaker's Bracers
							i(276644),	-- Corroded Cursebreaker's Cuffs
							i(276641),	-- Corroded Cursebreaker's Vambraces
							i(276643),	-- Corroded Cursebreaker's Wristwraps
						}),
					}, {	-- RENOWN 3 --
					}, {	-- RENOWN 4 --
					}, {	-- RENOWN 5 --
					}, {	-- RENOWN 6 --
						q(97670),	-- A Handful of Voidlight Marl
					}, {	-- RENOWN 7 --
					}, {	-- RENOWN 8 --
						q(97383, {	-- Spirit Corrosion
							objective(1, {	-- 0/1 Corrosive Relic (Provided)
								provider = { "i", 278048 },	-- Corrosive Relic (Provided)
							}),
						}),
					}, {	-- RENOWN 9 --
						q(97141, {	-- Spoils of the Vaults
							i(276532),	-- Cursebreaker's Bracers
							i(276534),	-- Cursebreaker's Cuffs
							i(276531),	-- Cursebreaker's Vambraces
							i(276533),	-- Cursebreaker's Wristwraps
						}),
					}, {	-- RENOWN 10 --
						q(96267, {	-- Ancestral Gems (Day 1)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							groups = {
								objective(1, {	-- 0/30 Ritual Gem
									providers = {
										{ "i", 273303 },	-- Ritual Gem
										{ "o", 651045 },	-- Reliquary Stash
										{ "o", 651085 },	-- Ritual Gem
									},
									coords = {
										{ 39.9, 13.7, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
										{ 46.4, 9.7, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
									},
									crs = {
										262772,	-- Jarza the Cursed
										264392,	-- Shadowblade of Nek'zali
									},
								}),
								objective(2, {	-- 0/1 Warded Key
									provider = { "i", 274416 },	-- Warded Key
									crs = {
										261376,	-- Soulcoiler Revenant
										261404,	-- Risen Sycophant
										261405,	-- Risen Watcher
									},
								}),
								o(652477, {	-- Warded Lockbox
									questID = 96436,
									coord = { 78.4, 72.9, 2638 },	-- Profaned Mausoleum
									cost = { { "i", 274416, 1 } },	-- 1x Warded Key (QI!)
									isWeekly = true,
									groups = { i(273303) },	-- Ritual Gem
								}),
								o_repeated({
									i(273303),	-- Ritual Gem
									o(651045),	-- Reliquary Stash
									o(651047),	-- Reliquary Stash
									o(651085),	-- Ritual Gem
								}),
							},
						}),
						q(96276, {	-- Dark Charms (Day 2)
							sourceQuest = 96267,	-- Ancestral Gems (Day 1)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
						}),
						q(96273, {	-- A Balance Paid in Blood (Day 3)
							sourceQuest = 96276,	-- Dark Charms (Day 2)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
						}),
						q(96275, {	-- Wading In (Day 4)
							sourceQuest = 96273,	-- A Balance Paid in Blood (Day 3)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							groups = {
								objective(1, {	-- 0/8 Spirit Guardians placed
									provider = { "n", 264747 },	-- Spirit Protector
								}),
							},
						}),
						q(96271, {	-- Cursed Existence (Day 5)
							sourceQuest = 96275,	-- Wading In (Day 4)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							groups = {
								objective(1, {	-- 0/1 Jarza the Cursed slain
									provider = { "n", 262772 },	-- Jarza the Cursed
									coord = { 58.2, 46.1, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(2, {	-- 0/1 Venom Revenant Zal'kir slain
									provider = { "n", 264393 },	-- Venom Revenant Zal'kir
									coord = { 35.9, 30.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(3, {	-- 0/1 Min'zu the Fangbound slain
									provider = { "n", 264351 },	-- Min'zu the Fangbound
									coord = { 45.6, 2.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(4, {	-- 0/1 Coil-Cursed Vok'tara slain
									provider = { "n", 264377 },	-- Coil-Cursed Vok'tara
									coord = { 54.7, 16.7, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(5, {	-- 0/1 Shadowblade of Nek'zali slain
									provider = { "n", 264392 },	-- Shadowblade of Nek'zali
									coord = { 41.3, 13.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(6, {	-- 0/10 Nek'zali's Ensnared slain
									providers = {
										{ "n", 262765 },	-- Nek'zali's Ensnared
										{ "n", 263672 },	-- Lost Sycophant
										{ "n", 263748 },	-- Nek'zali's Ensnared
									},
									coords = {
										{ 42.9, 10.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
										{ 59.2, 32.3, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
										{ 58.4, 32.5, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
									},
								}),
							},
						}),
						q(96305, {	-- The Innocent Essence (Day 6)
							sourceQuest = 96271,	-- Cursed Existence (Day 5)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							g = { i(273838) },	-- Spirit of Tok'jara (MOUNT!)
							groups = {
								objective(2, {	-- 0/15 Essence of Tok'jara recovered
									provider = { "n", 264799 },	-- Essence of Tok'jara
								}),
							},
						}),
						q(96349, {	-- Ancestral Gems (Daily)
							sourceQuest = 96305,	-- The Innocent Essence (Day 6)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							isDaily = true,
							groups = {
								objective(1, {	-- 0/30 Ritual Gem
									providers = {
										{ "i", 273303 },	-- Ritual Gem
										{ "o", 651045 },	-- Reliquary Stash
										{ "o", 651085 },	-- Ritual Gem
									},
									coords = {
										{ 39.9, 13.7, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
										{ 46.4, 9.7, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
									},
									crs = {
										262772,	-- Jarza the Cursed
										264392,	-- Shadowblade of Nek'zali
									},
								}),
							},
						}),
						q(96352, {	-- Dark Charms (Daily)
							sourceQuest = 96305,	-- The Innocent Essence (Day 6)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							isDaily = true,
						}),
						q(96354, {	-- A Balance Paid in Blood (Daily)
							sourceQuest = 96305,	-- The Innocent Essence (Day 6)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							isDaily = true,
						}),
						q(96360, {	-- Wading In (Daily)
							sourceQuest = 96305,	-- The Innocent Essence (Day 6)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							isDaily = true,
							groups = {
								objective(1, {	-- 0/8 Spirit Guardians placed
									provider = { "n", 264747 },	-- Spirit Protector
								}),
							},
						}),
						q(96361, {	-- Cursed Existence (Daily)
							sourceQuest = 96305,	-- The Innocent Essence (Day 6)
							qg = 264611,	-- Du'gal
							coord = { 50.6, 63.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
							isDaily = true,
							groups = {
								objective(1, {	-- 0/1 Jarza the Cursed slain
									provider = { "n", 262772 },	-- Jarza the Cursed
									coord = { 58.2, 46.1, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(2, {	-- 0/1 Venom Revenant Zal'kir slain
									provider = { "n", 264393 },	-- Venom Revenant Zal'kir
									coord = { 35.9, 30.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(3, {	-- 0/1 Min'zu the Fangbound slain
									provider = { "n", 264351 },	-- Min'zu the Fangbound
									coord = { 45.6, 2.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(4, {	-- 0/1 Coil-Cursed Vok'tara slain
									provider = { "n", 264377 },	-- Coil-Cursed Vok'tara
									coord = { 54.7, 16.7, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(5, {	-- 0/1 Shadowblade of Nek'zali slain
									provider = { "n", 264392 },	-- Shadowblade of Nek'zali
									coord = { 41.3, 13.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
								}),
								objective(6, {	-- 0/10 Nek'zali's Ensnared slain
									providers = {
										{ "n", 262765 },	-- Nek'zali's Ensnared
										{ "n", 263672 },	-- Lost Sycophant
										{ "n", 263748 },	-- Nek'zali's Ensnared
									},
									coords = {
										{ 42.9, 10.4, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
										{ 59.2, 32.3, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
										{ 58.4, 32.5, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
									},
								}),
							},
						}),
					}, {	-- RENOWN 11 --
					}, {	-- RENOWN 12 --
						q(97672),	-- A Cluster of Voidlight Marl
					}, {	-- RENOWN 13 --
					}, {	-- RENOWN 14 --
						q(97384, {	-- More Spirit Corrosion
							groups = {
								objective(1, {	-- 0/1 Corrosive Bijou (Provided)
									provider = { "i", 278050 },	-- Corrosive Bijou (Provided)
								}),
							},
						}),
					}, {	-- RENOWN 15 --
					}, {	-- RENOWN 16 --
					}, {	-- RENOWN 17 --
					}, {	-- RENOWN 18 --
						q(97673),	-- A Trove of Voidlight Marl
					}, {	-- RENOWN 19 --
					}, {	-- RENOWN 20 --
						------ Paragon ------
						q(93798, {	-- Renowned with Zul'jarra's Forces
							isRepeatable = true,
							groups = { i(276624) },	-- Overflowing Hash'ura Trove
						}),
					},
				}))),
				n(VENDORS, {
					n(268228, {	-- Jan'sari the Watchful <Renown Quartermaster>
						coord = { 58.8, 45.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						groups = bubbleDownRep(FACTION_ZULJARRAS_FORCES, {
							{	-- RENOWN 1 --
							}, {	-- RENOWN 2 --
								i(276249, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Cloak of the Hash'ura (COSMETIC!)
							}, {	-- RENOWN 3 --
								i(263316, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Amani Storage Crate (DECOR!)
								i(249765, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Amani Supply Sack (DECOR!)
								i(264331, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Amani Wayfarer's Torch (DECOR!)
							}, {	-- RENOWN 4 --
							}, {	-- RENOWN 5 --
								i(275310, { cost = { { "c", ARTISAN_MOXIE.ENCHANTING, 150 } } }),	-- Formula: Keen Hex Mask (RECIPE!)
								i(273073, { cost = { { "c", ARTISAN_MOXIE.ENCHANTING, 150 } } }),	-- Formula: Rite of the Hash'ey (RECIPE!)
								i(275332, { cost = { { "c", ARTISAN_MOXIE.LEATHERWORKING, 150 } } }),	-- Pattern: Flat Snakeskin Canopy (RECIPE!)
								i(275304, { cost = { { "c", ARTISAN_MOXIE.BLACKSMITHING, 150 } } }),	-- Plans: Amani Forgemaster's Workbench (RECIPE!)
								i(271885, { cost = { { "c", ARTISAN_MOXIE.ALCHEMY, 150 } } }),	-- Recipe: Concentrated Silvermoon Health Potion (RECIPE!)
								i(275300, { cost = { { "c", VOIDLIGHT_MARL, 1500 } } }),	-- Recipe: Loa's Gathering (RECIPE!)
								i(277820, { cost = { { "c", VOIDLIGHT_MARL, 1500 } } }),	-- Recipe: Ula'tek Snakehead Lure (RECIPE!)
								i(275316, { cost = { { "c", ARTISAN_MOXIE.ENGINEERING, 150 } } }),	-- Schematic: Coiled Hookshot (RECIPE!)
								i(277967, { cost = { { "c", ARTISAN_MOXIE.INSCRIPTION, 150 } } }),	-- Technique: Contract: Zul'jarra's Forces (RECIPE!)
								i(272196, { cost = { { "c", ARTISAN_MOXIE.INSCRIPTION, 150 } } }),	-- Technique: Vantus Rune: Tides (RECIPE!)
							}, {	-- RENOWN 6 --
								i(274500, {	-- Demystifyin': Alchemy (CI!)
									requireSkill = ALCHEMY,
									cost = {
										{ "c", ARTISAN_MOXIE.ALCHEMY, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274515, {	-- Demystifyin': Blacksmithing (CI!)
									requireSkill = BLACKSMITHING,
									cost = {
										{ "c", ARTISAN_MOXIE.BLACKSMITHING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274511, {	-- Demystifyin': Enchanting (CI!)
									requireSkill = ENCHANTING,
									cost = {
										{ "c", ARTISAN_MOXIE.ENCHANTING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274516, {	-- Demystifyin': Engineering (CI!)
									requireSkill = ENGINEERING,
									cost = {
										{ "c", ARTISAN_MOXIE.ENGINEERING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274513, {	-- Demystifyin': Herbalism (CI!)
									requireSkill = HERBALISM,
									cost = {
										{ "c", ARTISAN_MOXIE.HERBALISM, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274514, {	-- Demystifyin': Inscription (CI!)
									requireSkill = INSCRIPTION,
									cost = {
										{ "c", ARTISAN_MOXIE.INSCRIPTION, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274510, {	-- Demystifyin': Jewelcrafting (CI!)
									requireSkill = JEWELCRAFTING,
									cost = {
										{ "c", ARTISAN_MOXIE.JEWELCRAFTING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274507, {	-- Demystifyin': Leatherworking (CI!)
									requireSkill = LEATHERWORKING,
									cost = {
										{ "c", ARTISAN_MOXIE.LEATHERWORKING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274509, {	-- Demystifyin': Mining (CI!)
									requireSkill = MINING,
									cost = {
										{ "c", ARTISAN_MOXIE.MINING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274508, {	-- Demystifyin': Skinning (CI!)
									requireSkill = SKINNING,
									cost = {
										{ "c", ARTISAN_MOXIE.SKINNING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
								i(274512, {	-- Demystifyin': Tailoring (CI!)
									requireSkill = TAILORING,
									cost = {
										{ "c", ARTISAN_MOXIE.TAILORING, 75 },
										{ "c", VOIDLIGHT_MARL, 750 },
									},
								}),
							}, {	-- RENOWN 7 --
								i(269779, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Fanged Scaleskin Pouch (DECOR!)
								i(269778, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Stitched Blisterfang Bag (DECOR!)
								i(277280, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Vilescar Weapon Rack (DECOR!)
							}, {	-- RENOWN 8 --
							}, {	-- RENOWN 9 --
							}, {	-- RENOWN 10 --
								i(276250, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Tabard of the Hash'ura
							}, {	-- RENOWN 11 --
								i(277275, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Charmed Blisterfang Urn (DECOR!)
								i(277273, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Cracked Vilescar Urn (DECOR!)
								i(277271, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Wrapped Scaleskin Urn (DECOR!)
							}, {	-- RENOWN 12 --
								i(276248, { cost = { { "c", VOIDLIGHT_MARL, 2500 } } }),	-- Snek'zali (PET!)
							}, {	-- RENOWN 13 --
								i(276925, { cost = { { "c", VOIDLIGHT_MARL, 4000 } } }),	-- Idol of Ula'tek (TOY!)
							}, {	-- RENOWN 14 --
							}, {	-- RENOWN 15 --
								i(276459, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Amani Ritual Candles (DECOR!)
								i(264271, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Amani Ritual Totem (DECOR!)
								i(276457, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Amani Worship Candle (DECOR!)
								iensemble(276841, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Arsenal: Armaments of the Loa (COSMETIC!)
							}, {	-- RENOWN 16 --
								i(276251, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Shoulderguards of the Hash'ura (COSMETIC!)
							}, {	-- RENOWN 17 --
								i(276802, { cost = { { "c", VOIDLIGHT_MARL, 6000 } } }),	-- Indigo Coiled Horror (MOUNT!)
							}, {	-- RENOWN 18 --
								i(271177, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Opened Serpentine Reliquary (DECOR!)
								i(277323, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Sealed Serpentine Reliquary (DECOR!)
								i(267377, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Ula'tek Ritual Monolith (DECOR!)
								iensemble(276608, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Battlegear of Halazzi's Chosen (COSMETIC!)
								iensemble(276609, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Chainmail of Jan'alai's Chosen (COSMETIC!)
								iensemble(276607, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Vestments of Akil'zon's Chosen (COSMETIC!)
								iensemble(276610, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Warplate of Nalorakk's Chosen (COSMETIC!)
							}, {	-- RENOWN 19 --
								i(276551, { cost = { { "c", VOIDLIGHT_MARL, 8000 } } }),	-- Violet-Backed Skyfang (MOUNT!)
							}, {	-- RENOWN 20 --
								i(277326, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Axe of Akil'zon (COSMETIC!)
								i(277327, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Mantle of Nalorakk (COSMETIC!)
							},
						}),
					}),
				}),
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.THE_COILED_ISLE, {
			timeline = { ADDED_12_1_0 },
			groups = {
				n(QUESTS, {
					q(96363),	-- Hidden Tracking for Renown 10 Mount Questline
				}),
			},
		}),
	}),
}));
