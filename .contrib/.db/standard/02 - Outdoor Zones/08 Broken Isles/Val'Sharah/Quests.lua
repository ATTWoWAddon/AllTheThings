---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOU_WILL_ONLY_BE_ABLE_TO_PICK_UP_DESCRIPTION = createLocalizationString({
	readable = "You will only be able to pick up one 'Return to the Grove' quest, based on the order in...",
	constant = "YOU_WILL_ONLY_BE_ABLE_TO_PICK_UP_DESCRIPTION",
	export = true,
	text = {
		en = "You will only be able to pick up one 'Return to the Grove' quest, based on the order in which you complete quests. Turning in whichever version you pick up should give you credit for all three.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "根据你完成任务顺序的不同，你只能接取一个“重返林地”任务。无论你接取的是哪个版本，交任务后都应同时计入全部三个任务的进度。",
		-- TODO: tw = "",
	},
});
local YOU_HAVE_TO_KILL_JINIKKI_THE_PUNCTURER_TO_DESCRIPTION = createLocalizationString({
	readable = "You have to kill Jinikki the Puncturer to get this quest.",
	constant = "YOU_HAVE_TO_KILL_JINIKKI_THE_PUNCTURER_TO_DESCRIPTION",
	export = true,
	text = {
		en = "You have to kill Jinikki the Puncturer to get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须击杀穿刺者金妮基才能获得此任务。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, VALSHARAH, {
	timeline = { ADDED_7_0_3_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 10698, {	-- That's Val'sharah Folks!
				------ Prolouge ------
				q(39731, {	-- The Tranquil Forest
					provider = { "n", 93787 },	-- Scouting Map
					maps = CLASS_HALL_MAPS,
					isBreadcrumb = true,
					crs = CLASS_HALL_MISSION_TABLES,
				}),
				q(39861, {	-- Tying Up Loose Ends
					sourceQuests = { 39731 },	-- The Tranquil Forest
					provider = { "n", 91172 },	-- Archmage Khadgar
					coord = { 70.1, 43.7, LEGION_DALARAN },
					isBreadcrumb = true,
				}),
				q(40122, {	-- Cenarius, Keeper of the Grove
					sourceQuests = { 39861 },	-- Tying Up Loose Ends
					provider = { "n", 91462 },	-- Malfurion Stormrage
					coord = { 54.6, 72.8, VALSHARAH },
				}),
				q(38384, {	-- Nature's Call
					sourceQuests = { 40122 },	-- Cenarius, Keeper of the Grove
					provider = { "n", 91109 },	-- Malfurion Stormrage
					coord = { 51.9, 64.1, VALSHARAH },
					groups = {
						i(141618),	-- Life-Giving Berries
						i(141619),	-- Mana-Infused Berries
					},
				}),
				------ Chapter 1 ------
				q(38382, {	-- Archdruid of the Vale
					sourceQuests = { 38384 },	-- Nature's Call
					provider = { "n", 94179 },	-- Aranelle
					coord = { 54.3, 73.4, VALSHARAH },
				}),
				q(39383, {	-- Dishonored
					sourceQuests = { 38382 },	-- Archdruid of the Vale
					provider = { "n", 95395 },	-- Thaon Moonclaw
					coord = { 60.9, 73.3, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Xandris the Dishonored slain
							provider = { "n", 95319 },	-- Xandris the Dishonored
							coord = { 62.8, 71.0, VALSHARAH },
						}),
					},
				}),
				q(39384, {	-- The Corruptor
					sourceQuests = { 39383 },	-- Dishonored
					provider = { "n", 95396 },	-- Thaon Moonclaw
					coord = { 62.8, 71.5, VALSHARAH },
					groups = {
						objective(2, {	-- 0/1 Kagraxxis the Corruptor slain
							provider = { "n", 95320 },	-- Kagraxxis the Corruptor
							coord = { 64.8, 67.0, VALSHARAH },
						}),
					},
				}),
				q(40573, {	-- The Nightmare Lord
					sourceQuests = { 39384 },	-- The Corruptor
					provider = { "n", 91650 },	-- Evelle Nightwhisper
					coord = { 65.1, 67.0, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Evelle released
							provider = { "o", 245676 },	-- Satyr Cage
							coord = { 65.1, 67.0, VALSHARAH },
						}),
						objective(4, {	-- 0/1 Thaon Moonclaw slain
							provider = { "n", 95399 },	-- Thaon Moonclaw <Servant of Xavius>
							coord = { 64.2, 77.4, VALSHARAH },
						}),
						i(130008),	-- Armbands of Unrelenting Anguish
						i(130019),	-- Armplates of Unrelenting Anguish
						i(130000),	-- Bands of Unrelenting Anguish
						i(129992),	-- Cuffs of Unrelenting Anguish
						i(245698, {	-- Kaldorei Stone Fence (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(121643),	-- Thaon's Grief
					},
				}),
				q(38323, {	-- Return to the Grove
					description = YOU_WILL_ONLY_BE_ABLE_TO_PICK_UP_DESCRIPTION,
					sourceQuests = { 40573 },	-- The Nightmare Lord
					provider = { "n", 100573 },	-- Evelle Nightwhisper
					coord = { 62.2, 76.2, VALSHARAH },
				}),
				------ Chapter 2 ------
				q(38142, {	-- Archdruid of the Claw
					sourceQuests = { 38384 },	-- Nature's Call
					provider = { "n", 94179 },	-- Aranelle
					coord = { 54.3, 73.4, VALSHARAH },
				}),
				q(38455, {	-- Frenzied Furbolgs
					sourceQuests = { 38142 },	-- Archdruid of the Claw
					provider = { "n", 73426 },	-- Rylissa Bearsong
					coord = { 49.0, 82.2, VALSHARAH },
					groups = {
						objective(1, {	-- 0/8 Smolderhide furbolg slain
							providers = {
								{ "n", 91288 },	-- Smolderhide Warrior
								{ "n", 93577 },	-- Smolderhide Chanter
								{ "n", 93578 },	-- Smolderhide Hunter
							},
							coords = {
								{ 48.6, 87.0, VALSHARAH },
								{ 47.4, 88.6, VALSHARAH },
								{ 46.6, 86.0, VALSHARAH },
							},
						}),
					},
				}),
				q(38922, {	-- Littlefur
					sourceQuests = { 38142 },	-- Archdruid of the Claw
					provider = { "n", 93890 },	-- Elder Sookh
					coord = { 48.3, 84.5, VALSHARAH },
				}),
				q(38246, {	-- Totemic Call
					sourceQuests = { 38922 },	-- Littlefur
					provider = { "n", 93581 },	-- Littlefur
					coord = { 46.3, 84.6, VALSHARAH },
					groups = {
						i(121599),	-- Nightvale Cord
						i(129987),	-- Nightvale Gloves
						i(121598),	-- Rooksguard Girdle
						i(130014),	-- Rooksguard Grips
						i(121601),	-- Sablehide Belt
						i(129995),	-- Sablehide Handguards
						i(130003),	-- Thornbrace Grips
						i(121600),	-- Thornbrace Waistguard
					},
				}),
				q(38146, {	-- The Chieftain's Beads
					provider = { "i", 128340, },	-- The Chieftain's Beads
					coord = { 48.4, 87.9, VALSHARAH },
					cr = 91318,	-- Chieftain Graw
					groups = {
						objective(1, {	-- 0/1 Chieftain's Beads
							provider = { "i", 128340 },	-- Chieftain's Beads
							coord = { 48.7, 88.4, VALSHARAH },
							cr = 91318,	-- Chieftain Graw
						}),
					},
				}),
				q(38143, {	-- Awakening the Archdruid
					sourceQuests = {
						38455,	-- Frenzied Furbolgs
						38146,	-- The Chieftain's Beads
						38246,	-- Totemic Call
					},
					provider = { "n", 73426 },	-- Rylissa Bearsong
					coord = { 49.0, 82.2, VALSHARAH },
				}),
				q(38145, {	-- Out of the Dream
					sourceQuests = { 38143 },	-- Awakening the Archdruid
					provider = { "n", 91223 },	-- Koda Steelclaw
					coord = { 60.7, 19.1, 643 },	-- Sleeper's Barrow
					groups = {
						objective(1, {	-- 0/8 Druids of the Claw awakened
							provider = { "n", 91043 },	-- Druid of the Claw
							coord = { 48.0, 88.8, VALSHARAH },
						}),
					},
				}),
				q(38144, {	-- The Demons Below
					sourceQuests = { 38143 },	-- Awakening the Archdruid
					provider = { "n", 91223 },	-- Koda Steelclaw
					coord = { 60.7, 19.1, 643 },	-- Sleeper's Barrow
					groups = {
						objective(1, {	-- 0/8 Darkfiend Intruders slain
							providers = {
								{ "n", 91044 },	-- Darkfiend Tormentor
								{ "n", 91645 },	-- Darkfiend Dreamworg
							},
							coords = {
								{ 49.4, 89.4, VALSHARAH },
								{ 49.6, 88.6, VALSHARAH },
							},
						}),
					},
				}),
				q(38147, {	-- Entangled Dreams
					sourceQuests = {
						38145,	-- Out of the Dream
						38144,	-- The Demons Below
					},
					provider = { "n", 91223 },	-- Koda Steelclaw
					coord = { 63.7, 49.9, 643 },	-- Sleeper's Barrow
					groups = {
						objective(2, {	-- 0/1 Morphael slain
							provider = { "n", 91045 },	-- Morphael
							coord = { 49.6, 90.6, VALSHARAH },
						}),
						i(245702, {	-- Kaldorei Wall Shelf (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(121586),	-- Nightvale Cowl
						i(121593),	-- Nightvale Robe
						i(121574),	-- Rooksguard Breastplate
						i(121585),	-- Rooksguard Helmet
						i(121588),	-- Sablehide Hood
						i(121576),	-- Sablehide Vest
						i(121575),	-- Thornbrace Chainmail
						i(121587),	-- Thornbrace Helm
					},
				}),
				q(38148, {	-- Return to the Grove
					description = YOU_WILL_ONLY_BE_ABLE_TO_PICK_UP_DESCRIPTION,
					sourceQuests = { 38147 },	-- Entangled Dreams
					provider = { "n", 91223 },	-- Koda Steelclaw
					coords = {
						{ 48.9, 81.6, VALSHARAH },
						{ 67.2, 27.0, 643 },	-- Sleeper's Barrow
					},
				}),
				------ Chapter 3 ------
				q(38381, {	-- Archdruid of Lore (Non-Druid version)
					sourceQuests = { 38384 },	-- Nature's Call
					provider = { "n", 94179 },	-- Aranelle
					coord = { 54.3, 73.4, VALSHARAH },
					classes = exclude(DRUID, ALL_CLASSES),
				}),
				q(44106, {	-- Archdruid of Lore (Druid version)
					sourceQuests = { 38384 },	-- Nature's Call
					provider = { "n", 94179 },	-- Aranelle
					coord = { 54.3, 73.4, VALSHARAH },
					classes = { DRUID },
				}),
				q(38225, {	-- Death to the Witchmother
					sourceQuests = {
						38381,	-- Archdruid of Lore (Non-Druid)
						44106,	-- Archdruid of Lore (Druid)
					},
					provider = { "n", 91066 },	-- Elothir
					coord = { 48.9, 70.1, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Magula slain
							provider = { "n", 91130 },	-- Magula <Stoneblood Witchmother>
							coord = { 45.6, 77.6, VALSHARAH },
						}),
						i(121646),	-- Witchmother Drape
						i(130021),	-- Swiftfeather Band
					},
				}),
				q(38235, {	-- Solid as a Rock
					sourceQuests = {
						38381,	-- Archdruid of Lore (Non-Druid)
						44106,	-- Archdruid of Lore (Druid)
					},
					provider = { "n", 91066 },	-- Elothir
					coord = { 48.9, 70.1, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Marnor Lorleaf Rescued
							provider = { "n", 93602 },	-- Marnor Lorleaf <Disciple of Elothir>
							coord = { 43.8, 70.0, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Erwind Mistfen Rescued
							provider = { "n", 93640 },	-- Erwind Mistfen <Disciple of Elothir>
							coord = { 46.6, 76.2, VALSHARAH },
						}),
						objective(3, {	-- 0/1 Del'thanar Sagewood Rescued
							provider = { "n", 93644 },	-- Del'thanar Sagewood <Disciple of Elothir>
							coord = { 43.8, 75.2, VALSHARAH },
						}),
					},
				}),
				q(38322, {	-- Return to the Grove
					description = YOU_WILL_ONLY_BE_ABLE_TO_PICK_UP_DESCRIPTION,
					sourceQuests = {
						38225,	-- Death to the Witchmother
						38235,	-- Solid as a Rock
					},
					provider = { "n", 91066 },	-- Elothir
					coord = { 48.8, 70.2, VALSHARAH },
				}),
				------ Chapter 4 ------
				q(38377, {	-- The Emerald Queen
					sourceQuests = {
						38148,	-- Return to the Grove
						38322,	-- Return to the Grove
						38323,	-- Return to the Grove
					},
					provider = { "n", 91109 },	-- Malfurion Stormrage
					coord = { 51.9, 64.1, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Ysera Summoned
							provider = { "n", 92742 },	-- Ysera <The Awakened>
							coord = { 52.4, 63.4, VALSHARAH },
						}),
						i(200669, {	-- Emerald Mace of Dreams
							timeline = { ADDED_10_0_2 },
							classes = { EVOKER },
						}),
						i(141387),	-- Emerald Bloom
						i(132279),	-- Cleansed Shrine Relic
						i(132282),	-- Enchanted Pool Garnet
						i(132303),	-- Enchanted Stoneblood Feather
						i(132297),	-- Everblooming Flower
						i(132286),	-- Felshroom
						i(132287),	-- Firewater Essence
						i(132290),	-- Frozen Moss of the Den
						i(132280),	-- Lost Priestess' Loop
						i(132281),	-- Lunarwing Crystal
						i(132298),	-- Nightmare Cave Moss
						i(132295),	-- Petrified Ancient Bark
						i(132284),	-- Preserved Blood-Stained Claw
						i(132302),	-- Rustling of the Forest
						i(132299),	-- Satyr's Nightmare Fetish
						i(132285),	-- Small Nightmare Totem
						i(132294),	-- Stone of the Dream Den
						i(132288),	-- Trickster's Everburning Flames
						i(132283),	-- Uncorrupted Val Blood
						i(132296),	-- Val'sharah Seed Pods
						i(132289),	-- Vale Shadow Frost
					},
				}),
				q(38641, {	-- The Temple of Elune
					sourceQuests = { 38377 },	-- The Emerald Queen
					provider = { "n", 98584 },	-- Ysera
					coord = { 52.4, 63.6, VALSHARAH },
					groups = { i(127273) },	-- Seal of Ysera (QI!)
				}),
				q(38655, {	-- Root Cause
					sourceQuests = { 38641 },	-- The Temple of Elune
					provider = { "n", 92697 },	-- Isoraen Nightstar
					coord = { 51.4, 56.9, VALSHARAH },
					groups = {
						objective(1, {	-- 0/30 Corrupted Root Sample
							providers = {
								{ "i", 128680 },	-- Corrupted Root Sample
								{ "o", 243952 },	-- Twisted Root
								{ "o", 243953 },	-- Twisted Root
								{ "o", 243954 },	-- Twisted Root
							},
						}),
					},
				}),
				q(38662, {	-- Tears for Fears
					sourceQuests = { 38641 },	-- The Temple of Elune
					provider = { "n", 92680 },	-- Lyanis Moonfall
					coord = { 51.4, 56.9, VALSHARAH },
					groups = {
						i(121651),	-- Darkfiend Dreadbringer Horn
						i(121641),	-- Radiant Charm of Elune
						i(121647),	-- Temple Priestess' Charm
						i(121649),	-- Vibrant Temple Masonry
					},
				}),
				q(38663, {	-- The Die is Cast
					sourceQuests = {
						38655,	-- Root Cause
						38662,	-- Tears for Fears
					},
					provider = { "n", 92680 },	-- Lyanis Moonfall
					coord = { 51.4, 56.9, VALSHARAH },
					groups = {
						i(245700, {	-- Kaldorei Cushioned Seat (DECOR!)
							timeline = { ADDED_11_2_7 }
						}),
					},
				}),
				q(38595, {	-- Malfurion's Fury
					sourceQuests = { 38663 },	-- The Die is Cast
					provider = { "n", 92742 },	-- Ysera
					coord = { 52.2, 63.5, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Ride Ysera to the Nightmare
							provider = { "n", 92748 },	-- Ysera <The Awakened>
						}),
					},
				}),
				q(38582, {	-- To Old Friends
					sourceQuests = { 38595 },	-- Malfurion's Fury
					provider = { "n", 92420 },	-- Ysera
					coord = { 60.7, 61.5, VALSHARAH },
					groups = {
						objective(1, {	-- 0/50 Kill Corrupted Plants
							providers = {
								{ "n", 92321 },	-- Mature Deathblossom
								{ "n", 92332 },	-- Hulking Gnarlvine
								{ "n", 114216 },	-- Shimmering Oleander
								{ "n", 115001 },	-- Hulking Gnarlvine
								{ "n", 92326 },	-- Shimmering Oleander
								{ "n", 92837 },	-- Creeping Deathblossom
								{ "n", 101642 },	-- Mythana's Tentacle
								{ "n", 114217 },	-- Mature Deathblossom
								{ "n", 92328 },	-- Tainted Vine
								{ "n", 92921 },	-- Creeping Deathblossom
								{ "n", 114215 },	-- Tainted Vine
								{ "n", 114219 },	-- Creeping Deathblossom
							},
						}),
						objective(3, {	-- 0/1 Lyrathos Darkgrove slain
							provider = { "n", 92335 },	-- Lyrathos Darkgrove <Portent of the Nightmare>
							coord = { 67.2, 58.0, VALSHARAH },
						}),
						i(129986),	-- Nightvale Footwraps
						i(121596),	-- Nightvale Mantle
						i(121595),	-- Rooksguard Pauldrons
						i(130013),	-- Rooksguard Treads
						i(129994),	-- Sablehide Footwraps
						i(121594),	-- Sablehide Shoulders
						i(130002),	-- Thornbrace Boots
						i(121597),	-- Thornbrace Spaulders
					},
				}),
				q(38753, {	-- The Demon's Trail
					sourceQuests = { 38582 },	-- To Old Friends
					provider = { "n", 92710 },	-- Ysera
					coord = { 65.0, 61.1, VALSHARAH },
				}),
				------ Chapter 5 ------
				q(41056, {	-- Love Lost (Alliance)
					sourceQuests = { 38753 },	-- The Demon's Trail
					provider = { "n", 102938 },	-- Tyrande Whisperwind
					coord = { 67.4, 56.1, VALSHARAH },
					races = ALLIANCE_ONLY,
				}),
				q(41708, {	-- Dark Side of the Moon (Alliance)
					sourceQuests = { 41056 },	-- Love Lost (Alliance)
					provider = { "n", 103022 },	-- Tyrande Whisperwind
					coord = { 69.5, 49.4, VALSHARAH },
					races = ALLIANCE_ONLY,
					groups = {
						objective(2, {	-- 0/1 Guard Tyrande During her Vigil
							provider = { "n", 103022 },	-- Tyrande Whisperwind
							coord = { 69.4, 49.4, VALSHARAH },
						}),
					},
				}),
				q(41054, {	-- Love Lost (Horde)
					sourceQuests = { 38753 },	-- The Demon's Trail
					provider = { "n", 102938 },	-- Tyrande Whisperwind
					coord = { 67.4, 56.1, VALSHARAH },
					races = HORDE_ONLY,
				}),
				q(41890, {	-- Dark Side of the Moon (Horde)
					sourceQuests = { 41054 },	-- Love Lost (Horde)
					provider = { "n", 103022 },	-- Tyrande Whisperwind
					coord = { 69.5, 49.4, VALSHARAH },
					races = HORDE_ONLY,
					groups = {
						objective(2, {	-- 0/1 Guard Tyrande During her Vigil
							provider = { "n", 103022 },	-- Tyrande Whisperwind
							coord = { 69.4, 49.4, VALSHARAH },
						}),
					},
				}),
				q(43576, {	-- Regroup at the Refuge
					sourceQuests = { 41708, 41890 },	-- Dark Side of the Moon (A, H)
					provider = { "n", 104885 },	-- Tyrande Whisperwind
					coord = { 66.8, 50.2, VALSHARAH },
				}),
				q(41724, {	-- Heart of the Nightmare (Alliance)
					sourceQuests = { 43576 },	-- Regroup at the Refuge
					provider = { "n", 103022 },	-- Tyrande Whisperwind
					coord = { 69.4, 49.4, VALSHARAH },
					races = ALLIANCE_ONLY,
				}),
				q(38675, {	-- Heart of the Nightmare (Horde)
					sourceQuests = { 43576 },	-- Regroup at the Refuge
					provider = { "n", 103022 },	-- Tyrande Whisperwind
					coord = { 69.4, 49.4, VALSHARAH },
					races = HORDE_ONLY,
				}),
				q(41893, {	-- Given to Corruption (Alliance)
					sourceQuests = { 41724 },	-- Heart of the Nightmare (Alliance)
					provider = { "n", 92783 },	-- Elothir
					coord = { 66.1, 44.6, VALSHARAH },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Tyrande Whisperwind slain
							provider = { "n", 105022 },	-- Tyrande Whisperwind
						}),
						objective(2, {	-- 0/1 Varethos slain
							provider = { "n", 92989 },	-- Varethos
							coord = { 68.6, 35.2, VALSHARAH },
						}),
					},
				}),
				q(41749, {	-- Given to Corruption (Horde)
					sourceQuests = { 38675 },	-- Heart of the Nightmare (Horde)
					provider = { "n", 92783 },	-- Elothir
					coord = { 66.1, 44.6, VALSHARAH },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Tyrande Whisperwind slain
							provider = { "n", 105022 },	-- Tyrande Whisperwind
						}),
						objective(2, {	-- 0/1 Varethos slain
							provider = { "n", 92989 },	-- Varethos
							coord = { 68.6, 35.2, VALSHARAH },
						}),
					},
				}),
				q(38684, {	-- Reading the Leaves
					sourceQuests = { 41724, 38675 },	-- Heart of the Nightmare (A, H)
					provider = { "n", 92783 },	-- Elothir
					coord = { 66.1, 44.6, VALSHARAH },
					groups = {
						objective(1, {	-- 0/5 Corrupted Petals
							provider = { "i", 136391 },	-- Corrupted Petals
							crs = {
								93155,	-- Tormented Dryad
								97337,	-- Twisted Keeper
								97338,	-- Terrorvine Lasher
							},
						}),
					},
				}),
				q(43702, {	-- Softening the Target
					sourceQuests = {
						41893,	-- Given to Corruption (Alliance)
						41749,	-- Given to Corruption (Horde)
						38684,	-- Reading the Leaves
					},
					provider = { "n", 104728 },	-- Tyrande Whisperwind
					coord = { 66.1, 44.8, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Subdued Nightwing slain
							provider = { "n", 111359 },	-- Subdued Nightwing
							coord = { 66.2, 44.8, VALSHARAH },
						}),
						objective(2, {	-- 0/50 Nightmare Creatures slain
							providers = {
								{ "n", 109926 },	-- Dreamfiend
								{ "n", 109928 },	-- Corruptor's Keeper
								{ "n", 109930 },	-- Writhing Harbinger
								{ "n", 109932 },	-- Defiled Grovewalker
								{ "n", 109960 },	-- Nightmare Imp
								{ "n", 109927 },	-- Dryad of the Broken Dream
								{ "n", 109929 },	-- Creeping Horror
								{ "n", 109931 },	-- Soul Haunt
								{ "n", 109959 },	-- Darkfiend Defiler
							},
						}),
					},
				}),
				q(38687, {	-- Close Enough to Touch (Alliance)
					sourceQuests = { 43702 },	-- Softening the Target
					provider = { "n", 104728 },	-- Tyrande Whisperwind
					coord = { 63.2, 42.1, VALSHARAH },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Follow Tyrande into Shala'nir
							provider = { "n", 104799 },	-- Tyrande Whisperwind
							coord = { 57.8, 38.6, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Search for Malfurion at the Inn
							provider = { "n", 111258 },	-- Malfurion Stormrage
							coord = { 63.0, 36.8, VALSHARAH },
						}),
						objective(3, {	-- 0/1 Search for Malfurion near the Lake
							provider = { "n", 111260 },	-- Malfurion Stormrage
							coord = { 62.4, 33.2, VALSHARAH },
						}),
						objective(4, {	-- 0/1 Search for Malfurion in the Village
							provider = { "n", 111259 },	-- Malfurion Stormrage
							coord = { 59.0, 32.6, VALSHARAH },
						}),
						objective(5, {	-- 0/1 Find Malfurion
							provider = { "n", 104764 },	-- Malfurion Stormrage
							coord = { 56.6, 37.4, VALSHARAH },
						}),
						i(132311),	-- Blossom of Promise
						i(132319),	-- Charred Imp Claw
						i(132314),	-- Desiccated Breeze
						i(132305),	-- Elothir's Sympathy
						i(132322),	-- Lifelink to Elothir
						i(132316),	-- Mana-Fused Seedling
						i(132325),	-- Nightmare Zephyr
						i(132321),	-- Petrified Ancient Branch
						i(132309),	-- Rimed Worldtree Blossom
						i(132317),	-- Sap of the Worldtree
						i(132308),	-- Shaladrassil's Anger
						i(132312),	-- Twisted Nightmare Totem
						i(132310),	-- Uncorrupted Soil
						i(132306),	-- Varethos' Fortitude
						i(132320),	-- Varethos' Frozen Heart
						i(132323),	-- Varethos' Last Breath
					},
				}),
				q(41763, {	-- Close Enough to Touch (Horde)
					sourceQuests = { 43702 },	-- Softening the Target
					provider = { "n", 104728 },	-- Tyrande Whisperwind
					coord = { 63.2, 42.1, VALSHARAH },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Follow Tyrande into Shala'nir
							provider = { "n", 104799 },	-- Tyrande Whisperwind
							coord = { 57.8, 38.6, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Search for Malfurion at the Inn
							provider = { "n", 111203 },	-- Malfurion Stormrage
							coord = { 63.0, 36.8, VALSHARAH },
						}),
						objective(3, {	-- 0/1 Search for Malfurion near the Lake
							provider = { "n", 111198 },	-- Malfurion Stormrage
							coord = { 62.4, 33.2, VALSHARAH },
						}),
						objective(4, {	-- 0/1 Search for Malfurion in the Village
							provider = { "n", 111204 },	-- Malfurion Stormrage
							coord = { 59.0, 32.6, VALSHARAH },
						}),
						objective(5, {	-- 0/1 Find Malfurion
							provider = { "n", 104764 },	-- Malfurion Stormrage
							coord = { 56.6, 37.4, VALSHARAH },
						}),
						i(132311),	-- Blossom of Promise
						i(132319),	-- Charred Imp Claw
						i(132314),	-- Desiccated Breeze
						i(132305),	-- Elothir's Sympathy
						i(132322),	-- Lifelink to Elothir
						i(132316),	-- Mana-Fused Seedling
						i(132325),	-- Nightmare Zephyr
						i(132321),	-- Petrified Ancient Branch
						i(132309),	-- Rimed Worldtree Blossom
						i(132317),	-- Sap of the Worldtree
						i(132308),	-- Shaladrassil's Anger
						i(132312),	-- Twisted Nightmare Totem
						i(132310),	-- Uncorrupted Soil
						i(132306),	-- Varethos' Fortitude
						i(132320),	-- Varethos' Frozen Heart
						i(132323),	-- Varethos' Last Breath
					},
				}),
				q(38743, {	-- The Fate of Val'sharah
					sourceQuests = { 38687, 41763 },	-- Close Enough to Touch (A, H)
					provider = { "n", 104799 },	-- Tyrande Whisperwind
					coord = { 57.8, 38.6, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Speak to Tyrande
							provider = { "n", 104799 },	-- Tyrande Whisperwind
							coord = { 57.8, 38.6, VALSHARAH },
						}),
					},
				}),
				--
				q(40567, {	-- Darkheart Thicket: Enter the Nightmare
					sourceQuests = { 38743 },	-- The Fate of Val'sharah
					provider = { "n", 104921 },	-- Tyrande Whisperwind
					coord = { 53.7, 55.8, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Shade of Xavius Slain
							provider = { "n", 99192 },	-- Shade of Xavius
						}),
						i(141551),	-- Boots of the Receding Nightmare
						i(141548),	-- Footwraps of the Receding Nightmare
						i(141550),	-- Sabatons of the Receding Nightmare
						i(141549),	-- Treads of the Receding Nightmare
					},
				}),
				q(40890, {	-- The Tears of Elune
					icon = 237230,
					sourceQuests = { 38743 },	-- The Fate of Val'Sharah
					provider = { "o", 248534 },	-- The Tears of Elune
					coord = { 53.7, 55.8, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Central Dalaran teleport used
							provider = { "i", 139043 },	-- Tear of Elune
						}),
						i(245739, {	-- Crescent Moon Lamppost (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(130001),	-- Shaladrassil Cuirass
						i(129993),	-- Shaladrassil Tunic
						i(129985),	-- Shaladrassil Vestments
						i(130012),	-- Shaladrassil Chestguard
					},
				}),
				------ Chapter 6 ------
				q(38643, {	-- A Village in Peril
					provider = { "n", 92688 },	-- Darcy Heathrow
					coord = { 54.7, 52.8, VALSHARAH },
					-- unsure why there are two versions of this quest. i picked this version up on my horde priest.
				}),
				q(39149, {	-- A Village in Peril
					provider = { "n", 94594 },	-- Theo the Huntsman
					coord = { 51.3, 51.2, VALSHARAH },
				}),
				q(38646, {	-- A Sight For Sore Eyes
					sourceQuests = { 38643 },	-- A Village in Peril
					provider = { "n", 92618 },	-- Granny Marl
					coord = { 38.9, 61.4, VALSHARAH },
					groups = {
						objective(1, {	-- 0/6 Black Rook Falcons marked
							provider = { "i", 127030 },	-- Granny's Flare Grenades
						}),
					},
				}),
				q(38645, {	-- Children of the Night
					sourceQuests = { 38643 },	-- A Village in Peril
					provider = { "n", 92620 },	-- Commander Jarod Shadowsong
					coord = { 42.4, 58.9, VALSHARAH },
					groups = {
						objective(1, {	-- 0/12 Black Rook enemies
							providers = {
								{ "n", 91847 },	-- Risen Hound
								{ "n", 93966 },	-- Black Rook Outrunner
								{ "n", 94046 },	-- Risen Assassin
								{ "n", 93064 },	-- Black Rook Falcon
								{ "n", 94009 },	-- Black Rook Falcon
								{ "n", 109189 },	-- Captain Tevaris
							},
						}),
					},
				}),
				q(38647, {	-- For the Corn!
					sourceQuests = { 38643 },	-- A Village in Peril
					provider = { "n", 92618 },	-- Granny Marl
					coord = { 38.9, 61.4, VALSHARAH },
					groups = {
						objective(1, {	-- 0/5 Barrel of Corn
							providers = {
								{ "i", 127005 },	-- Barrel of Corn
								{ "o", 242449 },	-- Barrel of Corn
							},
							coords = {
								{ 37.4, 61.8, VALSHARAH },
								{ 38.2, 60.1, VALSHARAH },
								{ 38.3, 61.1, VALSHARAH },
								{ 38.6, 62.5, VALSHARAH },
								{ 38.7, 61.7, VALSHARAH },
								{ 39.5, 62.4, VALSHARAH },
							},
						}),
					},
				}),
				q(39117, {	-- Shriek No More
					sourceQuests = { 38643 },	-- A Village in Peril
					provider = { "n", 94117 },	-- Cecily Radcliffe
					coord = { 37.1, 58.4, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Rotbeak's Head
							provider = { "i", 127411 },	-- Rotbeak's Head
							coord = { 36.0, 57.0, VALSHARAH },
							cr = 94383,	-- Rotbeak
						}),
						i(133812),	-- Recipe: Deep-Fried Mossgill [Rank 1] (RECIPE!)
						i(129168),	-- Band of Sablehide
						i(130009),	-- Bonefeather Talisman
					},
				}),
				q(38644, {	-- The Farmsteads
					sourceQuests = { 38643 },	-- A Village in Peril
					provider = { "n", 92683 },	-- Emmeline
					coord = { 42.2, 59.0, VALSHARAH },
					groups = {
						i(121583),	-- Nightvale Handwraps
						i(129991),	-- Nightvale Waistwrap
						i(130018),	-- Rooksguard Binding
						i(121582),	-- Rooksguard Gauntlets
						i(121581),	-- Sablehide Gloves
						i(129999),	-- Sablehide Waistcord
						i(121584),	-- Thornbrace Gauntlets
						i(130007),	-- Thornbrace Girdle
					},
				}),
				q(38691, {	-- Jarod's Mission
					sourceQuests = {
						39117,	-- Shriek No More (definitely required)
						-- "Shriek No More" was the last quest i turned in from the bradensbrook area, so i'm not sure what else is required.
						-- other quests in the area are as follows — some or all may be required:
						38646,	-- A Sight for Sore Eyes
						38645,	-- Children of the Night
						38647,	-- For the Corn!
						38644,	-- The Farmsteads
					},
					provider = { "n", 92620 },	-- Commander Jarod Shadowsong
					coord = { 42.5, 59.0, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Ride with Jarod Shadowsong
							provider = { "n", 92620 },	-- Commander Jarod Shadowsong
							coord = { 42.4, 59.0, VALSHARAH },
						}),
					},
				}),
				q(38718, {	-- Kur'talos Ravencrest
					sourceQuests = { 38691 },	-- Jarod's Mission
					provider = { "n", 92842 },	-- Commander Jarod Shadowsong
					coord = { 40.8, 53.0, VALSHARAH },
				}),
				q(38714, {	-- Maiev's Trail
					sourceQuests = { 38718 },	-- Kur'talos Ravencrest
					qgs = {
						92850,	-- Commander Jarod Shadowsong
						94977,	-- Commander Jarod Shadowsong
					},
					coord = { 40.7, 53.0, VALSHARAH },
					groups = {
						objective(4, {	-- 0/1 Warden's Glaive
							providers = {
								{ "i", 124412 },	-- Warden's Glaive
								{ "o", 241639 },	-- Warden's Glaive
							},
							coord = { 42.1, 51.5, VALSHARAH },
						}),
						i(129983),	-- Farseeker Drape
						i(121602),	-- Nightvale Wristwraps
						i(121603),	-- Rooksguard Vambraces
						i(121605),	-- Sablehide Armbands
						i(121604),	-- Thornbrace Wristguards
					},
				}),
				q(38715, {	-- The Rook's Guard
					sourceQuests = { 38718 },	-- Kur'talos Ravencrest
					qgs = {
						92850,	-- Commander Jarod Shadowsong
						94977,	-- Commander Jarod Shadowsong
					},
					coord = { 40.7, 53.0, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Starlys Strongbow slain
							provider = { "n", 92963 },	-- Starlys Strongbow <Mistress of the Hunt>
							coord = { 40.0, 52.0, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Kester Farseeker slain
							provider = { "n", 92971 },	-- Kester Farseeker <Captain of the Watch>
							coord = { 41.0, 56.0, VALSHARAH },
						}),
						objective(3, {	-- 0/1 Trelan Shieldbreaker slain
							provider = { "n", 92966 },	-- Trelan Shieldbreaker <Master of the Forge>
							coord = { 42.8, 51.2, VALSHARAH },
						}),
					},
				}),
				q(38717, {	-- Black Rook Prison
					sourceQuests = {
						38714,	-- Maiev's Trail
						38715,	-- The Rook's Guard
					},
					provider = { "n", 92842 },	-- Commander Jarod Shadowsong
					coord = { 43.7, 50.2, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Prison Keys
							provider = { "i", 127863 },	-- Prison Keys
							coord = { 42.2, 46.4, VALSHARAH },
							cr = 92419,	-- Araxxas
						}),
					},
				}),
				q(38724, {	-- Brotherly Love
					sourceQuests = { 38717 },	-- Black Rook Prison
					provider = { "n", 92850 },	-- Commander Jarod Shadowsong
					coord = { 42.3, 81.7, 642 },	-- Darkpens
					classes = exclude(DEMONHUNTER, ALL_CLASSES),
				}),
				q(44457, {	-- Brotherly Love (Demon Hunter)
					sourceQuests = { 38717 },	-- Black Rook Prison
					provider = { "n", 92850 },	-- Commander Jarod Shadowsong
					coord = { 42.3, 81.7, 642 },	-- Darkpens
					classes = { DEMONHUNTER },
				}),
				q(44278, {	-- Illidari Freedom
					sourceQuests = { 38717 },	-- Black Rook Prison
					provider = { "n", 93029 },	-- Arduen Soulblade
					coord = { 42.3, 81.7, 642 },	-- Darkpens
					classes = { DEMONHUNTER },
					groups = {
						objective(1, {	-- 0/1 Sirius Ebonwing found
							provider = { "n", 94974 },	-- Sirius Ebonwing
							coord = { 39.8, 43.4, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Cassiel Nightthorn found
							provider = { "n", 94976 },	-- Cassiel Nightthorn
							coord = { 41.4, 42.6, VALSHARAH },
						}),
						objective(3, {	-- 0/1 Asha Ravensong found
							provider = { "n", 94975 },	-- Asha Ravensong <Illidari>
							coord = { 39.6, 42.8, VALSHARAH },
						}),
					},
				}),
				q(38719, {	-- Illidari Freedom
					sourceQuests = { 38717 },	-- Black Rook Prison
					provider = { "n", 93029 },	-- Arduen Soulblade
					coord = { 42.3, 81.7, 642 },	-- Darkpens
					classes = exclude(DEMONHUNTER, ALL_CLASSES),
					groups = {
						objective(1, {	-- 0/1 Sirius Ebonwing found
							provider = { "n", 94974 },	-- Sirius Ebonwing
							coord = { 39.8, 43.4, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Cassiel Nightthorn found
							provider = { "n", 94976 },	-- Cassiel Nightthorn
							coord = { 41.4, 42.6, VALSHARAH },
						}),
						objective(3, {	-- 0/1 Asha Ravensong found
							provider = { "n", 94975 },	-- Asha Ravensong <Illidari>
							coord = { 39.6, 42.8, VALSHARAH },
						}),
					},
				}),
				q(38721, {	-- Lieutenant of the Tower
					sourceQuests = { 38724 },	-- Brotherly Love
					provider = { "n", 93027 },	-- Maiev Shadowsong
					coord = { 23.3, 42.1, 642 },	-- Darkpens
					groups = {
						objective(1, {	-- 0/1 Lieutenant Desdel Stareye slain
							provider = { "n", 93031 },	-- Lieutenant Desdel Stareye
							coord = { 41.6, 41.4, VALSHARAH },
						}),
						i(200668, {	-- Ravencourt Field Sickle
							timeline = { ADDED_10_0_2 },
							classes = { EVOKER },
						}),
						i(141389),	-- Stareye Gem
						i(132337),	-- Araxxas's Badge
						i(132334),	-- Blessed Cup of the Moon
						i(132339),	-- Death's Chill Mirror Shard
						i(132350),	-- Defiant Frozen Fist
						i(132345),	-- Elune Graced Signet
						i(132338),	-- Everflame Arrowhead
						i(132344),	-- Guile of the Hold's Sky Terrors
						i(132348),	-- Gul'dan's Commission
						i(132349),	-- Inquisitor's Fire-Brand Tip
						i(132341),	-- Nourishmoss
						i(132353),	-- Patch of Risen Saber Pelt
						i(132352),	-- Revitalizing Incense
						i(132340),	-- Rook Fired Ore
						i(132346),	-- Small Highborne Figurine
						i(132351),	-- The Forgemaster's Hammer Head
						i(132347),	-- The Interrogator's Vial
						i(132336),	-- The Jailer's Cat Tail
						i(132335),	-- Tower Magi's Eye
						i(132342),	-- Vial of Dormant Shadowswarm
						i(132355),	-- Wind-Whipped Hold Banner Strip
					},
				}),
			}),
				-- KEK --
				q(39354, {	-- Wisp in the Willows
					sourceQuests = { 38384 },	-- Nature's Call
					provider = { "n", 95202 },	-- Syndrelle
					coord = { 54.3, 68.3, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Bond with the Lost Wisp
							provider = { "n", 110572 },	-- Wisp
							coord = { 54.2, 68.2, VALSHARAH },
						}),
						objective(2, {	-- 0/8 Trees grown
							provider = { "n", 111876 },	-- Budding Tree
						}),
						i(130127),	-- Syndrelle's Favorite Ring
					},
				}),
				q(44825, {	-- Wisp in the Willows
					sourceQuests = { 38384 },	-- Nature's Call
					provider = { "n", 95202 },	-- Syndrelle
					coord = { 54.3, 68.3, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Bond with the Lost Wisp
							provider = { "n", 110572 },	-- Wisp
							coord = { 54.2, 68.2, VALSHARAH },
						}),
						objective(2, {	-- 0/8 Trees grown
							provider = { "n", 111876 },	-- Budding Tree
						}),
						i(130127),	-- Syndrelle's Favorite Ring
					},
				}),
				-- KEK 2
				q(38862, {	-- Thieving Thistleleaf
					qs = 129966,	-- Lunarwing Egg (QS!)
					coord = { 53.7, 82.2, VALSHARAH },
					crs = {
						91472,	-- Thistleleaf Menace
						91474,	-- Thistleleaf Ruffian
						91354,	-- Thistleleaf Ruffian
						93444,	-- Thistleleaf Thorndancer
					},
					groups = {
						objective(1, {	-- 0/5 Lunarwing Egg
							provider = { "i", 123980 },	-- Lunarwing Egg
							crs = {
								91354,	-- Thistleleaf Ruffian
								91472,	-- Thistleleaf Menace
								91474,	-- Thistleleaf Ruffian
								93444,	-- Thistleleaf Thorndancer
							},
						}),
						objective(2, {	-- 0/1 Lunarwing Egg
							provider = { "i", 129966 },	-- Lunarwing Egg
							crs = {
								91354,	-- Thistleleaf Ruffian
								91472,	-- Thistleleaf Menace
								91474,	-- Thistleleaf Ruffian
								93444,	-- Thistleleaf Thorndancer
							},
						}),
					},
				}),
				q(40220, {	-- Thorny Dancing
					provider = { "n", 93600 },	-- Saylanna Riverbreeze
					coord = { 53.8, 79.7, VALSHARAH },
					groups = {
						objective(1, {	-- 0/3 Thistleleaf Thorndancer slain
							provider = { "n", 93444 },	-- Thistleleaf Thorndancer
							coord = { 53.2, 84.8, VALSHARAH },
						}),
					},
				}),
				-- KEK 3
				q(42883, {	-- All Grell Broke Loose
					provider = { "n", 109631 },	-- Old Grizzleback
					coord = { 66.6, 77.1, VALSHARAH },
					groups = {
						objective(1, {	-- 0/8 Wildeyed Undergrell slain
							provider = { "n", 109045 },	-- Wildeyed Undergrell
							coord = { 68.4, 72.6, VALSHARAH },
						}),
					},
				}),
				q(42884, {	-- Grassroots Effort
					provider = { "n", 109631 },	-- Old Grizzleback
					coord = { 66.6, 77.1, VALSHARAH },
					qi = 138815,	-- Old Grizzleback's Staff (PQI!)
					groups = {
						objective(1, {	-- 0/5 Snarled Bramble disentangled
							provider = { "n", 109182 },	-- Snarled Bramble
						}),
					},
				}),
				q(42865, {	-- Grell to Pay
					provider = { "n", 109631 },	-- Old Grizzleback
					coord = { 66.6, 77.1, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Enderkind slain
							provider = { "n", 109073 },	-- Enderkind
							coord = { 68.0, 71.8, VALSHARAH },
						}),
					},
				}),
				q(42857, {	-- Moist Around the Hedges
					provider = { "o", 251425 },	-- Moist Grizzlecomb
					coord = { 66.8, 75.7, VALSHARAH },
					groups = {
						objective(1, {	-- 0/5 Moist Grizzlecomb
							providers = {
								{ "i", 138788 },	-- Moist Grizzlecomb
								{ "o", 251419 },	-- Moist Grizzlecomb
							},
							coords = {
								{ 66.0, 71.2, VALSHARAH },
								{ 66.4, 73.4, VALSHARAH },
								{ 67.1, 72.9, VALSHARAH },
								{ 67.2, 75.1, VALSHARAH },
								{ 67.3, 74.1, VALSHARAH },
								{ 67.8, 71.4, VALSHARAH },
								{ 68.4, 71.6, VALSHARAH },
								{ 68.4, 73.3, VALSHARAH },
								{ 68.5, 72.3, VALSHARAH },
								{ 68.5, 74.3, VALSHARAH },
							},
						}),
					},
				}),
				-- KEK 4
				q(40221, {	-- Spread Your Lunarwings and Fly
					provider = { "n", 93600 },	-- Saylanna Riverbreeze
					coord = { 53.8, 79.7, VALSHARAH },
					groups = {
						i(121590),	-- Nightvale Leggings
						i(121578),	-- Nightvale Sandals
						i(121589),	-- Rooksguard Legguards
						i(121577),	-- Rooksguard Warboots
						i(121580),	-- Sablehide Boots
						i(121592),	-- Sablehide Breeches
						i(121591),	-- Thornbrace Leggings
						i(121579),	-- Thornbrace Sabatons
					},
				}),
				-- KEK 5
				q(42750, {	-- Dreamcatcher
					sourceQuests = { 42748 },	-- Emerald Sisters (must be on quest)
					provider = { "n", 108358 },	-- Leirana
					coord = { 59.4, 81.9, VALSHARAH },
					qi = 138433,	-- Leirana's Dreamcatcher (PQI!)
					groups = {
						objective(1, {	-- 0/1 Shriektalon Totem siphoned
							provider = { "n", 108712 },	-- Shriektalon Totem
						}),
						objective(2, {	-- 0/1 Fearfeather Totem siphoned
							provider = { "n", 108684 },	-- Fearfeather Totem
						}),
						objective(3, {	-- 0/1 Reaverbeak Totem siphoned
							provider = { "n", 108713 },	-- Reaverbeak Totem
						}),
					},
				}),
				q(42748, {	-- Emerald Sisters
					provider = { "n", 108304 },	-- Guviena Bladesong
					coord = { 59.4, 84.1, VALSHARAH },
					groups = {
						objective(1, {	-- 0/6 Sister of the Moon saved
							provider = { "n", 108600 },	-- Sister of the Moon
							coord = { 59.6, 82.2, VALSHARAH },
						}),
					},
				}),
				q(42747, {	-- Where the Wildkin Are
					provider = { "n", 108304 },	-- Guviena Bladesong
					coord = { 59.4, 84.1, VALSHARAH },
					groups = {
						objective(1, {	-- 0/10 Owlbeast slain
							providers = {
								{ "n", 108259 },	-- Moonlost Owlbeast
								{ "n", 108675 },	-- Mooncrazed Owlbeast
							},
							coord = { 58.8, 81.0, VALSHARAH },
						}),
						objective(2, {	-- 0/8 Undulating Boneslime slain
							provider = { "n", 108327 },	-- Undulating Boneslime
							coord = { 60.2, 84.8, VALSHARAH },
						}),
					},
				}),
				q(42786, {	-- Grotesque Remains
					qs = 138441,	-- Grotesque Remains (QS!)
					cr = 108327,	-- Undulating Boneslime
					-- Not sure if you have to be on Where the Wildkin Are and/or Emerald Sisters to pick up this quest.
				}),
				q(42751, {	-- Moon Reaver
					sourceQuests = {
						42750,	-- Dreamcatcher
						42748,	-- Emerald Sisters
						42747,	-- Where the Wildkin Are
					},
					provider = { "n", 108304 },	-- Guviena Bladesong
					coord = { 59.4, 84.2, VALSHARAH },
					groups = {
						objective(1, {	-- 0/1 Boneflux slain
							provider = { "n", 108641 },	-- Boneflux
							coord = { 60.2, 82.8, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Keeper Remulos freed
							provider = { "n", 108642 },	-- Keeper Remulos
							coord = { 60.2, 82.6, VALSHARAH },
						}),
						i(245258, {	-- Val'sharah Bookcase (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
					},
				}),
				-- Andutalah Side Quests --
				q(38671, {	-- Lost in Retreat
					sourceQuests = { 41054 },	-- Love Lost
					provider = { "n", 94863 },	-- Mender Onelle
					coord = { 69.5, 49.4, VALSHARAH },
					groups = {
						objective(1, {	-- 0/5 Shadowfen Heirlooms
							providers = {
								{ "i", 136272 },	-- Shadowfen Heirlooms
								{ "o", 248416 },	-- Shadowfen Heirlooms
							},
							coords = {
								{ 65.1, 51.2, VALSHARAH },
								{ 65.5, 50.3, VALSHARAH },
								{ 65.8, 53.8, VALSHARAH },
								{ 65.9, 51.0, VALSHARAH },
								{ 66.6, 50.0, VALSHARAH },
								{ 66.8, 53.5, VALSHARAH },
								{ 67.3, 51.5, VALSHARAH },
								{ 67.5, 53.4, VALSHARAH },
							},
						}),
					},
				}),
				q(41707, {	-- Wormtalon Wreckage
					sourceQuests = { 41054 },	-- Love Lost
					provider = { "n", 95117 },	-- Aldos Duskwing
					coord = { 69.5, 49.4, VALSHARAH },
					groups = {
						objective(1, {	-- 0/15 Wormtalon Harpy Slain
							providers = {
								{ "n", 95138 },	-- Wormtalon Witch
								{ "n", 104644 },	-- Wormtalon Witch
								{ "n", 95152 },	-- Wormtalon Huntress
								{ "n", 104643 },	-- Wormtalon Huntress
								{ "n", 104646 },	-- Wormtalon Matriarch
							},
						}),
					},
				}),
				q(38889, {	-- Adopting the Adorable
					description = YOU_HAVE_TO_KILL_JINIKKI_THE_PUNCTURER_TO_DESCRIPTION,
					qg = 93677,	-- Shivering Ashmaw Cub
					coord = { 53.1, 87.9, VALSHARAH },	-- cave entrance
					crs = { 93686 },	-- Jinikki the Puncturer
					groups = { i(128690) },	-- Ashmaw Cub (PET!)
				}),
				-- APPEARANCE --
				q(46079, {	-- Aid on the Front Lines
					sourceQuests = {
						47006,	-- Holy: The Bradensbrook Investigation, Paladin
						46078,	-- Holy: The Bradensbrook Investigation, Priest
						47005,	-- Mistweaver: The Bradensbrook Investigation
						47004,	-- Restoration: The Bradensbrook Investigation, Druid
						47003,	-- Restoration: The Bradensbrook Investigation, Shaman
					},
					provider = { "n", 118752 },	-- Mayor Heathrow
					coord = { 42.3, 58.9, VALSHARAH },
					classes = { DRUID, MONK, PRIEST, PALADIN, SHAMAN },	-- Legion healing classes
					_drop = { "classes", "c" },	-- bad API data
					groups = {
						objective(1, {	-- 0/8 Heal wounded defenders
							provider = { "n", 118914 },	-- Wounded Healed
						}),
					},
				}),
				q(46082, {	-- Shadowsong's Return
					sourceQuests = { 46079 },	-- Aid on the Front Lines
					provider = { "n", 118752 },	-- Mayor Heathrow
					coord = { 42.3, 58.9, VALSHARAH },
					classes = { DRUID, MONK, PRIEST, PALADIN, SHAMAN },	-- Legion healing classes
					lvl = 110,
					_drop = { "classes", "c" },	-- bad API data
				}),
				q(46106, {	-- Cutting off the Heads
					sourceQuests = { 46082 },	-- Shadowsong's Return
					qgs = {
						118947,	-- Commander Jarod Shadowsong
						118954,	-- Commander Jarod Shadowsong (mobileNPC)
					},
					coord = { 39.1, 58.1, VALSHARAH },
					classes = { DRUID, MONK, PRIEST, PALADIN, SHAMAN },	-- Legion healing classes
					lvl = 110,
					_drop = { "classes", "c" },	-- bad API data
					groups = {
						objective(1, {	-- 0/1 Slay Disa Trueshaft
							provider = { "n", 118949 },	-- Disa Trueshaft <Corrupted Squad Leader>
							coord = { 36.6, 61.2, VALSHARAH },
						}),
						objective(2, {	-- 0/1 Slay Nethos Starwalker
							provider = { "n", 118950 },	-- Nethos Starwalker <Corrupted Squad Leader>
							coord = { 37.2, 58.4, VALSHARAH },
						}),
						objective(3, {	-- 0/1 Slay Tael'thos the Cutter
							provider = { "n", 118951 },	-- Tael'thos the Cutter <Corrupted Squad Leader>
							coord = { 39.2, 62.0, VALSHARAH },
						}),
					},
				}),
				q(46080, {	-- Quieting the Spirits
					sourceQuests = { 46082 },	-- Shadowsong's Return
					qgs = {
						118947,	-- Commander Jarod Shadowsong
						118954,	-- Commander Jarod Shadowsong (mobileNPC)
					},
					coord = { 39.1, 58.1, VALSHARAH },
					classes = { DRUID, MONK, PRIEST, PALADIN, SHAMAN },	-- Legion healing classes
					lvl = 110,
					_drop = { "classes", "c" },	-- bad API data
					groups = {
						objective(1, {	-- 0/12 Kill Risen attackers
							providers = {
								{ "n", 118754 },	-- Risen Hound
								{ "n", 118757 },	-- Risen Scout
								{ "n", 118759 },	-- Risen Archer
								{ "n", 118756 },	-- Black Rook Falcon
								{ "n", 118758 },	-- Risen Soldier
							},
						}),
					},
				}),
				q(46107, {	-- Source of the Corruption
					sourceQuests = {
						46106,	-- Cutting off the Heads
						46080,	-- Quieting the Spirits
					},
					provider = { "n", 118954 },	-- Commander Jarod Shadowsong (mobileNPC)
					classes = { DRUID, MONK, PRIEST, PALADIN, SHAMAN },	-- Legion healing classes
					lvl = 110,
					_drop = { "classes", "c" },	-- bad API data
					groups = {
						objective(1, {	-- 0/1 Go to Heroes' Rest
							provider = { "n", 118968 },	-- Go to Heroes' Rest
						}),
						objective(2, {	-- 0/3 Fel Corrupted released
							provider = { "n", 120149 },	-- Fel Risen Released
						}),
						objective(3, {	-- 0/1 Lorgos slain
							provider = { "n", 118980 },	-- Lorgos the Resurrector
							coord = { 38.8, 51.6, VALSHARAH },
						}),
					},
				}),
				q(46200, {	-- The Matter Resolved... For Now...
					sourceQuests = { 46107 },	-- Source of the Corruption
					provider = { "n", 118954 },	-- Commander Jarod Shadowsong (mobileNPC)
					classes = { DRUID, MONK, PALADIN, PRIEST, SHAMAN },	-- Legion healing classes
					lvl = 110,
					_drop = { "classes", "c" },	-- bad API data
				}),
				-- Side
				q(38656, {	-- Mark of the Demon
					qs = 124131,	-- Demonic Emblem (QS!)
					coord = { 56.7, 54.4, VALSHARAH },
					cr = 92802,	-- Gravax the Desecrator
					groups = {
						objective(1, {	-- 0/1 Demonic Emblem
							provider = { "i", 124131 },	-- Demonic Emblem
							coord = { 56.8, 55.0, VALSHARAH },
							cr = 92802,	-- Gravax the Desecrator
						}),
					},
				}),
				q(38711, {	-- The Warden's Signet
					qs = 127860,	-- Warden's Signet (QS!)
					coord = { 38.9, 65.1, VALSHARAH },
					timeline = { REMOVED_11_2_5 },
					cr = 94366,	-- Lelyn Swiftshadow
				}),
				q(39015, {	-- Grumpy
					qg = 92738,-- Grumpy
					coord = { 38.6, 65.6, VALSHARAH },
					-- not sure if there are prereqs for this.
					groups = { i(128354) },	-- Grumpy (PET!)
				}),
				n(BONUS_OBJECTIVES, sharedData({
					sharedDescription = "This can be completed in party-sync with a character who is in Chromie Time for Legion.",
					lockCriteria = {
						-- #if AFTER DF
						1, "lvl", 60,
						-- #else
						1, "lvl", 45,
						-- #endif
					},
				}, {
					-- TODO: Check SQ, also probably can't do after a certain level
					q(38716),	-- Black Rook Hold
					q(39029),	-- Defend The Temple
					q(38842),	-- Faerie Fracas
					q(43241),	-- Flow of the Nightmare
					q(39393),	-- Moonclaw Vale
					q(38748),	-- Ruins of Shala'nir
					q(38372),	-- Wretched Sisters
				})),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(VALSHARAH, {
			n(FACTIONS, {
				n(EMISSARY_QUESTS, {
					q(46797, { timeline = { ADDED_7_2_0 } }),	-- Paragon of the Dreamweavers
				}),
			}),
			n(QUESTS, {
				q(38666),	-- entering the burning house during 38644	(The Farmsteads)
				q(45490),	-- Lytheron
				q(44881),	-- Sharptalon Matriarch Tracking Q From the WQ Sharptalon
				q(44079),	-- Druids of the Scythe - 1 (Killing Feral Worgen 112820)
				q(42716),	-- Frost DK - Val'sharah Event
				q(42575),	-- Shaman Shrine - Valsharah Earth 01
				q(42576),	-- Shaman Shrine - Valsharah Earth 02
				q(42581),	-- Shaman Shrine - Valsharah Wind 01
				q(38994),	-- TRACKING Encounter Botanist - during/after doing the "To Old Friends" (questID 38582)
				q(38596),	-- TRACKING Nightmare 02 - during/after doing the "To Old Friends" (questID 38582)
			}),
		}),
	}),
}));
