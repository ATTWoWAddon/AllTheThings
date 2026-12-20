---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(ZANDALAR, NAZMIR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
			lvl = { 50 },
		}, {
			q(51131, {	-- Absolutely Barbaric (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Zal'amak razed
						providers = {
							{ "n", 128721 },	-- Amaki War Slave
							{ "n", 128731 },	-- Amaki Bloodsinger
							{ "n", 128773 },	-- Amaki Bloodsinger
							{ "n", 131658 },	-- Amaki Warrider
							{ "n", 128726 },	-- Amaki War Slave
							{ "n", 128734 },	-- Amaki Guard
							{ "n", 128780 },	-- Battle Crawg
						},
					}),
				},
			}),
			q(50549, {	-- Absolutely Barbaric (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Zal'amak razed
						providers = {
							{ "n", 128721 },	-- Amaki War Slave
							{ "n", 128731 },	-- Amaki Bloodsinger
							{ "n", 128773 },	-- Amaki Bloodsinger
							{ "n", 131658 },	-- Amaki Warrider
							{ "n", 128726 },	-- Amaki War Slave
							{ "n", 128734 },	-- Amaki Guard
							{ "n", 128780 },	-- Battle Crawg
						},
					}),
				},
			}),
			petbattle(q(52803)),	-- Accidental Dread
			q(50718),	-- Agent of Death
			q(50488),	-- Ancient Jawbreaker
			q(54684, {	-- Arcanist Quintril (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Arcanist Quintril slain
						provider = { "n", 148679 },	-- Arcanist Quintril
						coord = { 63.0, 4.0, NAZMIR },
					}),
				},
			}),
			q(51412),	-- Azerite Empowerment
			q(52832),	-- Azerite Empowerment
			q(50570),	-- Azerite Infused Elemental
			q(50564),	-- Azerite Infused Slag
			q(51415),	-- Azerite Madness
			q(51411),	-- Azerite Mining
			q(54664),	-- Azerite Transport
			q(51064),	-- Azerite Wounds
			q(52884),	-- Azerite Wounds
			q(50511),	-- Bajiatha
			q(54533, {	-- Barreling Through (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/12 Forsaken forces slain
						providers = {
							{ "n", 148424 },	-- Wailing Plaguethrower
							{ "n", 148434 },	-- Noxious Blightspreader
							{ "n", 148437 },	-- Entrenched Deathguard
							{ "n", 148438 },	-- Shambling Bilestitch
						},
						coords = {
							{ 68.0, 7.0, NAZMIR },
							{ 67.4, 7.2, NAZMIR },
							{ 68.2, 6.4, NAZMIR },
							{ 68.2, 6.8, NAZMIR },
						},
					}),
				},
			}),
			q(51640),	-- Beachhead
			q(50572, {	-- Bloody Intrusion
				groups = {
					objective(1, {	-- 0/8 Troll Corpses burned
						providers = {
							{ "n", 134304 },	-- Deceased Invader
							{ "n", 134305 },	-- Zandalari Casualty
						},
						coords = {
							{ 45.6, 78.4, NAZMIR },
							{ 45.2, 78.2, NAZMIR },
						},
					}),
					objective(2, {	-- 0/10 Troll Invaders slain
						providers = {
							{ "n", 120606 },	-- Blood Troll Hexxer
							{ "n", 120607 },	-- Blood Troll Brutalizer
							{ "n", 135121 },	-- Blood Troll Brutalizer
						},
						coords = {
							{ 48.6, 79.8, NAZMIR },
							{ 48.2, 78.4, NAZMIR },
						},
					}),
					i(154724),	-- Ceremonial Torch (QI!)
				},
			}),
			q(53292, {	-- Blooming Siren's Sting
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Siren's Sting Gathered
						provider = { "n", 143404 },	-- Blooming Siren's Sting
					}),
				},
			}),
			q(53291, {	-- Blooming Star Moss
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Star Moss Gathered
						provider = { "n", 143403 },	-- Blooming Star Moss
					}),
				},
			}),
			q(54691, {	-- Brewmaster Lin (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Brewmaster Lin slain
						provider = { "n", 148744 },	-- Brewmaster Lin
						coord = { 50.8, 26.4, NAZMIR },
					}),
				},
			}),
			q(51550, {	-- Bubbles and Trouble
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Empowered Worshipper slain
						provider = { "n", 127224 },	-- Empowered Worshipper
						coord = { 30.6, 54.8, NAZMIR },
					}),
					objective(2, {	-- 0/3 Corruption source destroyed
						provider = { "n", 134583 },	-- Corruption Source
					}),
				},
			}),
			q(50648, {	-- Bubbles and Trouble
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Empowered Worshipper slain
						provider = { "n", 127224 },	-- Empowered Worshipper
						coord = { 30.6, 54.8, NAZMIR },
					}),
					objective(2, {	-- 0/3 Corruption source destroyed
						provider = { "n", 134583 },	-- Corruption Source
					}),
				},
			}),
			q(50735, {	-- Burial Detail
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Cracked Vessels purified
						provider = { "n", 134995 },	-- Cracked Vessel
					}),
					objective(2, {	-- 0/8 Craven Spirits slain
						providers = {
							{ "n", 135032 },	-- Sundered Craven
							{ "n", 135054 },	-- Unhinged Craven
						},
						coords = {
							{ 45.0, 48.8, NAZMIR },
							{ 48.4, 45.8, NAZMIR },
						},
					}),
				},
			}),
			q(53323, {	-- Burnished Platinum
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Burnished Platinum
						provider = { "i", 163624 },	-- Burnished Platinum
					}),
				},
			}),
			q(55342, {	-- Calligraphy
				races = HORDE_ONLY,
			}),
			h(q(50665, {	-- Cancel the Blood Troll Apocalypse
				h(ach(13021)),	-- A Most Efficient Apocalypse
			})),
			q(50813, {	-- Cargo Reclamation
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Ransacked Supplies
						providers = {
							{ "i", 158878 },	-- Ransacked Supplies
							{ "o", 282481 },	-- Ransacked Supplies
						},
					}),
					objective(2, {	-- 0/1 Xuxuga the Plunderer slain
						provider = { "n", 135377 },	-- Xuxuga the Plunderer
						coord = { 61.2, 68.8, NAZMIR },
					}),
				},
			}),
			q(50962, {	-- Cargo Reclamation
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Ransacked Supplies
						providers = {
							{ "i", 158878 },	-- Ransacked Supplies
							{ "o", 282481 },	-- Ransacked Supplies
						},
					}),
					objective(2, {	-- 0/1 Xuxuga the Plunderer slain
						provider = { "n", 135377 },	-- Xuxuga the Plunderer
						coord = { 61.2, 68.8, NAZMIR },
					}),
				},
			}),
			q(50568),	-- Chag's Challenge
			q(54699, {	-- Classic Gnomish Engineering (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Skycaptain Thermospark slain
						provider = { "n", 148792 },	-- Skycaptain Thermospark
						coord = { 48.8, 11.8, NAZMIR },
					}),
				},
			}),
			a(q(54512, {	-- Cleansing Tide (Faction Assault WQ)
				a(ach(13426)),	-- Come On and Slam
			})),
			q(50491),	-- Corpse Bringer Yal'kar
			petbattle(q(52779)),	-- Crawg in the Bog
			q(50492),	-- Cursed Chest
			a(q(50899, {	-- Don't Stalk Me, Troll (A)
				groups = {
					a(ach(13026)),	-- 7th Legion Spycatcher
					i(158924),	-- Portable Revealing Occular (QI!)
				},
			})),
			q(50717, {	-- Don't Stalk Me, Troll (H)
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/12 Blood Troll invaders slain
						provider = { "n", 134869 },	-- Blood Troll Cleaver
						coord = { 36.2, 77.2, NAZMIR },
					}),
					objective(3, {	-- 0/1 Blood Troll Stalker slain
						provider = { "n", 134869 },	-- Blood Troll Cleaver
						coord = { 36.2, 77.2, NAZMIR },
					}),
					h(ach(13025)),	-- Zandalari Spycatcher
					i(158324),	-- Talanji's Mojo (QI!)
				},
			}),
			q(51166, {	-- Down to the Roots (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Bloodlasher Seedling destroyed
						providers = {
							{ "n", 133860 },	-- Bloodlasher Seedling
							{ "n", 131596 },	-- Root-Hexxer Ib'aka
						},
						coord = { 48.8, 28.6, NAZMIR },
					}),
				},
			}),
			q(50443, {	-- Down to the Roots (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Bloodlasher Seedling destroyed
						providers = {
							{ "n", 133860 },	-- Bloodlasher Seedling
							{ "n", 131596 },	-- Root-Hexxer Ib'aka
						},
						coord = { 48.8, 28.6, NAZMIR },
					}),
				},
			}),
			q(52007, {	-- Engines of War
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 7th Legion Forces slain
						providers = {
							{ "n", 139317 },	-- 7th Legion Marine
							{ "n", 139495 },	-- 7th Legion Rifleman
							{ "n", 139505 },	-- 7th Legion Engineer
							{ "n", 139565 },	-- 7th Legion Battlemage
						},
						coords = {
							{ 70.6, 15.4, NAZMIR },
							{ 69.6, 17.2, NAZMIR },
							{ 70.8, 14.8, NAZMIR },
							{ 69.2, 15.4, NAZMIR },
						},
					}),
					objective(2, {	-- 0/3 Amphibious Assault Obliterator's destroyed
						provider = { "n", 139316 },	-- Amphibious Assault Obliterator
						coord = { 70.8, 16.8, NAZMIR },
					}),
					objective(3, {	-- 0/1 Captain Quarterflash slain
						provider = { "n", 139510 },	-- Captain Quarterflash <7th Legion>
						coord = { 70.4, 15.4, NAZMIR },
					}),
					i(160988),	-- Goblin Incendiary Rocket Launcher (QI!)
				},
			}),
			q(53290, {	-- Flourishing Riverbud
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Riverbud
						provider = { "i", 163595 },	-- Flourishing Riverbud
					}),
				},
			}),
			q(53289, {	-- Flourishing Sea Stalks
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Sea Stalk
						provider = { "i", 163588 },	-- Flourishing Sea Stalk
					}),
				},
			}),
			q(51172, {	-- Forked Lightning (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Skycaller Gem Chip
						providers = {
							{ "i", 157861 },	-- Skycaller Gem Chip
							{ "o", 271839 },	-- Sethrak Cage
						},
						coords = {
							{ 46.2, 23.3, ZULDAZAR },
							{ 27.4, 38.6, NAZMIR },
							{ 54.8, 40.3, VOLDUN },
						},
						crs = {
							126288,	-- Sethrak Ravager
							126314,	-- Sethrak Warden
							126342,	-- Sethrak Skycaller
							129901,	-- Sethrak Warbringer
						},
					}),
					objective(2, {	-- 0/1 Restored Skycaller Gem
						provider = { "i", 157863 },	-- Restored Skycaller Gem
					}),
				},
			}),
			q(50545, {	-- Forked Lightning (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Skycaller Gem Chip
						providers = {
							{ "i", 157861 },	-- Skycaller Gem Chip
							{ "o", 271839 },	-- Sethrak Cage
						},
						coords = {
							{ 46.2, 23.3, ZULDAZAR },
							{ 27.4, 38.6, NAZMIR },
							{ 54.8, 40.3, VOLDUN },
						},
						crs = {
							126288,	-- Sethrak Ravager
							126314,	-- Sethrak Warden
							126342,	-- Sethrak Skycaller
							129901,	-- Sethrak Warbringer
						},
					}),
					objective(2, {	-- 0/1 Restored Skycaller Gem
						provider = { "i", 157863 },	-- Restored Skycaller Gem
					}),
				},
			}),
			a(q(51127, {	-- Getting Out of Hand (A)
				ach(13023),	-- It's Really Getting Out of Hand
			})),
			h(q(50559, {	-- Getting Out of Hand (H)
				ach(13023),	-- It's Really Getting Out of Hand
			})),
			q(53322, {	-- Gleaming Storm Silver
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Gleaming Storm Silver
						provider = { "i", 163623 },	-- Gleaming Storm Silver
					}),
				},
			}),
			q(50496),	-- Glompmaw
			q(50498),	-- Gutrip
			q(50499),	-- Gwugnug
			q(50695),	-- It's Never Time for Cannibalism
			q(54502, {	-- It's Raining Mana (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Loose Mana absorbed
						providers = {
							{ "n", 148184 },	-- Frenzied Leyfeeder
							{ "n", 148178 },	-- Aberrant Manafiend
							{ "n", 148182 },	-- Shimmering Remnant
						},
						coords = {
							{ 62.6, 8.6, NAZMIR },
							{ 62.4, 7.6, NAZMIR },
							{ 61.8, 7.8, NAZMIR },
						},
					}),
				},
			}),
			q(51546, {	-- It's the Pits (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Bone Raptor slain
						provider = { "n", 130735 },	-- Bone Raptor
						coord = { 24.4, 45.8, NAZMIR },
					}),
					objective(2, {	-- 0/4 Surveyors rescued
						provider = { "n", 139631 },	-- 7th Legion Surveyor
						coord = { 24.6, 50.4, NAZMIR },
					}),
				},
			}),
			q(50689, {	-- It's the Pits (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Bone Raptor slain
						provider = { "n", 130735 },	-- Bone Raptor
						coord = { 24.4, 45.8, NAZMIR },
					}),
					objective(2, {	-- 0/4 Goblin Prospector rescued
						provider = { "n", 134759 },	-- Goblin Prospector
						coord = { 24.6, 50.4, NAZMIR },
					}),
				},
			}),
			q(50502),	-- Jax'teb the Reanimated
			q(50503),	-- Juba the Scarred
			q(50505),	-- Kal'draxa
			q(50506),	-- King Kooba
			q(50497, {	-- Krag'wa's Favor
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Offerings for Krag'wa collected
						provider = { "n", 123121 },	-- Beautiful Glowfly
					}),
					i(151040),	-- Chunky Meat (QI!)
					o(281469, {	-- Raptor's Eggs
						i(157841),	-- Prime Raptor Egg (QI!)
					}),
				},
			}),
			q(50507),	-- Krubbs
			q(54697, {	-- Lightforged Warframe (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lightforged Warframe slain
						provider = { "n", 148779 },	-- Lightforged Warframe
						coord = { 80.6, 15.4, NAZMIR },
					}),
				},
			}),
			q(50509),	-- Lo'kuno
			q(50566),	-- Lost Scroll
			q(53321, {	-- Luminous Monelite
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Luminous Monelite
						provider = { "i", 163609 },	-- Luminous Monelite
					}),
				},
			}),
			q(50517),	-- Mala'kili and Rohnkor
			q(54136, {	-- March on the Marsh (Faction Assault WQ)
				provider = { "n", 135446 },	-- Vindicator Jaelaana <7th Legion Emissary>
				races = ALLIANCE_ONLY,
				groups = {
					objective(5, {	-- 0/100% Enemy forces slain
						providers = {
							{ "n", 148347 },	-- Sub-Saboteur
							{ "n", 148305 },	-- Electrified Jellyfish
							{ "n", 149047 },	-- Depth Charge
						},
						coords = {
							{ 80.2, 4.2, NAZMIR },
							{ 59.4, 4.6, NAZMIR },
							{ 76.6, 3.0, NAZMIR },
						},
					}),
				},
			}),
			petbattle(q(52754, {	-- Marshdwellers
				provider = { "n", 141529 },	-- Lozu
			})),
			q(54267, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 147615 },	-- Captive Tortollan
						{ "n", 147617 },	-- Banners Burned
						{ "n", 144817 },	-- Abyssal Eel
						{ "n", 145495 },	-- Darktide Mrrgl-gurk
						{ "n", 144769 },	-- Darktide Sorceress
						{ "n", 144777 },	-- Darktide Marauder
						{ "n", 144816 },	-- Darktide Slaver
						{ "n", 145299 },	-- Harpoon Launcher
						{ "n", 144770 },	-- Darktide Witch
						{ "n", 144778 },	-- Darktide Champion
						{ "n", 144818 },	-- Darktide Skirmisher
					},
				}),
				a(i(165605)),	-- Azsharan Medallion [A] (QS!)
				h(i(165668)),	-- Azsharan Medallion [H] (QS!)
			}),
			q(54236, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 147326 },	-- Captive Tortollan
						{ "n", 147331 },	-- Banners Burned
						{ "n", 144817 },	-- Abyssal Eel
						{ "n", 145495 },	-- Darktide Mrrgl-gurk
						{ "n", 144769 },	-- Darktide Sorceress
						{ "n", 144777 },	-- Darktide Marauder
						{ "n", 144816 },	-- Darktide Slaver
						{ "n", 145299 },	-- Harpoon Launcher
						{ "n", 144770 },	-- Darktide Witch
						{ "n", 144778 },	-- Darktide Champion
						{ "n", 144818 },	-- Darktide Skirmisher
					},
				}),
				a(i(165605)),	-- Azsharan Medallion [A] (QS!)
				h(i(165668)),	-- Azsharan Medallion [H] (QS!)
			}),
			q(51548, {	-- Nagative Feedback (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Disrupt Naga Encampment
						providers = {
							{ "n", 125393 },	-- Vilescale Guardian
							{ "n", 125392 },	-- Vilescale Mana Taster
							{ "n", 125978 },	-- Frogseeker Slave
							{ "n", 134372 },	-- Empowering Totem
							{ "n", 125437 },	-- Vilescale Monstrosity
							{ "n", 125952 },	-- Frogseeker Hunter
							{ "n", 125366 },	-- Vilescale Poacher
							{ "n", 125300 },	-- Vilescale Poacher
							{ "n", 125363 },	-- Vilescale Mana Drinker
							{ "o", 287159 },	-- Infused Trident Rack
						},
					}),
				},
			}),
			q(50587, {	-- Nagative Feedback (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Disrupt Naga Encampment
						providers = {
							{ "n", 125393 },	-- Vilescale Guardian
							{ "n", 125392 },	-- Vilescale Mana Taster
							{ "n", 125978 },	-- Frogseeker Slave
							{ "n", 134372 },	-- Empowering Totem
							{ "n", 125437 },	-- Vilescale Monstrosity
							{ "n", 125952 },	-- Frogseeker Hunter
							{ "n", 125366 },	-- Vilescale Poacher
							{ "n", 125300 },	-- Vilescale Poacher
							{ "n", 125363 },	-- Vilescale Mana Drinker
							{ "o", 287159 },	-- Infused Trident Rack
						},
					}),
				},
			}),
			q(53293, {	-- Overgrown Anchor Weed
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Overgrown Anchor Weed
						provider = { "i", 163601 },	-- Overgrown Anchor Weed
					}),
				},
			}),
			q(54671),	-- Overgrown Ancient
			q(50510),	-- Overstuffed Saurolisk
			petbattle(q(52799, {	-- Pack Leader
				provider = { "n", 141799 },	-- Grady Prett
			})),
			q(50667),	-- Past Due
			q(51154),	-- Past Due
			q(54680, {	-- Plague Master Herbert (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Plague Master Herbert slain
						provider = { "n", 148674 },	-- Plague Master Herbert
						coord = { 71.2, 18.8, NAZMIR },
					}),
				},
			}),
			q(52006, {	-- Preemptive Assault
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 7th Legion Forces slain
						providers = {
							{ "n", 139317 },	-- 7th Legion Marine
							{ "n", 139495 },	-- 7th Legion Rifleman
							{ "n", 139505 },	-- 7th Legion Engineer
							{ "n", 139565 },	-- 7th Legion Battlemage
						},
						coords = {
							{ 70.6, 15.4, NAZMIR },
							{ 69.6, 17.2, NAZMIR },
							{ 70.8, 14.8, NAZMIR },
							{ 69.2, 15.4, NAZMIR },
						},
					}),
					objective(2, {	-- 0/5 Barricade burned
						provider = { "o", 291215 },	-- Barricade
						coord = { 72.0, 15.0, NAZMIR },
					}),
					objective(3, {	-- 0/1 Houndmaster Leopold slain
						provider = { "n", 139554 },	-- Houndmaster Leopold <7th Legion>
						coord = { 70.4, 15.6, NAZMIR },
					}),
				},
			}),
			q(54693, {	-- Pterror of the Horde (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ptin'go slain
						provider = { "n", 148753 },	-- Ptin'go <Pterror of the Skies>
						coord = { 52.8, 13.4, NAZMIR },
					}),
				},
			}),
			q(50501),	-- Queen Tzxi'kik
			h(q(50786, {	-- Revenge of Krag'wa
				h(ach(13022)),	-- Revenge is Best Served Speedily
			})),
			q(54839, {	-- Rightfully Ours (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Xizz Gutshank slain
						provider = { "n", 149383 },	-- Xizz Gutshank
						coord = { 50.4, 17.2, NAZMIR },
					}),
					objective(2, {	-- 0/1 Alliance Supplies
						providers = {
							{ "i", 166726 },	-- Alliance Supplies
							{ "o", 316978 },	-- Alliance Supplies
						},
						coord = { 50.4, 17.3, NAZMIR },
					}),
				},
			}),
			q(50676),	-- River Toll
			q(54135, {	-- Romp in the Swamp (Faction Assault WQ)
				provider = { "n", 135459 },	-- Provisioner Lija <Talanji's Expedition Emissary>
				races = HORDE_ONLY,
				groups = {
					objective(4, {	-- 0/100% Obliterate Alliance army
						providers = {
							{ "n", 148061 },	-- 7th Legion Swamproller
							{ "n", 148011 },	-- 7th Legion Gyrocopter
							{ "n", 148062 },	-- 7th Legion Mechanostrider
							{ "n", 148063 },	-- 7th Legion Stalwart
							{ "n", 148064 },	-- 7th Legion Arcanist
							{ "n", 148065 },	-- 7th Legion Laborer
							{ "n", 149416 },	-- Baron Cloudsnipe <Ace Fighter Pilot>
						},
					}),
					objective(6, {	-- 0/1 Captain Beamwind slain
						provider = { "n", 148116 },	-- Captain Beamwind <The Stormy Pearl>
						coord = { 86.6, 11.0, NAZMIR },
					}),
				},
			}),
			q(50961, {	-- Save Our Scrolls!
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Intact Tortollan Scroll
						providers = {
							{ "i", 158176 },	-- Intact Tortollan Scroll
							{ "o", 281722 },	-- Grimy Scroll
						},
					}),
				},
			}),
			q(50634, {	-- Save Our Scrolls!
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Intact Tortollan Scroll
						providers = {
							{ "i", 158176 },	-- Intact Tortollan Scroll
							{ "o", 281722 },	-- Grimy Scroll
						},
					}),
				},
			}),
			q(50521, {	-- Scorched Earth
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Dreadtick Latcher Nests destroyed
						provider = { "n", 134065 },	-- Dreadtick Latcher Nest
					}),
					objective(2, {	-- 0/25 Dreadtick Latcher killed
						providers = {
							{ "n", 126749 },	-- Dreadtick Latcher
							{ "n", 134057 },	-- Dreadtick Latcher
						},
						coords = {
							{ 27.4, 80.6, NAZMIR },
							{ 31.0, 76.6, NAZMIR },
						},
					}),
					i(157847),	-- Firestick (QI!)
				},
			}),
			q(51109, {	-- Scorched Earth
				groups = {
					objective(1, {	-- 0/8 Dreadtick Latcher Nests destroyed
						provider = { "n", 134065 },	-- Dreadtick Latcher Nest
					}),
					objective(2, {	-- 0/25 Dreadtick Latcher killed
						providers = {
							{ "n", 126749 },	-- Dreadtick Latcher
							{ "n", 134057 },	-- Dreadtick Latcher
						},
						coords = {
							{ 27.4, 80.6, NAZMIR },
							{ 31.0, 76.6, NAZMIR },
						},
					}),
					i(159745),	-- X-P100D (QI!)
				},
			}),
			q(50512),	-- Scout Skrasniss
			q(53886, {	-- Self Guided Tour (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Use the cargo rope to board the airship
						provider = { "o", 307749 },	-- Cargo Rope
						coord = { 82.9, 23.7, NAZMIR },
					}),
					objective(2, {	-- 0/1 Captain Stonestare slain
						provider = { "n", 146286 },	-- Captain Stonestare <Airship Command>
						coord = { 84.0, 22.2, NAZMIR },
					}),
					objective(3, {	-- 0/1 Elli Sparklighter slain
						provider = { "n", 146289 },	-- Elli Sparklighter <Weapon Specialist>
						coord = { 82.6, 24.2, NAZMIR },
					}),
					objective(4, {	-- 0/6 Nazmir Battleplans
						providers = {
							{ "i", 165011 },	-- Nazmir Battleplans
							{ "o", 310204 },	-- Alliance Strongbox
						},
					}),
				},
			}),
			q(54663, {	-- Shadow Hunter Vol'tris (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Shadow Hunter Vol'tris slain
						provider = { "n", 148637 },	-- Shadow Hunter Vol'tris
						coord = { 52.4, 22.6, NAZMIR },
					}),
				},
			}),
			q(51628),	-- Shell Game
			q(50468, {	-- Shul-Nagruth
				objective(1, {	-- 0/1 Maw of Shul-Nagruth slain
					provider = { "n", 128610 },	-- Maw of Shul-Nagruth
					coord = { 49.8, 67.0, NAZMIR },
				}),
				n(128610, {	-- Maw of Shul-Nagruth
					questID = 50467,
					description = "This rare is only up when its associated world quest is active.",
					coord = { 49.8, 67.0, NAZMIR },
					groups = {
						i(160973),	-- Accursed Tuskwand
					},
				}),
			}),
			q(54707, {	-- Siegeotron (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Siegeotron slain
						provider = { "n", 148842 },	-- Siegeotron
						coord = { 54.2, 7.8, NAZMIR },
					}),
				},
			}),
			a(q(54539, {	-- Skirmish at the Span (Faction Assault WQ)
				pvp(ach(13429)),	-- Azerfighter
			})),
			h(q(54538, {	-- Skirmish at the Span (Faction Assault WQ)
				pvp(ach(13429)),	-- Azerfighter
			})),
			q(50650, {	-- Smashing Zalamar
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Zalamar Disrupted
						providers = {
							{ "n", 126807 },	-- Obedient Drudge
							{ "n", 126931 },	-- Warspawn Rider
							{ "n", 127142 },	-- Zalamar Warrior
							{ "n", 126846 },	-- Warspawn Rider
							{ "n", 127060 },	-- Blood Crawg
							{ "n", 127145 },	-- Zalamar Bloodsinger
							{ "n", 127176 },	-- Crawg Spawnling
							{ "o", 281835 },	-- Repulsive Container
							{ "n", 128071 },	-- Tamed Warspawn
						},
					}),
				},
			}),
			q(52785, {	-- Smashing Zalamar
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Zalamar Disrupted
						providers = {
							{ "n", 126807 },	-- Obedient Drudge
							{ "n", 126931 },	-- Warspawn Rider
							{ "n", 127142 },	-- Zalamar Warrior
							{ "n", 126846 },	-- Warspawn Rider
							{ "n", 127060 },	-- Blood Crawg
							{ "n", 127145 },	-- Zalamar Bloodsinger
							{ "n", 127176 },	-- Crawg Spawnling
							{ "o", 281835 },	-- Repulsive Container
							{ "n", 128071 },	-- Tamed Warspawn
						},
					}),
				},
			}),
			q(54694, {	-- Stormcaller Morka (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Stormcaller Morka slain
						provider = { "n", 148759 },	-- Stormcaller Morka
						coord = { 49.0, 16.2, NAZMIR },
					}),
				},
			}),
			q(52385, {	-- Supplies Needed: Slimy Mackerel
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Slimy Mackerel
						provider = { "i", 152544 },	-- Slimy Mackerel
					}),
				},
			}),
			q(50936, {	-- Survival Strategy
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/30 Saurid Feather
						provider = { "i", 158191 },	-- Saurid Feather
						crs = {
							128585,	-- Shore Saurid
							128616,	-- Shore Saurid Matriarch
						},
					}),
					objective(2, {	-- 0/5 Diremaw Hide
						provider = { "i", 158193 },	-- Diremaw Hide
						cr = 128620,	-- Diremaw
					}),
					objective(3, {	-- 0/3 Pterrordax Wingclaw
						provider = { "i", 158192 },	-- Pterrordax Wingclaw
						crs = {
							128647,	-- Seaspray Hatchling
							128653,	-- Young Seaspray
							128658,	-- Seaspray Pterrordax
						},
					}),
				},
			}),
			q(50660, {	-- Survival Strategy
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/30 Saurid Feather
						provider = { "i", 158191 },	-- Saurid Feather
						crs = {
							128585,	-- Shore Saurid
							128616,	-- Shore Saurid Matriarch
						},
					}),
					objective(2, {	-- 0/5 Diremaw Hide
						provider = { "i", 158193 },	-- Diremaw Hide
						cr = 128620,	-- Diremaw
					}),
					objective(3, {	-- 0/3 Pterrordax Wingclaw
						provider = { "i", 158192 },	-- Pterrordax Wingclaw
						crs = {
							128647,	-- Seaspray Hatchling
							128653,	-- Young Seaspray
							128658,	-- Seaspray Pterrordax
						},
					}),
				},
			}),
			q(50513),	-- Tainted Guardian
			q(54534, {	-- The Blightest Touch (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/12 Alliance invaders slain
						providers = {
							{ "n", 148491 },	-- Verdant Protector
							{ "n", 148511 },	-- Enraged Guardian
							{ "n", 148514 },	-- Blessed Shorestalker
							{ "n", 148504 },	-- Wildgrowth Mender
							{ "n", 148512 },	-- Devout Priestess
							{ "n", 148515 },	-- Vigilant Sentinel
						},
					}),
				},
			}),
			q(55302),	-- The Cycle of Life
			q(50474, {	-- The Other Side
				races = HORDE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/6 Fettered Spirits liberated
						provider = { "n", 133962 },	-- Fettered Spirit
						coord = { 39.4, 54.2, NAZMIR },
					}),
					i(157833),	-- Spirit Essence (QI!)
				},
			}),
			q(50529, {	-- The Spirits Within
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Spirits returned to the Necropolis
						provider = { "n", 134119 },	-- Freed Spirit
					}),
					objective(2, {	-- 0/1 Return Spirits to Bwonsamdi slain
						provider = { "n", 134140 },	-- Return Spirits to Bwonsamdi
					}),
				},
			}),
			q(51856),	-- The Underrot: Rotmaw
			q(54503, {	-- This Gang of Mine (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Cranky repaired
						provider = { "n", 148206 },	-- Crawler Mine "Cranky"
						coord = { 78.2, 21.4, NAZMIR },
					}),
					objective(2, {	-- 0/1 Winona repaired
						provider = { "n", 148217 },	-- Crawler Mine "Winona"
						coord = { 77.4, 18.8, NAZMIR },
					}),
					objective(3, {	-- 0/1 Roscoe repaired
						provider = { "n", 148213 },	-- Crawler Mine "Roscoe"
						coord = { 76.4, 21.6, NAZMIR },
					}),
					objective(4, {	-- 0/1 Killzit repaired
						provider = { "n", 148255 },	-- Crawler Mine "Killzit"
						coord = { 75.0, 23.0, NAZMIR },
					}),
					objective(5, {	-- 0/1 Boomer repaired
						provider = { "n", 148256 },	-- Crawler Mine "Boomer"
						coord = { 77.0, 26.2, NAZMIR },
					}),
					objective(7, {	-- 0/1 Use the Remote Mine Controls
						provider = { "o", 312313 },	-- Remote Mine Controls
						coord = { 76.4, 25.0, NAZMIR },
					}),
					objective(8, {	-- 0/1 Azerite War Machine destroyed
						provider = { "n", 148251 },	-- Azerite War Machine
					}),
					objective(13, {	-- 0/1 Obstacle Gebish
						provider = { "n", 148183 },	-- Gebish Togglebot
						coord = { 81.4, 15.8, NAZMIR },
					}),
				},
			}),
			q(54700),	-- Thomas Vandergrief
			q(50514),	-- Totem Maker Jash'ga
			q(50577, {	-- Unaccounted For
				races = HORDE_ONLY,
				qi = 159761,	-- Grappling Hook (PQI!)
				groups = {
					objective(1, {	-- 0/10 Primal Skyterror slain
						provider = { "n", 126702 },	-- Primal Skyterror
						coord = { 35.8, 85.4, NAZMIR },
					}),
					objective(2, {	-- 0/6 Injured Darkspear Scout rescued
						provider = { "n", 134326 },	-- Darkspear Scout
						coord = { 36.4, 85.2, NAZMIR },
					}),
				},
			}),
			q(51176, {	-- Unaccounted For
				races = ALLIANCE_ONLY,
				qi = 159761,	-- Grappling Hook (PQI!)
				groups = {
					objective(1, {	-- 0/10 Primal Skyterror slain
						provider = { "n", 126702 },	-- Primal Skyterror
						coord = { 35.8, 85.4, NAZMIR },
					}),
					objective(2, {	-- 0/6 Injured Advance Scout rescued
						provider = { "n", 136681 },	-- Advance Scout
						coord = { 34.2, 83.2, NAZMIR },
					}),
				},
			}),
			q(50483),	-- Underlord Xerxiz
			q(54500, {	-- Untapped Potential (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Loose Mana absorbed
						providers = {
							{ "n", 148184 },	-- Frenzied Leyfeeder
							{ "n", 148178 },	-- Aberrant Manafiend
							{ "n", 148182 },	-- Shimmering Remnant
						},
						coords = {
							{ 62.6, 8.6, NAZMIR },
							{ 62.4, 7.6, NAZMIR },
							{ 61.8, 7.8, NAZMIR },
						},
					}),
				},
			}),
			q(50490),	-- Uroku the Bound
			q(50515),	-- Venomjaw
			q(50459),	-- Vugthuth
			q(50516),	-- Wardrummer Zurula
			q(54020, {	-- Wet Work: Gloomwater Span (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with an SI:7 Infiltrator
						provider = { "n", 147369 },	-- SI:7 Infiltrator
						coord = { 69.2, 40.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Target slain
						providers = {
							{ "n", 144791 },	-- Quartermaster Tallybolt
							{ "n", 146943 },	-- Field Marshal Yosk
							{ "n", 147084 },	-- Bryndla Frostbraid
							{ "n", 147250 },	-- Wavebreaker Xiang
							{ "n", 147001 },	-- Knight-Captain Johnny
							{ "n", 147245 },	-- Captain Cracklepants
							{ "n", 147251 },	-- Legate Favre
						},
					}),
				},
			}),
			q(52426, {	-- Work Order: Battle Flag: Phalanx Defense
				requireSkill = TAILORING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Battle Flag: Phalanx Defense
						provider = { "i", 154706 },	-- Battle Flag: Phalanx Defense
					}),
					i(162444),	-- Pattern: Battle Flag: Phalanx Defense [Rank 3] (RECIPE!)
				},
			}),
			q(51009, {	-- Work Order: Calcified Bone
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Calcified Bone
						provider = { "i", 154165 },	-- Calcified Bone
						crs = {
							123096,	-- Frogmarsh Razormaw
							127060,	-- Blood Crawg
							130722,	-- Fenclaw Stalker
						},
					}),
				},
			}),
			q(52396, {	-- Work Order: Contract: Talanji's Expedition
				requireSkill = INSCRIPTION,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Contract: Talanji's Expedition
						provider = { "i", 153665 },	-- Contract: Talanji's Expedition
					}),
					i(162368),	-- Technique: Contract: Talanji's Expedition [Rank 3] (RECIPE!)
				},
			}),
			q(51015, {	-- Work Order: Deep Sea Satin
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Deep Sea Satin
						providers = {
							{ "i", 152577 },	-- Deep Sea Satin
							{ "o", 271667 },	-- Naga Cage
							{ "o", 271839 },	-- Sethrak Cage
							{ "o", 272754 },	-- Frog Container
							{ "o", 276269 },	-- Blood Troll Cage
						},
						coords = {
							{ 80.0, 32.4, NAZMIR },
							{ 27.4, 38.6, NAZMIR },
							{ 81.1, 55.4, NAZMIR },
							{ 32.2, 45.1, NAZMIR },
						},
					}),
				},
			}),
			q(52418, {	-- Work Order: Drums of the Maelstrom
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Drums of the Maelstrom
						provider = { "i", 154167 },	-- Drums of the Maelstrom
					}),
				},
			}),
			q(52360, {	-- Work Order: Enchant Weapon - Coastal Surge
				requireSkill = ENCHANTING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Enchant Weapon - Coastal Surge
						provider = { "i", 153476 },	-- Enchant Weapon - Coastal Surge
					}),
					i(162315),	-- Formula: Enchant Weapon - Coastal Surge [Rank 3] (RECIPE!)
				},
			}),
			q(52361, {	-- Work Order: Enchant Weapon - Torrent of Elements
				requireSkill = ENCHANTING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Enchant Weapon - Torrent of Elements
						provider = { "i", 153479 },	-- Enchant Weapon - Torrent of Elements
					}),
					i(162319),	-- Formula: Enchant Weapon - Torrent of Elements [Rank 3] (RECIPE!)
				},
			}),
			q(52411, {	-- Work Order: Kubiline
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Kubiline
						providers = {
							{ "i", 153702 },	-- Kubiline
							{ "o", 322604 },	-- Precious Geode
							{ "o", 322615 },	-- Precious Geode
							{ "o", 322619 },	-- Precious Geode
							{ "o", 281898 },	-- Dazar's Forgotten Chest
						},
					}),
				},
			}),
			q(51006, {	-- Work Order: Monelite Ore
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Monelite Ore
						provider = { "i", 152512 },	-- Monelite Ore
						crs = {
							136613,	-- Infused Crag
							136614,	-- Infused Bedrock
							136615,	-- Azerite-Infused Elemental
						},
					}),
				},
			}),
			q(52337, {	-- Work Order: Sea Mist Potion
				requireSkill = ALCHEMY,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Sea Mist Potion
						provider = { "i", 152550 },	-- Sea Mist Potion
					}),
					i(162259),	-- Recipe: Sea Mist Potion [Rank 3] (RECIPE!)
				},
			}),
			q(51005, {	-- Work Order: Sea Stalk
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Sea Stalk
						provider = { "i", 152511 },	-- Sea Stalk
					}),
				},
			}),
			q(51012, {	-- Work Order: Shimmerscale
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Shimmerscale
						provider = { "i", 153050 },	-- Shimmerscale
						crs = {
							120593,	-- Nazmani Skyterror
							123096,	-- Frogmarsh Razormaw
							123809,	-- Cinderscale Direhorn
							126689,	-- Sickly Saurid
							126702,	-- Primal Skyterror
							126723,	-- Primal Snapjaw
							127000,	-- Sickly Saurid
							127132,	-- Infected Saurolisk
							127847,	-- Carrion Feeder
							128585,	-- Shore Saurid
							128620,	-- Diremaw
							130722,	-- Fenclaw Stalker
						},
					}),
				},
			}),
			q(51004, {	-- Work Order: Siren's Pollen
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Siren's Pollen
						providers = {
							{ "i", 152509 },	-- Siren's Pollen
							{ "o", 289311 },	-- Explosives
						},
						coord = { 61.9, 33.7, VOLDUN },
						crs = {
							142935,	-- Pollen-Coated Swarmer
							143510,	-- Pollen-Coated Drone
						},
					}),
				},
			}),
			q(52410, {	-- Work Order: Solstone
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Solstone
						providers = {
							{ "i", 153703 },	-- Solstone
							{ "o", 322616 },	-- Precious Geode
							{ "o", 322619 },	-- Precious Geode
							{ "o", 322618 },	-- Precious Geode
						},
					}),
				},
			}),
			q(52372, {	-- Work Order: XA-1000 Surface Skimmer
				requireSkill = ENGINEERING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 XA-1000 Surface Skimmer
						provider = { "i", 153512 },	-- XA-1000 Surface Skimmer
					}),
					i(162339),	-- Schematic: XA-1000 Surface Skimmer [Rank 3] (RECIPE!)
				},
			}),
			q(50489),	-- Xu'ba
			q(50519),	-- Za'amar
			q(50518),	-- Zanxib
			q(50461),	-- Zujothgul
		})),
	},
});

-- root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
-- 	m(ZANDALAR, {
-- 		m(NAZMIR, {
-- 			n(WORLD_QUESTS, {
-- 				q(54325),	-- Completed 54136 without WM
-- 			}),
-- 		}),
-- 	}),
-- }));
