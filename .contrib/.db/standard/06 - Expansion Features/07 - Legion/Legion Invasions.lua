-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local COMPLETE_LEGION_INVASION_WORLD_QUESTS_THEN_COMPLETE_THE_DESCRIPTION = createLocalizationString({
	readable = "Complete 4 Legion Invasion World Quests, then complete the Scenario in the respective zone",
	constant = "COMPLETE_LEGION_INVASION_WORLD_QUESTS_THEN_COMPLETE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Complete 4 Legion Invasion World Quests, then complete the Scenario in the respective zone",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成4个军团入侵世界任务，然后完成对应区域的场景战役。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures,
	expansion(EXPANSION.LEGION, {
		n(LEGION_INVASIONS, {
			description = COMPLETE_LEGION_INVASION_WORLD_QUESTS_THEN_COMPLETE_THE_DESCRIPTION,
			maps = {
				VALSHARAH,
				HIGHMOUNTAIN,
				STORMHEIM,
				AZSUNA,
				BROKEN_ISLES,	-- Stormheim Invasion Scenario
				865,	-- Stormheim Invasion Scenario: Upper Ship Floor
				866,	-- Stormheim Invasion Scenario: Lower Ship Floor
				696,	-- Stormheim (scenario)
				1642,	-- Val'sharah (Scenario)
			},
			questID = 47063,	-- Tracking Quest
			isWorldQuest = true,
			groups = {
				n(ACHIEVEMENTS, {
					ach(11544, {	-- Defender of the Broken Isles
						crit(36546),	-- Battle for Azsuna
						crit(36547),	-- Battle for Highmountain
						crit(36548),	-- Battle for Stormheim
						crit(36549),	-- Battle for Val'sharah
					}),
					ach(11240, {	-- Harbinger
						crit(33145),	-- Waterlogged Tome (Deadwind Pass - near Karazhan - Master's Cellar)
						crit(33146),	-- Fel-Ravaged Tome (Vault of the Wardens)
						crit(33147),	-- Cursed Tome (Shadowmoon Valley - D)
					}),
				}),
				n(QUESTS, {
					q(46205, {	-- A Conduit No More
						sourceQuests = { 45795 },	-- Presence of Power
						provider = { "n", 117774 },	-- Prince Farondis
						coord = { 55.1, 67.4, AZSUNA },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Speak with Prince Farondis
								provider = { "n", 117774 },	-- Prince Farondis
								coord = { 55.0, 67.4, AZSUNA },
							}),
							objective(2, {	-- 0/3 Conduit damaged
								provider = { "n", 118069 },	-- Conduit Damaged
							}),
						},
					}),
					q(45838, {	-- Assault on Azsuna
						repeatable = true,
						groups = {
							-- Blizzard links this HQT as the criteria for 'Defender of the Broken Isles' (11544)
							hqt(47193, {name = "First Completion"}),
						}
					}),
					q(45840, {	-- Assault on Highmountain
						repeatable = true,
						groups = {
							-- Blizzard links this HQT as the criteria for 'Defender of the Broken Isles' (11544)
							hqt(47194, {name = "First Completion"}),
						}
					}),
					q(45839, {	-- Assault on Stormheim
						repeatable = true,
						groups = {
							objective(2, {	-- 0/1 Meet with Vethir
								provider = { "n", 116868 },	-- Vethir
								coord = { 90.0, 11.0, STORMHEIM },
							}),
							-- Blizzard links this HQT as the criteria for 'Defender of the Broken Isles' (11544)
							hqt(47195, {name = "First Completion"}),
						}
					}),
					q(45812, {	-- Assault on Val'sharah
						repeatable = true,
						groups = {
							-- Blizzard links this HQT as the criteria for 'Defender of the Broken Isles' (11544)
							hqt(47196, {name = "First Completion"}),
						}
					}),
					q(46199, {	-- Battle for Azsuna
						sourceQuests = { 46205 },	-- A Conduit No More
						provider = { "n", 119002 },	-- Prince Farondis
						coord = { 58.4, 21.4, AZSUNA },
						repeatable = true,
						groups = {
							objective(2, {	-- 0/1 Xeritas slain
								provider = { "n", 118975 },	-- Xeritas
							}),
						},
					}),
					q(46182, {	-- Battle for Highmountain
						sourceQuests = { 45572 },	-- Holding Our Ground
						provider = { "n", 119676 },	-- Lasan Skyhorn
						coord = { 50.2, 64.4, HIGHMOUNTAIN },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Speak with Lasan Skyhorn to begin the final assault
								provider = { "n", 119676 },	-- Lasan Skyhorn <Skyhorn Chieftain>
								coord = { 50.2, 64.4, HIGHMOUNTAIN },
							}),
							objective(2, {	-- 0/1 Fel Commander Erixtol slain
								provider = { "n", 119579 },	-- Fel Commander Erixtol
								coord = { 44.8, 54.2, HIGHMOUNTAIN },
							}),
						},
					}),
					q(45856, {	-- Battle for Val'sharah
						sourceQuests = { 44789 },	-- Holding the Ramparts
						provider = { "n", 118250 },	-- Commander Jarod Shadowsong
						coord = { 44.0, 50.6, VALSHARAH },
						repeatable = true,
					}),
					q(46110, {	-- Battle for Stormheim
						sourceQuests = { 45406 },	-- The Storm's Fury
						provider = { "n", 118778 },	-- Val'kyr of Odyn
						coord = { 81.7, 7.1, STORMHEIM },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Speak with the Val'kyr of Odyn
								provider = { "n", 118778 },	-- Val'kyr of Odyn
								coord = { 81.6, 7.2, STORMHEIM },
							}),
							objective(3, {	-- 0/1 Lord Commander Alexius slain
								provider = { "n", 118840 },	-- Lord Commander Alexius
								coord = { 64.0, 60.2, STORMHEIM },
							}),
						},
					}),
					q(45572, {	-- Holding Our Ground
						sourceQuests = { 45840 },	-- Assault on Highmountain
						provider = { "n", 119944 },	-- Lasan Skyhorn
						coords = {
							{ 25.2, 22.6, 750 },	-- Thunder Totem
							{ 44.2, 57.2, HIGHMOUNTAIN },
						},
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Demons slain
								providers = {
									{ "n", 117250 },	-- Infernal Crusher
									{ "n", 117335 },	-- Felbound Magus
									{ "n", 117421 },	-- Brutal Punisher
									{ "n", 120100 },	-- Eredar Summoner
									{ "n", 117337 },	-- Battlesworn Nether-Mage
									{ "n", 120097 },	-- Twisted Nether-Mage
									{ "n", 120101 },	-- Dark Ritualist
									{ "n", 117333 },	-- Twisted Nether-Mage
									{ "n", 117338 },	-- Felbound Chaos Mage
									{ "n", 120098 },	-- Fel-touched Chaos Mage
									{ "n", 120102 },	-- Infernal Crusher
									{ "n", 117334 },	-- Eredar Summoner
								},
							}),
							objective(3, {	-- 0/3 Energy Crystal destroyed
								provider = { "n", 117533 },	-- Energy Crystal
							}),
							objective(4, {	-- 0/3 Thunder Totem Native rallied
								providers = {
									{ "n", 117251 },	-- Hellfire Infernal
									{ "n", 117286 },	-- Felwing Terror
									{ "n", 119640 },	-- Felwing Terror
									{ "n", 117473 },	-- Incinerator Vythe
								},
								coords = {
									{ 46.2, 60.4, HIGHMOUNTAIN },
									{ 44.0, 57.4, HIGHMOUNTAIN },
									{ 46.4, 59.4, HIGHMOUNTAIN },
									{ 50.2, 65.4, HIGHMOUNTAIN },
								},
							}),
						},
					}),
					q(44789, {	-- Holding the Ramparts
						sourceQuests = { 45812 },	-- Assault on Val'sharah
						provider = { "n", 118183 },	-- Commander Jarod Shadowsong
						coord = { 39.0, 51.6, VALSHARAH },
						repeatable = true,
						groups = {
							objective(2, {	-- 0/1 Ramparts reached
								provider = { "n", 118067 },	-- Ramparts
							}),
							objective(3, {	-- 0/100% Legion Forces repelled
								providers = {
									{ "n", 115656 },	-- Filthy Drudge
									{ "n", 115657 },	-- Doomsworn Overseer
									{ "n", 115658 },	-- Doomsworn Inquisitor
									{ "n", 117345 },	-- Hellfire Turret
									{ "n", 90679 },	-- Hellfire Turret
									{ "n", 117346 },	-- Hellfire Turret
									{ "n", 117310 },	-- Map
								},
							}),
							objective(4, {	-- 0/1 Reach the top of Black Rook Hold
								provider = { "n", 117311 },	-- Top of Black Rook Hold
							}),
							objective(5, {	-- 0/1 General Zeonar defeated
								provider = { "n", 115603 },	-- General Zeonar
								coord = { 40.4, 45.8, VALSHARAH },
							}),
							objective(6, {	-- 0/3 Soul Harvester slain
								provider = { "n", 115659 },	-- Soul Harvester
							}),
						},
					}),
					q(45795, {	-- Presence of Power
						sourceQuests = { 45838 },	-- Assault on Azsuna
						provider = { "n", 118942 },	-- Prince Farondis
						coord = { 56.0, 60.8, AZSUNA },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/100% Legion Forces repelled
								providers = {
									{ "n", 117736 },	-- Felguard Invader
									{ "n", 117743 },	-- Cursed Servant
									{ "n", 117735 },	-- Felblade Sentry
									{ "n", 117737 },	-- Felblade Devastator
									{ "n", 119902 },	-- Cursed Servant
									{ "n", 117649 },	-- Dreadsworn Annihilator
									{ "n", 117647 },	-- Portal-Keeper V'thaal
									{ "n", 117606 },	-- Legion Portal
									{ "n", 117648 },	-- Zor'thaduun
								},
							}),
						},
					}),
					q(45406, {	-- The Storm's Fury
						sourceQuests = { 45839 },	-- Assault on Stormheim
						provider = { "n", 116868 },	-- Vethir
						repeatable = true,
						groups = {
							objective(2, {	-- 0/100% Burning Legion Invaders defeated
								providers = {
									{ "n", 116882 },	-- Felguard Invader
									{ "n", 116850 },	-- Netherflare Infernal
									{ "n", 116883 },	-- Malicious Fiend
									{ "n", 116884 },	-- Imp Mother
									{ "n", 116899 },	-- Al'Nathris
									{ "n", 116901 },	-- Melrothar
									{ "n", 116898 },	-- Kormathras
									{ "n", 116909 },	-- Eredar Felbinder
									{ "n", 116917 },	-- Eredar Felbinder
									{ "n", 116892 },	-- Fel Cannon
									{ "n", 116885 },	-- Dread Captain
									{ "n", 116897 },	-- Wyrmtongue Cannoneer
								},
							}),
							objective(3, {	-- 0/1 Lord Commander Alexius slain
								provider = { "n", 118566 },	-- Lord Commander Alexius
								coord = { 81.8, 7.2, STORMHEIM },
							}),
							objective(4, {	-- 0/1 Command Center slain
								provider = { "n", 118953 },	-- Command Center
							}),
						},
					}),
				}),
				n(SCENARIO_COMPLETION, {
					crs = {
						118180,	-- Dread Vizier Gra'tork <Legion Commander>
						119579,	-- Fel Commander Erixtol
						118840,	-- Lord Commander Alexius
						118975,	-- Xeritas
					},
					sym = {
						SymSelector.select("LEGION_INVASIONS_WORLD_QUESTS"),
						{"pop"},	-- Push all of the groups contained to the processing layer.
						{"select", "itemID",
							147216,	-- Dauntless Hood
							147221,	-- Dauntless Choker
							147218,	-- Dauntless Spaulders
							147222,	-- Dauntless Cloak
							147213,	-- Dauntless Tunic
							147212,	-- Dauntless Bracers
							147215,	-- Dauntless Gauntlets
							147219,	-- Dauntless Girdle
							147217,	-- Dauntless Leggings
							147214,	-- Dauntless Treads
							147220,	-- Dauntless Ring
							147223,	-- Dauntless Trinket
						},
					},
					groups = {
						i(139158),	-- Battle Mace of the Niskaran Guard
						i(139163),	-- Star of Niskara
						i(138762),	-- Niskaran Morning Star
						i(139155),	-- Legion's Edge
						i(139157),	-- Dread Vanquisher's Hacker
						i(139156),	-- Argus Decapitator
						i(139159),	-- Face of Ruin
						i(139160),	-- Eredar Battle Staff
						i(139161),	-- Soulmage's Spire
						i(139162),	-- Blood Guard's Tooth
						i(139164),	-- Wrathblade
						i(139165),	-- Bloodseeker's Bulwark
						i(139166),	-- Soulstealer's Barrier
					},
				}),
				n(WORLD_QUESTS, {symselector=SymSelector.LEGION_INVASIONS_WORLD_QUESTS}),
				n(WORLD_QUESTS, {
					i(146766),	-- Nethercaller Cloak
					i(146786),	-- Vileweave Cap
					i(146791),	-- Vileweave Amice
					i(146789),	-- Vileweave Robes
					i(146792),	-- Vileweave Cuffs
					i(146787),	-- Vileweave Mitts
					i(146785),	-- Vileweave Sash
					i(146788),	-- Vileweave Leggings
					i(146790),	-- Vileweave Slippers
					i(146772),	-- Netherfiend Headgear
					i(146774),	-- Netherfiend Mantle
					i(146773),	-- Netherfiend Chestpiece
					i(146768),	-- Netherfiend Armbands
					i(146771),	-- Netherfiend Grips
					i(146775),	-- Netherfiend Belt
					i(146770),	-- Netherfiend Trousers
					i(146769),	-- Netherfiend Treads
					i(146781),	-- Ered'ruin Coif
					i(146783),	-- Ered'ruin Spaulders
					i(146784),	-- Ered'ruin Chestguard
					i(146778),	-- Ered'ruin Bracers
					i(146779),	-- Ered'ruin Gloves
					i(146777),	-- Ered'ruin Girdle
					i(146782),	-- Ered'ruin Legguards
					i(146780),	-- Ered'ruin Boots
					i(146761),	-- Xorothian Helmet
					i(146763),	-- Xorothian Pauldrons
					i(146758),	-- Xorothian Breastplate
					i(146765),	-- Xorothian Vambraces
					i(146759),	-- Xorothian Gauntlets
					i(146760),	-- Xorothian Waistplate
					i(146762),	-- Xorothian Greaves
					i(146764),	-- Xorothian Sabatons
					i(146767),	-- Portal Keeper's Seal
				}),
			},
		}),
	})
);

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(AZSUNA, {
			n(LEGION_INVASIONS, {
				timeline = { ADDED_7_2_0 },
				groups = {
					q(46964),	-- Assault Treasure - Azsuna
					q(46966),	-- Assault Treasure - Azsuna
					q(46967),	-- Assault Treasure - Azsuna
					q(46968),	-- Assault Treasure - Azsuna
					q(46969),	-- Assault Treasure - Azsuna
					q(46970),	-- Assault Treasure - Azsuna
					q(46971),	-- Assault Treasure - Azsuna
					q(46972),	-- Assault Treasure - Azsuna
					q(46973),	-- Assault Treasure - Azsuna
					q(46974),	-- Assault Treasure - Azsuna
					q(46795),	-- Ship - Azsuna - triggered after completing the criteria for "A Conduit No More" (questID 46205) and riding to Farondale
					q(47062),	-- Tracking Quest - triggered when killing Dread Vizier Gra'tork in Azsuna invasion scenario
					q(47064),	-- Tracking Quest - Azsuna - tracking quest that triggered after completing the Azsuna assault. Might really be related to Broken Shore progress tracking
				},
			}),
		}),
		m(HIGHMOUNTAIN, {
			n(LEGION_INVASIONS, {
				timeline = { ADDED_7_2_0 },
				groups = {
					q(46985),	-- Assault Treasure - Highmountain
					q(46986),	-- Assault Treasure - Highmountain
					q(46987),	-- Assault Treasure - Highmountain
					q(46988),	-- Assault Treasure - Highmountain
					q(46989),	-- Assault Treasure - Highmountain
					q(46990),	-- Assault Treasure - Highmountain - opened Small Treasure Chest in Highmountain (44.2, 40.4)
					q(46991),	-- Assault Treasure - Highmountain
					q(46992),	-- Assault Treasure - Highmountain
					q(46993),	-- Assault Treasure - Highmountain
					q(46994),	-- Assault Treasure - Highmountain
					q(46808),	-- Ship - Highmountain - triggered after killing the NPC for "Holding Our Ground" (questID 45572)
					q(47065),	-- Tracking Quest - Highmountain Invasion / Fel Commander Erixtol Kill
				},
			}),
		}),
		m(STORMHEIM, {
			n(LEGION_INVASIONS, {
				timeline = { ADDED_7_2_0 },
				groups = {
					q(46975),	-- Assault Treasure - Stormheim
					q(46976),	-- Assault Treasure - Stormheim
					q(46977),	-- Assault Treasure - Stormheim
					q(46978),	-- Assault Treasure - Stormheim
					q(46979),	-- Assault Treasure - Stormheim
					q(46980),	-- Assault Treasure - Stormheim
					q(46981),	-- Assault Treasure - Stormheim
					q(46982),	-- Assault Treasure - Stormheim
					q(46983),	-- Assault Treasure - Stormheim
					q(46984),	-- Assault Treasure - Stormheim
				},
			}),
		}),
		m(VALSHARAH, {
			n(LEGION_INVASIONS, {
				timeline = { ADDED_7_2_0 },
				groups = {
					q(46954),	-- Assault Treasure - Val'sharah
					q(46956),	-- Assault Treasure - Val'sharah
					q(46958),	-- Assault Treasure - Val'sharah
					q(46959),	-- Assault Treasure - Val'sharah
					q(46960),	-- Assault Treasure - Val'sharah
					q(46961),	-- Assault Treasure - Val'sharah
					q(46962),	-- Assault Treasure - Val'sharah
					q(46963),	-- Assault Treasure - Val'sharah
					q(46830),	-- Battlefield - Val'sharah
					q(46801),	-- Ship - Val'sharah - triggered when turning in "Holding the Ramparts" (questID 44789) during Azsuna assault
					q(46819),	-- Wrecked Cart - Val'sharah
				},
			}),
		}),
	}),
	n(LEGION_INVASIONS, {
		timeline = { ADDED_7_2_0 },
		groups = {
			q(47185),	-- Invasion Boss Weekly Bonus
		},
	}),
}));
