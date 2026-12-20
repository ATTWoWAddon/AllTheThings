---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, KARESH, {
	header(HEADERS.Faction, FACTION_THE_KARESH_TRUST, {
		icon = 6937966,
		groups = {
			faction(FACTION_THE_KARESH_TRUST),
			n(ACHIEVEMENTS, {
				ach(42022, {	-- A Trusted Partner
					minReputation = { FACTION_THE_KARESH_TRUST, 20 },	-- The K'aresh Trust Renown 20
				}),
			}),
			title(644, {	-- <Name> of the Twilight Star
				minReputation = { FACTION_THE_KARESH_TRUST, 20 },	-- The K'aresh Trust Renown 20
			}),
			n(QUESTS, sharedData({
				provider = { "n", 235252 },	-- Om'sirik <Renown Quartermaster>
				coord = { 40.6, 29.2, KARESH_TAZAVESH },
			}, bubbleDownRep(FACTION_THE_KARESH_TRUST, {
				{		-- RENOWN 1 --
				}, {	-- RENOWN 2 --
				}, {	-- RENOWN 3 --
				}, {	-- RENOWN 4 --
				}, {	-- RENOWN 5 --
					q(90630),	-- A Small Bundle of Crystals
					q(90631, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Weathered Crests
				}, {	-- RENOWN 6 --
					q(90632, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Valorstones
				}, {	-- RENOWN 7 --
				}, {	-- RENOWN 8 --
					q(90634),	-- A Small Bundle of Crystals
					q(90633, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Weathered Crests
				}, {	-- RENOWN 9 --
					q(90635, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Valorstones
				}, {	-- RENOWN 10 --
					q(91142, {	-- Tabard for the Trusted
						i(245968),	-- Tabard of the Trust (COSMETIC!)
					}),
				}, {	-- RENOWN 11 --
				}, {	-- RENOWN 12 --
					q(90637, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- A Key in the Wastes
					q(90636, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Carved Crests
				}, {	-- RENOWN 13 --
					q(90638),	-- A Bundle of Crystals
				}, {	-- RENOWN 14 --
					q(91143, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Carved Crests
				}, {	-- RENOWN 15 --
				}, {	-- RENOWN 16 --
					q(92330, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Valorstones
				}, {	-- RENOWN 17 --
					q(90665, {timeline = { ADDED_11_2_0, REMOVED_12_0_1_LAUNCH }}),	-- Carved Crests
				}, {	-- RENOWN 18 --
					q(90666),	-- A Bundle of Crystals
				}, {	-- RENOWN 19 --
				}, {	-- RENOWN 20 --
					q(90667, {	-- Enchanted Runed Ethereal Crest
						i(231769),	-- Enchanted Runed Ethereal Crest
					}),
					------ Paragon ------
					q(85109, {	-- Renowned with the K'aresh Trust
						isRepeatable = true,
						groups = { i(230032) },	-- Overflowing K'aresh Trust Trove
					}),
				},
			}))),
			n(QUESTS, {
				header(HEADERS.Item, 242733, bubbleDownSelf({	-- Blue Barry (Ba'eth's Request Storyline)
					minReputation = { FACTION_THE_KARESH_TRUST, 9 },	-- The K'aresh Trust Renown 9
				},{
					-- Quests have daily lockout.
					-- Day 1: 1st; Day 2: 2nd; Day 3: 3rd and 4th; Day 4: 5th and 6th
					q(90663, {	-- Stealing What is Ours
						provider = { "n", 238016 },	-- Ba'eth
						coord = { 57.6, 58.1, KARESH_TAZAVESH },
						groups = {
							objective(2, {	-- 0/1 Xy'guts slain
								provider = { "n", 243301 },	-- Xy'guts
								coord = { 46.6, 36.8, KARESH_TAZAVESH },
							}),
							objective(3, {	-- 0/10 Missing Imports
								providers = {
									{ "i", 242535 },	-- Missing Imports
									{ "o", 532318 },	-- Shadowtrade Imports
									{ "o", 532317 },	-- Shadowtrade Imports
									{ "o", 532321 },	-- Shadowtrade Imports
									{ "o", 532323 },	-- Shadowtrade Imports
									{ "o", 532322 },	-- Shadowtrade Imports
								},
								coords = {
									{ 46.7, 35.4, KARESH_TAZAVESH },
									{ 46.9, 36.5, KARESH_TAZAVESH },
								},
							}),
							i(242535, {	-- Missing Imports (QI!)
								coord = { 46.8, 35.7, KARESH_TAZAVESH },
								providers = {
									{ "o", 532317 },	-- Shadowtrade Imports
									{ "o", 532318 },	-- Shadowtrade Imports
									{ "o", 532321 },	-- Shadowtrade Imports
									{ "o", 532322 },	-- Shadowtrade Imports
									{ "o", 532323 },	-- Shadowtrade Imports
								},
							}),
						},
					}),
					q(90729, {	-- Win-Win Situation
						sourceQuests = { 90663 },	-- Stealing What is Ours
						provider = { "n", 238016 },	-- Ba'eth
						coord = { 57.6, 58.1, KARESH_TAZAVESH },
						groups = {
							objective(2, {	-- 0/1 Ba'key's Special Cookie
								provider = { "i", 242667 },	-- Ba'key's Special Cookie
							}),
							objective(5, {	-- 0/1 Box of Cookies
								provider = { "i", 242708 },	-- Box of Cookies
							}),
							objective(7, {	-- 0/1 Zo'Fyne slain
								provider = { "n", 235643 },	-- Zo'Fyne
								coord = { 52.0, 52.4, KARESH_TAZAVESH },
							}),
							objective(9, {	-- 0/1 Xy'low slain
								provider = { "n", 243747 },	-- Xy'low
								coord = { 53.6, 41.4, KARESH_TAZAVESH },
							}),
							objective(10, {	-- 0/1 Ba'kajanai slain
								provider = { "n", 243743 },	-- Ba'kajanai
								coord = { 45.6, 37.8, KARESH_TAZAVESH },
							}),
							objective(11, {	-- 0/1 Ba'key slain
								provider = { "n", 243752 },	-- Ba'key
								coord = { 42.8, 37.0, KARESH_TAZAVESH },
							}),
							objective(12, {	-- 0/1 Collector Galzi slain
								provider = { "n", 243764 },	-- Collector Galzi
								coord = { 43.0, 39.8, KARESH_TAZAVESH },
							}),
							objective(13, {	-- 0/1 Mo'tow slain
								provider = { "n", 244220 },	-- Mo'tow
								coord = { 53.6, 53.8, KARESH_TAZAVESH },
							}),
						},
					}),
					q(90747, {	-- The Wrong Bluecephalus
						sourceQuests = { 90729 },	-- Win-Win Situation
						provider = { "n", 243291 },	-- Xy'dax
						coord = { 46.9, 36.8, KARESH_TAZAVESH },
						groups = {
							objective(3, {	-- 0/1 Ba'key's Special Cookie
								provider = { "i", 242667 },	-- Ba'key's Special Cookie
							}),
							objective(4, {	-- 0/1 Box of Cookies
								provider = { "i", 242708 },	-- Box of Cookies
							}),
						},
					}),
					q(90773, {	-- Meat My Business
						sourceQuests = { 90747 },	-- The Wrong Bluecephalus
						provider = { "n", 243926 },	-- Chef Xy'Zin
						coord = { 48.3, 41.5, KARESH_TAZAVESH },
						groups = {
							objective(1, {	-- 0/12 Dustback Flank
								provider = { "i", 242794 },	-- Dustback Flank
								crs = {
									230293,	-- Dustback Burrower
									241360,	-- Dustback Burrower
								},
							}),
							objective(2, {	-- 0/5 Siltwing Tail
								provider = { "i", 242796 },	-- Siltwing Tail
								crs = {
									230906,	-- Siltwing Hunter
									241363,	-- Siltwing Hunter
								},
							}),
							objective(3, {	-- 0/5 Swoopwing Eggs
								providers = {
									{ "i", 242797 },	-- Swoopwing Eggs
									{ "o", 536867 },	-- Swoopwing Egg
								},
							}),
							objective(4, {	-- 0/1 Ba'key's Special Cookie
								provider = { "i", 242667 },	-- Ba'key's Special Cookie
							}),
							objective(5, {	-- 0/1 Box of Cookies
								provider = { "i", 242708 },	-- Box of Cookies
							}),
							i(243053),	-- Expired Luck Potion (QI!)
						},
					}),
					q(90770, {	-- The Grift
						sourceQuests = { 90773 },	-- Meat My Business
						provider = { "n", 243915 },	-- Griftah
						coord = { 48.7, 41.5, KARESH_TAZAVESH },
						groups = {
							objective(2, {	-- 0/10 Prosperity Pebble
								providers = {
									{ "i", 243049 },	-- Prosperity Pebble
									{ "o", 537690 },	-- Prosperity Pebble
								},
							}),
							objective(3, {	-- 0/3 Backfire Wish Bracelet
								provider = { "i", 243050 },	-- Backfire Wish Bracelet
								crs = {
									242517,	-- Shadowed Fateshaper
									245706,	-- Shadowguard Fatestealer
								},
							}),
							objective(4, {	-- 0/1 Expired Luck Potion
								provider = { "i", 243053 },	-- Expired Luck Potion
								coord = { 56.2, 21.4, KARESH },
								cr = 243044,	-- Unraveled Energy Broker
							}),
							objective(5, {	-- 0/1 Mismatched Shoes of Balance
								provider = { "i", 243055 },	-- Mismatched Shoes of Balance
								crs = {
									242517,	-- Shadowed Fateshaper
									245706,	-- Shadowguard Fatestealer
								},
							}),
							objective(6, {	-- 0/1 Coin of Endless Debt
								provider = { "i", 243054 },	-- Coin of Endless Debt
								coord = { 26.8, 37.4, KARESH_TAZAVESH },
								cr = 242525,	-- Untethered Rampager
							}),
						},
					}),
					q(90769, {	-- A Blue for You
						sourceQuests = { 90770 },	-- The Grift
						provider = { "n", 243915 },	-- Griftah
						coord = { 48.7, 41.5, KARESH_TAZAVESH },
						groups = { i(242733) },	-- Blue Barry (MOUNT!)
					}),
				})),
			}),
			n(VENDORS, {
				n(235252, {	-- Om'sirik <Renown Quartermaster>
					coord = { 40.6, 29.2, KARESH_TAZAVESH },
					groups = bubbleDownRep(FACTION_THE_KARESH_TRUST, {
						{		-- RENOWN 1 --
							q(94415),	-- Plumbing the Void
							q(94416),	-- Rehoming Technology
							i(258667, {	-- Angled Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
							i(258669, {	-- Corner Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
							i(247751, {	-- Deactivated K'areshi Warp Cannon (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 2000 } },
							}),
							i(258666, {	-- Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
							i(258885, {	-- Exposed Angled Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
							i(258766, {	-- Exposed Corner Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
							i(258835, {	-- Exposed Intersecting Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
							i(258767, {	-- Exposed Long Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800} },
							}),
							i(258306, {	-- K'areshi Warp Platform (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 1000 } },
							}),
							i(258320, {	-- K'areshi Protectorate Portal (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 1000 } },
							}),
							i(258668, {	-- Long Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
							i(258836, {	-- Reinforced Corner Ethereal Pipe Segment (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
							}),
						}, {	-- RENOWN 2 --
						}, {	-- RENOWN 3 --
						}, {	-- RENOWN 4 --
						}, {	-- RENOWN 5 --
							i(239486, {	-- Pattern: Pure Chronomatic Fiber (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
							i(239487, {	-- Pattern: Pure Dexterous Fiber (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
							i(239485, {	-- Pattern: Pure Energizing Fiber (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
							i(239488, {	-- Pattern: Pure Precise Fiber (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
							i(244841, {	-- Recipe: Invigorating Healing Potion (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
							i(248550, {	-- Recipe: Umbral Essentia (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
							i(244043, {	-- Technique: Contract: The K'aresh Trust (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
							i(244334, {	-- Technique: Vantus Rune: Manaforge Omega (RECIPE!)
								cost = { { "i", ARTISANS_ACUITY, 150 } },
							}),
						}, {	-- RENOWN 6 --
							i(245967, {	-- Shawl of the Trust (COSMETIC!)
								cost = { { "c", RESONANCE_CRYSTALS, 1625 } },
							}),
						}, {	-- RENOWN 7 --
							i(245975, {	-- Consortium Brute's Chestguard
								cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
							}),
							i(245978, {	-- Consortium Magi's Robes
								cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
							}),
							i(245977, {	-- Consortium Scout's Jacket
								cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
							}),
							i(245976, {	-- Consortium Skirmisher's Cuirass
								cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
							}),
						}, {	-- RENOWN 8 --
						}, {	-- RENOWN 9 --
						}, {	-- RENOWN 10 --
						}, {	-- RENOWN 11 --
						}, {	-- RENOWN 12 --
							i(235865, {	-- Ethereal Tome of Alchemy Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = ALCHEMY,
							}),
							i(235864, {	-- Ethereal Tome of Blacksmithing Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = BLACKSMITHING,
							}),
							i(235863, {	-- Ethereal Tome of Enchanting Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = ENCHANTING,
							}),
							i(235862, {	-- Ethereal Tome of Engineering Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = ENGINEERING,
							}),
							i(235861, {	-- Ethereal Tome of Herbalism Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = HERBALISM,
							}),
							i(235860, {	-- Ethereal Tome of Inscription Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = INSCRIPTION,
							}),
							i(235859, {	-- Ethereal Tome of Jewelcrafting Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = JEWELCRAFTING,
							}),
							i(235858, {	-- Ethereal Tome of Leatherworking Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = LEATHERWORKING,
							}),
							i(235857, {	-- Ethereal Tome of Mining Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = MINING,
							}),
							i(235856, {	-- Ethereal Tome of Skinning Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = SKINNING,
							}),
							i(235855, {	-- Ethereal Tome of Tailoring Knowledge (CI!)
								cost = { { "i", ARTISANS_ACUITY, 50 } },
								requireSkill = TAILORING,
							}),
						}, {	-- RENOWN 13 --
							i(245969, {	-- Mantle of the Trust (COSMETIC!)
								cost = { { "c", RESONANCE_CRYSTALS, 3250 } },
							}),
						}, {	-- RENOWN 14 --
							iensemble(245693, {	-- K'areshi Ribbon Stash
								cost = { { "c", RESONANCE_CRYSTALS, 2250 } },
							}),
						}, {	-- RENOWN 15 --
							i(242729, {	-- Ruby Void Creeper (MOUNT!)
								cost = { { "c", RESONANCE_CRYSTALS, 8125 } },
							}),
						}, {	-- RENOWN 16 --
							i(245971, {	-- Consortium Brute's Clasp
								cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
							}),
							i(245974, {	-- Consortium Magi's Cuffs
								cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
							}),
							i(245973, {	-- Consortium Scout's Armlets
								cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
							}),
							i(245972, {	-- Consortium Skirmisher's Armbands
								cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
							}),
						}, {	-- RENOWN 17 --
							i(245979, {	-- Arcano-Charged Wrench (COSMETIC!)
								cost = { { "c", RESONANCE_CRYSTALS, 1150 } },
							}),
							i(245980, {	-- Inter-Phase Scoop (COSMETIC!)
								cost = { { "c", RESONANCE_CRYSTALS, 1150 } },
							}),
							i(245981, {	-- K'areshi Multi-Tool (COSMETIC!)
								cost = { { "c", RESONANCE_CRYSTALS, 1150 } },
							}),
						}, {	-- RENOWN 18 --
							i(243191, {	-- Ethereal Augment Rune
								cost = { { "g", 1000000000 } },	-- 100k gold
							}),
						}, {	-- RENOWN 19 --
							i(237484, {	-- Terror of the Wastes (MOUNT!)
								cost = { { "c", RESONANCE_CRYSTALS, 11375 } },
							}),
						}, {	-- RENOWN 20 --
						}, {	-- RENOWN 21 --
						}, {	-- RENOWN 22 --
						}, {	-- RENOWN 23 --
						}, {	-- RENOWN 24 --
						}, {	-- RENOWN 25 --
						},
					}),
				}),
			}),
		},
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(KARESH, {
			timeline = { ADDED_11_2_0 },
			groups = {
				header(HEADERS.Faction, FACTION_THE_KARESH_TRUST, {
					q(90725),	-- Daily(?) Lockout, triggered at the completion of quests starting with 'Stealing What is Ours' (90663)
				}),
			},
		}),
	}),
}));
