-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local BUYING_THE_RENOWNED_CLOAKS_WILL_REMOVE_THIS_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Buying the Renowned cloaks will remove this quest from being available!",
	constant = "BUYING_THE_RENOWNED_CLOAKS_WILL_REMOVE_THIS_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Buying the Renowned cloaks will remove this quest from being available!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "购买名望披风后，此任务将不再可用！",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_WILL_BECOME_AVAILABLE_ON_THE_NEXT_DESCRIPTION = createLocalizationString({
	readable = "This quest will become available on the next weekly reset after completing It Belongs i...",
	constant = "THIS_QUEST_WILL_BECOME_AVAILABLE_ON_THE_NEXT_DESCRIPTION",
	export = true,
	text = {
		en = "This quest will become available on the next weekly reset after completing |cffffff00It Belongs in a Museum... Eventually|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成|cffffff00它（早晚）属于博物馆|r后的下一次每周重置时，此任务将会开放。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_DRAGONSCALE_EXPEDITION, {
		n(RENOWN, {
			n(QUESTS, bubbleDownRep(FACTION_DRAGONSCALE_EXPEDITION, {
				{		-- RENOWN 1 --
					q(72397, {	-- Orientation: Dragonscale Basecamp
						provider = { "n", 186869 },	-- Naleidea Rivergleam
						coord = { 47.9, 82.4, THE_WAKING_SHORES },
					}),
					q(71007, {	-- Wanted: Disoriented Wishtail
						provider = { "o", 381669 },	-- Archivists' Request
						coord = { 47.0, 83.5, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Disoriented Wishtail
								provider = { "i", 200124 },	-- Disoriented Wishtail
								coord = { 23.4, 32.8, THE_AZURE_SPAN },
								cr = 186962,	-- Cascade
							}),
						},
					}),
					q(71001, {	-- Wanted: Earthbound Primordial Core
						provider = { "o", 381661 },	-- Archivists' Request
						coord = { 46.7, 82.9, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Earthbound Primordial Core
								providers = {
									{ "i", 200200 },	-- Earthbound Primordial Core
									{ "o", 381660 },	-- Earthbound Primordial Core
								},
							}),
						},
					}),
					q(70975, {	-- Wanted: Everblazing Fireheart
						provider = { "o", 381584 },	-- Archivists' Request
						coord = { 47.8, 83.2, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Everblazing Fireheart
								provider = { "i", 200119 },	-- Everblazing Fireheart
								coord = { 54.6, 21.4, THE_WAKING_SHORES },
								cr = 195915,	-- Firava the Rekindler
							}),
						},
					}),
					q(71005, {	-- Wanted: Fangfall
						provider = { "o", 381668 },	-- Archivists' Request
						coord = { 49.0, 82.7, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							i(200140),	-- Fragments of Fangfall (QI!)
						},
					}),
					q(70995, {	-- Wanted: Fenistrasza's Skull
						provider = { "o", 381664 },	-- Archivists' Request
						coord = { 47.6, 83.0, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Fenistrasza's Skull
								cost = {{ "i", 200143, 1 }},	-- Fenistrasza's Skull
							}),
						},
					}),
					q(70992, {	-- Wanted: Lost Tuskarr Kite
						provider = { "o", 381650 },	-- Archivists' Request
						coord = { 48.0, 82.2, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Lost Tuskarr Kite
								provider = { "i", 200162 },	-- Lost Tuskarr Kite
							}),
						},
					}),
					q(71004, {	-- Wanted: Ohuna Mass-Binding Totem
						provider = { "o", 381667 },	-- Archivists' Request
						coord = { 47.1, 82.8, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Ohuna Mass-Binding Totem
								provider = { "i", 200134 },	-- Ohuna Mass-Binding Totem
								coord = { 59.8, 66.8, OHNAHRAN_PLAINS },
								cr = 193669,	-- Prozela Galeshot <Stormcaller Headmaster>
							}),
						},
					}),
					q(71008, {	-- Wanted: Stoneheart's Stone Heart
						provider = { "o", 381670 },	-- Archivists' Request
						coord = { 47.8, 82.2, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Stoneheart's Stone Heart
								provider = { "i", 200125 },	-- Stoneheart's Stone Heart
								coord = { 60.6, 49.6, THE_AZURE_SPAN },
								cr = 187387,	-- Stoneheart
							}),
						},
					}),
					q(71010, {	-- Wanted: Temporal Spyglass
						provider = { "o", 381671 },	-- Archivists' Request
						coord = { 48.0, 83.7, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Temporal Spyglass
								provider = { "i", 200122 },	-- Temporal Spyglass
								coord = { 36.8, 85.6, THALDRASZUS },
								cr = 193668,	-- Lookout Mordren
							}),
						},
					}),
					q(71011, {	-- Wanted: Torrential Lily
						provider = { "o", 381672 },	-- Archivists' Request
						coord = { 48.0, 82.1, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Torrential Lily
								provider = { "i", 200123 },	-- Torrential Lily
								coord = { 54.6, 62.6, THALDRASZUS },
								cr = 189243,	-- Alora Mistbreeze
							}),
						},
					}),
					q(70965, {	-- Wanted: Watcher's Golden Girdle
						provider = { "o", 381579 },	-- Archivists' Request
						coord = { 47.5, 83.6, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Watcher's Golden Girdle
								provider = { "i", 200117 },	-- Watcher's Golden Girdle
								coord = { 67.6, 55.6, THE_WAKING_SHORES },
								cr = 187745,	-- Disoriented Watcher
							}),
						},
					}),
					q(70997, {	-- Wanted: Ruby Lifeband
						provider = { "o", 381662 },	-- Archivists' Request
						coord = { 47.9, 82.5, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Ruby Lifeband
								providers = {
									{ "i", 200179 },	-- Ruby Lifeband
									{ "o", 381652 },	-- Ruby Lifeband
								},
							}),
						},
					}),
				}, {	-- RENOWN 2 --
					q(70822, {	-- Lost Expedition Scouts
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.4, THE_WAKING_SHORES },
					}),
					q(72023, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
					------ BoP Dragon Isles Artifact ------
					q(71034, {	-- Dragon Isles Artifacts
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Dragon Isles Artifact
								cost = {{ "i", 192055, 1 }},	-- Dragon Isles Artifact
							}),
						},
					}),
					q(71035, {	-- Multiple Dragon Isles Artifacts
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Dragon Isles Artifact
								cost = {{ "i", 192055, 5 }},	-- 5x Dragon Isles Artifact
							}),
						},
					}),
					q(72876, {	-- Multiple Dragon Isles Artifacts
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Dragon Isles Artifact
								cost = {{ "i", 192055, 20 }},	-- 20x Dragon Isles Artifact
							}),
						},
					}),
					------ BoA Dragon Isles Artifact ------
					q(71036, {	-- Dragon Isles Artifacts
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Dragon Isles Artifact
								cost = {{ "i", 200443, 1 }},	-- Dragon Isles Artifact
							}),
						},
					}),
					q(71037, {	-- Multiple Dragon Isles Artifacts
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Dragon Isles Artifact
								cost = {{ "i", 200443, 5 }},	-- 5x Dragon Isles Artifact
							}),
						},
					}),
					q(72877, {	-- Multiple Dragon Isles Artifacts
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						maxReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Dragon Isles Artifact
								cost = {{ "i", 200443, 20 }},	-- 20x Dragon Isles Artifact
							}),
						},
					}),
				}, {	-- RENOWN 3 --
					q(70335, {	-- Simple Excavation Tools
						provider = { "n", 188265 },	-- Rae'ana
						coord = { 47.9, 82.1, THE_WAKING_SHORES },
						lockCriteria = {3,
							"sourceID", 181697,	-- Excavator's Mallet
							"sourceID", 181773,	-- Excavator's Punch
							"sourceID", 182255,	-- Excavator's Trowel
						},
						groups = {
							i(198387),	-- Excavator's Mallet
							i(198717),	-- Excavator's Punch
							i(199746),	-- Excavator's Trowel
						},
					}),
					q(72024, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 4 --
					q(70812, {	-- Expedition Cloaks
						description = BUYING_THE_RENOWNED_CLOAKS_WILL_REMOVE_THIS_QUEST_DESCRIPTION,
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.4, THE_WAKING_SHORES },
						lockCriteria = { 4,	-- locked once all four cloak appearances are learned (bought from the vendor)
							"sourceID", 182306,	-- Renowned Expeditioner's Cape
							"sourceID", 182307,	-- Renowned Expeditioner's Cloak
							"sourceID", 182308,	-- Renowned Expeditioner's Drape
							"sourceID", 182309,	-- Renowned Expeditioner's Shawl
						},
						groups = {
							i(199873),	-- Renowned Expeditioner's Cape
							i(199874),	-- Renowned Expeditioner's Cloak
							i(199876),	-- Renowned Expeditioner's Shawl
							i(199875),	-- Renowned Expeditioner's Drape
						},
					}),
					q(72025, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 5 --
					q(70813, {	-- Digging Up Treasure
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.4, THE_WAKING_SHORES },
						groups = {
							i(191294),	-- Small Expedition Shovel
						},
					}),
					q(70835, {	-- Sturdy Expedition Shovel
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = BLACKSMITHING,
					}),
					q(72026, {	-- Dragonscale Expedition Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 6 --
					q(72032, {	-- Dragonscale Expedition Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 7 --
					q(70807, {	-- Advanced Excavation Tools
						provider = { "n", 188265 },	-- Rae'ana
						coord = { 47.9, 82.1, THE_WAKING_SHORES },
						groups = {
							i(194102),	-- Expedition Excavator
							i(194326),	-- Trusty Sweeper
							i(194325),	-- Researcher's Magnifier
						},
					}),
					q(72033, {	-- Dragonscale Expedition Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 8 --
					q(72034, {	-- Dragonscale Expedition Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 9 --
					q(70828, {	-- Wayfinder's Compass
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.4, THE_WAKING_SHORES },
						groups = {
							i(199902),	-- Wayfinder's Compass (TOY!)
						},
					}),
					q(70808, {	-- Initial Mysteries of the Dragon Isles Drakes
						provider = { "n", 188265 },	-- Rae'ana
						coord = { 47.9, 82.1, THE_WAKING_SHORES },
						lockCriteria = { 4,
							"questID", 69570,	-- Brown Hair
							"questID", 69587,	-- Spiked Jaw
							"questID", 69564,	-- Maned Crest
							"questID", 69561,	-- Spined Brow
						},
						groups = {
							i(197369, {	-- Renewed Proto-Drake: Brown Hair (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(197363),	-- Renewed Proto-Drake: Maned Crest (MM!)
							i(197386),	-- Renewed Proto-Drake: Spiked Jaw (MM!)
							i(197360),	-- Renewed Proto-Drake: Spined Brow (MM!)
						},
					}),
					q(72035, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 72037 },	-- Dragon Isles Supplies [Renown 11]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 10 --
					q(72036, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 72037 },	-- Dragon Isles Supplies [Renown 11]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 11 --
					q(70820, {	-- The Basecamp 'Pets'
						provider = { "n", 187408 },	-- Granpap Whiskers
						coord = { 47.7, 83.2, THE_WAKING_SHORES },
						groups = {
							i(198726),	-- Black Skitterbug (PET!)
							i(198725),	-- Gray Marmoni (PET!)
						},
					}),
					q(72037, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 12 --
					q(70817, {	-- New Dragonscale Equipment
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.4, THE_WAKING_SHORES },
					}),
				}, {	-- RENOWN 13 --
					q(69093, {	-- A New Mystery
						-- #if BEFORE 10.2.6
						description = [[~L.SPAWNS_ANYWHERE_ON_DRAGON_ISLES_DESCRIPTION]],
						-- #endif
						provider = { "n", 196643 },	-- Doc Nanners
						-- #if AFTER 10.2.6
						coord = { 45.6, 55.2, VALDRAKKEN },
						-- #endif
						maps = { THE_WAKING_SHORES },	-- Spawns everywhere, but keeping it only listed in the factions 'main zone'
					}),
					q(66012, {	-- The Sealed Door
						sourceQuests = { 69093 },	-- A New Mystery
						provider = { "n", 186869 },	-- Naleidea Rivergleam
						coord = { 47.9, 82.4, THE_WAKING_SHORES },
					}),
					q(66013, {	-- Investigate the Door
						sourceQuests = { 66012 },	-- The Sealed Door
						provider = { "n", 186870 },	-- Naleidea Rivergleam
						coord = { 54.5, 55.7, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Inspect the Broken Watcher
								provider = { "o", 376932 },	-- Broken Watcher
								coord = { 54.4, 55.7, THALDRASZUS },
							}),
							objective(2, {	-- 0/1 Inspect the Door
								provider = { "o", 376116 },	-- Titan Door
								coord = { 54.5, 55.6, THALDRASZUS },
							}),
							objective(3, {	-- 0/1 Inspect the Snapped Staff
								provider = { "o", 376957 },	-- Broken Watcher Staff
								coord = { 54.3, 55.4, THALDRASZUS },
							}),
						},
					}),
					q(66673, {	-- Speak to Koranos
						sourceQuests = { 66013 },	-- Investigate the Door
						provider = { "n", 186870 },	-- Naleidea Rivergleam
						coord = { 54.5, 55.7, THALDRASZUS },
						groups = {
							objective(2, {	-- 0/1 Search the Archives for the Watcher Log
								provider = { "o", 384759 },	-- Watcher Log
								coord = { 34.8, 25.1, VALDRAKKEN },
							}),
							objective(9, {	-- 0/1 Watcher Log
								provider = { "i", 197958 },	-- Watcher Log
							}),
						},
					}),
					q(66094, {	-- The Ruins of Szar Skeleth
						sourceQuests = { 66673 },	-- Speak to Koranos
						provider = { "n", 186870 },	-- Naleidea Rivergleam
						coord = { 54.5, 55.7, THALDRASZUS },
					}),
					q(70784, {	-- The Abandoned Outpost
						sourceQuests = { 66673 },	-- Speak to Koranos
						provider = { "n", 186870 },	-- Naleidea Rivergleam
						coord = { 54.5, 55.7, THALDRASZUS },
					}),
					q(70785, {	-- The City of the Dead
						sourceQuests = { 66673 },	-- Speak to Koranos
						provider = { "n", 186870 },	-- Naleidea Rivergleam
						coord = { 54.5, 55.7, THALDRASZUS },
					}),
					q(70507, {	-- The Insight of Tyr
						sourceQuests = { 66094 },	-- The Ruins of Szar Skeleth
						provider = { "n", 191159 },	-- Toddy Whiskers
						coord = { 40.0, 67.5, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Reclaimer Makko slain
								provider = { "n", 191536 },	-- Reclaimer Makko
								coord = { 44.0, 64.2, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 The Insight of Tyr
								provider = { "i", 193070 },	-- The Insight of Tyr
								coord = { 44.0, 64.2, OHNAHRAN_PLAINS },
								cr = 191536,	-- Reclaimer Makko
							}),
						},
					}),
					q(70766, {	-- The Fractured Flame
						sourceQuests = { 70507 },	-- The Insight of Tyr
						qs = 199790,	-- Makko's Journal Cover (QS!)
						coord = { 44.0, 66.0, OHNAHRAN_PLAINS },
						qi = 199792,	-- Makko's Journal - Page One (PQI!)
						groups = {
							objective(2, {	-- 0/1 Makko's Journal - Page Two
								provider = { "i", 199793 },	-- Makko's Journal - Page Two
								crs = {
									195918,	-- Enthralled Shellcracker
									195959,	-- Enraptured Lancer
									195960,	-- Beguiled Aquamancer
									195961,	-- Mesmerized Healer
									195962,	-- Captivated Shellwarden
									196048,	-- Enraptured Hunter
								},
							}),
							objective(3, {	-- 0/1 Makko's Journal - Page Three
								provider = { "i", 199794 },	-- Makko's Journal - Page Three
								crs = {
									195918,	-- Enthralled Shellcracker
									195959,	-- Enraptured Lancer
									195960,	-- Beguiled Aquamancer
									195961,	-- Mesmerized Healer
									195962,	-- Captivated Shellwarden
									196048,	-- Enraptured Hunter
								},
							}),
							objective(4, {	-- 0/1 Makko's Journal - Page Four
								provider = { "i", 199795 },	-- Makko's Journal - Page Four
								crs = {
									195918,	-- Enthralled Shellcracker
									195959,	-- Enraptured Lancer
									195960,	-- Beguiled Aquamancer
									195961,	-- Mesmerized Healer
									195962,	-- Captivated Shellwarden
									196048,	-- Enraptured Hunter
								},
							}),
							objective(5, {	-- 0/1 Makko's Journal - Page Five
								provider = { "i", 199796 },	-- Makko's Journal - Page Five
								crs = {
									195918,	-- Enthralled Shellcracker
									195959,	-- Enraptured Lancer
									195960,	-- Beguiled Aquamancer
									195961,	-- Mesmerized Healer
									195962,	-- Captivated Shellwarden
									196048,	-- Enraptured Hunter
								},
							}),
							objective(6, {	-- 0/1 Makko's Journal - Page Six
								provider = { "i", 199797 },	-- Makko's Journal - Page Six
								crs = {
									195918,	-- Enthralled Shellcracker
									195959,	-- Enraptured Lancer
									195960,	-- Beguiled Aquamancer
									195961,	-- Mesmerized Healer
									195962,	-- Captivated Shellwarden
									196048,	-- Enraptured Hunter
								},
							}),
							i(203598),	-- Makko's Journal Cover (QI!)
							i(200295),	-- Makko's Complete Journal (QI!) [book]
						},
					}),
					q(70503, {	-- The Vigilance of Tyr
						sourceQuests = { 70784 },	-- The Abandoned Outpost
						provider = { "n", 193350 },	-- Naleidea Rivergleam
						coord = { 53.9, 50.7, THE_AZURE_SPAN },
						groups = {
							objective(1, {	-- 0/6 Magnetized Splinter
								providers = {
									{ "i", 200471 },	-- Magnetized Splinter
									{ "o", 381738 },	-- Magnetized Splinter
								},
								coord = { 54.1, 50.0, THE_AZURE_SPAN },
							}),
							objective(2, {	-- 0/4 Agitated Fragment
								provider = { "i", 200473 },	-- Agitated Fragment
								crs = {
									197024,	-- Crystallized Horror
									197045,	-- Agitated Shard
								},
							}),
							objective(3, {	-- 0/2 Tarasek Pillaged Piece
								provider = { "i", 200474 },	-- Tarasek Pillaged Piece
								coord = { 54.6, 49.4, THE_AZURE_SPAN },
								cr = 197085,	-- Tarasek Scavenger <The Sundered Flame>
							}),
							objective(4, {	-- 0/1 Far-Flung Fragment
								providers = {
									{ "i", 200478 },	-- Far-Flung Fragment
									{ "o", 381911 },	-- Far-Flung Fragment
								},
								coord = { 55.0, 49.7, THE_AZURE_SPAN },
							}),
							objective(5, {	-- 0/1 Half Swallowed Sliver
								provider = { "i", 200480 },	-- Half Swallowed Sliver
							}),
						},
					}),
					q(66814, {	-- The Judgement of Tyr
						sourceQuests = { 70785 },	-- The City of the Dead
						provider = { "n", 190855 },	-- Naleidea Rivergleam
						coord = { 62.2, 18.3, THALDRASZUS },
						groups = {
							objective(3, {	-- 0/2 Defeat the Ambushers
								providers = {
									{ "n", 190911 },	-- Restless Proto-Drake
									{ "n", 190913 },	-- Ghostly Proto-Whelp
									{ "n", 196926 },	-- Sundered Lookout
								},
								coord = { 62.8, 16.8, THALDRASZUS },
							}),
							objective(5, {	-- 0/2 Defeat the Ambushers
								providers = {
									{ "n", 190920 },	-- Restless Proto-Drake
									{ "n", 190921 },	-- Disturbed Proto-Whelp
									{ "n", 196927 },	-- Sundered Vanguard
								},
								coord = { 63.2, 16.0, THALDRASZUS },
							}),
							objective(7, {	-- 0/3 Defeat the Ambushers
								providers = {
									{ "n", 190925 },	-- Sundered Assassin (1/1)
									{ "n", 196928 },	-- Sundered Assassin
									{ "n", 190924 },	-- Sundered Shadetalon
									{ "n", 196911 },	-- Sundered Shadetalon
									{ "n", 199546 },	-- Sundered Lookout
								},
							}),
							objective(16, {	-- 0/1 The Judgment of Tyr
								providers = {
									{ "i", 193072 },	-- The Judgment of Tyr
									{ "o", 377159 },	-- Judgment of Tyr
								},
								coord = { 64.5, 15.1, THALDRASZUS },
							}),
						},
					}),
					q(66128, {	-- Next Steps
						sourceQuests = {
							70507,	-- The City of the Dead
							70503,	-- The Vigilance of Tyr
							66814,	-- The Judgement of Tyr
						},
						qgs = {
							191159,	-- Toddy Whiskers
							193350,	-- Naleidea Rivergleam
						},
						coords = {
							{ 40.0, 67.5, OHNAHRAN_PLAINS },
							{ 53.9, 50.7, THE_AZURE_SPAN },
						},
					}),
					q(72038, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 14 --
					q(70819, {	-- Renowned Explorer's Armor
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.4, THE_WAKING_SHORES },
						groups = {
							iensemble(198775),	-- Ensemble: Renowned Expeditioner's Cloth Armor
							iensemble(198776),	-- Ensemble: Renowned Expeditioner's Leather Armor
							iensemble(198777),	-- Ensemble: Renowned Expeditioner's Mail Armor
							iensemble(198778),	-- Ensemble: Renowned Expeditioner's Plate Armor
						},
					}),
					q(72294, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = INSCRIPTION,
						groups = {
							i(201711),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72299, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = ENCHANTING,
						groups = {
							i(201709),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72300, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = ENGINEERING,
						groups = {
							i(201710),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72301, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = JEWELCRAFTING,
						groups = {
							i(201712),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72302, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = MINING,
						groups = {
							i(201700),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72303, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = TAILORING,
						groups = {
							i(201715),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72039, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198863),	-- Small Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 15 --
					q(70809, {	-- Deeper Mysteries of the Dragon Isles Drakes
						provider = { "n", 188265 },	-- Rae'ana
						coord = { 47.9, 82.1, THE_WAKING_SHORES },
						lockCriteria = { 4,
							"questID", 69559,	-- Curved Spiked Brow
							"questID", 69596,	-- Harrier Pattern
							"questID", 69603,	-- Spiked Club Tail
							"questID", 69575,	-- Swept Horns
						},
						groups = {
							i(197358, {	-- Renewed Proto-Drake: Curved Spiked Brow (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(197395),	-- Renewed Proto-Drake: Harrier Pattern (MM!)
							i(197402),	-- Renewed Proto-Drake: Spiked Club Tail (MM!)
							i(197374),	-- Renewed Proto-Drake: Swept Horns (MM!)
						},
					}),
					q(72040, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 16 --
					q(70814, {	-- Unlocking Magical Treasures
						provider = { "n", 188265 },	-- Rae'ana
						coord = { 47.9, 82.1, THE_WAKING_SHORES },
						groups = {
							sp(388264),	-- Magical Chests of the Dragon Isles
						},
					}),
					q(72041, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 17 --
					q(70831, {	-- Researching in Comfort
						provider = { "n", 188265 },	-- Rae'ana
						coord = { 47.9, 82.1, THE_WAKING_SHORES },
						groups = {
							i(198721),	-- Skinny Reliquary Pillow (TOY!)
							i(198722),	-- Small Triangular Pillow (TOY!)
							i(198720),	-- Soft Purple Pillow (TOY!)
						},
					}),
					q(72042, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 18 --
					q(70818, {	-- New Dragonscale Equipment
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.3, THE_WAKING_SHORES },
					}),
				}, {	-- RENOWN 19 --
					q(70832, {	-- One of Us Now
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						groups = {
							i(198730),	-- Dragonscale Expedition Tabard
						},
					}),
					q(72044, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 20 --
					q(70815, {	-- Demolitions Access
						provider = { "n", 187700 },	-- Pathfinder Jeb
						coord = { 47.3, 83.3, THE_WAKING_SHORES },
						groups = {
							i(198727),	-- Expedition Explosives
						},
					}),
					q(72045, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 21 --
					q(70833, {	-- Rumors of the Jeweled Whelplings
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						sym = {{ "select", "itemID", 200738 }},	-- Onyx Gem Cluster Map
					}),
					q(72046, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 22 --
					q(70810, {	-- Broader Mysteries of the Dragon Isles Drakes
						provider = { "n", 188265 },	-- Rae'anna
						coord = { 47.9, 82.1, THE_WAKING_SHORES },
						lockCriteria = { 4,
							"questID", 69345,	-- Highland Drake
							"questID", 69210,	-- Cliffside Wylderdrake
							"questID", 69818,	-- Windborne Velocidrake
							"questID", 73844,	-- Winding Slitherdrake
						},
						groups = {
							i(197144),	-- Highland Drake: Red Scales (MM!)
							i(197010),	-- Cliffside Wylderdrake: Red Scales (MM!)
							i(197614),	-- Windborne Velocidrake: Red Scales (MM!)
							i(203353, {timeline = { ADDED_10_1_0 }}),	-- Winding Slitherdrake: Red Scales (MM!)
						},
					}),
					q(72047, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 23 --
					q(72295, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = INSCRIPTION,
						groups = {
							i(201711),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72304, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = ENCHANTING,
						groups = {
							i(201709),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72305, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = ENGINEERING,
						groups = {
							i(201710),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72306, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = JEWELCRAFTING,
						groups = {
							i(201712),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72308, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = MINING,
						groups = {
							i(201716),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72309, {	-- Expedition Crafting Knowledge
						provider = { "n", 189065 },	-- Boss Magor
						coord = { 46.9, 82.9, THE_WAKING_SHORES },
						requireSkill = TAILORING,
						groups = {
							i(201715),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72043, {	-- Dragon Isles Supplies [Might be Renown 18?]
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 24 --
					q(69097, {	-- A Vault Unsealed
						-- #if BEFORE 10.2.6
						description = [[~L.SPAWNS_ANYWHERE_ON_DRAGON_ISLES_DESCRIPTION]],
						-- #endif
						provider = { "n", 196643 },	-- Doc Nanners
						-- #if AFTER 10.2.6
						coord = { 45.6, 55.2, VALDRAKKEN },
						-- #endif
						maps = {
							THE_WAKING_SHORES,
							-- #if BEFORE 10.2.6
							OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
						isBreadcrumb = true,	-- TODO: double check this
					}),
					q(67722, {	-- Break on Through
						sourceQuests = { 69097 },	-- A Vault Unsealed
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
					}),
					q(66636, {	-- The Other Side
						sourceQuests = { 67722 },	-- Break on Through
						provider = { "n", 191838 },	-- Toddy Whiskers
						coord = { 54.2, 55.4, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Ascend the scaffolding to the location of the third watcher
								provider = { "i", 195042 },	-- Repaired Titan Staff
							}),
						},
					}),
					q(66173, {	-- Hall of Samples
						sourceQuests = { 66636 },	-- The Other Side
						provider = { "n", 192820 },	-- Toddy Whiskers
						coord = { 55.1, 56.2, THALDRASZUS },
						groups = {
							objective(10, {	-- 0/1 Activate the Security Console
								provider = { "o", 376353 },	-- Security Console
								coord = { 57.2, 52.8, THALDRASZUS },
							}),
						},
					}),
					q(66174, {	-- Hall of the Aspects
						sourceQuests = { 66636 },	-- The Other Side
						provider = { "n", 192820 },	-- Toddy Whiskers
						coord = { 55.1, 56.2, THALDRASZUS },
						groups = {
							objective(8, {	-- 0/1 Neltharion Console Accessed
								provider = { "o", 376274 },	-- Security Console
								coord = { 58.2, 53.1, THALDRASZUS },
							}),
						},
					}),
					q(71152, {	-- Back to the Main Hall
						sourceQuests = {
							66173,	-- Hall of Samples
							66174,	-- Hall of the Aspects
						},
						qgs = {
							191853,	-- Toddy Whiskers
							193374,	-- Toddy Whiskers
						},
						coords = {
							{ 58.1, 53.0, THALDRASZUS },
							{ 57.2, 52.6, THALDRASZUS },
						},
					}),
					q(66546, {	-- Retrieve the Discs
						sourceQuests = { 71152 },	-- Back to the Main Hall
						provider = { "n", 192820 },	-- Toddy Whiskers
						coord = { 55.1, 56.2, THALDRASZUS },
						groups = {
							objective(2, {	-- 0/1 Use Vigilance Key
								provider = { "o", 377058 },	-- Vigilance Key
								coord = { 55.0, 56.1, THALDRASZUS },
							}),
							objective(3, {	-- 0/1 Use Burden Key
								provider = { "o", 377054 },	-- Burden Key
								coord = { 55.1, 56.2, THALDRASZUS },
							}),
							objective(4, {	-- 0/1 Use Judgment Key
								provider = { "o", 377059 },	-- Judgment Key
								coord = { 55.1, 56.3, THALDRASZUS },
							}),
							objective(8, {	-- 0/3 Titan Disc
								providers = {
									{ "i", 192768 },	-- Titan Disc
									{ "o", 377062 },	-- Tyr's Judgment
									{ "o", 377064 },	-- Tyr's Burden
									{ "o", 377063 },	-- Try's Vigilance
								},
								coord = { 55.8, 57.1, THALDRASZUS },
							}),
						},
					}),
					q(66547, {	-- It Belongs in a Museum... Eventually
						sourceQuests = { 66546 },	-- Retrieve the Discs
						provider = { "n", 192967 },	-- Toddy Whiskers
						coord = { 54.4, 55.5, THALDRASZUS },
					}),
					q(69888, {	-- Unusual Suspects
						description = THIS_QUEST_WILL_BECOME_AVAILABLE_ON_THE_NEXT_DESCRIPTION,
						sourceQuests = { 66547 },	-- It Belongs in a Museum... Eventually
						provider = { "n", 187276 },	-- Toddy Whiskers
						coord = { 47.2, 82.7, THE_WAKING_SHORES },
						groups = {
							i(201782),	-- Tyr's Blessing
							i(197805),	-- Suspicious Persons Scanner
						},
					}),
					q(72048, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						groups = {
							i(198865),	-- Large Dragon Expedition Supply Pack
						},
					}),
				}, {	-- RENOWN 25 --
					q(70834, {	-- Titled Story
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						groups = {
							spell(388278),	-- Intrepid Explorer cast
							title(475),	-- Intrepid Explorer <Name>
							i(197921),	-- Primal Infusion
						},
					}),
					q(70821, {	-- Skitterfly Riding
						provider = { "n", 187408 },	-- Granpap Whiskers
						coord = { 47.7, 83.2, THE_WAKING_SHORES },
						lockCriteria = { 2,
							"spellID", 374032,	-- Tamed Skitterfly
							"spellID", 374034,	-- Azure Skitterfly
						},
						groups = {
							i(192761),	-- Tamed Skitterfly (MOUNT!)
							i(192762),	-- Azure Skitterfly (MOUNT!)
						},
					}),
					q(72049, {	-- Dragon Isles Supplies
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199472),	-- Overflowing Dragon Expedition Supply Pack
						},
					}),
					------ PARAGON ------
					q(66156, {	-- Renowned with the Dragonscale Expedition
						provider = { "n", 189226 },	-- Cataloger Jakes
						coord = { 47.1, 82.6, THE_WAKING_SHORES },
						isRepeatable = true,
						groups = {
							i(204378, {	-- Brimming Dragonscale Expedition Supply Pack
								timeline = { ADDED_10_0_7 },
							}),
							i(199472, {	-- Overflowing Dragon Expedition Supply Pack
								timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_0_7 },
							}),
						},
					}),
				},
			})),
		}),
		i(192055),	-- Dragon Isles Artifact [BoP]
		i(200443),	-- Dragon Isles Artifact [BoA]
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_DRAGONSCALE_EXPEDITION, {
		n(QUESTS, {
			q(72401),	-- Triggered immediately after reaching renown 13
			q(72756),	-- Triggered with 'Next Steps' (questID 66128) (spellID 397083)
			q(72402),	-- Triggered on reaching Renown 24 before accepting any quests
			q(72752),	-- Triggered with 'It Belongs in a Museum... Eventually' (questID 66547) (spellID 397084 & 397397)
			q(72822),	-- Triggered with 'It Belongs in a Museum... Eventually' (questID 66547) (spellID 397397)
			-- Quest sequences
			q(70570),	-- triggered when speaking with Watcher Koranos during 'Speak with Koranos' (66673)
			q(64764),	-- triggers after turn in questID 72708 (Dragon Isles Supplies) (spellID 396726)
		}),
	}),
}));
