---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local IF_YOU_FEED_A_NEARBY_MISCHEVIOUS_CHICK_YOULL_DESCRIPTION = createLocalizationString({
	readable = "If you feed a nearby Mischevious Chick, you'll get a reward.",
	constant = "IF_YOU_FEED_A_NEARBY_MISCHEVIOUS_CHICK_YOULL_DESCRIPTION",
	export = true,
	text = {
		en = "If you feed a nearby Mischevious Chick, you'll get a reward.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "喂食附近一只调皮的雏鸟，你就会获得奖励。",
		-- TODO: tw = "",
	},
});
local KICK_THREE_BALLS_FROM_THE_CENTER_OF_THE_DESCRIPTION = createLocalizationString({
	readable = "Kick three balls from the center of the field into either nearby goal.",
	constant = "KICK_THREE_BALLS_FROM_THE_CENTER_OF_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Kick three balls from the center of the field into either nearby goal.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将三个球从场地中央踢进附近任意一个球门。",
		-- TODO: tw = "",
	},
});
local DOWNGRADE_COST_LFR_CREST_RECEIVE_ADVENTURER_CREST_DESCRIPTION = createLocalizationString({
	readable = "-- DOWNGRADE -- Cost: LFR Crest Receive: Adventurer Crest",
	constant = "DOWNGRADE_COST_LFR_CREST_RECEIVE_ADVENTURER_CREST_DESCRIPTION",
	export = true,
	text = {
		en = "\n|cffff0000 -- DOWNGRADE --|r\n\nCost: LFR Crest\nReceive: Adventurer Crest",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "\n|cffff0000 -- 降级 --|r\n\n消耗：随机团队纹章\n获得：冒险者纹章",
		-- TODO: tw = "",
	},
});
local UPGRADE_COST_ADVENTURER_CREST_RECEIVE_LFR_CREST_DESCRIPTION = createLocalizationString({
	readable = "-- UPGRADE -- Cost: Adventurer Crest Receive: LFR Crest",
	constant = "UPGRADE_COST_ADVENTURER_CREST_RECEIVE_LFR_CREST_DESCRIPTION",
	export = true,
	text = {
		en = "\n|cff4caf50 -- UPGRADE --|r\n\nCost: Adventurer Crest\nReceive: LFR Crest",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "\n|cff4caf50 -- 升级 --|r\n\n消耗：冒险者纹章\n获得：随机团队纹章",
		-- TODO: tw = "",
	},
});
local UPGRADE_COST_NORMAL_CREST_RECEIVE_HERO_CREST_DESCRIPTION = createLocalizationString({
	readable = "-- UPGRADE -- Cost: Normal Crest Receive: Hero Crest",
	constant = "UPGRADE_COST_NORMAL_CREST_RECEIVE_HERO_CREST_DESCRIPTION",
	export = true,
	text = {
		en = "\n|cff4caf50 -- UPGRADE --|r\n\nCost: Normal Crest\nReceive: Hero Crest",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "\n|cff4caf50 -- 升级 --|r\n\n消耗：普通纹章\n获得：英雄纹章",
		-- TODO: tw = "",
	},
});
local UPGRADE_COST_HERO_CREST_RECEIVE_MYTH_CREST_DESCRIPTION = createLocalizationString({
	readable = "-- UPGRADE -- Cost: Hero Crest Receive: Myth Crest",
	constant = "UPGRADE_COST_HERO_CREST_RECEIVE_MYTH_CREST_DESCRIPTION",
	export = true,
	text = {
		en = "\n|cff4caf50 -- UPGRADE --|r\n\nCost: Hero Crest\nReceive: Myth Crest",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "\n|cff4caf50 -- 升级 --|r\n\n消耗：英雄纹章\n获得：神话纹章",
		-- TODO: tw = "",
	},
});

