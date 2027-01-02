---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(EASTERN_KINGDOMS, SWAMP_OF_SORROWS, {
	lore = "The Swamp of Sorrows is a marshland in southern Eastern Kingdoms filled with green dragons serving Ysera. When the Dark Portal imploded during the Second War, The Black Morass was split in half--the northern part became the Swamp, while the southern half became the barren Blasted Lands.",
	icon = 236845,
	groups = {
		n(ACHIEVEMENTS, {
			ach(782),	-- Explore Swamp of Sorrows
		}),
		explorationHeader({
			exploration(76),	-- Fallow Sanctuary
			exploration(1777),	-- Itharius's Cave
			exploration(1978),	-- Misty Reed Post
			exploration(300),	-- Misty Reed Strand
			exploration(116),	-- Misty Valley
			exploration(74),	-- Pool of Tears
			exploration(1778),	-- Sorrowmurk
			exploration(1780),	-- Splinterspear Junction
			exploration(1797),	-- Stagalbog
			exploration(75),	-- Stonard
			exploration(657),	-- The Harborage
			exploration(1798),	-- The Shifting Mire
		}),
		n(FLIGHT_PATHS, {
			fp(56, {	-- Stonard, Swamp of Sorrows
				cr = 6026,	-- Breyk <Wind Rider Master>
				coords = {
					{ 46.0, 54.6, SWAMP_OF_SORROWS },
				},
				races = HORDE_ONLY,
			}),
		}),
		lockpicking({
			o(179493, {	-- Mossy Footlocker
				coords = {
					{ 69.1, 44.6, SWAMP_OF_SORROWS },
					{ 65.2, 55.8, SWAMP_OF_SORROWS },
					{ 74.0, 60.4, SWAMP_OF_SORROWS },
				},
				requireSkill = LOCKPICKING,
				learnedAt = 175,
			}),
		}),
		n(PROFESSIONS, {
			prof(ALCHEMY, {
				n(1386, {	-- Rogvar <Alchemy Trainer>
					coord = { 49.8, 56.0, SWAMP_OF_SORROWS },
					races = HORDE_ONLY,
					groups = EXPERT_ARTISAN_ALCHEMY,
				}),
			}),
			prof(SKINNING, {
				i(7392, {	-- Green Whelp Scale
					coord = { 15.0, 59.0, SWAMP_OF_SORROWS },
					crs = {
						740,	-- Adolescent Whelp
						741,	-- Dreaming Whelp
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(2801, {	-- A Tale of Sorrow
				allianceQuestData = {
					sourceQuest = 2783,	-- Petty Squabbles (A)
				},
				hordeQuestData = {
					sourceQuest = 2623,	-- The Swamp Talker (H)
				},
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 The Tale of Sorrow
						provider = { "n", 7572 },	-- Fallen Hero of the Horde
					}),
				},
			}),
			applyclassicphase(PHASE_FOUR_SUNKEN_TEMPLE_CLASS_QUESTS, q(8417, {	-- A Troubled Spirit
				allianceQuestData = {
					qgs = {
						7315,	-- Darnath Bladesinger <Warrior Trainer> (Darnassus)
						5113,	-- Kelv Sternhammer <Warrior Trainer> (Ironforge)
						5479,	-- Wu Shen <Warrior Trainer> (Stormwind City)
					},
					coords = {
						{ 58.6, 35.6, DARNASSUS },
						{ 70.6, 90.6, IRONFORGE },
						{ 78.8, 45.6, STORMWIND_CITY },
					},
				},
				hordeQuestData = {
					qgs = {
						3354,	-- Sorek <Warrior Trainer> (Orgrimmar)
						3041,	-- Torm Ragetotem <Warrior Trainer> (Thunder Bluff)
						4593,	-- Christoph Walker <Warrior Trainer> (Undercity)
					},
					coords = {
						{ 80.2, 32.4, ORGRIMMAR },
						{ 57.6, 87.2, THUNDER_BLUFF },
						{ 47.8, 14.8, UNDERCITY },
					},
				},
				classes = { WARRIOR },
				isBreadcrumb = true,
				lvl = 50,
			})),
			q(1428, {	-- Continued Threat
				sourceQuest = 1427,	-- Threat From the Sea
				qg = 5593,	-- Katar
				coord = { 83.8, 80.4, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/10 Marsh Inkspewer
						provider = { "n", 750 },	-- Marsh Inkspewer
					}),
					objective(2, {	-- 0/10 Marsh Flesheater
						provider = { "n", 751 },	-- Marsh Flesheater
					}),
					objective(3, {	-- 0/10 Marsh Oracle
						provider = { "n", 752 },	-- Marsh Oracle
					}),
				},
			}),
			q(1425, {	-- Deliver the Shipment
				sourceQuest = 1398,	-- Driftwood
				qg = 5476,	-- Watcher Biggs
				qi = 6178,	-- Shipment to Nethergarde
				coord = { 26.8, 59.8, SWAMP_OF_SORROWS },
				maps = { BLASTED_LANDS },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(1389, {	-- Draenethyst Crystals
				qg = 1776,	-- Magtoor
				coord = { 26.0, 31.4, SWAMP_OF_SORROWS },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/6 Draenethyst Crystal
						providers = {
							{ "i", 6071 },	-- Draenethyst Crystal
							{ "o", 22550 },	-- Draenethyst Crystals
						},
						coord = { 62.2, 23.5, SWAMP_OF_SORROWS },
					}),
				},
			}),
			q(1398, {	-- Driftwood
				sourceQuest = 1421,	-- The Lost Caravan
				qg = 5476,	-- Watcher Biggs
				coord = { 26.8, 59.8, SWAMP_OF_SORROWS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/8 Sundried Driftwood
						providers = {
							{ "i", 6146 },	-- Sundried Driftwood
							{ "o", 24798 },	-- Sundried Driftwood
						},
						coord = { 93.4, 66.1, SWAMP_OF_SORROWS },
					}),
				},
			}),
			q(1396, {	-- Encroaching Wildlife
				qg = 5476,	-- Watcher Biggs
				coord = { 26.8, 59.8, SWAMP_OF_SORROWS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/8 Young Sawtooth Crocolisk
						provider = { "n", 1084 },	-- Young Sawtooth Crocolisk
					}),
					objective(2, {	-- 0/10 Sorrow Spinner
						provider = { "n", 858 },	-- Sorrow Spinner
					}),
					objective(3, {	-- 0/10 Swamp Jaguar
						provider = { "n", 767 },	-- Swamp Jaguar
					}),
				},
			}),
			q(2784, {	-- Fall From Grace
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 The Tale of Sorrow
						provider = { "n", 7572 },	-- Fallen Hero of the Horde
					}),
				},
			}),
			q(1430, {	-- Fresh Meat
				qg = 5591,	-- Dar
				coord = { 44.8, 57.2, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/10 Monstrous Crawler Leg
						provider = { "i", 6184 },	-- Monstrous Crawler Leg
						cr = 1088,	-- Monstrous Crawler
					}),
					i(9681),	-- Grilled King Crawler Legs
					i(9682),	-- Leather Chef's Belt
				},
			}),
			q(1393, {	-- Galen's Escape
				qg = 5391,	-- Galen Goodward
				provider = { "o", 32569 },	-- Galen's Strongbox
				coords = {
					{ 65.4, 18.1, SWAMP_OF_SORROWS },
					{ 47.9, 39.8, SWAMP_OF_SORROWS },
				},
				lvl = 30,
				groups = {
					objective(1, {	-- Escort Galen out of the Fallow Sanctuary
						provider = { "n", 5391 },	-- Galen Goodward
					}),
					i(6828),	-- Visionary Buckler
				},
			}),
			q(2702, {	-- Heroes of Old (1/2)
				sourceQuest = 2681,	-- The Stones That Bind Us
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				lvl = 45,
			}),
			q(2701, {	-- Heroes of Old (2/2)
				sourceQuest = 2702,	-- Heroes of Old (1/2)
				qg = 7750,	-- Corporal Thund Splithoof
				provider = { "o", 141980 },	-- Spectral Lockbox
				coord = { 33.5, 66.0, SWAMP_OF_SORROWS },
				lvl = 45,
				groups = {
					i(10659),	-- Shard of the Splithooves  / Shard of Afrasa [Original]
				},
			}),
			q(2721, {	-- Kirith
				sourceQuest = 2701,	-- Heroes of Old (2/2)
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				maps = { BLASTED_LANDS },
				lvl = 45,
			}),
			q(698, {	-- Lack of Surplus (1/2)
				qg = 5591,	-- Dar
				coord = { 44.8, 57.2, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/8 Unprepared Sawtooth Flank
						provider = { "i", 6169 },	-- Unprepared Sawtooth Flank
						crs = {
							1082,	-- Sawtooth Crocolisk
							1087,	-- Sawtooth Snapper
						},
					}),
				},
			}),
			q(699, {	-- Lack of Surplus (2/2)
				sourceQuest = 698,	-- Lack of Surplus (1/2)
				qg = 5592,	-- Tok'Kar
				coord = { 81.4, 80.8, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/6 Sawtooth Snapper Claw
						provider = { "i", 6168 },	-- Sawtooth Snapper Claw
						cr = 1087,	-- Sawtooth Snapper
					}),
				},
			}),
			q(1418, {	-- Neeka Bloodscar
				qg = 1442,	-- Helgrum the Swift
				coord = { 47.7, 55.2, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(1392, {	-- Noboru the Cudgel
				qs = 6196,	-- Noboru's Cudgel (QS!)
				cr = 5477,	-- Noboru the Cudgel
				lvl = 29,
			}),
			q(1424, {	-- Pool of Tears (H)
				qg = 1443,	-- Fel'zerul
				coord = { 47.9, 55.0, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Atal'ai Artifact
						providers = {
							{ "i", 6175 },	-- Atal'ai Artifact
							{ "o", 30854 },	-- Atal'ai Artifact
							{ "o", 30855 },	-- Atal'ai Artifact
							{ "o", 30856 },	-- Atal'ai Artifact
						},
						coord = { 65.5, 55.5, SWAMP_OF_SORROWS },
					}),
				},
			}),
			q(1444, {	-- Return to Fel'Zerul
				sourceQuest = 1429,	-- The Atal'ai Exile
				qg = 5598,	-- Atal'ai Exile
				coord = { 33.6, 75.2, THE_HINTERLANDS },
				races = HORDE_ONLY,
				lvl = 38,
			}),
			q(1429, {	-- The Atal'ai Exile
				sourceQuest = 1424,	-- Pool of Tears [Horde]
				qg = 1443,	-- Fel'zerul
				qi = 6193,	-- Bundle of Atal'ai Artifacts
				coord = { 47.9, 55.0, SWAMP_OF_SORROWS },
				maps = { THE_HINTERLANDS },
				races = HORDE_ONLY,
				lvl = 38,
			}),
			q(2744, {	-- The Demon Hunter
				sourceQuest = 2743,	-- The Cover of Darkness
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				maps = { AZSHARA },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1	Conversation with Loramus
						provider = { "n", 7783 },	-- Loramus Thalipedes
					}),
				},
			}),
			q(2621, {	-- The Disgraced One
				sourceQuest = 2784,	-- Fall From Grace
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 45,
			}),
			q(1421, {	-- The Lost Caravan
				sourceQuest = 1396,	-- Encroaching Wildlife
				qg = 5476,	-- Watcher Biggs
				coord = { 26.8, 59.8, SWAMP_OF_SORROWS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Wizards' Reagents
						providers = {
							{ "i", 6170 },	-- Wizards' Reagents
							{ "o", 28024 },	-- Caravan Chest
						},
						coord = { 64.6, 18.4, SWAMP_OF_SORROWS },
					}),
				},
			}),
			q(1423, {	-- The Lost Supplies
				provider = { "o", 28604 },	-- Scattered Crate
				qs = 6172,	-- Lost Supplies (QS!)
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 30,
				groups = {
					i(6827),	-- Box of Supplies
				},
			}),
			q(2622, {	-- The Missing Orders
				sourceQuest = 2621,	-- The Disgraced One
				qg = 7623,	-- Dispatch Commander Ruag
				coord = { 47.8, 55.0, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 45,
			}),
			q(2681, {	-- The Stones That Bind Us
				sourceQuest = 2801,	-- A Tale of Sorrow
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				maps = { BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/9 Servant of Razelikh slain
						providers = {
							{ "n",   7668 },	-- Servant of Razelikh
							{ "o", 141812 },	-- Stone of Binding
						},
						coords = {
							{ 51.8, 56.8, BLASTED_LANDS },
							{ 58.0, 49.8, BLASTED_LANDS },
							{ 63.8, 55.8, BLASTED_LANDS },
						},
					}),
					objective(2, {	-- 0/3 Servant of Grol slain
						providers = {
							{ "n",   7669 },	-- Servant of Grol
							{ "o", 141857 },	-- Stone of Binding
						},
						coords = {
							{ 41.6, 14.2, BLASTED_LANDS },
							{ 49.8, 43.8, BLASTED_LANDS },
						},
					}),
					objective(3, {	-- 0/3 Servant of Allistarj slain
						providers = {
							{ "n",   7670 },	-- Servant of Allistarj
							{ "o", 141858 },	-- Stone of Binding
						},
						coords = {
							{ 64.8, 34.6, BLASTED_LANDS },
							{ 64.0, 40.6, BLASTED_LANDS },
							{ 64.6, 46.6, BLASTED_LANDS },
						},
					}),
					objective(4, {	-- 0/3 Servant of Sevine slain
						providers = {
							{ "n",   7671 },	-- Servant of Sevine
							{ "o", 141859 },	-- Stone of Binding
						},
						coords = {
							{ 38.6, 34.0, BLASTED_LANDS },
							{ 42.8, 41.4, BLASTED_LANDS },
						},
					}),
				},
			}),
			q(2623, {	-- The Swamp Talker
				sourceQuest = 2622,	-- The Missing Orders
				qg = 7643,	-- Bengor
				coord = { 45.0, 57.2, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Warchief's Orders
						provider = { "i", 8463, },	-- Warchief's Orders
						coord = { 63.8, 83.6, SWAMP_OF_SORROWS },
						cr = 950,	-- Swamp Talker
					}),
				},
			}),
			q(1422, {	-- Threat From the Sea (1/3)
				sourceQuest = 699,	-- Lack of Surplus (2/2)
				qg = 5592,	-- Tok'Kar
				coord = { 81.3, 81.0, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 35,
			}),
			q(1426, {	-- Threat From the Sea (2/3)
				sourceQuest = 1422,	-- Threat From the Sea (1/3)
				qg = 5593,	-- Katar
				coord = { 83.8, 80.4, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/10 Marsh Murloc slain
						provider = { "n", 747 },	-- Marsh Murloc
					}),
					objective(2, {	-- 0/10 Marsh Inkspewer slain
						provider = { "n", 750 },	-- Marsh Inkspewer
					}),
					objective(3, {	-- 0/10 Marsh Flesheater slain
						provider = { "n", 751 },	-- Marsh Flesheater
					}),
				},
			}),
			q(1427, {	-- Threat From the Sea (3/3)
				sourceQuest = 1426,	-- Threat From the Sea (2/3)
				qg = 5593,	-- Katar
				coord = { 83.8, 80.4, SWAMP_OF_SORROWS },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					i(9680),	-- Tok'kar's Murloc Shanker
					i(9678),	-- Tok'kar's Murloc Basher
					i(9679),	-- Tok'kar's Murloc Chopper
				},
			}),
			q(3627, {	-- Uniting the Shattered Amulet
				sourceQuest = 3626,	-- Return to the Blasted Lands
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				maps = { BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Amulet of Allistarj
						provider = { "i", 10755 },	-- Amulet of Allistarj
						coord = { 66.8, 29.6, BLASTED_LANDS },
						cr = 7666,	-- Archmage Allistarj
					}),
					objective(2, {	-- 0/1 Amulet of Grol
						provider = { "i", 10753 },	-- Amulet of Grol
						coord = { 43.0, 12.8, BLASTED_LANDS },
						cr = 7665,	-- Grol the Destroyer
					}),
					objective(3, {	-- 0/1 Amulet of Sevine
						provider = { "i", 10754 },	-- Amulet of Sevine
						coord = { 40.6, 30.2, BLASTED_LANDS },
						cr = 7667,	-- Lady Sevine
					}),
				},
			}),
			applyclassicphase(PHASE_FOUR_SUNKEN_TEMPLE_CLASS_QUESTS, q(8424, {	-- War on the Shadowsworn
				sourceQuest = 8423,	-- Warrior Kinship
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				maps = { BLASTED_LANDS },
				classes = { WARRIOR },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Shadowsworn Adept slain
						provider = { "n", 6006 },	-- Shadowsworn Adept
					}),
					objective(2, {	-- 0/10 Shadowsworn Cultist slain
						provider = { "n", 6004 },	-- Shadowsworn Cultist
					}),
					objective(3, {	-- 0/20 Shadowsworn Thug slain
						provider = { "n", 6005 },	-- Shadowsworn Thug
					}),
				},
			})),
			applyclassicphase(PHASE_FOUR_SUNKEN_TEMPLE_CLASS_QUESTS, q(8423, {	-- Warrior Kinship
				sourceQuest = 8417,	-- A Troubled Spirit
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				maps = { BLASTED_LANDS },
				classes = { WARRIOR },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/7 Helboar slain
						provider = { "n", 5993 },	-- Helboar
					}),
				},
			})),
		}),
		n(RARES, {
			applyclassicphase(SOD_PHASE_TWO, n(218931, {	-- Dark Rider
				provider = { "i", 216941 },	-- Ariden's Sigil
				coord = { 69.0, 28.0, SWAMP_OF_SORROWS },
				groups = {
					i(216948),	-- Odd Dalaran Relic
				},
			})),
			n(14446, {	-- Fingat
				coords = {
					{ 66.0, 83.2, SWAMP_OF_SORROWS },
					{ 66.6, 84.2, SWAMP_OF_SORROWS },
					{ 64.2, 91.4, SWAMP_OF_SORROWS },
					{ 61.0, 85.6, SWAMP_OF_SORROWS },
					{ 64.4, 82.6, SWAMP_OF_SORROWS },
				},
			}),
			n(14447, {	-- Gilmorian
				coords = {
					{ 78.0, 5.6, SWAMP_OF_SORROWS },
					{ 90.6, 24.0, SWAMP_OF_SORROWS },
					{ 93.6, 39.6, SWAMP_OF_SORROWS },
					{ 95.2, 51.2, SWAMP_OF_SORROWS },
					{ 93.6, 59.6, SWAMP_OF_SORROWS },
					{ 90.6, 73.2, SWAMP_OF_SORROWS },
					{ 87.0, 80.4, SWAMP_OF_SORROWS },
					{ 85.4, 87.0, SWAMP_OF_SORROWS },
					{ 83.4, 93.6, SWAMP_OF_SORROWS },
				},
			}),
			n(1063, {	-- Jade <Victim of the Nightmare>
				description = [[~L.SPAWNS_OUTSIDE_OF_THE_ENTRANCE_TO_THE_SUNKEN_DESCRIPTION]],
			}),
			n(14445, {	-- Lord Captain Wyrmak / Captain Wyrmak <Victim of the Nightmare> [CATA+]
				coords = {
					{ 63.2, 40.6, SWAMP_OF_SORROWS },
					{ 69.8, 36.0, SWAMP_OF_SORROWS },
					{ 76.8, 39.2, SWAMP_OF_SORROWS },
					{ 79.8, 48.2, SWAMP_OF_SORROWS },
					{ 81.0, 57.8, SWAMP_OF_SORROWS },
					{ 77.2, 65.8, SWAMP_OF_SORROWS },
				},
			}),
			n(763, {	-- Lost One Chieftain
				coords = {
					{ 64.6, 15.8, SWAMP_OF_SORROWS },
					{ 62.6, 21.8, SWAMP_OF_SORROWS },
					{ 63.2, 25.2, SWAMP_OF_SORROWS },
					{ 60.0, 20.2, SWAMP_OF_SORROWS },
				},
			}),
			n(1106, {	-- Lost One Cook
				coords = {
					{ 62.6, 21.6, SWAMP_OF_SORROWS },
					{ 63.0, 26.8, SWAMP_OF_SORROWS },
					{ 67.4, 23.6, SWAMP_OF_SORROWS },
					{ 66.4, 20.4, SWAMP_OF_SORROWS },
				},
			}),
			n(14448, {	-- Molt Thorn
				coords = {
					{ 42.0, 33.6, SWAMP_OF_SORROWS },
					{ 32.4, 32.4, SWAMP_OF_SORROWS },
					{ 22.8, 46.0, SWAMP_OF_SORROWS },
					{ 26.2, 51.6, SWAMP_OF_SORROWS },
					{ 30.8, 49.6, SWAMP_OF_SORROWS },
					{ 35.4, 44.0, SWAMP_OF_SORROWS },
				},
			}),
		}),
		n(TREASURES, {
			applyclassicphase(SOD_PHASE_TWO, o(424265, {	-- Grave
				coord = { 16.7, 53.7, SWAMP_OF_SORROWS },
				timeline = { ADDED_1_15_1 },
				classes = { PRIEST },
				groups = {
					i(215425),	-- Swamp Echo
				},
			})),
		}),
		n(VENDORS, {
			n(989, {	-- Banalash <Trade Supplies>
				coords = {
					{ 44.6, 56.8, SWAMP_OF_SORROWS },
				},
				races = HORDE_ONLY,
				groups = {
					i(11223, {	-- Formula: Enchant Bracer - Dodge (RECIPE!) / Formula: Enchant Bracer - Deflection (RECIPE!)
						isLimited = true,
					}),
					i(12232),	-- Recipe: Carrion Surprise (RECIPE!)
					i(16111),	-- Recipe: Spiced Chili Crab (RECIPE!)
				},
			}),
			n(8176, {	-- Gharash <Blacksmithing Supplies>
				coords = {
					{ 45.6, 51.6, SWAMP_OF_SORROWS },
				},
				races = HORDE_ONLY,
				groups = {
					i(7995, {	-- Plans: Mithril Scale Bracers (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(11874, {	-- Masat T'andr <Superior Leatherworker>
				coords = {
					{ 26.5, 31.4, SWAMP_OF_SORROWS },
				},
				races = ALLIANCE_ONLY,
				groups = {
					i(15726, {	-- Pattern: Green Dragonscale Breastplate (RECIPE!)
						-- The new version (78346) drops in the Sunken Temple
					}),
					i(12253, {	-- Brilliant Red Cloak
						isLimited = true,
					}),
					i(12254, {	-- Well Oiled Cloak
						isLimited = true,
					}),
				},
			}),
			n(8177, {	-- Rartar <Alchemy Supplies>
				coords = {
					{ 45.4, 57.0, SWAMP_OF_SORROWS },
				},
				races = HORDE_ONLY,
				groups = {
					i(9300, {	-- Recipe: Elixir of Demonslaying (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(984, {	-- Thralosh <Cloth & Leather Armor Merchant>
				coords = {
					{ 45.0, 51.6, SWAMP_OF_SORROWS },
				},
				races = HORDE_ONLY,
				groups = {
					i(12256, {	-- Cindercloth Leggings
						isLimited = true,
					}),
					i(12255, {	-- Pale Leggings
						isLimited = true,
					}),
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(11205, {	-- Formula: Enchant Gloves - Advanced Herbalism (RECIPE!)
				crs = {
					1081,	-- Mire Lord
					14448,	-- Molt Thorn
					764,	-- Swampwalker
					765,	-- Swampwalker Elder
					766,	-- Tangled Horror
				},
			}),
			i(5608, {	-- Living Cowl
				crs = {
					14448,	-- Molt Thorn
					766,	-- Tangled Horror
				},
			}),
			i(6172),	-- Lost Supplies
			i(6196, {	-- Noboru's Cudgel
				cr = 5477,	-- Noboru the Cudgel
			}),
			i(8498, {	-- Emerald Whelpling (PET!)
				crs = {
					741,	-- Dreaming Whelp
				},
			}),
			applyclassicphase(SOD_PHASE_TWO, i(213529, {	-- Viscous Venom
				timeline = { ADDED_1_15_1 },
				cr = 769,	-- Deathstrike Tarantula
				classes = { WARRIOR },
			})),
		}),
	},
});
