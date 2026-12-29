---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.KALIMDOR, MAP.MOONGLADE, {
	lore = "Moonglade is both home of the Cenarion Circle and a haven for all druids. It is an uncorrupted neutral zone, protected by mountains and shrouded in green light, without any hostile mobs or gathering resources. The main village of Nighthaven is maintained by the Cenarion Circle and features druid trainers and a rare robe vendor, Geenia Sunshadow, who sells items like Formal Dangui.",
	icon = 135758,
	groups = {
		n(ACHIEVEMENTS, {
			ach(855),	-- Explore Moonglade
		}),
		explorationHeader({
			exploration(656),	-- Lake Elune'ara
			exploration(493),	-- Moonglade
			exploration(2361),	-- Nighthaven
			exploration(2362),	-- Shrine of Remulos
		}),
		n(FLIGHT_PATHS, {
			fp(49, {	-- Moonglade
				cr = 10897,	-- Sindrayl <Hippogryph Master>
				coord = { 48.0, 67.2, MAP.MOONGLADE },
				races = ALLIANCE_ONLY,
			}),
			fp(69, {	-- Moonglade
				cr = 12740,	-- Faustron <Wind Rider Master>
				coord = { 32.2, 66.6, MAP.MOONGLADE },
				races = HORDE_ONLY,
			}),
			fp(63, {	-- Nighthaven, Moonglade
				cr = 11800,	-- Silva Fil'naveth <Darnassus Flight Master>
				coord = { 44.2, 45.2, MAP.MOONGLADE },
				classes = { DRUID },
				races = ALLIANCE_ONLY,
			}),
			fp(62, {	-- Nighthaven, Moonglade
				cr = 11798,	-- Bunthen Plainswind <Thunder Bluff Flight Master>
				coord = { 44.4, 45.6, MAP.MOONGLADE },
				classes = { DRUID },
				races = HORDE_ONLY,
			}),
		}),
		n(PROFESSIONS, {
			prof(HERBALISM, {
				n(12025, {	-- Malvor <Herbalist>
					coord = { 45.4, 47.0, MAP.MOONGLADE },
					sym = {
						SymSelector.select("HERBALISM_APPRENTICE"),
						SymSelector.select("HERBALISM_JOURNEYMAN"),
						SymSelector.select("HERBALISM_EXPERT"),
						SymSelector.select("HERBALISM_ARTISAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(26, {	-- A Lesson to Learn [A]
				qg = 4217,	-- Mathrengyl Bearwalker <Druid Trainer>
				coord = { 35.2, 8.0, MAP.DARNASSUS },
				races = ALLIANCE_ONLY,
				classes = { DRUID },
				lvl = 16,
			}),
			q(27, {	-- A Lesson to Learn [H]
				qg = 3033,	-- Turak Runetotem <Druid Trainer>
				coord = { 76.4, 27.6, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 16,
			}),
			{	-- Aquatic Form
				allianceQuestData = q(5061, {	-- Aquatic Form [A]
					sourceQuest = 272,	-- Trial of the Sea Lion [A]
					maps = { MAP.DARNASSUS },
				}),
				hordeQuestData = q(31, {	-- Aquatic Form [H]
					sourceQuest = 30,	-- Trial of the Sea Lion [H]
					maps = { MAP.THUNDER_BLUFF },
				}),
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				classes = { DRUID },
				lvl = 16,
				groups = {
					recipe(1066),	-- Aquatic Form
					i(16608),	-- Aquarius Belt
					i(263411, {	-- Idol of Shifting Tides
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			},
			q(5931, {	-- Back to Darnassus
				sourceQuest = 5929,	-- Great Bear Spirit [A]
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				maps = { MAP.DARNASSUS },
				races = ALLIANCE_ONLY,
				classes = { DRUID },
				lvl = 10,
			}),
			q(5932, {	-- Back to Thunder Bluff
				sourceQuest = 5930,	-- Great Bear Spirit [H]
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				maps = { MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 10,
			}),
			q(98731, {	-- Blessings of the Great Cat Spirit [A]
				sourceQuest = 98396,	-- The Great Cat Spirit (3/3) [A]
				qg = 11957,	-- Great Cat Spirit
				coord = { 54.5, 74.8, MAP.MOONGLADE },
				races = { NIGHTELF },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(98739, {	-- Blessings of the Great Cat Spirit [H]
				sourceQuest = 98342,	-- The Great Cat Spirit (3/3) [H]
				qg = 11957,	-- Great Cat Spirit
				coord = { 54.5, 75.0, MAP.MOONGLADE },
				races = { TAUREN },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(98738, {	-- Blessings of the Great Windborne Cat Spirit
				sourceQuest = 98404,	-- The Great Windborne Cat Spirit
				qg = 272054,	-- Avatar of Saeyleenan <Great Windborne Cat Spirit>
				coord = { 44.0, 73.4, MAP.MOONGLADE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { SKYBORNE_ALLIANCE },
				classes = { DRUID },
				lvl = 20,
			}),
			q(6001, {	-- Body and Heart [A]
				sourceQuest = 5931,	-- Back to Darnassus
				qg = 4217,	-- Mathrengyl Bearwalker <Druid Trainer>
				qi = 15208,	-- Cenarion Moondust
				coord = { 35.2, 8.0, MAP.DARNASSUS },
				maps = { MAP.DARKSHORE },
				races = ALLIANCE_ONLY,
				classes = { DRUID },
				lvl = 10,
				groups = {
					objective(1, {	-- Face Lunaclaw and earn the strength of body and heart it possesses.
						providers = {
							{ "n", 12138 },	-- Lunaclaw
							{ "n", 12144 },	-- Lunaclaw Spirit
							{ "o", 177525 },	-- Moonkin Stone
							{ "i", 15208 },	-- Cenarion Moondust
						},
						coord = { 43.0, 45.0, MAP.DARKSHORE },
					}),
					{
						recipeID = 5487,	-- Bear Form // Dire Bear Form
						OnUpdate = [[function(t)
							if _.IsSpellKnownHelper(9634) then
								if not _.CurrentCharacter.Spells[5487] then
									_.CurrentCharacter.Spells[5487] = 2;
									ATTAccountWideData.Spells[5487] = 1;
								end
								t.collected = 2;
							end
						end]],
					},
					recipe(6795),	-- Growl
					{
						recipeID = 6807,	-- Maul (Rank 1)
						rank = 1,
						-- The spellbook only lists the highest rank, so knowing Maul Rank 2-7 (6808, 6809, 8972, 9745, 9880, 9881) means Rank 1 is known.
						OnUpdate = [[function(t)
							if not t.collected then
								for i,id in ipairs({ 6808, 6809, 8972, 9745, 9880, 9881 }) do
									if _.IsSpellKnownHelper(id) then
										_.CurrentCharacter.Spells[6807] = 1;
										ATTAccountWideData.Spells[6807] = 1;
										t.collected = 1;
										break;
									end
								end
							end
						end]],
					},
				},
			}),
			q(6002, {	-- Body and Heart [H]
				sourceQuest = 5932,	-- Back to Thunder Bluff
				qg = 3033,	-- Turak Runetotem <Druid Trainer>
				qi = 15710,	-- Cenarion Lunardust
				coord = { 76.4, 27.6, MAP.THUNDER_BLUFF },
				maps = { MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 10,
				groups = {
					objective(1, {	-- Face Lunaclaw and earn the strength of body and heart it possesses.
						providers = {
							{ "n", 12138 },	-- Lunaclaw
							{ "n", 12144 },	-- Lunaclaw Spirit
							{ "o", 177525 },	-- Moonkin Stone
							{ "i", 15710 },	-- Cenarion Lunardust
						},
						coord = { 42.0, 60.0, MAP.THE_BARRENS },
					}),
					{
						recipeID = 5487,	-- Bear Form // Dire Bear Form
						OnUpdate = [[function(t)
							if _.IsSpellKnownHelper(9634) then
								if not _.CurrentCharacter.Spells[5487] then
									_.CurrentCharacter.Spells[5487] = 2;
									ATTAccountWideData.Spells[5487] = 1;
								end
								t.collected = 2;
							end
						end]],
					},
					recipe(6795),	-- Growl
					{
						recipeID = 6807,	-- Maul (Rank 1)
						rank = 1,
						-- The spellbook only lists the highest rank, so knowing Maul Rank 2-7 (6808, 6809, 8972, 9745, 9880, 9881) means Rank 1 is known.
						OnUpdate = [[function(t)
							if not t.collected then
								for i,id in ipairs({ 6808, 6809, 8972, 9745, 9880, 9881 }) do
									if _.IsSpellKnownHelper(id) then
										_.CurrentCharacter.Spells[6807] = 1;
										ATTAccountWideData.Spells[6807] = 1;
										t.collected = 1;
										break;
									end
								end
							end
						end]],
					},
				},
			}),
			{	-- Great Bear Spirit
				allianceQuestData = q(5929, {	-- Great Bear Spirit [A]
					sourceQuests = {
						5921,	-- Moonglade [A]
						94914,	-- Moonglade (Skyborne)
					},
					sourceQuestNumRequired = 1,
				}),
				hordeQuestData = q(5930, {	-- Great Bear Spirit [H]
					sourceQuests = {
						5922,	-- Moonglade [H]
						94913,	-- Moonglade (Skyborne)
					},
					sourceQuestNumRequired = 1,
				}),
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				classes = { DRUID },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Seek out the Great Bear Spirit and learn what it has to share with you about the nature of the bear.
						provider = { "n", 11956 },	-- Great Bear Spirit
					}),
				},
			},
			q(5923, {	-- Heeding the Call [Darnassus]
				qg = 4218,	-- Denatharion <Druid Trainer>
				coord = { 34.8, 7.8, MAP.DARNASSUS },
				races = { NIGHTELF },
				classes = { DRUID },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(5928, {	-- Heeding the Call [Mulgore]
				qg = 3064,	-- Gennia Runetotem <Druid Trainer>
				coord = { 48.4, 59.6, MAP.MULGORE },
				races = { TAUREN },
				classes = { DRUID },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(5927, {	-- Heeding the Call [Orgrimmar]
				qg = 6929,	-- Innkeeper Gryshka <Innkeeper>
				coord = { 54.2, 68.4, MAP.ORGRIMMAR },
				races = { TAUREN },
				classes = { DRUID },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(5924, {	-- Heeding the Call [Stormwind City]
				qg = 5505,	-- Theridran <Druid Trainer>
				coord = { 36.2, 64.2, MAP.STORMWIND_CITY },
				races = { NIGHTELF },
				classes = { DRUID },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(5925, {	-- Heeding the Call [Teldrassil]
				qg = 3602,	-- Kal <Druid Trainer>
				coord = { 56.0, 61.6, MAP.TELDRASSIL },
				races = { NIGHTELF },
				classes = { DRUID },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(5926, {	-- Heeding the Call [Thunder Bluff]
				qg = 6746,	-- Innkeeper Pala <Innkeeper>
				coord = { 45.8, 64.4, MAP.THUNDER_BLUFF },
				races = { TAUREN },
				classes = { DRUID },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(6121, {	-- Lessons Anew [A]
				sourceQuests = {
					5923,	-- Heeding the Call [Darnassus]
					5924,	-- Heeding the Call [Stormwind City]
					5925,	-- Heeding the Call [Teldrassil]
				},
				qg = 4217,	-- Mathrengyl Bearwalker <Druid Trainer>
				coord = { 35.2, 8.0, MAP.DARNASSUS },
				races = ALLIANCE_ONLY,
				classes = { DRUID },
				lvl = 14,
			}),
			q(6126, {	-- Lessons Anew [H]
				sourceQuests = {
					5926,	-- Heeding the Call [Thunder Bluff]
					5927,	-- Heeding the Call [Orgrimmar]
					5928,	-- Heeding the Call [Mulgore]
				},
				qg = 3033,	-- Turak Runetotem <Druid Trainer>
				coord = { 76.4, 27.6, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 14,
			}),
			q(94913, {	-- Moonglade
				qg = 3033,	-- Turak Runetotem <Druid Trainer>
				coord = { 76.4, 27.4, MAP.THUNDER_BLUFF },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { SKYBORNE_HORDE },
				classes = { DRUID },
				lvl = 10,
			}),
			q(94914, {	-- Moonglade
				qg = 5504,	-- Sheldras Moontree <Druid Trainer>
				coord = { 21.0, 55.4, MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { SKYBORNE_ALLIANCE },
				classes = { DRUID },
				lvl = 10,
			}),
			q(5921, {	-- Moonglade [A]
				sourceQuests = {
					5923,	-- Heeding the Call [Darnassus]
					5924,	-- Heeding the Call [Stormwind City]
					5925,	-- Heeding the Call [Teldrassil]
				},
				qg = 4217,	-- Mathrengyl Bearwalker <Druid Trainer>
				coord = { 35.2, 8.0, MAP.DARNASSUS },
				races = ALLIANCE_ONLY,
				classes = { DRUID },
			}),
			q(5922, {	-- Moonglade [H]
				sourceQuests = {
					5926,	-- Heeding the Call [Thunder Bluff]
					5927,	-- Heeding the Call [Orgrimmar]
					5928,	-- Heeding the Call [Mulgore]
				},
				qg = 3033,	-- Turak Runetotem <Druid Trainer>
				coord = { 76.4, 27.6, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				classes = { DRUID },
			}),
			{	-- Power over Poison
				allianceQuestData = q(6125, {	-- Power over Poison [A]
					sourceQuest = 6124,	-- Curing the Sick [A]
					maps = { MAP.DARNASSUS },
				}),
				hordeQuestData = q(6130, {	-- Power over Poison [H]
					sourceQuest = 6129,	-- Curing the Sick [H]
					maps = { MAP.THUNDER_BLUFF },
				}),
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				classes = { DRUID },
				lvl = 14,
				groups = {
					recipe(8946),	-- Cure Poison
				},
			},
			q(6762, {	-- Rabine Saturna [A]
				sourceQuest = 6761,	-- The New Frontier (2/2) [Darnassus]
				qg = 4217,	-- Mathrengyl Bearwalker <Druid Trainer>
				coord = { 35.2, 8.0, MAP.DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 54,
			}),
			q(1123, {	-- Rabine Saturna [H]
				sourceQuests = {
					1000,	-- The New Frontier [Thunder Bluff]
					1004,	-- The New Frontier [Undercity]
					1018,	-- The New Frontier [Orgrimmar]
				},
				qg = 5769,	-- Arch Druid Hamuul Runetotem
				coord = { 78.4, 28.4, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 54,
			}),
			q(98393, {	-- The Great Cat Spirit (1/3) [A]
				qg = 4217,	-- Mathrengyl Bearwalker
				coord = { 35.2, 8.0, MAP.DARNASSUS },
				races = { NIGHTELF, SKYBORNE_ALLIANCE },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(98394, {	-- The Great Cat Spirit (2/3) [A]
				sourceQuest = 98393,	-- The Great Cat Spirit (1/3) [A]
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.21, 30.64, MAP.MOONGLADE },
				races = { NIGHTELF },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(98396, {	-- The Great Cat Spirit (3/3) [A]
				sourceQuest = 98394,	-- The Great Cat Spirit (2/3) [A]
				qg = 11957,	-- Great Cat Spirit
				coord = { 54.5, 75.0, MAP.MOONGLADE },
				races = { NIGHTELF },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- 0/1 Relic of the Fang
						providers = {
							{ "i", 280502 },	-- Relic of the Fang (QI!)
							{ "o", 672821 },	-- Relic of the Fang
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 72.4, 66.0, MAP.MOONGLADE },
					}),
					objective(2, {	-- 0/1 Relic of the Claw
						providers = {
							{ "i", 280679 },	-- Relic of the Claw (QI!)
							{ "o", 673093 },	-- Relic of the Claw
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 75.3, 67.3, MAP.MOONGLADE },
					}),
					objective(3, {	-- 0/1 Relic of the Silent Shadow
						providers = {
							{ "i", 280680 },	-- Relic of the Silent Shadow (QI!)
							{ "o", 673094 },	-- Relic of the Silent Shadow
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 74.4, 65.4, MAP.MOONGLADE },
					}),
				},
			}),
			q(98340, {	-- The Great Cat Spirit (1/3) [H]
				qg = 3033,	-- Turak Runetotem <Druid Trainer>
				coord = { 76.4, 27.6, MAP.THUNDER_BLUFF },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { TAUREN, SKYBORNE_HORDE },
				classes = { DRUID },
				lvl = 20,
			}),
			q(98405, {	-- The Great Cat Spirit (2/3) [H]
				sourceQuest = 98340,	-- The Great Cat Spirit (1/3) [H]
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.21, 30.64, MAP.MOONGLADE },
				races = { TAUREN },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(98342, {	-- The Great Cat Spirit (3/3) [H]
				sourceQuest = 98405,	-- The Great Cat Spirit (2/3) [H]
				qg = 11957,	-- Great Cat Spirit
				coord = { 54.5, 75.0, MAP.MOONGLADE },
				races = { TAUREN },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- 0/1 Relic of the Fang
						providers = {
							{ "i", 280502 },	-- Relic of the Fang (QI!)
							{ "o", 672821 },	-- Relic of the Fang
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 72.4, 66.0, MAP.MOONGLADE },
					}),
					objective(2, {	-- 0/1 Relic of the Claw
						providers = {
							{ "i", 280679 },	-- Relic of the Claw (QI!)
							{ "o", 673093 },	-- Relic of the Claw
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 75.3, 67.3, MAP.MOONGLADE },
					}),
					objective(3, {	-- 0/1 Relic of the Silent Shadow
						providers = {
							{ "i", 280680 },	-- Relic of the Silent Shadow (QI!)
							{ "o", 673094 },	-- Relic of the Silent Shadow
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 74.4, 65.4, MAP.MOONGLADE },
					}),
				},
			}),
			q(98341, {	-- The Great Windborne Cat Spirit
				sourceQuest = 98340,	-- The Great Cat Spirit (1/3) [H]
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { SKYBORNE_ALLIANCE },
				classes = { DRUID },
				lvl = 20,
			}),
			q(98404, {	-- The Great Windborne Cat Spirit
				qg = 272054,	-- Avatar of Saeyleenan <Great Windborne Cat Spirit>
				coord = { 44.0, 73.4, MAP.MOONGLADE },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- 0/1 Relic of the Fang
						providers = {
							{ "i", 280502 },	-- Relic of the Fang (QI!)
							{ "o", 672821 },	-- Relic of the Fang
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 72.4, 66.0, MAP.MOONGLADE },
					}),
					objective(2, {	-- 0/1 Relic of the Claw
						providers = {
							{ "i", 280679 },	-- Relic of the Claw (QI!)
							{ "o", 673093 },	-- Relic of the Claw
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 75.3, 67.3, MAP.MOONGLADE },
					}),
					objective(3, {	-- 0/1 Relic of the Silent Shadow
						providers = {
							{ "i", 280680 },	-- Relic of the Silent Shadow (QI!)
							{ "o", 673094 },	-- Relic of the Silent Shadow
							{ "o", 673394 },	-- Great Cat Spirit Statue
						},
						coord = { 74.4, 65.4, MAP.MOONGLADE },
					}),
				},
			}),
			q(1047, {	-- The New Frontier (1/2) [Darnassus]
				altQuests = {
					1015,	-- The New Frontier [Stormwind City]
					1019,	-- The New Frontier [Ironforge]
				},
				qg = 10878,	-- Herald Moonstalker
				coord = { 36.4, 39.8, MAP.DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 54,
			}),
			q(6761, {	-- The New Frontier (2/2) [Darnassus]
				sourceQuests = {
					1015,	-- The New Frontier [Stormwind City]
					1019,	-- The New Frontier [Ironforge]
					1047,	-- The New Frontier (1/2) [Darnassus]
				},
				qg = 3516,	-- Arch Druid Fandral Staghelm
				coord = { 34.8, 8.8, MAP.DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 54,
			}),
			q(1019, {	-- The New Frontier [Ironforge]
				altQuests = {
					1015,	-- The New Frontier [Stormwind City]
					1047,	-- The New Frontier [Darnassus]
				},
				qg = 10877,	-- Courier Hammerfall
				coord = { 31.6, 67.0, MAP.IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 54,
			}),
			q(1018, {	-- The New Frontier [Orgrimmar]
				altQuests = {
					1000,	-- The New Frontier [Thunder Bluff]
					1004,	-- The New Frontier [Undercity]
				},
				qg = 10880,	-- Warcaller Gorlach
				coord = { 46.6, 64.6, MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 54,
			}),
			q(1015, {	-- The New Frontier [Stormwind City]
				altQuests = {
					1019,	-- The New Frontier [Ironforge]
					1047,	-- The New Frontier [Darnassus]
				},
				qg = 2198,	-- Crier Goodman
				coord = { 54.8, 62.6, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 54,
			}),
			q(1000, {	-- The New Frontier [Thunder Bluff]
				altQuests = {
					1018,	-- The New Frontier [Orgrimmar]
					1004,	-- The New Frontier [Undercity]
				},
				qg = 10881,	-- Bluff Runner Windstrider
				coord = { 41.4, 54.2, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 54,
			}),
			q(1004, {	-- The New Frontier [Undercity]
				altQuests = {
					1018,	-- The New Frontier [Orgrimmar]
					1000,	-- The New Frontier [Thunder Bluff]
				},
				qg = 10879,	-- Harbinger Balthazad
				coord = { 68.8, 48.4, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 54,
			}),
			q(6122, {	-- The Principal Source [A]
				sourceQuest = 6121,	-- Lessons Anew [A]
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				maps = { MAP.DARKSHORE },
				races = ALLIANCE_ONLY,
				classes = { DRUID },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/1 Filled Cliffspring Falls Sampler
						providers = {
							{ "i", 15845 },	-- Filled Cliffspring Falls Sampler
							{ "i", 15844 },	-- Empty Cliffspring Falls Sampler
						},
						coord = { 54.9, 33.3, MAP.DARKSHORE },
					}),
				},
			}),
			q(6127, {	-- The Principal Source [H]
				sourceQuests = { 6126 },	-- Lessons Anew [H]
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				maps = { MAP.THE_BARRENS },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/1 Filled Dreadmist Falls Sampler
						providers = {
							{ "i", 15843 },	-- Filled Dreadmist Falls Sampler
							{ "i", 15842 },	-- Empty Dreadmist Falls Sampler
						},
						coord = { 47.0, 18.0, MAP.THE_BARRENS },
					}),
				},
			}),
			q(98397, {	-- To Darnassus
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.21, 30.64, MAP.MOONGLADE },
				maps = { MAP.DARNASSUS },
				races = { NIGHTELF, SKYBORNE_ALLIANCE },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(98362, {	-- To Thunder Bluff
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.21, 30.64, MAP.MOONGLADE },
				maps = { MAP.THUNDER_BLUFF },
				races = { TAUREN, SKYBORNE_HORDE },
				classes = { DRUID },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			{	-- Trial of the Lake
				allianceQuestData = q(29, {	-- Trial of the Lake [A]
					sourceQuest = 26,	-- A Lesson to Learn [A]
				}),
				hordeQuestData = q(28, {	-- Trial of the Lake [H]
					sourceQuest = 27,	-- A Lesson to Learn [H]
				}),
				qg = 11802,	-- Dendrite Starblaze
				coord = { 56.2, 30.4, MAP.MOONGLADE },
				classes = { DRUID },
				lvl = 16,
				groups = {
					objective(1, {	-- 0/1 Complete the Trial of the Lake.
						providers = {
							{ "i", 15877 },	-- Shrine Bauble
							{ "o", 177785 },	-- Bauble Container
						},
						coords = {
							{ 54.1, 50.1, MAP.MOONGLADE },
							{ 36.4, 40.2, MAP.MOONGLADE },
						},
					}),
				},
			},
			{	-- Trial of the Sea Lion
				allianceQuestData = q(272, {	-- Trial of the Sea Lion [A]
					sourceQuest = 29,	-- Trial of the Lake [A]
				}),
				hordeQuestData = q(30, {	-- Trial of the Sea Lion [H]
					sourceQuest = 28,	-- Trial of the Lake [H]
				}),
				qg = 11799,	-- Tajarri
				coord = { 36.4, 40.2, MAP.MOONGLADE },
				maps = {
					MAP.SILVERPINE_FOREST,
					MAP.DARKSHORE,
					MAP.THE_BARRENS,
					MAP.WESTFALL,
				},
				classes = { DRUID },
				lvl = 16,
				groups = {
					objective(1, {	-- 0/1 Pendant of the Sea Lion
						providers = {
							{ "i", 15885 },	-- Pendant of the Sea Lion
							{ "i", 15882 },	-- Half Pendant of Aquatic Endurance
							{ "i", 15883 },	-- Half Pendant of Aquatic Agility
						},
					}),
					o(177844, {	-- Strange Lockbox
						coord = { 29.6, 29.5, MAP.SILVERPINE_FOREST },
						groups = {
							i(15882),	-- Half Pendant of Aquatic Endurance
						},
					}),
					o(177790, {	-- Strange Lockbox
						coord = { 17.9, 33.0, MAP.WESTFALL },
						groups = {
							i(15882),	-- Half Pendant of Aquatic Endurance
						},
					}),
					o(177792, {	-- Strange Lockbox
						coord = { 48.9, 11.3, MAP.DARKSHORE },
						groups = {
							i(15883),	-- Half Pendant of Aquatic Agility
						},
					}),
					o(177794, {	-- Strange Lockbox
						coord = { 56.7, 8.3, MAP.THE_BARRENS },
						groups = {
							i(15883),	-- Half Pendant of Aquatic Agility
						},
					}),
				},
			},
			q(6845, {	-- Uncovering Past Secrets
				sourceQuest = 6844,	-- Umber, Archivist
				qg = 11939,	-- Umber
				coord = { 44.88, 35.6, MAP.MOONGLADE },
				lvl = 54,
				groups = {
					i(18400),	-- Ring of Living Stone
					i(18402),	-- Glowing Crystal Ring
				},
			}),
			q(1185, {	-- Under the Chitin Was...
				sourceQuest = 6845,	-- Uncovering Past Secrets
				qg = 11939,	-- Umber
				coord = { 44.88, 35.6, MAP.MOONGLADE },
				lvl = 54,
			}),
			q(1124, {	-- Wasteland
				sourceQuests = {
					1123,	-- Rabine Saturna [H]
					6762,	-- Rabine Saturna [A]
				},
				qg = 11801,	-- Rabine Saturna
				qi = 17355,	-- Rabine's Letter
				coord = { 51.7, 45.1, MAP.MOONGLADE },
				lvl = 54,
			}),
		}),
		n(VENDORS, {
			n(12021, {	-- Daeolyn Summerleaf <General Goods>
				coord = { 45.0, 34.6, MAP.MOONGLADE },
				sym = {{ "select", "itemID",
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					3108,	-- Heavy Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
					15327,	-- Wicked Throwing Dagger
				}},
			}),
			n(7940, {	-- Darnall <Tailoring Supplies>
				coord = { 51.6, 33.2, MAP.MOONGLADE },
				groups = {
					i(14488, {	-- Pattern: Runecloth Boots (RECIPE!)
						isLimited = true
					}),
					i(14472, {	-- Pattern: Runecloth Cloak (RECIPE!)
						isLimited = true
						-- NOTE: Not sure what patch, it's apparently still sold well into MOP. Will check back in future Classic versions.
					}),
					i(14469, {	-- Pattern: Runecloth Robe (RECIPE!)
						isLimited = true
						-- NOTE: Not sure what patch, it's apparently still sold well into MOP. Will check back in future Classic versions.
					}),
				},
			}),
			n(4184, {	-- Geenia Sunshadow <Speciality Dress Maker>
				coord = { 51.8, 33.0, MAP.MOONGLADE },
				groups = {
					i(13896),	-- Dark Green Wedding Hanbok
					i(13895, {	-- Formal Dangui
						isLimited = true,
					}),
					i(13900, {	-- Green Wedding Hanbok
						isLimited = true,
					}),
					i(13899, {	-- Red Traditional Hanbok
						isLimited = true,
					}),
					i(13898),	-- Royal Dangui
					i(13897),	-- White Traditional Hanbok
				},
			}),
			n(12023, {	-- Kharedon <Light Armor Merchant>
				coord = { 56.6, 29.8, MAP.MOONGLADE },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_EMBROIDERED,	-- Embroidered
						SymSelector.VENDOR_REINFORCED_LEATHER,	-- Reinforced Leather
					},
					{ "pop" },
				},
				groups = {
					i(12254, {	-- Well Oiled Cloak
						isLimited = true,
					}),
				},
			}),
			n(12022, {	-- Lorelae Wintersong <Trade Supplies>
				coord = { 48.2, 40.0, MAP.MOONGLADE },
				groups = {
					i(16224, {	-- Formula: Enchant Cloak - Superior Defense (RECIPE!)
						isLimited = true,
					}),
					i(16243),	-- Formula: Runed Arcanite Rod (RECIPE!)
					i(14483),	-- Pattern: Felcloth Pants (RECIPE!)
				},
			}),
			n(12024, {	-- Meliri <Weaponsmith>
				coords = {
					{ 51.2, 42.2, MAP.MOONGLADE },
					{ 51.2, 42.6, MAP.MOONGLADE },
				},
				sym = {{ "select", "itemID",
					2528,	-- Falchion
					2530,	-- Francisca
					2531,	-- Great Axe
					2532,	-- Morning Star
					2534,	-- Rondel
					2533,	-- War Maul
					2535,	-- War Staff
					2529,	-- Zweihander
				}},
			}),
			n(12029, {	-- Narianna <Bowyer>
				coord = { 53.2, 42.6, MAP.MOONGLADE },
				sym = {{"select","itemID",
					3027,	-- Heavy Recurve Bow
					2506,	-- Hornwood Recurve Bow
					2507,	-- Laminated Recurve Bow
					2505,	-- Polished Shortbow
					3026,	-- Reinforced Bow
					2504,	-- Worn Shortbow
				}},
				groups = {
					i(11308, {	-- Sylvan Shortbow
						isLimited = true,
					}),
				},
			}),
		}),
	},
});
