---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KALIMDOR, THUNDER_BLUFF, {
	lore = "Thunder Bluff is the Tauren capital city located in the northern part of the region of Mulgore. The whole of the city is built on bluffs several hundred feet above the surrounding landscape, and is accessible by elevators on the southwestern and northeastern sides.",
	icon = 255144,
	isRaid = true,
	groups = {
		n(FACTIONS, {
			faction(FACTION_THUNDER_BLUFF, {	-- Thunder Bluff
				icon = 236454,
				OnTooltip = [[_.OnTooltipDB.RuneclothTurnIns]],
				races = HORDE_ONLY,
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(22, {	-- Thunder Bluff, Mulgore
				cr = 2995,	-- Tal <Wind Rider Master>
				coord = { 46.8, 50.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
			}),
		}),
		n(PROFESSIONS, {
			prof(FISHING),
		}),
		n(QUESTS, {
			q(6361, {	-- A Bundle of Hides
				qg = 3483,	-- Jahan Hawkwing <Leather & Mail Armor Merchant>
				qi = 16282,	-- Bundle of Hides (PQI!)
				coords = {
					{ 51.2, 29.0, THE_BARRENS },
				},
				races = { TAUREN },
				lvl = 10,
			}),
			q(7822, {	-- A Donation of Mageweave
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/60 Mageweave Cloth
						cost = {{ "i", 4338, 60 }},	-- 60x Mageweave Cloth
					}),
				},
			}),
			q(7823, {	-- A Donation of Runecloth
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Runecloth
						cost = {{ "i", 14047, 60 }},	-- 60x Runecloth
					}),
				},
			}),
			q(7821, {	-- A Donation of Silk
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/60 Silk Cloth
						cost = {{ "i", 4306, 60 }},	-- 60x Silk Cloth
					}),
				},
			}),
			q(7820, {	-- A Donation of Wool
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/60 Wool Cloth
						cost = {{ "i", 2592, 60 }},	-- 60x Wool Cloth
					}),
				},
			}),
			q(7825, {	-- Additional Runecloth [Thunder Bluff]
				sourceQuest = 7823,	-- A Donation of Runecloth
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				maxReputation = { FACTION_THUNDER_BLUFF, EXALTED },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Runecloth
						cost = {{ "i", 14047, 20 }},	-- 20x Runecloth
					}),
				},
			}),
			q(936, {	-- Assisting Arch Druid Runetotem [Orgrimmar]
				qg = 6929,	-- Innkeeper Gryshka
				coord = { 54.2, 68.4, ORGRIMMAR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 47,
			}),
			q(3762, {	-- Assisting Arch Druid Runetotem [Thunder Bluff]
				qg = 6746,	-- Innkeeper Pala
				coord = { 45.8, 64.4, THUNDER_BLUFF },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 47,
			}),
			q(3784, {	-- Assisting Arch Druid Runetotem [Undercity]
				qg = 6741,	-- Innkeeper Norman
				coord = { 67.6, 38.2, UNDERCITY },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 47,
			}),
			q(1845, {	-- Brutal Helm
				sourceQuest = 1844,	-- Chimaeric Horn
				qg = 6410,	-- Orm Stonehoof
				coord = { 39.0, 55.8, THUNDER_BLUFF },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					i(7130),	-- Brutal Helm
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, n(BURLY_BRAWL, {
				questID = 75300,	-- Burly Brawl HQT	-- TODO: Confirm if this is the same HQT.
				qgs = {
					207743,	-- Netali Proudwind <General Goods>
					207754,	-- Mooart
				},
				coord = { 28.8, 19.2, THUNDER_BLUFF },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				groups = {
					i(204716, {	-- Rune of Frenzied Assault
						classes = { WARRIOR },
						groups = {
							recipe(425447),	-- Engrave Pants - Frenzied Assault
						},
					}),
				},
			})),
			q(1844, {	-- Chimaeric Horn
				sourceQuest = 1840,	-- Orm Stonehoof and the Brutal Helm
				qg = 6410,	-- Orm Stonehoof
				coord = { 39.0, 55.8, THUNDER_BLUFF },
				maps = { STONETALON_MOUNTAINS },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Galvanized Horn
						provider = { "i", 6840 },	-- Galvanized Horn
						cr = 6167,	-- Chimaera Matriarch
					}),
				},
			}),
			q(1205, {	-- Deadmire
				qg = 3441,	-- Melor Stonehoof
				coord = { 61.52, 80.88, THUNDER_BLUFF },
				maps = { DUSTWALLOW_MARSH },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Deadmire's Tooth
						provider = { "i", 5945 },	-- Deadmire's Tooth
						coord = { 47.6, 56.6, DUSTWALLOW_MARSH },
						cr = 4841,	-- Deadmire
					}),
				},
			}),
			q(5644, {	-- Devouring Plague [Thunder Bluff]
				altQuests = {
					5646,	-- Devouring Plague [Orgrimmar]
					5679,	-- Devouring Plague [Undercity]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				classes = { PRIEST },
				races = { UNDEAD },
				lvl = 20,
				groups = {
					{
						recipeID = 2944,	-- Devouring Plague (Rank 1)
						rank = 1,
					},
				},
			}),
			q(1064, {	-- Forsaken Aid
				sourceQuest = 1063,	-- The Elder Crone
				qg = 4046,	-- Magatha Grimtotem
				coord = { 69.85, 30.91, THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 13,
			}),
			q(1136, {	-- Frostmaw
				sourceQuest = 1131,	-- Steelsnap
				qg = 3441,	-- Melor Stonehoof
				qi = 5838,	-- Kodo Skin Scroll
				coord = { 61.52, 80.88, THUNDER_BLUFF },
				maps = { ALTERAC_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/1 Frostmaw's Mane
						providers = {
							{ "i", 5811 },	-- Frostmaw's Mane
							{ "o", 1770 },	-- Flame of Uzel
							{ "i", 5810 },	-- Fresh Carcass
						},
						coord = { 37.0, 68.0, ALTERAC_MOUNTAINS },
						cr = 4504,	-- Frostmaw
					}),
					i(5810, {	-- Fresh Carcass
						crs = {
							2385,	-- Feral Mountain Lion
							2407,	-- Hulking Mountain Lion
							2406,	-- Mountain Lion
							2384,	-- Starving Mountain Lion
						},
					}),
					i(6720),	-- Spirit Hunter Headdress
				},
			}),
			q(768, {	-- Gathering Leather
				description =
					"This quest becomes available at Skinning skill level 1 when the character level requirement is met.",
				qg = 3050,	-- Veren Tallstrider
				coord = { 44.0, 44.6, THUNDER_BLUFF },
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				lvl = 4,
				groups = {
					objective(1, {	-- 0/12 Light Leather
						cost = {{ "i", 2318, 12 }},	-- 12x Light Leather
					}),
					i(5936),	-- Animal Skin Belt
					i(4962),	-- Double-layered Gloves
				},
			}),
			q(5656, {	-- Hex of Weakness [Thunder Bluff]
				altQuests = {
					5652,	-- Hex of Weakness [Orgrimmar]
					5654,	-- Hex of Weakness [Durotar]
					5655,	-- Hex of Weakness [Mulgore]
					5657,	-- Hex of Weakness [Undercity]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				classes = { PRIEST },
				races = { TROLL },
				lvl = 10,
				groups = {
					{
						recipeID = 9035,	-- Hex of Weakness (Rank 1)
						rank = 1,
					},
				},
			}),
			q(769, {	-- Kodo Hide Bag
				description =
					"This quest becomes available at Leatherworking skill level 10 when the character level requirement is met.",
				qg = 3050,	-- Veren Tallstrider
				coord = { 44.0, 44.6, THUNDER_BLUFF },
				requireSkill = LEATHERWORKING,
				races = HORDE_ONLY,
				lvl = 5,
				groups = {
					i(5083, {	-- Pattern: Kodo Hide Bag (RECIPE!)
						description =
							"This recipe is not soulbound and can be mailed to Horde alts.",
					}),
				},
			}),
			q(1130, {	-- Melor Sends Word
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.8, 59.0, THE_BARRENS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(3782, {	-- Morrowgrain Research (1/2)
				sourceQuest = 3761,	-- Un'Goro Soil
				qg = 5769,	-- Arch Druid Hamuul Runetotem
				qi = 11103,	-- Seed Voucher
				coord = { 78.4, 28.4, THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 47,
				groups = {
					i(11022),	-- Packet of Tharlendris Seeds
				},
			}),
			q(3786, {	-- Morrowgrain Research (2/2)
				sourceQuest = 3782,	-- Morrowgrain Research (1/2)
				qg = 9087,	-- Bashana Runetotem
				qi = 11020,	-- Evergreen Pouch (PQI!)
				coord = { 70.8, 33.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 47,
				groups = {
					objective(1, {	-- 0/10 Morrowgrain
						cost = {{ "i", 11040, 10 }},	-- 10x Morrowgrain
					}),
					i(11887),	-- Cenarion Circle Cache
				},
			}),
			q(3804, {	-- Morrowgrain to Thunder Bluff
				sourceQuest = 3786,	-- Morrowgrain Research (2/2)
				qg = 9087,	-- Bashana Runetotem
				coord = { 70.8, 33.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 47,
				groups = {
					objective(1, {	-- 0/10 Morrowgrain
						cost = {{ "i", 11040, 10 }},	-- 10x Morrowgrain
					}),
					i(11887),	-- Cenarion Circle Cache
				},
			}),
			q(6364, {	-- Return to Jahan / Return to Varg [CATA+]
				sourceQuest = 6363,	-- Tal the Wind Rider Master
				qg = 2995,	-- Tal
				qi = 16283,	-- Ahanu's Leather Goods
				coord = { 46.8, 50.0, THUNDER_BLUFF },
				maps = {
					THE_BARRENS,
				},
				races = { TAUREN },
				lvl = 10,
			}),
			q(6362, {	-- Ride to Thunder Bluff
				sourceQuest = 6361,	-- A Bundle of Hides
				qg = 3615,	-- Devrak
				qi = 16282,	-- Bundle of Hides (PQI!)
				coords = {
					{ 51.50, 30.34, THE_BARRENS },
				},
				races = { TAUREN },
				lvl = 10,
			}),
			q(5642, {	-- Shadowguard [Thunder Bluff]
				altQuests = {
					5643,	-- Shadowguard [Undercity]
					5680,	-- Shadowguard [Orgrimmar]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				classes = { PRIEST },
				races = { TROLL },
				lvl = 20,
				groups = {
					{
						recipeID = 18137,	-- Shadowguard (Rank 1)
						rank = 1,
					},
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(76156, {	-- Stalk With The Earthmother (1/3)
				qg = 205729,	-- Boarton Shadetotem <Rogue Trainer?>
				qi = 206159,	-- Venture Co Disguise
				coord = { 39.6, 65.6, THUNDER_BLUFF },
				maps = { MULGORE },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 6,
				groups = {
					objective(1, {	-- 0/5 Seaforium Mining Charge
						providers = {
							{ "i", 206157 },	-- Seaforium Mining Charge
							{ "o", 403041 },	-- Blasting Supplies
						},
						coord = { 61.0, 47.0, MULGORE },
					}),
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, q(76160, {	-- Stalk With The Earthmother (2/3)
				sourceQuest = 76156,	-- Stalk With The Earthmother (1/3)
				qg = 205729,	-- Boarton Shadetotem <Rogue Trainer?>
				qi = 206176,	-- Mortar and Pestle
				coord = { 39.6, 65.6, THUNDER_BLUFF },
				maps = { MULGORE },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 6,
				groups = {
					objective(1, {	-- 0/1 Pine Salve
						providers = {
							{ "i", 206175 },	-- Pine Salve
							{ "o", 403105 },	-- Windfury Cone
							{ "i", 206176 },	-- Mortar and Pestle
							{ "i", 206170 },	-- Windfury Cone
						},
						coord = { 53.48, 9.37, MULGORE },
					}),
					i(206177),	-- Pine Nut Butter
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, q(76240, {	-- Stalk With The Earthmother (3/3)
				sourceQuest = 76160,	-- Stalk With The Earthmother (2/3)
				qg = 205729,	-- Boarton Shadetotem <Rogue Trainer?>
				qi = 206344,	-- Knife Set (QI!)
				coord = { 39.6, 65.6, THUNDER_BLUFF },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 6,
				groups = {
					objective(1, {	-- 0/1 Fish Chunks
						provider = { "i", 206345 },	-- Fish Chunks (QI!)
						costs = {
							{ { "i", 206344, 1 } },	-- Knife Set (QI!)
							{ { "i", 6291, 1 } },	-- Raw Brilliant Smallfish
						},
					}),
					recipe(674, {	-- Dual Wield
						classes = { SHAMAN },
					}),
					recipe(410104, {	-- Engrave Gloves - Lava Lash
						classes = { SHAMAN },
					}),
				},
			})),
			q(1131, {	-- Steelsnap
				sourceQuest = 1130,	-- Melor Sends Word
				qg = 3441,	-- Melor Stonehoof
				coord = { 61.51, 80.88, THUNDER_BLUFF },
				maps = { THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Steelsnap's Rib
						provider = { "i", 5837 },	-- Steelsnap's Rib
						coord = { 13.6, 28.0, THOUSAND_NEEDLES },
						cr = 4548,	-- Steelsnap
					}),
				},
			}),
			q(6363, {	-- Tal the Wind Rider Master
				sourceQuest = 6362,	-- Ride to Thunder Bluff
				qg = 8359,	-- Ahanu
				qi = 16283,	-- Ahanu's Leather Goods
				coord = { 45.74, 55.86, THUNDER_BLUFF },
				maps = {
					THE_BARRENS,
				},
				races = { TAUREN },
				lvl = 10,
			}),
			q(1086, {	-- The Flying Machine Airport
				sourceQuest = 1067,	-- Return to Thunder Bluff
				qg = 3419,	-- Apothecary Zamah
				coord = { 22.85, 20.90, THUNDER_BLUFF },
				maps = { STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- Place the Toxic Fogger
						provider = { "i", 5638 },	-- Toxic Fogger
						coord = { 66.0, 45.0, STONETALON_MOUNTAINS },
					}),
				},
			}),
			q(1195, {	-- The Sacred Flame (1/3)
				qg = 4721,	-- Zangen Stonehoof
				coord = { 54.97, 51.32, THUNDER_BLUFF },
				maps = { ASHENVALE },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Etched Phial
						providers = {
							{ "i", 5868 },	-- Filled Etched Phial
							{ "i", 5867 },	-- Etched Phial
						},
						coord = { 60.0, 72.0, ASHENVALE },
					}),
					i(5867, {	-- Etched Phial
						cr = 4054,	-- Laughing Sister
					}),
				},
			}),
			q(1196, {	-- The Sacred Flame (2/3)
				sourceQuest = 1195,	-- The Sacred Flame (1/3)
				qg = 4721,	-- Zangen Stonehoof
				qi = 5868,	-- Filled Etched Phial
				coord = { 54.97, 51.32, THUNDER_BLUFF },
				maps = { THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(1197, {	-- The Sacred Flame (3/3)
				sourceQuest = 1196,	-- The Sacred Flame (2/3)
				qg = 4722,	-- Rau Cliffrunner
				qi = 5868,	-- Filled Etched Phial
				coord = { 46.13, 51.69, THOUSAND_NEEDLES },
				cost = { { "i", 5869, 1 } },	-- 1x Cloven Hoof
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Cloven Hoof
						providers = {
							{ "i", 5869 },	-- Cloven Hoof
							{ "o", 20807 },	-- Ancient Brazier
						},
						coord = { 42.0, 35.0, THOUSAND_NEEDLES },
					}),
					i(6739),	-- Cliffrunner's Aim
					i(6740),	-- Azure Sash
				},
			}),
			q(5663, {	-- Touch of Weakness [Thunder Bluff]
				altQuests = {
					5658,	-- Touch of Weakness [Undercity]
					5660,	-- Touch of Weakness [Durotar]
					5661,	-- Touch of Weakness [Mulgore]
					5662,	-- Touch of Weakness [Orgrimmar]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				classes = { PRIEST },
				races = { UNDEAD },
				lvl = 10,
				groups = {
					{
						recipeID = 2652,	-- Touch of Weakness (Rank 1)
						rank = 1,
					},
				},
			}),
			q(3761, {	-- Un'Goro Soil
				sourceQuests = {
					936,	-- Assisting Arch Druid Runetotem [Orgrimmar]
					3762,	-- Assisting Arch Druid Runetotem [Thunder Bluff]
					3784,	-- Assisting Arch Druid Runetotem [Undercity]
				},
				qg = 5769,	-- Arch Druid Hamuul Runetotem
				coord = { 78.4, 28.4, THUNDER_BLUFF },
				maps = { UNGORO_CRATER },
				races = HORDE_ONLY,
				lvl = 47,
				groups = {
					objective(1, {	-- 0/20 Un'Goro Soil
						cost = {{ "i", 11018, 20 }},	-- 20x Un'Goro Soil
					}),
				},
			}),
			q(264, {	-- Until Death Do Us Part
				qg = 5543,	-- Clarice Foster
				qi = 6145,	-- Clarice's Pendant
				coord = { 28.19, 25.31, THUNDER_BLUFF },
				maps = { SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 12,
			}),
		}),
		n(VENDORS, {
			n(8359, {	-- Ahanu <Leather Armor Merchant>
				coord = { 45.6, 55.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
				},
			}),
			n(9087, {	-- Bashana Runetotem
				sourceQuest = 3786,	-- Morrowgrain Research
				coord = { 70.8, 33.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(11020, {	-- Evergreen Pouch
						groups = {
							i(11024, {	-- Evergreen Herb Casing
								cost = {
									{ "i", 11020, 1 },	-- Evergreen Pouch
									{ "i", 11018, 2 },	-- Un'Goro Soil
									{ "i", 11022, 1 },	-- Packet of Tharlendris Seeds
								},
								groups = {
									i(11040),	-- Morrowgrain
								},
							}),
						},
					}),
					i(11022),	-- Packet of Tharlendris Seeds
				},
			}),
			n(3019, {	-- Delgo Ragetotem <Axe Merchant>
				coord = { 53.8, 57.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					926,	-- Battle Axe
					2025,	-- Bearded Axe
					2523,	-- Bullova
					2029,	-- Cleaver
					2522,	-- Crescent Axe
					927,	-- Double Axe
					2530,	-- Francisca
					2531,	-- Great Axe
					853,	-- Hatchet
					12249,	-- Merciless Axe
					1196,	-- Tabar
					37,	-- Worn Axe
				}},
				groups = {
					i(12249, {	-- Merciless Axe
						isLimited = true,
					}),
				},
			}),
			n(8360, {	-- Elki <Mail Armor Merchant>
				coord = { 45.2, 56.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CHAINMAIL,	-- Chainmail
						SymSelector.VENDOR_SCALEMAIL,	-- Scalemail
					},
					{ "pop" },
					{ "select", "itemID",
						17187,	-- Banded Buckler
						2445,	-- Large Metal Shield
						17188,	-- Ringed Buckler
						1202,	-- Wall Shield
					},
				},
			}),
			n(3020, {	-- Etu Ragetotem <Mace & Staff Merchant>
				coord = { 58.2, 52.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					925,	-- Flail
					1197,	-- Giant Mace
					2030,	-- Gnarled Staff
					2028,	-- Hammer
					928,	-- Long Staff
					852,	-- Mace
					924,	-- Maul
					20981,	-- Neophyte's Mace
					854,	-- Quarter Staff
					2026,	-- Rock Hammer
				}},
			}),
			n(3003, {	-- Fyr Mistrunner <Bread Vendor>
				coord = { 41.4, 53.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_BREAD"),	-- Bread
					{ "pop" },
				},
			}),
			n(3093, {	-- Grod <Leather Armor Merchant>
				coord = { 42.4, 43.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_BATTERED_LEATHER,	-- Battered Leather
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
					{ "select", "itemID",
						2370,	-- Battered Leather Harness
					},
				},
			}),
			n(8401, {	-- Halpa <Prairie Dog Vendor>
				coord = { 62.2, 58.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(10394),	-- Brown Prairie Dog (PET!)
				},
			}),
			n(8358, {	-- Hewa <Cloth Armor Merchant>
				coord = { 45.6, 56.7, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_HEAVY_WEAVE,	-- Heavy Weave
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
					},
					{ "pop" },
					{ "select", "itemID",
						16059,	-- Common Brown Shirt
						3428,	-- Common Grey Shirt
						16060,	-- Common White Shirt
					},
				},
			}),
			n(3018, {	-- Hogor Thunderhoof <Guns Merchant>
				coord = { 55.6, 56.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					3024,	-- Bkp 2700 Enforcer
					2511,	-- Hunter's Boomstick
					3023,	-- Large Bore Blunderbuss
					2509,	-- Ornate Blunderbuss
				}},
				groups = {
					i(2510),	-- Solid Blunderbuss
				},
			}),
			n(2997, {	-- Jyn Stonehoof <Weapons Merchant>
				coord = { 41.6, 62.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2025,	-- Bearded Axe
					1194,	-- Bastard Sword
					2479,	-- Broad Axe
					1198,	-- Claymore
					2130,	-- Club
					2029,	-- Cleaver
					2492,	-- Cudgel
					851,	-- Cutlass
					2139,	-- Dirk
					2024,	-- Espadon
					2488,	-- Gladius
					2030,	-- Gnarled Staff
					1197,	-- Giant Mace
					2028,	-- Hammer
					2134,	-- Hand Axe
					853,	-- Hatchet
					2511,	-- Hunter's Boomstick
					2207,	-- Jambiya
					2491,	-- Large Axe
					2480,	-- Large Club
					852,	-- Mace
					2509,	-- Ornate Blunderbuss
					2208,	-- Poniard
					854,	-- Quarter Staff
					2026,	-- Rock Hammer
					2027,	-- Scimitar
					2132,	-- Short Staff
					2131,	-- Shortsword
					2494,	-- Stiletto
					1196,	-- Tabar
					2490,	-- Tomahawk
					2489,	-- Two-Handed Sword
					2495,	-- Walking Stick
					2493,	-- Wooden Mallet
				}},
			}),
			n(3021, {	-- Kard Ragetotem <Sword & Dagger Merchant>
				coord = { 53.6, 56.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2520,	-- Broadsword
					1198,	-- Claymore
					851,	-- Cutlass
					922,	-- Dacian Falx
					2024,	-- Espadon
					2528,	-- Falchion
					2207,	-- Jambiya
					2209,	-- Kris
					923,	-- Longsword
					2526,	-- Main Gauche
					2208,	-- Poniard
					20977,	-- Recruit's Shortsword
					2534,	-- Rondel
					2027,	-- Scimitar
					20982,	-- Sharp Dagger
				}},
			}),
			n(3025, {	-- Kaga Mistrunner <Meat Vendor>
				coord = { 52.3, 47.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_MEAT"),	-- Meat
					{ "pop" },
				},
			}),
			n(3015, {	-- Kuna Thunderhorn <Bowyer & Fletching Goods>
				coord = { 46.8, 45.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					3027,	-- Heavy Recurve Bow
					3026,	-- Reinforced Bow
				}},
				groups = {
					i(11303, {	-- Fine Shortbow
						isLimited = true,
					}),
					i(11307, {	-- Massive Longbow
						isLimited = true,
					}),
					i(11306, {	-- Sturdy Recurve
						isLimited = true,
					}),
				},
			}),
			n(3002, {	-- Kurm Stonehoof <Mining Supplies>
				coord = { 34.35, 56.58, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{ "sub", "common_vendor", 4599 }},	-- Sarah Killan <Mining Supplies>
			}),
			n(8362, {	-- Kuruk <General Goods>
				coord = { 39.0, 64.4, THUNDER_BLUFF },	-- Wayfarer's Rest
				races = HORDE_ONLY,
				sym = {{ "select","itemID",
					4498,	-- Brown Leather Satchel
					4497,	-- Heavy Brown Bag
					4499,	-- Huge Brown Sack
					1179,	-- Ice Cold Milk
					4496,	-- Small Brown Pouch
				}},
			}),
			n(3005, {	-- Mahu <Tailoring Supplies> [CATA+] / <Leatherworking & Tailoring Supplies>
				coord = { 43.8, 45.1, THUNDER_BLUFF },
				sym = { {"sub", "common_vendor", 5565} },	-- Jillian Tanner <Leatherworking Supplies>
				races = HORDE_ONLY,
				groups = appendGroups(
					{
					i(10311, {	-- Pattern: Orange Martial Shirt (RECIPE!)
						isLimited = true,
					}),
					i(5771, {	-- Pattern: Red Linen Bag (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
					i(10325, {	-- Pattern: White Wedding Dress (RECIPE!)
						isLimited = true,
					}),
				}),
			}),
			n(3027, {	-- Naal Mistrunner <Cooking Supplies>
				coord = { 51.0, 52.5, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(6330),	-- Recipe: Bristle Whisker Catfish (RECIPE!)
					i(6328),	-- Recipe: Longjaw Mud Snapper (RECIPE!)
					i(21219),	-- Recipe: Sagefish Delight (RECIPE!)
					i(21099),	-- Recipe: Smoked Sagefish (RECIPE!)
				},
			}),
			n(3017, {	-- Nan Mistrunner <Fruit Vendor>
				coord = { 47.3, 42.4, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_FRUIT"),	-- Fruit
					{ "pop" },
				},
			}),
			n(3012, {	-- Nata Dawnstrider <Enchanting Supplies>
				coord = { 44.9, 37.7, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select","itemID",
						20753,	-- Formula: Lesser Wizard Oil (RECIPE!)
						20752,	-- Formula: Minor Mana Oil (RECIPE!)
						20758,	-- Formula: Minor Wizard Oil (RECIPE!)
						6342,	-- Formula: Enchant Chest - Minor Mana (RECIPE!)
						22307,	-- Pattern: Enchanted Mageweave Pouch (RECIPE!)
					},
				},
				groups = {
					i(6349, {	-- Formula: Enchant 2H Weapon - Lesser Intellect (RECIPE!)
						isLimited = true,
					}),
					i(6377, {	-- Formula: Enchant Boots - Minor Agility (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3014, {	-- Nida Winterhoof <Herbalism Supplies>
				coord = { 49.2, 39.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(3422),	-- Beautiful Wildflowers
					i(3420),	-- Black Rose
					i(3424),	-- Bouquet Of Black Roses
					i(3423),	-- Bouquet Of White Roses
					i(3419),	-- Red Rose
					i(3421),	-- Simple Wildflowers
				},
			}),
			n(8398, {	-- Ohanko <Two Handed Weapon Merchant>
				coord = { 53.6, 56.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					23346,	-- Battleworn Claymore
					52557,	-- Battleworn Hammer
					2523,	-- Bullova
					2531,	-- Great Axe
					2521,	-- Flamberge
					73210,	-- Trainee's Sword
					2525,	-- War Hammer
					2533,	-- War Maul
					57244,	-- Warder's Spear
					12282,	-- Worn Battleaxe
					49778,	-- Worn Greatsword
					57243,	-- Worn Spear
					52532,	-- Worn Wood Chopper
					2529,	-- Zweihander
				}},
			}),
			n(8364, {	-- Pakwa <Bag Vendor>
				coord = { 39.31, 64.28, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(4498),	-- Brown Leather Satchel
					i(4497),	-- Heavy Brown Bag
					i(4499),	-- Huge Brown Sack
					i(4496),	-- Small Brown Pouch
				},
			}),
			n(3029, {	-- Sewa Mistrunner <Fishing Supplies>
				coord = { 55.8, 47.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(6325),	-- Recipe: Brilliant Smallfish (RECIPE!)
					i(6330),	-- Recipe: Bristle Whisker Catfish (RECIPE!)
				},
			}),
			n(8363, {	-- Shadi Mistrunner <Trade Supplies>
				coord = { 40.6, 64.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
			}),
			n(3022, {	-- Sunn Ragetotem <Staff Merchant>
				coord = { 49.6, 49.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2527,	-- Battle Staff
					2535,	-- War Staff
				}},
			}),
			n(3023, {	-- Sura Wildmane <War Harness Vendor>
				coord = { 51.8, 54.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					6526,	-- Battle Harness
					6523,	-- Buckled Harness
					6525,	-- Grunt's Harness
					6524,	-- Studded Leather Harness
				}},
			}),
			n(3092, {	-- Tagain <Cloth Armor Merchant>
				coord = { 43.4, 43.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_EMBROIDERED,	-- Embroidered
						SymSelector.VENDOR_HEAVY_WEAVE,	-- Heavy Weave
						SymSelector.VENDOR_KNITTED,	-- Knitted
						SymSelector.VENDOR_PADDED,	-- Padded
						SymSelector.VENDOR_ROBES,	-- Robes
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
					},
					{ "pop" },
				},
			}),
			n(3016, {	-- Tand <Basket Weaver>
				coord = { 49.1, 34.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{ "select","itemID",
					4498,	-- Brown Leather Satchel
					4497,	-- Heavy Brown Bag
					4496,	-- Small Brown Pouch
				}},
			}),
			n(2999, {	-- Taur Stonehoof <Blacksmithing Supplies>
				coord = { 39.8, 55.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
			}),
			n(5189, {	-- Thrumn <Tabard Vendor>
				coord = { 38.0, 63.0, THUNDER_BLUFF },
				sym = { {"sub", "common_vendor", 5188} },	-- Garyl <Tabard Vendor>
				races = HORDE_ONLY,
			}),
		}),
	},
});
