-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- These are for the outdoor section of Uldaman before the instance. (rather than listing them in Badlands...)
local OUTDOOR_ULDAMAN_CRS = {
	4846,	-- Shadowforge Digger
	4845,	-- Shadowforge Ruffian
	4844,	-- Shadowforge Surveyor
};

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	inst(239, {	-- Uldaman
		gameMapID = 70,	-- Uldaman (original dungeon)
		-- #if BEFORE MOP
		lore = "Uldaman is an ancient Titan vault buried deep within the Khaz Mountains, accessible from the Badlands. Partially excavated, it has since fallen into the hands of the Dark Iron dwarves who seek to corrupt its riches for their master, Ragnaros.",
		-- #else
		journalInstanceID = 239,	-- Uldaman
		-- #endif
		-- #if BEFORE WRATH
		zoneTextAreaID = 1337,	-- Uldaman
		-- #endif
		mapID = ULDAMAN,
		coords = {
			-- #if AFTER CATA
			{ 36.6, 29.4, ULDAMAN_OUTDOORS },	-- Uldaman [Front], Uldaman [Badlands]
			{ 60.7, 37.4, BADLANDS },	-- Uldaman [Side]
			-- #else
			{ 36.6, 29.4, ULDAMAN_OUTDOORS },	-- Uldaman [Front], Uldaman [Badlands]
			{ 64.0, 44.0, BADLANDS },	-- Uldaman [Side]
			-- #endif
		},
		maps = { ULDAMAN_OUTDOORS, ULDAMAN_LEVEL2 },
		lvl = lvlsquish(35, 35, 15),
		groups = {
			n(PROFESSIONS, {
				prof(ENCHANTING, {
					n(11073, {	-- Annora <Master Enchanter>
						description = "To get the Annora to spawn, you'll have to kill all scorpions first.",
						-- #if BEFORE 2.1.0
						groups = EXPERT_ARTISAN_ENCHANTING,
						-- #endif
					}),
				}),
			}),
			n(QUESTS, {
				q(2964, {	-- A Future Task [Alliance]
					sourceQuest = 2977,	-- Return to Ironforge
					qg = 2916,	-- Historian Karnik
					coord = { 77.2, 11.8, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 45,
					groups = {
						i(34418, {	-- Scrying Wand
							timeline = {
								ADDED_2_3_0,
								REMOVED_4_0_3,
							},
						}),
						-- #if BEFORE MOP
						i(34419, {	-- Thorium Flight Blade
							timeline = {
								ADDED_2_3_0,
								REMOVED_4_0_3,
							},
						}),
						-- #endif
					},
				}),
				q(2968, {	-- A Future Task [Horde]
					sourceQuest = 2967,	-- Return to Thunder Bluff
					qg = 3978,	-- Sage Truthseeker
					coord = { 34.4, 46.9, THUNDER_BLUFF },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 45,
					groups = {
						i(34421, {	-- Cave Crawler's Mail Treads
							timeline = {
								ADDED_2_3_0,
								REMOVED_4_0_3,
							},
						}),
						i(34422, {	-- Tempered Thorium Boots
							timeline = {
								ADDED_2_3_0,
								REMOVED_4_0_3,
							},
						}),
					},
				}),
				q(27677, {	-- Archaedas, The Ancient Stone Watcher [Alliance]
					sourceQuest = 27672,	-- The Chamber of Khaz'mul [Alliance]
					qg = 46234,	-- Lead Prospector Durdin <Explorer's League>
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Archaedas slain
							provider = { "n", 2748 },	-- Archaedas <Ancient Stone Watcher>
						}),
					},
				}),
				q(27680, {	-- Archaedas, The Ancient Stone Watcher [Horde]
					sourceQuest = 27679,	-- The Chamber of Khaz'mul [Horde]
					qg = 46236,	-- High Examiner Tae'thelan Bloodwatcher <The Reliquary>
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Archaedas slain
							provider = { "n", 2748 },	-- Archaedas <Ancient Stone Watcher>
						}),
					},
				}),
				q(2200, {	-- Back to Uldaman
					sourceQuest = 2199,	-- Lore for a Price
					qg = 6826,	-- Talvash del Kissel
					coord = { 36.4, 3.6, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 37,
					groups = {
						i(7667),	-- Talvash's Phial of Scrying
					},
				}),
				q(27676, {	-- Behind Closed Doors
					qg = 46233,	-- Olga Runesworn
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Galgann Firehammer slain
							provider = { "n", 7291 },	-- Galgann Firehammer
						}),
					},
				}),
				q(27681, {	-- Behind Closed Doors
					qg = 46235,	-- Lidia Sunglow
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Galgann Firehammer slain
							provider = { "n", 7291 },	-- Galgann Firehammer
						}),
					},
				}),
				q(2340, {	-- Deliver the Gems
					sourceQuest = 2339,	-- Find the Gems and Power Source
					qg = 6868,	-- Jarkal Mossmeld
					qi = 7887,	-- Necklace and Gem Salvage
					coord = { 2.6, 46.0, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 37,
				}),
				q(2201, {	-- Find the Gems
					sourceQuest = 2200,	-- Back to Uldaman
					qg = 6912,	-- Remains of a Paladin
					qi = 7668,	-- Bloodstained Journal
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 37,
					groups = {
						objective(1, {	-- 0/1 Shattered Necklace Ruby
							providers = {
								{ "i", 7669 },	-- Shattered Necklace Ruby
								{ "o", 113757 },	-- Shadowforge Cache
							},
							description = "WARNING: Defeat the Galgann Firehammer first as looting this chest will spawn two dwarven Ambushers.\n\nNOTE: This trigger only occurs once per instance lockout.",
						}),
						objective(2, {	-- 0/1 Shattered Necklace Sapphire
							provider = { "i", 7670 },	-- Shattered Necklace Sapphire
						}),
						objective(3, {	-- 0/1 Shattered Necklace Topaz
							providers = {
								{ "i", 7671 },	-- Shattered Necklace Topaz
								{ "o", 125477 },	-- Conspicuous Urn
							},
							description = "In the room with the Lost Dwarves next to the sealed door opposite to the dwarves on top of the stairs. You will need to kill some stealthed Troggs to get there.",
						}),
					},
				}),
				q(2339, {	-- Find the Gems and Power Source
					sourceQuest = 2338,	-- Translating the Journal
					qg = 6868,	-- Jarkal Mossmeld
					qi = 7668,	-- Bloodstained Journal
					coord = { 2.6, 46.0, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 37,
					groups = {
						objective(1, {	-- 0/1 Shattered Necklace Ruby
							providers = {
								{ "i", 7669 },	-- Shattered Necklace Ruby
								{ "o", 113757 },	-- Shadowforge Cache
							},
							description = "WARNING: Defeat the Galgann Firehammer first as looting this chest will spawn two dwarven Ambushers.\n\nNOTE: This trigger only occurs once per instance lockout.",
						}),
						objective(2, {	-- 0/1 Shattered Necklace Sapphire
							provider = { "i", 7670 },	-- Shattered Necklace Sapphire
						}),
						objective(3, {	-- 0/1 Shattered Necklace Topaz
							providers = {
								{ "i", 7671 },	-- Shattered Necklace Topaz
								{ "o", 125477 },	-- Conspicuous Urn
							},
							description = "In the room with the Lost Dwarves next to the sealed door opposite to the dwarves on top of the stairs. You will need to kill some stealthed Troggs to get there.",
						}),
						objective(4, {	-- 0/1 Shattered Necklace Power Source
							provider = { "i", 7672 },	-- Shattered Necklace Power Source
						}),
					},
				}),
				q(27673, {	-- It's What's Inside That Counts
					qg = 46247,	-- Kand Sandseeker
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Obsidian Power Core
							provider = { "i", 62053 },	-- Obsidian Power Core
						}),
						objective(2, {	-- 0/1 Titan Power Core
							provider = { "i", 62055 },	-- Titan Power Core
						}),
					},
				}),
				q(2199, {	-- Lore for a Price
					sourceQuest = 2198,	-- The Shattered Necklace
					qg = 6826,	-- Talvash del Kissel
					coord = { 36.4, 3.6, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 37,
					groups = {
						objective(1, {	-- 0/5 Silver Bar
							cost = {{ "i", 2842, 5 }},	-- 5x Silver Bar (x5)
						}),
					},
				}),
				q(2283, {	-- Necklace Recovery
					qg = 6986,	-- Dran Droffers <Droffers and Son Salvage>
					coord = { 59.4, 36.8, ORGRIMMAR },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 37,
					groups = {
						objective(1, {	-- 0/1 Shattered Necklace
							provider = { "i", 7666 },	-- Shattered Necklace
							crs = {
								4844,	-- Shadowforge Surveyor
								4845,	-- Shadowforge Ruffian
								4846,	-- Shadowforge Digger
								4851,	-- Stonevault Rockchewer
								4852,	-- Stonevault Oracle
								4856,	-- Stonevault Cave Hunter
							},
						}),
					},
				}),
				q(2284, {	-- Necklace Recovery, Take 2
					sourceQuest = 2283,	-- Necklace Recovery
					qg = 6986,	-- Dran Droffers <Droffers and Son Salvage>
					coord = { 59.4, 36.8, ORGRIMMAR },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 37,
				}),
				q(2341, {	-- Necklace Recovery, Take 3
					sourceQuest = 2340,	-- Deliver the Gems
					qg = 6986,	-- Dran Droffers <Droffers and Son Salvage>
					coord = { 59.4, 36.8, ORGRIMMAR },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 37,
					groups = {
						i(7888),	-- Jarkal's Enhancing Necklace
					},
				}),
				q(2963, {	-- Portents of Uldum [Alliance]
					sourceQuest = 2439,	-- The Platinum Discs (3/3) [Alliance]
					qg = 5387,	-- High Explorer Magellas
					coord = { 69.8, 18.4, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 45,
				}),
				q(2965, {	-- Portents of Uldum [Horde]
					sourceQuest = 2440,	-- The Platinum Discs (3/3) [Horde]
					qg = 3978,	-- Sage Truthseeker
					coord = { 34.6, 47.2, THUNDER_BLUFF },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 45,
				}),
				q(1956, {	-- Power in Uldaman
					sourceQuest = 1955,	-- The Exorcism
					qg = 6546,	-- Tabetha
					coord = { 46.0, 57.0, DUSTWALLOW_MARSH },
					timeline = { REMOVED_4_0_3 },
					classes = { MAGE },
					lvl = 35,
					groups = {
						objective(1, {	-- 0/1 Obsidian Power Source
							provider = { "i", 8053 },	-- Obsidian Power Source
						}),
					},
				}),
				q(2418, {	-- Power Stones
					qg = 2817,	-- Rigglefuzz
					coord = { 42.39, 52.93, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					lvl = 30,
					groups = {
						objective(1, {	-- 0/8 Dentrium Power Stone
							provider = { "i", 8009 },	-- Dentrium Power Stone
							crs = {
								4844,	-- Shadowforge Surveyor
								4845,	-- Shadowforge Ruffian
								4846,	-- Shadowforge Digger
								4847,	-- Shadowforge Relic Hunter
								4848,	-- Shadowforge Darkcaster
								4849,	-- Shadowforge Archaeologist
								7030,	-- Shadowforge Geologist
								7290,	-- Shadowforge Sharpshooter
								7091,	-- Shadowforge Ambusher
							},
						}),
						objective(2, {	-- 0/8 An'Alleum Power Stone
							provider = { "i", 8052 },	-- An'Alleum Power Stone
							crs = {
								4844,	-- Shadowforge Surveyor
								4845,	-- Shadowforge Ruffian
								4846,	-- Shadowforge Digger
								4847,	-- Shadowforge Relic Hunter
								4848,	-- Shadowforge Darkcaster
								4849,	-- Shadowforge Archaeologist
								7030,	-- Shadowforge Geologist
								7290,	-- Shadowforge Sharpshooter
								7091,	-- Shadowforge Ambusher
							},
						}),
						i(9522),	-- Energized Stone Circle
						i(10358),	-- Duracin Bracers
						i(10359),	-- Everlast Boots
					},
				}),
				q(1360, {	-- Reclaimed Treasures [A]
					qg = 6294,	-- Krom Stoutarm
					coord = { 74.2, 9.4, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					maps = { LOCH_MODAN },
					races = ALLIANCE_ONLY,
					lvl = 33,
					groups = {
						objective(1, {	-- 0/1 Krom Stoutarm's Treasure
							providers = {
								{ "i",   8027 },	-- Krom Stoutarm's Treasure
								{ "o", 124389 },	-- Krom Stoutarm's Chest
							},
							coord = { 35.2, 97.4, LOCH_MODAN },
						}),
					},
				}),
				q(2342, {	-- Reclaimed Treasures [H]
					qg = 5651,	-- Patrick Garrett
					coord = { 62.3, 48.6, UNDERCITY },
					timeline = { REMOVED_4_0_3 },
					maps = { LOCH_MODAN },
					races = HORDE_ONLY,
					lvl = 33,
					groups = {
						objective(1, {	-- 0/1 Garrett Family Treasure
							providers = {
								{ "i",   8026 },	-- Garrett Family Treasure
								{ "o", 124388 },	-- Garrett Family Chest
							},
							coord = { 33.9, 93.0, LOCH_MODAN },
						}),
					},
				}),
				q(3375, {	-- Replacement Phial
					sourceQuest = 2199,	-- Lore for a Price
					qg = 6826,	-- Talvash del Kissel
					coord = { 36.4, 3.6, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					repeatable = true,
					lvl = 37,
					groups = {
						objective(1, {	-- 0/1 Mana Potion
							cost = {{ "i", 3827, 1 }},	-- Mana Potion
						}),
						objective(2, {	-- 0/1 Coal
							cost = {{ "i", 3857, 1 }},	-- Coal
						}),
						objective(3, {	-- 0/1 Sweet Nectar
							cost = {{ "i", 1708, 1 }},	-- Sweet Nectar
						}),
						i(7667),	-- Talvash's Phial of Scrying
					},
				}),
				q(2204, {	-- Restoring the Necklace (1/2)
					sourceQuest = 2201,	-- Find the Gems
					provider = { "i", 7667 },	-- Talvash's Phial of Scrying
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 37,
					groups = {
						objective(1, {	-- 0/1 Shattered Necklace Power Source
							provider = { "i", 7672 },	-- Shattered Necklace Power Source
						}),
					},
				}),
				q(2361, {	-- Restoring the Necklace (2/2)
					sourceQuest = 2204,	-- Restoring the Necklace (1/2)
					qg = 6826,	-- Talvash del Kissel
					coord = { 36.4, 3.6, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 37,
					groups = {
						i(7673),	-- Talvash's Enhancing Necklace
					},
				}),
				q(2977, {	-- Return to Ironforge
					sourceQuest = 2954,	-- The Stone Watcher
					provider = { "o", 142343 },	-- Uldum Pedestal
					qi = 6064,	-- Miniature Platinum Discs (PQI!)
					coord = { 37.7, 81.5, TANARIS },
					timeline = { REMOVED_4_0_3 },
					maps = { IRONFORGE },
					races = ALLIANCE_ONLY,
					lvl = 45,
				}),
				q(2967, {	-- Return to Thunder Bluff
					sourceQuest = 2954,	-- The Stone Watcher
					provider = { "o", 142343 },	-- Uldum Pedestal
					qi = 6064,	-- Miniature Platinum Discs (PQI!)
					coord = { 37.7, 81.5, TANARIS },
					timeline = { REMOVED_4_0_3 },
					maps = { THUNDER_BLUFF },
					races = HORDE_ONLY,
					lvl = 45,
				}),
				q(2946, {	-- Seeing What Happens [Alliance]
					sourceQuest = 2963,	-- Portents of Uldum [Alliance]
					qg = 2916,	-- Historian Karnik
					qi = 6064,	-- Miniature Platinum Discs
					coord = { 77.2, 11.8, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 45,
				}),
				q(2966, {	-- Seeing What Happens [Horde]
					sourceQuest = 2965,	-- Portents of Uldum [Horde]
					qg = 5770,	-- Nara Wildmane
					qi = 6064,	-- Miniature Platinum Discs
					coord = { 75.6, 31.2, THUNDER_BLUFF },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 45,
				}),
				q(709, {	-- Solution to Doom
					qg = 2785,	-- Theldurin the Lost
					coord = { 51.4, 76.9, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					lvl = 30,
					groups = {
						objective(1, {	-- 0/1 Tablet of Ryun'eh
							providers = {
								{ "i", 4631 },	-- Tablet of Ryun'eh
								{ "o", 126260 },	-- Ancient Chest
							},
							coord = { 39.3, 18.8, BADLANDS },
						}),
						i(4746),	-- Doomsayer's Robe
					},
				}),
				q(27672, {	-- The Chamber of Khaz'mul [Alliance]
					qg = 46234,	-- Lead Prospector Durdin <Explorer's League>
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Ironaya slain
							provider = { "n", 7228 },	-- Ironaya
						}),
					},
				}),
				q(27679, {	-- The Chamber of Khaz'mul [Horde]
					qg = 46236,	-- High Examiner Tae'thelan Bloodwatcher <The Reliquary>
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Ironaya slain
							provider = { "n", 7228 },	-- Ironaya
						}),
					},
				}),
				q(2240, {	-- The Hidden Chamber
					sourceQuest = 2398,	-- The Lost Dwarves
					qg = 6906,	-- Baelog
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 35,
					groups = {
						i(9626),	-- Dwarven Charge
						i(9627),	-- Explorers' League Lodestar
					},
				}),
				q(2398, {	-- The Lost Dwarves
					qg = 1356,	-- Prospector Stormpike
					coord = { 74.6, 11.7, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
					lvl = 35,
				}),
				q(1139, {	-- The Lost Tablets of Will
					sourceQuest = 762,	-- An Ambassador of Evil
					qg = 2918,	-- Advisor Belgrum
					coord = { 77.3, 9.7, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 35,
					groups = {
						objective(1, {	-- 0/1 Tablet of Will
							providers = {
								{ "i", 5824 },	-- Tablet of Will
								{ "o", 142088 },	-- Tablet of Will
							},
							description = "Located in the same room as Galgann Firehammer.",
						}),
						i(6723),	-- Medal of Courage
					},
				}),
				q(2278, {	-- The Platinum Discs (1/3)
					description = "Right click on The Discs of Norgannon after defeating Archaedas to start this quest.",
					provider = { "o", 131474 },	-- The Discs of Norgannon
					lvl = lvlsquish(40, 40, 15),
				}),
				q(2279, {	-- The Platinum Discs (2/3) [Alliance]
					provider = { "i", 6064 },	-- Miniature Platinum Discs
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(40, 40, 15),
				}),
				-- #if BEFORE CATA
				-- apparently there used to be A/H versions of these quests, then changed to one shared version in Cata?
				q(2280, {	-- The Platinum Discs (2/3) [Horde]
					provider = { "i", 6064 },	-- Miniature Platinum Discs
					races = HORDE_ONLY,
					lvl = lvlsquish(40, 40, 15),
				}),
				-- #else
				q(2280, {	-- The Platinum Discs (2/3) [Both]
					provider = { "i", 6064 },	-- Miniature Platinum Discs
					lvl = lvlsquish(40, 40, 15),
					groups = {
						i(65921, {	-- Durdin's Hammer
							timeline = { ADDED_4_0_3 },
						}),
						i(65947, {	-- Platinum Sword
							timeline = { ADDED_4_0_3 },
						}),
						i(65971, {	-- Band of Uldaman
							timeline = { ADDED_4_0_3 },
						}),
					},
				}),
				-- #endif
				q(2439, {	-- The Platinum Discs (3/3) [Alliance]
					sourceQuest = 2279,	-- The Platinum Discs (2/3) [Alliance]
					qg = 5387,	-- High Explorer Magellas <Explorers' League>
					coord = { 69.9, 18.6, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 40,
					qi = 8070,	-- Reward Voucher (PQI!)
					groups = {
						i(9587),	-- Thawpelt Sack
					},
				}),
				q(2440, {	-- The Platinum Discs (3/3) [Horde]
					sourceQuest = 2280,	-- The Platinum Discs (2/3) [Horde]
					qg = 3978,	-- Sage Truthseeker
					coord = { 34.6, 47.2, THUNDER_BLUFF },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 40,
					qi = 8070,	-- Reward Voucher (PQI!)
					groups = {
						i(9587),	-- Thawpelt Sack
					},
				}),
				q(2198, {	-- The Shattered Necklace
					qs = 7666,	-- Shattered Necklace (QS!)
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 37,
				}),
				q(2954, {	-- The Stone Watcher
					sourceQuests = {
						2946,	-- Seeing What Happens [Ironforge]
						2966,	-- Seeing What Happens [Thunder Bluff]
					},
					provider = { "o", 142343 },	-- Uldum Pedestal
					coord = { 37.7, 81.5, TANARIS },
					timeline = { REMOVED_4_0_3 },
					lvl = 45,
				}),
				q(2318, {	-- Translating the Journal (1/2)
					sourceQuest = 2284,	-- Necklace Recovery, Take 2
					qg = 6912,	-- Remains of a Paladin
					qi = 7886,	-- Untranslated Journal
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 37,
				}),
				q(2338, {	-- Translating the Journal (2/2)
					sourceQuest = 2318,	-- Translating the Journal
					qg = 6868,	-- Jarkal Mossmeld
					qi = 7886,	-- Untranslated Journal
					coord = { 2.6, 46.0, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 37,
				}),
				q(17, {	-- Uldaman Reagent Run [A]
					sourceQuest = 2500,	-- Badlands Reagent Run
					qg = 1470,	-- Ghak Healtouch
					coord = { 37.07, 49.38, LOCH_MODAN },
					timeline = { REMOVED_4_0_3 },
					maps = { BADLANDS },
					races = ALLIANCE_ONLY,
					lvl = 38,
					groups = {
						objective(1, {	-- 0/12 Magenta Fungus Cap
							providers = {
								{ "i",   8047 },	-- Magenta Fungus Cap
								{ "o", 126049 },	-- Magenta Cap Clusters
							},
						}),
					},
				}),
				q(2202, {	-- Uldaman Reagent Run [H]
					sourceQuest = 2258,	-- Badlands Reagent Run
					qg = 6868,	-- Jarkal Mossmeld
					coord = { 2.6, 46.0, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 40,
					groups = {
						objective(1, {	-- 0/12 Magenta Fungus Cap
							providers = {
								{ "i",   8047 },	-- Magenta Fungus Cap
								{ "o", 126049 },	-- Magenta Cap Clusters
							},
						}),
					},
				}),
				q(27682, {	-- We Require More Minerals
					qg = 46241,	-- Aoren Sunglow
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					lvl = lvlsquish(35, 35, 15),
					groups = {
						objective(1, {	-- 0/1 Obsidian Power Core
							provider = { "i", 62053 },	-- Obsidian Power Core
						}),
						objective(2, {	-- 0/1 Titan Power Core
							provider = { "i", 62055 },	-- Titan Power Core
						}),
					},
				}),
			}),
			n(ZONE_DROPS, {
				i(7666),	-- Shattered Necklace
				i(9420),	-- Adventurer's Pith Helmet
				i(9392),	-- Annealed Blade
				i(9393, {	-- Beacon of Hope
					crs = OUTDOOR_ULDAMAN_CRS,
				}),
				i(9465),	-- Digmaster 5000
				i(9381),	-- Earthen Rod
				i(9397),	-- Energy Cloak
				i(9386, {	-- Excavator's Brand
					crs = OUTDOOR_ULDAMAN_CRS,
				}),
				i(9424),	-- Ginn-Su Sword
				i(9396),	-- Legguards of the Vault
				i(9429),	-- Miner's Hat of the Deep
				i(9426),	-- Monolithic Bow
				i(9383),	-- Obsidian Cleaver
				i(9431),	-- Papal Fez
				i(9425),	-- Pendulum of Doom
				i(9422),	-- Shadowforge Bushmaster
				i(9432),	-- Skullplate Bracers
				i(9430),	-- Spaulders of a Lost Age
				i(9406, {	-- Spirewind Fetter
					crs = OUTDOOR_ULDAMAN_CRS,
				}),
				i(9427),	-- Stonevault Bonebreaker
				i(9384, {	-- Stonevault Shiv
					crs = OUTDOOR_ULDAMAN_CRS,
				}),
				i(9423),	-- The Jackhammer
				i(9391, {	-- The Shoveler
					crs = OUTDOOR_ULDAMAN_CRS,
				}),
				i(9428, {	-- Unearthed Bands
					crs = OUTDOOR_ULDAMAN_CRS,
				}),
			}),
			n(RARES, {
				n(7057, {	-- Digmaster Shovelphlange
					description =
						-- #if AFTER 10.1.7
						"This guy spawns outside of the instance, inside the halls or cave ends surrounding Dig One. All locations can be reached with '/tar Digmaster Shovelphlange' from the cave leading in to the North Common Hall.",
						-- #else
						"This guy spawns outside of the instance in the cave leading to the instance.",
						-- #endif
					-- #if AFTER 10.1.7
					coords = {
						{ 62.0, 51.5, ULDAMAN_OUTDOORS },	-- Spur cave
						{ 51.8, 68.5, ULDAMAN_OUTDOORS },	-- The Sealed Hall
						{ 34.0, 84.5, ULDAMAN_OUTDOORS },	-- North Common Hall
						{ 32.4, 62.4, ULDAMAN_OUTDOORS },	-- South Common Hall
					},
					maps = { BADLANDS },
					-- #endif
					timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					groups = {
						i(9378),	-- Shovelphlange's Mining Axe
						i(9375),	-- Expert Goldminer's Helmet
						i(9382),	-- Tromping Miner's Boots
					},
				}),
			}),
			n(TREASURES, {
				o(141979, {	-- Ancient Treasure
					description = "Found in the Hall of the Crafters after you defeat Archaedas. Contains 2-3 items.",
					modelScale = 3,
					sym = {{"select","itemID",	-- Since this is basically a source for any classic world drops, we will only list drops where the Ancient Treasure appears to be the best chance
						8029,	-- Plans: Wicked Mithril Blade
					}},
				}),
				o(123329, {	-- Baelog's Chest
					i(7740, {	-- Gni'kiv Medallion
						description = "Use this item along with the Shaft of Tsol to create the Staff of Prehistoria required to open the door to Ironaya.\n\nYou should ask whoever loots the Shaft of Tsol from Revelosh to trade it to you.",
						timeline = { REMOVED_4_1_0 },
					}),
				}),
				i(7733, {	-- Staff of Prehistoria
					description = "Use this on the Keystone in the digsite that has the miniature city to open the door to Ironaya.\n\nThis is a reference to the Raiders of the Lost Ark.",
					timeline = { REMOVED_4_1_0 },
					cost = {
						{ "i", 7740, 1 },	-- Gni'kiv Medallion
						{ "i", 7741, 1 },	-- The Shaft of Tsol
					},
				}),
				o(131474, {	-- The Discs of Norgannon
					description = "Talk to the Lore Keeper until he has finished talking and then pick up the quest from The Discs of Norgannon again.",
					modelScale = 3,
					groups = {
						i(6064),	-- Miniature Platinum Discs
					},
				}),
			}),
			-- #if AFTER 6.0.2
			e(468, {	-- The Lost Dwarves (Baelog)
				dungeonEncounterID = 548,	-- The Lost Dwarves
				-- #if AFTER MOP
				journalEncounterID = 468,	-- The Lost Dwarves
				-- #endif
				crs = {
					6906,	-- Baelog
					6908,	-- Olaf
					6907,	-- Eric "The Swift"
				},
				races = HORDE_ONLY,
				groups = {
					i(9400),	-- Baelog's Shortbow
					i(9403),	-- Battered Viking Shield
					i(151396, {	-- Erik's High-Performance Armbands
						timeline = { ADDED_7_3_0 },
					}),
					i(9394),	-- Horned Viking Helmet
					i(9401),	-- Nordic Longshank
					i(9404),	-- Olaf's All Purpose Shield
					i(132734, {	-- Viking Chain Boots
						timeline = { ADDED_7_0_3},
					}),
					i(9398),	-- Worn Running Boots
				},
			}),
			-- #else
			n(6906, {	-- Baelog
				dungeonEncounterID = 548,	-- The Lost Dwarves
				-- #if AFTER MOP
				journalEncounterID = 468,	-- The Lost Dwarves
				-- #endif
				description = "This dwarf is named after the French Archiologist, René Belloq, from the Raiders of the Lost Ark.",
				races = HORDE_ONLY,
				groups = {
					i(9399),	-- Precision Arrow
					i(9401),	-- Nordic Longshank
					i(9400),	-- Baelog's Shortbow
				},
			}),
			n(6907, {	-- Eric "The Swift"
				dungeonEncounterID = 548,	-- The Lost Dwarves
				-- #if AFTER MOP
				journalEncounterID = 468,	-- The Lost Dwarves
				-- #endif
				races = HORDE_ONLY,
				groups = {
					i(9394),	-- Horned Viking Helmet
					i(151396, {	-- Erik's High-Performance Armbands
						timeline = { ADDED_7_3_0 },
					}),
					i(132734, {	-- Viking Chain Boots
						timeline = { ADDED_7_0_3},
					}),
					i(9398),	-- Worn Running Boots
					i(2459),	-- Swiftness Potion
				},
			}),
			n(6908, {	-- Olaf
				dungeonEncounterID = 548,	-- The Lost Dwarves
				-- #if AFTER MOP
				journalEncounterID = 468,	-- The Lost Dwarves
				-- #endif
				races = HORDE_ONLY,
				groups = {
					i(9404),	-- Olaf's All Purpose Shield
					i(9403),	-- Battered Viking Shield
					i(1177),	-- Oil of Olaf
				},
			}),
			-- #endif
			n(6912, {	-- Remains of a Paladin
				-- #if AFTER 4.0.3
				description = "This dead Paladin was central in now removed dungeon quests, and remains abandoned on the ground without any purpose.",
				-- #endif
				groups = {
					i(7886),	-- Untranslated Journal
				},
			}),
			e(467, {	-- Revelosh
				dungeonEncounterID = 547,	-- Revelosh
				-- #if AFTER MOP
				journalEncounterID = 467,	-- Revelosh
				-- #endif
				creatureID = 6910,
				groups = {
					i(7741, {	-- The Shaft of Tsol
						description = "Use this item along with the Gni'kiv Medallion to create the Staff of Prehistoria required to open the door to Ironaya.\n\nYou should trade this to the person that looted the Gni'kiv Medallion.",
						timeline = { REMOVED_4_1_0 },
					}),
					i(132736, {	-- Revelosh's Pauldrons
						timeline = { ADDED_7_0_3 },
					}),
					i(9389),	-- Revelosh's Spaulders
					i(9388),	-- Revelosh's Armguards
					i(9390),	-- Revelosh's Gloves
					i(151395, {	-- Revelosh's Girdle
						timeline = { ADDED_7_3_0 },
					}),
					i(9387),	-- Revelosh's Boots
				},
			}),
			-- #if BEFORE 4.1.0
			o(124371, {	-- Keystone
				coord = { 50.7, 73.9, ULDAMAN },
				cost = { { "i", 7733, 1 } },	-- Staff of Prehistoria
				groups = {
					-- #if OBJECTIVES
					objective(1, {	-- Explore the Hidden Chamger
						questID = 2240,	-- The Hidden Chamber
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
					}),
					-- #endif
			-- #endif
					e(469, {	-- Ironaya
						dungeonEncounterID = 549,	-- Ironaya
						-- #if AFTER MOP
						journalEncounterID = 469,	-- Ironaya
						-- #endif
						-- #if AFTER 4.1.0
						provider = { "o", 124371 },	-- Keystone
						-- #endif
						creatureID = 7228,
						groups = {
							i(9408),	-- Ironshod Bludgeon
							i(151398, {	-- Hood of the Idle Architect
								timeline = { ADDED_7_3_0 },
							}),
							i(151420, {	-- Vault-Watcher's Breastplate
								timeline = { ADDED_7_3_0 },
							}),
							i(9409),	-- Ironaya's Bracers
							i(9407),	-- Stoneweaver Leggings
						},
					}),
			-- #if BEFORE 4.1.0
				},
			}),
			-- #endif
			e(748, {	-- Obsidian Sentinel
				-- #if CLASSIC
				dungeonEncounterID = 1887,	-- Obsidian Sentinel
				-- #elseif RETAIL
				dungeonEncounterID = 1887,	-- Obsidian Sentinel
				-- #endif
				-- #if AFTER MOP
				journalEncounterID = 748,	-- Obsidian Sentinel
				-- #endif
				creatureID = 7023,
				groups = {
					i(62053, {	-- Obsidian Power Core
						timeline = { ADDED_4_0_3 },
					}),
					i(8053),	-- Obsidian Power Source
					i(151399, {	-- Splintered Obsidian Shard
						timeline = { ADDED_7_3_0 },
					}),
				},
			}),
			e(470, {	-- Ancient Stone Keeper
				dungeonEncounterID = 551,	-- Ancient Stone Keeper
				-- #if AFTER MOP
				journalEncounterID = 470,	-- Ancient Stone Keeper
				-- #endif
				creatureID = 7206,
				groups = {
					i(62055, {	-- Titan Power Core
						timeline = { ADDED_4_0_3 },
					}),
					i(9411),	-- Rockshard Pauldrons
					i(132733, {	-- Stone Keeper's Mantle
						timeline = { ADDED_7_0_3},
					}),
					i(9410),	-- Cragfists
					i(151401, {	-- Titanic Stone Legguards
						timeline = { ADDED_7_3_0 },
					}),
					i(151400, {	-- Sand-Scoured Treads
						timeline = { ADDED_7_3_0 },
					}),
				},
			}),
			e(471, {	-- Galgann Firehammer
				dungeonEncounterID = 552,	-- Galgann Firehammer
				-- #if AFTER MOP
				journalEncounterID = 471,	-- Galgann Firehammer
				-- #endif
				creatureID = 7291,
				groups = {
					i(9419),	-- Galgann's Firehammer
					i(9412),	-- Galgann's Fireblaster
					i(11310),	-- Flameseer Mantle
					i(11311),	-- Emberscale Cape
				},
			}),
			e(472, {	-- Grimlok
				dungeonEncounterID = 553,	-- Grimlok
				-- #if AFTER MOP
				journalEncounterID = 472,	-- Grimlok
				-- #endif
				creatureID = 4854,
				groups = {
					i(7670),	-- Shattered Necklace Sapphire
					i(9416),	-- Grimlok's Charge
					i(9415),	-- Grimlok's Tribal Vestments
					i(151402, {	-- Grimlok's Jagged Wristguards
						timeline = { ADDED_7_3_0 },
					}),
					i(132735, {	-- Grimlok's Chain Chaps
						timeline = { ADDED_7_0_3},
					}),
					i(9414),	-- Oilskin Leggings
				},
			}),
			e(473, {	-- Archaedas
				dungeonEncounterID = 554,	-- Archaedas
				-- #if AFTER MOP
				journalEncounterID = 473,	-- Archaedas
				-- #endif
				creatureID = 2748,
				groups = {
					ach(638),	-- Uldaman
					ach(5047, {	-- Uldaman Guild Run
						timeline = { ADDED_4_0_3 },
					}),
					i(7672),	-- Shattered Necklace Power Source
					i(9418),	-- Stoneslayer
					i(9413),	-- The Rockpounder
					i(11118),	-- Archaedic Stone
				},
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	inst(239, {
		-- journalInstanceID = 239, gameMapID = 70,	-- Uldaman (inherited from the main declaration)
		q(35605),	-- Uldaman Reward Quest - Normal completion
		q(35610),	-- Uldaman Bonus Reward
	}),
}));
