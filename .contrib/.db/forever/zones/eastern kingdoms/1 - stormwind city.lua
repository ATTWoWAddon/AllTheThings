---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local GETS_MARKED_AS_COMPLETED_ALONGSIDE_THE_HUMAN_PRIEST_DESCRIPTION = createLocalizationString({
	readable = "Gets marked as completed alongside the Human Priest quest 'Divine Grace' from Priestess...",
	constant = "GETS_MARKED_AS_COMPLETED_ALONGSIDE_THE_HUMAN_PRIEST_DESCRIPTION",
	export = true,
	text = {
		en = "Gets marked as completed alongside the Human Priest quest 'Divine Grace' from Priestess Josetta in Elwynn Forest (94774).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "会与艾尔文森林女祭司乔塞塔给予的人类牧师任务“神圣的恩典”（94774）一同标记为已完成。",
		-- TODO: tw = "",
	},
});

maproot(MAP.EASTERN_KINGDOMS, MAP.STORMWIND_CITY, {
	lore = "Stormwind City is the capital city of the Alliance. It is located in the northwestern part of Elwynn Forest.\n\nDuring the First War, the Kingdom of Azeroth, including its capital, Stormwind Keep, was utterly destroyed by the Horde and its survivors fled to Lordaeron. After the orcs were defeated at the Dark Portal at the end of the Second War, it was decided that the city would be rebuilt. The nobles of Stormwind assembled a team of the most skilled and ingenious stonemasons and architects they could find--which later turned sour and led to the rise of the Defias.\n\nWith the fall of the northern kingdoms, Stormwind is by far the most populated city in the world. It serves in many ways as the cultural and trade center of the Alliance, even with remote access to the sea. It is home to the Academy of Arcane Sciences, the only wizarding school in Eastern Kingdoms, as well as SI:7, a rogue intelligence organization.",
	zoneTextAreaIDs = {
		1519,	-- Stormwind City
		2918,	-- Champions' Hall
	},
	icon = 255130,
	isRaid = true,
	groups = {
		n(FACTIONS, {
			faction(FACTION_STORMWIND, {	-- Stormwind
				icon = 236447,
				OnTooltip = [[_.OnTooltipDB.RuneclothTurnIns]],
				races = ALLIANCE_ONLY,
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(2, {	-- Stormwind City, Elwynn
				cr = 352,	-- Dungar Longdrink <Gryphon Master>
				coord = { 71.0, 72.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
			}),
		}),
		n(PROFESSIONS, {
			prof(ALCHEMY, {
				n(5499, {	-- Lilyssia Nightbreeze <Expert Alchemist>
					coord = { 55.6, 85.8, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ALCHEMY_JOURNEYMAN"),
						{"pop"},
					},
				}),
				n(5500, {	-- Tel'Athir <Journeyman Alchemist>
					coord = { 55.6, 85.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ALCHEMY_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(BLACKSMITHING, {
				n(957, {	-- Dane Lindgren <Journeyman Blacksmith>
					coord = { 64.0, 37.2, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("BLACKSMITHING_APPRENTICE"),
						{"pop"},
					},
				}),
				n(5513, {	-- Gelman Stonehand <Mining Trainer>
					coord = { 59.0, 37.8, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("BLACKSMITHING_APPRENTICE"),
						{"pop"},
					},
				}),
				n(5511, {	-- Therum Deepforge <Expert Blacksmith>
					coord = { 63.8, 37.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("BLACKSMITHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(COOKING, {
				n(5482, {	-- Stephen Ryback <Cooking Trainer>
					coord = { 78.2, 53.0, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("COOKING_APPRENTICE"),
						SymSelector.select("COOKING_JOURNEYMAN"),
						SymSelector.select("COOKING_EXPERT"),
						SymSelector.select("COOKING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(ENCHANTING, {
				n(11068, {	-- Betty Quin <Journeyman Enchanter>
					coord = { 53.0, 73.8, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ENCHANTING_APPRENTICE"),
						{"pop"},
					},
				}),
				n(1317, {	-- Lucan Cordell <Expert Enchanter>
					coord = { 53.0, 74.2, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ENCHANTING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(ENGINEERING, {
				n(5518, {	-- Lilliam Sparkspindle <Expert Engineer>
					coord = { 62.2, 30.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ENGINEERING_JOURNEYMAN"),
						{"pop"},
					},
				}),
				n(11026, {	-- Sprite Jumpsprocket <Journeyman Engineer>
					coord = { 62.0, 30.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ENGINEERING_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(FIRST_AID, {
				n(2327, {	-- Shaina Fuller <First Aid Trainer>
					coord = { 52.8, 44.8, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("FIRST_AID_APPRENTICE"),
						SymSelector.select("FIRST_AID_JOURNEYMAN"),
						SymSelector.select("FIRST_AID_EXPERT"),
						{"pop"},
					},
				}),
			}),
			prof(FISHING, {
				n(5493, {	-- Arnold Leland <Fishing Trainer>
					coord = { 55.0, 69.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("FISHING_APPRENTICE"),
						SymSelector.select("FISHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(HERBALISM, {
				n(5502, {	-- Shylamiir <Herbalism Trainer>
					coord = { 31.4, 63.0, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("HERBALISM_APPRENTICE"),
						SymSelector.select("HERBALISM_JOURNEYMAN"),
						SymSelector.select("HERBALISM_EXPERT"),
						SymSelector.select("HERBALISM_ARTISAN"),
						{"pop"},
					},
				}),
				n(5566, {	-- Tannysa <Herbalism Trainer>
					coord = { 44.8, 77.0, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("HERBALISM_APPRENTICE"),
						SymSelector.select("HERBALISM_JOURNEYMAN"),
						SymSelector.select("HERBALISM_EXPERT"),
						SymSelector.select("HERBALISM_ARTISAN"),
						{"pop"},
					},
				}),
				n(5500, {	-- Tel'Athir <Journeyman Alchemist>
					coord = { 55.4, 85.4, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("HERBALISM_APPRENTICE"),
						SymSelector.select("HERBALISM_JOURNEYMAN"),
						SymSelector.select("HERBALISM_EXPERT"),
						SymSelector.select("HERBALISM_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(LEATHERWORKING, {
				n(11096, {	-- Randal Worth <Journeyman Leatherworker>
					coord = { 72.4, 62.2, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("LEATHERWORKING_APPRENTICE"),
						{"pop"},
					},
				}),
				n(5564, {	-- Simon Tanner <Expert Leatherworker>
					coord = { 71.8, 62.8, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("LEATHERWORKING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(MINING, {
				n(5513, {	-- Gelman Stonehand <Mining Trainer>
					coord = { 59.2, 37.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("MINING_APPRENTICE"),
						SymSelector.select("MINING_JOURNEYMAN"),
						SymSelector.select("MINING_EXPERT"),
						SymSelector.select("MINING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(POISONS, {
				n(13283, {	-- Lord Tony Romano <Rogue Trainer>
					coord = { 80.2, 68.8, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("POISONS_RECIPES"),
						{"pop"},
					},
				}),
				n(918, {	-- Osborne the Night Man <Rogue Trainer>
					coord = { 77.2, 65.2, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("POISONS_RECIPES"),
						{"pop"},
					},
				}),
			}),
			prof(SKINNING, {
				n(1292, {	-- Maris Granger <Skinning Trainer>
					coord = { 72.6, 62.0, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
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
				n(1346, {	-- Georgio Bolero <Artisan Tailor>
					coord = { 53.2, 81.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("TAILORING_EXPERT"),
						{"pop"},
					},
				}),
				n(9584, {	-- Jalane Ayrole <Master Shadoweave Tailor>
					coord = { 40.6, 83.8, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("TAILORING_SHADOWEAVE"),
						{"pop"},
					},
				}),
				n(1300, {	-- Lawrence Schneider <Journeyman Tailor>
					coord = { 53.6, 81.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("TAILORING_EXPERT"),
						{"pop"},
					},
				}),
				n(5567, {	-- Sellandus <Expert Tailor>
					coord = { 52.2, 83.6, MAP.STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("TAILORING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(7794, {	-- A Donation of Mageweave
				qg = 14722,	-- Clavicus Knavingham <Alliance Cloth Quartermaster>
				coord = { 53.9, 81.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/60 Mageweave Cloth
						cost = {{ "i", 4338, 60 }},	-- 60x Mageweave Cloth
					}),
				},
			}),
			q(7795, {	-- A Donation of Runecloth
				qg = 14722,	-- Clavicus Knavingham <Alliance Cloth Quartermaster>
				coord = { 53.9, 81.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Runecloth
						cost = {{ "i", 14047, 60 }},	-- 60x Runecloth
					}),
				},
			}),
			q(7793, {	-- A Donation of Silk
				qg = 14722,	-- Clavicus Knavingham <Alliance Cloth Quartermaster>
				coord = { 53.9, 81.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/60 Silk Cloth
						cost = {{ "i", 4306, 60 }},	-- 60x Silk Cloth
					}),
				},
			}),
			q(7791, {	-- A Donation of Wool
				qg = 14722,	-- Clavicus Knavingham <Alliance Cloth Quartermaster>
				coord = { 53.9, 81.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/60 Wool Cloth
						cost = {{ "i", 2592, 60 }},	-- 60x Wool Cloth
					}),
				},
			}),
			q(92749, {	-- A Dynamite Plan
				sourceQuest = 92748,	-- Explosive Consultation (1/2)
				qg = 11026,	-- Sprite Jumpsprocket <Journeyman Engineer>
				coord = { 61.8, 30.8, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/10 Rough Dynamite
						cost = {{ "i", 4358, 10 }},	-- 10x Rough Dynamite
					}),
				},
			}),
			q(5645, {	-- A Lack of Fear
				altQuests = {
					5647,	-- A Lack of Fear [Darnassus]
					5641,	-- A Lack of Fear [Ironforge]
				},
				qg = 376,	-- High Priestess Laurena <Priest Trainer>
				coord = { 38.8, 26.4, MAP.STORMWIND_CITY },
				maps = { MAP.IRONFORGE },
				classes = { PRIEST },
				races = { DWARF },
				lvl = 20,
				groups = {
					recipe(6346),	-- Fear Ward
				},
			}),
			q(82084, {	-- A Lesson in Literacy
				aqd = {
					qg = 211033,	-- Garion Wendell <Librarian>
					coord = { 48.8, 86.6, MAP.STORMWIND_CITY },
				},
				hqd = {
					qg = 211022,	-- Owen Thadd <Librarian>
					coord = { 73.6, 33.0, MAP.UNDERCITY },
				},
				maps = { MAP.FERALAS, MAP.THE_HINTERLANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { MAGE },
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Pristine Owlbeast Quill
						provider = { "i", 221359 },	-- Pristine Owlbeast Quill
						crs = {
							2927,	-- Vicious Owlbeast
							2928,	-- Primitive Owlbeast
							2929,	-- Savage Owlbeast
						},
					}),
					objective(2, {	-- 0/5 Zukk'ash Resin
						provider = { "i", 221361 },	-- Zukk'ash Resin
						crs = {
							5244,	-- Zukk'ash Stinger
							5245,	-- Zukk'ash Wasp
							5246,	-- Zukk'ash Worker
							5247,	-- Zukk'ash Tunneler
						},
					}),
					objective(3, {	-- 0/8 Farraki Papyrus
						provider = { "i", 221360 },	-- Farraki Papyrus
						cr = 7286,	-- Zul'Farrak Zombie
					}),
					i(221344),	-- Personal Spellbook
				},
			}),
			q(79940, {	-- A Lost Brother
				sourceQuest = 79939,	-- The Broken Hammer
				qg = 5492,	-- Katherine the Pure
				coord = { 37.4, 32.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Speak with Katherine and Learn More
						provider = { "n", 5492 },	-- Katherine the Pure
					}),
				},
			}),
			q(212, {	-- A Meal Served Cold
				qg = 1141,	-- Angus Stern
				coord = { 51.8, 93.7, MAP.STORMWIND_CITY },
				maps = { MAP.STRANGLETHORN_VALE },
				races = ALLIANCE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Chilled Basilisk Haunch
						provider = { "i", 2476 },	-- Chilled Basilisk Haunch
						cr = 690,	-- Cold Eye Basilisk
					}),
				},
			}),
			q(335, {	-- A Noble Brew (1/2)
				qg = 1435,	-- Zardeth of the Black Claw
				coord = { 40.1, 85.3, MAP.STORMWIND_CITY },
				maps = { MAP.DUSKWOOD, MAP.WETLANDS },
				races = ALLIANCE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Tear of Tilloa
						providers = {
							{ "i", 2779 },	-- Tear of Tilloa
							{ "o", 706187 },	-- Tear of Tilloa
						},
						coord = { 78.5, 36.0, MAP.DUSKWOOD },
					}),
					objective(2, {	-- 0/1 Musquash Root
						providers = {
							{ "i", 2784 },	-- Musquash Root
							{ "o", 2084 },	-- Musquash Root
						},
						coord = { 64.7, 75.5, MAP.WETLANDS },
					}),
				},
			}),
			q(336, {	-- A Noble Brew (2/2)
				sourceQuest = 335,	-- A Noble Brew (1/2)
				qg = 1435,	-- Zardeth of the Black Claw
				qi = 2788,	-- Black Claw Stout
				coord = { 40.1, 85.3, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 25,
			}),
			q(78090, {	-- A Second Opinion
				sourceQuest = 78089,	-- Advice From Stormwind
				qg = 5492,	-- Katherine the Pure
				qi = 209748,	-- Althalaxx Orb (PQI!)
				coord = { 37.4, 32.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 22,
			}),
			q(1638, {	-- A Warrior's Training
				altQuests = {
					1684,	-- Elanaria
					1679,	-- Muren Stormpike
					1678,	-- Vejrek
				},
				qgs = {
					913,	-- Lyria Du Lac <Warrior Trainer>
					5480,	-- Ilsa Corbin <Warrior Trainer>
				},
				coords = {
					{ 41.0, 65.8, MAP.ELWYNN_FOREST },
					{ 80.4, 59.8, MAP.STORMWIND_CITY },
				},
				races = ALLIANCE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
			}),
			q(7796, {	-- Additional Runecloth [Stormwind]
				sourceQuest = 7795,	-- A Donation of Runecloth
				qg = 14722,	-- Clavicus Knavingham <Alliance Cloth Quartermaster>
				coord = { 53.9, 81.7, MAP.STORMWIND_CITY },
				maxReputation = { FACTION_STORMWIND, EXALTED },
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Runecloth
						cost = {{ "i", 14047, 20 }},	-- 20x Runecloth
					}),
				},
			}),
			q(396, {	-- An Audience with the King
				sourceQuest = 395,	-- Brotherhood's End
				qg = 1646,	-- Baros Alexston <City Architect>
				qi = 2956,	-- Report on the Defias Brotherhood
				coord = { 57.7, 47.9, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
				groups = {
					i(2933),	-- Seal of Wrynn
				},
			}),
			q(7643, {	-- Ancient Equine Spirit
				sourceQuest = 7642,	-- Collection of Goods
				qgs = {
					928,	-- Lord Grayson Shadowbreaker <Paladin Trainer>
					14566,	-- Ancient Equine Spirit
				},
				qi = 18753,	-- Arcanite Barding (PQI!)
				coord = { 48.6, 50.0, MAP.STORMWIND_CITY },
				maps = { MAP.DIRE_MAUL, MAP.HILLSBRAD_FOOTHILLS },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
				groups = {
					q(7645, {	-- Ancient Equine Spirit
						qg = 2357,	-- Merideth Carlson <Horse Breeder>
						coord = { 52.0, 55.6, MAP.HILLSBRAD_FOOTHILLS },
						cost = {
							{ "g", 500000 },	-- 50g
						},
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Enriched Manna Biscuit
								cost = {{ "i", 13724, 20 }},	-- 20x Enriched Manna Biscuit
							}),
							objective(1, {	-- 0/1 Manna-Enriched Horse Feed
								questID = 7643,	-- Ancient Equine Spirit
								provider = { "i", 18775 },	-- Manna-Enriched Horse Feed
							}),
						},
					}),
				},
			}),
			q(5676, {	-- Arcane Feedback [Stormwind City]
				altQuests = {
					5677,	-- Arcane Feedback [Ironforge]
					5678,	-- Arcane Feedback [Darnassus]
				},
				qg = 376,	-- High Priestess Laurena <Priest Trainer>
				coord = { 38.8, 26.6, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PRIEST },
				lvl = 20,
				groups = {
					{
						recipeID = 13896,	-- Feedback (Rank 1)
						rank = 1,
					},
				},
			}),
			q(1942, {	-- Astral Knot Garment
				sourceQuest = 1940,	-- Pristine Spider Silk
				qg = 1309,	-- Wynne Larson <Robe Merchant>
				coord = { 52.0, 83.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { MAGE },
				lvl = 26,
				groups = {
					i(9516),	-- Astral Knot Blouse
					i(7511),	-- Astral Knot Robe
				},
			}),
			q(1639, {	-- Bartleby the Drunk
				sourceQuests = {
					1638,	-- A Warrior's Training
					1684,	-- Elanaria
					1679,	-- Muren Stormpike
				},
				qg = 6089,	-- Harry Burlguard
				coord = { 77.1, 53.3, MAP.STORMWIND_CITY },
				classes = { WARRIOR },
				races = ALLIANCE_ONLY,
				lvl = 10,
			}),
			q(1665, {	-- Bartleby's Mug
				sourceQuest = 1640,	-- Beat Bartleby
				qg = 6090,	-- Bartleby
				qi = 6781,	-- Bartleby's Mug
				coord = { 76.8, 52.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
				groups = {
					recipe(71),	-- Defensive Stance
					recipe(7386),	-- Sunder Armor
					recipe(355),	-- Taunt
				},
			}),
			q(96438, {	-- Battle at the Mannoroc Coven
				qg = 5492,	-- Katherine the Pure
				coord = { 37.4, 32.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 35,
			}),
			q(1640, {	-- Beat Bartleby
				sourceQuest = 1639,	-- Bartleby the Drunk
				qg = 6090,	-- Bartleby
				coord = { 76.8, 52.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
			}),
			q(7644, {	-- Blessed Arcanite Barding
				sourceQuest = 7643,	-- Ancient Equine Spirit
				qgs = {
					14566,	-- Ancient Equine Spirit
					928,	-- Lord Grayson Shadowbreaker <Paladin Trainer>
				},
				qi = 18792,	-- Blessed Arcanite Barding (PQI!)
				coord = { 48.6, 50.0, MAP.STORMWIND_CITY },
				maps = { MAP.DIRE_MAUL },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
			}),
			q(344, {	-- Brother Paxton
				sourceQuest = 343,	-- Speaking of Fortitude
				qg = 1440,	-- Milton Sheaf
				coord = { 77.1, 30.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 20,
			}),
			q(395, {	-- Brotherhood's End
				sourceQuest = 394,	-- The Head of the Beast
				qg = 332,	-- Master Mathias Shaw <Leader of SI:7>
				coord = { 78.3, 70.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
			}),
			q(1705, {	-- Burning Blood
				sourceQuest = 1700,	-- Grimand Elmore
				qg = 1416,	-- Grimand Elmore
				coord = { 59.7, 33.8, MAP.STORMWIND_CITY },
				maps = { MAP.DUSKWOOD },
				races = ALLIANCE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/20 Burning Blood
						provider = { "i", 6844 },	-- Burning Blood
						coord = { 74.2, 77.8, MAP.DUSKWOOD },
						crs = {
							205,	-- Nightbane Dark Runner
							533,	-- Nightbane Shadow Weaver
							920,	-- Nightbane Tainted One
							206,	-- Nightbane Vile Fang
							898,	-- Nightbane Worgen
						},
					}),
					objective(2, {	-- 0/1 Burning Rock
						provider = { "i", 6845 },	-- Burning Rock
						coord = { 74.2, 77.8, MAP.DUSKWOOD },
						cr = 6170,	-- Gutspill
					}),
				},
			}),
			q(97894, {	-- Business in Auberdine
				qg = 7232,	-- Borgus Steelhand <Weapon Crafter>
				coord = { 59.6, 34.2, MAP.STORMWIND_CITY },
				maps = { MAP.DARKSHORE },
				races = ALLIANCE_ONLY,
				lvl = 13,
				isBreadcrumb = true,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(7642, {	-- Collection of Goods
				sourceQuest = 7641,	-- The Work of Grimand Elmore
				qg = 1416,	-- Grimand Elmore
				coord = { 59.7, 33.8, MAP.STORMWIND_CITY },
				maps = { MAP.STRATHOLME },
				cost = {
					{ "g", 1500000 },	-- 150g
				},
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
				groups = {
					objective(1, {	-- 0/5 Stratholme Holy Water
						cost = {{ "i", 13180, 5 }},	-- 5x Stratholme Holy Water
					}),
					objective(2, {	-- 0/10 Arthas' Tears
						cost = {{ "i", 8836, 10 }},	-- 10x Arthas' Tears
					}),
					objective(3, {	-- 0/40 Runecloth
						cost = {{ "i", 14047, 40 }},	-- 40x Runecloth
					}),
					objective(4, {	-- 0/6 Arcanite Bar
						cost = {{ "i", 12360, 6 }},	-- 6x Arcanite Bar
					}),
				},
			}),
			q(94821, {	-- Confounding Flash
				altQuests = {
					94817,	-- Confounding Flash
					94822,	-- Confounding Flash
					94823,	-- Confounding Flash
					94825,	-- Confounding Flash
					94826,	-- Confounding Flash
				},
				qg = 376,	-- High Priestess Laurena <Priest Trainer>
				coord = { 38.8, 26.4, MAP.STORMWIND_CITY },
				maps = { MAP.IRONFORGE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { GNOME },
				classes = { PRIEST },
				lvl = 10,
				groups = {
					recipe(1277455),	-- Confounding Flash
				},
			}),
			q(94819, {	-- Contingency Plan
				altQuests = {
					94818,	-- Contingency Plan
					94820,	-- Contingency Plan
				},
				qg = 376,	-- High Priestess Laurena <Priest Trainer>
				coord = { 38.8, 26.4, MAP.STORMWIND_CITY },
				maps = { MAP.IRONFORGE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { GNOME },
				classes = { PRIEST },
				lvl = 20,
				groups = {
					recipe(1277462),	-- Contingency Plan
				},
			}),
			q(5634, {	-- Desperate Prayer
				altQuests = {
					5635,	-- Desperate Prayer [Elwynn Forest]
					5636,	-- Desperate Prayer [Teldrassil]
					5637,	-- Desperate Prayer [Dun Morogh]
					5638,	-- Desperate Prayer [Stormwind City #2]
					5639,	-- Desperate Prayer [Ironforge]
					5640,	-- Desperate Prayer [Darnassus]
				},
				qg = 376,	-- High Priestess Laurena <Priest Trainer>
				coord = { 38.8, 26.6, MAP.STORMWIND_CITY },
				races = { DWARF },
				classes = { PRIEST },
				lvl = 10,
				groups = {
					r(13908, {	-- Desperate Prayer (Rank 1)
						rank = 1,
					}),
				},
			}),
			q(5638, {	-- Desperate Prayer
				altQuests = {
					5634,	-- Desperate Prayer [Stormwind City #1]
					5635,	-- Desperate Prayer [Elwynn Forest]
					5636,	-- Desperate Prayer [Teldrassil]
					5637,	-- Desperate Prayer [Dun Morogh]
					5639,	-- Desperate Prayer [Ironforge]
					5640,	-- Desperate Prayer [Darnassus]
				},
				qg = 11397,	-- Nara Meideros <Priest Trainer>
				coord = { 20.8, 50.2, MAP.STORMWIND_CITY },
				races = { DWARF },
				classes = { PRIEST },
				lvl = 10,
				groups = {
					r(13908, {	-- Desperate Prayer (Rank 1)
						rank = 1,
					}),
				},
			}),
			q(92750, {	-- Detonation at a Distance (1/2)
				sourceQuest = 92748,	-- Explosive Consultation (1/2)
				qg = 11026,	-- Sprite Jumpsprocket <Journeyman Engineer>
				coord = { 61.8, 30.8, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 9,
			}),
			q(92751, {	-- Detonation at a Distance (2/2)
				sourceQuest = 92750,	-- Detonation at a Distance (1/2)
				qg = 1325,	-- Jasper Fel <Shady Dealer>
				qi = 254552,	-- Remote Detonator Kit (PQI!)
				coord = { 80.0, 70.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 9,
			}),
			q(94773, {	-- Divine Grace
				altQuests = {
					94775,	-- Divine Grace
					94777,	-- Divine Grace
					94778,	-- Divine Grace
				},
				qg = 376,	-- High Priestess Laurena <Priest Trainer>
				coord = { 38.8, 26.4, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { HUMAN },
				classes = { PRIEST },
				lvl = 10,
				groups = {
					recipe(1277370),	-- Divine Grace
				},
			}),
			q(94777, {	-- Divine Grace
				altQuests = {
					94773,	-- Divine Grace
					94775,	-- Divine Grace
					94778,	-- Divine Grace
				},
				qg = 11397,	-- Nara Meideros <Priest Trainer>
				coord = { 20.4, 50.4, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { HUMAN },
				classes = { PRIEST },
				lvl = 10,
				groups = {
					recipe(1277370),	-- Divine Grace
				},
			}),
			q(6261, {	-- Dungar Longdrink
				sourceQuest = 6281,	-- Continue to Stormwind
				qg = 1323,	-- Osric Strang
				qi = 16115,	-- Osric's Crate (PQI!)
				coord = { 77.0, 61.2, MAP.STORMWIND_CITY },
				races = { HUMAN },
				lvl = 10,
			}),
			q(78091, {	-- Earning Your Salt
				sourceQuest = 78090,	-- A Second Opinion
				qg = 5495,	-- Ursula Deline <Warlock Trainer>
				coord = { 26.2, 77.4, MAP.STORMWIND_CITY },
				maps = { MAP.REDRIDGE_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 22,
				groups = {
					objective(1, {	-- 0/14 Summoner's Salt
						provider = { "i", 209778 },	-- Summoner's Salt
						crs = {
							4463,	-- Blackrock Summoner
							 435,	-- Blackrock Champion
							 615,	-- Blackrock Tracker
						},
					}),
				},
			}),
			q(5673, {	-- Elune's Grace [Stormwind City]
				altQuests = {
					5672,	-- Elune's Grace [Darnassus]
					5675,	-- Elune's Grace [Ironforge]
				},
				qg = 376,	-- High Priestess Laurena <Priest Trainer>
				coord = { 38.8, 26.6, MAP.STORMWIND_CITY },
				classes = { PRIEST },
				races = { NIGHTELF },
				lvl = 20,
				groups = {
					r(2651, {	-- Elune's Grace (Rank 1)
						rank = 1,
					}),
				},
			}),
			q(7637, {	-- Emphasis on Sacrifice
				sourceQuests = {
					7670,	-- Lord Grayson Shadowbreaker [Ironforge]
					7638,	-- Lord Grayson Shadowbreaker [Stormwind City]
				},
				qg = 928,	-- Lord Grayson Shadowbreaker <Paladin Trainer>
				coord = { 48.6, 50.0, MAP.STORMWIND_CITY },
				maps = { MAP.IRONFORGE },
				cost = 1500000,	-- 150g
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
			}),
			q(7640, {	-- Exorcising Terrordale
				sourceQuest = 7639,	-- To Show Due Judgment
				qg = 928,	-- Lord Grayson Shadowbreaker <Paladin Trainer>
				qi = 18752,	-- Exorcism Censer
				coord = { 48.6, 50.0, MAP.STORMWIND_CITY },
				maps = { MAP.EASTERN_PLAGUELANDS },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
				groups = {
					objective(1, {	-- 0/25 Terrordale Spirit slain
						provider = { "n", 14564 },	-- Terrordale Spirit
						coord = { 13.1, 24.9, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			q(92752, {	-- Explosive Consultation (2/2)
				sourceQuests = {
					92749,	-- A Dynamite Plan
					92751,	-- Detonation at a Distance (2/2)
				},
				qg = 11026,	-- Sprite Jumpsprocket <Journeyman Engineer>
				qi = 254553,	-- Extra-Destructive Explosives (PQI!)
				coord = { 61.8, 30.8, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				maps = { MAP.WESTFALL },
				races = ALLIANCE_ONLY,
				lvl = 9,
			}),
			q(1701, {	-- Fire Hardened Mail
				sourceQuest = 1702,	-- The Shieldsmith
				qg = 5413,	-- Furen Longbeard
				qi = 6842,	-- Furen's Instructions
				coord = { 64.6, 37.2, MAP.STORMWIND_CITY },
				maps = { MAP.RAZORFEN_KRAUL, MAP.WETLANDS, MAP.STONETALON_MOUNTAINS },
				classes = { WARRIOR },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/50 Scorched Spider Fang
						provider = { "i", 6838 },	-- Scorched Spider Fang
						crs = {
							4040,	-- Cave Stalker
							1111,	-- Leech Stalker
						},
					}),
					objective(2, {	-- 0/12 Charred Horn
						provider = { "i", 6839 },	-- Charred Horn
						crs = {
							4031,	-- Fledgling Chimaera
							4032,	-- Young Chimaera
						},
					}),
					objective(3, {	-- 0/1 Galvanized Horn
						provider = { "i", 6840 },	-- Galvanized Horn
						cr = 6167,	-- Chimaera Matriarch
					}),
					objective(4, {	-- 0/1 Vial of Phlogiston
						provider = { "i", 6841 },	-- Vial of Phlogiston
						cr = 6168,	-- Roogug
					}),
				},
			}),
			q(95065, {	-- Fishin' Time
				qg = 267118,	-- Gilbert Gray
				coord = { 26.2, 47.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 7,
				sym = {{ "select", "itemID",
					6290,	-- Brilliant Smallfish
					5095,	-- Rainbow Fin Albacore
				}},
				groups = {
					objective(1, {	-- 0/1 Shiny Bauble
						cost = {{ "i", 6529, 1 }},	-- Shiny Bauble
					}),
					objective(2, {	-- 0/3 Nightcrawlers
						cost = {{ "i", 6530, 3 }},	-- 3x Nightcrawlers
					}),
				},
			}),
			q(6184, {	-- Flint Shadowmore
				sourceQuest = 6183,	-- Honor the Dead
				qg = 332,	-- Master Mathias Shaw <Leader of SI:7>
				coord = { 78.3, 70.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 56,
			}),
			q(1782, {	-- Furen's Armor
				sourceQuest = 1701,	-- Fire Hardened Mail
				qg = 5413,	-- Furen Longbeard
				coord = { 64.6, 37.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
				groups = {
					i(6972),	-- Fire Hardened Hauberk
				},
			}),
			q(1717, {	-- Gakin's Summons (Succubus)
				qg = 6120,	-- Lago Blackwrench
				coord = { 47.6, 9.6, MAP.IRONFORGE },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1685, {	-- Gakin's Summons (Voidwalker)
				altQuests = { 1715 },	-- The Slaughtered Lamb
				qg = 6121,	-- Remen Marcot
				coord = { 44.4, 66.2, MAP.ELWYNN_FOREST },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(97222, {	-- Gatehouse Goods
				sourceQuest = 97220,	-- Philmor's Favor
				qg = 483,	-- Elaine Trias <Mistress of Cheese>
				coord = { 66.4, 73.6, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 9,
				sym = {{ "select", "itemID", 414 }},	-- Dalaran Sharp
				groups = {
					objective(1, {	-- Gatehouse Shipment delivered
						provider = { "i", 277198 },	-- Gatehouse Shipment
						coord = { 66.4, 74.8, MAP.STORMWIND_CITY },
					}),
				},
			}),
			q(1921, {	-- Gathering Materials
				sourceQuest = 1920,	-- Investigate the Blue Recluse
				qg = 5497,	-- Jennea Cannon <Mage Trainer>
				coord = { 49.5, 85.8, MAP.STORMWIND_CITY },
				maps = { MAP.LOCH_MODAN },
				races = { HUMAN, GNOME },
				classes = { MAGE },
				lvl = 15,
				groups = {
					objective(1, {	-- 0/10 Linen Cloth
						cost = {{ "i", 2589, 10 }},	-- 10x Linen Cloth
					}),
					objective(2, {	-- 0/6 Charged Rift Gem
						providers = {
							{ "i", 7249 },	-- Charged Rift Gem
							{ "o", 271 },	-- Miners' League Crates
						},
						coord = { 35.0, 27.0, MAP.LOCH_MODAN },
					}),
				},
			}),
			q(3630, {	-- Gnome Engineering [A]
				altQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					--3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					3633,	-- Goblin Engineering
					3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 5518,	-- Lilliam Sparkspindle <Expert Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 55.0, 8.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(3629, {	-- Goblin Engineering [A]
				altQuests = {
					3526,	-- Goblin Engineering
					--3629,	-- Goblin Engineering
					3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					3633,	-- Goblin Engineering
					3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 5518,	-- Lilliam Sparkspindle <Expert Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 55.0, 8.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(1700, {	-- Grimand Elmore
				sourceQuest = 1701,	-- Fire Hardened Mail
				qg = 5413,	-- Furen Longbeard
				qi = 6926,	-- Furen's Notes
				coord = { 64.6, 37.2, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { WARRIOR },
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1706, {	-- Grimand's Armor
				sourceQuest = 1705,	-- Burning Blood
				qg = 1416,	-- Grimand Elmore
				coord = { 59.7, 33.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
				groups = {
					i(6971),	-- Fire Hardened Coif
				},
			}),
			q(7648, {	-- Grimand's Finest Work
				sourceQuest = 7642,	-- Collection of Goods
				qg = 1416,	-- Grimand Elmore
				qi = 18753,	-- Arcanite Barding
				coord = { 59.7, 33.8, MAP.STORMWIND_CITY },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
			}),
			q(333, {	-- Harlan Needs a Resupply
				qg = 1427,	-- Harlan Bagley
				qi = 2724,	-- Cloth Request (PQI!)
				coord = { 62.3, 67.9, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
			}),
			q(1939, {	-- High Sorcerer Andromath
				qgs = {
					5144,	-- Bink <Mage Trainer>
					5497,	-- Jennea Cannon <Mage Trainer>
				},
				coords = {
					{ 27.0, 8.2, MAP.IRONFORGE },
					{ 49.5, 85.8, MAP.STORMWIND_CITY },
				},
				races = { HUMAN, GNOME },
				classes = { MAGE },
				isBreadcrumb = true,
				lvl = 26,
			}),
			q(6183, {	-- Honor the Dead
				sourceQuest = 6182,	-- The First and the Last
				qg = 332,	-- Master Mathias Shaw <Leader of SI:7>
				coord = { 78.3, 70.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 56,
			}),
			q(399, {	-- Humble Beginnings
				qg = 1646,	-- Baros Alexston <City Architect>
				coord = { 57.7, 47.9, MAP.STORMWIND_CITY },
				maps = { MAP.WESTFALL },
				races = ALLIANCE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 A Simple Compass
						providers = {
							{ "i", 2998 },	-- A Simple Compass
							{ "o", 1166 },	-- Alexston's Chest
						},
						coord = { 36.3, 54.6, MAP.WESTFALL },
					}),
				},
			}),
			q(96476, {	-- In Search of Aeonas
				sourceQuest = 81766,	-- The Bloody Missive
				qg = 5492,	-- Katherine the Pure
				coord = { 37.4, 32.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				maps = { MAP.FELWOOD },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Look for signs of Aeonas at the Emerald Sanctuary
						provider = { "n", 221832 },	-- Silver Hand Charger
						coord = { 51.0, 81.8, MAP.FELWOOD },
					}),
					objective(2, {	-- 0/1 Follow Aeonas's trail in Felwood
						provider = { "n", 221587 },	-- Aeonas the Vindicated <Former Paladin of the Silver Hand>
						coord = { 45.0, 52.0, MAP.FELWOOD },
					}),
				},
			}),
			q(2759, {	-- In Search of Galvan
				sourceQuest = 2758,	-- The Origins of Smithing
				qg = 7798,	-- Hank the Hammer
				qi = 8663,	-- Mithril Insignia
				coord = { 63.0, 36.4, MAP.STORMWIND_CITY },
				maps = { MAP.STRANGLETHORN_VALE },
				requireSkill = BLACKSMITHING,
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(1448, {	-- In Search of The Temple
				qg = 5384,	-- Brohann Caskbelly <Explorers' League>
				coord = { 69.5, 40.4, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 38,
			}),
			q(2745, {	-- Infiltrating the Castle
				sourceQuest = 350,	-- Look to an Old Friend
				qg = 482,	-- Elling Trias <Master of Cheese>
				coord = { 66.0, 74.1, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
			}),
			q(1920, {	-- Investigate the Blue Recluse
				sourceQuest = 1919,	-- Report to Jennea
				qg = 5497,	-- Jennea Cannon <Mage Trainer>
				coord = { 49.5, 85.8, MAP.STORMWIND_CITY },
				races = { HUMAN, GNOME },
				classes = { MAGE },
				lvl = 15,
				groups = {
					objective(1, {	-- 0/3 Filled Containment Coffer
						providers = {
							{ "i",   7292 },	-- Filled Containment Coffer
							{ "o", 103574 },	-- Filled Containment Coffer
							{ "i",   7247 },	-- Chest of Containment Coffers
							{ "i",   7308 },	-- Cantation of Manifestation
						},
						coord = { 51.0, 95.0, MAP.STORMWIND_CITY },
						cr = 6492,	-- Rift Spawn
					}),
					objective(2, {	-- 0/1 Chest of Containment Coffers
						providers = {
							{ "i",   7247 },	-- Chest of Containment Coffers
							{ "o", 105174 },	-- Chest of Containment Coffers
						},
						coord = { 49.6, 85.4, MAP.STORMWIND_CITY },
					}),
					objective(3, {	-- 0/1 Cantation of Manifestation
						providers = {
							{ "i",   7308 },	-- Cantation of Manifestation
							{ "o", 105175 },	-- Cantation of Manifestation
						},
						coord = { 49.6, 85.4, MAP.STORMWIND_CITY },
					}),
				},
			}),
			q(78092, {	-- It Must Be Destroyed
				sourceQuest = 78091,	-- Earning Your Salt
				qg = 5495,	-- Ursula Deline <Warlock Trainer>
				qi = 209748,	-- Althalaxx Orb (PQI!)
				coord = { 26.2, 77.4, MAP.STORMWIND_CITY },
				maps = { MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 22,
				groups = {
					objective(1, {	-- 0/12 Mote of Mannoroth
						provider = { "i", 209779 },	-- Mote of Mannoroth
						crs = {
							 6073,	-- Searing Infernal
							 6115,	-- Felguard
							11697,	-- Mannoroc Lasher
							 6071,	-- Legion Hound
						},
					}),
				},
			}),
			q(2746, {	-- Items of Some Consequence
				sourceQuest = 2745,	-- Infiltrating the Castle
				qg = 7766,	-- Tyrion
				coord = { 73.2, 35.7, MAP.STORMWIND_CITY },
				maps = { MAP.ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = 16,
				groups = {
					objective(1, {	-- 0/3 Silk Cloth
						cost = {{ "i", 4306, 3 }},	-- 3x Silk Cloth
					}),
					objective(2, {	-- 0/2 Clara's Fresh Apple
						providers = {
							{ "i",   8683 },	-- Clara's Fresh Apple
							{ "o", 142076 },	-- Clara's Fresh Apples
						},
						coord = { 34.0, 57.2, MAP.ELWYNN_FOREST },
					}),
				},
			}),
			q(98021, {	-- Journey to Sentinel Hill
				sourceQuest = 94947,	-- Welcome to Azeroth
				qg = 1748,	-- Highlord Bolvar Fordragon
				coord = { 80.1, 38.4, MAP.STORMWIND_CITY },
				maps = { MAP.WESTFALL },
				races = { SKYBORNE_ALLIANCE },
				lvl = 7,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(1704, {	-- Klockmort Spannerspan
				sourceQuest = 1701,	-- Fire Hardened Mail
				qg = 5413,	-- Furen Longbeard
				qi = 6926,	-- Furen's Notes
				coord = { 64.6, 37.2, MAP.STORMWIND_CITY },
				classes = { WARRIOR },
				races = { DWARF, GNOME },
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(350, {	-- Look to an Old Friend
				sourceQuest = 393,	-- Shadow of the Past
				qg = 332,	-- Master Mathias Shaw <Leader of SI:7>
				coord = { 78.3, 70.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
			}),
			q(7670, {	-- Lord Grayson Shadowbreaker [Ironforge]
				qg = 5149,	-- Brandur Ironhammer <Paladin Trainer>
				coord = { 23.4, 6.2, MAP.IRONFORGE },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				isBreadcrumb = true,
				lvl = 60,
			}),
			q(7638, {	-- Lord Grayson Shadowbreaker [Stormwind City]
				qg = 6171,	-- Duthorian Rall
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				isBreadcrumb = true,
				lvl = 60,
			}),
			q(1941, {	-- Manaweave Robe
				sourceQuest = 1921,	-- Gathering Materials
				qg = 1309,	-- Wynne Larson <Robe Merchant>
				coord = { 52.0, 83.6, MAP.STORMWIND_CITY },
				races = { HUMAN, GNOME },
				classes = { MAGE },
				lvl = 15,
				groups = {
					i(7509),	-- Manaweave Robe
				},
			}),
			q(1666, {	-- Marshal Haggard
				sourceQuest = 1665,	-- Bartleby's Mug
				qg = 6089,	-- Harry Burlguard
				coord = { 77.1, 53.3, MAP.STORMWIND_CITY },
				maps = { MAP.ELWYNN_FOREST },
				classes = { WARRIOR },
				races = ALLIANCE_ONLY,
				lvl = 10,
			}),
			q(2360, {	-- Mathias and the Defias
				qg = 332,	-- Master Mathias Shaw <Leader of SI:7>
				coord = { 78.3, 70.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				lvl = 20,
			}),
			q(1703, {	-- Mathiel
				sourceQuest = 1701,	-- Fire Hardened Mail
				qg = 5413,	-- Furen Longbeard
				qi = 6926,	-- Furen's Notes
				coord = { 64.6, 37.2, MAP.STORMWIND_CITY },
				classes = { WARRIOR },
				races = { NIGHTELF },
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1363, {	-- Mazen's Behest (1/2)
				qg = 338,	-- Mazen Mac'Nadir
				coord = { 51.8, 74.3, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 37,
			}),
			q(1364, {	-- Mazen's Behest (2/2)
				sourceQuest = 1363,	-- Mazen's Behest (1/2)
				qg = 5386,	-- Acolyte Dellis
				coord = { 51.4, 73.8, MAP.STORMWIND_CITY },
				maps = { MAP.SWAMP_OF_SORROWS },
				races = ALLIANCE_ONLY,
				lvl = 37,
				groups = {
					objective(1, {	-- 0/1 Khadgar's Essays on Dimensional Convergence
						provider = { "i", 6065 },	-- Khadgar's Essays on Dimensional Convergence
						crs = {
							1081,	-- Mire Lord
							14448,	-- Molt Thorn
							764,	-- Swampwalker
							765,	-- Swampwalker Elder
							766,	-- Tangled Horror
						},
					}),
					i(10747),	-- Teacher's Sash
					i(10748),	-- Wanderlust Boots
				},
			}),
			q(1861, {	-- Mirror Lake
				sourceQuest = 1860,	-- Speak with Jennea
				altQuests = { 1880 },	-- Mage-tastic Gizmonitor
				qg = 5497,	-- Jennea Cannon <Mage Trainer>
				coord = { 49.5, 85.8, MAP.STORMWIND_CITY },
				maps = { MAP.ELWYNN_FOREST },
				classes = { MAGE },
				races = ALLIANCE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Mirror Lake Water Sample
						providers = {
							{ "i", 7206 },	-- Mirror Lake Water Sample
							{ "i", 7207 },	-- Jennea's Flask
						},
						coord = { 28.0, 62.0, MAP.ELWYNN_FOREST },
					}),
					i(7508),	-- Ley Orb
					i(9513),	-- Ley Staff
				},
			}),
			q(6187, {	-- Order Must Be Restored
				sourceQuest = 6186,	-- The Blightcaller Cometh
				qg = 1748,	-- Highlord Bolvar Fordragon
				coord = { 79.8, 38.6, MAP.STORMWIND_CITY },
				maps = { MAP.EASTERN_PLAGUELANDS },
				races = ALLIANCE_ONLY,
				lvl = 56,
				groups = {
					objective(1, {	-- 0/1 Nathanos Blightcaller slain
						provider = { "n", 11878 },	-- Nathanos Blightcaller <Champion of the Banshee Queen>
						coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
					}),
					i(16996),	-- Gorewood Bow
					i(16997),	-- Stormrager
					i(16998),	-- Sacred Protector
				},
			}),
			q(334, {	-- Package for Thurman
				qg = 1428,	-- Rema Schneider
				coord = { 58.1, 67.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				qi = 2760,	-- Thurman's Sewing Kit
			}),
			q(97220, {	-- Philmor's Favor
				qg = 268511,	-- Manifest Clerk Philmor
				qi = 277119,	-- Gatehouse Shipment (PQI!)
				coord = { 30.4, 29.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 9,
			}),
			q(1940, {	-- Pristine Spider Silk
				sourceQuest = 1938,	-- Ur's Treatise on Shadow Magic
				qg = 5694,	-- High Sorcerer Andromath
				coord = { 48.7, 87.6, MAP.STORMWIND_CITY },
				maps = { MAP.DUSKWOOD },
				races = { HUMAN, GNOME },
				classes = { MAGE },
				lvl = 26,
				groups = {
					objective(1, {	-- 0/8 Pristine Spider Silk
						provider = { "i", 7267 },	-- Pristine Spider Silk
						crs = {
							949,	-- Carrion Recluse
							930,	-- Black Widow Hatchling
						},
					}),
				},
			}),
			q(97234, {	-- Reading Room
				qg = 268568,	-- Roy Lewells
				qi = 277158,	-- Wrapped Reading Material (PQI!)
				coord = { 38.6, 62.0, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 13,
			}),
			q(2281, {	-- Redridge Rendezvous
				sourceQuests = {
					2260,	-- Erion's Behest(Darnassus)
					2298,	-- Kingly Shakedown(Ironforge)
					2300,	-- SI:7(Elwynn Forest)
				},
				qg = 6946,	-- Renzik "The Shiv" <SI:7 Operative>
				coord = { 78.8, 70.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				lvl = 16,
			}),
			q(1919, {	-- Report to Jennea
				qg = 7312,	-- Dink <Mage Trainer>
				coord = { 26.8, 8.6, MAP.IRONFORGE },
				races = { HUMAN, GNOME },
				classes = { MAGE },
				isBreadcrumb = true,
				lvl = 15,
			}),
			q(6285, {	-- Return to Lewis
				sourceQuest = 6261,	-- Dungar Longdrink
				qg = 352,	-- Dungar Longdrink <Gryphon Master>
				qi = 16115,	-- Osric's Crate (PQI!)
				coord = { 71.0, 72.5, MAP.STORMWIND_CITY },
				maps = { MAP.WESTFALL },
				races = { HUMAN },
				lvl = 10,
			}),
			q(5631, {	-- Returning Home [Stormwind City]
				altQuests = {
					5627,	-- Returning Home [Darnassus]
					5628,	-- Returning Home [Elwynn Forest]
					5629,	-- Returning Home [Teldrassil]
					5630,	-- Returning Home [Dun Morogh]
					5632,	-- Returning Home [Stormwind City]
					5633,	-- Returning Home [Ironforge]
				},
				qg = 5489,	-- Brother Joshua <Priest Trainer>
				coord = { 38.6, 26.8, MAP.STORMWIND_CITY },
				classes = { PRIEST },
				races = { NIGHTELF },
				lvl = 10,
				groups = {
					r(10797, {	-- Starshards (Rank 1)
						rank = 1,
					}),
				},
			}),
			q(5632, {	-- Returning Home [Stormwind City]
				altQuests = {
					5627,	-- Returning Home [Darnassus]
					5628,	-- Returning Home [Elwynn Forest]
					5629,	-- Returning Home [Teldrassil]
					5630,	-- Returning Home [Dun Morogh]
					5631,	-- Returning Home [Stormwind City]
					5633,	-- Returning Home [Ironforge]
				},
				qg = 11397,	-- Nara Meideros <Priest Trainer>
				coord = { 20.8, 50.2, MAP.STORMWIND_CITY },
				classes = { PRIEST },
				races = { NIGHTELF },
				lvl = 10,
				groups = {
					r(10797, {	-- Starshards (Rank 1)
						rank = 1,
					}),
				},
			}),
			q(393, {	-- Shadow of the Past
				sourceQuest = 392,	-- The Curious Visitor
				qg = 1646,	-- Baros Alexston <City Architect>
				qi = 8687,	-- Sealed Description of Thredd's Visitor
				coord = { 57.7, 47.9, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
			}),
			q(97237, {	-- Shelf Picked
				sourceQuest = 97234,	-- Reading Room
				qg = 2504,	-- Donyal Tovald <Librarian>
				coord = { 75.2, 30.2, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 13,
				sym = {{ "select", "itemID",
					20709,	-- Rumsey Rum Light
					1179,	-- Ice Cold Milk
				}},
				groups = {
					objective(1, {	-- 0/1 Field Accounts of Horde Razings
						providers = {
							{ "i", 277196 },	-- Field Accounts of Horde Razings
							{ "o", 660731 },	-- Field Accounts of Horde Razings
						},
						coord = { 76.1, 31.0, MAP.STORMWIND_CITY },
					}),
					objective(2, {	-- 0/1 Trollbane Conquests
						providers = {
							{ "i", 277194 },	-- Trollbane Conquests
							{ "o", 660730 },	-- Trollbane Conquests
						},
						coord = { 75.6, 30.5, MAP.STORMWIND_CITY },
					}),
					objective(3, {	-- 0/1 The Forsaken Ally
						providers = {
							{ "i", 277195 },	-- The Forsaken Ally
							{ "o", 660729 },	-- The Forsaken Ally
						},
						coord = { 76.4, 30.4, MAP.STORMWIND_CITY },
					}),
					objective(4, {	-- 0/1 Cycles of Morality
						providers = {
							{ "i", 277197 },	-- Cycles of Morality
							{ "o", 660732 },	-- Cycles of Morality
						},
						coord = { 76.3, 29.2, MAP.STORMWIND_CITY },
					}),
				},
			}),
			q(2206, {	-- Snatch and Grab
				sourceQuest = 2205,	-- Seek out SI:7
				qg = 332,	-- Master Mathias Shaw <Leader of SI:7>
				coord = { 78.3, 70.7, MAP.STORMWIND_CITY },
				maps = { MAP.ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Defias Shipping Schedule
						provider = { "i", 7675 },	-- Defias Shipping Schedule
						coord = { 48.2, 87.6, MAP.ELWYNN_FOREST },
						cr = 6846,	-- Defias Dockmaster
					}),
					i(7298),	-- Blade of Cunning
				},
			}),
			q(81762, {	-- Some Good News
				sourceQuest = 79970,	-- Aeonas the Vindicated
				qg = 218160,	-- Aeonas the Vindicated <Former Paladin of the Silver Hand>
				coord = { 37.6, 31.6, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 45,
			}),
			q(343, {	-- Speaking of Fortitude
				qg = 1444,	-- Brother Kristoff
				coord = { 55.0, 54.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 20,
			}),
			q(353, {	-- Stormpike's Delivery
				sourceQuest = 1097,	-- Elmore's Task
				qg = 1416,	-- Grimand Elmore
				qi = 2806,	-- Package for Stormpike (PQI!)
				coord = { 59.7, 33.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
			}),
			q(579, {	-- Stormwind Library
				qg = 2504,	-- Donyal Tovald <Librarian>
				qi = 3898,	-- Library Scrip
				coord = { 75.2, 30.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				repeatable = true,
				groups = {
					i(3899),	-- Legends of the Gurubashi, Volume 3
					i(2154),	-- The Story of Morgan Ladimore
				},
			}),
			q(1688, {	-- Surena Caledon
				sourceQuests = {
					1685,	-- Gakin's Summons (Voidwalker)
					1715,	-- The Slaughtered Lamb
				},
				qg = 6122,	-- Gakin the Darkbinder
				coord = { 39.2, 85.2, MAP.STORMWIND_CITY },
				maps = { MAP.ELWYNN_FOREST },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				lvl = 10,
				groups = {
					objective(1, {	-- Surena's Choker
						provider = { "i", 6810 },	-- Surena's Choker
						coord = { 71.0, 80.6, MAP.ELWYNN_FOREST },
						cr = 881,	-- Surena Caledon
					}),
				},
			}),
			q(434, {	-- The Attack!
				sourceQuest = 2746,	-- Items of Some Consequence
				qg = 7766,	-- Tyrion
				coord = { 73.2, 35.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
				groups = {
					objective(1, {	-- 0/1 Lord Gregor Lescovar slain
						provider = { "n", 1754 },	-- Lord Gregor Lescovar
					}),
					objective(2, {	-- 0/1 Marzon the Silent Blade slain
						provider = { "n", 1755 },	-- Marzon the Silent Blade
					}),
				},
			}),
			q(65603, {	-- The Binding (Incubus) [Stormwind City]
				sourceQuest = 65602,	-- What Is Love?
				qg = 6122,	-- Gakin the Darkbinder
				coord = { 39.2, 85.2, MAP.STORMWIND_CITY },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Summoned Incubus slain
						providers = {
							{ "n", 185335 },	-- Summoned Incubus
							{ "i", 190186 },	-- Wooden Figurine
						},
					}),
					recipe(713),	-- Summon Incubus
					i(22243),	-- Small Soul Pouch
				},
			}),
			q(1739, {	-- The Binding (Succubus) [Stormwind City]
				sourceQuest = 1738,	-- Heartswood
				qg = 6122,	-- Gakin the Darkbinder
				coord = { 39.2, 85.2, MAP.STORMWIND_CITY },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Summoned Succubus slain
						providers = {
							{ "n", 5677 },	-- Summoned Succubus
							{ "i", 6913 },	-- Heartswood Core
						},
					}),
					recipe(712),	-- Summon Succubus
					i(22243),	-- Small Soul Pouch
				},
			}),
			q(1689, {	-- The Binding (Voidwalker) [Stormwind City]
				sourceQuest = 1688,	-- Surena Caledon
				qg = 6122,	-- Gakin the Darkbinder
				coord = { 39.2, 85.2, MAP.STORMWIND_CITY },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Summoned Voidwalker slain
						providers = {
							{ "n", 5676 },	-- Summoned Voidwalker
							{ "i", 6928 },	-- Bloodstone Choker
						},
					}),
					recipe(697),	-- Summon Voidwalker
				},
			}),
			q(392, {	-- The Curious Visitor
				sourceQuest = 391,	-- The Stockage Riots
				qg = 1719,	-- Warden Thelwater
				qi = 8687,	-- Sealed Description of Thredd's Visitor
				coord = { 51.6, 69.4, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
			}),
			q(7646, {	-- The Divination Scryer
				sourceQuest = 7644,	-- Blessed Arcanite Barding
				qg = 928,	-- Lord Grayson Shadowbreaker <Paladin Trainer>
				coord = { 48.6, 50.0, MAP.STORMWIND_CITY },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
				groups = {
					objective(1, {	-- 0/1 Azerothian Diamond
						cost = {{ "i", 12800, 1 }},	-- Azerothian Diamond
					}),
					objective(2, {	-- 0/1 Pristine Black Diamond
						cost = {{ "i", 18335, 1 }},	-- Pristine Black Diamond
					}),
				},
			}),
			q(6182, {	-- The First and the Last
				qg = 1748,	-- Highlord Bolvar Fordragon
				coord = { 79.8, 38.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 56,
			}),
			q(99435, {	-- The Great Masquerade
				qg = 17804,	-- Squire Rowe
				coord = { 74.0, 90.4, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 50,
				groups = {
					objective(1),	-- 0/1 Reginald's March
					objective(2),	-- 0/1 Reginald's March
				},
			}),
			q(394, {	-- The Head of the Beast
				sourceQuest = 434,	-- The Attack!
				qg = 482,	-- Elling Trias <Master of Cheese>
				coord = { 66.0, 74.1, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 16,
			}),
			q(1274, {	-- The Missing Diplomat (1/17)
				qg = 4982,	-- Thomas <Altar Boy>
				coord = { 49.6, 44.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1241, {	-- The Missing Diplomat (2/17)
				sourceQuest = 1274,	-- The Missing Diplomat (1/17)
				qg = 4960,	-- Bishop DeLavey
				qi = 5948,	-- Letter to Jorgen
				coord = { 80.3, 44.1, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1242, {	-- The Missing Diplomat (3/17)
				sourceQuest = 1241,	-- The Missing Diplomat (2/17)
				qg = 4959,	-- Jorgen
				qi = 5946,	-- Sealed Note to Elling
				coord = { 76.3, 85.1, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1243, {	-- The Missing Diplomat (4/17)
				sourceQuest = 1242,	-- The Missing Diplomat (3/17)
				qg = 482,	-- Elling Trias <Master of Cheese>
				qi = 5960,	-- Sealed Note to Watcher Backus
				coord = { 66.0, 74.1, MAP.STORMWIND_CITY },
				maps = { MAP.DUSKWOOD },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1244, {	-- The Missing Diplomat (5/17)
				sourceQuest = 1243,	-- The Missing Diplomat (4/17)
				qg = 840,	-- Watcher Backus
				coord = { 73.21, 38.81, MAP.DUSKWOOD },
				races = ALLIANCE_ONLY,
				lvl = 28,
				groups = {
					objective(1, {	-- 0/1 Defias Docket
						providers = {
							{ "o", 21052 },	-- Defias Strongbox
							{ "i", 5947 },	-- Defias Docket
						},
						coord = { 24.0, 72.1, MAP.DUSKWOOD },
					}),
				},
			}),
			q(1245, {	-- The Missing Diplomat (6/17)
				sourceQuest = 1244,	-- The Missing Diplomat (5/17)
				qg = 840,	-- Watcher Backus
				qi = 5947,	-- Defias Docket
				coord = { 73.21, 38.81, MAP.DUSKWOOD },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1246, {	-- The Missing Diplomat (7/17)
				sourceQuest = 1245,	-- The Missing Diplomat (6/17)
				qg = 482,	-- Elling Trias <Master of Cheese>
				coord = { 66.0, 74.1, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1447, {	-- The Missing Diplomat (8/17)
				description = [[~L.DASHEL_STONEFIST_WILL_SPAWN_LEVEL_ADDS_TO_FIGHT_DESCRIPTION]],
				sourceQuest = 1246,	-- The Missing Diplomat (7/17)
				qg = 4961,	-- Dashel Stonefist
				coord = { 74.3, 59.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1247, {	-- The Missing Diplomat (9/17)
				sourceQuest = 1447,	-- The Missing Diplomat (8/17)
				qg = 4961,	-- Dashel Stonefist
				coord = { 74.3, 59.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1248, {	-- The Missing Diplomat (10/17)
				sourceQuest = 1247,	-- The Missing Diplomat (9/17)
				qg = 482,	-- Elling Trias <Master of Cheese>
				coord = { 66.0, 74.1, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(2758, {	-- The Origins of Smithing
				qg = 7798,	-- Hank the Hammer
				coord = { 63.0, 36.4, MAP.STORMWIND_CITY },
				requireSkill = BLACKSMITHING,
				learnedAt = 210,
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/6 Golden Scale Bracers
						cost = {{ "i", 6040, 6 }},	-- 6x Golden Scale Bracers
					}),
					i(9367, {	-- Plans: Golden Scale Gauntlets (RECIPE!)
						description = [[~L.THIS_ITEM_CAN_BE_SOLD_ON_THE_NEUTRAL_DESCRIPTION]],
					}),
				},
			}),
			q(543, {	-- The Perenolde Tiara
				qg = 2285,	-- Count Remington Ridgewell
				coord = { 76.9, 47.8, MAP.STORMWIND_CITY },
				maps = { MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Perenolde Tiara
						provider = { "i", 3684 },	-- Perenolde Tiara
						coord = { 39.6, 52.8, MAP.ALTERAC_MOUNTAINS },
						cr = 2417,	-- Grel'borg the Miser
					}),
				},
			}),
			q(2998, {	-- The Tome of Divinity (1a/10)
				altQuests = {
					3681,	-- The Tome of Divinity (1b/10)
					1787,	-- The Tome of Divinity (8)
				},
				qg = 927,	-- Brother Wilhelm
				coord = { 41.0, 66.0, MAP.ELWYNN_FOREST },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
			}),
			q(3681, {	-- The Tome of Divinity (1b/10)
				altQuests = {
					2998,	-- The Tome of Divinity (1a/10)
					1787,	-- The Tome of Divinity (8)
				},
				qg = 5149,	-- Brandur Ironhammer <Paladin Trainer>
				coord = { 23.4, 6.2, MAP.IRONFORGE },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
			}),
			q(1641, {	-- The Tome of Divinity (2/10)
				sourceQuests = {
					2998,	-- The Tome of Divinity (1a/10)
					3681,	-- The Tome of Divinity (1b/10)
				},
				altQuests = { 1787 },	-- The Tome of Divinity (8)
				qg = 6171,	-- Duthorian Rall
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
				collectible = false,	-- the server never flags this quest as completed
			}),
			q(1642, {	-- The Tome of Divinity (3/10)
				sourceQuest = 1641,	-- The Tome of Divinity (2/10)
				qs = 6775,	-- Tome of Divinity (QS!)
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
			}),
			q(1643, {	-- The Tome of Divinity (4/10)
				sourceQuest = 1642,	-- The Tome of Divinity (3/10)
				qg = 6171,	-- Duthorian Rall
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
			}),
			q(1644, {	-- The Tome of Divinity (5/10)
				sourceQuest = 1643,	-- The Tome of Divinity (4/10)
				qg = 6174,	-- Stephanie Turner
				coord = { 63.8, 72.2, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
				groups = {
					objective(1, {	-- 0/10 Linen Cloth
						cost = {{ "i", 2589, 10 }},	-- 10x Linen Cloth
					}),
				},
			}),
			q(1780, {	-- The Tome of Divinity (6/10)
				sourceQuest = 1644,	-- The Tome of Divinity (5/10)
				qg = 6174,	-- Stephanie Turner
				coord = { 63.8, 72.2, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
			}),
			q(1781, {	-- The Tome of Divinity (7/10)
				sourceQuest = 1780,	-- The Tome of Divinity (6/10)
				qg = 6171,	-- Duthorian Rall
				qi = 6866,	-- Symbol of Life
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
			}),
			q(1786, {	-- The Tome of Divinity (8/10)
				sourceQuest = 1781,	-- The Tome of Divinity (7/10)
				qg = 6173,	-- Gazin Tenorm
				coord = { 49.5, 44.9, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
				groups = {
					q(1790, {	-- The Symbol of Life
						qg = 6171,	-- Duthorian Rall
						coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Symbol of Life
								questID = 1786,	-- The Tome of Divinity (8/10)
								provider = { "i", 6866 },	-- Symbol of Life
							}),
						},
					}),
				},
			}),
			q(1787, {	-- The Tome of Divinity (9/10)
				sourceQuest = 1786,	-- The Tome of Divinity (8/10)
				qg = 6172,	-- Henze Faulk
				coord = { 72.6, 51.6, MAP.ELWYNN_FOREST },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
				groups = {
					objective(1, {	-- 0/1 Defias Script
						provider = { "i", 6846 },	-- Defias Script
						cr = 474,	-- Defias Rogue Wizard
					}),
				},
			}),
			q(1788, {	-- The Tome of Divinity (10/10)
				sourceQuest = 1787,	-- The Tome of Divinity (9/10)
				qg = 6173,	-- Gazin Tenorm
				coord = { 49.5, 44.9, MAP.STORMWIND_CITY },
				races = { HUMAN },
				classes = { PALADIN },
				lvl = 12,
				groups = {
					r(7328, {	-- Redemption [Rank 1]
						rank = 1,
					}),
				},
			}),
			q(1661, {	-- The Tome of Nobility
				sourceQuests = {
					4485,	-- The Tome of Nobility (Tiza Battleforge)
					4486,	-- The Tome of Nobility (Brandur Ironhammer)
				},
				qg = 6171,	-- Duthorian Rall
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 40,
				groups = {
					mount(13819),	-- Summon Warhorse
				},
			}),
			q(4486, {	-- The Tome of Nobility (Brandur Ironhammer)
				qg = 5149,	-- Brandur Ironhammer <Paladin Trainer>
				coord = { 23.6, 6.6, MAP.IRONFORGE },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(4485, {	-- The Tome of Nobility (Tiza Battleforge)
				qg = 6179,	-- Tiza Battleforge
				coord = { 27.4, 12.0, MAP.IRONFORGE },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(1649, {	-- The Tome of Valor (1/4)
				sourceQuests = {
					1794,	-- The Tome of Valor [Dwarf]
					1793,	-- The Tome of Valor [Human]
				},
				qs = 6776,	-- Tome of Valor (QS!)
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 20,
			}),
			q(1650, {	-- The Tome of Valor (2/4)
				sourceQuest = 1649,	-- The Tome of Valor (1/4)
				qg = 6171,	-- Duthorian Rall
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 20,
			}),
			q(1651, {	-- The Tome of Valor (3/4)
				sourceQuest = 1650,	-- The Tome of Valor (2/4)
				qg = 6182,	-- Daphne Stilwell
				coord = { 42.4, 88.4, MAP.WESTFALL },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 20,
				groups = {
					objective(1, {	-- Protect Daphne Stilwell
						provider = { "n", 6182 },	-- Daphne Stilwell
					}),
				},
			}),
			q(1652, {	-- The Tome of Valor (4/4)
				sourceQuest = 1651,	-- The Tome of Valor (3/4)
				qg = 6171,	-- Duthorian Rall
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 20,
				groups = {
					recipe(5502),	-- Sense Undead
					i(9607),	-- Bastion of Stormwind
				},
			}),
			q(1794, {	-- The Tome of Valor [Dwarf]
				qg = 5149,	-- Brandur Ironhammer <Paladin Trainer>
				coord = { 23.6, 6.4, MAP.IRONFORGE },
				classes = { PALADIN },
				races = { DWARF },
				repeatable = true,
				lvl = 20,
			}),
			q(1793, {	-- The Tome of Valor [Human]
				qg = 6171,	-- Duthorian Rall
				coord = { 50.5, 47.5, MAP.STORMWIND_CITY },
				classes = { PALADIN },
				races = { HUMAN },
				repeatable = true,
				lvl = 20,
			}),
			q(2607, {	-- The Touch of Zanzil (1/3)
				sourceQuest = 2359,	-- Klaven's Tower
				qg = 332,	-- Master Mathias Shaw <Leader of SI:7>
				coord = { 78.3, 70.7, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				lvl = 20,
			}),
			q(2608, {	-- The Touch of Zanzil (2/3)
				sourceQuest = 2607,	-- The Touch of Zanzil (1/3)
				qg = 7207,	-- Doc Mixilpixil
				coord = { 80.1, 69.9, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				lvl = 20,
				groups = {
					objective(1, {	-- Diagnosis Complete
						description = [[~L.TYPE_LAY_TO_LIE_DOWN_TO_BE_EXAMINED_DESCRIPTION]],
					}),
				},
			}),
			q(2609, {	-- The Touch of Zanzil (3/3)
				sourceQuest = 2608,	-- The Touch of Zanzil (2/3)
				qg = 7207,	-- Doc Mixilpixil
				coord = { 80.1, 69.9, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Simple Wildflowers
						provider = { "i", 3421 },	-- Simple Wildflowers
						coord = { 69.6, 71.6, MAP.STORMWIND_CITY },
						crs = {
							1302,	-- Bernard Gump <Florist>
							1303,	-- Felicia Gump <Herbalism Supplies>
						},
					}),
					objective(2, {	-- 0/1 Leaded Vial
						cost = {{ "i", 3372, 1 }},	-- Leaded Vial
					}),
					objective(3, {	-- 0/1 Bronze Tube
						cost = {{ "i", 4371, 1 }},	-- Bronze Tube
					}),
					objective(4, {	-- 0/1 Spool of Light Chartreuse Silk Thread
						providers = {
							{ "i",   8431 },	-- Spool of Light Chartreuse Silk Thread
							{ "o", 140911 },	-- Spool of Light Chartreuse Silk Thread
						},
						coord = { 50.4, 60.2, MAP.STORMWIND_CITY },
					}),
					i(8432),	-- Eau de Mixilpixil
				},
			}),
			q(7641, {	-- The Work of Grimand Elmore
				sourceQuest = 7640,	-- Exorcising Terrordale
				qg = 928,	-- Lord Grayson Shadowbreaker <Paladin Trainer>
				coord = { 48.6, 50.0, MAP.STORMWIND_CITY },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
			}),
			q(7639, {	-- To Show Due Judgment
				sourceQuest = 7637,	-- Emphasis on Sacrifice
				qg = 11406,	-- High Priest Rohan <Priest Trainer>
				qi = 18819,	-- Rohan's Exorcism Censer
				coord = { 25.0, 8.2, MAP.IRONFORGE },
				classes = { PALADIN },
				races = ALLIANCE_PALADINS,
				lvl = 60,
			}),
			q(1449, {	-- To The Hinterlands
				sourceQuest = 1448,	-- In Search of The Temple
				qg = 5384,	-- Brohann Caskbelly <Explorers' League>
				coord = { 69.5, 40.4, MAP.STORMWIND_CITY },
				maps = { MAP.THE_HINTERLANDS },
				races = ALLIANCE_ONLY,
				lvl = 38,
			}),
			q(1938, {	-- Ur's Treatise on Shadow Magic
				sourceQuest = 1939,	-- High Sorcerer Andromath
				qg = 5694,	-- High Sorcerer Andromath
				coord = { 48.7, 87.6, MAP.STORMWIND_CITY },
				maps = { MAP.REDRIDGE_MOUNTAINS },
				races = ALLIANCE_ONLY,
				classes = { MAGE },
				lvl = 26,
				groups = {
					objective(1, {	-- 0/1 Ur's Treatise on Shadow Magic
						providers = {
							{ "i",   7266 },	-- Ur's Treatise on Shadow Magic
							{ "o", 103628 },	-- Ur's Treatise on Shadow Magic
						},
						coord = { 70.6, 37.6, MAP.REDRIDGE_MOUNTAINS },
						description = [[~L.LOCATED_IN_ONE_OF_THE_BOOKSHELVES_AT_THE_DESCRIPTION]],
					}),
				},
			}),
			q(65602, {	-- What Is Love?
				sourceQuest = 1716,	-- Devourer of Souls [Stormwind City]
				qg = 6122,	-- Gakin the Darkbinder
				coord = { 39.2, 85.2, MAP.STORMWIND_CITY },
				maps = { MAP.ASHENVALE },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Wooden Figurine
						providers = {
							{ "i", 190309 },	-- Wooden Figurine
							{ "o", 375544 },	-- Wooden Figurine
							{ "o", createCustomObject({	-- Archaeologist's Cart [Couldn't find the proper objectID, so I faked it.]
								readable = "Archaeologist's Cart",
								text = {
									en = "Archaeologist's Cart",
									-- TODO: de = "",
									-- TODO: es = "",
									-- TODO: mx = "",
									-- TODO: fr = "",
									-- TODO: it = "",
									-- TODO: ko = "",
									-- TODO: pt = "",
									-- TODO: ru = "",
									cn = "考古学家的车",
									tw = "考古學家的推車",
								},
							}) },
							{ "i", 190308 },	-- Burning Torch
						},
						coord = { 26.0, 22.0, MAP.ASHENVALE },
					}),
					i(190308, {	-- 0/1 Burning Torch
						description = [[~L.YOU_CAN_LIGHT_THE_TORCH_USING_A_CAMPFIRE_DESCRIPTION]],
						providers = {
							{ "i", 190307 },	-- Unlit Torch
							{ "o", createCustomObject({	-- Unlit Torch [Couldn't find the proper objectID, so I faked it.]
								readable = "Unlit Torch",
								model = 201129,
								icon = 135434,
								text = {
									en = "Unlit Torch",
									de = "Nicht angezündete Fackel",
									es = "Antorcha apagada",
									-- TODO: mx = "",
									fr = "Torche éteinte",
									it = "Unlit Torch",
									ko = "불을 붙이지 않은 횃불",
									pt = "Tocha Apagada",
									ru = "Незажженный факел",
									cn = "未点燃的火把",
									tw = "未點燃的火把",
								},
							}) },
						},
						coords = {
							{ 26.79, 22.42, MAP.ASHENVALE },
							{ 15.0, 31.0, MAP.ASHENVALE },
						},
					}),
				},
			}),
			q(332, {	-- Wine Shop Advert
				--sourceQuest = 61,	-- Shipment to Stormwind
				qg = 1432,	-- Renato Gallina
				coord = { 63.8, 73.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				qi = 2722,	-- Wine Ticket (PQI!)
				sym = {{ "select", "itemID", 2723 }},	-- Bottle of Dalaran Noir
			}),
			q(397, {	-- You Have Served Us Well
				sourceQuest = 336,	-- A Noble Brew (2/2)
				qg = 1435,	-- Zardeth of the Black Claw
				coord = { 40.1, 85.3, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				classes = { WARLOCK },
				lvl = 25,
				groups = {
					i(3556),	-- Dread Mage Hat
				},
			}),
		}),
		n(RARES, {
			n(3581, {	-- Sewer Beast
				coords = {
					{ 49.8, 22.6, MAP.STORMWIND_CITY },
					{ 53.8, 30.6, MAP.STORMWIND_CITY },
					{ 66.8, 32.2, MAP.STORMWIND_CITY },
					{ 62.6, 38.0, MAP.STORMWIND_CITY },
					{ 66.6, 57.0, MAP.STORMWIND_CITY },
					{ 62.4, 50.2, MAP.STORMWIND_CITY },
					{ 35.2, 42.4, MAP.STORMWIND_CITY },
					{ 38.6, 47.4, MAP.STORMWIND_CITY },
					{ 31.4, 64.4, MAP.STORMWIND_CITY },
					{ 34.2, 60.2, MAP.STORMWIND_CITY },
					{ 50.0, 69.6, MAP.STORMWIND_CITY },
					{ 47.2, 61.6, MAP.STORMWIND_CITY },
				},
				groups = {
					i(282047, {	-- Baby Crocolisk
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		n(VENDORS, {
			n(1294, {	-- Aldric Moore <Mail Armor Merchant>
				coords = {
					{ 54.8, 55.2, MAP.STORMWIND_CITY },
					{ 54.8, 55.6, MAP.STORMWIND_CITY },
					{ 62.0, 67.2, MAP.STORMWIND_CITY },
				},
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CHAINMAIL,	-- Chainmail
						SymSelector.VENDOR_LIGHT_MAIL,	-- Light Mail
						SymSelector.VENDOR_SCALEMAIL,	-- Scalemail
					},
					{ "pop" },
				},
			}),
			n(258568, {	-- Antonio Bolero
				coord = { 53.5, 81.8, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_TAILORING_REAGENT_BAGS"),
					{ "pop" },
				},
			}),
			n(1310, {	-- Evan Larson
				coord = { 52.5, 83.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					3889,	-- Russet Hat
					3890,	-- Studded Hat
					3891,	-- Augmented Chain Helm
					3892,	-- Embroidered Hat
					3893,	-- Reinforced Leather Cap
					3894,	-- Brigandine Helm
				}},
			}),
			n(1347, {	-- Alexandra Bolero <Tailoring Supplies>
				coord = { 53.2, 81.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(6274, {	-- Pattern: Blue Overalls (RECIPE!)
						isLimited = true,
					}),
					i(10325, {	-- Pattern: White Wedding Dress (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(1315, {	-- Allan Hafgan <Staves Merchant>
				coord = { 52.9, 75.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2527,	-- Battle Staff
					2535,	-- War Staff
				}},
			}),
			n(1312, {	-- Ardwyn Cailen <Wand Merchant>
				coord = { 52.8, 75.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					5239,	-- Blackbone Wand
					5210,	-- Burning Wand
					5236,	-- Combustible Wand
					5211,	-- Dusk Wand
					5209,	-- Gloom Wand
					5347,	-- Pestilent Wand
					5238,	-- Pitchwood Wand
					5208,	-- Smoldering Wand
				}},
			}),
			n(1349, {	-- Agustus Moulaine <Mail Armor Merchant>
				coord = { 53.6, 57.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_BRIGANDINE,	-- Brigandine
						SymSelector.VENDOR_PLATEMAIL,	-- Platemail
						SymSelector.VENDOR_POLISHED_SCALE,	-- Polished Scale
					},
					{ "pop" },
					{ "select", "itemID",
						2451,	-- Crested Heater Shield
						2448,	-- Heavy Pavise
						2446,	-- Kite Shield
						17189,	-- Metal Buckler
						17190,	-- Ornate Buckler
						17192,	-- Reinforced Targe
					},
				},
			}),
			n(1302, {	-- Bernard Gump <Florist>
				coord = { 69.6, 71.4, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(3422),	-- Beautiful Wildflowers
					i(3420),	-- Black Rose
					i(3424),	-- Bouquet of Black Roses
					i(3423),	-- Bouquet of White Roses
					i(3419),	-- Red Rose
					i(3421),	-- Simple Wildflowers
				},
			}),
			n(5514, {	-- Brooke Stonebraid <Mining Supplies>
				coord = { 59.2, 37.5, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "sub", "common_vendor", 4256 }},	-- Golnir Bouldertoe <Mining Supplies>
			}),
			n(1319, {	-- Bryan Cross <Shield Merchant>
				coord = { 69.6, 57.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2451,	-- Crested Heater Shield
					2448,	-- Heavy Pavise
					2446,	-- Kite Shield
					2445,	-- Large Metal Shield
					17189,	-- Metal Buckler
					17190,	-- Ornate Buckler
					17192,	-- Reinforced Targe
					17188,	-- Ringed Buckler
				}},
			}),
			n(12777, {	-- Captain Dirgehammer <Armor Quartermaster>
				description = [[~L.FOUND_WITHIN_THE_CHAMPIONS_HALL_DESCRIPTION]],
				sym = {	-- Premier Armor
					SymSelector.select("PREMIER_PVP_ALLIANCE"),
					{ "pop" },
					{ "exclude", "headerID", WEAPONS },
					{ "exclude", "itemID", 272698, 272699, 274969 },	-- Premier Sergeant's Cloak/Cape, Premier Master Sergeant's Insignia (Master Sergeant Biggins)
				},
				races = ALLIANCE_ONLY,
			}),
			n(12782, {	-- Captain O'Neal <Weapons Quartermaster>
				description = [[~L.FOUND_WITHIN_THE_CHAMPIONS_HALL_DESCRIPTION]],
				sym = {
					SymSelector.select("PREMIER_PVP_ALLIANCE"),
					{ "find", "headerID", WEAPONS },	-- Premier Grand Marshal Weapons
					{ "pop" },
				},
				races = ALLIANCE_ONLY,
			}),
			n(1291, {	-- Carla Granger <Cloth Armor Merchant>
				coord = { 62.2, 67.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_HEAVY_WEAVE,	-- Heavy Weave
						SymSelector.VENDOR_KNITTED,	-- Knitted
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
					},
					{ "pop" },
				},
				groups = {
					i(16059),	-- Common Brown Shirt
					i(3428),	-- Common Gray Shirt
					i(16060),	-- Common White Shirt
				},
			}),
			n(5494, {	-- Catherine Leland <Fishing Supplier>
				coord = { 55.0, 69.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					6330,	-- Recipe: Bristle Whisker Catfish (RECIPE!)
					6368,	-- Recipe: Rainbow Fin Albacore (RECIPE!)
				}},
				groups = {
					i(6325),	-- Recipe: Brilliant Smallfish (RECIPE!)
				},
			}),
			n(1307, {	-- Charys Yserian <Arcane Trinkets Vendor>
				coord = { 44.8, 86.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(4824, {	-- Blurred Axe
						isLimited = true,
					}),
					i(4825, {	-- Callous Axe
						isLimited = true,
					}),
					i(4829, {	-- Dreamer's Belt
						isLimited = true,
					}),
					i(4826, {	-- Marauder Axe
						isLimited = true,
					}),
					i(4828, {	-- Nightwind Belt
						isLimited = true,
					}),
					i(4827, {	-- Wizard's Belt
						isLimited = true,
					}),
				},
			}),
			n(1304, {	-- Darian Singh <Fireworks Vendor>
				coord = { 42.6, 76.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(18649, {	-- Schematic: Blue Firework (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(1314, {	-- Duncan Cullen <Light Armor Merchant>
				coord = { 53.2, 81.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CUIRBOULLI,	-- Cuirboulli
						SymSelector.VENDOR_EMBROIDERED,	-- Embroidered
						SymSelector.VENDOR_PADDED,	-- Padded
						SymSelector.VENDOR_REINFORCED_LEATHER,	-- Reinforced Leather
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_STUDDED,	-- Studded
					},
					{ "pop" },
				},
				groups = {
					i(2463),	-- Studded Doublet
				},
			}),
			n(483, {	-- Elaine Trias <Mistress of Cheese>
				coord = { 66.6, 73.4, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_CHEESE"),	-- Cheese
					{ "pop" },
				},
			}),
			n(5503, {	-- Eldraeith <Herbalism Supplier>
				coord = { 55.6, 85.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					22250,	-- Herb Pouch
				}},
			}),
			n(5483, {	-- Erika Tate <Cooking Supplier>
				coord = { 77.6, 53.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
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
				}},
			}),
			n(1303, {	-- Felicia Gump <Herbalism Supplier>
				coord = { 64.2, 60.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					3422,	-- Beautiful Wildflowers
					3420,	-- Black Rose
					3424,	-- Bouquet of Black Roses
					3423,	-- Bouquet of White Roses
					3419,	-- Red Rose
					3421,	-- Simple Wildflowers
				}},
			}),
			n(1298, {	-- Frederick Stover <Bow & Arrow Merchant>
				coord = { 58.6, 69.0, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					11303,	-- Fine Shortbow
					3027,	-- Heavy Recurve Bow
					11307,	-- Massive Longbow
					3026,	-- Reinforced Bow
					11306,	-- Sturdy Recurve
				}},
				groups = {
					i(287063, {	-- Serrated Knife
						isLimited = true,
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(1333, {	-- Gerik Koen <Two Handed Weapon Merchant>
				coord = { 73.2, 57.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2523,	-- Bullova
					2521,	-- Flamberge
					2531,	-- Great Axe
					2525,	-- War Hammer
					2533,	-- War Maul
					2529,	-- Zweihander
				}},
			}),
			n(1348, {	-- Gregory Ardus <Staff & Mace Merchant>
				coord = { 48.2, 54.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2492,	-- Cudgel
					925,	-- Flail
					1197,	-- Giant Mace
					2030,	-- Gnarled Staff
					2028,	-- Hammer
					928,	-- Long Staff
					852,	-- Mace
					924,	-- Maul
					854,	-- Quarter Staff
					2026,	-- Rock Hammer
					2493,	-- Wooden Mallet
				}},
			}),
			n(1289, {	-- Gunther Weller <Weapons Merchant>
				coord = { 64.0, 68.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					926,	-- Battle Axe
					2025,	-- Bearded Axe
					1198,	-- Claymore
					2029,	-- Cleaver
					851,	-- Cutlass
					922,	-- Dacian Falx
					927,	-- Double Axe
					2024,	-- Espadon
					925,	-- Flail
					1197,	-- Giant Mace
					2030,	-- Gnarled Staff
					2028,	-- Hammer
					853,	-- Hatchet
					15811,	-- Heavy Spear
					2207,	-- Jambiya
					2209,	-- Kris
					928,	-- Long Staff
					923,	-- Longsword
					852,	-- Mace
					924,	-- Maul
					2208,	-- Poniard
					854,	-- Quarter Staff
					2026,	-- Rock Hammer
					2027,	-- Scimitar
					15810,	-- Short Spear
					1196,	-- Tabar
				}},
			}),
			n(1324, {	-- Heinrich Stone <Blade Merchant>
				coord = { 77.0, 57.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2520,	-- Broadsword
					2528,	-- Falchion
					2526,	-- Main Gauche
					2534,	-- Rondel
				}},
			}),
			n(1318, {	-- Jessara Cordell <Enchanting Supplies>
				coord = { 53.0, 74.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_ENCHANTING_RECIPES"),
					{"pop"},
				},
			}),
			n(5565, {	-- Jillian Tanner <Leatherworking Supplies>
				coord = { 71.7, 62.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(252783, {	-- Pattern: Mystic Medium Armor Kit (RECIPE!)
						isLimited = true,
					}),
					i(252784, {	-- Pattern: Forceful Medium Armor Kit (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(1301, {	-- Julia Gallina
				coord = { 59.8, 77.4, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2723,	-- Bottle of Dalaran Noir
					2594,	-- Flagon of Dwarven Honeymead
					2593,	-- Flask of Stormwind Tawny
					2595,	-- Jug of Badlands Bourbon
					2596,	-- Skin of Dwarven Stout
				}},
			}),
			n(5512, {	-- Kaita Deepforge <Blacksmithing Supplies>
				coord = { 63.2, 37.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(12162, {	-- Plans: Hardened Iron Shortsword (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(5509, {	-- Kathrum Axehand <Axe Merchant>
				coord = { 59.6, 34.0, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2523,	-- Bullova
					2522,	-- Crescent Axe
					2530,	-- Francisca
					2531,	-- Great Axe
				}},
			}),
			n(340, {	-- Kendor Kabonka <Master of Cooking Recipes>
				coord = { 76.4, 53.0, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(2889),	-- Recipe: Beer Basted Boar Ribs (RECIPE!)
					i(3679),	-- Recipe: Blood Sausage (RECIPE!)
					i(2698),	-- Recipe: Cooked Crab Claw (RECIPE!)
					i(3681),	-- Recipe: Crocolisk Gumbo (RECIPE!)
					i(3678),	-- Recipe: Crocolisk Steak (RECIPE!)
					i(3682),	-- Recipe: Curiously Tasty Omelet (RECIPE!)
					i(3683),	-- Recipe: Gooey Spider Cake (RECIPE!)
					i(2697),	-- Recipe: Goretusk Liver Pie (RECIPE!)
					i(3680),	-- Recipe: Murloc Fin Soup (RECIPE!)
					i(2699),	-- Recipe: Redridge Goulash (RECIPE!)
					i(2701),	-- Recipe: Seasoned Wolf Kabob (RECIPE!)
					i(2700),	-- Recipe: Succulent Pork Ribs (RECIPE!)
					i(728),	-- Recipe: Westfall Stew (RECIPE!)
				},
			}),
			n(1295, {	-- Lara Moore <Leather Armor Merchant>
				coord = { 62.2, 67.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_ROUGH_LEATHER,	-- Rough Leather
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
				},
			}),
			n(12783, {	-- Lieutenant Karter <Mount Vendor>
				description = [[~L.FOUND_WITHIN_THE_CHAMPIONS_HALL_DESCRIPTION]],
				races = ALLIANCE_ONLY,
				groups = pvp({
					i(18243, {	-- Black Battlestrider (MOUNT!)
						cost = 1000000,	-- 100g
					}),
					i(18244, {	-- Black War Ram (MOUNT!)
						cost = 1000000,	-- 100g
					}),
					i(18241, {	-- Black War Steed (MOUNT!)
						cost = 1000000,	-- 100g
					}),
					i(18242, {	-- Black War Tiger (MOUNT!)
						cost = 1000000,	-- 100g
					}),
				}),
			}),
			n(8666, {	-- Lil Timmy <Boy with kittens>
				coord = { 64.0, 38.0, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(8489, {	-- White Kitten (PET!)
						isLimited = true,
					}),
				},
			}),
			n(8118, {	-- Lillian Singh <Holiday Fireworks Vendor>
				coord = { 62.6, 70.0, MAP.STORMWIND_CITY },
				description = [[~L.THIS_NPC_IS_ONLY_AVAILABLE_ON_JULY_4TH_DESCRIPTION]],
				races = ALLIANCE_ONLY,
				groups = {
					i(8626),	-- Blue Sparkler
					i(8625),	-- White Sparkler
					i(8624),	-- Red Sparkler
				},
			}),
			n(1297, {	-- Lina Stover <Bow & Gun Merchant>
				coord = { 58.6, 68.8, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					3024,	-- BKP 2700 "Enforcer"
					3027,	-- Heavy Recurve Bow
					2506,	-- Hornwood Recurve Bow
					2511,	-- Hunter's Boomstick
					2507,	-- Laminated Recurve Bow
					3023,	-- Large Bore Blunderbuss
					2509,	-- Ornate Blunderbuss
					2505,	-- Polished Shortbow
					3026,	-- Reinforced Bow
					2504,	-- Worn Shortbow
				}},
			}),
			n(1299, {	-- Lisbeth Schneider <Clothier>
				coord = { 58.2, 67.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(3426),	-- Bold Yellow Shirt
					i(3428),	-- Common Gray Shirt
					i(3427),	-- Stylish Black Shirt
					i(13896),	-- Dark Green Wedding Hanbok
					i(13898),	-- Royal Dangui
					i(13897),	-- White Traditional Hanbok
				},
			}),
			n(1287, {	-- Marda Weller <Weapons Merchant>
				coord = { 64.0, 68.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					926,	-- Battle Axe
					2025,	-- Bearded Axe
					1198,	-- Claymore
					2029,	-- Cleaver
					851,	-- Cutlass
					922,	-- Dacian Falx
					927,	-- Double Axe
					2024,	-- Espadon
					15808,	-- Fine Light Crossbow
					925,	-- Flail
					1197,	-- Giant Mace
					2030,	-- Gnarled Staff
					2028,	-- Hammer
					853,	-- Hatchet
					15809,	-- Heavy Crossbow
					2207,	-- Jambiya
					2209,	-- Kris
					15807,	-- Light Crossbow
					928,	-- Long Staff
					923,	-- Longsword
					852,	-- Mace
					924,	-- Maul
					2208,	-- Poniard
					854,	-- Quarter Staff
					2026,	-- Rock Hammer
					2027,	-- Scimitar
					1196,	-- Tabar
				}},
			}),
			n(1313, {	-- Maria Lumere <Alchemy Supplies>
				coord = { 55.6, 85.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				groups = {
					i(9301, { isLimited = true }),	-- Recipe: Elixir of Shadow Power (RECIPE!)
				},
			}),
			n(12781, {	-- Master Sergeant Biggins <Officer Accessories Quartermaster>
				description = [[~L.FOUND_WITHIN_THE_CHAMPIONS_HALL_DESCRIPTION]],
				sym = {{ "select", "itemID", 272698, 272699, 274969 }},	-- Premier Sergeant's Cloak/Cape, Premier Master Sergeant's Insignia
				races = ALLIANCE_ONLY,
				groups = pvp({
					i(18606),	-- Alliance Battle Standard
					i(18839),	-- Combat Healing Potion
					i(18841),	-- Combat Mana Potion
					i(272694),	-- Private's Tabard
					i(274445, {	-- Greater Insignia of the Alliance
						cost = {
							{ "g", 15000 },	-- 1g 50s
							{ "c", 1792, 5250 },	-- x5250 Honor Points
						},
					}),
					i(272695),	-- Knight's Colors
				}),
			}),
			n(1339, {	-- Mayda Thane <Cobbler>
				coords = {
					{ 67.0, 43.2, MAP.STORMWIND_CITY },
					{ 71.4, 57.8, MAP.STORMWIND_CITY },
					{ 71.6, 57.8, MAP.STORMWIND_CITY },
				},
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2420,	-- Augmented Chain Boots
					2426,	-- Brigandine Boots
					2438,	-- Embroidered Boots
					2473,	-- Reinforced Leather Boots
					2432,	-- Russet Boots
					2467,	-- Studded Boots
				}},
			}),
			n(1323, {	-- Osric Strang <Heavy Armor Merchant>
				coord = { 77.0, 61.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_BRIGANDINE,	-- Brigandine
						SymSelector.VENDOR_PLATEMAIL,	-- Platemail
						SymSelector.VENDOR_POLISHED_SCALE,	-- Polished Scale
					},
					{ "pop" },
					{ "select", "itemID",
						2451,	-- Crested Heater Shield
						2448,	-- Heavy Pavise
						2446,	-- Kite Shield
						17189,	-- Metal Buckler
						17190,	-- Ornate Buckler
						17192,	-- Reinforced Targe
					},
				},
			}),
			n(5193, {	-- Rebecca Laughlin <Tabard Designer>
				coord = { 64.0, 77.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID", 5976 }},	-- Guild Tabard
			}),
			n(277, {	-- Roberto Pupellyverbos <Merlot Connoisseur>
				coord = { 59.4, 77.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2723,	-- Bottle of Dalaran Noir
					2594,	-- Flagon of Dwarven Honeymead/Mead
					2593,	-- Flask of Stormwind Tawny
					2595,	-- Jug of Badlands Bourbon
					2596,	-- Skin of Dwarven Stout
				}},
				groups = {
					i(1941),	-- Cask of Merlot
				},
			}),
			n(1320, {	-- Seoman Griffith <Leather Armor Merchant>
				coord = { 72.0, 62.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_REINFORCED_LEATHER,	-- Reinforced Leather
						SymSelector.VENDOR_STUDDED,	-- Studded
					},
					{ "pop" },
					{ "select", "itemID",
						2463,	-- Studded Doublet
					},
				},
			}),
			n(1350, {	-- Theresa Moulaine <Robe Vendor>
				coord = { 53.4, 58.0, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_ROBES"),	-- Robes
					{ "pop" },
				},
			}),
			n(5510, {	-- Thulman Flintcrag <Guns Vendor>
				coord = { 61.8, 36.2, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2509,	-- Ornate Blunderbuss
					2510,	-- Solid Blunderbuss
				}},
			}),
			n(1285, {	-- Thurman Mullby <General Goods Vendor>
				coord = { 64.4, 72.0, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					3111,	-- Crude Throwing Axe
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					3108,	-- Heavy Throwing Dagger
					1179,	-- Ice Cold Milk
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
					2947,	-- Small Throwing Knife
					3131,	-- Weighted Throwing Axe
					15327,	-- Wicked Throwing Dagger
				}},
			}),
			n(1341, {	-- Wilhelm Strang <Mail Armor Merchant>
				coord = { 77.2, 61.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_POLISHED_SCALE,	-- Polished Scale
						SymSelector.VENDOR_SCALEMAIL,	-- Scalemail
					},
					{ "pop" },
				},
			}),
			n(1309, {	-- Wynne Larson <Robe Merchant>
				coord = { 52.0, 83.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_ROBES"),	-- Robes
					{ "pop" },
				},
			}),
		}),
	},
});
root(ROOTS.HiddenQuestTriggers, {
	q(94776, {	-- Divine Grace
		description = GETS_MARKED_AS_COMPLETED_ALONGSIDE_THE_HUMAN_PRIEST_DESCRIPTION,
		timeline = { TIMELINE.ADDED_1_60_1 },
		classes = { PRIEST },
		races = { HUMAN },
	}),
	q(94779, {	-- Divine Grace
		description = GETS_MARKED_AS_COMPLETED_ALONGSIDE_THE_HUMAN_PRIEST_DESCRIPTION,
		timeline = { TIMELINE.ADDED_1_60_1 },
		classes = { PRIEST },
		races = { HUMAN },
	}),
});
