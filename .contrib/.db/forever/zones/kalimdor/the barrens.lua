---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_YOU_TO_EARN_A_TOTAL_OF_LEGACY_DESCRIPTION = createLocalizationString({
	readable = "Requires you to earn a total of 15 Legacy Points.",
	constant = "REQUIRES_YOU_TO_EARN_A_TOTAL_OF_LEGACY_DESCRIPTION",
	export = true,
	text = {
		en = "Requires you to earn a total of 15 Legacy Points.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要你总共获得 15 点传承点数。",
		-- TODO: tw = "",
	},
});
local REQUIRES_YOU_TO_EARN_A_TOTAL_OF_LEGACY_57E14_DESCRIPTION = createLocalizationString({
	readable = "Requires you to earn a total of 25 Legacy Points.",
	constant = "REQUIRES_YOU_TO_EARN_A_TOTAL_OF_LEGACY_57E14_DESCRIPTION",
	export = true,
	text = {
		en = "Requires you to earn a total of 25 Legacy Points.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要你总共获得 25 点传承点数。",
		-- TODO: tw = "",
	},
});

ExportDB.OnTooltipDB.ForRatchet = [[~function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < 42000 then
		local addRepInfo = _.Modules.FactionData.AddReputationTooltipInfo;
		if reputation < 20999 then
			addRepInfo(tooltipInfo, reputation, "Kill Pirates in Ratchet (To 11999 Honored)", 5, 20999);
		end
		addRepInfo(tooltipInfo, reputation, "Kill Pirates in Tanaris", 2.5, 42000);
	end
end]];

