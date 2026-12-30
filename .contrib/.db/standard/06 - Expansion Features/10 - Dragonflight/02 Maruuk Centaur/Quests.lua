-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_MARUUK_CENTAUR, {
		n(RENOWN, {
			n(QUESTS, bubbleDownRep(FACTION_MARUUK_CENTAUR, {
				{		-- RENOWN 1 --
					q(72429, {	-- Orientation: Maruukai
						qgs = {
							191283,	-- Sansok Khan
							195543,	-- Sansok Khan
						},
						coord = { 61.4, 39.6, OHNAHRAN_PLAINS },
						groups = {
							objective(2, {	-- 0/1 Renown Quartermaster
								provider = { "n", 196707 },	-- Quartermaster Huseng <Renown Quartermaster>
								coord = { 60.4, 37.6, OHNAHRAN_PLAINS },
							}),
						},
					}),
				}, {	-- RENOWN 2 --
					q(72762, {	-- Sharing the Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 72117 },	-- Cultural Exchange [Renown 3]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
					------ BoP Centaur Hunting Trophy ------
					q(70928, {	-- Hunting Trophy
						provider = { "n", 195454 },	-- Hunt Instructor Basku
						coord = { 64.0, 41.0, OHNAHRAN_PLAINS },
						maxReputation = { FACTION_MARUUK_CENTAUR, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Centaur Hunting Trophy
								cost = {{ "i", 200093, 1 }},	-- Centaur Hunting Trophy
							}),
						},
					}),
					q(70929, {	-- More Hunting Trophies
						provider = { "n", 195454 },	-- Hunt Instructor Basku
						coord = { 64.0, 41.0, OHNAHRAN_PLAINS },
						maxReputation = { FACTION_MARUUK_CENTAUR, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Centaur Hunting Trophy
								cost = {{ "i", 200093, 5 }},	-- 5x Centaur Hunting Trophy
							}),
						},
					}),
					q(72868, {	-- More Hunting Trophies
						provider = { "n", 195454 },	-- Hunt Instructor Basku
						coord = { 64.0, 41.0, OHNAHRAN_PLAINS },
						maxReputation = { FACTION_MARUUK_CENTAUR, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Centaur Hunting Trophy
								cost = {{ "i", 200093, 20 }},	-- 20x Centaur Hunting Trophy
							}),
						},
					}),
					------ BoA Centaur Hunting Trophy ------
					q(71038, {	-- Hunting Trophy
						provider = { "n", 195454 },	-- Hunt Instructor Basku
						coord = { 64.0, 41.0, OHNAHRAN_PLAINS },
						maxReputation = { FACTION_MARUUK_CENTAUR, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Centaur Hunting Trophy
								cost = {{ "i", 200447, 1 }},	-- Centaur Hunting Trophy
							}),
						},
					}),
					q(71039, {	-- More Hunting Trophies
						provider = { "n", 195454 },	-- Hunt Instructor Basku
						coord = { 64.0, 41.0, OHNAHRAN_PLAINS },
						maxReputation = { FACTION_MARUUK_CENTAUR, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Centaur Hunting Trophy
								cost = {{ "i", 200447, 5 }},	-- 5x Centaur Hunting Trophy
							}),
						},
					}),
					q(72869, {	-- More Hunting Trophies
						provider = { "n", 195454 },	-- Hunt Instructor Basku
						coord = { 64.0, 41.0, OHNAHRAN_PLAINS },
						maxReputation = { FACTION_MARUUK_CENTAUR, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Centaur Hunting Trophy
								cost = {{ "i", 200447, 20 }},	-- 20x Centaur Hunting Trophy
							}),
						},
					}),
				}, {	-- RENOWN 3 --
					q(72117, {	-- Cultural Exchange
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						groups = {
							i(200551),	-- Comfortable Pile of Pelts (TOY!)
							i(198402),	-- Maruuk Cooking Pot (TOY!)
							i(200550),	-- Very Comfortable Pelt (TOY!)
							i(189765),	-- Maruuk Centaur Supply Satchel - rewarded only if you already learned all 3 toys
						},
					}),
				}, {	-- RENOWN 4 --
					q(71229, {	-- Call of the Plains
						-- #if BEFORE 10.2.6
						description = "Spawns Anywhere on Dragon Isles.",
						-- #endif
						provider = { "n", 197627 },	-- Roki
						-- #if AFTER 10.2.6
						coord = { 45.4, 55.0, VALDRAKKEN },
						-- #endif
						maps = {
							-- #if AFTER 10.2.6
							OHNAHRAN_PLAINS,
							-- #else
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
					}),
					q(72763, {	-- Sharing the Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71229 },	-- Call of the Plains [Renown 4]
						DisablePartySync = true,
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 5 --
					q(71231, {	-- Call of the Hunt
						-- #if BEFORE 10.2.6
						description = "Spawns Anywhere on Dragon Isles.",
						-- #endif
						provider = { "n", 197627 },	-- Roki
						-- #if AFTER 10.2.6
						coord = { 45.4, 55.0, VALDRAKKEN },
						-- #endif
						maps = {
							-- #if AFTER 10.2.6
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS,
							-- #else
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
					}),
					q(70501, {	-- License to Hunt
						sourceQuests = {
							71231,	-- Call of the Hunt
							DF_ACCOUNT_CAMPAIGN_QUEST,	-- or HQT 72778
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 195454 },	-- Hunt Instructor Basku
						coord = { 64.0, 41.0, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/100% Hunt Creatures
								providers = {
									{ "n", 195460 },	-- Spotted Prowler
									{ "n", 195461 },	-- Shifty Salamanther
									{ "n", 195456 },	-- Clawfisher Eagle
									{ "n", 195458 },	-- Sprightly Hornstrider
									{ "n", 195457 },	-- Sunwing Ohuna
									{ "n", 195459 },	-- Swift Hornstrider
									{ "n", 195462 },	-- Injured Baby Salamanther
									{ "n", 195506 },	-- Invasive Clearwater Snapper
								},
							}),
							objective(2, {	-- 0/1 Nubagh slain
								provider = { "n", 195514 },	-- Nubagh
								coord = { 67.0, 34.2, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(72761, {	-- Sharing the Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71231 },	-- Call of the Hunt [Renown 5]
						DisablePartySync = true,
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 6 --
					q(71058, {	-- Observing the Wind
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						groups = {
							i(197630, {	-- Windborne Velocidrake: Feathered Neck (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(197596),	-- Windborne Velocidrake: Horned Jaw (MM!)
							i(197604, {	-- Windborne Velocidrake: Ox Horns (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(197610),	-- Windborne Velocidrake: Yellow Horns (MM!)
							i(189765),	-- Maruuk Centaur Supply Satchel - rewarded only if you already learned all Skyriding Manuscripts
						},
					}),
				}, {	-- RENOWN 7 --
					q(71060, {	-- To Adorn Your Head
						provider = { "n", 195547 },	-- Farrier Rondare
						coord = { 62.5, 42.5, OHNAHRAN_PLAINS },
						groups = {
							i(200483),	-- Nokhud Battle Helm
							i(200490),	-- Nokhud Reaver's Helm
							i(200486),	-- Ohn'ir Daylight Visor
							i(200481),	-- Ohn'ir Midnight Helm
							i(200487),	-- Shikaar Hunter's Visor
							i(200489),	-- Shikaar Scout's Visor
							i(189765),	-- Maruuk Centaur Supply Satchel - rewarded only if you already learned all items
						},
					}),
					q(72363, {	-- Good at Doings, Not Understandings
						sourceQuests = { 71060 },	-- To Adorn Your Head
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
					}),
				}, {	-- RENOWN 8 --
					q(72137, {	-- Hatchling Plans
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
					}),
					q(72764, {	-- Sharing the Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71066 },	-- A Useful Curiosity [Renown 10]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 9 --
					q(70541, {	-- Hunting Tactics: Companion
						provider = { "n", 192926 },	-- Trainer Frodrum
						coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
					}),
					q(72765, {	-- Sharing the Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71066 },	-- A Useful Curiosity [Renown 10]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 10 --
					q(71028, {	-- Hunting Tactics: Blessing of Ohn'ahra
						provider = { "n", 192926 },	-- Trainer Frodrum
						coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
					}),
					q(72766, {	-- Sharing the Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71066 },	-- A Useful Curiosity [Renown 10]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 11 --
					q(71066, {	-- A Useful Curiosity
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
					}),
					q(71067, {	-- Whistling Rocks
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						groups = {
							i(200613),	-- Aylaag Windstone Fragment
						},
					}),
				}, {	-- RENOWN 12 --
					q(71029, {	-- Hunting Tactics: Companion Training
						provider = { "n", 192926 },	-- Trainer Frodrum
						coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
					}),
					q(72767, {	-- Sharing the Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71073 },	-- Mantle of Friendship [Renown 13]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 13 --
					q(71073, {	-- Mantle of Friendship
						provider = { "n", 195547 },	-- Farrier Rondare
						coord = { 62.5, 42.5, OHNAHRAN_PLAINS },
						groups = {
							i(200499),	-- Nokhud Battle Shoulderpads
							i(200501),	-- Nokhud Reaver's Shoulderpads
							i(200497),	-- Shikaar Hunter's Shoulderpads
							i(200494),	-- Shikaar Scout's Shoulderpads
							i(200493),	-- Ohn'ir Daylight Shoulderpads
							i(200502),	-- Ohn'ir Midnight Shoulderpads
							i(189765),	-- Maruuk Centaur Supply Satchel - rewarded only if you already learned all items
						},
					}),
				}, {	-- RENOWN 14 --
					q(71074, {	-- Befriending Wings and Wind
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						groups = {
							i(194885),	-- Ohuna Perch (TOY!)
						},
					}),
					q(72131, {	-- Overstocking
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71074 },	-- Befriending Wings and Wind [Renown 14]
						DisablePartySync = true,
						groups = {
							i(189765),	-- Maruuk Centaur Supply Satchel
						},
					}),
					q(72296, {	-- A Gift of Knowledge
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = LEATHERWORKING,
						groups = {
							i(201713),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72310, {	-- A Gift of Knowledge
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = SKINNING,
						groups = {
							i(201714),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72311, {	-- A Gift of Knowledge
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = ALCHEMY,
						groups = {
							i(201706),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72312, {	-- A Gift of Knowledge
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = BLACKSMITHING,
						groups = {
							i(201708),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72313, {	-- A Gift of Knowledge
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = HERBALISM,
						groups = {
							i(201705),	-- Notebook of Crafting Knowledge
						},
					}),
				}, {	-- RENOWN 15 --
					q(71075, {	-- Understanding Their Grace
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						groups = {
							i(197587, {	-- Windborne Velocidrake: Feathered Back (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(197591, {	-- Windborne Velocidrake: Hairy Head (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(197618),	-- Windborne Velocidrake: Long Snout (MM!)
							i(197623),	-- Windborne Velocidrake: Spiked Tail (MM!)
							i(189765),	-- Maruuk Centaur Supply Satchel - rewarded only if you already learned all Skyriding Manuscripts
						},
					}),
				}, {	-- RENOWN 16 --
					q(71030, {	-- Hunting Tactics: Shikaar Mentorship
						provider = { "n", 192926 },	-- Trainer Frodrum
						coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
					}),
					q(72768, {	-- Our Great Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71079 },	-- Getting to the Point [Renown 17]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198864),	-- Large Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 17 --
					q(71079, {	-- Getting to the Point
						provider = { "n", 195529 },	-- Weaponmaster Aloom
						coord = { 62.4, 42.3, OHNAHRAN_PLAINS },
						groups = {
							i(201159),	-- Aloom's Token
						},
					}),
				}, {	-- RENOWN 18 --
					q(72770, {	-- Our Great Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71083 },	-- An Expected Unexpected Gift [Renown 19]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198864),	-- Large Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 19 --
					q(71083, {	-- An Expected Unexpected Gift
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						groups = {
							i(197011),	-- Cliffside Wylderdrake: Green Scales (MM!)
							i(197143),	-- Highland Drake: Green Scales (MM!)
							i(197389),	-- Renewed Proto-Drake: Green Scales (MM!)
							i(203352, {	-- Winding Slitherdrake: Green Scales (MM!)
								timeline = { ADDED_10_1_0 },
							}),
						},
					}),
				}, {	-- RENOWN 20 --
					q(71031, {	-- Hunting Tactics: Proof of Prowess
						provider = { "n", 192926 },	-- Trainer Frodrum
						coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
					}),
					q(72771, {	-- Our Great Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71085 },	-- Representation Matters [Renown 21]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198864),	-- Large Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 21 --
					q(71085, {	-- Representation Matters
						provider = { "n", 195547 },	-- Farrier Rondare
						coord = { 62.5, 42.5, OHNAHRAN_PLAINS },
						groups = {
							i(200546),	-- Clan Nokhud Pennant
							i(200547),	-- Clan Ohn'ir Pennant
							i(200545),	-- Clan Shikaar Pennant
							i(200543),	-- Clan Teerai Pennant
						},
					}),
				}, {	-- RENOWN 22 --
					q(71032, {	-- Hunting Tactics: Apex Hunter
						provider = { "n", 192926 },	-- Trainer Frodrum
						coord = { 62.4, 41.6, OHNAHRAN_PLAINS },
					}),
					q(72772, {	-- Our Great Bounty
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 71089 },	-- Get on the Horn [Renown 23]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198864),	-- Large Maruuk Centaur Supply Satchel
						},
					}),
				}, {	-- RENOWN 23 --
					q(71089, {	-- Get on the Horn
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						groups = {
							i(194099, {	-- Shikaar Hunting Horn
								sourceID = 180919,
								collectible = false,
							}),
						},
					}),
				}, {	-- RENOWN 24 --
					q(71090, {	-- From the Heart, For the Heart
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
					}),
					q(72297, {	-- A Gift of Secrets
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = LEATHERWORKING,
						groups = {
							i(201713),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72314, {	-- A Gift of Secrets
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = ALCHEMY,
						groups = {
							i(201706),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72315, {	-- A Gift of Secrets
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = BLACKSMITHING,
						groups = {
							i(201708),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72316, {	-- A Gift of Secrets
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = HERBALISM,
						groups = {
							i(201717),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72317, {	-- A Gift of Secrets
						provider = { "n", 196707 },	-- Quatermaster Huseng
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						requireSkill = SKINNING,
						groups = {
							i(201718),	-- Notebook of Crafting Knowledge
						},
					}),
				}, {	-- RENOWN 25 --
					q(71091, {	-- The Highest Honor
						provider = { "n", 181198 },	-- Khanam Matra Sarest
						coord = { 60.0, 37.5, OHNAHRAN_PLAINS },
						groups = {
							title(473),	-- Khansguard
							i(197921),	-- Primal Infusion
						},
					}),
					------ Paragon ------
					q(65606, {	-- Renowned with the Maruuk
						provider = { "n", 185179 },	-- Agari Dotur
						coord = { 60.4, 37.7, OHNAHRAN_PLAINS },
						isRepeatable = true,
						groups = {
							i(199474, {	-- Overflowing Maruuk Centaur Supply Satchel
								timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_0_7 },
							}),
							i(204380, {	-- Brimming Maruuk Centaur Supply Satchel
								timeline = { ADDED_10_0_7 },
							}),
						},
					}),
				},
			})),
		}),
		i(200093),	-- Centaur Hunting Trophy [BoP]
		i(200447),	-- Centaur Hunting Trophy [BoA]
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_MARUUK_CENTAUR, {
		n(QUESTS, {
			q(72778),	-- triggered with 'Call of the Plains' (questID 71229) (spellID 397059)
			q(72737),	-- triggered with 'Call of the Hunt' (questID 71231) (spellID 396944)
			q(73919),	-- triggered during 'License to Hunt' (questID 70501)
		}),
	}),
}));