local THALASSIAN_TOKEN_OF_MERIT_S1 = 258556;
local THALASSIAN_TOKEN_OF_MERIT_S2 = 269862;
local THALASSIAN_TOKEN_OF_MERIT_S3 = 284394;

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.SILVERMOON_CITY, {
	n(VENDORS, {
		n(261303, {	-- Agmera <Dungeon Exploration Equipment>
			coord = { 42.1, 58.7, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				i(259996, {	-- Quel'Thalas Equipment Chest
					timeline = { "added 12.0.5.67602", REMOVED_12_1_0 },
					cost = { { "c", VOIDLIGHT_MARL, 750 } },
					sym = { { "select", "instanceID"	-- MID Season 1 dungeons (Normal+ difficulty)
							,1201	-- Algeth'ar Academy
							,1300	-- Magister's Terrace
							,1315	-- Maisara Caverns
							,1316	-- Nexus-Point Xenas
							,1299	-- Windrunner Spire
						},
						{ "pop" },
						{ "where", "difficultyID", DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS },
						{ "extract", "itemID" },
						SYM.SUB.INVTYPE_ALL_SLOTS,

						{ "select", "instanceID"	-- MID Season 1 dungeons (Heroic difficulty)
							,278	-- Pit of Saron
						},
						{ "pop" },
						{ "where", "difficultyID", DIFFICULTY.DUNGEON.HEROIC },
						{ "extract", "itemID" },
						SYM.SUB.INVTYPE_ALL_SLOTS,

						{ "select", "instanceID"	-- MID Season 1 dungeons (Heroic+ difficulty)
							,945	-- Seat of the Triumvirate
							,476	-- Skyreach
						},
						{ "pop" },
						{ "where", "difficultyID", DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS },
						{ "extract", "itemID" },
						SYM.SUB.INVTYPE_ALL_SLOTS,

						{ "select", "instanceID"	-- MID Season 1 dungeons (Mythic difficulty)
							,945	-- Seat of the Triumvirate
						},
						{ "pop" },
						{ "where", "difficultyID", DIFFICULTY.DUNGEON.MYTHIC },
						{ "extract", "itemID" },
						SYM.SUB.INVTYPE_ALL_SLOTS,
					},
				}),
				i(274272, {	-- Amani Equipment Chest
					timeline = { ADDED_12_1_5, REMOVED_12_2_0 },
					cost = { { "c", VOIDLIGHT_MARL, 750 } },
					sym = {	{ "select", "instanceID"	-- MID Season 2 dungeons (Normal+ difficulty)
							,1030	-- Temple of Sethraliss
							,1041	-- Kings' Rest
							,1202	-- Ruby Life Pools
							,1322	-- Altar of Fangs
							,1304	-- Murder Row
							,1311	-- Den of Nalorakk
							,1313	-- Voidscar Arena
							,1309	-- The Blinding Vale
						},
						{ "pop" },
						{ "where", "difficultyID", DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS },
						{ "extract", "itemID" },
						SYM.SUB.INVTYPE_ALL_SLOTS,
						{ "exclude", "itemID",
							258045,	-- Dawnblade's Glaives (COSMETIC!)
						},
					},
				}),
			},
		}),
		n(276366, {	-- Amani Representative <Renown Quartermaster>
			coord = { 39.4, 80.1, MAP.MIDNIGHT.SILVERMOON_CITY },
			sym = { { "sub", "common_vendor", 240279 } },	-- Magovu <Renown Quartermaster>
			timeline = { ADDED_12_1_5 },
		}),
		n(259722, {	-- Andra <Thalassian Finery>
			coord = { 41.7, 66.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = bubbleDownFiltered({
				cost = { { "i", FINERY_FUNDS, 1 } },
			},FILTERFUNC_itemID,{
				iensemble(265024),	-- Ensemble: Augur's Azure Garments
				iensemble(265022),	-- Ensemble: Augur's Crimson Garments
				iensemble(265026),	-- Ensemble: Augur's Lucent Garments
				iensemble(265025),	-- Ensemble: Augur's Umbral Garments
				iensemble(265023),	-- Ensemble: Augur's Viridian Garments
				iensemble(265019),	-- Ensemble: Courtier's Azure Vestments
				iensemble(264883),	-- Ensemble: Courtier's Crimson Vestments
				iensemble(265018),	-- Ensemble: Courtier's Viridian Vestments
				iensemble(265020),	-- Ensemble: Courtier's Umbral Vestments
				iensemble(265021),	-- Ensemble: Courtier's Lucent Vestments
			}),
		}),
		n(252915, {	-- Corlen Hordralin <Master Painter>
			coord = { 44.2, 62.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = sharedData({
				cost = { { "g", 50000000 } },	-- 5,000g
				sourceAchievement = 42117,	-- The War of Light and Shadow
			}, {
				i(253604),	-- "A Bridge Over Calm Waters" Painting (DECOR!)
				i(253615),	-- "Autumnal Eversong" Painting (DECOR!)
				i(253614),	-- "Brunch and a Book" Painting (DECOR!)
				i(253607),	-- "Eversong in Bloom" Painting (DECOR!)
				i(253605),	-- "Family Portrait" Painting (DECOR!)
				i(253616),	-- "Isolation" Painting (DECOR!)
				i(253608),	-- "Nature's Strength" Painting (DECOR!)
				i(253617),	-- "Reclamation" Painting (DECOR!)
				i(253620),	-- "River's Protectors" Painting (DECOR!)
				i(253602),	-- "Silvermoon in Summer" Painting (DECOR!)
				i(253619),	-- "The Fallen Protectors" Painting (DECOR!)
				i(253603),	-- "The Last Day of the Semester" Painting (DECOR!)
				i(253618),	-- "The Light Blooms" Painting (DECOR!)
			}),
		}),
		n(256828, {	-- Dennia Silvertongue
			description = [[~L.THIS_VENDOR_SELLS_ADDITIONAL_COPIES_OF_THE_PROMOTIONAL_DESCRIPTION]],
			coord = { 51.1, 56.5, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = bubbleDown({
				u = REAL_MONEY,
				sourceAchievement = 61402,	-- Epic Edition: Voidlight Surger
			}, {
				i(252668, {	-- "The Harbinger" Painting (DECOR!)
					cost = { { "g", 50000000 } },	-- 5,000g
				}),
				i(252666, {	-- "The High Exarch" Painting (DECOR!)
					cost = { { "g", 50000000 } },	-- 5,000g
				}),
				i(252667, {	-- "The Ranger of the Void" Painting (DECOR!)
					cost = { { "g", 50000000 } },	-- 5,000g
				}),
				i(252669, {	-- "The Redeemer" Painting (DECOR!)
					cost = { { "g", 50000000 } },	-- 5,000g
				}),
				i(244668, {	-- Light-Infused Fountain (DECOR!)
					cost = { { "g", 150000000 } },	-- 15,000g
				}),
				i(246414, {	-- Light-Infused Rotunda (DECOR!)
					cost = { { "g", 150000000 } },	-- 15,000g
				}),
				i(245939, {	-- Void-Corrupted Fountain (DECOR!)
					cost = { { "g", 150000000 } },	-- 15,000g
				}),
				i(248809, {	-- Void-Corrupted Rotunda (DECOR!)
					cost = { { "g", 150000000 } },	-- 15,000g
				}),
			}),
		}),
		n(250982, {	-- Dethelin <Purloined Decor>
			coord = { 52.5, 47.2, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { "added 12.0.1.65848" },
			groups = {
				i(245330, {	-- Enchanted Blood Elven Candelabra (DECOR!)
					cost = { { "c", RESONANCE_CRYSTALS, 3000 } },
				}),
				i(245284, {	-- Silvermoon Wooden Chair (DECOR!)
					cost = { { "c", RESONANCE_CRYSTALS, 3000 } },
				}),
				i(251997, {	-- Sin'dorei Winged Chaise (DECOR!)
					cost = { { "c", RESONANCE_CRYSTALS, 5000 } },
				}),
			},
		}),
		-- #if AFTER 12.1.0
		n(264056, {	-- Disguised Decor Duel Vendor <Illusionary Coin Trader>
			coord = { 31.6, 76.7, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_0_5 },
			groups = {
				i(272445, {	-- Decorative Dornogal Opal (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 200 } },
				}),
				i(272442, {	-- Empty Wooden Toolbox (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 300 } },
				}),
				i(272446, {	-- Large Decorative Dornogal Opal (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 200 } },
				}),
				i(269636, {	-- Sin'dorei Cookpot Lid (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 250 } },
				}),
				i(269613, {	-- Sin'dorei Covered Cookpot (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 350 } },
				}),
				i(269641, {	-- Sin'dorei Display Case (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 400 } },
				}),
				i(271162, {	-- Sin'dorei Garden Swing (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 750 } },
				}),
				i(269614, {	-- Sin'dorei Open Cookpot (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 250 } },
				}),
				i(268457, {	-- Sin'dorei Tiffin-Style Lamp (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 400 } },
				}),
				i(272444, {	-- Small Decorative Dornogal Opal (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 200 } },
				}),
				i(272441, {	-- Small Lumber Pile (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 200 } },
				}),
				i(272443, {	-- Suramar Arcfruit Bowl (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 300 } },
				}),
			},
		}),
		-- #endif
		n(257939, {	-- Enchanter Erodin <Heirloom Vendor>
			coord = { 41.8, 66.9, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = bubbleDownFiltered({
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_0_1_SEASONSTART },
			},FILTERFUNC_itemID,{
				filter(CLOTH, {
					-- Base
					i(42985, {	-- Tattered Dreadmist Mantle
						cost = { { "g", 8000000 } },	-- 800g
					}),
					i(48691, {	-- Tattered Dreadmist Robe
						cost = { { "g", 15000000 } },	-- 1,500g
					}),
					-- "Upgrade"
					i(93859, {	-- Bloodstained Dreadmist Mantle
						cost = { { "i", 42985, 1 } },	-- Tattered Dreadmist Mantle
					}),
					i(93860, {	-- Bloodstained Dreadmist Robe
						cost = { { "i", 48691, 1 } },	-- Tattered Dreadmist Robe
					}),
				}),
				filter(LEATHER, {
					-- Base
					i(48687, {	-- Preened Ironfeather Breastplate
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(42984, {	-- Preened Ironfeather Shoulders
						cost = { { "g", 8000000 } },	-- 800g
					}),
					i(42952, {	-- Stained Shadowcraft Spaulders
						cost = { { "g", 8000000 } },	-- 800g
					}),
					i(48689, {	-- Stained Shadowcraft Tunic
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					-- "Upgrade"
					i(93865, {	-- Majestic Ironfeather Breastplate
						cost = { { "i", 48687, 1 } },	-- Preened Ironfeather Breastplate
					}),
					i(93864, {	-- Majestic Ironfeather Shoulders
						cost = { { "i", 42984, 1 } },	-- Preened Ironfeather Shoulders
					}),
					i(93862, {	-- Supple Shadowcraft Spaulders
						cost = { { "i", 42952, 1 } },	-- Stained Shadowcraft Spaulders
					}),
					i(93863, {	-- Supple Shadowcraft Tunic
						cost = { { "i", 48689, 1 } },	-- Stained Shadowcraft Tunic
					}),
				}),
				filter(MAIL, {
					-- Base
					i(42950, {	-- Champion Herod's Shoulder
						cost = { { "g", 8000000 } },	-- 800g
					}),
					i(48677, {	-- Champion's Deathdealer Breastplate
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(42951, {	-- Mystical Pauldrons of Elements
						cost = { { "g", 8000000 } },	-- 800g
					}),
					i(48683, {	-- Mystical Vest of Elements
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					-- "Upgrade"
					i(93888, {	-- Furious Deathdealer Breastplate
						cost = { { "i", 48677, 1 } },	-- Champion's Deathdealer Breastplate
					}),
					i(93887, {	-- Grand Champion Herod's Shoulder
						cost = { { "i", 42950, 1 } },	-- Champion Herod's Shoulder
					}),
					i(93876, {	-- Awakened Pauldrons of Elements
						cost = { { "i", 42951, 1 } },	-- Mystical Pauldrons of Elements
					}),
					i(93885, {	-- Awakened Vest of Elements
						cost = { { "i", 48683, 1 } },	-- Mystical Vest of Elements
					}),
				}),
				filter(PLATE, {
					-- Base
					i(69889, {	-- Burnished Breastplate of Might
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(69890, {	-- Burnished Pauldrons of Might
						cost = { { "g", 8000000 } },	-- 800g
					}),
					i(48685, {	-- Polished Breastplate of Valor
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(42949, {	-- Polished Spaulders of Valor
						cost = { { "g", 8000000 } },	-- 800g
					}),
					-- "Upgrade"
					i(93892, {	-- Brushed Breastplate of Might
						cost = { { "i", 69889, 1 } },	-- Burnished Breastplate of Might
					}),
					i(93893, {	-- Brushed Pauldrons of Might
						cost = { { "i", 69890, 1 } },	-- Burnished Pauldrons of Might
					}),
					i(93891, {	-- Gleaming Breastplate of Valor
						cost = { { "i", 48685, 1 } },	-- Polished Breastplate of Valor
					}),
					i(93890, {	-- Gleaming Spaulders of Valor
						cost = { { "i", 42949, 1 } },	-- Polished Spaulders of Valor
					}),
				}),
				filter(TRINKET_F, {
					-- Base
					i(42992, {	-- Discerning Eye of the Beast
						cost = { { "g", 7500000 } },	-- 750g
					}),
					i(42991, {	-- Swift Hand of Justice
						cost = { { "g", 7500000 } },	-- 750g
					}),
					-- "Upgrade"
					i(93896, {	-- Forceful Hand of Justice
						cost = { { "i", 42991, 1 } },	-- Swift Hand of Justice
					}),
					i(93897, {	-- Piercing Eye of the Beast
						cost = { { "i", 42992, 1 } },	-- Discerning Eye of the Beast
					}),
				}),
				n(WEAPONS, {
					-- Base
					i(42944, {	-- Balanced Heartseeker
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(42943, {	-- Bloodied Arcanite Reaper
						cost = { { "g", 15000000 } },	-- 1,500g
					}),
					i(69893, {	-- Bloodsoaked Skullforge Reaver
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(79131, {	-- Burnished Warden Staff
						cost = { { "g", 15000000 } },	-- 1,500g
					}),
					i(42946, {	-- Charmed Ancient Bone Bow
						cost = { { "g", 15000000 } },	-- 1,500g
					}),
					i(42948, {	-- Devout Aurastone Hammer
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(42947, {	-- Dignified Headmaster's Charge
						cost = { { "g", 15000000 } },	-- 1,500g
					}),
					i(93902, {	-- Flamescarred Draconian Deflector
						cost = { { "g", 5000000 } },	-- 500g
					}),
					i(93904, {	-- Musty Tome of the Lost
						cost = { { "g", 12500000 } },	-- 1,250g
					}),
					i(48718, {	-- Repurposed Lava Dredger
						cost = { { "g", 15000000 } },	-- 1,500g
					}),
					i(42945, {	-- Venerable Dal'Rend's Sacred Charge
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(48716, {	-- Venerable Mass of McGowan
						cost = { { "g", 10000000 } },	-- 1,000g
					}),
					i(93903, {	-- Weathered Observer's Shield
						cost = { { "g", 5000000 } },	-- 500g
					}),
					-- "Upgrade"
					i(93847, {	-- Crushing Mass of McGowan
						cost = { { "i", 48716, 1 } },	-- Venerable Mass of McGowan
					}),
					i(93845, {	-- Gore-Steeped Skullforge Reaver
						cost = { { "i", 69893, 1 } },	-- Bloodsoaked Skullforge Reaver
					}),
					i(93843, {	-- Hardened Arcanite Reaper
						cost = { { "i", 42943, 1 } },	-- Bloodied Arcanite Reaper
					}),
					i(93856, {	-- Noble Dal'Rend's Sacred Charge
						cost = { { "i", 42945, 1 } },	-- Venerable Dal'Rend's Sacred Charge
					}),
					i(93853, {	-- Pious Aurastone Hammer
						cost = { { "i", 42948, 1 } },	-- Devout Aurastone Hammer
					}),
					i(93846, {	-- Re-Engineered Lava Dredger
						cost = { { "i", 48718, 1 } },	-- Repurposed Lava Dredger
					}),
					i(93844, {	-- Refinished Warden Staff
						cost = { { "i", 79131, 1 } },	-- Burnished Warden Staff
					}),
					i(93854, {	-- Scholarly Headmaster's Charge
						cost = { { "i", 42947, 1 } },	-- Dignified Headmaster's Charge
					}),
					i(93857, {	-- Vengeful Heartseeker
						cost = { { "i", 42944, 1 } },	-- Balanced Heartseeker
					}),
					i(93855, {	-- War-Torn Ancient Bone Bow
						cost = { { "i", 42946, 1 } },	-- Charmed Ancient Bone Bow
					}),
				}),
			}),
		}),
		-- #if AFTER 12.1.7
		n(266188, {	-- Estelia Archtender <Aqir Researcher>
			coord = { 39.3, 80.3, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_5 },
			groups = {
				filter(BATTLE_PETS, {
					i(276927, { cost = { { "c", VOIDLIGHT_MARL, 3000 } } }),	-- Aqir Razorwing (PET!)
					i(274923, { cost = { { "c", VOIDLIGHT_MARL, 1500 } } }),	-- Aqir Scuttler (PET!)
					i(274927, { cost = { { "c", VOIDLIGHT_MARL, 1500 } } }),	-- Aqir Wingreaver (PET!)
				}),
				n(DECOR, {
					i(280050, { cost = { { "c", VOIDLIGHT_MARL, 1500 } } }),	-- Aqir Hunter's Trophy (DECOR!)
					i(275873, { cost = { { "c", VOIDLIGHT_MARL,  350 } } }),	-- Dormant Brood Egg (DECOR!)
					i(275879, { cost = { { "c", VOIDLIGHT_MARL,  350 } } }),	-- Dormant Brood Egg Cluster (DECOR!)
					i(275871, { cost = { { "c", VOIDLIGHT_MARL,  500 } } }),	-- Dormant Clutch of Brood Eggs (DECOR!)
					i(275869, { cost = { { "c", VOIDLIGHT_MARL,  350 } } }),	-- Nourished Brood Eggs (DECOR!)
					i(275867, { cost = { { "c", VOIDLIGHT_MARL,  350 } } }),	-- Nourished Brood Egg Cluster (DECOR!)
					i(275865, { cost = { { "c", VOIDLIGHT_MARL,  500 } } }),	-- Nourished Clutch of Brood Eggs (DECOR!)
				}),
				filter(MOUNTS, {
					i(276926, { cost = { { "c", VOIDLIGHT_MARL, 3500 } } }),	-- Corrupted Swarmer (MOUNT!)
				}),
				filter(TOYS, {
					i(275039, { cost = { { "c", VOIDLIGHT_MARL, 3500 } } }),	-- Curse of the Aqir (TOY!)
				}),
			},
		}),
		-- #endif
		n(258550, {	-- Farstrider Aerieminder
			coord = { 24.8, 69.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				i(265674, {	-- Tasty Meat
					description = IF_YOU_FEED_A_NEARBY_MISCHEVIOUS_CHICK_YOULL_DESCRIPTION,
				}),
			},
		}),
		n(276362, {	-- Hara'ti Representative <Renown Quartermaster>
			coord = { 39.2, 80.1, MAP.MIDNIGHT.SILVERMOON_CITY },
			sym = { { "sub", "common_vendor", 240407 } },	-- Naynar <Renown Quartermaster>
			timeline = { ADDED_12_1_5 },
		}),
		n(252916, {	-- Hesta Forlath <Apprentice>
			coord = { 44.1, 62.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				n(DECOR, sharedData({
					cost = { { "g", 15000000 } },	-- 1.500g
				}, {
					i(253612),	-- "Autumnal Eversong" Unframed Painting (DECOR!)
					i(253606),	-- "Brunch and a Book" Unframed Painting (DECOR!)
					i(253610),	-- "Isolation" Unframed Painting (DECOR!)
					i(253613),	-- "Reclamation" Unframed Painting (DECOR!)
					i(253609),	-- "River's Protectors" Unframed Painting (DECOR!)
					i(253611),	-- "The Fallen Protectors" Unframed Painting (DECOR!)
					i(253705),	-- "The Light Blooms" Unframed Painting (DECOR!)
					i(253704),	-- Fresh Canvas (DECOR!)
					i(244656, {		-- Silvermoon Painter's Cushion (DECOR!)
						cost = { { "g", 1500000 } },	-- 150g
					}),
				})),
			},
		}),
		n(251248, {	-- Intrepid Entrepreneur
			coord = { 57.7, 71.6, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = sharedData({ timeline = { ADDED_12_0_5 } }, {
				i(273307),	-- Vial of Intrepid Lemonade
			}),
		}),
		n(279771, {	-- Lady Montisar <Silver Hand Decor>
			coord = { 32.8, 83.2, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_2_0 },
			groups = sharedData({
				cost = { { "g", 10000000 } },	-- 1.000g
			}, {
				i(253483),	-- Blood Knight Marker (DECOR!)
				i(289772),	-- Silver Hand Candelabra (DECOR!)
				i(289770),	-- Silver Hand Standard (DECOR!)
			}),
		}),
		n(251091, {	-- Nael Silvertongue <"Bookseller">
			coord = { 50.7, 56.1, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				i(257418, {	-- Ornate Sin'dorei Sconce (DECOR!)
					cost = { { "c", VOIDLIGHT_MARL, 250 } },
				}),
			},
		}),
		n(267859, {	-- Richmond <Sporting Goods>
			coord = { 39.4, 59.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_0_7, REMOVED_12_1_0 },
			groups = {
				i(274450),	-- Alliance Tabard of Participation (COSMETIC!)
				i(274451),	-- Horde Tabard of Participation (COSMETIC!)
				i(274736),	-- Framed Alliance Pride (DECOR!)
				i(274734),	-- Framed Horde Pride (DECOR!)
				i(276281, {	-- Kickable Practice Ball
					ach(63343, {	-- Goal!
						description = KICK_THREE_BALLS_FROM_THE_CENTER_OF_THE_DESCRIPTION,
						coord = { 39.4, 59.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							i(274736),	-- Framed Alliance Pride (DECOR!)
							i(274734),	-- Framed Horde Pride (DECOR!)
							i(274731),	-- Prized Orb of Azeroth (DECOR!)
						},
					}),
				}),
				-- No achievement file for silvermoon, not sure if one is needed
				i(274731),	-- Prized Orb of Azeroth (DECOR!)
			},
		}),
		n(276365, {	-- Silvermoon Court Representative <Renown Quartermaster>
			coord = { 39.3, 80.0, MAP.MIDNIGHT.SILVERMOON_CITY },
			sym = { { "sub", "common_vendor", 240838 } },	-- Caeris Fairdawn <Renown Quartermaster>
			timeline = { ADDED_12_1_5 },
		}),
		n(276364, {	-- Singularity Representative <Renown Quartermaster>
			coord = { 39.3, 79.9, MAP.MIDNIGHT.SILVERMOON_CITY },
			sym = { { "sub", "common_vendor", 248328 } },	-- Void Researcher Anomander <Renown Quartermaster>
			timeline = { ADDED_12_1_5 },
		}),
		n(245180, {	-- Sleyin <Weapon Merchant>
			coord = { 55.0, 49.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				i(15906, { timeline = { ADDED_12_1_0 } }),	-- Left-Handed Brass Knuckles
				i(15909, { timeline = { ADDED_12_1_0 } }),	-- Left-Handed Blades
				i(15907, { timeline = { ADDED_12_1_0 } }),	-- Left-Handed Claw
			},
		}),
		n(239676, {	-- Vaskarn
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				-- Season 1
				--- Trade DOWN
				i(263976, {	-- Bundle of Adventurer Dawncrests
					description = DOWNGRADE_COST_LFR_CREST_RECEIVE_ADVENTURER_CREST_DESCRIPTION,
					cost = { { "c", VETERAN_DAWNCREST, 10 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				i(246754, {	-- Pouch of Veteran Dawncrests
					description = [[~L.DOWNGRADE_COST_NORMAL_CREST_RECEIVE_LFR_CREST_DESCRIPTION]],
					cost = { { "c", CHAMPION_DAWNCREST, 10 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				i(246755, {	-- Satchel of Champion Dawncrests
					description = [[~L.DOWNGRADE_COST_HEROIC_CREST_RECEIVE_NORMAL_CREST_DESCRIPTION]],
					cost = { { "c", HERO_DAWNCREST, 10 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				i(246756, {	-- Pack of Hero Dawncrests
					description = [[~L.DOWNGRADE_COST_MYTHIC_CREST_RECEIVE_HEROIC_CREST_DESCRIPTION]],
					cost = { { "c", MYTH_DAWNCREST, 10 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				--- Trade UP
				i(263977, {	-- Venerable Satchel of Veteran Dawncrests
					description = UPGRADE_COST_ADVENTURER_CREST_RECEIVE_LFR_CREST_DESCRIPTION,
					cost = { { "c", ADVENTURER_DAWNCREST, 30 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				i(246751, {	-- Triumphant Satchel of Champion Dawncrests (TODO: Blizzard bug - same item ID as vault vendor)
					description = [[~L.UPGRADE_COST_LFR_CREST_RECEIVE_NORMAL_CREST_DESCRIPTION]],
					cost = { { "c", VETERAN_DAWNCREST, 30 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				i(246752, {	-- Celebratory Pack of Hero Dawncrests (TODO: Blizzard bug - same item ID as vault vendor)
					description = UPGRADE_COST_NORMAL_CREST_RECEIVE_HERO_CREST_DESCRIPTION,
					cost = { { "c", CHAMPION_DAWNCREST, 30 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				i(246753, {	-- Glorious Cluster of Myth Dawncrests
					description = UPGRADE_COST_HERO_CREST_RECEIVE_MYTH_CREST_DESCRIPTION,
					cost = { { "c", HERO_DAWNCREST, 30 } },
					timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 },
				}),
				-- Season 2
				--- Trade DOWN
				i(269856, {	-- Bundle of Adventurer Mistcrests
					description = DOWNGRADE_COST_LFR_CREST_RECEIVE_ADVENTURER_CREST_DESCRIPTION,
					cost = { { "c", VETERAN_MISTCREST, 10 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(269859, {	-- Pouch of Veteran Mistcrests
					description = [[~L.DOWNGRADE_COST_NORMAL_CREST_RECEIVE_LFR_CREST_DESCRIPTION]],
					cost = { { "c", CHAMPION_MISTCREST, 10 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(269857, {	-- Satchel of Champion Mistcrests
					description = [[~L.DOWNGRADE_COST_HEROIC_CREST_RECEIVE_NORMAL_CREST_DESCRIPTION]],
					cost = { { "c", HERO_MISTCREST, 10 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(269858, {	-- Pack of Hero Mistcrests
					description = [[~L.DOWNGRADE_COST_MYTHIC_CREST_RECEIVE_HEROIC_CREST_DESCRIPTION]],
					cost = { { "c", MYTH_MISTCREST, 10 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				--- Trade UP
				i(269867, {	-- Venerable Satchel of Veteran Mistcrests
					description = UPGRADE_COST_ADVENTURER_CREST_RECEIVE_LFR_CREST_DESCRIPTION,
					cost = { { "c", ADVENTURER_MISTCREST, 30 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(269864, {	-- Triumphant Satchel of Champion Mistcrests
					description = [[~L.UPGRADE_COST_LFR_CREST_RECEIVE_NORMAL_CREST_DESCRIPTION]],
					cost = { { "c", VETERAN_MISTCREST, 30 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(269865, {	-- Celebratory Pack of Hero Mistcrests
					description = UPGRADE_COST_NORMAL_CREST_RECEIVE_HERO_CREST_DESCRIPTION,
					cost = { { "c", CHAMPION_MISTCREST, 30 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(269866, {	-- Glorious Cluster of Myth Mistcrests
					description = UPGRADE_COST_HERO_CREST_RECEIVE_MYTH_CREST_DESCRIPTION,
					cost = { { "c", HERO_MISTCREST, 30 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				-- Season 3
				--- Trade DOWN
				i(284390, {	-- Bundle of Adventurer Prismcrests
					description = DOWNGRADE_COST_LFR_CREST_RECEIVE_ADVENTURER_CREST_DESCRIPTION,
					cost = { { "c", VETERAN_PRISMCREST, 10 } },
					timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				}),
				i(284393, {	-- Pouch of Veteran Prismcrests
					description = [[~L.DOWNGRADE_COST_NORMAL_CREST_RECEIVE_LFR_CREST_DESCRIPTION]],
					cost = { { "c", CHAMPION_PRISMCREST, 10 } },
					timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				}),
				i(284391, {	-- Satchel of Champion Prismcrests
					description = [[~L.DOWNGRADE_COST_HEROIC_CREST_RECEIVE_NORMAL_CREST_DESCRIPTION]],
					cost = { { "c", HERO_PRISMCREST, 10 } },
					timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				}),
				i(284392, {	-- Pack of Hero Prismcrests
					description = [[~L.DOWNGRADE_COST_MYTHIC_CREST_RECEIVE_HEROIC_CREST_DESCRIPTION]],
					cost = { { "c", MYTH_PRISMCREST, 10 } },
					timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				}),
			},
		}),
		n(239670, {	-- Vaultkeeper Elysa <Token of Merit Exchange>
			coord = { 50.4, 64.9, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				-- All seasons
				i(263934, {	-- Chest of Gold
					cost = { { "i",
						-- #if AFTER 12.2.0
						THALASSIAN_TOKEN_OF_MERIT_S3,
						-- #elseif AFTER 12.1.0
						THALASSIAN_TOKEN_OF_MERIT_S2,
						-- #else
						THALASSIAN_TOKEN_OF_MERIT_S1,
						-- #endif
					2 } },
				}),
				-- Season 1
				i(246752, {	-- Celebratory Pack of Hero Dawncrests
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S1, 2 } },
					timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
				}),
				i(263897, {	-- Radiant Jewelbinder
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S1, 6 } },
					timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
				}),
				i(232875, {	-- Spark of Radiance
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S1, 6 } },
					timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
				}),
				i(246751, {	-- Triumphant Satchel of Champion Dawncrests
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S1, 1 } },
					timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
				}),
				-- Season 2
				i(269865, {	-- Celebratory Pack of Hero Mistcrests
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S2, 2 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(275707, {	-- Miasmic Jewelbinder
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S2, 6 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				i(269864, {	-- Triumphant Satchel of Champion Mistcrests
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S2, 1 } },
					timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				}),
				-- Season 3
				i(284396, {	-- Celebratory Pack of Hero Prismcrests
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S3, 2 } },
					timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				}),
				i(284395, {	-- Triumphant Satchel of Champion Prismcrests
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S3, 1 } },
					timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				}),
				i(289896, {	-- Worldcore Jewelbinder
					cost = { { "i", THALASSIAN_TOKEN_OF_MERIT_S3, 6 } },
					timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				}),
			},
		}),
		n(243160, {	-- Zalle <Reagents>
			coord = { 44.9, 55.9, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				i(188152),	-- Gateway Control Shard
			},
		}),
		n(276363, {	-- Zul'jarra's Forces Representative <Renown Quartermaster>
			coord = { 39.5, 80.2, MAP.MIDNIGHT.SILVERMOON_CITY },
			sym = { { "sub", "common_vendor", 268228 } },	-- Jan'sari the Watchful <Renown Quartermaster>
			timeline = { ADDED_12_1_5 },
		}),
	}),
});