maproot(MAP.KALIMDOR, MAP.THE_BARRENS, {
	lore = "The Barrens is a vast, arid savannah. Dust devils swirl across the dry land and canyons cut the earth. Despite its inhospitable nature, numerous trade routes, including the major Gold Road, cross the Barrens. Centaur raiding parties are a constant threat, as are lions and thunder lizards. The orcs and tauren drove the quilboar tribes out of their lands, and the creatures now lair in the Barrens.\n\nIronforge dwarves have discovered a great Titan ruin in this region, and an enormous dig site and settlement has sprung up around it. Called Bael Modan, this fortified city is a common stop for the caravans that trundle across the dusty landscape. The goblin city of Ratchet, full of clanging coins, shining lights and debauchery, sprawls on the Barrens' eastern coast.",
	icon = 236717,
	groups = {
		n(ACHIEVEMENTS, {
			ach(750),	-- Explore The Barrens
		}),
		explorationHeader({
			exploration(1700),	-- Agama'gor
			exploration(359),	-- Bael Modan
			exploration(1701),	-- Blackthorn Ridge
			exploration(381),	-- Boulder Lode Mine
			exploration(1698),	-- Bramblescar
			exploration(378),	-- Camp Taurajo
			exploration(384),	-- Dreadmist Peak
			exploration(379),	-- Far Watch Post
			exploration(390),	-- Field of Giants
			exploration(1704),	-- Grol'dom Farm
			exploration(1702),	-- Honor's Stand
			exploration(387),	-- Lushwater Oasis
			exploration(385),	-- Northwatch Hold
			exploration(1697),	-- Raptor Grounds
			exploration(392),	-- Ratchet
			exploration(1316),	-- Razorfen Downs
			exploration(1717),	-- Razorfen Kraul
			exploration(380),	-- The Crossroads
			exploration(383),	-- The Dry Hills
			exploration(386),	-- The Forgotten Pools
			exploration(391),	-- The Merchant Coast
			exploration(1703),	-- The Mor'shan Rampart
			exploration(382),	-- The Sludge Fen
			exploration(388),	-- The Stagnant Oasis
			exploration(1699),	-- Thorn Hill
		}),
		n(FACTIONS, {
			faction(FACTION_RATCHET, {	-- Ratchet
				icon = 133784,
				OnTooltip = [[_.OnTooltipDB.ForRatchet]],
				maps = { MAP.TANARIS },
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(77, {	-- Camp Taurajo, The Barrens
				cr = 10378,	-- Omusa Thunderhorn <Wind Rider Master>
				coord = { 44.4, 59.0, MAP.THE_BARRENS },
				races = HORDE_ONLY,
			}),
			fp(25, {	-- Crossroads, The Barrens
				cr = 3615,	-- Devrak <Wind Rider Master>
				coord = { 51.4, 30.2, MAP.THE_BARRENS },
				races = HORDE_ONLY,
			}),
			fp(80, {	-- Ratchet, The Barrens
				cr = 16227,	-- Bragok <Flight Master>
				coord = { 63.0, 37.0, MAP.THE_BARRENS },
			}),
		}),
		prof(FISHING, {
			i(6651, {	-- Broken Wine Bottle
				description = [[~L.DROPS_FROM_FISHING_IN_THE_SLUDGE_FEN_DESCRIPTION]],
			}),
		}),
		lockpicking({
			o(3714, {	-- Alliance Strongbox
				coord = { 49.6, 83.6, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				requireSkill = LOCKPICKING,
				learnedAt = 1,
			}),
			o(123330, {	-- Buccaneer's Strongbox
				coord = { 65.0, 45.4, MAP.THE_BARRENS },
				requireSkill = LOCKPICKING,
				learnedAt = 1,
			}),
			o(129127, {	-- Gallywix's Lockbox
				coord = { 54.7, 5.6, MAP.THE_BARRENS },
				cost = { { "i", 8072, 1 } },	-- Silixiz's Tower Key
				requireSkill = LOCKPICKING,
				learnedAt = 70,
				groups = {
					i(8073),	-- Cache of Zanzil's Altered Mixture (QI!)
				},
			}),
			o(123462, {	-- The Jewel of the Southsea
				coord = { 65.0, 45.4, MAP.THE_BARRENS },
				requireSkill = LOCKPICKING,
				learnedAt = 25,
				groups = {
					i(7968, {	-- Southsea Treasure
						description = [[~L.WHEN_YOU_OPEN_THE_CHEST_POLLY_WILL_SPAWN_DESCRIPTION]],
						cost = {{ "i", 7970, 1 }},	-- E.C.A.C.
						cr = 7168,	-- Polly
					}),
				},
			}),
			o(105176, {	-- Venture Co. Strongbox
				coord = { 61.8, 3.9, MAP.THE_BARRENS },
				requireSkill = LOCKPICKING,
				learnedAt = 1,
			}),
		}),
		n(PROFESSIONS, {
			prof(BLACKSMITHING, {
				n(3478, {	-- Traugh <Expert Blacksmith>
					coord = { 51.2, 28.8, MAP.THE_BARRENS },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("BLACKSMITHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(COOKING, {
				n(8306, {	-- Duhng <Cook>
					coord = { 55.2, 31.8, MAP.THE_BARRENS },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("COOKING_APPRENTICE"),
						SymSelector.select("COOKING_JOURNEYMAN"),
						SymSelector.select("COOKING_EXPERT"),
						SymSelector.select("COOKING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(ENGINEERING, {
				n(3494, {	-- Tinkerwiz <Journeyman Engineer>
					coord = { 62.6, 36.2, MAP.THE_BARRENS },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("ENGINEERING_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(LEATHERWORKING, {
				n(3703, {	-- Krulmoo Fullmoon <Expert Leatherworker>
					coord = { 44.8, 59.4, MAP.THE_BARRENS },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("LEATHERWORKING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(SKINNING, {
				n(6387, {	-- Dranh <Skinner>
					coord = { 45.0, 59.0, MAP.THE_BARRENS },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("SKINNING_APPRENTICE"),
						SymSelector.select("SKINNING_JOURNEYMAN"),
						SymSelector.select("SKINNING_EXPERT"),
						SymSelector.select("SKINNING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(TAILORING, {
				n(3484, {	-- Kil'hala <Journeyman Tailor>
					coord = { 52.2, 31.6, MAP.THE_BARRENS },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("TAILORING_APPRENTICE"),
						{"pop"},
					},
				}),
				n(3704, {	-- Mahani <Expert Tailor>
					coord = { 44.8, 59.4, MAP.THE_BARRENS },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("TAILORING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(79007, {	-- ... and that note you found (H)
				providers = {
					{ "o", 415106 },	-- Burned-Out Remains
					{ "o", 424010 },	-- Nailed Plank
				},
				coords = {
					{ 46.4, 73.9, THE_BARRENS },
					{ 37.5, 50.8, WESTFALL },
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 14,
				sym = {{ "select", "itemID",
					2459,	-- Swiftness Potion
					3388,	-- Strong Troll's Blood Potion
				}},
			}),
			q(1153, {	-- A New Ore Sample
				sourceQuest = 893,	-- Weapons of Choice
				qg = 3433,	-- Tatternack Steelforge
				coord = { 45.10, 57.69, MAP.THE_BARRENS },
				maps = { MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Unrefined Ore Sample
						provider = { "i", 5842 },	-- Unrefined Ore Sample
						crs = {
							4116,	-- Gravelsnout Surveyor
							4113,	-- Gravelsnout Digger
							14427,	-- Gibblesnik
						},
					}),
					i(6741),	-- Orcish War Sword
				},
			}),
			q(5043, {	-- Agamaggan's Agility
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(5042, {	-- Agamaggan's Strength
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(880, {	-- Altered Beings
				sourceQuest = 877,	-- The Stagnant Oasis
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.26, 31.92, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/8 Altered Snapjaw Shell
						provider = { "i", 5098 },	-- Altered Snapjaw Shell
						cr = 3461,	-- Oasis Snapjaw
					}),
				},
			}),
			q(853, {	-- Apothecary Zamah
				sourceQuest = 848,	-- Fungal Spores
				qg = 3390,	-- Apothecary Helbrim
				qi = 5027,	-- Rendered Spores
				coord = { 51.44, 30.15, MAP.THE_BARRENS },
				maps = { MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 10,
				sym = {{ "select", "itemID",
					2458,	-- Elixir of Minor Fortitude
					2457,	-- Elixir of Minor Agility
					2456,	-- Minor Rejuvenation Potion
					2459,	-- Swiftness Potion
				}},
				groups = {
					i(5340),	-- Cauldron Stirrer
				},
			}),
			q(879, {	-- Betrayal from Within (1/2)
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/1 Kuz's Skull
						provider = { "i", 5074 },	-- Kuz's Skull
						coord = { 44.6, 79.8, MAP.THE_BARRENS },
						cr = 3436,	-- Kuz
					}),
					objective(2, {	-- 0/1 Nak's Skull
						provider = { "i", 5073 },	-- Nak's Skull
						coord = { 43.8, 83.6, MAP.THE_BARRENS },
						cr = 3434,	-- Nak
					}),
					objective(3, {	-- 0/1 Lok's Skull
						provider = { "i", 5072 },	-- Lok's Skull
						coord = { 40.2, 80.6, MAP.THE_BARRENS },
						cr = 3435,	-- Lok Orcbane
					}),
				},
			}),
			q(906, {	-- Betrayal from Within (2/2)
				sourceQuest = 879,	-- Betrayal from Within (1/2)
				qg = 3430,	-- Mangletooth
				qi = 5072,	-- Lok's Skull
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					i(5316),	-- Barkshell Tunic
					i(5317),	-- Dry Moss Tunic
				},
			}),
			q(5052, {	-- Blood Shards of Agamaggan
				sourceQuest = 878,	-- Tribes at War
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/1 Blood Shard
						cost = {{ "i", 5075, 1 }},	-- Blood Shard
					}),
				},
			}),
			q(95494, {	-- Bruised Pride and Lion Hides
				qg = 3682,	-- Vrang Wildgore <Weaponsmith & Armorcrafter>
				coord = { 43.8, 12.21, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- Savannah Lion Hide
						provider = { "i", 269715 },	-- Savannah Lion Hide (QI!)
					}),
				},
			}),
			q(1838, {	-- Brutal Armor
				sourceQuest = 1825,	-- Speak with Thun'grim
				qg = 5878,	-- Thun'grim Firegaze
				qi = 7587,	-- Thun'grim's Instructions
				coord = { 57.23, 30.34, MAP.THE_BARRENS },
				maps = { MAP.HILLSBRAD_FOOTHILLS, MAP.RAZORFEN_KRAUL, MAP.STONETALON_MOUNTAINS },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/15 Smoky Iron Ingot
						provider = { "i", 7126 },	-- Smoky Iron Ingot
						crs = {
							3999,	-- Windshear Digger
							4003,	-- Windshear Geomancer
							4004,	-- Windshear Overlord
							4002,	-- Windshear Stonecutter
							4001,	-- Windshear Tunnel Rat
							3998,	-- Windshear Vermin
						},
					}),
					objective(2, {	-- 0/10 Powdered Azurite
						provider = { "i", 7127 },	-- Powdered Azurite
						cr = 2269,	-- Hillsbrad Miner
					}),
					objective(3, {	-- 0/10 Iron Bar
						cost = {{ "i", 3575, 10 }},	-- 10x Iron Bar
					}),
					objective(4, {	-- 0/1 Vial of Phlogiston
						provider = { "i", 6841 },	-- Vial of Phlogiston
						cr = 6168,	-- Roogug
					}),
				},
			}),
			q(1848, {	-- Brutal Hauberk
				sourceQuest = 1838,	-- Brutal Armor
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.23, 30.34, MAP.THE_BARRENS },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					i(7133),	-- Brutal Hauberk
				},
			}),
			q(2983, {	-- Call of Fire (1/5) [Durotar]
				qg = 3173,	-- Swart <Shaman Trainer>
				coord = { 54.4, 42.6, MAP.DUROTAR },
				classes = { SHAMAN },
				races = { ORC, TAUREN, TROLL },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(2984, {	-- Call of Fire (1/5) [Mulgore]
				qg = 3066,	-- Narm Skychaser <Shaman Trainer>
				coord = { 48.4, 59.2, MAP.MULGORE },
				races = { ORC, TAUREN },
				classes = { SHAMAN },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(1522, {	-- Call of Fire (1/5) [Orgrimmar]
				qg = 5892,	-- Searn Firewarder
				coord = { 37.8, 37.4, MAP.ORGRIMMAR },
				classes = { SHAMAN },
				races = { ORC, TAUREN, TROLL },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(1523, {	-- Call of Fire (1/5) [Thunder Bluff]
				qg = 5906,	-- Xanis Flameweaver
				coord = { 25.2, 21.0, MAP.THUNDER_BLUFF },
				classes = { SHAMAN },
				races = { ORC, TAUREN, TROLL },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(1524, {	-- Call of Fire (2/5)
				sourceQuests = {
					1522,	-- Call of Fire (1/5) [Orgrimmar]
					1523,	-- Call of Fire (1/5) [Thunder Bluff]
					2983,	-- Call of Fire (1/5) [Durotar]
					2984,	-- Call of Fire (1/5) [Mulgore]
				},
				qg = 5907,	-- Kranal Fiss
				coord = { 55.8, 20.0, MAP.THE_BARRENS },
				races = { ORC, TAUREN, TROLL },
				classes = { SHAMAN },
				lvl = 10,
				groups = {
					i(6653),	-- Torch of the Dormant Flame
				},
			}),
			q(1525, {	-- Call of Fire (3/5)
				sourceQuest = 1524,	-- Call of Fire (2/5)
				qg = 5900,	-- Telf Joolam
				coord = { 38.6, 58.8, MAP.DUROTAR },
				races = { ORC, TAUREN, TROLL },
				classes = { SHAMAN },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Fire Tar
						provider = { "i", 5026 },	-- Fire Tar
						crs = {
							3269,	-- Razormane Geomancer
							3271,	-- Razormane Mystic
							3268,	-- Razormane Thornweaver
							3267,	-- Razormane Water Seeker
						},
					}),
					objective(2, {	-- 0/1 Reagent Pouch
						provider = { "i", 6652 },	-- Reagent Pouch
						cr = 3199,	-- Burning Blade Cultist
					}),
					i(6636),	-- Fire Sapta
				},
			}),
			q(1526, {	-- Call of Fire (4/5)
				sourceQuest = 1525,	-- Call of Fire (3/5)
				qg = 5900,	-- Telf Joolam
				qi = 6653,	-- Torch of the Dormant Flame
				coord = { 38.6, 58.8, MAP.DUROTAR },
				races = { ORC, TAUREN, TROLL },
				classes = { SHAMAN },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Glowing Ember
						providers = {
							{ "i", 6655 },	-- Glowing Ember
							{ "i", 6636 },	-- Fire Sapta
						},
						coord = { 38.6, 58.2, MAP.DUROTAR },
						cr = 5893,	-- Minor Manifestation of Fire
					}),
				},
			}),
			q(1527, {	-- Call of Fire (5/5)
				sourceQuest = 1526,	-- Call of Fire (4/5)
				provider = { "o", 61934 },	-- Brazier of the Dormant Flame
				coord = { 38.9, 58.2, MAP.DUROTAR },
				races = { ORC, TAUREN, TROLL },
				classes = { SHAMAN },
				lvl = 10,
				groups = {
					recipe(3599),	-- Searing Totem
					i(5176, {	-- Fire Totem
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
					}),
					i(6654),	-- Torch of the Eternal Flame
					i(263412, {	-- Totem of Charged Flames
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(2985, {	-- Call of Water (1/9) [Durotar]
				qg = 3173,	-- Swart <Shaman Trainer>
				coord = { 54.4, 42.6, MAP.DUROTAR },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(2986, {	-- Call of Water (1/9) [Mulgore]
				qg = 3066,	-- Narm Skychaser <Shaman Trainer>
				coord = { 48.4, 59.2, MAP.MULGORE },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1528, {	-- Call of Water (1/9) [Orgrimmar]
				qg = 5892,	-- Searn Firewarder
				coord = { 38.0, 37.7, MAP.ORGRIMMAR },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1529, {	-- Call of Water (1/9) [Thunder Bluff]
				qg = 5906,	-- Xanis Flameweaver
				coord = { 25.2, 20.5, MAP.THUNDER_BLUFF },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1530, {	-- Call of Water (2/9)
				sourceQuests = {
					2985,	-- Call of Water (1/9) [Durotar]
					2986,	-- Call of Water (1/9) [Mulgore]
					1528,	-- Call of Water (1/9) [Orgrimmar]
					1529,	-- Call of Water (1/9) [Thunder Bluff]
				},
				qg = 5901,	-- Islen Waterseer
				coord = { 65.8, 43.8, MAP.THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
			}),
			q(1535, {	-- Call of Water (3/9)
				sourceQuest = 1530,	-- Call of Water (2/9)
				qg = 5899,	-- Brine
				coord = { 43.4, 77.4, MAP.THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Brown Waterskin
						providers = {
							{ "i", 7766 },	-- Filled Brown Waterskin
							{ "i", 7766 },	-- Empty Brown Waterskin
						},
						coord = { 44.0, 77.0, MAP.THE_BARRENS },
					}),
				},
			}),
			q(1536, {	-- Call of Water (4/9)
				sourceQuest = 1535,	-- Call of Water (3/9)
				qg = 5899,	-- Brine
				coord = { 43.4, 77.4, MAP.THE_BARRENS },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Red Waterskin
						providers = {
							{ "i", 7771 },	-- Filled Red Waterskin
							{ "i", 7768 },	-- Empty Red Waterskin
						},
						coord = { 62.0, 20.0, MAP.HILLSBRAD_FOOTHILLS },
					}),
				},
			}),
			q(1534, {	-- Call of Water (5/9)
				sourceQuest = 1536,	-- Call of Water (4/9)
				qg = 5899,	-- Brine
				coord = { 43.4, 77.4, MAP.THE_BARRENS },
				maps = { MAP.ASHENVALE },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Blue Waterskin
						providers = {
							{ "i", 7770 },	-- Filled Blue Waterskin
							{ "i", 7767 },	-- Empty Blue Waterskin
						},
						coord = { 33.0, 67.0, MAP.ASHENVALE },
					}),
				},
			}),
			q(220, {	-- Call of Water (6/9)
				sourceQuest = 1534,	-- Call of Water (5/9)
				qg = 5899,	-- Brine
				qi = 7810,	-- Vial of Purest Water
				coord = { 43.4, 77.4, MAP.THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
				groups = {
					i(6637),	-- Water Sapta
				},
			}),
			q(63, {	-- Call of Water (7/9)
				sourceQuest = 1534,	-- Call of Water (6/9)
				qg = 5901,	-- Islen Waterseer
				coord = { 65.8, 43.8, MAP.THE_BARRENS },
				maps = { MAP.SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Corrupt Manifestation's Bracers
						providers = {
							{ "i", 7812 },	-- Corrupt Manifestation's Bracers
							{ "i", 7811 },	-- Remaining Drops of Purest Water
						},
						coord = { 38.8, 44.3, MAP.SILVERPINE_FOREST },
						cr = 5894,	-- Corrupt Minor Manifestation of Water
					}),
				},
			}),
			q(100, {	-- Call of Water (8/9)
				sourceQuests = { 63 },	-- Call of Water (7/9)
				provider = { "o", 113791 },	-- Brazier of Everfount
				coord = { 38.3, 44.6, MAP.SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
			}),
			q(96, {	-- Call of Water (9/9)
				sourceQuest = 100,	-- Call of Water (8/9)
				qg = 5895,	-- Minor Manifestation of Water
				qi = 7813,	-- Shard of Water
				coord = { 38.6, 44.6, MAP.SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 20,
				groups = {
					recipe(5394),	-- Healing Stream Totem
					i(5177, {	-- Water Totem
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
					}),
				},
			}),
			q(1103, {	-- Call of Water (Water Sapta) [Silverpine Forest]
				sourceQuest = 100,	-- Call of Water (8/9)
				qg = 7007,	-- Tiev Mordune
				coord = { 37.3, 44.1, MAP.SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				repeatable = true,
				lvl = 20,
				groups = {
					i(6637),	-- Water Sapta
				},
			}),
			q(855, {	-- Centaur Bracers
				qg = 3389,	-- Regthar Deathgate
				coord = { 45.34, 28.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/15 Centaur Bracers
						provider = { "i", 5030 },	-- Centaur Bracers
						crs = {
							3394,	-- Barak Kodobane
							5838,	-- Brokespear
							3396,	-- Hezrul Bloodmark
							3397,	-- Kolkar Bloodcharger
							9524,	-- Kolkar Invader
							3275,	-- Kolkar Marauder
							3274,	-- Kolkar Pack Runner
							3273,	-- Kolkar Stormer
							9523,	-- Kolkar Stormseer
							3272,	-- Kolkar Wrangler
							5841,	-- Rocklance
							5837,	-- Stonearm
							3395,	-- Verog the Dervish
							9456,	-- Warlord Krom'zar
						},
					}),
					i(5346),	-- Orcish Battle Bow
					i(5344),	-- Pointed Axe
					i(5345),	-- Stonewood Hammer
				},
			}),
			q(819, {	-- Chen's Empty Keg (1/3)
				qs = 4926,	-- Chen's Empty Keg (QS!)
				provider = { "o", 3238 },	-- Chen's Empty Keg
				coords = {
					{ 37.9, 16.1, MAP.THE_BARRENS },
					{ 43.8, 12.2, MAP.THE_BARRENS },
					{ 57.1, 9.0, MAP.THE_BARRENS },
					{ 55.8, 20.0, MAP.THE_BARRENS },
					{ 55.7, 27.3, MAP.THE_BARRENS },
					{ 54.7, 37.2, MAP.THE_BARRENS },
					{ 56.5, 43.6, MAP.THE_BARRENS },
					{ 41.8, 38.7, MAP.THE_BARRENS },
					{ 45.0, 62.2, MAP.THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 11,
			}),
			q(821, {	-- Chen's Empty Keg (2/3)
				sourceQuest = 819,	-- Chen's Empty Keg (1/3)
				qg = 3292,	-- Brewmaster Drohn
				coord = { 62.27, 38.39, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/5 Savannah Lion Tusk
						provider = { "i", 4893 },	-- Savannah Lion Tusk
						crs = {
							3243,	-- Savannah Highmane
							3415,	-- Savannah Huntress
							3416,	-- Savannah Matriarch
							3425,	-- Savannah Prowler
							3241,	-- Savannah Patriarch
						},
					}),
					objective(2, {	-- 0/5 Plainstrider Kidney
						provider = { "i", 4894 },	-- Plainstrider Kidney
						crs = {
							3246,	-- Fleeting Plainstrider
							3244,	-- Greater Plainstrider
							3245,	-- Ornery Plainstrider
						},
					}),
					objective(3, {	-- 0/1 Thunder Lizard Horn
						provider = { "i", 4895 },	-- Thunder Lizard Horn
						crs = {
							3240,	-- Stormsnout
							5832,	-- Thunderstomp
							3239,	-- Thunderhead
						},
					}),
					i(4952),	-- Stormstout
				},
			}),
			q(822, {	-- Chen's Empty Keg (3/3)
				sourceQuest = 821,	-- Chen's Empty Keg (2/3)
				qg = 3292,	-- Brewmaster Drohn
				coord = { 62.27, 38.39, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/5 Lightning Gland
						provider = { "i", 4898 },	-- Lightning Gland
						cr = 3238,	-- Stormhide
					}),
					objective(2, {	-- 0/1 Thunderhawk Saliva Gland
						provider = { "i", 4897 },	-- Thunderhawk Saliva Gland
						cr = 3249,	-- Greater Thunderhawk
					}),
					objective(3, {	-- 0/1 Kodo Liver
						provider = { "i", 4896 },	-- Kodo Liver
						crs = {
							3236,	-- Barrens Kodo
							3235,	-- Greater Barrens Kodo
							3234,	-- Lost Barrens Kodo
							3237,	-- Wooly Kodo
							3474,	-- Lakota'mani
						},
					}),
					i(4953),	-- Trogg Brew
				},
			}),
			q(97005, {	-- Chol'aruk the Ravener (A)
				qg = 267309,	-- Bainham
				coord = { 61.8, 39.4, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 15,
				groups = {
					objective(1, {	-- 0/1 Chol'aruk's Head
						provider = { "i", 276070 },	-- Chol'aruk's Head
						coord = { 57.4, 27.2, MAP.THE_BARRENS },
						cr = 267307,	-- Chol'aruk <The Ravener>
					}),
					i(276886),	-- Chol'aruk's Trophy Sword
					i(276887),	-- Big Bad Basher
					i(276888),	-- Quilboar Toothpick
					i(276889),	-- Thornwoven Shield
				},
			}),
			q(97003, {	-- Chol'aruk the Ravener (H)
				qg = 267310,	-- Gur'ak
				coord = { 52.6, 29.0, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 15,
				groups = {
					objective(1, {	-- 0/1 Chol'aruk's Head
						provider = { "i", 276070 },	-- Chol'aruk's Head
						coord = { 57.4, 27.2, MAP.THE_BARRENS },
						cr = 267307,	-- Chol'aruk <The Ravener>
					}),
					i(276886),	-- Chol'aruk's Trophy Sword
					i(276887),	-- Big Bad Basher
					i(276888),	-- Quilboar Toothpick
					i(276889),	-- Thornwoven Shield
				},
			}),
			q(4961, {	-- Cleansing of the Orb of Orahil
				sourceQuest = 1799,	-- Fragments of the Orb of Orahil
				qg = 6546,	-- Tabetha
				coord = { 46.0, 57.0, MAP.DUSTWALLOW_MARSH },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Demon of the Orb slain
						provider = { "n", 6549 },	-- Demon of the Orb
					}),
				},
			}),
			q(1796, {	-- Components for the Enchanted Gold Bloodrobe (1/5)
				sourceQuests = {
					4736,	-- In Search of Menara Voidrender (Ironforge)
					4737,	-- In Search of Menara Voidrender (Orgrimmar)
					4738,	-- In Search of Menara Voidrender (Stormwind)
					4739,	-- In Search of Menara Voidrender (Undercity)
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/1 Robes of Arcana
						cost = {{ "i", 5770, 1 }},	-- Robes of Arcana
					}),
				},
			}),
			q(4781, {	-- Components for the Enchanted Gold Bloodrobe (2/5)
				sourceQuest = 1796,	-- Components for the Enchanted Gold Bloodrobe (1/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/1 Gold Bar
						cost = {{ "i", 3577, 1 }},	-- Gold Bar
					}),
				},
			}),
			q(4782, {	-- Components for the Enchanted Gold Bloodrobe (3/5)
				sourceQuest = 4781,	-- Components for the Enchanted Gold Bloodrobe (2/5)
				qg = 2670,	-- Xizk Goodstitch
				coord = { 28.6, 76.8, MAP.STRANGLETHORN_VALE },
				classes = { WARLOCK },
				lvl = 31,
			}),
			q(4783, {	-- Components for the Enchanted Gold Bloodrobe (4/5)
				sourceQuest = 4782,	-- Components for the Enchanted Gold Bloodrobe (3/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				maps = { MAP.DESOLACE },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/10 Vial of Hatefury Blood
						provider = { "i", 6989 },	-- Vial of Hatefury Blood
						crs = {
							4673,	-- Hatefury Betrayer
							4672,	-- Hatefury Felsworn
							4675,	-- Hatefury Hellcaller
							4670,	-- Hatefury Rogue
							4674,	-- Hatefury Shadowstalker
							4671,	-- Hatefury Trickster
							14225,	-- Prince Kellen
						},
					}),
					objective(2, {	-- 0/1 Lesser Infernal Stone
						provider = { "i", 6990 },	-- Lesser Infernal Stone
						cr = 4676,	-- Lesser Infernal
					}),
				},
			}),
			q(4784, {	-- Components for the Enchanted Gold Bloodrobe (5/5)
				sourceQuest = 4783,	-- Components for the Enchanted Gold Bloodrobe (4/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				maps = { MAP.ARATHI_HIGHLANDS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/1 Fine Gold Thread
						provider = { "i", 12293 },	-- Fine Gold Thread
					}),
					objective(2, {	-- 0/2 Smoldering Coal
						provider = { "i", 6991 },	-- Smoldering Coal
						cr = 2760,	-- Burning Exile
					}),
					objective(3, {	-- 0/1 Soul Shard
						cost = {{ "i", 6265, 1 }},	-- Soul Shard
					}),
				},
			}),
			q(899, {	-- Consumed by Hatred
				qg = 3432,	-- Mankrik
				coord = { 51.95, 31.58, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/60 Bristleback Quilboar Tusk
						provider = { "i", 5085 },	-- Bristleback Quilboar Tusk
						crs = {
							3263,	-- Bristleback Geomancer
							3258,	-- Bristleback Hunter
							3261,	-- Bristleback Thornweaver
							3260,	-- Bristleback Water Seeker
						},
					}),
					i(5314),	-- Boar Hunter's Cape
					i(6477),	-- Grassland Sash
				},
			}),
			q(4021, {	-- Counterattack!
				sourceQuest = 852,	-- Hezrul Bloodmark
				qg = 3389,	-- Regthar Deathgate
				coord = { 45.34, 28.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Piece of Krom'zar's Banner
						provider = { "i", 11227 },	-- Piece of Krom'zar's Banner
						cr = 9456,	-- Warlord Krom'zar
					}),
				},
			}),
			q(913, {	-- Cry of the Thunderhawk
				sourceQuest = 907,	-- Enraged Thunder Lizards
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Thunderhawk Wings
						provider = { "i", 5164 },	-- Thunderhawk Wings
						crs = {
							3249,	-- Greater Thunderhawk
							3424,	-- Thunderhawk Cloudscraper
							3247,	-- Thunderhawk Hatchling
						},
					}),
					i(5302),	-- Cobalt Buckler
					i(5306),	-- Wind Rider Staff
					i(5299),	-- Gloves of the Moon
				},
			}),
			q(6129, {	-- Curing the Sick (H)
				sourceQuest = 6128,	-- Gathering the Cure
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.2, 31.8, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/10 Sickly Gazelle cured
						provider = { "i", 15826 },	-- Curative Animal Salve
						cr = 12296,	-- Sickly Gazelle
					}),
					i(15866),	-- Veildust Medicine Bag
				},
			}),
			q(1069, {	-- Deepmoss Spider Eggs
				qg = 3446,	-- Mebok Mizzyrix
				coord = { 62.37, 37.32, MAP.THE_BARRENS },
				maps = { MAP.STONETALON_MOUNTAINS },
				lvl = 15,
				groups = {
					objective(1, {	-- 0/15 Deepmoss Egg
						providers = {
							{ "i", 5570 },	-- Deepmoss Egg
							{ "o", 19542 },	-- Deepmoss Eggs
						},
					}),
				},
			}),
			q(1716, {	-- Devourer of Souls [Stormwind City]
				sourceQuest = 1717,	-- Gakin's Summons (Succubus)
				qg = 6122,	-- Gakin the Darkbinder
				coord = { 39.2, 85.2, MAP.STORMWIND_CITY },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(862, {	-- Dig Rat Stew
				qg = 3443,	-- Grub
				coord = { 55.31, 31.79, MAP.THE_BARRENS },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				lvl = 15,
				sym = {{ "select", "itemID", 5478 }},	-- Dig Rat Stew
				groups = {
					objective(1, {	-- 0/8 Dig Rat
						cost = {{ "i", 5051, 8 }},	-- 8x Dig Rat
					}),
					i(10919),	-- Apothecary Gloves
					i(5487),	-- Recipe: Dig Rat Stew (RECIPE!)
				},
			}),
			q(871, {	-- Disrupt the Attacks
				sourceQuest = 854,	-- Journey to the Crossroads
				qg = 3429,	-- Thork
				coord = { 51.50, 30.86, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/8 Razormane Water Seeker slain
						provider = { "n", 3267 },	-- Razormane Water Seeker
					}),
					objective(2, {	-- 0/8 Razormane Thornweaver slain
						provider = { "n", 3268 },	-- Razormane Thornweaver
					}),
					objective(3, {	-- 0/3 Razormane Hunter slain
						provider = { "n", 3265 },	-- Razormane Hunter
					}),
				},
			}),
			q(1515, {	-- Dogran's Captivity
				sourceQuest = 1511,	-- Ken'zigla's Draught
				qg = 5911,	-- Grunt Logmar
				qi = 6624,	-- Ken'zigla's Draught
				coord = { 44.6, 59.2, MAP.THE_BARRENS },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				lvl = 20,
			}),
			q(6385, {	-- Doras the Wind Rider Master
				sourceQuest = 6384,	-- Ride to Orgrimmar
				qg = 6929,	-- Innkeeper Gryshka
				qi = 16307,	-- Gryshka's Letter
				coord = { 54.09, 68.43, MAP.ORGRIMMAR },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(881, {	-- Echeyakee
				sourceQuest = 903,	-- Prowlers of the Barrens
				qg = 3338,	-- Sergra Darkthorn
				coord = { 52.23, 31.01, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Echeyakee's Hide
						providers = {
							{ "i", 5100 },	-- Echeyakee's Hide
							{ "i", 10327 },	-- Horn of Echeyakee
						},
						coord = { 55.8, 17.2, MAP.THE_BARRENS },
						cr = 3475,	-- Echeyakee
					}),
				},
			}),
			q(868, {	-- Egg Hunt
				qg = 3428,	-- Korran
				coord = { 51.07, 29.62, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/12 Silithid Egg
						providers = {
							{ "i", 5058 },	-- Silithid Egg
							{ "o", 3685 },	-- Silithid Mound
							{ "i", 5059 },	-- Digging Claw
						},
					}),
					i(6503),	-- Harlequin Robes
					i(6502),	-- Violet Scale Armor
				},
			}),
			q(907, {	-- Enraged Thunder Lizards
				sourceQuest = 882,	-- Ishamuhale
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/3 Thunder Lizard Blood
						provider = { "i", 5143 },	-- Thunder Lizard Blood
						crs = {
							3240,	-- Stormsnout
							3239,	-- Thunderhead
						},
					}),
				},
			}),
			q(98093, {	-- Field to Clear
				qg = 14242,	-- Sulhasa
				coord = { 47.9, 77.6, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/7 Hecklefang Stalker slain
						provider = { "n", 4128 },	-- Hecklefang Stalker
						coord = { 43.2, 78.2, MAP.THE_BARRENS },
					}),
					objective(2, {	-- 0/7 Stormhide slain
						provider = { "n", 3238 },	-- Stormhide
						coord = { 43.2, 78.4, MAP.THE_BARRENS },
					}),
					i(287064),	-- Beastculler's Knife
					i(279391),	-- Taurajo Headband
				},
			}),
			q(1503, {	-- Forged Steel
				sourceQuest = 1502,	-- Thun'grim Firegaze
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.23, 30.34, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Forged Steel Bars
						providers = {
							{ "i", 6534 },	-- Forged Steel Bars
							{ "o", 58369 },	-- Stolen Iron Chest
						},
						coord = { 55.0, 26.6, MAP.THE_BARRENS },
					}),
					i(7326),	-- Thun'grim's Axe
					i(7327),	-- Thun'grim's Dagger
					i(7328),	-- Thun'grim's Mace
					i(7329),	-- Thun'grim's Sword
				},
			}),
			q(1799, {	-- Fragments of the Orb of Orahil
				sourceQuests = {
					4965,	-- Knowledge of the Orb of Orahil [Ironforge]
					4967,	-- Knowledge of the Orb of Orahil [Orgrimmar]
					4968,	-- Knowledge of the Orb of Orahil [Stormwind]
					4969,	-- Knowledge of the Orb of Orahil [Undercity]
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				maps = { MAP.DESOLACE, MAP.DUSTWALLOW_MARSH },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Infernal Orb
						provider = { "i", 7291 },	-- Infernal Orb
						coord = { 55.0, 77.8, MAP.DESOLACE },
						cr = 4668,	-- Burning Blade Summoner
					}),
				},
			}),
			q(898, {	-- Free From the Hold
				qg = 3465,	-- Gilthares Firebough
				coord = { 61.96, 54.97, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- Escort Gilthares Firebough back to Ratchet
						provider = { "n", 3465 },	-- Gilthares Firebough
					}),
					i(5311),	-- Buckled Boots
					i(5312),	-- Riveted Gauntlets
					i(270011, {	-- Embroidered Leggings
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(848, {	-- Fungal Spores
				qg = 3390,	-- Apothecary Helbrim
				coords = { 51.44, 30.15, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/4 Fungal Spores
						providers = {
							{ "i", 5012 },	-- Fungal Spores
							{ "o", 3640 },	-- Laden Mushroom
						},
					}),
				},
			}),
			q(843, {	-- Gann's Reclamation
				qg = 3341,	-- Gann Stonespire
				coord = { 46.08, 76.37, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/15 Bael'dun Excavator slain
						provider = { "n", 3374 },	-- Bael'dun Excavator
					}),
					objective(2, {	-- 0/5 Bael'dun Foreman slain
						provider = { "n", 3375 },	-- Bael'dun Foreman
					}),
					objective(3, {	-- 0/1 Khazgorm's Journal
						provider = { "i", 5006 },	-- Khazgorm's Journal
						coord = { 47.8, 85.6, MAP.THE_BARRENS },
						cr = 3392,	-- Prospector Khazgorm <Explorers' League>
					}),
				},
			}),
			q(6128, {	-- Gathering the Cure (H)
				sourceQuest = 6127,	-- The Principal Source [H]
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.2, 31.8, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/5 Earthroot
						cost = {{ "i", 2449, 5 }},	-- 5x Earthroot
					}),
					objective(2, {	-- 0/5 Kodo Horn
						provider = { "i", 15852 },	-- Kodo Horn
						crs = {
							3236,	-- Barrens Kodo
							3234,	-- Lost Barrens Kodo
						},
					}),
				},
			}),
			q(3634, {	-- Gnome Engineering [A]
				altQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					3633,	-- Goblin Engineering
					--3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 3494,	-- Tinkerwiz <Journeyman Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 62.6, 36.2, MAP.THE_BARRENS },
				races = ALLIANCE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(3637, {	-- Gnome Engineering [H]
				altQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					3633,	-- Goblin Engineering
					3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					--3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 3494,	-- Tinkerwiz <Journeyman Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 62.6, 36.2, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(3633, {	-- Goblin Engineering [H]
				altQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					--3633,	-- Goblin Engineering
					3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 3494,	-- Tinkerwiz <Journeyman Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 62.6, 36.2, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(875, {	-- Harpy Lieutenants
				sourceQuest = 867,	-- Harpy Raiders
				qg = 3449,	-- Darsok Swiftdagger
				coord = { 51.62, 30.90, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/6 Harpy Lieutenant Ring
						provider = { "i", 5065 },	-- Harpy Lieutenant Ring
						cr = 3278,	-- Witchwing Slayer
					}),
				},
			}),
			q(867, {	-- Harpy Raiders
				qg = 3449,	-- Darsok Swiftdagger
				coord = { 51.6, 30.9, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/8 Witchwing Talon
						provider = { "i", 5064 },	-- Witchwing Talon
						crs = {
							3452,	-- Serena Bloodfeather
							3279,	-- Witchwing Ambusher
							3276,	-- Witchwing Harpy
							3277,	-- Witchwing Roguefeather
							3278,	-- Witchwing Slayer
							3280,	-- Witchwing Windcaller
						},
					}),
				},
			}),
			q(1738, {	-- Heartswood
				sourceQuest = 1716,	-- Devourer of Souls [Stormwind City]
				qg = 6244,	-- Takar the Seer
				coord = { 49.2, 57.0, MAP.THE_BARRENS },
				maps = { MAP.ASHENVALE },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Heartswood
						providers = {
							{ "i", 6912 },	-- Heartswood
							{ "o", 93192 },	-- Heartswood
						},
						coord = { 31.0, 31.0, MAP.ASHENVALE },
					}),
				},
			}),
			q(95774, {	-- Her Name Is Olgra
				sourceQuests = { 4921 },	-- Lost in Battle
				qg = 3432,	-- Mankrik
				coord = { 51.95, 31.58, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- 0/4 Olgra's Adornments
						provider = { "i", 277277 },	-- Olgra's Adornments (QI!)
						cr = 268624,	-- Razormane Raider
					}),
				},
			}),
			q(852, {	-- Hezrul Bloodmark
				sourceQuest = 851,	-- Verog the Dervish
				qg = 3389,	-- Regthar Deathgate
				coord = { 45.34, 28.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Hezrul's Head
						provider = { "i", 5025 },	-- Hezrul's Head
						coord = { 46.8, 38.6, MAP.THE_BARRENS },
						cr = 3396,	-- Hezrul Bloodmark
					}),
					i(5351),	-- Bounty Hunter's Ring
				},
			}),
			q(3514, {	-- Horde Presence
				sourceQuest = 3513,	-- The Runed Scroll
				qg = 8582,	-- Kadrak
				coord = { 48.12, 5.42, MAP.THE_BARRENS },
				maps = { MAP.STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 15,
				groups = {
					objective(1, {	-- Rynthariel the Keymaster slain
						providers = {
							{ "n", 8518 },	-- Rynthariel the Keymaster
							{ "i", 10622 },	-- Kadrak's Flag
						},
						coord = { 29.8, 17.6, MAP.STONETALON_MOUNTAINS },
					}),
					i(10653),	-- Trailblazer Boots
					i(10654),	-- Jutebraid Gloves
					i(270038, {	-- Runed Gauntlets
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(858, {	-- Ignition
				qg = 3439,	-- Wizzlecrank's Shredder
				coord = { 56.52, 7.45, MAP.THE_BARRENS },
				lvl = 13,
				groups = {
					objective(1, {	-- 0/1 Ignition Key
						provider = { "i", 5050 },	-- Ignition Key
						coord = { 56.2, 8.6, MAP.THE_BARRENS },
						cr = 3445,	-- Supervisor Lugwizzle
					}),
				},
			}),
			q(4736, {	-- In Search of Menara Voidrender (Ironforge)
				qg = 5172,	-- Briarthorn
				coord = { 50.2, 6.0, MAP.IRONFORGE },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(4737, {	-- In Search of Menara Voidrender (Orgrimmar)
				qg = 3326,	-- Zevrost
				coord = { 48.4, 45.6, MAP.ORGRIMMAR },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(4738, {	-- In Search of Menara Voidrender (Stormwind)
				qg = 461,	-- Demisette Cloyce
				coord = { 39.6, 84.6, MAP.STORMWIND_CITY },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(4739, {	-- In Search of Menara Voidrender (Undercity)
				qg = 4563,	-- Kaal Soulreaper
				coord = { 86.0, 15.6, MAP.UNDERCITY },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(873, {	-- Isha Awak
				sourceQuest = 874,	-- Mahren Skyseer
				qg = 3388,	-- Mahren Skyseer
				coord = { 65.83, 43.85, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Heart of Isha Awak
						provider = { "i", 5104 },	-- Heart of Isha Awak
						coords = {
							{ 65.6, 47.0, MAP.THE_BARRENS },
							{ 64.2, 50.6, MAP.THE_BARRENS },
							{ 63.6, 53.6, MAP.THE_BARRENS },
						},
						cr = 3476,	-- Isha Awak
					}),
					i(5356),	-- Branding Rod
					i(5357),	-- Ward of the Vale
					i(5355),	-- Beastmaster's Girdle
				},
			}),
			q(882, {	-- Ishamuhale
				sourceQuest = 3261,	-- Jorn Skyseer
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Ishamuhale's Fang
						providers = {
							{ "i", 5101 },	-- Ishamuhale's Fang
							{ "i", 10338 },	-- Fresh Zhevra Carcass
						},
						coord = { 59.8, 30.6, MAP.THE_BARRENS },
						cr = 3257,	-- Ishamuhale
					}),
					i(10338, {	-- Fresh Zhevra Carcass
						crs = {
							3426,	-- Zhevra Charger
							3466,	-- Zhevra Courser
							3242,	-- Zhevra Runner
						},
					}),
				},
			}),
			q(3261, {	-- Jorn Skyseer
				sourceQuest = 905,	-- The Angry Scytheclaws
				qg = 3338,	-- Sergra Darkthorn
				coord = { 52.23, 31.01, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(854, {	-- Journey to the Crossroads
				qg = 3418,	-- Kirge Sternhorn
				coord = { 44.8, 58.6, MAP.THE_BARRENS },
				races = { TAUREN },
				isBreadcrumb = true,
				lvl = 9,
			}),
			q(98024, {	-- Journey to the Crossroads
				sourceQuest = 95350,	-- Welcome to Azeroth
				qg = 4949,	-- Thrall <Warchief>
				coord = { 31.73, 37.82, MAP.ORGRIMMAR },
				races = { SKYBORNE_HORDE },
				lvl = 7,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(4965, {	-- Knowledge of the Orb of Orahil [Ironforge]
				qg = 5172,	-- Briarthorn
				coord = { 50.2, 6.0, MAP.IRONFORGE },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(4967, {	-- Knowledge of the Orb of Orahil [Orgrimmar]
				qg = 3326,	-- Zevrost
				coord = { 48.4, 45.6, MAP.ORGRIMMAR },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(4968, {	-- Knowledge of the Orb of Orahil [Stormwind]
				qg = 461,	-- Demisette Cloyce
				coord = { 39.6, 84.6, MAP.STORMWIND_CITY },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(4969, {	-- Knowledge of the Orb of Orahil [Undercity]
				qg = 4563,	-- Kaal Soulreaper
				coord = { 86.0, 15.6, MAP.UNDERCITY },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(850, {	-- Kolkar Leaders
				qg = 3389,	-- Regthar Deathgate
				coord = { 45.34, 28.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Kodobane's Head
						provider = { "i", 5022 },	-- Kodobane's Head
						coord = { 42.8, 23.6, MAP.THE_BARRENS },
						cr = 3394,	-- Barak Kodobane
					}),
				},
			}),
			q(883, {	-- Lakota'mani
				qs = 5099,	-- Hoof of Lakota'mani (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(96339, {	-- Legacy Reward: Replica Ironforge Air Rifle
				description = REQUIRES_YOU_TO_EARN_A_TOTAL_OF_LEGACY_DESCRIPTION,
				qg = 6791,	-- Innkeeper Wiley <Innkeeper>
				coord = { 62.0, 39.4, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(276236),	-- Holstered Replica Ironforge Air Rifle
					i(281060, { collectible = false }),	-- Replica Ironforge Air Rifle
				},
			}),
			q(96383, {	-- Legacy Reward: Spectral Bear Cub
				description = REQUIRES_YOU_TO_EARN_A_TOTAL_OF_LEGACY_57E14_DESCRIPTION,
				qg = 6791,	-- Innkeeper Wiley <Innkeeper>
				coord = { 62.0, 39.4, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(277714),	-- Spectral Bear Cub (PET!)
				},
			}),
			--[[
			-- CRIEVE NOTE: These are known rewards, there'll be another set of quests for these.
			q(, {	-- Legacy Reward: Spectral Bear Tabard
				description = "Requires you to earn a total of 40 Legacy Points.",
				qg = 6791,	-- Innkeeper Wiley <Innkeeper>
				coord = { 62.0, 39.4, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(277717),	-- Spectral Bear Tabard
				},
			}),
			q(, {	-- Legacy Reward: Reins of the Spectral Bear
				description = "Requires you to earn a total of 55 Legacy Points.",
				qg = 6791,	-- Innkeeper Wiley <Innkeeper>
				coord = { 62.0, 39.4, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(277718),	-- Reins of the Spectral Bear (MOUNT!)
				},
			}),
			]]--
			q(1060, {	-- Letter to Jin'Zil
				sourceQuest = 876,	-- Serena Bloodfeather
				qg = 3449,	-- Darsok Swiftdagger
				qi = 5594,	-- Letter to Jin'Zil
				coord = { 51.62, 30.90, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 15,
			}),
			q(4921, {	-- Lost in Battle
				qg = 3432,	-- Mankrik
				coord = { 51.95, 31.58, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- Find Mankrik's Wife
						provider = { "n", 10668 },	-- Beaten Corpse
						coord = { 49.2, 50.4, MAP.THE_BARRENS },
					}),
				},
			}),
			q(1512, {	-- Love's Gift
				sourceQuest = 1515,	-- Dogran's Captivity
				qg = 5908,	-- Grunt Dogran
				qi = 6625,	-- Dirt-caked Pendant
				coord = { 43.2, 47.8, MAP.THE_BARRENS },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				lvl = 20,
			}),
			q(874, {	-- Mahren Skyseer
				sourceQuest = 913,	-- Cry of the Thunderhawk
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
			}),
			q(6365, {	-- Meats to Orgrimmar
				qg = 3489,	-- Zargh
				qi = 16306,	-- Zargh's Meats
				coord = { 52.62, 29.84, MAP.THE_BARRENS },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(3646, {	-- Membership Card Renewal
				sourceQuest = 3639,	-- Show Your Work
				qg = 8738,	-- Vazario Linkgrease <Goblin Engineering Trainer>
				coord = { 62.6, 36.2, MAP.THE_BARRENS },
				cost = { { "g", 20000 } },	-- 2g
				requireSkill = ENGINEERING,
				learnedAt = 200,
				repeatable = true,
				lvl = 30,
				groups = {
					i(10791),	-- Goblin Engineer Membership Card
				},
			}),
			q(9267, {	-- Mending Old Wounds
				qg = 16418,	-- Mupsi Shacklefridd
				coord = { 61.22, 37.86, MAP.THE_BARRENS },
				lockCriteria = { 1, "factionID", 470.4 },	-- Ratchet, Neutral
				repeatable = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/40 Linen Cloth
						cost = {{ "i", 2589, 40 }},	-- 40x Linen Cloth
					}),
					objective(2, {	-- 0/4 Empty Vial
						cost = {{ "i", 3371, 4 }},	-- 4x Empty Vial
					}),
				},
			}),
			q(896, {	-- Miner's Fortune
				qg = 3453,	-- Wharfmaster Dizzywig
				coord = { 63.35, 38.45, MAP.THE_BARRENS },
				lvl = 13,
				groups = {
					objective(1, {	-- 0/1 Cats Eye Emerald
						provider = { "i", 5097 },	-- Cats Eye Emerald
						coord = { 60.4, 3.8, MAP.THE_BARRENS },
						crs = {
							9336,	-- Boss Copperplug
							3283,	-- Venture Co. Enforcer
							3286,	-- Venture Co. Overseer
						},
					}),
					i(5335, {	-- A Sack of Coins
						i(4957),	-- Old Moneybag
					}),
				},
			}),
			q(2478, {	-- Mission: Possible But Not Probable
				sourceQuest = 2458,	-- Deep Cover
				qg = 7233,	-- Taskmaster Fizzule
				coord = { 55.4, 5.6, MAP.THE_BARRENS },
				classes = { ROGUE },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/2 Mutated Venture Co. Drone slain
						provider = { "n", 7310 },	-- Mutated Venture Co. Drone
					}),
					objective(2, {	-- 0/2 Venture Co. Lookout slain
						provider = { "n", 7307 },	-- Venture Co. Lookout
					}),
					objective(3, {	-- 0/2 Venture Co. Patroller slain
						provider = { "n", 7308 },	-- Venture Co. Patroller
					}),
					objective(4, {	-- 0/1 Gallywix's Head
						provider = { "i", 8074 },	-- Gallywix's Head
						cr = 7288,	-- Grand Foreman Puzik Gallywix
					}),
					objective(5, {	-- 0/1 Silixiz's Tower Key
						provider = { "i", 8072 },	-- Silixiz's Tower Key
						cr = 7287,	-- Foreman Silixiz
					}),
					objective(6, {	-- 0/1 Cache of Zanzil's Altered Mixture
						provider = { "i", 8073 },	-- Cache of Zanzil's Altered Mixture
					}),
					i(18160),	-- Recipe: Thistle Tea (RECIPE!)
				},
			}),
			q(3301, {	-- Mura Runetotem
				sourceQuest = 880,	-- Altered Beings
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.26, 31.92, MAP.THE_BARRENS },
				maps = { MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					i(10820),	-- Jackseed Belt
					i(10821),	-- Sower's Cloak
				},
			}),
			q(1946, {	-- Nether-lace Garment
				sourceQuest = 1945,	-- Laughing Sisters
				qg = 3484,	-- Kil'hala <Journeyman Tailor>
				coord = { 52.2, 31.6, MAP.THE_BARRENS },
				races = { UNDEAD, TROLL },
				classes = { MAGE },
				lvl = 26,
				groups = {
					i(7512),	-- Nether-lace Robe
					i(9515),	-- Nether-lace Tunic
				},
			}),
			q(1510, {	-- News of Dogran (2/2)
				sourceQuest = 1509,	-- News of Dogran (1/2)
				qg = 3464,	-- Gazrog
				coord = { 51.8, 30.2, MAP.THE_BARRENS },
				classes = { WARLOCK },
				races = { ORC, UNDEAD },
				lvl = 20,
			}),
			q(3922, {	-- Nugget Slugs
				sourceQuest = 3921,	-- Wenikee Boltbucket
				qg = 9316,	-- Wenikee Boltbucket
				coord = { 49.05, 11.17, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/15 Nugget Slug
						providers = {
							{ "i",  11143 },	-- Nugget Slug
							{ "o", 161752 },	-- Tool Bucket
						},
					}),
				},
			}),
			q(1840, {	-- Orm Stonehoof and the Brutal Helm
				sourceQuest = 1838,	-- Brutal Armor
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.2, 30.2, MAP.THE_BARRENS },
				maps = { MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(884, {	-- Owatanka
				qs = 5102,	-- Owatanka's Tailspike (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(97253, {	-- Parts and Pieces
				qg = 7161,	-- Wrenix the Wretched
				coord = { 63.0, 36.4, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 9,
				groups = {
					objective(1, {	-- 0/5 Handful of Complicated Parts
						providers = {
							{ "i", 277331 },	-- Handful of Complicated Parts
							{ "o", 660930 },	-- Pile of Complicated Parts
						},
						coord = { 62.2, 47.4, MAP.THE_BARRENS },
					}),
					i(277332),	-- Scuffed Shipping Crate
				},
			}),
			q(1040, {	-- Passage to Booty Bay
				sourceQuest = 1039,	-- The Barrens Port(Darnassus)
				qg = 3453,	-- Wharfmaster Dizzywig
				coord = { 63.35, 38.45, MAP.THE_BARRENS },
				maps = { MAP.STRANGLETHORN_VALE },
				races = ALLIANCE_ONLY,
				lvl = 25,
			}),
			q(1498, {	-- Path of Defense
				description = [[~L.COMPLETING_THIS_QUEST_PREVENTS_YOU_FROM_ACCEPTING_SPEAK_DESCRIPTION]],
				sourceQuest = 1505,	-- Veteran Uzzek
				qg = 5810,	-- Uzzek
				coord = { 61.38, 21.11, MAP.THE_BARRENS },
				maps = { MAP.DUROTAR },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/5 Singed Scale
						provider = { "i", 6486 },	-- Singed Scale
						crs = {
							3131,	-- Lightning Hide
							3130,	-- Thunder Lizard
						},
					}),
				},
			}),
			q(844, {	-- Plainstrider Menace
				sourceQuest = 860,	-- Sergra Darkthorn
				qg = 3338,	-- Sergra Darkthorn
				coord = { 52.23, 31.01, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/7 Plainstrider Beak
						provider = { "i", 5087 },	-- Plainstrider Beak
						crs = {
							3244,	-- Greater Plainstrider
							3246,	-- Fleeting Plainstrider
							3245,	-- Ornery Plainstrider
						},
					}),
				},
			}),
			q(2381, {	-- Plundering the Plunderers
				sourceQuest = 2382,	-- Wrenix of Ratchet
				qg = 7161,	-- Wrenix the Wretched
				coord = { 63.0, 36.4, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { ROGUE },
				lvl = 16,
				sym = {{ "select", "itemID", 7676 }},	-- Thistle Tea
				groups = {
					objective(1, {	-- 0/1 Southsea Treasure
						provider = { "i", 7968 },	-- Southsea Treasure
					}),
					i(7970),	-- E.C.A.C.
				},
			}),
			q(903, {	-- Prowlers of the Barrens
				sourceQuest = 845,	-- The Zhevra
				qg = 3338,	-- Sergra Darkthorn
				coord = { 52.23, 31.01, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/7 Prowler Claws
						provider = { "i", 5096 },	-- Prowler Claws
						cr = 3425,	-- Savannah Prowler
					}),
				},
			}),
			q(865, {	-- Raptor Horns
				qg = 3446,	-- Mebok Mizzyrix
				coords = { 62.37, 37.32, MAP.THE_BARRENS },
				lvl = 13,
				groups = {
					objective(1, {	-- 0/5 Intact Raptor Horn
						provider = { "i", 5055 },	-- Intact Raptor Horn
						crs = {
							3257,	-- Ishamuhale
							3256,	-- Sunscale Scytheclaw
							5842,	-- Takk the Leaper
						},
					}),
					i(5343),	-- Barkeeper's Cloak
					i(5342),	-- Raptor Punch
				},
			}),
			q(869, {	-- Raptor Thieves
				qg = 3464,	-- Gazrog
				coord = { 51.93, 30.32, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/12 Raptor Head
						provider = { "i", 5062 },	-- Raptor Head
						crs = {
							3254,	-- Sunscale Lashtail
							3255,	-- Sunscale Screecher
							3256,	-- Sunscale Scytheclaw
						},
					}),
				},
			}),
			q(5046, {	-- Razorhide
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(6542, {	-- Report to Kadrak (Stonetalon Mountains)
				qg = 11821,	-- Darn Talongrip
				coord = { 73.23, 94.91, MAP.STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 17,
			}),
			q(6541, {	-- Report to Kadrak (The Barrens)
				qg = 3429,	-- Thork
				coord = { 51.50, 30.86, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 17,
			}),
			q(6386, {	-- Return to the Crossroads.
				sourceQuest = 6385,	-- Doras the Wind Rider Master
				qg = 3310,	-- Doras
				qi = 16307,	-- Gryshka's Letter
				coord = { 45.21, 63.58, MAP.ORGRIMMAR },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(4976, {	-- Returning the Cleansed Orb
				sourceQuest = 4961,	-- Cleansing of the Orb of Orahil
				qg = 6546,	-- Tabetha
				qi = 12642,	-- Cleansed Infernal Orb
				coord = { 46.0, 57.0, MAP.DUSTWALLOW_MARSH },
				classes = { WARLOCK },
				lvl = 35,
			}),
			q(846, {	-- Revenge of Gann (1/2)
				sourceQuest = 843,	-- Gann's Reclamation
				qg = 3341,	-- Gann Stonespire
				coord = { 46.08, 76.37, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/6 Nitroglycerin
						provider = { "i", 5017 },	-- Nitroglycerin
						crs = {
							3378,	-- Bael'dun Officer
							3377,	-- Bael'dun Rifleman
							3376,	-- Bael'dun Soldier
						},
					}),
					objective(2, {	-- 0/6 Wood Pulp
						provider = { "i", 5018 },	-- Wood Pulp
						crs = {
							3378,	-- Bael'dun Officer
							3377,	-- Bael'dun Rifleman
							3376,	-- Bael'dun Soldier
						},
					}),
					objective(3, {	-- 0/6 Sodium Nitrate
						provider = { "i", 5019 },	-- Sodium Nitrate
						crs = {
							3378,	-- Bael'dun Officer
							3377,	-- Bael'dun Rifleman
							3376,	-- Bael'dun Soldier
						},
					}),
				},
			}),
			q(849, {	-- Revenge of Gann (2/2)
				sourceQuest = 846,	-- Revenge of Gann (1/2)
				qg = 3341,	-- Gann Stonespire
				coord = { 46.08, 76.37, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- Bael Modan Flying Machine destroyed
						providers = {
							{ "o", 3644 },	-- Bael Modan Flying Machine
							{ "i", 5021 },	-- Explosive Stick of Gann
						},
						coord = { 46.0, 85.0, MAP.THE_BARRENS },
					}),
					i(5313),	-- Totemic Clan Ring
				},
			}),
			q(6384, {	-- Ride to Orgrimmar
				sourceQuest = 6365,	-- Meats to Orgrimmar
				qg = 3615,	-- Devrak
				qi = 16306,	-- Zargh's Meats
				coord = { 51.50, 30.34, MAP.THE_BARRENS },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(3923, {	-- Rilli Greasygob
				sourceQuest = 3922,	-- Nugget Slugs
				qg = 9316,	-- Wenikee Boltbucket
				qi = 11146,	-- Broken and Battered Samophlange
				coord = { 49.05, 11.17, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(5045, {	-- Rising Spirit
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(866, {	-- Root Samples
				qg = 3446,	-- Mebok Mizzyrix
				coord = { 62.4, 37.6, MAP.THE_BARRENS },
				requireSkill = HERBALISM,
				learnedAt = 40,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/8 Root Sample
						providers = {
							{ "i", 5056 },	-- Root Sample
							{ "o", 3724 },	-- Peacebloom
							{ "o", 3725 },	-- Silverleaf
							{ "o", 3726 },	-- Earthroot
							{ "o", 3727 },	-- Mageroyal
							{ "o", 3729 },	-- Briarthorn
							{ "o", 3730 },	-- Bruiseweed
							{ "o", 657456 },	-- Peacebloom
							{ "o", 657457 },	-- Silverleaf
							{ "o", 657458 },	-- Earthroot
							{ "o", 657459 },	-- Mageroyal
							{ "o", 657460 },	-- Briarthorn
							{ "o", 657461 },	-- Bruiseweed
						},
					}),
					i(5341),	-- Spore-covered Tunic
				},
			}),
			q(894, {	-- Samophlange (1/4)
				qg = 3442,	-- Sputtervalve
				qi = 5088,	-- Control Console Operating Manual
				coord = { 62.98, 37.21, MAP.THE_BARRENS },
				lvl = 10,
			}),
			q(900, {	-- Samophlange (2/4)
				sourceQuest = 894,	-- Samophlange (1/4)
				provider = { "o", 4141 },	-- Control Console
				coord = { 52.41, 11.60, MAP.THE_BARRENS },
				lvl = 10,
				groups = {
					objective(1, {	-- Shut off Main Control Valve
						provider = { "o", 4072 },	-- Main Control Valve
						coord = { 52.3, 11.6, MAP.THE_BARRENS },
					}),
					objective(2, {	-- Shut off Fuel Control Valve
						provider = { "o", 61936 },	-- Fuel Control Valve
						coord = { 52.4, 11.5, MAP.THE_BARRENS },
					}),
					objective(3, {	-- Shut off Regulator Valve
						provider = { "o", 61935 },	-- Regulator Valve
						coord = { 52.3, 11.4, MAP.THE_BARRENS },
					}),
				},
			}),
			q(901, {	-- Samophlange (3/4)
				sourceQuest = 900,	-- Samophlange (2/4)
				provider = { "o", 4141 },	-- Control Console
				coord = { 52.41, 11.60, MAP.THE_BARRENS },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Console Key
						provider = { "i", 5089 },	-- Console Key
						coord = { 53.0, 10.6, MAP.THE_BARRENS },
						cr = 3471,	-- Tinkerer Sniggles
					}),
				},
			}),
			q(902, {	-- Samophlange (4/4)
				sourceQuest = 901,	-- Samophlange (3/4)
				provider = { "o", 4141 },	-- Control Console
				qi = 5054,	-- Samophlange (PQI!)
				coord = { 52.41, 11.60, MAP.THE_BARRENS },
				lvl = 10,
				groups = {
					i(5324),	-- Engineer's Hammer
					i(5325),	-- Welding Shield
				},
			}),
			q(3924, {	-- Samophlange Manual
				sourceQuest = 3923,	-- Rilli Greasygob
				qg = 9317,	-- Rilli Greasygob
				coord = { 76.49, 24.47, MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Samophlange Manual
						provider = { "i", 11149 },	-- Samophlange Manual
					}),
					i(11854),	-- Samophlange Screwdriver
					i(11855),	-- Tork Wrench
					i(11147, {	-- Samophlange Manual Cover
						coord = { 60.0, 4.0, MAP.THE_BARRENS },
						cr = 9336,	-- Boss Copperplug
					}),
					i(11148, {	-- Samophlange Manual Page
						crs = {
							3283,	-- Venture Co. Enforcer
							3286,	-- Venture Co. Overseer
						},
					}),
				},
			}),
			q(2996, {	-- Seeking Strahad (Orgrimmar)
				qg = 5875,	-- Gan'rul Bloodeye
				coord = { 48.2, 45.6, MAP.ORGRIMMAR },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(1798, {	-- Seeking Strahad (Stormwind)
				qg = 6122,	-- Gakin the Darkbinder
				coord = { 39.2, 85.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(3001, {	-- Seeking Strahad (Undercity)
				qg = 5675,	-- Carendin Halgar
				coord = { 85.0, 25.6, MAP.UNDERCITY },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(876, {	-- Serena Bloodfeather
				sourceQuests = { 875 },	-- Harpy Lieutenants
				qg = 3449,	-- Darsok Swiftdagger
				coord = { 51.62, 30.90, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/1 Serena's Head
						provider = { "i", 5067 },	-- Serena's Head
						coord = { 39.4, 12.4, MAP.THE_BARRENS },
						cr = 3452,	-- Serena Bloodfeather
					}),
					i(5321),	-- Elegant Shortsword
					i(5279),	-- Harpy Skinner
					i(5318),	-- Zhovur Axe
				},
			}),
			q(860, {	-- Sergra Darkthorn
				sourceQuest = 861,	-- The Hunter's Way
				qg = 3441,	-- Melor Stonehoof
				coord = { 61.52, 80.91, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(4962, {	-- Shard of a Felhound
				altQuests = { 4963 },	-- Shard of an Infernal
				qg = 6254,	-- Acolyte Wytula
				coord = { 62.5, 35.5, MAP.THE_BARRENS },
				maps = { MAP.DESOLACE },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Imprisoned Felhound Spirit
						providers = {
							{ "i", 12648 },	-- Imprisoned Felhound Spirit
							{ "i", 12647 },	-- Felhas Ruby
						},
						coords = {
							{ 56.6, 75.6, MAP.DESOLACE },
							{ 50.6, 81.6, MAP.DESOLACE },
						},
						crs = {
							4685,	-- Ley Hunter
							4681,	-- Mage Hunter
						},
					}),
				},
			}),
			q(4963, {	-- Shard of an Infernal
				altQuests = { 4962 },	-- Shard of a Felhound
				qg = 6252,	-- Acolyte Magaz
				coord = { 62.6, 35.2, MAP.THE_BARRENS },
				maps = { MAP.DESOLACE },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Imprisoned Infernal Spirit
						providers = {
							{ "i", 12649 },	-- Imprisoned Infernal Spirit
							{ "i", 12646 },	-- Infus Emerald
						},
						coord = { 50.0, 73.0, MAP.DESOLACE },
						cr = 4676,	-- Lesser Infernal
					}),
				},
			}),
			q(887, {	-- Southsea Freebooters
				qg = 3391,	-- Gazlowe
				coord = { 62.68, 36.24, MAP.THE_BARRENS },
				lvl = 9,
				groups = {
					objective(1, {	-- 0/12 Southsea Brigand slain
						provider = { "n", 3381 },	-- Southsea Brigand
					}),
					objective(2, {	-- 0/6 Southsea Cannoneer slain
						provider = { "n", 3382 },	-- Southsea Cannoneer
					}),
				},
			}),
			q(1823, {	-- Speak with Ruga
				qgs = {
					3354,	-- Sorek
					3041,	-- Torm Ragetotem
					4595,	-- Baltus Fowler <Warrior Trainer>
				},
				coords = {
					{ 80.2, 32.4, MAP.ORGRIMMAR },
					{ 57.4, 87.2, MAP.THUNDER_BLUFF },
					{ 47.2, 17.0, MAP.UNDERCITY },
				},
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(1825, {	-- Speak with Thun'grim
				sourceQuest = 1824,	-- Trial at the Field of Giants
				qg = 6394,	-- Ruga Ragetotem
				coord = { 44.68, 59.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(889, {	-- Spirit of the Wind
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/10 Blood Shard
						cost = {{ "i", 5075, 10 }},	-- 10x Blood Shard
					}),
				},
			}),
			q(79192, {	-- Stepping Stones
				sourceQuests = {
					79008,	-- ... and that note you found (A)
					79007,	-- ... and that note you found (H)
				},
				providers = {
					{ "o", 417072 },	-- Nailed Plank
					{ "o", 424010 },	-- Nailed Plank
				},
				coords = {
					{ 46.4, 73.8, THE_BARRENS },
					{ 37.5, 50.8, WESTFALL },
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
				maps = { STONETALON_MOUNTAINS },
				lvl = 14,
				groups = {
					i(3334),	-- Farmer's Shovel
					i(221498),	-- Sturdy Lunchbox
					i(1652),	-- Sturdy Lunchbox
					i(2901),	-- Mining Pick
					i(4470),	-- Simple Wood
					i(4471),	-- Flint and Tinder
				},
			}),
			q(888, {	-- Stolen Booty
				sourceQuest = 892,	-- The Missing Shipment (2/2)
				qg = 3391,	-- Gazlowe
				coord = { 62.68, 36.24, MAP.THE_BARRENS },
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Shipment of Boots
						providers = {
							{ "i", 5076 },	-- Shipment of Boots
							{ "o", 3767 },	-- Drizzlik's Emporium
						},
						coord = { 62.6, 49.7, MAP.THE_BARRENS },
					}),
					objective(2, {	-- 0/1 Telescopic Lens
						providers = {
							{ "i", 5077 },	-- Telescopic Lens
							{ "o", 3768 },	-- Fragile - Do Not Drop
						},
						coord = { 63.6, 49.2, MAP.THE_BARRENS },
					}),
					i(5337),	-- Wayfaring Gloves
					i(5320),	-- Padded Lamellar Boots
				},
			}),
			q(3281, {	-- Stolen Silver
				sourceQuest = 869,	-- Raptor Thieves
				qg = 3464,	-- Gazrog
				coord = { 51.93, 30.32, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Stolen Silver
						providers = {
							{ "i",   5061 },	-- Stolen Silver
							{ "o", 147557 },	-- Stolen Silver
						},
						coord = { 58.0, 53.9, MAP.THE_BARRENS },
					}),
					i(11853),	-- Rambling Boots
					i(2694),	-- Settler's Leggings
				},
			}),
			q(4487, {	-- Summon Felsteed (1/2) (Ironforge)
				qg = 5172,	-- Briarthorn
				coord = { 50.2, 6.0, MAP.IRONFORGE },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(3631, {	-- Summon Felsteed (1/2) (Orgrimmar)
				qg = 3326,	-- Zevrost
				coord = { 48.4, 45.6, MAP.ORGRIMMAR },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(4488, {	-- Summon Felsteed (1/2) (Stormwind)
				qg = 461,	-- Demisette Cloyce <Warlock Trainer>
				coord = { 39.6, 84.6, MAP.STORMWIND_CITY },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(4489, {	-- Summon Felsteed (1/2) (Undercity)
				qg = 4563,	-- Kaal Soulreaper
				coord = { 86.0, 15.6, MAP.UNDERCITY },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(4490, {	-- Summon Felsteed (2/2)
				sourceQuests = {
					4487,	-- Summon Felsteed (1/2) (Ironforge)
					3631,	-- Summon Felsteed (1/2) (Orgrimmar)
					4488,	-- Summon Felsteed (1/2) (Stormwind)
					4489,	-- Summon Felsteed (1/2) (Undercity)
				},
				qg = 6251,	-- Strahad Farsan
				coord = { 62.6, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lvl = 40,
				groups = {
					mount(5784),	-- Summon Felsteed
				},
			}),
			q(5041, {	-- Supplies for the Crossroads
				qg = 3429,	-- Thork
				coord = { 51.50, 30.86, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Crossroads' Supply Crates
						providers = {
							{ "i",  12708 },	-- Crossroads' Supply Crates
							{ "o", 175708 },	-- Crossroads' Supply Crates
						},
						coord = { 59.5, 24.6, MAP.THE_BARRENS },
					}),
				},
			}),
			q(1719, {	-- The Affray
				sourceQuest = 1718,	-- The Islander
				qg = 6236,	-- Klannoc Macleod
				coord = { 68.6, 49.0, MAP.THE_BARRENS },
				classes = { WARRIOR },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Big Will slain
						provider = { "n", 6238 },	-- Big Will
						coord = { 68.6, 48.6, MAP.THE_BARRENS },
					}),
					recipe(2458),	-- Berserker Stance
					--recipe(20252),	-- Intercept (Rank 1)
				},
			}),
			q(905, {	-- The Angry Scytheclaws
				sourceQuest = 881,	-- Echeyakee
				qg = 3338,	-- Sergra Darkthorn
				coord = { 52.23, 31.01, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- Visit Blue Raptor Nest
						providers = {
							{ "o", 6907 },	-- Blue Raptor Nest
							{ "i", 5165 },	-- Sunscale Feather
						},
						coord = { 52.59, 46.10, MAP.THE_BARRENS },
					}),
					objective(2, {	-- Visit Yellow Raptor Nest
						providers = {
							{ "o", 6908 },	-- Yellow Raptor Nest
							{ "i", 5165 },	-- Sunscale Feather
						},
						coord = { 52.46, 46.57, MAP.THE_BARRENS },
					}),
					objective(3, {	-- Visit Red Raptor Nest
						providers = {
							{ "o", 6906 },	-- Red Raptor Nest
							{ "i", 5165 },	-- Sunscale Feather
						},
						coord = { 52.03, 46.48, MAP.THE_BARRENS },
					}),
				},
			}),
			q(886, {	-- The Barrens Oases
				qg = 5769,	-- Arch Druid Hamuul Runetotem
				coord = { 78.63, 28.56, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(1795, {	-- The Binding (Felhunter)
				allianceQuestData = {
					sourceQuest = 1804,	-- Tome of the Cabal (3/3) (A)
				},
				hordeQuestData = {
					sourceQuest = 1805,	-- Tome of the Cabal (3/3) (H)
				},
				qg = 6251,	-- Strahad Farsan
				coord = { 62.6, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lvl = 30,
				groups = {
					objective(1, {	-- Summoned Felhunter slain
						providers = {
							{ "n", 6268 },	-- Summoned Felhunter
							{ "i", 6999 },	-- Tome of the Cabal
						},
					}),
					recipe(691),	-- Summon Felhunter
					i(22244),	-- Box of Souls
				},
			}),
			q(4964, {	-- The Completed Orb of Dar'Orahil
				sourceQuests = {
					4976,	-- Returning the Cleansed Orb
					4962,	-- Shard of a Felhound
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lockCriteria = { 1, "questID", 4975 },	-- The Completed Orb of Noh'Orahil (mutually exclusive)
				lvl = 35,
				groups = {
					i(15108),	-- Orb of Dar'Orahil
					i(15106),	-- Staff of Dar'Orahil
				},
			}),
			q(4975, {	-- The Completed Orb of Noh'Orahil
				sourceQuests = {
					4976,	-- Returning the Cleansed Orb
					4963,	-- Shard of an Infernal
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lockCriteria = { 1, "questID", 4964 },	-- The Completed Orb of Dar'Orahil (mutually exclusive)
				lvl = 35,
				groups = {
					i(15107),	-- Orb of Noh'Orahil
					i(15105),	-- Staff of Noh'Orahil
				},
			}),
			q(4786, {	-- The Completed Robe
				sourceQuest = 4784,	-- Components for the Enchanted Gold Bloodrobe (5/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					i(6900),	-- Enchanted Gold Bloodrobe
				},
			}),
			q(872, {	-- The Disruption Ends
				sourceQuest = 871,	-- Disrupt the Attacks / In Defense of Far Watch [CATA+]
				qg = 3429,	-- Thork
				coord = { 51.50, 30.86, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/8 Razormane Geomancer slain
						provider = { "n", 3269 },	-- Razormane Geomancer
					}),
					objective(2, {	-- 0/8 Razormane Defender slain
						provider = { "n", 3266 },	-- Razormane Defender
					}),
					objective(3, {	-- 0/1 Kreenig Snarlsnout's Tusk
						provider = { "i", 5063 },	-- Kreenig Snarlsnout's Tusk
						coord = { 58.6, 27.2, MAP.THE_BARRENS },
						cr = 3438,	-- Kreenig Snarlsnout
					}),
					i(5275),	-- Binding Girdle
					i(5328),	-- Cinched Belt
				},
			}),
			q(863, {	-- The Escape
				sourceQuest = 858,	-- Ignition
				qg = 3439,	-- Wizzlecrank's Shredder
				coord = { 56.52, 7.45, MAP.THE_BARRENS },
				lvl = 13,
				groups = {
					objective(1, {	-- Escort Wizzlecrank out of the Venture Co. drill site
						provider = { "n", 3439 },	-- Wizzlecrank's Shredder
					}),
					i(5326),	-- Flaring Baton
					i(5327),	-- Greasy Tinker's Pants
				},
			}),
			q(870, {	-- The Forgotten Pools
				sourceQuest = 886,	-- The Barrens Oases
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.26, 31.92, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- Explore the waters of the Forgotten Pools
						coord = { 45.0, 22.6, MAP.THE_BARRENS },
					}),
				},
			}),
			q(891, {	-- The Guns of Northwatch
				qg = 3339,	-- Captain Thalo'thas Brightsun
				coord = { 62.29, 39.03, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- 0/1 Captain Fairmount slain
						provider = { "n", 3393 },	-- Captain Fairmount
						coord = { 61.8, 54.8, MAP.THE_BARRENS },
					}),
					objective(2, {	-- 0/1 Cannoneer Whessan slain
						provider = { "n", 3455 },	-- Cannoneer Whessan
						coord = { 60.4, 54.8, MAP.THE_BARRENS },
					}),
					objective(3, {	-- 0/1 Cannoneer Smythe slain
						provider = { "n", 3454 },	-- Cannoneer Smythe
						coord = { 63.0, 56.6, MAP.THE_BARRENS },
					}),
					objective(4, {	-- 0/10 Theramore Medal
						provider = { "i", 5078 },	-- Theramore Medal
						crs = {
							3385,	-- Theramore Marine
							3386,	-- Theramore Preserver
							3393,	-- Captain Fairmount
							3454,	-- Cannoneer Smythe
							3455,	-- Cannoneer Whessan
						},
					}),
					i(5309),	-- Privateer Musket
					i(5310),	-- Sea Dog Britches
				},
			}),
			q(897, {	-- The Harvester
				qs = 5138,	-- Harvester's Head (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(95495, {	-- The Hermit Tanner
				qg = 3682,	-- Vrang Wildgore <Weaponsmith & Armorcrafter>
				coord = { 43.8, 12.21, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				timeline = { TIMELINE.ADDED_1_60_1 },
				qi = 269718,	-- Bundle of Hides (QI!)
			}),
			q(1718, {	-- The Islander
				allianceQuestData = {
					qgs = {
						5113,	-- Kelv Sternhammer <Warrior Trainer>
						5479,	-- Wu Shen <Warrior Trainer>
					},
					coords = {
						{ 70.6, 90.6, MAP.IRONFORGE },
						{ 80.6, 59.6, MAP.STORMWIND_CITY },
					},
				},
				hordeQuestData = {
					qgs = {
						4595,	-- Baltus Fowler <Warrior Trainer>
						3354,	-- Sorek <Warrior Trainer>
						3041,	-- Torm Ragetotem <Warrior Trainer>
					},
					coords = {
						{ 47.6, 16.8, MAP.UNDERCITY },
						{ 80.2, 32.4, MAP.ORGRIMMAR },
						{ 57.6, 87.2, MAP.THUNDER_BLUFF },
					},
				},
				classes = { WARRIOR },
				lvl = 30,
			}),
			q(890, {	-- The Missing Shipment (1/2)
				sourceQuest = 887,	-- Southsea Freebooters
				qg = 3391,	-- Gazlowe
				qi = 5080,	-- Gazlowe's Ledger
				coord = { 62.68, 36.24, MAP.THE_BARRENS },
				lvl = 9,
			}),
			q(892, {	-- The Missing Shipment (2/2)
				sourceQuest = 890,	-- The Missing Shipment (1/2)
				qg = 3453,	-- Wharfmaster Dizzywig
				qi = 5080,	-- Gazlowe's Ledger
				coord = { 63.35, 38.45, MAP.THE_BARRENS },
				lvl = 9,
			}),
			q(3513, {	-- The Runed Scroll
				qs = 10621,	-- Runed Scroll (QS!)
				races = HORDE_ONLY,
				lvl = 15,
			}),
			q(877, {	-- The Stagnant Oasis
				sourceQuest = 870,	-- The Forgotten Pools
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.26, 31.92, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- Test the Dried Seeds
						providers = {
							{ "i", 5068 },	-- Dried Seeds
							{ "o", 3737 },	-- Bubbling Fissure
						},
						coord = { 55.0, 42.0, MAP.THE_BARRENS },
					}),
				},
			}),
			q(857, {	-- The Tear of the Moons
				qg = 3421,	-- Feegly the Exiled
				coord = { 48.95, 86.32, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 22,
				groups = {
					objective(1, {	-- 0/1 Tear of the Moons
						providers = {
							{ "i", 5038 },	-- Tear of the Moons
							{ "o", 3646 },	-- General Twinbraid's Strongbox
						},
						coord = { 49.1, 84.2, MAP.THE_BARRENS },
					}),
				},
			}),
			q(1791, {	-- The Windwatcher
				sourceQuest = 1719,	-- The Affray
				qg = 6236,	-- Klannoc Macleod
				coord = { 68.6, 49.0, MAP.THE_BARRENS },
				maps = { MAP.ALTERAC_MOUNTAINS },
				classes = { WARRIOR },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(845, {	-- The Zhevra
				sourceQuest = 844,	-- Plainstrider Menace
				qg = 3338,	-- Sergra Darkthorn
				coord = { 52.23, 31.01, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/4 Zhevra Hooves
						provider = { "i", 5086 },	-- Zhevra Hooves
						crs = {
							5831,	-- Swiftmane
							3426,	-- Zhevra Charger
							3466,	-- Zhevra Courser
							3242,	-- Zhevra Runner
						},
					}),
				},
			}),
			q(1502, {	-- Thun'grim Firegaze
				sourceQuest = 1498,	-- Path of Defense
				qg = 5810,	-- Uzzek
				coord = { 61.38, 21.11, MAP.THE_BARRENS },
				maps = { MAP.DUROTAR },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
			}),
			{	-- Tome of the Cabal (1/3)
				allianceQuestData = q(1758, {	-- Tome of the Cabal (1/3) (A)
					sourceQuest = 1798,	-- Seeking Strahad (Stormwind)
				}),
				hordeQuestData = q(1801, {	-- Tome of the Cabal (1/3) (H)
					sourceQuests = {
						2996,	-- Seeking Strahad (Orgrimmar)
						3001,	-- Seeking Strahad (Undercity)
					},
				}),
				qg = 6251,	-- Strahad Farsan
				coord = { 62.6, 35.4, MAP.THE_BARRENS },
				classes = { WARLOCK },
				lvl = 30,
			},
			{	-- Tome of the Cabal (2/3)
				allianceQuestData = q(1802, {	-- Tome of the Cabal (2/3) (A)
					sourceQuest = 1758,	-- Tome of the Cabal (1/3) (A)
					qg = 6294,	-- Krom Stoutarm
					coord = { 74.4, 9.4, MAP.IRONFORGE },
				}),
				hordeQuestData = q(1803, {	-- Tome of the Cabal (2/3) (H)
					sourceQuest = 1801,	-- Tome of the Cabal (1/3) (H)
					qg = 6293,	-- Jorah Annison
					coord = { 76.6, 36.8, MAP.UNDERCITY },
				}),
				maps = { MAP.HILLSBRAD_FOOTHILLS, MAP.THOUSAND_NEEDLES },
				classes = { WARLOCK },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Moldy Tome
						providers = {
							{ "i", 6931 },	-- Moldy Tome
							{ "o", 92013 },	-- Tome of the Cabal
						},
						coord = { 27.8, 72.9, MAP.HILLSBRAD_FOOTHILLS },
					}),
					objective(2, {	-- 0/1 Tattered Manuscript
						providers = {
							{ "i", 6997 },	-- Tattered Manuscript
							{ "o", 92423 },	-- Damaged Chest
						},
						coord = { 43.5, 32.7, MAP.THOUSAND_NEEDLES },
					}),
				},
			},
			{	-- Tome of the Cabal (3/3)
				allianceQuestData = q(1804, {	-- Tome of the Cabal (3/3) (A)
					sourceQuest = 1802,	-- Tome of the Cabal (2/3) (A)
					qg = 6294,	-- Krom Stoutarm
					qi = 7006,	-- Reconstructed Tome
					coord = { 74.4, 9.4, MAP.IRONFORGE },
				}),
				hordeQuestData = q(1805, {	-- Tome of the Cabal (3/3) (H)
					sourceQuest = 1803,	-- Tome of the Cabal (2/3) (H)
					qg = 6293,	-- Jorah Annison
					qi = 7006,	-- Reconstructed Tome
					coord = { 76.6, 36.8, MAP.UNDERCITY },
				}),
				maps = { MAP.WETLANDS },
				classes = { WARLOCK },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/3 Rod of Channeling
						provider = { "i", 6930 },	-- Rod of Channeling
						crs = {
							1057,	-- Dragonmaw Bonewarder
							1038,	-- Dragonmaw Shadowwarder
						},
					}),
				},
			},
			q(1824, {	-- Trial at the Field of Giants
				sourceQuest = 1823,	-- Speak with Ruga
				qg = 6394,	-- Ruga Ragetotem
				coord = { 44.68, 59.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/5 Twitching Antenna
						provider = { "i", 7119 },	-- Twitching Antenna
						crs = {
							3250,	-- Silithid Creeper
							3251,	-- Silithid Grub
							3253,	-- Silithid Harvester
							3503,	-- Silithid Protector
							3252,	-- Silithid Swarmer
						},
					}),
					i(7120),	-- Ruga's Bulwark
				},
			}),
			q(878, {	-- Tribes at War
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/6 Bristleback Water Seeker slain
						provider = { "n", 3260 },	-- Bristleback Water Seeker
					}),
					objective(2, {	-- 0/12 Bristleback Thornweaver slain
						provider = { "n", 3261 },	-- Bristleback Thornweaver
					}),
					objective(3, {	-- 0/12 Bristleback Geomancer slain
						provider = { "n", 3263 },	-- Bristleback Geomancer
					}),
				},
			}),
			q(959, {	-- Trouble at the Docks
				qg = 3665,	-- Crane Operator Bigglefuzz
				coord = { 63.1, 37.6, MAP.THE_BARRENS },
				maps = { MAP.WAILING_CAVERNS },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/1 99-Year-Old Port
						provider = { "i", 5334 },	-- 99-Year-Old Port
						coord = { 45.0, 35.2, MAP.THE_BARRENS },
						cr = 3655,	-- Mad Magglish
					}),
				},
			}),
			q(95621, {	-- Trouble in the Valley
				qg = 261366,	-- Walton <Tanner>
				coord = { 42.01, 11.44, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- Benedict's Orders
						provider = { "i", 270151 },	-- Benedict's Orders (QI!)
					}),
				},
			}),
			q(1839, {	-- Ula'elek and the Brutal Gauntlets
				sourceQuest = 1838,	-- Brutal Armor
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.2, 30.2, MAP.THE_BARRENS },
				maps = { MAP.DUROTAR },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(95508, {	-- Unwelcome Guests
				qg = 261366,	-- Walton <Tanner>
				coord = { 42.0, 11.4, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- Assist Walton
						provider = { "n", 261367 },	-- Walton
					}),
					i(269716),	-- Keen Skinning Knife
					i(269742),	-- Walton's Second-Favorite Gun
					i(269717),	-- Wildgore Greatsword
				},
			}),
			q(851, {	-- Verog the Dervish
				sourceQuest = 850,	-- Kolkar Leaders
				qg = 3389,	-- Regthar Deathgate
				coord = { 45.34, 28.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Verog's Head
						provider = { "i", 5023 },	-- Verog's Head
						coord = { 53.0, 41.6, MAP.THE_BARRENS },
						cr = 3395,	-- Verog the Dervish
					}),
				},
			}),
			q(1505, {	-- Veteran Uzzek
				altQuests = { 1502, 1819 },	-- Thun'grim Firegaze / Ulag the Cleaver
				qgs = {
					3170,	-- Tarshaw Jaggedscar
					3354,	-- Sorek
					3063,	-- Krang Stonehoof
				},
				coords = {
					{ 54.18, 42.47, MAP.DUROTAR },
					{ 49.4, 60.4, MAP.MULGORE },
					{ 80.3, 32.4, MAP.ORGRIMMAR },
				},
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
			}),
			q(95507, {	-- Vrang's Game
				qg = 3682,	-- Vrang Wildgore <Weaponsmith & Armorcrafter>
				coord = { 43.8, 12.21, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- Trapped Game
						providers = {
							{ "i", 269719 },	-- Trapped Game (QI!)
							{ "o", 640104 },	-- Sprung Trap
						},
						coords = {
							{ 42.9, 15.0, MAP.THE_BARRENS },
							{ 43.0, 16.5, MAP.THE_BARRENS },
							{ 43.4, 14.3, MAP.THE_BARRENS },
							{ 43.9, 14.4, MAP.THE_BARRENS },
							{ 44.2, 13.0, MAP.THE_BARRENS },
							{ 44.8, 16.9, MAP.THE_BARRENS },
							{ 45.3, 14.0, MAP.THE_BARRENS },
							{ 45.4, 15.3, MAP.THE_BARRENS },
							{ 46.4, 13.1, MAP.THE_BARRENS },
							{ 46.9, 12.4, MAP.THE_BARRENS },
							{ 47.6, 12.6, MAP.THE_BARRENS },
							{ 47.9, 11.1, MAP.THE_BARRENS },
							{ 50.2, 12.7, MAP.THE_BARRENS },
						},
					}),
				},
			}),
			q(895, {	-- WANTED: Baron Longshore
				provider = { "o", 3972 },	-- WANTED
				coord = { 62.59, 37.47, MAP.THE_BARRENS },
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Baron Longshore's Head
						provider = { "i", 5084 },	-- Baron Longshore's Head
						coord = { 62.6, 49.8, MAP.THE_BARRENS },
						cr = 3467,	-- Baron Longshore <Southsea Freebooters>
					}),
				},
			}),
			q(92706, {	-- WANTED: Bruuz
				provider = { "o", 3972 },	-- WANTED
				coord = { 62.59, 37.47, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 15,
				groups = {
					objective(1, {	-- 0/1 Bruuz's Dorsal Fin
						provider = { "i", 253710 },	-- Bruuz's Dorsal Fin
						coord = { 64.7, 39.0, MAP.THE_BARRENS },
						cr = 209797,	-- Bruuz
					}),
				},
			}),
			q(885, {	-- Washte Pawne
				qs = 5103,	-- Washte Pawne's Feather (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(972, {	-- Water Sapta [The Barrens]
				sourceQuest = 220,	-- Call of Water (6/9)
				qg = 5901,	-- Islen Waterseer
				coord = { 65.8, 43.8, MAP.THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				repeatable = true,
				lvl = 20,
				groups = {
					i(6637),	-- Water Sapta
				},
			}),
			q(893, {	-- Weapons of Choice
				qg = 3433,	-- Tatternack Steelforge
				coord = { 45.10, 57.69, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/1 Razormane Backstabber
						provider = { "i", 5093 },	-- Razormane Backstabber
					}),
					objective(2, {	-- 0/1 Charred Razormane Wand
						provider = { "i", 5092 },	-- Charred Razormane Wand
					}),
					objective(3, {	-- 0/1 Razormane War Shield
						provider = { "i", 5094 },	-- Razormane War Shield
					}),
					i(5322),	-- Demolition Hammer
					i(5323),	-- Everglow Lantern
				},
			}),
			q(3921, {	-- Wenikee Boltbucket
				sourceQuest = 902,	-- Samophlange (4/4)
				qg = 3442,	-- Sputtervalve
				qi = 11142,	-- Broken Samophlange
				coord = { 62.98, 37.21, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(1492, {	-- Wharfmaster Dizzywig
				qg = 3390,	-- Apothecary Helbrim
				qi = 6462,	-- Secure Crate
				coord = { 51.44, 30.15, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
			}),
			q(5044, {	-- Wisdom of Agamaggan
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(97250, {	-- Wrongly Blamed, Justly Corrected
				qg = 5911,	-- Grunt Logmar
				coord = { 44.62, 59.27, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 18,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- Encroaching Soldier
						provider = { "n", 268622 },	-- Encroaching Soldier
					}),
					objective(2, {	-- Outraged Pillager
						provider = { "n", 268623 },	-- Outraged Pillager
					}),
					i(277286),	-- Encroacher's Claim
					i(277288),	-- Pathfinder's Clearway
					i(277289),	-- Traveler's Shawl
				},
			}),
		}),
		n(RARES, {
			n(THE_BARRENS_ALLIANCE_OUTRUNNERS, {	-- Alliance Outrunners
				coords = {
					{ 45.6, 41.2, MAP.THE_BARRENS },
					{ 48.8, 42.6, MAP.THE_BARRENS },
					{ 50.4, 43.8, MAP.THE_BARRENS },
					{ 50.2, 46.8, MAP.THE_BARRENS },
					{ 48.8, 52.4, MAP.THE_BARRENS },
					{ 47.6, 55.8, MAP.THE_BARRENS },
					{ 45.6, 61.0, MAP.THE_BARRENS },
					{ 45.4, 66.8, MAP.THE_BARRENS },
					{ 46.6, 72.6, MAP.THE_BARRENS },
					{ 48.6, 77.6, MAP.THE_BARRENS },
					{ 48.6, 79.6, MAP.THE_BARRENS },
					{ 46.4, 81.6, MAP.THE_BARRENS },
					{ 46.6, 78.2, MAP.THE_BARRENS },
					{ 47.8, 64.2, MAP.THE_BARRENS },
					{ 49.4, 61.2, MAP.THE_BARRENS },
					{ 46.6, 46.8, MAP.THE_BARRENS },
					{ 46.0, 45.6, MAP.THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					n(5797, {	-- Aean Swiftriver <Alliance Outrunner>
						i(285347, {	-- Alliance Outrunner Bow
							timeline = { TIMELINE.ADDED_1_60_1 },
						}),
						i(10621),	-- Runed Scroll (QS!)
					}),
					n(5799, {	-- Hannah Bladeleaf <Alliance Outrunner>
						i(285348, {	-- Alliance Outrunner Healing Rod
							timeline = { TIMELINE.ADDED_1_60_1 },
						}),
					}),
					n(5800, {	-- Marcus Bel <Alliance Outrunner>
						i(285350, {	-- Alliance Outrunner Staff
							timeline = { TIMELINE.ADDED_1_60_1 },
						}),
					}),
					n(5798, {	-- Thora Feathermoon <Alliance Outrunner>
						i(285346, {	-- Alliance Outrunner's Sword
							timeline = { TIMELINE.ADDED_1_60_1 },
						}),
					}),
				},
			}),
			n(5834, {	-- Azzere the Skyblade
				coords = {
					{ 44.6, 62.2, MAP.THE_BARRENS },
					{ 46.6, 63.0, MAP.THE_BARRENS },
					{ 44.8, 64.0, MAP.THE_BARRENS },
				},
				groups = {
					i(286540, {	-- The Skyblade
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3672, {	-- Boahn <Druid of the Fang>
				coord = { 49.1, 33.9, MAP.THE_BARRENS },
				description = [[~L.ROAMS_AROUND_THE_WATERFALL_JUST_OUTSIDE_THE_WAILING_DESCRIPTION]],
				groups = {
					i(5423),	-- Boahn's Fang
					i(5422),	-- Brambleweed Leggings
				},
			}),
			n(5838, {	-- Brokespear
				coords = {
					{ 53.6, 40.0, MAP.THE_BARRENS },
					{ 53.0, 44.6, MAP.THE_BARRENS },
					{ 54.6, 46.2, MAP.THE_BARRENS },
					{ 56.6, 43.6, MAP.THE_BARRENS },
					{ 57.2, 41.6, MAP.THE_BARRENS },
				},
				groups = {
					i(7559),	-- Runic Cane
				},
			}),
			n(5827, {	-- Brontus
				coords = {
					{ 49.6, 58.0, MAP.THE_BARRENS },
					{ 49.0, 60.8, MAP.THE_BARRENS },
					{ 48.6, 63.0, MAP.THE_BARRENS },
					{ 47.6, 58.8, MAP.THE_BARRENS },
					{ 47.4, 65.6, MAP.THE_BARRENS },
					{ 46.6, 67.4, MAP.THE_BARRENS },
					{ 46.6, 71.6, MAP.THE_BARRENS },
					{ 46.0, 75.8, MAP.THE_BARRENS },
					{ 44.8, 79.4, MAP.THE_BARRENS },
					{ 44.4, 75.6, MAP.THE_BARRENS },
				},
				groups = {
					i(285338, {	-- Kodohide Legguards
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5851, {	-- Captain Gerogg Hammertoe <Bael'dun Captain of the Guard>
				coord = { 49.6, 83.8, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(285344, {	-- Guard Captain's Barrier
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5849, {	-- Digger Flameforge <Excavation Specialist>
				coord = { 47.6, 85.6, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(4785, {	-- Brimstone Belt
						description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_6B844_DESCRIPTION]],
					}),
				},
			}),
			n(5865, {	-- Dishu
				coords = {
					{ 49.6, 15.8, MAP.THE_BARRENS },
					{ 51.0, 20.6, MAP.THE_BARRENS },
					{ 49.8, 27.6, MAP.THE_BARRENS },
					{ 51.6, 26.8, MAP.THE_BARRENS },
				},
				groups = {
					i(286533, {	-- Cheetah Hide Grips
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3270, {	-- Elder Mystic Razorsnout
				coords = {
					{ 58.6, 26.8, MAP.THE_BARRENS },
					{ 59.0, 24.6, MAP.THE_BARRENS },
				},
				groups = {
					i(4768),	-- Adept's Gloves
					i(4771),	-- Harvest Cloak
				},
			}),
			n(5836, {	-- Engineer Whirleygig
				coord = { 56.2, 8.6, MAP.THE_BARRENS },
				groups = {
					i(285366, {	-- Whirleygig's Supply Stash
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(285282, {	-- Jagged Knives
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5835, {	-- Foreman Grills
				coord = { 56.6, 8.6, MAP.THE_BARRENS },
				groups = {
					i(285351, {	-- Foreman's Enforcers
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5863, {	-- Geopriest Gukk'rok
				coords = {
					{ 41.2, 45.6, MAP.THE_BARRENS },
					{ 42.6, 47.2, MAP.THE_BARRENS },
					{ 43.8, 48.4, MAP.THE_BARRENS },
					{ 43.6, 52.2, MAP.THE_BARRENS },
					{ 45.6, 52.4, MAP.THE_BARRENS },
				},
				groups = {
					i(1539),	-- Gnarled Hermit's Staff
				},
			}),
			n(3398, {	-- Gesharahan
				coord = { 46.6, 39.6, MAP.THE_BARRENS },
				groups = {
					i(5183),	-- Pulsating Hydra Heart
					i(5182),	-- Shiver Blade
				},
			}),
			n(5859, {	-- Hagg Taurenbane <Razormane Champion>
				coords = {
					{ 41.6, 78.8, MAP.THE_BARRENS },
					{ 42.0, 81.6, MAP.THE_BARRENS },
					{ 43.4, 84.0, MAP.THE_BARRENS },
					{ 45.0, 84.6, MAP.THE_BARRENS },
					{ 44.8, 79.6, MAP.THE_BARRENS },
				},
				groups = {
					i(285328, {	-- Taurenbane's Family Cleaver
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5847, {	-- Heggin Stonewhisker <Bael'dun Chief Engineer>
				coord = { 47.0, 83.8, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(2035, {	-- Sword of the Night Sky
						description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_6B844_DESCRIPTION]],
					}),
				},
			}),
			n(5828, {	-- Humar the Pridelord
				coord = { 62.0, 33.6, MAP.THE_BARRENS },
				groups = {
					i(285331, {	-- Mark of the Pack Leader
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5848, {	-- Malgin Barleybrew <Bael'dun Morale Officer>
				coord = { 49.4, 84.4, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					2723,	-- Bottle of Dalaran Noir
					2594,	-- Flagon of Dwarven Honeymead/Mead
					2593,	-- Flask of Stormwind Tawny
					2595,	-- Jug of Badlands Bourbon
					2596,	-- Skin of Dwarven Stout
				}},
				groups = {
					i(286541, {	-- Bael'dun Tankard
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3470, {	-- Rathorian
				coord = { 47.6, 19.2, MAP.THE_BARRENS },
				groups = {
					i(5111),	-- Rathorian's Cape
					i(5112),	-- Ritual Blade
				},
			}),
			n(5841, {	-- Rocklance
				coords = {
					{ 53.4, 37.4, MAP.THE_BARRENS },
					{ 53.8, 41.2, MAP.THE_BARRENS },
					{ 53.0, 44.6, MAP.THE_BARRENS },
					{ 54.6, 48.0, MAP.THE_BARRENS },
					{ 55.4, 45.6, MAP.THE_BARRENS },
					{ 56.8, 41.8, MAP.THE_BARRENS },
					{ 55.6, 39.0, MAP.THE_BARRENS },
				},
				groups = {
					i(285339, {	-- Centaur War Chain
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(285282, {	-- Jagged Knives
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3253, {	-- Silithid Harvester
				coords = {
					{ 42.6, 70.6, MAP.THE_BARRENS },
					{ 44.6, 70.0, MAP.THE_BARRENS },
					{ 44.4, 74.0, MAP.THE_BARRENS },
					{ 47.8, 70.2, MAP.THE_BARRENS },
				},
				groups = {
					i(5138, {	-- Harvester's Head
						races = HORDE_ONLY,
					}),
					i(286534, {	-- Silithid Piercer
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5830, {	-- Sister Rathtalon
				coords = {
					{ 39.6, 12.8, MAP.THE_BARRENS },
					{ 39.0, 16.2, MAP.THE_BARRENS },
					{ 40.6, 17.8, MAP.THE_BARRENS },
				},
				groups = {
					i(285345, {	-- Feather Padded Treads
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3295, {	-- Sludge Beast
				coords = {
					{ 56.6, 7.4, MAP.THE_BARRENS },
					{ 56.2, 9.6, MAP.THE_BARRENS },
				},
				groups = {
					i(286535, {	-- Sludge-Stained Band
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5829, {	-- Snort the Heckler
				coords = {
					{ 41.8, 20.4, MAP.THE_BARRENS },
					{ 40.8, 23.4, MAP.THE_BARRENS },
					{ 41.4, 27.2, MAP.THE_BARRENS },
				},
				groups = {
					i(286536, {	-- Heckler's Hide
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5837, {	-- Stonearm
				coords = {
					{ 46.6, 23.0, MAP.THE_BARRENS },
					{ 42.2, 24.6, MAP.THE_BARRENS },
				},
				groups = {
					i(1355),	-- Buckskin Cape
				},
			}),
			n(5831, {	-- Swiftmane
				coords = {
					{ 60.6, 30.4, MAP.THE_BARRENS },
					{ 59.2, 32.6, MAP.THE_BARRENS },
					{ 61.8, 33.8, MAP.THE_BARRENS },
				},
				groups = {
					i(285330, {	-- Signet of the Zhevra
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5864, {	-- Swinegart Spearhide
				coords = {
					{ 41.4, 45.6, MAP.THE_BARRENS },
					{ 42.2, 48.0, MAP.THE_BARRENS },
					{ 45.2, 49.0, MAP.THE_BARRENS },
				},
				groups = {
					i(285332, {	-- Puncturing Spear
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5842, {	-- Takk the Leaper
				coords = {
					{ 58.2, 7.6, MAP.THE_BARRENS },
					{ 60.6, 10.0, MAP.THE_BARRENS },
					{ 61.0, 13.6, MAP.THE_BARRENS },
				},
				groups = {
					i(285329, {	-- Raptor Hide Cloak
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5832, {	-- Thunderstomp
				coords = {
					{ 47.0, 77.2, MAP.THE_BARRENS },
					{ 46.4, 78.6, MAP.THE_BARRENS },
					{ 48.0, 80.8, MAP.THE_BARRENS },
				},
				groups = {
					i(286537, {	-- Thunderstomp's Horn
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3652, {	-- Trigore the Lasher
				description = [[~L.INSIDE_THE_POOL_OF_WATER_OUTSIDE_THE_WAILING_DESCRIPTION]],
				coord = { 52.0, 54.0, MAP.THE_BARRENS },
				groups = {
					i(5425),	-- RuneChain Girdle [7.0.3+] / Runescale Girdle
					i(5426),	-- Serpent's Kiss
				},
			}),
		}),
		n(TREASURES, {
			o(3743, {	-- Fissure Plant
				description = [[~L.APPEARS_FOR_ABOUT_TWO_MINUTES_AFTER_THE_DRIED_DESCRIPTION]],
				coord = { 55.6, 42.7, MAP.THE_BARRENS },
				groups = {
					i(5066),	-- Fissure Plant
				},
			}),
			o(3642, {	-- Kolkars' Booty
				description = [[~L.CONTAINS_RANDOM_LOW_LEVEL_GREENS_DESCRIPTION]],
				coords = {
					{ 43.0, 23.5, MAP.THE_BARRENS },
					{ 52.8, 41.8, MAP.THE_BARRENS },
					{ 44.3, 37.7, MAP.THE_BARRENS },
				},
				cost = { { "i", 5020, 1 } },	-- Kolkar Booty Key
			}),
			o(407566, {	-- Goblin Tome
				coord = { 62.7, 36.3, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(208800),	-- Baxtan: On Destructive Magics
				},
			}),
			o(409700, {	-- Manual
				coord = { 56.3, 8.8, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(209847),	-- Arcanic Systems Manual
				},
			}),
		}),
		n(VENDORS, {
			n(3481, {	-- Barg <General Supplies>
				coord = { 51.6, 30.0, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					3111,	-- Crude Throwing Axe
					2947,	-- Small Throwing Knife
					3131,	-- Weighted Throwing Axe
				}},
			}),
			n(3495, {	-- Gagsprocket <Engineering Goods>
				coord = { 62.7, 36.3, MAP.THE_BARRENS },
				groups = {
					i(18648, {	-- Schematic: Green Firework (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3493, {	-- Grazlix <Armorer & Shieldcrafter>
				coord = { 62.2, 38.4, MAP.THE_BARRENS },
				sym = {
					SymSelector.select("VENDOR_SCALEMAIL"),	-- Scalemail
					{ "pop" },
					{ "select", "itemID",
						2445,	-- Large Metal Shield
						17188,	-- Ringed Buckler
					},
				},
				groups = {
					i(4799, {	-- Antiquated Cloak
						isLimited = true,
					}),
					i(4821, {	-- Bear Buckler
						isLimited = true,
					}),
					i(4797, {	-- Fiery Cloak
						isLimited = true,
					}),
					i(4820, {	-- Guardian Buckler
						isLimited = true,
					}),
					i(4798, {	-- Heavy Runed Cloak
						isLimited = true,
					}),
					i(4816, {	-- Legionnaire's Leggings
						isLimited = true,
					}),
					i(4800, {	-- Mighty Chain Pants
						isLimited = true,
					}),
					i(4822, {	-- Owl's Disk
						isLimited = true,
					}),
				},
			}),
			n(3486, {	-- Halija Whitestrider <Clothier>
				coord = { 52.2, 31.8, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_HEAVY_WEAVE"),	-- Heavy Weave
					{ "pop" },
					{ "select", "itemID",
						16059,	-- Common Brown Shirt
						3428,	-- Common Gray Shirt
						16060,	-- Common White Shirt
					},
				},
				groups = {
					i(4790, {	-- Inferno Cloak
						isLimited = true,
					}),
					i(4782, {	-- Solstice Robe
						isLimited = true,
					}),
					i(4792, {	-- Spirit Cloak
						isLimited = true,
					}),
					i(4793, {	-- Sylvan Cloak
						isLimited = true,
					}),
					i(4781, {	-- Whispering Cloak
						isLimited = true,
					}),
					i(4786, {	-- Wise Man's Belt
						isLimited = true,
					}),
				},
			}),
			n(3490, {	-- Hula'mahi <Reagents and Herbs>
				coord = { 51.4, 30.2, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(6053, {	-- Recipe: Holy Protection Potion (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3491, {	-- Ironzar <Weaponsmith>
				coord = { 62.2, 37.4, MAP.THE_BARRENS },
				sym = {{ "select", "itemID",
					2025,	-- Bearded Axe
					2029,	-- Cleaver
					2024,	-- Espadon
					2030,	-- Gnarled Staff
					2028,	-- Hammer
					2208,	-- Poniard
					2026,	-- Rock Hammer
					2027,	-- Scimitar
				}},
			}),
			n(3483, {	-- Jahan Hawkwing <Leather & Mail Armor Merchant>
				coord = { 51.2, 29.0, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CHAINMAIL,	-- Chainmail
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
				},
			}),
			n(3498, {	-- Jazzik <General Supplies>
				coord = { 61.8, 38.8, MAP.THE_BARRENS },
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
					3131,	-- Weighted Throwing Axe
				}},
			}),
			n(3683, {	-- Kiknikle <Stylish Clothier>
				coord = { 41.8, 38.6, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_HEAVY_WEAVE"),	-- Heavy Weave
					{ "pop" },
				},
				groups = {
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
					i(4782, {	-- Solstice Robe
						isLimited = true,
					}),
					i(4781, {	-- Whispering Vest
						isLimited = true,
					}),
					i(4786, {	-- Wise Man's Belt
						isLimited = true,
					}),
				},
			}),
			n(3497, {	-- Kilxx <Fisherman>
				coord = { 62.8, 38.2, MAP.THE_BARRENS },
				sym = {
					SymSelector.select("VENDOR_FOOD_FISH"),	-- Fish
					{ "pop" },
					{ "select", "itemID",
						6330,	-- Recipe: Bristle Whisker Catfish (RECIPE!)
						6368,	-- Recipe: Rainbow Fin Albacore (RECIPE!)
					},
				},
			}),
			n(3658, {	-- Lizzarik <Weapon Dealer>
				coords = {
					{ 52.4, 30.6, MAP.THE_BARRENS },
					{ 61.8, 38.2, MAP.THE_BARRENS },
				},
				description = [[~L.TRAVELS_ON_THE_ROAD_BETWEEN_RATCHET_AND_THE_DESCRIPTION]],
				sym = {{ "select", "itemID",
					1198,	-- Claymore
					851,	-- Cutlass
					1197,	-- Giant Mace
					853,	-- Hatchet
					2207,	-- Jambiya
					852,	-- Mace
					854,	-- Quarter Staff
					1196,	-- Tabar
				}},
				groups = {
					i(4765, {	-- Enamelled Broadsword
						isLimited = true,
					}),
					i(4766, {	-- Feral Blade
						isLimited = true,
					}),
					i(4778, {	-- Heavy Spiked Mace
						isLimited = true,
					}),
					i(4777, {	-- Ironwood Maul
						isLimited = true,
					}),
				},
			}),
			n(3479, {	-- Nargal Deatheye <Weaponsmith>
				coord = { 51.2, 29.2, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					1198,	-- Claymore
					851,	-- Cutlass
					1197,	-- Giant Mace
					853,	-- Hatchet
					2207,	-- Jambiya
					852,	-- Mace
					854,	-- Quarter Staff
					1196,	-- Tabar
				}},
				groups = {
					i(4765, {	-- Enamelled Broadsword
						isLimited = true,
					}),
					i(4766, {	-- Feral Blade
						isLimited = true,
					}),
				},
			}),
			n(3684, {	-- Pizznukle <Leather Armor Merchant>
				coord = { 41.8, 38.6, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_TANNED_LEATHER"),	-- Tanned Leather
					{ "pop" },
				},
				groups = {
					i(4788, {	-- Agile Boots
						isLimited = true,
					}),
					i(4789, {	-- Stable Boots
						isLimited = true,
					}),
				},
			}),
			n(3499, {	-- Ranik <Trade Supplies>
				coord = { 61.9, 38.7, MAP.THE_BARRENS },
				groups = {
					i(6272, {	-- Pattern: Blue Linen Robe (RECIPE!)
						isLimited = true,
					}),
					i(6275, {	-- Pattern: Greater Adept's Robe (RECIPE!)
						isLimited = true,
					}),
					i(5640, {	-- Recipe: Rage Potion (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(10380, {	-- Sanuye Runetotem <Leather Armor Merchant>
				coord = { 45.0, 59.0, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_TANNED_LEATHER"),	-- Tanned Leather
					{ "pop" },
				},
			}),
			n(8307, {	-- Tarban Hearthgrain <Baker>
				coord = { 55.0, 32.0, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_BREAD"),	-- Bread
					{ "pop" },
					{ "select", "itemID",
						2692,	-- Hot Spices
						2678,	-- Mild Spices
						21219,	-- Recipe: Sagefish Delight (RECIPE!)
						21099,	-- Recipe: Smoked Sagefish (RECIPE!)
						159,	-- Refreshing Spring Water
						4536,	-- Shiny Red Apple
						10284,	-- Simple Flour
						4470,	-- Simple Wood
						3713,	-- Soothing Spices
						11291,	-- Star Wood
						272941,	-- Thick Logs
					},
				},
			}),
			n(3482, {	-- Tari'qa <Trade Supplies>
				coord = { 51.6, 30.0, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(5488),	-- Recipe: Crispy Lizard Tail (RECIPE!)
					i(5486),	-- Recipe: Strider Stew (RECIPE!)
				},
			}),
			n(3488, {	-- Uthrok <Bowyer & Gunsmith>
				coord = { 51.0, 29.0, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2511,	-- Hunter's Boomstick
					2507,	-- Laminated Recurve Bow
					2509,	-- Ornate Blunderbuss
					3026,	-- Reinforced Bow
				}},
				groups = {
					i(11304, {	-- Fine Longbow
						isLimited = true,
					}),
				},
			}),
			n(3492, {	-- Vexspindle <Cloth & Leather Armor Merchant>
				coord = { 62.2, 38.4, MAP.THE_BARRENS },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
					},
					{ "pop" },
				},
				groups = {
					i(4795, {	-- Bear Bracers
						isLimited = true,
					}),
					i(4796, {	-- Owl Bracers
						isLimited = true,
					}),
					i(4794, {	-- Wolf Bracers
						isLimited = true,
					}),
				},
			}),
			n(3682, {	-- Vrang Wildgore <Weaponsmith & Armorcrafter>
				coord = { 43.8, 12.2, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_SCALEMAIL"),	-- Scalemail
					{ "pop" },
				},
				groups = {
					i(4799, {	-- Antiquated Cloak
						isLimited = true,
					}),
					i(4765, {	-- Enamelled Broadsword
						isLimited = true,
					}),
					i(4766, {	-- Feral Blade
						isLimited = true,
					}),
					i(4797, {	-- Fiery Cloak
						isLimited = true,
					}),
					i(4798, {	-- Heavy Runed Cloak
						isLimited = true,
					}),
					i(4778, {	-- Heavy Spiked Mace
						isLimited = true,
					}),
					i(4777, {	-- Ironwood Maul
						isLimited = true,
					}),
					i(4816, {	-- Legionnaire's Leggings
						isLimited = true,
					}),
					i(4800, {	-- Mighty Chain Pants
						isLimited = true,
					}),
				},
			}),
			n(265574, {	-- Winklespark <Ratchet Quartermaster>
				coord = { 62.6, 37.6, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = bubbleDownClassicRep(FACTION_RATCHET, {
					{	-- Neutral

					}, {	-- Friendly
						i(274740),	-- Quilted Cloak
						i(274741),	-- Rumpled Kilt
						i(274742),	-- Ratchet Wristwraps
					}, {	-- Honored
						i(274744),	-- Barrens Basher
						i(274743),	-- Defective Samophlange
					}, {	-- Revered
						i(274021),	-- Barrens Headband
					}, {	-- Exalted
					},
				}),
			}),
			n(3485, {	-- Wrahk <Tailoring Supplies>
				coord = { 52.2, 31.6, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(6272, {	-- Pattern: Blue Linen Robe (RECIPE!)
						isLimited = true,
					}),
					i(6270, {	-- Pattern: Blue Linen Vest (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(5944, {	-- Yonada <Tailoring & Leatherworking Supplies>
				coord = { 45.0, 59.2, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(6274, {	-- Pattern: Blue Overalls (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3489, {	-- Zargh <Butcher>
				coord = { 52.6, 29.8, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_MEAT"),	-- Meat
					{ "pop" },
				},
				groups = {
					i(3735),	-- Recipe: Hot Lion Chops (RECIPE!)
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(5075, {	-- Blood Shard
				providers = {
					{ "n", 3261 },	-- Bristleback Thornweaver
					{ "n", 3263 },	-- Bristleback Geomancer
					{ "n", 3260 },	-- Bristleback Water Seeker
					{ "n", 3258 },	-- Bristleback Hunter
					{ "o", 3763 },	-- Copper Vein (The Barrens - Blood Shard)
					{ "o", 3764 },	-- Tin Vein (The Barrens - Blood Shard)
				},
			}),
			i(5092, {	-- Charred Razormane Wand
				cr = 3458,	-- Razormane Seer
				coords = {
					{ 42.6, 79.0, MAP.THE_BARRENS },
					{ 43.0, 83.2, MAP.THE_BARRENS },
				},
			}),
			i(5107, {	-- Deckhand's Shirt
				crs = {
					3381,	-- Southsea Brigand
					3382,	-- Southsea Cannoneer
					3383,	-- Southsea Cutthroat
					3384,	-- Southsea Privateer
				},
			}),
			i(5051, {	-- Dig Rat
				description = [[~L.ONLY_DROPS_FROM_DIG_RATS_IN_THE_BARRENS_DESCRIPTION]],
				coord = { 48.8, 84.8, MAP.THE_BARRENS },	-- Bael Modan Excavation
				cr = 3444,	-- Dig Rat
			}),
			i(5099, {	-- Hoof of Lakota'mani (QS!)
				coord = { 47.6, 51.6, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				cr = 3474,	-- Lakota'mani
			}),
			i(5020, {	-- Kolkar Booty Key
				coords = {
					{ 44.4, 23.6, MAP.THE_BARRENS },
					{ 47.4, 41.8, MAP.THE_BARRENS },
					{ 53.6, 40.0, MAP.THE_BARRENS },
				},
				crs = {
					3272,	-- Kolkar Wrangler
					3273,	-- Kolkar Stormer
					3394,	-- Barak Kodobane
				},
			}),
			i(5102, {	-- Owatanka's Tailspike (QS!)
				coords = {
					{ 45.4, 62.8, MAP.THE_BARRENS },
					{ 49.6, 59.6, MAP.THE_BARRENS },
				},
				races = HORDE_ONLY,
				cr = 3473,	-- Owatanka
			}),
			i(5093, {	-- Razormane Backstabber
				crs = {
					3457,	-- Razormane Stalker
					3456,	-- Razormane Pathfinder
				},
				coords = {
					{ 41.8, 79.6, MAP.THE_BARRENS },
					{ 43.8, 83.2, MAP.THE_BARRENS },
				},
			}),
			i(5094, {	-- Razormane War Shield
				cr = 3459,	-- Razormane Warfrenzy
				coords = {
					{ 41.6, 79.0, MAP.THE_BARRENS },
					{ 42.2, 81.6, MAP.THE_BARRENS },
				},
			}),
			i(6663, {	-- Recipe: Elixir of Giant Growth (RECIPE!)
				description = [[~L.CAN_DROP_FROM_ANY_MOB_IN_THE_BARRENS_DESCRIPTION]],
			}),
			i(6661, {	-- Recipe: Savory Deviate Delight (RECIPE!)
				description = [[~L.CAN_DROP_FROM_ANY_MOB_IN_THE_BARRENS_DESCRIPTION]],
			}),
			i(250187, {	-- Recipe: Tasty Raptor Bites (RECIPE!)
				coord = { 56.2, 37.6, MAP.THE_BARRENS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				cr = 3255,	-- Sunscale Screecher
			}),
			i(5165, {	-- Sunscale Feather
				crs = {
					3254,	-- Sunscale Lashtail
					3255,	-- Sunscale Screecher
					3256,	-- Sunscale Scytheclaw
				},
			}),
			i(5052, {	-- Unconscious Dig Rat
				cr = 3444,	-- Dig Rat
			}),
			i(5103, {	-- Washte Pawne's Feather (QS!)
				coord = { 44.8, 78.8, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				cr = 3472,	-- Washte Pawne
			}),
		}),
	},
});
root(ROOTS.HiddenQuestTriggers, {
	q(55296, {	-- Completed when turning in Chen's Empty Keg (2/3) (821)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
});
