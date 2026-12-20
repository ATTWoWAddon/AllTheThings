---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(NAZJATAR, {
	timeline = { ADDED_8_2_0 },
	groups = {
		n(WORLD_QUESTS, {
			n(QUESTS, sharedData({
				isWorldQuest = true,
			},{
				q(56036, {	-- A Steamy Situation
					i(168666),	-- Hefty Glimmershell (QI!)
				}),
				q(55970),	-- Attrition
				q(55893),	-- Azanz, the Slitherblade
				q(57334),	-- Cave of Murlocs
				q(55891),	-- Champion Aldrantiss, Defender of Her Kingdom
				q(55887),	-- Champion Alzana, Arrow of Thunder
				q(55892),	-- Champion Eldanar, Shield of Her Glory
				q(55889),	-- Champion Kyx'zhul the Deepspeaker
				q(55888),	-- Champion Qalina, Spear of Ice
				q(55890),	-- Champion Vyz'olgo the Mind-Taker
				petbattle(q(56382)),	-- Chomp
				q(57353, {	-- Deepcoil Cleansing
					objective(1, {	-- 0/10 Voidtinged Substance
						provider = { "i", 171257 },	-- Voidtinged Substance
					}),
				}),
				q(55973, {	-- Deepcoil Experiments
					objective(1, {	-- 0/20 Void-touched Egg transported
						provider = { "i", 168634 },	-- Telemancy Beacon
					}),
					i(168634),	-- Telemancy Beacon (QI!)
				}),
				q(57338),	-- Depopulation Effort
				q(56032),	-- Dirty Dozen
				petbattle(q(56386)),	-- Elderspawn of Nalaada
				q(57340, {	-- Fathom Ray Feast
					objective(1, {	-- 0/8 Fathom Ray Meat
						providers = {
							{ "i", 171254 },	-- Fathom Ray Meat
							{ "o", 327408 },	-- Memory Pylon
						},
						coord = { 67.4, 47.3, NAZJATAR },
						crs = {
							145967,	-- Fathom Ray
							150373,	-- Bloated Sky Ray
							150376,	-- Coral Skate
							150696,	-- Fathom Ray Broodkeeper
						},
					}),
				}),
				petbattle(q(56391)),	-- Frenzied Knifefang
				q(55895),	-- Frozen Winds of Zhiela
				petbattle(q(56392)),	-- Giant Opaline Conch
				q(56041),	-- Give 'Em Shell
				q(55997),	-- Hungry Hungry Hydras
				q(55884),	-- Infestation of Madness
				q(56121),	-- Jumping Jellies
				q(55900),	-- Kassar, Wielder of Dark Blades
				petbattle(q(56389)),	-- Kelpstone
				q(56023),	-- Leylocked Chest
				q(56024),	-- Leylocked Chest
				q(56025),	-- Leylocked Chest
				petbattle(q(56388)),	-- Mindshackle
				q(57335),	-- Murloc Mayhem
				q(57354, {	-- Overdue
					objective(1, {	-- 0/8 Shirakess Grimoire
						provider = { "i", 171262 },	-- Shirakess Grimoire
						crs = {
							145323,	-- Shirakess Enthraller
							145333,	-- Shirakess Apprentice
							149004,	-- Shirakess Overseer
							152724,	-- Shirakess Subjugator
							152822,	-- Broken Blackfin
							152827,	-- Shirakess Voidreaver
							153843,	-- Shirakess Voidtwister
						},
					}),
				}),
				petbattle(q(56385)),	-- Pearlhusk Crawler
				petbattle(q(56381)),	-- Prince Wiggletail
				q(57336),	-- Putting the Past to Rest
				petbattle(q(56387)),	-- Ravenous Scalespawn
				q(56003, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56006, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56007, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56008, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56009, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56010, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56011, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56012, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56013, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56014, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56015, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56016, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56017, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56018, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56019, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56020, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56021, {	-- Runelocked Chest
					sourceQuests = { 56248 },	-- Treasure Tale
				}),
				q(56022),	-- Runelocked Chest
				q(57331, {	-- Salvage Operations
					groups = {
						objective(1, {	-- 0/8 Battered Supplies
							providers = {
								{ "i", 167079 },	-- Battered Supplies
								{ "o", 322358 },	-- Waterlogged Alliance Crate
							},
						}),
					},
				}),
				petbattle(q(56384)),	-- Shadowspike Lurker
				petbattle(q(56383)),	-- Silence
				q(55899),	-- Starseeker of the Shirakess
				q(55897),	-- Szun, Breaker of Slaves
				q(55898),	-- Tempest-Speaker Shalan'ali
				q(57333, {	-- Terrace Terrors
					groups = {
						objective(1, {	-- 0/12 Naga slain
							providers = {
								{ "n", 145323 },	-- Shirakess Enthraller
								{ "n", 145328 },	-- Zanj'ir Brawler
								{ "n", 150263 },	-- Nazjarine Vanguard
								{ "n", 150540 },	-- Naga Tidesiren
								{ "n", 151775 },	-- Imperial Shaper
								{ "n", 152151 },	-- Shirakess Speaker
								{ "n", 152827 },	-- Shirakess Voidreaver
								{ "n", 152884 },	-- Zanj'ir Trapper
								{ "n", 152916 },	-- Azsh'ari Wavebreaker
								{ "n", 152921 },	-- Azsh'ari Tempest
								{ "n", 153078 },	-- Hand of Azshara <Azshara's Royal Guard>
								{ "n", 153298 },	-- REUSE
							},
						}),
						objective(2, {	-- 0/10 Zanj'ir Armaments
							providers = {
								{ "i", 171250 },	-- Zanj'ir Armaments
								{ "o", 334751 },	-- Zanj'ir Weapon Rack
							},
						}),
					},
				}),
				q(56048),	-- The Drowned Oracles
				q(55982),	-- The Lords of Water
				q(55886),	-- The Zanj'ir Brutalizer
				q(57330),	-- Time for Revenge
				q(56078),	-- Time to Krill
				q(55896),	-- Undana, Chilling Assassin
				petbattle(q(56390)),	-- Voltgorger
				q(56795, {	-- Work Order: Abyssal-Fried Rissole (A)
					requireSkill = COOKING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Abyssal-Fried Rissole
							provider = { "i", 168311 },	-- Abyssal-Fried Rissole
						}),
						i(168332),	-- Recipe: Abyssal-Fried Rissole [Rank 3] (RECIPE!)
					},
				}),
				q(56800, {	-- Work Order: Abyssal-Fried Rissole (H)
					requireSkill = COOKING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Abyssal-Fried Rissole
							provider = { "i", 168311 },	-- Abyssal-Fried Rissole
						}),
						i(168332),	-- Recipe: Abyssal-Fried Rissole [Rank 3] (RECIPE!)
					},
				}),
				q(56794, {	-- Work Order: Baked Port Tato (A)
					requireSkill = COOKING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Baked Port Tato
							provider = { "i", 168313 },	-- Baked Port Tato
						}),
						i(168331),	-- Recipe: Baked Port Tato [Rank 3] (RECIPE!)
					},
				}),
				q(56801, {	-- Work Order: Baked Port Tato (H)
					requireSkill = COOKING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Baked Port Tato
							provider = { "i", 168313 },	-- Baked Port Tato
						}),
						i(168331),	-- Recipe: Baked Port Tato [Rank 3] (RECIPE!)
					},
				}),
				q(56797, {	-- Work Order: Bil'Tong (A)
					requireSkill = COOKING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Bil'Tong
							provider = { "i", 168314 },	-- Bil'Tong
						}),
						i(168333),	-- Recipe: Bil'Tong [Rank 3] (RECIPE!)
					},
				}),
				q(56798, {	-- Work Order: Bil'Tong (H)
					requireSkill = COOKING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Bil'Tong
							provider = { "i", 168314 },	-- Bil'Tong
						}),
						i(168333),	-- Recipe: Bil'Tong [Rank 3] (RECIPE!)
					},
				}),
				q(56826, {	-- Work Order: Enchant Weapon - Force Multiplier (A)
					requireSkill = ENCHANTING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Force Multiplier
							provider = { "i", 168596 },	-- Enchant Weapon - Force Multiplier
						}),
						i(169535),	-- Formula: Force Multiplier [Rank 3] (RECIPE!)
					},
				}),
				q(56820, {	-- Work Order: Enchant Weapon - Force Multiplier (H)
					requireSkill = ENCHANTING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Force Multiplier
							provider = { "i", 168596 },	-- Enchant Weapon - Force Multiplier
						}),
						i(169535),	-- Formula: Force Multiplier [Rank 3] (RECIPE!)
					},
				}),
				q(56824, {	-- Work Order: Enchant Weapon - Machinist's Brilliance (A)
					requireSkill = ENCHANTING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Machinist's Brilliance
							provider = { "i", 168593 },	-- Enchant Weapon - Machinist's Brilliance
						}),
						i(169534),	-- Formula: Machinist's Brilliance [Rank 3] (RECIPE!)
					},
				}),
				q(56821, {	-- Work Order: Enchant Weapon - Machinist's Brilliance (H)
					requireSkill = ENCHANTING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Machinist's Brilliance
							provider = { "i", 168593 },	-- Enchant Weapon - Machinist's Brilliance
						}),
						i(169534),	-- Formula: Machinist's Brilliance [Rank 3] (RECIPE!)
					},
				}),
				q(56827, {	-- Work Order: Enchant Weapon - Naga Hide (A)
					requireSkill = ENCHANTING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Naga Hide
							provider = { "i", 168598 },	-- Enchant Weapon - Naga Hide
						}),
						i(170213),	-- Formula: Naga Hide [Rank 3] (RECIPE!)
					},
				}),
				q(56818, {	-- Work Order: Enchant Weapon - Naga Hide (H)
					requireSkill = ENCHANTING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Naga Hide
							provider = { "i", 168598 },	-- Enchant Weapon - Naga Hide
						}),
						i(170213),	-- Formula: Naga Hide [Rank 3] (RECIPE!)
					},
				}),
				q(56825, {	-- Work Order: Enchant Weapon - Oceanic Restoration (A)
					requireSkill = ENCHANTING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Oceanic Restoration
							provider = { "i", 168592 },	-- Enchant Weapon - Oceanic Restoration
						}),
						i(169536),	-- Formula: Oceanic Restoration [Rank 3] (RECIPE!)
					},
				}),
				q(56819, {	-- Work Order: Enchant Weapon - Oceanic Restoration (H)
					requireSkill = ENCHANTING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Enchant Weapon - Oceanic Restoration
							provider = { "i", 168592 },	-- Enchant Weapon - Oceanic Restoration
						}),
						i(169536),	-- Formula: Oceanic Restoration [Rank 3] (RECIPE!)
					},
				}),
				q(56767, {	-- Work Order: Greater Flask of Endless Fathoms (A)
					requireSkill = ALCHEMY,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of Endless Fathoms
							provider = { "i", 168652 },	-- Greater Flask of Endless Fathoms
						}),
						i(169501),	-- Recipe: Greater Flask of Endless Fathoms [Rank 3] (RECIPE!)
					}
				}),
				q(56772, {	-- Work Order: Greater Flask of Endless Fathoms (H)
					requireSkill = ALCHEMY,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of Endless Fathoms
							provider = { "i", 168652 },	-- Greater Flask of Endless Fathoms
						}),
						i(169501),	-- Recipe: Greater Flask of Endless Fathoms [Rank 3] (RECIPE!)
					}
				}),
				q(56570, {	-- Work Order: Greater Flask of the Currents (A)
					requireSkill = ALCHEMY,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of the Currents
							provider = { "i", 168651 },	-- Greater Flask of the Currents
						}),
						i(169500),	-- Recipe: Greater Flask of the Currents [Rank 3] (RECIPE!)
					}
				}),
				q(56770, {	-- Work Order: Greater Flask of the Currents (H)
					requireSkill = ALCHEMY,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of the Currents
							provider = { "i", 168651 },	-- Greater Flask of the Currents
						}),
						i(169500),	-- Recipe: Greater Flask of the Currents [Rank 3] (RECIPE!)
					}
				}),
				q(56768, {	-- Work Order: Greater Flask of the Undertow (A)
					requireSkill = ALCHEMY,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of the Undertow
							provider = { "i", 168654 },	-- Greater Flask of the Undertow
						}),
						i(169503),	-- Recipe: Greater Flask of the Undertow [Rank 3] (RECIPE!)
					}
				}),
				q(56774, {	-- Work Order: Greater Flask of the Undertow (H)
					requireSkill = ALCHEMY,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of the Undertow
							provider = { "i", 168654 },	-- Greater Flask of the Undertow
						}),
						i(169503),	-- Recipe: Greater Flask of the Undertow [Rank 3] (RECIPE!)
					}
				}),
				q(56769, {	-- Work Order: Greater Flask of the Vast Horizon (A)
					requireSkill = ALCHEMY,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of the Vast Horizon
							provider = { "i", 168653 },	-- Greater Flask of the Vast Horizon
						}),
						i(169502),	-- Recipe: Greater Flask of the Vast Horizon [Rank 3] (RECIPE!)
					}
				}),
				q(56773, {	-- Work Order: Greater Flask of the Vast Horizon (h)
					requireSkill = ALCHEMY,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/2 Greater Flask of the Vast Horizon
							provider = { "i", 168653 },	-- Greater Flask of the Vast Horizon
						}),
						i(169502),	-- Recipe: Greater Flask of the Vast Horizon [Rank 3] (RECIPE!)
					}
				}),
				q(56796, {	-- Work Order: Fragrant Kakavia (A)
					requireSkill = COOKING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Fragrant Kakavia
							provider = { "i", 168312 },	-- Fragrant Kakavia
						}),
						i(168334),	-- Recipe: Fragrant Kakavia [Rank 3] (RECIPE!)
					},
				}),
				q(56799, {	-- Work Order: Fragrant Kakavia (H)
					requireSkill = COOKING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Fragrant Kakavia
							provider = { "i", 168312 },	-- Fragrant Kakavia
						}),
						i(168334),	-- Recipe: Fragrant Kakavia [Rank 3] (RECIPE!)
					},
				}),
				q(56793, {	-- Work Order: Mech-Dowel's "Big Mech" (A)
					requireSkill = COOKING,
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Mech-Dowel's "Big Mech"
							provider = { "i", 168310 },	-- Mech-Dowel's "Big Mech"
						}),
						i(168330),	-- Recipe: Mech-Dowel's "Big Mech" [Rank 3] (RECIPE!)
					},
				}),
				q(56802, {	-- Work Order: Mech-Dowel's "Big Mech" (H)
					requireSkill = COOKING,
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Mech-Dowel's "Big Mech"
							provider = { "i", 168310 },	-- Mech-Dowel's "Big Mech"
						}),
						i(168330),	-- Recipe: Mech-Dowel's "Big Mech" [Rank 3] (RECIPE!)
					},
				}),
				q(55894),	-- Zoko, Her Iron Defender
			})),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(NAZJATAR, {
		timeline = { ADDED_8_2_0 },
		groups = {
			n(WORLD_QUESTS, {
				q(57167),	-- Killed Vyz'olgo the Mind-Taker. Probably related to a daily loot flag from the lieutenants
				q(57166),	-- triggered when completing #55891, "Champion Aldrantiss, Defender of Her Kingdom," in nazjatar
				q(57165),	-- triggered when completing #55892, "Champion Eldanar, Shield of Her Glory," in nazjatar
				q(57168),	-- triggered when completing #55889, "Champion Kyx'zhul the Deepspeaker," in nazjatar
				q(57170),	-- triggered when completing #55888, "Champion Qalina, Spear of Ice," in nazjatar
				q(57169),	-- triggered when completing WQ to kill Alzana, Arrow of Thunder (not WQ ID)
				q(56709),	-- Triggered when entering area for 55664, A Blow to Morale
				q(56913),	-- Triggers after completing the Glowing Arcane Trunk minigame in Broken Fin Hollow (24.8, 35.2)
				q(55987),	-- Triggers after completing the Glowing Arcane Trunk minigame in Chitterspine Caverns (43.8, 16.5)
				q(56343),	-- Triggers after completing the Glowing Arcane Trunk minigame in Mardivas's Hideaway (37.9, 6.5)
				q(55999),	-- Triggers after completing the Glowing Arcane Trunk minigame in Zanj'ir Terrace (37.2, 19.1)
				q(55996),	-- Triggers after completing the Glowing Arcane Trunk minigame in Azsh'ari Terrace (64.1, 28.5)
				q(55998),	-- Triggers after completing the Glowing Arcane Trunk minigame in Shirakess Repository (55.8, 14.1)
				q(56359),	-- Triggers after completing the Glowing Arcane Trunk minigame in Coldlight Cavern (61.4, 22.8)
				q(56548),	-- Triggers after completing the Glowing Arcane Trunk minigame in Highborne Estates (80.5, 31.9)
			}),
		},
	}),
}));
