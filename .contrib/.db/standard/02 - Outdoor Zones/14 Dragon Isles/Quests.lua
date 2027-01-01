---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, {
	n(QUESTS, {
		timeline = { ADDED_10_0_2_LAUNCH },
		groups = {
			q(65436, {	-- The Dragon Isles Await [A]
				provider = { "n", 189569 },	-- Wrathion
				coord = { 79.8, 27.2, STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				groups = {
					objective(1, {	-- 0/1 Lost Dragonscale used to teleport to near Wrathion's location
						provider = { "i", 205456 },	-- Lost Dragonscale
					}),
					objective(2, {	-- 0/1 Meet Wrathion in Stormwind
						provider = { "n", 189569 },	-- Wrathion <The Black Prince>
						coord = { 79.8, 27.2, STORMWIND_CITY },
					}),
					i(205456, {	-- Lost Dragonscale
						timeline = { ADDED_10_1_0 },
					}),
				},
			}),
			q(65435, {	-- The Dragon Isles Await [H]
				provider = { "n", 190239 },	-- Ebyssian
				coord = { 44.2, 38.2, ORGRIMMAR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				groups = {
					objective(1, {	-- 0/1 Lost Dragonscale used to teleport to near Ebyssian's location
						provider = { "i", 205458 },	-- Lost Dragonscale
					}),
					objective(2, {	-- 0/1 Meet Ebyssian in Orgrimmar.
						provider = { "n", 190239 },	-- Ebyssian
						coord = { 44.2, 38.2, ORGRIMMAR },
					}),
					i(205458, {	-- Lost Dragonscale
						timeline = { ADDED_10_1_0 },
					}),
				},
			}),
			q(66577, {	-- Aspectral Invitation [A]
				sourceQuests = {
					66513,	-- Ground Leave [A]
					65436,	-- The Dragon Isles Await [A]
				},
				provider = { "n", 189569 },	-- Wrathion
				coord = { 79.8, 27.1, STORMWIND_CITY },
				races = ALLIANCE_ONLY,
			}),
			q(65437, {	-- Aspectral Invitation [H]
				sourceQuests = {
					66534,	-- Ground Leave [H]
					65435,	-- The Dragon Isles Await [H]
				},
				provider = { "n", 190239 },	-- Ebyssian
				coord = { 44.1, 38.0, ORGRIMMAR },
				races = HORDE_ONLY,
			}),
			q(66589, {	-- Expeditionary Coordination [A]
				sourceQuests = {
					65101,	-- An Iconic, Draconic, Look [A]
					66577,	-- Aspectral Invitation [A]
				},
				provider = { "n", 189602 },	-- Toddy Whiskers
				coord = { 79.7, 27.3, STORMWIND_CITY },
				races = ALLIANCE_ONLY,
			}),
			q(65443, {	-- Expeditionary Coordination [H]
				sourceQuests = {
					65613,	-- An Iconic, Draconic, Look [H]
					65437,	-- Aspectral Invitation [H]
				},
				provider = { "n", 184793 },	-- Naleidea Rivergleam
				coord = { 44.2, 37.8, ORGRIMMAR },
				races = HORDE_ONLY,
			}),
			q(72240, {	-- The Obsidian Warders [A]
				sourceQuests = {
					65101,	-- An Iconic, Draconic, Look [A]
					66577,	-- Aspectral Invitation [A]
				},
				provider = { "n", 189603 },	-- Scalecommander Azurathel
				coord = { 79.9, 27.1, STORMWIND_CITY },
				races = ALLIANCE_ONLY,
			}),
			q(72256, {	-- The Dark Talons [H]
				sourceQuests = {
					65613,	-- An Iconic, Draconic, Look [H]
					65437,	-- Aspectral Invitation [H]
				},
				provider = { "n", 184786 },	-- Scalecommander Cindrethresh
				coord = { 44.0, 38.3, ORGRIMMAR },
				races = HORDE_ONLY,
			}),
			q(66596, {	-- Whispers in the Winds [A]
				sourceQuests = {
					66589,	-- Expeditionary Coordination [A]
					72240,	-- The Obsidian Warders [A]
				},
				provider = { "n", 193450 },	-- Archmage Khadgar
				coord = { 23.0, 56.1, STORMWIND_CITY },
				races = ALLIANCE_ONLY,
			}),
			q(65439, {	-- Whispers in the Winds [H]
				sourceQuests = {
					65443,	-- Expeditionary Coordination [H]
					72256,	-- The Dark Talons [H]
				},
				provider = { "n", 193450 },	-- Archmage Khadgar
				coord = { 55.9, 12.6, DUROTAR },
				races = HORDE_ONLY,
			}),
			q(72481, {	-- The Waking Shores Tour
				sourceQuests = { 68798 },	-- Dragon Glyphs and You
				provider = { "n", 193411 },	-- Celormu
				coord = { 73.3, 52.1, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/1 Ruby Lifeshrine Loop
						provider = { "n", 190123 },	-- Bronze Timekeeper
						coord = { 63.3, 70.9, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 Wild Preserve Slalom
						provider = { "n", 190473 },	-- Bronze Timekeeper
						coord = { 47.0, 85.6, THE_WAKING_SHORES },
					}),
					objective(3, {	-- 0/1 Emberflow Flight
						provider = { "n", 190519 },	-- Bronze Timekeeper
						coord = { 41.8, 67.2, THE_WAKING_SHORES },
					}),
					objective(4, {	-- 0/1 Apex Canopy River Run
						provider = { "n", 190551 },	-- Bronze Timekeeper
						coord = { 23.3, 84.3, THE_WAKING_SHORES },
					}),
					objective(5, {	-- 0/1 Uktulut Coaster
						provider = { "n", 190667 },	-- Bronze Timekeeper
						coord = { 55.4, 41.1, THE_WAKING_SHORES },
					}),
					objective(6, {	-- 0/1 Wingrest Roundabout
						provider = { "n", 190753 },	-- Bronze Timekeeper
						coord = { 73.2, 33.9, THE_WAKING_SHORES },
					}),
					objective(7, {	-- 0/1 Flashfrost Flyover
						provider = { "n", 190326 },	-- Bronze Timekeeper
						coord = { 62.8, 74.0, THE_WAKING_SHORES },
					}),
					objective(8, {	-- 0/1 Wild Preserve Circuit
						provider = { "n", 190503 },	-- Bronze Timekeeper
						coord = { 42.6, 94.5, THE_WAKING_SHORES },
					}),
				},
			}),
			q(72483, {	-- The Ohn'ahran Plains Tour
				sourceQuests = { 72481 },	-- The Waking Shores Tour
				provider = { "n", 193411 },	-- Celormu
				coord = { 73.3, 52.1, THE_WAKING_SHORES },
				maps = { OHNAHRAN_PLAINS },
				groups = {
					objective(1, {	-- 0/1 Sundapple Copse Circuit
						provider = { "n", 190928 },	-- Bronze Timekeeper
						coord = { 63.7, 30.5, OHNAHRAN_PLAINS },
					}),
					objective(2, {	-- 0/1 Fen Flythrough
						provider = { "n", 191121 },	-- Bronze Timekeeper
						coord = { 86.3, 35.8, OHNAHRAN_PLAINS },
					}),
					objective(3, {	-- 0/1 Ravine River Run
						provider = { "n", 191165 },	-- Bronze Timekeeper
						coord = { 80.9, 72.2, OHNAHRAN_PLAINS },
					}),
					objective(4, {	-- 0/1 Emerald Gardens Ascent
						provider = { "n", 191247 },	-- Bronze Timekeeper
						coord = { 25.7, 55.1, OHNAHRAN_PLAINS },
					}),
					objective(5, {	-- 0/1 Maruukai Dash
						provider = { "n", 191422 },	-- Bronze Timekeeper
						coord = { 59.9, 35.6, OHNAHRAN_PLAINS },
					}),
					objective(6, {	-- 0/1 Mirror of the Sky Dash
						provider = { "n", 191511 },	-- Bronze Timekeeper
						coord = { 47.5, 70.6, OHNAHRAN_PLAINS },
					}),
					objective(7, {	-- 0/1 River Rapids Route
						provider = { "n", 196092 },	-- Bronze Timekeeper
						coord = { 43.8, 66.8, OHNAHRAN_PLAINS },
					}),
				},
			}),
			q(72485, {	-- The Azure Span Tour
				sourceQuests = { 72483 },	-- The Ohn'ahran Plains Tour
				provider = { "n", 199118 },	-- Celormu
				coord = { 88.0, 32.6, OHNAHRAN_PLAINS },
				maps = { THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Azure Span Sprint
						provider = { "n", 191572 },	-- Bronze Timekeeper
						coord = { 47.9, 40.8, THE_AZURE_SPAN },
					}),
					objective(2, {	-- 0/1 Azure Span Slalom
						provider = { "n", 191947 },	-- Bronze Timekeeper
						coord = { 20.9, 22.6, THE_AZURE_SPAN },
					}),
					objective(3, {	-- 0/1 Vakthros Ascent
						provider = { "n", 192115 },	-- Bronze Timekeeper
						coord = { 71.3, 24.7, THE_AZURE_SPAN },
					}),
					objective(4, {	-- 0/1 Iskaara Tour
						provider = { "n", 192886 },	-- Bronze Timekeeper
						coord = { 16.6, 49.4, THE_AZURE_SPAN },
					}),
					objective(5, {	-- 0/1 Frostland Flyover
						provider = { "n", 192945 },	-- Bronze Timekeeper
						coord = { 48.5, 35.8, THE_AZURE_SPAN },
					}),
					objective(6, {	-- 0/1 Archive Ambit
						provider = { "n", 193027 },	-- Bronze Timekeeper
						coord = { 42.3, 56.8, THE_AZURE_SPAN },
					}),
				},
			}),
			q(72487, {	-- The Thaldraszus Tour
				sourceQuests = { 72485 },	-- The Azure Span Tour
				provider = { "n", 199119 },	-- Celormu
				coord = { 63.1, 13.6, THE_AZURE_SPAN },
				maps = { THALDRASZUS },
				groups = {
					objective(1, {	-- 0/1 Flowing Forest Flight
						provider = { "n", 192555 },	-- Bronze Timekeeper
						coord = { 57.8, 75.0, THALDRASZUS },
					}),
					objective(2, {	-- 0/1 Tyrhold Trial
						provider = { "n", 193651 },	-- Bronze Timekeeper
						coord = { 57.2, 66.9, THALDRASZUS },
					}),
					objective(3, {	-- 0/1 Cliffside Circuit
						provider = { "n", 193911 },	-- Bronze Timekeeper
						coord = { 37.7, 48.9, THALDRASZUS },
					}),
					objective(4, {	-- 0/1 Academy Ascent
						provider = { "n", 193951 },	-- Bronze Timekeeper
						coord = { 60.3, 41.6, THALDRASZUS },
					}),
					objective(5, {	-- 0/1 Garden Gallivant
						provider = { "n", 194348 },	-- Bronze Timekeeper
						coord = { 39.5, 76.2, THALDRASZUS },
					}),
					objective(6, {	-- 0/1 Caverns Criss-Cross
						provider = { "n", 194372 },	-- Bronze Timekeeper
						coord = { 58.1, 33.6, THALDRASZUS },
					}),
				},
			}),
			q(72482, {	-- The Waking Shores Advanced Tour
				sourceQuests = {
					72487,	-- The Thaldraszus Tour
					DF_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 199120 },	-- Celormu
				coord = { 46.0, 63.0, THALDRASZUS },
				maps = { THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/1 Ruby Lifeshrine Loop
						provider = { "n", 190123 },	-- Bronze Timekeeper
						coord = { 63.3, 70.9, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 Wild Preserve Slalom
						provider = { "n", 190473 },	-- Bronze Timekeeper
						coord = { 47.0, 85.6, THE_WAKING_SHORES },
					}),
					objective(3, {	-- 0/1 Emberflow Flight
						provider = { "n", 190519 },	-- Bronze Timekeeper
						coord = { 41.8, 67.2, THE_WAKING_SHORES },
					}),
					objective(4, {	-- 0/1 Apex Canopy River Run
						provider = { "n", 190551 },	-- Bronze Timekeeper
						coord = { 23.3, 84.3, THE_WAKING_SHORES },
					}),
					objective(5, {	-- 0/1 Uktulut Coaster
						provider = { "n", 190667 },	-- Bronze Timekeeper
						coord = { 55.4, 41.1, THE_WAKING_SHORES },
					}),
					objective(6, {	-- 0/1 Wingrest Roundabout
						provider = { "n", 190753 },	-- Bronze Timekeeper
						coord = { 73.2, 33.9, THE_WAKING_SHORES },
					}),
					objective(7, {	-- 0/1 Flashfrost Flyover
						provider = { "n", 190326 },	-- Bronze Timekeeper
						coord = { 62.8, 74.0, THE_WAKING_SHORES },
					}),
					objective(8, {	-- 0/1 Wild Preserve Circuit
						provider = { "n", 190503 },	-- Bronze Timekeeper
						coord = { 42.6, 94.5, THE_WAKING_SHORES },
					}),
				},
			}),
			q(72484, {	-- The Ohn'ahran Plains Advanced Tour
				sourceQuests = { 72482 },	-- The Waking Shores Advanced Tour
				provider = { "n", 193411 },	-- Celormu
				coord = { 73.3, 52.1, THE_WAKING_SHORES },
				maps = { OHNAHRAN_PLAINS },
				groups = {
					objective(1, {	-- 0/1 Sundapple Copse Circuit
						provider = { "n", 190928 },	-- Bronze Timekeeper
						coord = { 63.7, 30.5, OHNAHRAN_PLAINS },
					}),
					objective(2, {	-- 0/1 Fen Flythrough
						provider = { "n", 191121 },	-- Bronze Timekeeper
						coord = { 86.3, 35.8, OHNAHRAN_PLAINS },
					}),
					objective(3, {	-- 0/1 Ravine River Run
						provider = { "n", 191165 },	-- Bronze Timekeeper
						coord = { 80.9, 72.2, OHNAHRAN_PLAINS },
					}),
					objective(4, {	-- 0/1 Emerald Gardens Ascent
						provider = { "n", 191247 },	-- Bronze Timekeeper
						coord = { 25.7, 55.1, OHNAHRAN_PLAINS },
					}),
					objective(5, {	-- 0/1 River Rapids Route
						provider = { "n", 196092 },	-- Bronze Timekeeper
						coord = { 43.8, 66.8, OHNAHRAN_PLAINS },
					}),
				},
			}),
			q(72486, {	-- The Azure Span Advanced Tour
				sourceQuests = { 72484 },	-- The Ohn'ahran Plains Advanced Tour
				provider = { "n", 199118 },	-- Celormu
				coord = { 88.0, 36.2, OHNAHRAN_PLAINS },
				maps = { THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Azure Span Sprint
						provider = { "n", 191572 },	-- Bronze Timekeeper
						coord = { 47.9, 40.8, THE_AZURE_SPAN },
					}),
					objective(2, {	-- 0/1 Azure Span Slalom
						provider = { "n", 191947 },	-- Bronze Timekeeper
						coord = { 20.9, 22.6, THE_AZURE_SPAN },
					}),
					objective(3, {	-- 0/1 Vakthros Ascent
						provider = { "n", 192115 },	-- Bronze Timekeeper
						coord = { 71.3, 24.7, THE_AZURE_SPAN },
					}),
					objective(4, {	-- 0/1 Iskaara Tour
						provider = { "n", 192886 },	-- Bronze Timekeeper
						coord = { 16.6, 49.4, THE_AZURE_SPAN },
					}),
					objective(5, {	-- 0/1 Frostland Flyover
						provider = { "n", 192945 },	-- Bronze Timekeeper
						coord = { 48.5, 35.8, THE_AZURE_SPAN },
					}),
					objective(6, {	-- 0/1 Archive Ambit
						provider = { "n", 193027 },	-- Bronze Timekeeper
						coord = { 42.3, 56.8, THE_AZURE_SPAN },
					}),
				},
			}),
			q(72488, {	-- The Thaldraszus Advanced Tour
				sourceQuests = { 72486 },	-- The Azure Span Advanced Tour
				provider = { "n", 199119 },	-- Celormu
				coord = { 63.1, 13.6, THE_AZURE_SPAN },
				maps = { THALDRASZUS },
				groups = {
					objective(1, {	-- 0/1 Flowing Forest Flight
						provider = { "n", 192555 },	-- Bronze Timekeeper
						coord = { 57.8, 75.0, THALDRASZUS },
					}),
					objective(2, {	-- 0/1 Tyrhold Trial
						provider = { "n", 193651 },	-- Bronze Timekeeper
						coord = { 57.2, 66.9, THALDRASZUS },
					}),
					objective(3, {	-- 0/1 Cliffside Circuit
						provider = { "n", 193911 },	-- Bronze Timekeeper
						coord = { 37.7, 48.9, THALDRASZUS },
					}),
					objective(4, {	-- 0/1 Academy Ascent
						provider = { "n", 193951 },	-- Bronze Timekeeper
						coord = { 60.3, 41.6, THALDRASZUS },
					}),
					objective(5, {	-- 0/1 Garden Gallivant
						provider = { "n", 194348 },	-- Bronze Timekeeper
						coord = { 39.5, 76.2, THALDRASZUS },
					}),
					objective(6, {	-- 0/1 Caverns Criss-Cross
						provider = { "n", 194372 },	-- Bronze Timekeeper
						coord = { 58.1, 33.6, THALDRASZUS },
					}),
				},
			}),
			q(72972, {	-- The Waking Shores Reverse Tour
				sourceQuests = {
					72488,	-- The Thaldraszus Advanced Tour
					DF_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 193411 },	-- Celormu
				coord = { 73.3, 52.1, THE_WAKING_SHORES },
				timeline = { ADDED_10_0_5 },
				groups = {
					objective(1, {	-- 0/1 Ruby Lifeshrine Loop
						provider = { "n", 190123 },	-- Bronze Timekeeper
						coord = { 63.3, 70.9, THE_WAKING_SHORES },
					}),
					objective(2, {	-- 0/1 Wild Preserve Slalom
						provider = { "n", 190473 },	-- Bronze Timekeeper
						coord = { 47.0, 85.6, THE_WAKING_SHORES },
					}),
					objective(3, {	-- 0/1 Emberflow Flight
						provider = { "n", 190519 },	-- Bronze Timekeeper
						coord = { 41.8, 67.2, THE_WAKING_SHORES },
					}),
					objective(4, {	-- 0/1 Apex Canopy River Run
						provider = { "n", 190551 },	-- Bronze Timekeeper
						coord = { 23.3, 84.3, THE_WAKING_SHORES },
					}),
					objective(5, {	-- 0/1 Uktulut Coaster
						provider = { "n", 190667 },	-- Bronze Timekeeper
						coord = { 55.4, 41.1, THE_WAKING_SHORES },
					}),
					objective(6, {	-- 0/1 Wingrest Roundabout
						provider = { "n", 190753 },	-- Bronze Timekeeper
						coord = { 73.2, 33.9, THE_WAKING_SHORES },
					}),
					objective(7, {	-- 0/1 Flashfrost Flyover
						provider = { "n", 190326 },	-- Bronze Timekeeper
						coord = { 62.8, 74.0, THE_WAKING_SHORES },
					}),
					objective(8, {	-- 0/1 Wild Preserve Circuit
						provider = { "n", 190503 },	-- Bronze Timekeeper
						coord = { 42.6, 94.5, THE_WAKING_SHORES },
					}),
				},
			}),
			q(72982, {	-- The Ohn'ahran Plains Reverse Tour
				sourceQuests = { 72972 },	-- The Waking Shores Reverse Tour
				provider = { "n", 193411 },	-- Celormu
				coord = { 73.3, 52.1, THE_WAKING_SHORES },
				maps = { OHNAHRAN_PLAINS },
				timeline = { ADDED_10_0_5 },
				groups = {
					objective(1, {	-- 0/1 Sundapple Copse Circuit
						provider = { "n", 190928 },	-- Bronze Timekeeper
						coord = { 63.7, 30.5, OHNAHRAN_PLAINS },
					}),
					objective(2, {	-- 0/1 Fen Flythrough
						provider = { "n", 191121 },	-- Bronze Timekeeper
						coord = { 86.3, 35.8, OHNAHRAN_PLAINS },
					}),
					objective(3, {	-- 0/1 Ravine River Run
						provider = { "n", 191165 },	-- Bronze Timekeeper
						coord = { 80.9, 72.2, OHNAHRAN_PLAINS },
					}),
					objective(4, {	-- 0/1 Emerald Gardens Ascent
						provider = { "n", 191247 },	-- Bronze Timekeeper
						coord = { 25.7, 55.1, OHNAHRAN_PLAINS },
					}),
					objective(5, {	-- 0/1 River Rapids Route
						provider = { "n", 196092 },	-- Bronze Timekeeper
						coord = { 43.8, 66.8, OHNAHRAN_PLAINS },
					}),
				},
			}),
			q(72984, {	-- The Azure Span Reverse Tour
				sourceQuests = { 72982 },	-- The Ohn'ahran Plains Reverse Tour
				provider = { "n", 199118 },	-- Celormu
				coord = { 88.0, 36.2, OHNAHRAN_PLAINS },
				maps = { THE_AZURE_SPAN },
				timeline = { ADDED_10_0_5 },
				groups = {
					objective(1, {	-- 0/1 Azure Span Sprint
						provider = { "n", 191572 },	-- Bronze Timekeeper
						coord = { 47.9, 40.8, THE_AZURE_SPAN },
					}),
					objective(2, {	-- 0/1 Azure Span Slalom
						provider = { "n", 191947 },	-- Bronze Timekeeper
						coord = { 20.9, 22.6, THE_AZURE_SPAN },
					}),
					objective(3, {	-- 0/1 Vakthros Ascent
						provider = { "n", 192115 },	-- Bronze Timekeeper
						coord = { 71.3, 24.7, THE_AZURE_SPAN },
					}),
					objective(4, {	-- 0/1 Iskaara Tour
						provider = { "n", 192886 },	-- Bronze Timekeeper
						coord = { 16.6, 49.4, THE_AZURE_SPAN },
					}),
					objective(5, {	-- 0/1 Frostland Flyover
						provider = { "n", 192945 },	-- Bronze Timekeeper
						coord = { 48.5, 35.8, THE_AZURE_SPAN },
					}),
					objective(6, {	-- 0/1 Archive Ambit
						provider = { "n", 193027 },	-- Bronze Timekeeper
						coord = { 42.3, 56.8, THE_AZURE_SPAN },
					}),
				},
			}),
			q(72985, {	-- The Thaldraszus Reverse Tour
				sourceQuests = { 72984 },	-- The Azure Span Reverse Tour
				provider = { "n", 199119 },	-- Celormu
				coord = { 63.1, 13.6, THE_AZURE_SPAN },
				maps = { THALDRASZUS },
				timeline = { ADDED_10_0_5 },
				groups = {
					objective(1, {	-- 0/1 Flowing Forest Flight
						provider = { "n", 192555 },	-- Bronze Timekeeper
						coord = { 57.8, 75.0, THALDRASZUS },
					}),
					objective(2, {	-- 0/1 Tyrhold Trial
						provider = { "n", 193651 },	-- Bronze Timekeeper
						coord = { 57.2, 66.9, THALDRASZUS },
					}),
					objective(3, {	-- 0/1 Cliffside Circuit
						provider = { "n", 193911 },	-- Bronze Timekeeper
						coord = { 37.7, 48.9, THALDRASZUS },
					}),
					objective(4, {	-- 0/1 Academy Ascent
						provider = { "n", 193951 },	-- Bronze Timekeeper
						coord = { 60.3, 41.6, THALDRASZUS },
					}),
					objective(5, {	-- 0/1 Garden Gallivant
						provider = { "n", 194348 },	-- Bronze Timekeeper
						coord = { 39.5, 76.2, THALDRASZUS },
					}),
					objective(6, {	-- 0/1 Caverns Criss-Cross
						provider = { "n", 194372 },	-- Bronze Timekeeper
						coord = { 58.1, 33.6, THALDRASZUS },
					}),
				},
			}),
			q(78113, {	-- The Challenge Tour
				description = "Completing any one Challenge race in each zone is enough.",
				-- sourceQuests = { 72985 },	-- The Thaldraszus Reverse Tour
				provider = { "n", 193411 },	-- Celormu
				coord = { 73.3, 52.1, THE_WAKING_SHORES },
				maps = {
					OHNAHRAN_PLAINS,
					THE_AZURE_SPAN,
					THALDRASZUS,
					THE_FORBIDDEN_REACH,
					ZARALEK_CAVERN,
				},
				timeline = { ADDED_10_1_7 },
				groups = {
					objective(1, {	-- 0/1 Waking Shores
						providers = {
							{ "n", 190123 },	-- Bronze Timekeeper
							{ "n", 190326 },	-- Bronze Timekeeper
							{ "n", 190473 },	-- Bronze Timekeeper
							{ "n", 190503 },	-- Bronze Timekeeper
							{ "n", 190519 },	-- Bronze Timekeeper
							{ "n", 190551 },	-- Bronze Timekeeper
							{ "n", 190667 },	-- Bronze Timekeeper
							{ "n", 190753 },	-- Bronze Timekeeper
						},
						coords = {
							{ 63.3, 70.9, THE_WAKING_SHORES },
							{ 62.8, 74.0, THE_WAKING_SHORES },
							{ 47.0, 85.6, THE_WAKING_SHORES },
							{ 42.6, 94.5, THE_WAKING_SHORES },
							{ 41.8, 67.2, THE_WAKING_SHORES },
							{ 23.3, 84.3, THE_WAKING_SHORES },
							{ 55.4, 41.1, THE_WAKING_SHORES },
							{ 73.2, 33.9, THE_WAKING_SHORES },
						},
					}),
					objective(2, {	-- 0/1 Ohn'ahran Plains
						providers = {
							{ "n", 190928 },	-- Bronze Timekeeper
							{ "n", 191121 },	-- Bronze Timekeeper
							{ "n", 191165 },	-- Bronze Timekeeper
							{ "n", 191247 },	-- Bronze Timekeeper
							{ "n", 191422 },	-- Bronze Timekeeper
							{ "n", 191511 },	-- Bronze Timekeeper
							{ "n", 196092 },	-- Bronze Timekeeper
						},
						coords = {
							{ 63.7, 30.5, OHNAHRAN_PLAINS },
							{ 86.3, 35.8, OHNAHRAN_PLAINS },
							{ 80.9, 72.2, OHNAHRAN_PLAINS },
							{ 25.7, 55.1, OHNAHRAN_PLAINS },
							{ 59.9, 35.6, OHNAHRAN_PLAINS },
							{ 47.5, 70.6, OHNAHRAN_PLAINS },
							{ 43.8, 66.8, OHNAHRAN_PLAINS },
						},
					}),
					objective(3, {	-- 0/1 Azure Span
						providers = {
							{ "n", 191572 },	-- Bronze Timekeeper
							{ "n", 191947 },	-- Bronze Timekeeper
							{ "n", 192115 },	-- Bronze Timekeeper
							{ "n", 192886 },	-- Bronze Timekeeper
							{ "n", 192945 },	-- Bronze Timekeeper
							{ "n", 193027 },	-- Bronze Timekeeper
						},
						coords = {
							{ 47.9, 40.8, THE_AZURE_SPAN },
							{ 20.9, 22.6, THE_AZURE_SPAN },
							{ 71.3, 24.7, THE_AZURE_SPAN },
							{ 16.6, 49.4, THE_AZURE_SPAN },
							{ 48.5, 35.8, THE_AZURE_SPAN },
							{ 42.3, 56.8, THE_AZURE_SPAN },
						},
					}),
					objective(4, {	-- 0/1 Thaldraszus
						providers = {
							{ "n", 192555 },	-- Bronze Timekeeper
							{ "n", 193651 },	-- Bronze Timekeeper
							{ "n", 193911 },	-- Bronze Timekeeper
							{ "n", 193951 },	-- Bronze Timekeeper
							{ "n", 194348 },	-- Bronze Timekeeper
							{ "n", 194372 },	-- Bronze Timekeeper
						},
						coords = {
							{ 57.8, 75.0, THALDRASZUS },
							{ 57.2, 66.9, THALDRASZUS },
							{ 37.7, 48.9, THALDRASZUS },
							{ 60.3, 41.6, THALDRASZUS },
							{ 39.5, 76.2, THALDRASZUS },
							{ 58.1, 33.6, THALDRASZUS },
						},
					}),
					objective(5, {	-- 0/1 Forbidden Reach
						providers = {
							{ "n", 200183 },	-- Bronze Timekeeper
							{ "n", 200212 },	-- Bronze Timekeeper
							{ "n", 200236 },	-- Bronze Timekeeper
							{ "n", 200247 },	-- Bronze Timekeeper
							{ "n", 200316 },	-- Bronze Timekeeper
							{ "n", 200417 },	-- Bronze Timekeeper
						},
						coords = {
							{ 76.3, 65.7, THE_FORBIDDEN_REACH },
							{ 31.4, 65.9, THE_FORBIDDEN_REACH },
							{ 63.3, 51.8, THE_FORBIDDEN_REACH },
							{ 63.6, 84.3, THE_FORBIDDEN_REACH },
							{ 41.3, 14.7, THE_FORBIDDEN_REACH },
							{ 49.4, 59.8, THE_FORBIDDEN_REACH },
						},
					}),
					objective(6, {	-- 0/1 Zaralek Cavern
						providers = {
							{ "n", 202524 },	-- Bronze Timekeeper
							{ "n", 202676 },	-- Bronze Timekeeper
							{ "n", 202749 },	-- Bronze Timekeeper
							{ "n", 202772 },	-- Bronze Timekeeper
							{ "n", 202795 },	-- Bronze Timekeeper
							{ "n", 202973 },	-- Bronze Timekeeper
						},
						coords = {
							{ 38.6, 60.6, ZARALEK_CAVERN },
							{ 39.0, 49.8, ZARALEK_CAVERN },
							{ 54.4, 23.7, ZARALEK_CAVERN },
							{ 58.7, 45.1, ZARALEK_CAVERN },
							{ 58.0, 57.6, ZARALEK_CAVERN },
							{ 51.2, 46.6, ZARALEK_CAVERN },
						},
					}),
				},
			}),
		},
	}),
});
