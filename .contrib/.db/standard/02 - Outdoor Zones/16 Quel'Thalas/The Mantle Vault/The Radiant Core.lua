---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	header(HEADERS.Faction, FACTION_THE_RADIANT_CORE, {
		icon = 7958109,
		groups = {
			faction(FACTION_THE_RADIANT_CORE),
			n(ACHIEVEMENTS, {
				ach(63678, {	-- Amani Tribe Champion
					minReputation = { FACTION_THE_RADIANT_CORE, 20 },
				}),
			}),
			title(1354, {	-- <Name> the Radiant
				minReputation = { FACTION_THE_RADIANT_CORE, 20 },
			}),
			n(QUESTS, sharedData({
				qg = 261464,	-- Acquisant Mordenn <Renown Quartermaster>
				coord = { 54.3, 82.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			}, bubbleDownRep(FACTION_THE_RADIANT_CORE, {
				{		-- RENOWN 1 --
				}, {	-- RENOWN 2 --
					q(99476, {	-- Cut to the Quick
						i(286332),	-- Flawed Worldcore Chainmail
						i(286333),	-- Flawed Worldcore Cuirass
						i(286331),	-- Flawed Worldcore Jerkin
						i(286330),	-- Flawed Worldcore Robes
					}),
				}, {	-- RENOWN 3 --
				}, {	-- RENOWN 4 --
				}, {	-- RENOWN 5 --
				}, {	-- RENOWN 6 --
					q(99148),	-- A Handful of Voidlight Marl
				}, {	-- RENOWN 7 --
				}, {	-- RENOWN 8 --
				}, {	-- RENOWN 9 --
				}, {	-- RENOWN 10 --
				}, {	-- RENOWN 11 --
				}, {	-- RENOWN 12 --
				}, {	-- RENOWN 13 --
					q(99149),	-- A Cluster of Voidlight Marl
				}, {	-- RENOWN 14 --
				}, {	-- RENOWN 15 --
				}, {	-- RENOWN 16 --
				}, {	-- RENOWN 17 --
				}, {	-- RENOWN 18 --
					q(99150),	-- A Trove of Voidlight Marl
				}, {	-- RENOWN 19 --
				}, {	-- RENOWN 20 --
					------ Paragon ------
				},
			}))),
			n(VENDORS, {
				n(261464, {	-- Acquisant Mordenn <Renown Quartermaster>
					sourceQuest = 95777,	-- These Are Earthen Resources
					coord = { 54.3, 82.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = bubbleDownRep(FACTION_THE_RADIANT_CORE, {
						{		-- RENOWN 1 --
						}, {	-- RENOWN 2 --
						}, {	-- RENOWN 3 --
							i(292014, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Cracked Fractalite Boulder (DECOR!)
							i(292016, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Iridescent Mantle Geode (DECOR!)
							i(292018, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Small Azerite Gem Disc (DECOR!)
						}, {	-- RENOWN 4 --
							i(288052, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Machineguard's Pauldrons (COSMETIC!)
						}, {	-- RENOWN 5 --
							i(289311, { cost = { { "c", ARTISAN_MOXIE.JEWELCRAFTING, 150 } } }),	-- Design: Earthen Mineral Sconce (RECIPE!)
							i(289315, { cost = { { "c", ARTISAN_MOXIE.ENCHANTING, 150 } } }),	-- Formula: Deepskar Enchanter's Shrine (RECIPE!)
							i(289305, { cost = { { "c", ARTISAN_MOXIE.TAILORING, 150 } } }),	-- Pattern: Drogbar Shellmonger's Stall (RECIPE!)
							i(289307, { cost = { { "c", ARTISAN_MOXIE.LEATHERWORKING, 150 } } }),	-- Pattern: Wide Deepskar Leather Awning (RECIPE!)
							i(289301, { cost = { { "c", ARTISAN_MOXIE.BLACKSMITHING, 150 } } }),	-- Plans: Clay Deepskar Kiln (RECIPE!)
							i(289317, { cost = { { "c", VOIDLIGHT_MARL, 500 } } }),	-- Recipe: Deepskar Campfire Grill (RECIPE!)
							i(289299, { cost = { { "c", ARTISAN_MOXIE.ALCHEMY, 150 } } }),	-- Recipe: Mortar of Pulverized Azerite (RECIPE!)
							i(288947, { cost = { { "c", ARTISAN_MOXIE.ALCHEMY, 150 } } }),	-- Recipe: Transcendent Silvermoon Health Potion (RECIPE!)
							i(288944, { cost = { { "c", ARTISAN_MOXIE.INSCRIPTION, 150 } } }),	-- Technique: Contract: The Radiant Core (RECIPE!)
							i(289309, { cost = { { "c", ARTISAN_MOXIE.INSCRIPTION, 150 } } }),	-- Technique: Deepskar Blueflame Torch (RECIPE!)
							i(288941, { cost = { { "c", ARTISAN_MOXIE.INSCRIPTION, 150 } } }),	-- Technique: Vantus Rune: Shadow (RECIPE!)
						}, {	-- RENOWN 6 --
							i(287339, {	-- Directive Dissertation: Alchemy
								cost = {
									{ "c", ARTISAN_MOXIE.ALCHEMY, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287348, {	-- Directive Dissertation: Blacksmithing
								cost = {
									{ "c", ARTISAN_MOXIE.BLACKSMITHING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287344, {	-- Directive Dissertation: Enchanting
								cost = {
									{ "c", ARTISAN_MOXIE.ENCHANTING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287349, {	-- Directive Dissertation: Engineering
								cost = {
									{ "c", ARTISAN_MOXIE.ENGINEERING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287346, {	-- Directive Dissertation: Herbalism
								cost = {
									{ "c", ARTISAN_MOXIE.HERBALISM, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287347, {	-- Directive Dissertation: Inscription
								cost = {
									{ "c", ARTISAN_MOXIE.INSCRIPTION, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287343, {	-- Directive Dissertation: Jewelcrafting
								cost = {
									{ "c", ARTISAN_MOXIE.JEWELCRAFTING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287340, {	-- Directive Dissertation: Leatherworking
								cost = {
									{ "c", ARTISAN_MOXIE.LEATHERWORKING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287342, {	-- Directive Dissertation: Mining
								cost = {
									{ "c", ARTISAN_MOXIE.MINING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287341, {	-- Directive Dissertation: Skinning
								cost = {
									{ "c", ARTISAN_MOXIE.SKINNING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
							i(287345, {	-- Directive Dissertation: Tailoring
								cost = {
									{ "c", ARTISAN_MOXIE.TAILORING, 75 },
									{ "c", VOIDLIGHT_MARL, 750 },
								},
							}),
						}, {	-- RENOWN 7 --
							i(292020, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Deepskar Banner (DECOR!)
							i(292022, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Deepskar Blueflame Sconce (DECOR!)
							i(292024, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Deepskar Storage Wagon (DECOR!)
						}, {	-- RENOWN 8 --
						}, {	-- RENOWN 9 --
							iensemble(288296, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Chains of the Radiant Core
							iensemble(288295, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Garb of the Radiant Core
							iensemble(288297, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Plate of the Radiant Core
							iensemble(288294, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Ensemble: Regalia of the Radiant Core
						}, {	-- RENOWN 10 --
							i(288053, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Machineguard's Cloak (COSMETIC!)
						}, {	-- RENOWN 11 --
							i(291994, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Earthen Barricade (DECOR!)
							i(292026, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Earthen Shield (DECOR!)
							i(291992, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Machineguard Banner (DECOR!)
						}, {	-- RENOWN 12 --
							i(288313, { cost = { { "c", VOIDLIGHT_MARL, 2500 } } }),	-- Azerite Rockflayer (PET!)
						}, {	-- RENOWN 13 --
							i(288332, { cost = { { "c", VOIDLIGHT_MARL, 4000 } } }),	-- Resonant Azerite Matrix (TOY!)
						}, {	-- RENOWN 14 --
							iensemble(288129, { cost = { { "c", VOIDLIGHT_MARL, 5000 } } }),	-- Arsenal: Radiant Azerite Armaments
						}, {	-- RENOWN 15 --
							i(292000, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Azerite Crystal Boulder (DECOR!)
							i(289753, {	-- Radiant Augment Rune
								cost = { { "g", 1000000000 } },	-- 100,000g
							}),
							i(292008, { cost = { { "c", VOIDLIGHT_MARL, 150 } } }),	-- Small Azerite Shards (DECOR!)
							i(292006, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Tall Azerite Crystal (DECOR!)
						}, {	-- RENOWN 16 --
							i(288054, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Machineguard's Tabard (COSMETIC!)
						}, {	-- RENOWN 17 --
							i(221852, { cost = { { "c", VOIDLIGHT_MARL, 6000 } } }),	-- Pinky the Mole (MOUNT!)
						}, {	-- RENOWN 18 --
							i(292030, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Powered Titan Vent (DECOR!)
							i(292641, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Titan Energy Barrel (DECOR!)
							i(292028, { cost = { { "c", VOIDLIGHT_MARL, 250 } } }),	-- Titan Energy Crate (DECOR!)
						}, {	-- RENOWN 19 --
							i(277523, { cost = { { "c", VOIDLIGHT_MARL, 8000 } } }),	-- Azerite-Infused Drake (MOUNT!)
						}, {	-- RENOWN 20 --
							i(288068, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Machine Speaker's Apparatus (COSMETIC!)
							i(288070, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Pauldrons of the Thraegar (COSMETIC!)
						},
					}),
				}),
			}),
		},
	}),
});
