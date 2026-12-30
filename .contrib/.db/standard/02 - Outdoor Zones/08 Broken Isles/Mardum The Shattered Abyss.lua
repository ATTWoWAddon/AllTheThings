---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local MAIEV_UPGRADES_YOUR_UNCOMMON_ILLIDARI_GLAIVES_TO_FEL_DESCRIPTION = createLocalizationString({
	readable = "Maiev upgrades your uncommon Illidari Glaives to Fel-Etched Glaives after this quest is...",
	constant = "MAIEV_UPGRADES_YOUR_UNCOMMON_ILLIDARI_GLAIVES_TO_FEL_DESCRIPTION",
	export = true,
	text = {
		en = "Maiev upgrades your uncommon Illidari Glaives to Fel-Etched Glaives after this quest is completed.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务完成后，玛维会将你的优秀品质伊利达雷战刃升级为邪能蚀刻战刃。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, 672, {	-- Mardum, the Shattered Abyss
	lore = "Mardum, the Shattered Abyss, colloquially known simply as Mardum and originally called the Plane of Banishment, is a prison world that was created by Sargeras prior to his becoming the Fallen Titan to hold all the demons he killed in the Great Dark Beyond. After his decision to destroy all world-souls in the universe, Sargeras shattered Mardum to free the demons that would become his Burning Legion. This is the starting scenario for Demon Hunters.",
	classes = { DEMONHUNTER },
	icon = 236415,	-- Illidan
	maps = {
		673,	-- Cryptic Hollow
		674,	-- Soul Engine
		675,	-- Soul Engine
	},
	groups = {
		explorationHeader({
			visit_exploration(7754,{coord={63.1,51.3,672}}),	-- Cryptic Hollow
			visit_exploration(7741,{coord={22.1,57.8,672}}),	-- Despair Ridge
			visit_exploration(7820,{coord={77.6,48.5,672}}),	-- Forge of Corruption
			visit_exploration(7912,{coord={74.5,35.7,672}}),	-- Foul Creche
			visit_exploration(7712,{coord={56.0,43.3,672}}),	-- Illidari Foothold
			visit_exploration(7713,{coord={51.8,46.1,672}}),	-- Inferno Peak
			visit_exploration(7740,{coord={35.3,73.0,672}}),	-- Molten Shore
			visit_exploration(7742,{coord={39.2,54.7,672}}),	-- Seat of Command
			visit_exploration(7747,{coord={69.1,31.4,672}}),	-- Soul Engine
			visit_exploration(7821,{coord={66.2,51.7,672}}),	-- The Doom Fortress
			visit_exploration(7749,{coord={69.9,44.3,672}}),	-- The Fel Hammer
			visit_exploration(7576,{coord={39.3,57.4,672}}),	-- Twisting Nether
		}),
		n(BONUS_OBJECTIVES, {
			q(39279, {	-- Assault on Mardum
				sourceQuests = { 40077 },	-- The Invasion Begins
				groups = {
					objective(1, {	-- 0/100% Assault the Legion in the lowlands
						providers = {
							{ "n", 93105 },	-- Inquisitor Baleful
							{ "n", 93115 },	-- Foul Felstalker
							{ "n", 94654 },	-- Doomguard Eradicator
							{ "n", 95226 },	-- Anguish Jailer
							{ "n", 102714 },	-- Eredar Summoner
							{ "n", 93112 },	-- Felguard Sentry
							{ "n", 93221 },	-- Doom Commander Beliash
							{ "n", 95046 },	-- Eredar Summoner
							{ "n", 97026 },	-- Wrath Warrior
							{ "n", 96400 },	-- Mo'arg Brute
							{ "o", 244439 },	-- Legion Communicator
						},
					}),
					objective(3, {	-- 0/7 Legion Communicator #2
						provider = { "o", 244440 },	-- Legion Communicator
					}),
					objective(5, {	-- 0/7 Legion Communicator #3
						provider = { "o", 244441 },	-- Legion Communicator
					}),
					objective(7, {	-- 0/20 Fel Spreader Destroyed
						provider = { "n", 97142 },	-- Fel Spreader
					}),
				},
			}),
		}),
		n(QUESTS, {
			q(40077, {	-- The Invasion Begins
				qg = 93011,	-- Kayn Sunfury
				coord = { 22.1, 55.8, 672 },
				groups = {
					objective(1, {	-- 0/15 Demons slain
						providers = {
							{ "n", 98482 },	-- Foul Felstalker
							{ "n", 98484 },	-- Mo'arg Brute
							{ "n", 98497 },	-- Imp Mother
							{ "n", 98483 },	-- Hellish Imp
							{ "n", 98486 },	-- Wrath Warrior
						},
					}),
					objective(2, {	-- 0/1 Change the Legion banner
						provider = { "o", 250560 },	-- Legion Banner
					}),
					i(128953, { races = ALLIANCE_ONLY }),	-- Treads of Illidari Supremacy
					i(133317, { races = HORDE_ONLY }),	-- Treads of Illidari Supremacy
				},
			}),
			q(40378, {	-- Enter the Illidari: Ashtongue
				sourceQuests = { 40077 },	-- The Invasion Begins
				qg = 98229,	-- Kayn Sunfury
				coord = { 28.6, 63.1, 672 },
				groups = {
					objective(4, {	-- 0/1 Find Allari to the southeast
						provider = { "n", 94410 },	-- Allari the Souleater <Illidari>
					}),
					mount(200175, {	-- Felsaber (MOUNT!)
						classes = { DEMONHUNTER },
					}),
				},
			}),
			q(38759, {	-- Set Them Free
				sourceQuests = { 40378 },	-- Enter the Illidari: Ashtongue
				qg = 94410,	-- Allari the Souleater
				coord = { 33.9, 70.0, 672 },
				groups = {
					objective(1, {	-- 0/1 Soulwrought Key
						provider = { "i", 128227 },	-- Soulwrought Key
						cr = 95226,	-- Anguish Jailer
					}),
					objective(2, {	-- 0/1 Belath Dawnblade freed
						provider = { "n", 94400 },	-- Belath Dawnblade <Illidari>
					}),
					objective(3, {	-- 0/1 Cyana Nightglaive freed
						provider = { "n", 94377 },	-- Cyana Nightglaive <Illidari>
					}),
					objective(4, {	-- 0/1 Izal Whitemoon freed
						provider = { "n", 93117 },	-- Izal Whitemoon <Illidari>
					}),
					objective(5, {	-- 0/1 Mannethrel Darkstar freed
						provider = { "n", 93230 },	-- Mannethrel Darkstar <Illidari>
					}),
					i(128952, { races = ALLIANCE_ONLY }),	-- Torment Ender's Chestguard
					i(133312, { races = HORDE_ONLY }),	-- Torment Ender's Chestguard
				},
			}),
			q(39049, {	-- Eye On the Prize
				sourceQuests = { 40378 },	-- Enter the Illidari: Ashtongue
				qg = 94410,	-- Allari the Souleater
				coord = { 33.9, 70.0, 672 },
				groups = {
					objective(2, {	-- 0/1 Colossal Infernal slain
						provider = { "n", 96159 },	-- Colossal Infernal
					}),
				},
			}),
			q(40379, {	-- Enter the Illidari: Coilskar
				sourceQuests = { 40378 },	-- Enter the Illidari: Ashtongue
				qg = 100982,	-- Sevis Brightflame
				coord = { 33.9, 69.9, 672 },
			}),
			q(39050, {	-- Meeting With the Queen
				sourceQuests = {
					40379,	-- Enter the Illidari: Coilskar
					39049,	-- Eye on the Prize
					38759,	-- Set Them Free
				},
				qg = 93759,	-- Jace Darkweaver
				coord = { 38.8, 60.6, 672 },
			}),
			q(38765, {	-- Enter the Illidari: Shivarra
				sourceQuests = { 39050 },	-- Meeting With the Queen
				qg = 93759,	-- Jace Darkweaver
				coord = { 38.8, 60.6, 672 },
				groups = {
					i(128951, { races = ALLIANCE_ONLY }),	-- Leggings of Sacrifice
					i(133316, { races = HORDE_ONLY }),	-- Leggings of Sacrifice
				},
			}),
			q(38766, {	-- Before We're Overrun
				sourceQuests = { 39050 },	-- Meeting With the Queen
				qg = 93759,	-- Jace Darkweaver
				coord = { 38.8, 60.6, 672 },
			}),
			q(38813, {	-- Orders for Your Captains
				sourceQuests = {
					38766,	-- Before We're Overrun
					38765,	-- Enter the Illidari: Shivarra
				},
				qg = 93127,	-- Kayn Sunfury
				coord = { 60.5, 44.7, 672 },
				groups = {
					objective(1, {	-- 0/1 Battlelord Gaardoun briefed
						provider = { "n", 90247 },	-- Battlelord Gaardoun <Ashtongue Captain>
					}),
					objective(2, {	-- 0/1 Lady S'theno briefed
						provider = { "n", 93693 },	-- Lady S'theno <Coilskar Captain>
					}),
					objective(3, {	-- 0/1 Matron Mother Malevolence briefed
						provider = { "n", 94435 },	-- Matron Mother Malevolence <Shivarra Captain>
					}),
				},
			}),
			q(39262, {	-- Give Me Sight Beyond Sight
				sourceQuests = { 38813 },	-- Orders For Your Captains
				qg = 93127,	-- Kayn Sunfury
				coord = { 60.5, 44.7, 672 },
				groups = {
					objective(1, {	-- 0/1 Speak with Jace Darkweaver
						provider = { "n", 96436 },	-- Jace Darkweaver <Illidari>
					}),
				},
			}),
			q(39495, {	-- Hidden No More
				sourceQuests = { 39262 },	-- Give Me Sight Beyond Sight
				qg = 96436,	-- Jace Darkweaver
				coord = { 64.0, 52.3, 672 },
			}),
			q(38727, {	-- Stop the Bombardment
				sourceQuests = { 39495 },	-- Hidden No More
				qg = 93127,	-- Kayn Sunfury
				coord = { 60.5, 44.7, 672 },
				groups = {
					objective(2, {	-- 0/1 Doom Fortress Devastator
						provider = { "n", 96732 },	-- Legion Devastator
					}),
					objective(4, {	-- 0/1 Forge of Corruption Devastator
						provider = { "n", 96731 },	-- Legion Devastator
					}),
					objective(6, {	-- 0/1 Soul Engine Devastator
						provider = { "n", 93762 },	-- Legion Devastator
					}),
				},
			}),
			q(38725, {	-- Into the Foul Creche
				sourceQuests = { 39495 },	-- Hidden No More
				qg = 96655,	-- Allari the Souleater
				coord = { 60.5, 44.6, 672 },
				isBreadcrumb = true,
			}),
			q(38819, {	-- Their Numbers Are Legion
				sourceQuests = { 39495 },	-- Hidden No More
				qg = 96420,	-- Cyana Nightglaive
				coord = { 60.5, 44.8, 672 },
				groups = {
					objective(1, {	-- 0/100% War progress
						provider = { "n", 97382 },	-- Soul Harvester
					}),
					objective(3, {	-- 0/5 Named Bosses
						providers = {
							{ "n", 97057 },	-- Overseer Brutarg
							{ "n", 97058 },	-- Count Nefarious
							{ "n", 97059 },	-- King Voras <Brood Queen Tyranna's Consort>
							{ "n", 97370 },	-- General Volroth
						},
					}),
					objective(5, {	-- 0/40 Doom Fortress Stabilizer
						provider = { "n", 101947 },	-- Doom Fortress Stabilizer
					}),
					objective(7, {	-- 0/40 Normal Mobs
						providers = {
							{ "n", 93716 },	-- Doom Slayer
							{ "n", 97014 },	-- Vile Soulmaster
							{ "n", 97059 },	-- King Voras <Brood Queen Tyranna's Consort>
							{ "n", 99759 },	-- Fiendish Creeper
							{ "n", 96277 },	-- Queen's Centurion
							{ "n", 97034 },	-- Fury Champion
							{ "n", 97370 },	-- General Volroth
							{ "n", 102724 },	-- Vile Soulmaster
							{ "n", 96278 },	-- Burning Soulstalker
							{ "n", 97057 },	-- Overseer Brutarg
							{ "n", 97706 },	-- Fel Weaver
							{ "n", 103432 },	-- Queen's Centurion
						},
					}),
					i(128950, { races = ALLIANCE_ONLY }),	-- Demon-Rend Shoulderblades
					i(133311, { races = HORDE_ONLY }),	-- Demon-Rend Shoulderblades
				},
			}),
			q(40222, {	-- The Imp Mother's Tome
				sourceQuests = {
					39495,	-- Hidden No More
					38725,	-- Into the Foul Creche
				},
				qg = 98711,	-- Kor'vas Bloodthorn
				coord = { 73.1, 33.8, 672 },
				groups = {
					objective(1, {	-- 0/1 Tome of Fel Secrets
						provider = { "i", 129957 },	-- Tome of Fel Secrets
						cr = 98986,	-- Prolifica
					}),
					i(128954, { races = ALLIANCE_ONLY }),	-- Power Handler's Gloves
					i(133314, { races = HORDE_ONLY }),	-- Power Handler's Gloves
				},
			}),
			q(40051, {	-- Fel Secrets
				sourceQuests = { 40222 },	-- The Imp Mother's Tome
				qg = 99045,	-- Kor'vas Bloodthorn
				coord = { 60.5, 44.8, 672 },
			}),
			q(39515, {	-- Vengeance Will Be Mine! [Only if you choose Vengeance Spec]
				sourceQuests = { 40051 },	-- Fel Secrets
				qg = 93127,	-- Kayn Sunfury
				coord = { 60.5, 44.7, 672 },
				groups = {
					objective(1, {	-- 0/1 Allari taught
						provider = { "n", 96655 },	-- Allari the Souleater <Illidari>
					}),
					objective(2, {	-- 0/1 Cyana taught
						provider = { "n", 96420 },	-- Cyana Nightglaive <Illidari>
					}),
					objective(3, {	-- 0/1 Kayn taught
						provider = { "n", 93127 },	-- Kayn Sunfury <Illidari>
					}),
					objective(4, {	-- 0/1 Kor'vas taught
						provider = { "n", 99045 },	-- Kor'vas Bloodthorn <Illidari>
					}),
					objective(5, {	-- 0/1 Mannethrel taught
						provider = { "n", 96652 },	-- Mannethrel Darkstar <Illidari>
					}),
				},
			}),
			q(39516, {	-- Cry Havoc and Let Slip the Illidari! [Only if you choose Havoc Spec]
				sourceQuests = { 40051 },	-- Fel Secrets
				qg = 93127,	-- Kayn Sunfury
				coord = { 60.5, 44.7, 672 },
				groups = {
					objective(1, {	-- 0/1 Allari taught
						provider = { "n", 96655 },	-- Allari the Souleater <Illidari>
					}),
					objective(2, {	-- 0/1 Cyana taught
						provider = { "n", 96420 },	-- Cyana Nightglaive <Illidari>
					}),
					objective(3, {	-- 0/1 Kayn taught
						provider = { "n", 93127 },	-- Kayn Sunfury <Illidari>
					}),
					objective(4, {	-- 0/1 Kor'vas taught
						provider = { "n", 99045 },	-- Kor'vas Bloodthorn <Illidari>
					}),
					objective(5, {	-- 0/1 Mannethrel taught
						provider = { "n", 96652 },	-- Mannethrel Darkstar <Illidari>
					}),
				},
			}),
			q(39663, {	-- On Felbat Wings
				sourceQuests = {
					39516,	-- Cry Havoc and Let Slip the Illidari!
					39515,	-- Vengeance Will Be Mine!
				},
				qg = 93127,	-- Kayn Sunfury
				coord = { 60.5, 44.7, 672 },
			}),
			q(38728, {	-- The Keystone
				sourceQuests = { 39663 },	-- On Felbat Wings
				qg = 97297,	-- Cyana Nightglaive
				coord = { 69.9, 44.2, 672 },
				groups = {
					objective(1, {	-- 0/1 Sargerite Keystone
						provider = { "i", 124672 },	-- Sargerite Keystone
						cr = 93802,	-- Brood Queen Tyranna <Leader of Mardum, the Shattered Abyss>
					}),
					objective(2, {	-- 0/1 Brood Queen Tyranna slain
						provider = { "n", 93802 },	-- Brood Queen Tyranna <Leader of Mardum, the Shattered Abyss>
					}),
					i(128955, { races = ALLIANCE_ONLY }),	-- The Brood Queen's Veil
					i(133310, { races = HORDE_ONLY }),	-- The Brood Queen's Veil
				},
			}),
			q(38729, {	-- Return to the Black Temple
				description = MAIEV_UPGRADES_YOUR_UNCOMMON_ILLIDARI_GLAIVES_TO_FEL_DESCRIPTION,
				sourceQuests = { 38728 },	-- The Keystone
				qg = 97303,	-- Kayn Sunfury
				coord = { 69.8, 37.9, 672 },
				groups = {
					i(132243),	-- Fel-Etched Glaive
					i(128956),	-- Fel-Etched Glaive
				},
			}),
			n(REWARDS, sharedData({
				timeline = { ADDED_10_0_2_LAUNCH },
				filterID = CONSUMABLES,
			}, {
				i(201989),	-- Twisted Heart
			})),
		}),
		n(RARES, {
			n(97058, {	-- Count Nefarious
				questID = 40231,	-- Nefarious Ring
				coord = { 63.7, 23.2, 672 },
				groups = {
					i(128948),	-- Nefarious Ring
				},
			}),
			n(97370, {	-- General Volroth
				questID = 40234,
				coord = { 68.6, 27.5, 672 },
				groups = {
					i(128947, { races = ALLIANCE_ONLY }),	-- Pit Lord's Cuffs
					i(133313, { races = HORDE_ONLY }),	-- Pit Lord's Cuffs
				},
			}),
			n(97059, {	-- King Voras
				questID = 40232,
				coord = { 74.6, 57.5, 672 },
				groups = {
					i(128944),	-- Voras' Silk Drape
				},
			}),
			n(97057, {	-- Overseer Brutarg
				questID = 40233,	-- Brutarg's Sword Tip
				coord = { 81.1, 41.4, 672 },
				groups = {
					i(133580),	-- Brutarg's Sword Tip
				},
			}),
		}),
		n(TREASURES, {
			o(246309, {	-- Small Treasure Chest
				questID = 40797,
				coord = { 23.1, 53.9, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(244689, {	-- Small Treasure Chest
				questID = 39970,
				coord = { 34.9, 70.2, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(244691, {	-- Small Treasure Chest
				questID = 39971,	-- Inquisitor's Menacing Eye
				coord = { 45.0, 77.9, 672 },
				icon = 308482,	-- Grey Treasure Chest
				groups = {
					i(129192),	-- Inquisitor's Menacing Eye
				},
			}),
			o(245316, {	-- Small Treasure Chest
				questID = 40223,
				coord = { 42.2, 49.2, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(246249, {	-- Small Treasure Chest
				questID = 40759,
				coord = { 41.8, 37.6, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(246147, {	-- Small Treasure Chest
				questID = 40743,
				coord = { 51.2, 50.8, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(244694, {	-- Small Treasure Chest
				questID = 39973,	-- Mardum Lord Signet
				coords = {
					{ 64.1, 58.4, 672 },
					{ 54.9, 58.7, 673 },
				},
				icon = 308482,	-- Grey Treasure Chest
				groups = {
					i(128946),	-- Mardum Lord Signet
				},
			}),
			o(244692, {	-- Small Treasure Chest
				questID = 39972,	-- Legion Healthstone
				coords = {
					{ 48.7, 15.6, 673 },
					{ 63.7, 54.3, 672 },
				},
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(244698, {	-- Small Treasure Chest
				questID = 39974,
				coord = { 66.9, 24.0, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(245345, {	-- Small Treasure Chest
				questID = 40338,
				coord = { 76.3, 39.1, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(246269, {	-- Small Treasure Chest
				questID = 40772,
				coords = {
					{ 63.0, 21.0, 672 },
					{ 50.2, 49.8, 675 },
				},
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(244701, {	-- Small Treasure Chest
				questID = 39977,
				coords = {
					{ 70.7, 54.0, 672 },	-- Cave entrance
					{ 74.3, 54.5, 672 },	-- Small Treasure Chest
				},
				icon = 308482,
			}),
			o(244699, {	-- Small Treasure Chest
				questID = 39975,	-- Vile Stalkerskin Pouch [28 Slot Bag]
				coord = { 73.5, 48.9, 672 },
				icon = 308482,	-- Grey Treasure Chest
				groups = {
					i(129195),	-- Vile Stalkerskin Pouch
				},
			}),
			o(245996, {	-- Small Treasure Chest
				questID = 40274,
				coord = { 78.7, 50.5, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(246353, {	-- Small Treasure Chest
				questID = 40820,	-- Legion Healthstone
				coord = { 82.1, 50.4, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
			o(244700, {	-- Small Treasure Chest
				questID = 39976,
				coord = { 69.6, 42.3, 672 },
				icon = 308482,	-- Grey Treasure Chest
			}),
		}),
		n(ZONE_REWARDS, {
			i(129210),	-- Fel Crystal Fragments
			i(129196),	-- Legion Healthstone
			i(132753),	-- Legion Rations
		}),
		m(677, {	-- Vault of the Wardens: Vault of Silence
			icon = 1387709,	-- Wardens Owl
			maps = {
				678,	-- Second Floor
				679,	-- Third Floor
			},
			groups = {
				explorationHeader({
					visit_exploration(7864,{coord={24.4,74.5,679}}),	-- Chamber of Night
					visit_exploration(7870,{coord={34.8,48.5,678}}),	-- Fallen Passage
					visit_exploration(7872,{coord={75.1,36.5,677}}),	-- Illidari Ward
					visit_exploration(7866,{coord={39.1,48.2,678}}),	-- The Demon Ward
					visit_exploration(7865,{coord={24.4,27.8,679}}),	-- The Warden's Court
					visit_exploration(7871,{coord={60.1,36.5,677}}),	-- Tomb of the Penitent
					visit_exploration(7867,{coord={46.8,63.5,678}}),	-- Vault of Ice
					visit_exploration(7869,{coord={46.7,33.8,678}}),	-- Vault of Law
					visit_exploration(7868,{coord={57.0,48.2,678}}),	-- Vault of Mirrors
					visit_exploration(7819,{coord={49.9,72.2,677}}),	-- Vault of the Betrayer
					visit_exploration(7814,{coord={69.6,77.6,679}}),	-- Vault of the Wardens
				}),
				n(BONUS_OBJECTIVES, {
					q(39742, {	-- Vault of the Wardens
						sourceQuests = { 38672 },	-- Breaking Out
						groups = {
							objective(1, {	-- 0/100% Repel the Legion attackers
								providers = {
									{ "n", 92776 },	-- Fel Shocktrooper
									{ "n", 97044 },	-- Inquisitor
									{ "n", 101507 },	-- Wrathguard Legate
									{ "n", 92782 },	-- Savage Felstalker
									{ "n", 97069 },	-- Wrath-Lord Lekos
									{ "n", 101505 },	-- Savage Felstalker
									{ "n", 101508 },	-- Doomguard
									{ "n", 96997 },	-- Kethrazor
									{ "n", 97225 },	-- Wrathguard Legate
									{ "n", 101506 },	-- Fel Shocktrooper
									{ "n", 92990 },	-- Sledge
									{ "n", 96682 },	-- Immolanth
								},
							}),
						},
					}),
				}),
				n(QUESTS, {
					q(38672, {	-- Breaking Out
						sourceQuests = { 38729 },	-- Return to the Black Temple
						qg = 92718,	-- Maiev Shadowsong
						coord = { 80.1, 36.6, 677 },
						groups = {
							objective(1, {	-- 0/1 Altruis freed
								provider = { "n", 92849 },	-- Altruis the Sufferer <Illidari>
							}),
							objective(2, {	-- 0/1 Kayn freed
								provider = { "n", 92848 },	-- Kayn Sunfury <Illidari>
							}),
						},
					}),
					q(38689, {	-- Fel Infusion
						sourceQuests = { 38672 },	-- Breaking Out
						qg = 92986,	-- Altruis the Sufferer
						coord = { 74.4, 37.2, 677 },
					}),
					q(38690, {	-- Rise of the Illidari
						sourceQuests = { 38672 },	-- Breaking Out
						qg = 92980,	-- Kayn Sunfury
						coord = { 74.4, 35.9, 677 },
						groups = {
							objective(1, {	-- 0/8 Imprisoned Illidari freed
								provider = { "n", 96762 },	-- Illidari Prisoner
							}),
							objective(2, {	-- 0/1 Allari the Souleater
								provider = { "n", 97614 },	-- Allari the Souleater <Illidari>
							}),
							objective(3, {	-- 0/1 Kor'vas
								provider = { "n", 97622 },	-- Kor'vas Bloodthorn <Illidari>
							}),
							objective(4, {	-- 0/1 Falara Nightsong
								provider = { "n", 97618 },	-- Falara Nightsong <Illidari>
							}),
							objective(5, {	-- 0/1 Cyana Nightglaive
								provider = { "n", 97616 },	-- Cyana Nightglaive <Illidari>
							}),
							objective(6, {	-- 0/1 Jace Darkweaver
								provider = { "n", 97615 },	-- Jace Darkweaver <Illidari>
							}),
							objective(7, {	-- 0/1 Lyana Darksorrow
								provider = { "n", 97620 },	-- Lyana Darksorrow <Illidari>
							}),
							objective(8, {	-- 0/1 Asha Ravensong
								provider = { "n", 97617 },	-- Asha Ravensong <Illidari>
							}),
							objective(9, {	-- 0/1 Marius Felbane
								provider = { "n", 97619 },	-- Marius Felbane <Illidari>
							}),
						},
					}),
					q(38723, {	-- Stop Gul'dan! [Havoc Version]
						sourceQuests = {
							38689,	-- Fel Infusion
							38690,	-- Rise of the Illidari
						},
						qg = 92718,	-- Maiev Shadowsong
						coord = { 49.4, 49.7, 677 },
					}),
					q(40253, {	-- Stop Gul'dan! [Vengeance Version]
						sourceQuests = {
							38689,	-- Fel Infusion
							38690,	-- Rise of the Illidari
						},
						qg = 92718,	-- Maiev Shadowsong
						coord = { 49.4, 49.7, 677 },
					}),
					q(39682, {	-- Grand Theft Felbat
						sourceQuests = { 38723, 40253 },	-- Stop Gul'dan!
						qg = 96665,	-- Kayn Sunfury
						coord = { 50.8, 72.8, 677 },
						groups = {
							objective(1, {	-- 0/1 Ride a Vampiric Felbat to the Upper Vault
								provider = { "n", 96659 },	-- Vampiric Felbat
							}),
						},
					}),
					q(39683, {	-- Forged in Fire [Havoc Only]
						sourceQuests = { 39682 },	-- Grand Theft Felbat
						qg = 96675,	-- Allari the Souleater
						coord = { 41.0, 47.1, 678 },
					}),
					q(40254, {	-- Forged in Fire [Vengeance Only]
						sourceQuests = { 39682 },	-- Grand Theft Felbat
						qg = 96675,	-- Allari the Souleater
						coord = { 41.0, 47.1, 678 },
					}),
					q(39685, {	-- Frozen in Time
						sourceQuests = { 39682 },	-- Grand Theft Felbat
						qg = 97643,	-- Kor'vas Bloodthorn
						coord = { 41.3, 47.4, 678 },
						groups = {
							objective(1, {	-- 0/1 Eastern Countermeasure activated
								provider = { "n", 99709 },	-- Countermeasures
							}),
							objective(2, {	-- 0/1 Southern Countermeasure activated
								provider = { "n", 99731 },	-- Countermeasures
							}),
							objective(3, {	-- 0/1 Western Countermeasure activated
								provider = { "n", 99732 },	-- Countermeasures
							}),
							i(128949, { races = ALLIANCE_ONLY }),	-- Infernal Firecord Sash
							i(133315, { races = HORDE_ONLY }),	-- Infernal Firecord Sash
						},
					}),
					q(39684, {	-- Beam Me Up
						sourceQuests = { 39682 },	-- Grand Theft Felbat
						qg = 97643,	-- Kor'vas Bloodthorn
						coord = { 41.3, 47.4, 678 },
					}),
					q(39686, {	-- All The Way Up
						sourceQuests = {
							39683,	-- Forged in Fire (Havoc)
							40254,	-- Forged in Fire (Vengeance)
							39684,	-- Beam Me Up
							39685,	-- Frozen in Time
						},
						qg = 96675,	-- Allari the Souleater
						coord = { 41.1, 47.1, 678 },
					}),
					q(40373, {	-- A New Direction
						sourceQuests = { 39686 },	-- All The Way Up
						qg = 97644,	-- Kor'vas Bloodthorn
						coord = { 24.4, 55.8, 679 },
						groups = {
							a(i(138970)),	-- Helm of Reaffirmed Purpose
							h(i(141650)),	-- Helm of Reaffirmed Purpose
						},
					}),
					q(95215, {	-- A New Direction
						sourceQuests = { 39686 },	-- All The Way Up
						qg = 97644,	-- Kor'vas Bloodthorn
						coord = { 24.4, 55.8, 679 },
						timeline = { ADDED_12_0_0 },
						groups = {
							objective(1, {	-- 0/1 Use the Scroll of Reflection to choose between Kayn and Altruis
								provider = { "i", 268551 },	-- Scroll of Reflection
							}),
						},
					}),
					q(39688, {	-- Between Us and Freedom / Nightelf [Havoc]
						sourceQuests = { 40373 },	-- A New Direction
						qg = 97644,	-- Kor'vas Bloodthorn
						coord = { 24.5, 56.2, 679 },	-- Vault of the Wardens
						races = { NIGHTELF },
					}),
					q(40255, {	-- Between Us and Freedom / Night Elf [Vengeance]
						sourceQuests = { 40373 },	-- A New Direction
						qg = 97644,	-- Kor'vas Bloodthorn
						coord = { 24.5, 56.2, 679 },	-- Vault of the Wardens
						races = { NIGHTELF },
					}),
					q(39694, {	-- Between Us and Freedom / Blood Elf [Havoc]
						sourceQuests = { 40373 },	-- A New Direction
						qg = 97644,	-- Kor'vas Bloodthorn
						coord = { 24.5, 56.2, 679 },	-- Vault of the Wardens
						races = { BLOODELF },
					}),
					q(40256, {	-- Between Us and Freedom / Blood Elf [Vengeance]
						sourceQuests = { 40373 },	-- A New Direction
						qg = 97644,	-- Kor'vas Bloodthorn
						coord = { 24.5, 56.2, 679 },	-- Vault of the Wardens
						races = { BLOODELF },
						groups = {
							objective(2, {	-- 0/1 Randall Goldsprocket slain
								provider = { "n", 113812 },	-- Randall Goldsprocket
								coord = { 53.6, 19.8, LEGION_DALARAN },
							}),
						},
					}),
					q(39690, {	-- Illidari, We Are Leaving / Horde
						sourceQuests = { 39694, 40256 },	-- Between Us and Freedom
						qg = 97978,	-- Archmage Khadgar
						races = { BLOODELF },
					}),
					q(39689, {	-- Illidari, We Are Leaving / Alliance
						sourceQuests = { 39688, 40255 },	-- Between Us and Freedom
						qg = 97978,	-- Archmage Khadgar
						races = { NIGHTELF },
					}),
				}),
				n(RARES, {
					n(96997, {	-- Kethrazor
						questID = 40251,	-- Inquisitor's Glowering Eye
						coord = { 49.5, 32.8, 677 },
						groups = {
							i(128945),	-- Inquisitor's Glowering Eye
						},
					}),
					n(97069, {	-- Wrath-Lord Lekos
						questID = 40301,	-- Lekos' Leash
						coord = { 69.1, 27.3, 677 },
						groups = {
							i(128958),	-- Lekos' Leash
						},
					}),
				}),
				n(TREASURES, {
					o(246555, {	-- Small Treasure Chest
						questID = 40909,
						coord = { 58.7, 34.7, 677 },
						icon = 308482,	-- Grey Treasure Chest
					}),
					o(246556, {	-- Small Treasure Chest
						questID = 40910,
						coord = { 47.3, 54.6, 677 },
						icon = 308482,	-- Grey Treasure Chest
					}),
					o(246557, {	-- Small Treasure Chest
						questID = 40911,
						coord = { 32.1, 48.2, 678 },
						icon = 308482,	-- Grey Treasure Chest
					}),
					o(246558, {	-- Small Treasure Chest
						questID = 40912,
						coord = { 41.4, 32.9, 678 },
						icon = 308482,	-- Grey Treasure Chest
					}),
					o(246560, {	-- Small Treasure Chest
						questID = 40914,
						coord = { 41.5, 63.6, 678 },
						icon = 308482,	-- Grey Treasure Chest
					}),
					o(246559, {	-- Small Treasure Chest
						questID = 40913,
						coord = { 57.0, 40.2, 678 },
						icon = 308482,	-- Grey Treasure Chest
					}),
					o(246561, {	-- Small Treasure Chest
						questID = 40915,
						coord = { 24.4, 9.9, 679 },
						icon = 308482,	-- Grey Treasure Chest
					}),
					o(246562, {	-- Small Treasure Chest
						questID = 40916,
						coord = { 23.2, 81.6, 679 },
						icon = 308482,	-- Grey Treasure Chest
					}),
				}),
			},
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(672, {	-- Mardum, the Shattered Abyss
			n(QUESTS, {
				q(40375),	-- A New Direction: Obtained Altruis - chose Altruis during "A New Direction" (questID 40373) in the Vault of the Wardens scenario
				q(40374),	-- A New Direction: Obtained Kayn - chose Kayn during "A New Direction" (questID 40373) in the Vault of the Wardens scenario
				q(40087),	-- Enter the Illidari: Shivarra - Sevis Brightflame Sacrificed Tracking Event
				q(39517),	-- Fel Secrets - Havoc Spec Tracking Event - picked Havoc during "Fel Secrets" (questID 40051)
				q(39518),	-- Fel Secrets - Vengeance Spec Tracking Event - picked Vengeance during "Fel Secrets" (questID 40051)
				q(40076),	-- Start Demon Hunter Tracking - triggers right after creating a demon hunter
				q(40921),	-- Tracking Quest: Bastillax 1 - triggers when Bastillax dialog starts in the Vault of the Wardens scenario
				q(40922),	-- Tracking Quest: Mephistos 2
				q(40923),	-- Tracking Quest: Mephistos 3 - triggers when Bastillax dialog starts when flying to the second floor in the Vault of the Wardens scenario
				q(40924),	-- Tracking Quest: Bastillax 4 - triggers when Bastillax dialog starts at the top of the Vault of the Wardens scenario
				q(40386),	-- Tracking Quest: Khadgar Arrival - escaped the Vault of the Wardens entry scenario
				q(40422),	-- Tracking Quest: VotW Started - triggers when you take the portal to the Black Temple to start the Vault of the Wardens scenario
				q(42181),	-- Triggered after turning in "The Lone Mountain" (questID 39733)
			}),
		}),
	}),
}));
