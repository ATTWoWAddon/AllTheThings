---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

ExportDB.OnTooltipDB.ForDesolaceCentaurs = [[~function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < ]] .. EXALTED .. [[ then
		local addRepInfo = _.Modules.FactionData.AddReputationTooltipInfo;
		if reputation < ]] .. NEUTRAL .. [[ then
			addRepInfo(tooltipInfo, reputation, "Kill the other clan's Centaurs to Neutral.", 20, ]] .. NEUTRAL .. [[);
			reputation = ]] .. NEUTRAL .. [[;
		end
		if not t.friendship then
			local alliance = UnitFactionGroup("player") == "Alliance";
			local questID;
			if t.factionID == ]] .. FACTION_GELKIS_CLAN_CENTAUR .. [[ then
				questID = alliance and 93227 or 94873;
			else
				questID = alliance and 93226 or 94872;
			end
			local f = _.SearchForField("questID", questID);
			if f and #f > 0 then t.friendship = f[1]; end
		end
		if t.friendship and not t.friendship.saved then
			_.Modules.FactionData.AddQuestTooltip(tooltipInfo, "Complete %s (+3000, unlocks the turn-ins)", t.friendship);
			reputation = reputation + 3000;
		end
		local repPer, remainingTurnIns = addRepInfo(tooltipInfo, reputation, "Turn in Carved Centaur Totems (x5)", 750, ]] .. EXALTED .. [[);
		local remaining = (remainingTurnIns * 5) - ]] .. WOWAPI_GetItemCount(254432) .. [[;
		if remaining > 0 then
			tooltipInfo[#tooltipInfo+1] = { left = "You need " .. remaining .. " more Carved Centaur Totems for Exalted.", r = 1, g = 1, b = 0 };
		end
		tooltipInfo[#tooltipInfo+1] = { left = " * PROTIP: Reputation with one clan lowers your reputation with the other.", r = 1, g = 0.5, b = 0.5 };
	end
end]];

maproot(MAP.KALIMDOR, MAP.DESOLACE, {
	lore =
		"Centaur control this rugged wilderness. Desolace is a land of craggy rock faces and stormy skies, and the rampaging centaur let no other race survive. Five centaur tribes strike from individual strongholds, but the great fortress of Maraudon occasionally plays host to them all.",
	icon = 236742,
	groups = {
		n(ACHIEVEMENTS, {
			ach(848),	-- Explore Desolace
		}),
		explorationHeader({
			visit_exploration(2405,{coord={41.6,29.8,MAP.DESOLACE}}),	-- Ethel Rethor
			exploration(606),	-- Gelkis Village
			exploration(596),	-- Kodo Graveyard
			exploration(609),	-- Kolkar Village
			exploration(2407),	-- Kormek's Hut
			exploration(604),	-- Magram Village / Shok'Thokar [CATA+]
			exploration(602),	-- Mannoroc Coven
			visit_exploration(2100,{coord={29.4,62.3,MAP.DESOLACE}}),	-- Maraudon
			exploration(608),	-- Nijel's Point
			exploration(2406),	-- Ranazjar Isle
			exploration(603),	-- Sargeron
			exploration(2198),	-- Shadowbreak Ravine
			exploration(2408),	-- Shadowprey Village
			exploration(2404),	-- Tethris Aran
			exploration(599),	-- Thunder Axe Fortress
			exploration(607),	-- Valley of Spears
		}),
		n(FACTIONS, {
			faction(FACTION_GELKIS_CLAN_CENTAUR, {	-- Gelkis Clan Centaur
				icon = 134151,
				maxReputation = { FACTION_MAGRAM_CLAN_CENTAUR, HONORED },	-- Magram Clan Centaur, must be lower than Honored.
				OnTooltip = [[_.OnTooltipDB.ForDesolaceCentaurs]],
				groups = {
					title(2, {	-- %s of the Gelkis
						lockCriteria = { 1, "factionID", 93.8 },	-- Magram Clan Centaur, Exalted
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			faction(FACTION_MAGRAM_CLAN_CENTAUR, {	-- Magram Clan Centaur
				icon = 134151,
				maxReputation = { FACTION_GELKIS_CLAN_CENTAUR, HONORED },	-- Gelkis Clan Centaur, must be lower than Honored.
				OnTooltip = [[_.OnTooltipDB.ForDesolaceCentaurs]],
				groups = {
					title(1, {	-- %s of the Magram
						lockCriteria = { 1, "factionID", 92.8 },	-- Gelkis Clan Centaur, Exalted
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(37, {	-- Nijel's Point, Desolace
				cr = 6706,	-- Baritanas Skyriver <Hippogryph Master>
				coord = { 64.7, 10.5, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
			}),
			fp(38, {	-- Shadowprey Village, Desolace
				cr = 6726,	-- Thalon <Wind Rider Master>
				coord = { 21.6, 74.0, MAP.DESOLACE },
				races = HORDE_ONLY,
			}),
		}),
		lockpicking({
			o(179491, {	-- Waterlogged Footlocker
				coord = { 36.9, 24.1, MAP.DESOLACE },
				requireSkill = LOCKPICKING,
				learnedAt = 150,
			}),
		}),
		n(PROFESSIONS, {
			prof(FISHING, {
				n(12032, {	-- Lui'Mala <Fisherman>
					coord = { 22.6, 72.6, MAP.DESOLACE },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("FISHING_APPRENTICE"),
						SymSelector.select("FISHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(LEATHERWORKING, {
				n(8153, {	-- Narv Hidecrafter <Expert Leathercrafter>
					coord = { 55.2, 56.2, MAP.DESOLACE },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("LEATHERWORKING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(SKINNING, {
				n(12030, {	-- Malux <Skinning Trainer>
					coord = { 23.2, 69.8, MAP.DESOLACE },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("SKINNING_APPRENTICE"),
						SymSelector.select("SKINNING_JOURNEYMAN"),
						SymSelector.select("SKINNING_EXPERT"),
						SymSelector.select("SKINNING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(93044, {	-- A Cleansing Cry
				sourceQuest = 93041,	-- Facing the Truth
				qg = 5397,	-- Uthek the Wise
				coord = { 36.2, 79.2, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, HONORED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 35,
				groups = {
					objective(2, {	-- 0/3 Tear of Theradras
						providers = {
							{ "i", 255878 },	-- Tear of Theradras
							{ "o", 587299 },	-- Tear of Theradras
						},
						coord = { 38.7, 95.4, MAP.DESOLACE },
					}),
				},
			}),
			q(92743, {	-- A Conqueror's Crown
				sourceQuest = 1369,	-- Broken Tears
				qg = 5398,	-- Warug
				coord = { 74.8, 68.0, MAP.DESOLACE },
				maps = { MAP.BADLANDS },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Conqueror's Helm
						providers = {
							{ "i", 254392 },	-- Conqueror's Helm
							{ "o", 580100 },	-- Conqueror's Helm
						},
						coord = { 57.1, 40.1, MAP.BADLANDS },
					}),
				},
			}),
			q(92754, {	-- A New Need for Shadow Protection
				qg = 253097,	-- Mirda
				coord = { 70.5, 70.4, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/3 Greater Shadow Protection Potion
						cost = {{ "i", 13459, 3 }},	-- 3x Greater Shadow Protection Potion
					}),
					i(250979),	-- Recipe: Greater Spellblasting Potion
					i(250985),	-- Recipe: Greater Frenzy Potion
				},
			}),
			q(93678, {	-- Abridged Notes on Draenethyst
				sourceQuest = 93465,	-- Notes on Draenethyst
				qg = 11863,	-- Azore Aldamort <The Argent Dawn>
				qi = 260518,	-- Azore's Transcription (PQI!)
				coord = { 38.8, 27.2, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
			}),
			q(1431, {	-- Alliance Relations (1/4)
				qg = 5639,	-- Craven Drok
				coord = { 49.8, 47.8, MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 30,
			}),
			q(1432, {	-- Alliance Relations (2/4)
				sourceQuest = 1431,	-- Alliance Relations (1/4)
				qg = 5640,	-- Keldran
				coord = { 22.4, 52.8, MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 30,
			}),
			q(1433, {	-- Alliance Relations (3/4)
				sourceQuest = 1432,	-- Alliance Relations (2/4)
				qg = 5641,	-- Takata Steelblade
				coord = { 52.6, 54.2, MAP.DESOLACE },
				maps = { MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 30,
			}),
			q(1436, {	-- Alliance Relations (4/4)
				sourceQuests = {
					1434,	-- Befouled by Satyr
					1435,	-- The Burning of Spirits
				},
				qg = 5641,	-- Takata Steelblade
				coord = { 52.6, 54.2, MAP.DESOLACE },
				maps = { MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					i(6744),	-- Gloves of Kapelan
					i(6745),	-- Swiftrunner Cape
				},
			}),
			q(1386, {	-- Assault on the Kolkar
				sourceQuest = 1385,	-- Brutal Politics
				qg = 5398,	-- Warug
				coord = { 74.8, 68.0, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				races = ALLIANCE_ONLY,	-- TODO: Double check that this is only Alliance Only
				lvl = 30,
				groups = {
					objective(1, {	-- 0/12 Kolkar Centaur slain
						provider = { "n", 4632 },	-- Kolkar Centaur
					}),
					objective(2, {	-- 0/12 Kolkar Scout slain
						provider = { "n", 4633 },	-- Kolkar Scout
					}),
					objective(3, {	-- 0/6 Kolkar Mauler slain
						provider = { "n", 4634 },	-- Kolkar Mauler
					}),
				},
			}),
			q(1434, {	-- Befouled by Satyr
				sourceQuest = 1432,	-- Alliance Relations (2/4)
				qg = 5641,	-- Takata Steelblade
				coord = { 52.6, 54.2, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/7 Hatefury Rogue slain
						provider = { "n", 4670 },	-- Hatefury Rogue
					}),
					objective(2, {	-- 0/7 Hatefury Felsworn slain
						provider = { "n", 4672 },	-- Hatefury Felsworn
					}),
					objective(3, {	-- 0/7 Hatefury Betrayer slain
						provider = { "n", 4673 },	-- Hatefury Betrayer
					}),
					objective(4, {	-- 0/7 Hatefury Hellcaller slain
						provider = { "n", 4675 },	-- Hatefury Hellcaller
					}),
				},
			}),
			q(92818, {	-- Big, No, MASSIVE Iron Axes
				qg = 253163,	-- Grolkar
				coord = { 69.6, 78.0, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/2 Massive Iron Axe
						cost = {{ "i", 3855, 2 }},	-- 2x Massive Iron Axe
					}),
					i(251390),	-- Plans: Hard Gold Gauntlet
					i(251458),	-- Plans: Iron Morningstar
				},
			}),
			q(5821, {	-- Bodyguard for Hire
				qg = 11625,	-- Cork Gizelton
				coords = {
					{ 60.2, 38.2, MAP.DESOLACE },
					{ 66.5, 37.4, MAP.DESOLACE },
				},
				lvl = 30,
				groups = {
					objective(1, {	-- Escort Gizelton Caravan past Kolkar Centaur Village
						provider = { "n", 11625 },	-- Cork Gizelton
					}),
					i(15689),	-- Trader's Ring
				},
			}),
			q(5501, {	-- Bone Collector
				qg = 11438,	-- Bibbly F'utzbuckle
				coord = { 62.3, 39.0, MAP.DESOLACE },
				lvl = 33,
				groups = {
					objective(1, {	-- 0/10 Kodo Bone
						providers = {
							{ "i",  13703 },	-- Kodo Bone
							{ "o", 176751 },	-- Kodo Bones
						},
					}),
					i(15690),	-- Kodobone Necklace
				},
			}),
			q(6027, {	-- Book of the Ancients
				sourceQuest = 5741,	-- Sceptre of Light
				qg = 11863,	-- Azore Aldamort <The Argent Dawn>
				coord = { 38.8, 27.2, MAP.DESOLACE },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Book of the Ancients
						providers = {
							{ "i",  15803 },	-- Book of the Ancients
							{ "o", 177673 },	-- Serpent Statue
							{ "i", 15766 },	-- Gem of the Serpent
						},
						coord = { 28.2, 6.4, MAP.DESOLACE },
						cr = 12369,	-- Lord Kragaru
					}),
					i(16791),	-- Silkstream Cuffs
					i(16793),	-- Arcmetal Shoulders
				},
			}),
			q(1369, {	-- Broken Tears
				sourceQuests = {
					1386,	-- Assault on the Kolkar
					1367,	-- Magram Alliance
				},
				qg = 5398,	-- Warug
				coord = { 74.8, 68.0, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/3 Broken Tears
						providers = {
							{ "i",  6083 },	-- Broken Tears
							{ "o", 22246 },	-- Tear of Theradras
						},
						crs = {
							4649,	-- Gelkis Windchaser
							4651,	-- Gelkis Earthcaller
							4661,	-- Gelkis Rumbler
						},
					}),
				},
			}),
			q(6141, {	-- Brother Anton
				qg = 12336,	-- Brother Crowley
				coord = { 42.4, 24.4, MAP.STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 34,
			}),
			q(1385, {	-- Brutal Politics
				description = "Once you complete 'Khan Hratha' for the Gelkis Clan, you can accept and start working on this quest. Bare in mind that it is quite-the-grind to get back to Friendly. Best of luck to you!",
				qg = 5396,	-- Captain Pentigast
				coord = { 66.7, 11.0, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(93227, {	-- Buying Friendship: Gelkis [A]
				qg = 5396,	-- Captain Pentigast
				coord = { 66.4, 10.8, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, NEUTRAL },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- Deliver the Totem Tote to Molkar
						provider = { "i", 257685 },	-- Totem Tote
						cr = 253140,	-- Molkar <Gelkis Clan Quartermaster>
						coord = { 35.6, 92.0, MAP.DESOLACE },
					}),
				},
			}),
			q(94873, {	-- Buying Friendship: Gelkis [H]
				qg = 5412,	-- Gurda Wildmane
				coord = { 56.2, 59.4, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, NEUTRAL },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- Deliver the Totem Tote to Molkar
						provider = { "i", 257685 },	-- Totem Tote
						cr = 253140,	-- Molkar <Gelkis Clan Quartermaster>
						coord = { 35.6, 92.0, MAP.DESOLACE },
					}),
				},
			}),
			q(93226, {	-- Buying Friendship: Magram [A]
				qg = 5396,	-- Captain Pentigast
				coord = { 66.4, 10.8, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, NEUTRAL },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- Deliver the Totem Tote to Gorhak
						provider = { "i", 257685 },	-- Totem Tote
						cr = 253139,	-- Gorhak <Magram Clan Quartermaster>
						coord = { 66.2, 79.4, MAP.DESOLACE },
					}),
				},
			}),
			q(94872, {	-- Buying Friendship: Magram [H]
				qg = 5412,	-- Gurda Wildmane
				coord = { 56.2, 59.4, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, NEUTRAL },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- Deliver the Totem Tote to Gorhak
						provider = { "i", 257685 },	-- Totem Tote
						cr = 253139,	-- Gorhak <Magram Clan Quartermaster>
						coord = { 66.2, 79.4, MAP.DESOLACE },
					}),
				},
			}),
			q(93224, {	-- Carved Centaur Totems [A]
				qg = 5396,	-- Captain Pentigast
				coord = { 66.4, 10.8, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/5 Carved Centaur Totem
						provider = { "i", 254432 },	-- Carved Centaur Totem
					}),
				},
			}),
			q(93225, {	-- Carved Centaur Totems [H]
				qg = 5412,	-- Gurda Wildmane
				coord = { 56.2, 59.4, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/5 Carved Centaur Totem
						provider = { "i", 254432 },	-- Carved Centaur Totem
					}),
				},
			}),
			q(5386, {	-- Catch of the Day
				qg = 11259,	-- Nataka Longhorn
				coord = { 55.4, 55.8, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 32,
				sym = {{ "select", "itemID",
					3858,	-- Mithril Ore
					4304,	-- Thick Leather
					4338,	-- Mageweave Cloth
				}},
				groups = {
					objective(1, {	-- 0/2 Bloodbelly Fish
						cost = {{ "i", 13546, 2 }},	-- 2x Bloodbelly Fish
					}),
				},
			}),
			q(1387, {	-- Centaur Bounty [A]
				qg = 5752,	-- Corporal Melkins
				coord = { 66.7, 10.9, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/15 Centaur Ear
						provider = { "i", 6067 },	-- Centaur Ear
						crs = {
							4636,	-- Kolkar Battle Lord
							4632,	-- Kolkar Centaur
							4637,	-- Kolkar Destroyer
							4634,	-- Kolkar Mauler
							4633,	-- Kolkar Scout
							4633,	-- Kolkar Scout
							4635,	-- Kolkar Windchaser
						},
					}),
					i(6790),	-- Ring of Calm
				},
			}),
			q(1366, {	-- Centaur Bounty [H]
				sourceQuest = 1365,	-- Khan Dez'hepah
				qg = 5395,	-- Felgur Twocuts
				coord = { 56.2, 59.4, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/15 Centaur Ear
						provider = { "i", 6067 },	-- Centaur Ear
						crs = {
							4636,	-- Kolkar Battle Lord
							4632,	-- Kolkar Centaur
							4637,	-- Kolkar Destroyer
							4634,	-- Kolkar Mauler
							4633,	-- Kolkar Scout
							4633,	-- Kolkar Scout
							4635,	-- Kolkar Windchaser
						},
					}),
					i(6780),	-- Lilac Sash
					i(6784),	-- Braced Handguards
				},
			}),
			q(6161, {	-- Claim Rackmore's Treasure!
				providers = {
					{ "o", 177787 },	-- Rackmore's Log
					{ "o", 177786 },	-- Rackmore's Chest
				},
				coord = { 36.1, 30.4, MAP.DESOLACE },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Rackmore's Silver Key
						provider = { "i", 15878 },	-- Rackmore's Silver Key
						crs = {
							11562,	-- Drysnap Crawler
							11563,	-- Drysnap Pincer
						},
					}),
					objective(2, {	-- 0/1 Rackmore's Golden Key
						provider = { "i", 15881 },	-- Rackmore's Golden Key
						crs = {
							14229,	-- Accursed Slitherblade
							4714,	-- Slitherblade Myrmidon
							4711,	-- Slitherblade Naga
							4718,	-- Slitherblade Oracle
							4715,	-- Slitherblade Razortail
							4719,	-- Slitherblade Sea Witch
							4712,	-- Slitherblade Sorceress
							4716,	-- Slitherblade Tidehunter
							4713,	-- Slitherblade Warrior
						},
					}),
					i(16788),	-- Captain Rackmore's Wheel
					i(16789),	-- Captain Rackmore's Tiller
				},
			}),
			q(6142, {	-- Clam Bait
				qg = 12031,	-- Mai'Lahii
				coord = { 22.6, 72.0, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 31,
				groups = {
					objective(1, {	-- 0/10 Soft-shelled Clam Meat
						providers = {
							{ "i",  15924 },	-- Soft-shelled Clam Meat
							{ "i",  15874 },	-- Soft-shelled Clam
							{ "o", 177784 },	-- Giant Softshell Clam
						},
						cr = 12347,	-- Enraged Reef Crawler
					}),
					i(15585),	-- Pardoc Grips
					i(15587),	-- Ringtail Girdle
					i(15588),	-- Bracesteel Belt
				},
			}),
			q(261, {	-- Down the Scarlet Path (1/2)
				sourceQuest = 6141,	-- Brother Anton
				qg = 1182,	-- Brother Anton <Scarlet Crusade Emissary>
				coord = { 66.4, 7.8, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 34,
				groups = {
					objective(1, {	-- 0/30 Undead Ravager slain
						provider = { "n", 11561 },	-- Undead Ravager
					}),
				},
			}),
			q(1052, {	-- Down the Scarlet Path (2/2)
				sourceQuest = 261,	-- Down the Scarlet Path (1/2)
				qg = 1182,	-- Brother Anton <Scarlet Crusade Emissary>
				qi = 5539,	-- Letter of Commendation
				coord = { 66.5, 7.9, MAP.DESOLACE },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 34,
			}),
			q(92812, {	-- Economic Warfare (Gelkis)
				qg = 253140,	-- Molkar <Gelkis Clan Quartermaster>
				coord = { 35.6, 92.0, MAP.DESOLACE },
				maxReputation = { FACTION_GELKIS_CLAN_CENTAUR, EXALTED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/5 Carved Centaur Totem
						cost = {{ "i", 254432, 5 }},	-- 5x Carved Centaur Totem
					}),
				},
			}),
			q(92811, {	-- Economic Warfare (Magram)
				qg = 253139,	-- Gorhak <Magram Clan Quartermaster>
				coord = { 66.2, 79.4, MAP.DESOLACE },
				maxReputation = { FACTION_MAGRAM_CLAN_CENTAUR, EXALTED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/5 Carved Centaur Totem
						cost = {{ "i", 254432, 5 }},	-- 5x Carved Centaur Totem
					}),
				},
			}),
			q(5421, {	-- Fish in a Bucket
				description =
					"You must be on the quest 'Catch of the Day' to accept this quest. It becomes unavailable after you turn in that quest as well.\n\nConsideration: You can make 55s for every 5 Shellfish you turn in and sell the fish on the AH. Up to you if your time is worth more or not. On densely populated servers, probably not a good idea.",
				cost = { { "i", 13545, 5 } },	-- Shellfish
				repeatable = true,
				qg = 11317,	-- Jinar'Zillen
				coord = { 22.4, 73.0, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/5 Shellfish
						providers = {
							{ "i", 13545 },	-- Shellfish
							{ "o", 176582 },	-- Shellfish Trap
						},
					}),
					i(13546),	-- Bloodbelly Fish
				},
			}),
			q(1368, {	-- Gelkis Alliance
				qg = 5412,	-- Gurda Wildmane
				coord = { 56.2, 59.6, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 30,
			}),
			q(6132, {	-- Get Me Out of Here!
				qg = 12277,	-- Melizza Brimbuzzle
				coord = { 33.9, 53.5, MAP.DESOLACE },
				lvl = 34,
			}),
			q(6134, {	-- Ghost-o-plasm Round Up
				qg = 6019,	-- Hornizz Brimbuzzle
				coord = { 47.8, 61.8, MAP.DESOLACE },
				lvl = 34,
				groups = {
					objective(1, {	-- 0/8 Ghost-o-plasm
						providers = {
							{ "i", 15849 },	-- Ghost-o-plasm
							{ "i", 15848 },	-- Crate of Ghost Magnets
						},
						coord = { 65.0, 91.0, MAP.DESOLACE },
						cr = 11560,	-- Magrami Spectre
					}),
					i(15864),	-- Condor Bracers
					i(15865),	-- Anchorhold Buckler
				},
			}),
			q(5943, {	-- Gizelton Caravan
				qg = 11626,	-- Rigger Gizelton
				coords = {
					{ 40.4, 79.4, MAP.DESOLACE },
					{ 45.4, 75.3, MAP.DESOLACE },
				},
				lvl = 32,
				groups = {
					objective(1, {	-- Escort Gizelton Caravan past Mannoroc Coven
						provider = { "n", 11626 },	-- Rigger Gizelton
					}),
					i(15691),	-- Sidegunner Shottie
					i(15692),	-- Kodo Brander
					i(15695),	-- Studded Ring Shield
					i(270065, {	-- Farseer's Forgotten Shield
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(1371, {	-- Gizmo for Warug
				sourceQuest = 1369,	-- Broken Tears
				qg = 5398,	-- Warug
				coord = { 74.8, 68.0, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Advanced Target Dummy
						cost = {{ "i", 4392, 1 }},	-- Advanced Target Dummy
					}),
					i(269901, {	-- Schematic: Centaur Banner Deployment Device (RECIPE!)
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(269903, {	-- Schematic: Hoof-Shaped Foot Pedal (RECIPE!)
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(5381, {	-- Hand of Iruxos
				qg = 11624,	-- Taiga Wisemane
				coord = { 25.8, 68.2, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 32,
				groups = {
					objective(1, {	-- 0/1 Demon Box
						providers = {
							{ "i",  13542 },	-- Demon Box
							{ "i",  14523 },	-- Demon Pick
							{ "o", 176581 },	-- Hand of Iruxos Crystal
						},
						coord = { 55.0, 26.4, MAP.DESOLACE },
						cr = 11876,	-- Demon Spirit
					}),
				},
			}),
			q(97265, {	-- Hate the Hatefury
				qg = 268705,	-- Aka'rai
				coord = { 25.2, 67.2, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 28,
				groups = {
					objective(1, {	-- 0/2 Hatefury Trickster slain
						provider = { "n", 4671 },	-- Hatefury Trickster
					}),
					objective(2, {	-- 0/2 Hatefury Hellcaller slain
						provider = { "n", 4675 },	-- Hatefury Hellcaller
					}),
					objective(3, {	-- 0/2 Hatefury Shadowstalker slain
						provider = { "n", 4674 },	-- Hatefury Shadowstalker
					}),
					objective(4, {	-- 0/2 Hatefury Felsworn slain
						provider = { "n", 4672 },	-- Hatefury Felsworn
					}),
					objective(5, {	-- 0/2 Hatefury Rogue slain
						provider = { "n", 4670 },	-- Hatefury Rogue
					}),
					i(277514),	-- Aka'rai's Tattered Vestments
					i(277515),	-- Dagger of Deals
				},
			}),
			q(79229, {	-- Highway Robbery
				provider = { "o", 417353 },	-- Extinguished Campfire
				coord = { 47.5, 54.6, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
			}),
			q(5763, {	-- Hunting in Stranglethorn
				qg = 11877,	-- Roon Wildmane
				qi = 14546,	-- Roon's Kodo Horn
				coord = { 25.0, 72.2, MAP.DESOLACE },
				maps = { MAP.STRANGLETHORN_VALE },
				races = HORDE_ONLY,
				lvl = 28,
			}),
			q(92814, {	-- I Need a Tailor
				qg = 253140,	-- Molkar <Gelkis Clan Quartermaster>
				coord = { 35.6, 92.0, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 White Bandit Mask
						cost = {{ "i", 10008, 1 }},	-- White Bandit Mask
					}),
					i(254682),	-- Pattern: Stormcloth Gloves
					i(253974),	-- Pattern: Silk Reagent Bag
				},
			}),
			q(1365, {	-- Khan Dez'hepah
				qg = 5395,	-- Felgur Twocuts
				coord = { 56.2, 59.4, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Khan Dez'hepah's Head
						provider = { "i", 6066 },	-- Khan Dez'hepah's Head
						coords = {
							{ 73.2, 42.6, MAP.DESOLACE },
							{ 74.6, 48.8, MAP.DESOLACE },
						},
						cr = 5600,	-- Khan Dez'hepah
					}),
				},
			}),
			q(1380, {	-- Khan Hratha (Gelkis)
				sourceQuest = 1374,	-- Khan Jehn
				qg = 5397,	-- Uthek the Wise
				coord = { 36.2, 79.2, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.REMOVED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Maraudine Key Fragment
						providers = {
							{ "i", 6077 },	-- Maraudine Key Fragment
							{ "i", 6074 },	-- War Horn Mouthpiece
						},
						coord = { 29.8, 52.8, MAP.DESOLACE },
						cr = 5402,	-- Khan Hratha
					}),
					i(6773),	-- Gelkis Marauder Chain
					i(6774),	-- Uthek's Finger
				},
			}),
			q(1381, {	-- Khan Hratha (Magram)
				sourceQuest = 1375,	-- Khan Shaka
				qg = 5398,	-- Warug
				coord = { 74.8, 68.0, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.REMOVED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Maraudine Key Fragment
						providers = {
							{ "i", 6077 },	-- Maraudine Key Fragment
							{ "i", 6074 },	-- War Horn Mouthpiece
						},
						coord = { 29.8, 52.8, MAP.DESOLACE },
						cr = 5402,	-- Khan Hratha
					}),
					i(6788),	-- Magram Hunter's Belt
					i(6789),	-- Ceremonial Centaur Blanket
				},
			}),
			q(96222, {	-- Khan Hratha (Umarak)
				qg = 253066,	-- Umarak <Kolkar Clan>
				coord = { 43.4, 78.6, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Maraudine Key Fragment
						providers = {
							{ "i", 6077 },	-- Maraudine Key Fragment
							{ "o", 138497 },	-- Mouthpiece Mount
							{ "i", 6074 },	-- War Horn Mouthpiece
						},
						coords = {
							{ 29.6, 50.6, MAP.DESOLACE },
							{ 29.7, 53.4, MAP.DESOLACE },
						},
						cr = 5402,	-- Khan Hratha
					}),
					i(254432),	-- Carved Centaur Totem (x10)
					i(6773),	-- Kolkar Marauder Chain
					i(6774),	-- Traitor's Finger
					i(6788),	-- Kolkar Hunter's Belt
					i(6789),	-- Ceremonial Centaur Blanket
				},
			}),
			q(1374, {	-- Khan Jehn
				sourceQuest = 1373,	-- Ongeku
				qg = 5397,	-- Uthek the Wise
				coord = { 36.2, 79.2, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.REMOVED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Khan Jehn's Head
						provider = { "i", 6072 },	-- Khan Jehn's Head
						coord = { 66.6, 79.8, MAP.DESOLACE },
						cr = 5601,	-- Khan Jehn
					}),
				},
			}),
			q(93128, {	-- Khan Jehn (Gelkis)
				sourceQuest = 93122,	-- Checking Things Out
				qg = 253177,	-- Nerlokh
				coords = {
					{ 58.4, 88.6, MAP.DESOLACE },
					{ 20.8, 22.6, MAP.SHENDRALAS },
				},
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, HONORED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Khan Jehn slain
						provider = { "n", 5601 },	-- Khan Jehn
						coord = { 66.0, 80.4, MAP.DESOLACE },
					}),
					i(271801),	-- Abandoned Ferocity
					i(271805),	-- Thrice-Damned Effigy
					i(271802),	-- Bludgeon of Betrayed Virtues
				},
			}),
			q(93196, {	-- Khan Jehn (Magram)
				sourceQuest = 93188,	-- Return to Orgrul
				qg = 253136,	-- Orgrul
				coord = { 35.6, 12.8, MAP.SHENDRALAS },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, HONORED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Khan Jehn resurrected
						providers = {
							{ "n", 254357 },	-- Khan Jehn
							{ "i", 257517 },	-- Ultimate Necromancy Staff
						},
						coord = { 73.8, 73.8, MAP.DESOLACE },
					}),
					i(271803),	-- Greatstaff of the Necrokhans
					i(271804),	-- Soulsplatter Mace
					i(271800),	-- Scavenged Magram Armament
					-- TODO: also unlocks a character title (spell 1261773).
				},
			}),
			q(1375, {	-- Khan Shaka
				sourceQuest = 1371,	-- Gizmo for Warug
				qg = 5398,	-- Warug
				coord = { 74.8, 68.0, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.REMOVED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Khan Shaka's Head
						provider = { "i", 6073 },	-- Khan Shaka's Head
						coord = { 40.6, 95.6, MAP.DESOLACE },
						cr = 5602,	-- Khan Shaka
					}),
				},
			}),
			q(5561, {	-- Kodo Roundup
				qg = 11596,	-- Smeed Scrabblescrew
				coord = { 60.8, 61.8, MAP.DESOLACE },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/5 Kodos Tamed
						provider = { "i", 13892 },	-- Kodo Kombobulator
						crs = {
							4702,	-- Ancient Kodo
							4700,	-- Aged Kodo
							4701,	-- Dying Kodo
							11627,	-- Tamed Kodo
						},
					}),
					i(15697),	-- Kodo Rustler Boots
					i(15698),	-- Wrangling Spaulders
				},
			}),
			q(92817, {	-- Leather Technique
				qg = 253166,	-- Talra
				coord = { 34.5, 87.0, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Barbaric Harness
						cost = {{ "i", 5739, 1 }},	-- Barbaric Harness
					}),
					i(252833),	-- Pattern: Mystic Thick Armor Kit
					i(252883),	-- Pattern: Blue Suede Armor
				},
			}),
			q(1367, {	-- Magram Alliance
				qg = 5412,	-- Gurda Wildmane
				coord = { 56.2, 59.6, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 30,
			}),
			q(92755, {	-- Mysterious Mysticism
				qg = 253096,	-- Halea
				coord = { 35.5, 92.2, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/3 Greater Mystic Essence
						cost = {{ "i", 11135, 3 }},	-- 3x Greater Mystic Essence
					}),
					i(249486),	-- Formula: Enchant Bracer - Lesser Agility
					i(249489),	-- Formula: Enchant Bracer - Lesser Healing Power
				},
			}),
			q(93465, {	-- Notes on Draenethyst
				sourceQuest = 93464,	-- The Visiting Mage
				qg = 11863,	-- Azore Aldamort <The Argent Dawn>
				coord = { 38.8, 27.2, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 30,
				groups = {
					o(613843, {	-- Wall of Fire
						coord = { 80.6, 77.0, MAP.DESOLACE },
						cost = { { "i", 259357, 1 } },	-- Burning Keystone
						groups = {
							objective(1, {	-- 0/1 Gimashi's Findings
								questID = 93465,	-- Notes on Draenethyst
								provider = { "i", 258774 },	-- Gimashi's Findings
								cr = 255003,	-- Gimashi
								coord = { 80.8, 76.6, MAP.DESOLACE },
							}),
						},
					}),
				},
			}),
			q(1373, {	-- Ongeku
				sourceQuest = 1370,	-- Stealing Supplies
				qg = 5397,	-- Uthek the Wise
				coord = { 36.2, 79.2, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				maps = { MAP.SWAMP_OF_SORROWS },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Draenethyst Shard
						provider = { "i", 6190 },	-- Draenethyst Shard
						coord = { 65.0, 21.0, MAP.SWAMP_OF_SORROWS },
						cr = 5622,	-- Ongeku
					}),
				},
			}),
			q(6143, {	-- Other Fish to Fry
				qg = 12340,	-- Drulzegar Skraghook
				coord = { 23.2, 72.8, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 32,
				groups = {
					objective(1, {	-- 0/7 Slitherblade Myrmidon slain
						provider = { "n", 4714 },	-- Slitherblade Myrmidon
					}),
					objective(2, {	-- 0/7 Slitherblade Naga slain
						provider = { "n", 4711 },	-- Slitherblade Naga
					}),
					objective(3, {	-- 0/5 Slitherblade Sorceress slain
						provider = { "n", 4712 },	-- Slitherblade Sorceress
					}),
				},
			}),
			q(5581, {	-- Portals of the Legion (H)
				sourceQuest = 5381,	-- Hand of Iruxos
				qgs = {
					11624,	-- Taiga Wisemane
				},
				coords = {
					{ 25.8, 68.2, MAP.DESOLACE },
				},
				races = HORDE_ONLY,
				lvl = 32,
				groups = {
					objective(1, {	-- 0/6 Portals Banished
						providers = {
							{ "i",  14547 },	-- Hand of Iruxos
							{ "o", 177243 },	-- Demon Portal
						},
						cr = 11937,	-- Demon Portal Guardian
					}),
					i(16794),	-- Gripsteel Wristguards
					i(16873),	-- Braidfur Gloves
				},
			}),
			q(1384, {	-- Raid on the Kolkar
				sourceQuest = 1368,	-- Gelkis Alliance
				qg = 5397,	-- Uthek the Wise
				coord = { 36.2, 79.2, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/10 Crude Charm
						provider = { "i", 6079 },	-- Crude Charm
						crs = {
							12977,	-- Kolkar Ambusher
							4636,	-- Kolkar Battle Lord
							4632,	-- Kolkar Centaur
							4637,	-- Kolkar Destroyer
							4634,	-- Kolkar Mauler
							4633,	-- Kolkar Scout
							12976,	-- Kolkar Waylayer
							4635,	-- Kolkar Windchaser
						},
					}),
				},
			}),
			q(1458, {	-- Reagents for Reclaimers Inc. (1/4)
				sourceQuest = 1453,	-- Reclaimers' Business in Desolace
				qg = 5638,	-- Kreldig Ungor
				coord = { 66.2, 9.6, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/10 Hatefury Claw
						provider = { "i", 6246 },	-- Hatefury Claw
						crs = {
							4673,	-- Hatefury Betrayer
							4672,	-- Hatefury Felsworn
							4675,	-- Hatefury Hellcaller
							4670,	-- Hatefury Rogue
							4674,	-- Hatefury Shadowstalker
							4671,	-- Hatefury Trickster
							14225,	-- Prince Kellen
						},
					}),
					objective(2, {	-- 0/10 Hatefury Horn
						provider = { "i", 6247 },	-- Hatefury Horn
						crs = {
							4673,	-- Hatefury Betrayer
							4672,	-- Hatefury Felsworn
							4675,	-- Hatefury Hellcaller
							4670,	-- Hatefury Rogue
							4674,	-- Hatefury Shadowstalker
							4671,	-- Hatefury Trickster
							14225,	-- Prince Kellen
						},
					}),
				},
			}),
			q(1459, {	-- Reagents for Reclaimers Inc. (2/4)
				sourceQuest = 1458,	-- Reagents for Reclaimers Inc. (1/4)
				qg = 5638,	-- Kreldig Ungor
				coord = { 66.2, 9.6, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/7 Scorpashi Venom
						provider = { "i", 6248 },	-- Scorpashi Venom
						crs = {
							4697,	-- Scorpashi Lasher
							4696,	-- Scorpashi Snapper
							4699,	-- Scorpashi Venomlash
						},
					}),
					objective(2, {	-- 0/3 Aged Kodo Hide
						provider = { "i", 6249 },	-- Aged Kodo Hide
						cr = 4700,	-- Aged Kodo
					}),
				},
			}),
			q(1466, {	-- Reagents for Reclaimers Inc. (3/4)
				sourceQuest = 1459,	-- Reagents for Reclaimers Inc. (2/4)
				qg = 5638,	-- Kreldig Ungor
				coord = { 66.2, 9.6, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/10 Felhound Brain
						provider = { "i", 6250 },	-- Felhound Brain
						crs = {
							4685,	-- Ley Hunter
							4681,	-- Mage Hunter
							4678,	-- Mana Eater
						},
					}),
					objective(2, {	-- 0/10 Nether Wing
						provider = { "i", 6251 },	-- Nether Wing
						crs = {
							4679,	-- Nether Maiden
							4682,	-- Nether Sister
							4684,	-- Nether Sorceress
						},
					}),
					objective(3, {	-- 0/10 Doomwarder Blood
						provider = { "i", 6252 },	-- Doomwarder Blood
						crs = {
							4680,	-- Doomwarder Captain
							14226,	-- Kaskk
							5760,	-- Lord Azrethoc
						},
					}),
				},
			}),
			q(1467, {	-- Reagents for Reclaimers Inc. (4/4)
				sourceQuest = 1466,	-- Reagents for Reclaimers Inc. (3/4)
				qg = 5638,	-- Kreldig Ungor
				qi = 6253,	-- Leftwitch's Package
				coord = { 66.2, 9.6, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					i(6793),	-- Auric Bracers
					i(6794),	-- Stormfire Gauntlets / Tawny Gloves [LEGION+]
				},
			}),
			q(1453, {	-- Reclaimers' Business in Desolace
				qg = 5637,	-- Roetten Stonehammer
				coord = { 69.6, 21.0, MAP.IRONFORGE },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(1361, {	-- Regthar Deathgate
				qgs = {
					2229,	-- Krusk
					4485,	-- Belgrom Rockmaul
				},
				coords = {
					{ 63.24, 20.68, MAP.HILLSBRAD_FOOTHILLS },	-- Krusk
					{ 75.0, 34.2, MAP.ORGRIMMAR },	-- Belgrom Rockmaul
				},
				maps = { MAP.THE_BARRENS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(1440, {	-- Return to Vahlarriel
				sourceQuest = 1439,	-- Search for Tyranis
				qg = 5644,	-- Dalinda Malem
				coord = { 54.8, 26.2, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- Rescue Dalinda Malem
						provider = { "n", 5644 },	-- Dalinda Malem
					}),
					i(9687),	-- Grappler's Belt
					i(9698),	-- Gloves of Insight
					i(9699),	-- Garrison Cloak
					i(11884),	-- Moonlit Amice
				},
			}),
			q(5741, {	-- Sceptre of Light
				qg = 11863,	-- Azore Aldamort <The Argent Dawn>
				coord = { 38.8, 27.2, MAP.DESOLACE },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Sceptre of Light
						provider = { "i", 15750 },	-- Sceptre of Light
						coord = { 55.2, 30.0, MAP.DESOLACE },
						cr = 13019,	-- Burning Blade Seer
					}),
				},
			}),
			q(1439, {	-- Search for Tyranis
				sourceQuest = 1438,	-- Vahlarriel's Search (3/3)
				qg = 5644,	-- Dalinda Malem
				coord = { 54.8, 26.2, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Tyranis' Pendant
						provider = { "i", 6767 },	-- Tyranis' Pendant
						coord = { 53.0, 28.4, MAP.DESOLACE },
						cr = 5643,	-- Tyranis Malem
					}),
				},
			}),
			q(1370, {	-- Stealing Supplies
				sourceQuest = 1384,	-- Raid on the Kolkar
				qg = 5397,	-- Uthek the Wise
				coord = { 36.2, 79.2, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/6 Crudely Dried Meat
						providers = {
							{ "i", 6069 },	-- Crudely Dried Meat
							{ "o", 22245 },	-- Sack of Meat
						},
					}),
					i(3463),	-- Silver Star [Classic] / Broken Silver Star [TBC]
					i(3464),	-- Feathered Arrow
					i(3465),	-- Exploding Shot
				},
			}),
			q(1382, {	-- Strange Alliance
				description = "Once you complete 'Khan Hratha' for the Magram Clan, you can accept and start working on this quest. Bare in mind that it is quite-the-grind to get back to Friendly. Best of luck to you!",
				qg = 5396,	-- Captain Pentigast
				coord = { 66.7, 11.0, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(93045, {	-- Test Your Theory
				sourceQuest = 93044,	-- A Cleansing Cry
				qg = 5397,	-- Uthek the Wise
				qi = 256057,	-- Draenethyst Crystal (PQI!)
				coord = { 36.2, 79.2, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, HONORED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 35,
				groups = {
					objective(1),	-- 0/1 Dispel the Accursed Skull
					i(271794),	-- Centaur Spear
					i(271795),	-- Wanderer's Broadsword
					i(271799),	-- Desert Crawler's Claw
				},
			}),
			q(79939, {	-- The Broken Hammer
				sourceQuest = 96438,	-- Battle at the Mannoroc Coven
				provider = { "o", 423703 },	-- Broken Warhammer
				qi = 215441,	-- Broken Hammer (PQI!)
				coord = { 52.7, 84.8, MAP.DESOLACE },
				maps = { MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Torn Letter
						provider = { "i", 216956 },	-- Torn Letter
						cr = 4668,	-- Burning Blade Summoner
					}),
				},
			}),
			q(1435, {	-- The Burning of Spirits
				sourceQuest = 1433,	-- Alliance Relations (3/4)
				qg = 4498,	-- Maurin Bonesplitter
				coord = { 52.2, 53.4, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/15 Infused Burning Gem
						providers = {
							{ "i", 6435 },	-- Infused Burning Gem
							{ "i", 6436 },	-- Burning Gem
						},
						coord = { 55.0, 26.7, MAP.DESOLACE },
						crs = {
							4665,	-- Burning Blade Adept
							4663,	-- Burning Blade Augur
							4666,	-- Burning Blade Felsworn
							4664,	-- Burning Blade Reaver
						},
					}),
					-- i(6766),	-- Flayed Demon Skin (old2) [TODO: Double check that this actually is given... strange name.]
				},
			}),
			q(1480, {	-- The Corrupter (1/5)
				qs = 20310,	-- Flayed Demon Skin (QS!)
				races = HORDE_ONLY,
				crs = {
					4665,	-- Burning Blade Adept
					4663,	-- Burning Blade Augur
					4666,	-- Burning Blade Felsworn
					4705,	-- Burning Blade Invoker
					4664,	-- Burning Blade Reaver
					13019,	-- Burning Blade Seer
					4667,	-- Burning Blade Shadowmage
					4668,	-- Burning Blade Summoner
				},
				lvl = 25,
			}),
			q(1481, {	-- The Corrupter (2/5)
				sourceQuest = 1480,	-- The Corrupter (1/5)
				qg = 4498,	-- Maurin Bonesplitter
				coord = { 52.2, 53.4, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Shadowstalker Scalp
						provider = { "i", 6441 },	-- Shadowstalker Scalp
						coord = { 75.8, 20.0, MAP.DESOLACE },
						cr = 4674,	-- Hatefury Shadowstalker
					}),
				},
			}),
			q(1482, {	-- The Corrupter (3/5)
				sourceQuest = 1481,	-- The Corrupter (2/5)
				qg = 4498,	-- Maurin Bonesplitter
				coord = { 52.2, 53.4, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Oracle Crystal
						provider = { "i", 6442 },	-- Oracle Crystal
						coord = { 31.0, 15.4, MAP.DESOLACE },
						cr = 4718,	-- Slitherblade Oracle
					}),
				},
			}),
			q(1484, {	-- The Corrupter (4/5)
				sourceQuest = 1482,	-- The Corrupter (3/5)
				qg = 4498,	-- Maurin Bonesplitter
				coord = { 52.2, 53.4, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 25,
			}),
			q(1488, {	-- The Corrupter (5/5)
				sourceQuest = 1484,	-- The Corrupter (4/5)
				qg = 5641,	-- Takata Steelblade
				coord = { 52.6, 54.2, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Lord Azrethoc slain
						provider = { "n", 5760 },	-- Lord Azrethoc
					}),
					objective(2, {	-- 0/1 Jugkar Grim'rod slain
						provider = { "n", 5771 },	-- Jugkar Grim'rod
						coord = { 55.8, 77.6, MAP.DESOLACE },
					}),
					i(6746),	-- Basalt Buckler
					i(6747),	-- Enforcer Pauldrons
				},
			}),
			q(1454, {	-- The Karnitol Shipwreck (1/4)
				sourceQuests = {
					1453,	-- Reclaimers' Business in Desolace
				},
				qg = 5638,	-- Kreldig Ungor
				coord = { 66.2, 9.6, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(1455, {	-- The Karnitol Shipwreck (2/4)
				sourceQuest = 1454,	-- The Karnitol Shipwreck (1/4)
				provider = { "o", 35251 },	-- Karnitol's Chest
				coord = { 36.1, 30.4, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(1456, {	-- The Karnitol Shipwreck (3/4)
				sourceQuest = 1455,	-- The Karnitol Shipwreck (2/4)
				qg = 5638,	-- Kreldig Ungor
				coord = { 66.2, 9.6, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Karnitol's Satchel
						provider = { "i", 6245 },	-- Karnitol's Satchel
						crs = {
							4719,	-- Slitherblade Sea Witch
							4716,	-- Slitherblade Tidehunter
						},
					}),
				},
			}),
			q(1457, {	-- The Karnitol Shipwreck (4/4)
				sourceQuest = 1456,	-- The Karnitol Shipwreck (3/4)
				qg = 5638,	-- Kreldig Ungor
				qi = 6245,	-- Karnitol's Satchel
				coord = { 66.2, 9.6, MAP.DESOLACE },
				maps = { MAP.IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					i(6791),	-- Hellion Boots
					i(6792),	-- Sanguine Pauldrons
				},
			}),
			q(1362, {	-- The Kolkar of Desolace
				sourceQuest = 1361,	-- Regthar Deathgate
				qg = 3389,	-- Regthar Deathgate
				coord = { 45.2, 28.4, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 30,
			}),
			q(1437, {	-- Vahlarriel's Search (1/3)
				qg = 5642,	-- Vahlarriel Demonslayer
				coord = { 66.4, 11.8, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(1465, {	-- Vahlarriel's Search (2/3)
				sourceQuest = 1437,	-- Vahlarriel's Search (1/3)
				provider = { "o", 50961 },	-- Malem Chest
				qi = 6479,	-- Malem Pendant (PQI!)
				coord = { 56.6, 17.8, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(1438, {	-- Vahlarriel's Search (3/3)
				sourceQuest = 1465,	-- Vahlarriel's Search (2/3)
				qg = 5642,	-- Vahlarriel Demonslayer
				coord = { 66.4, 11.8, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(97284, {	-- Vahlarriel's Vengeance
				qg = 5642,	-- Vahlarriel Demonslayer
				coord = { 66.4, 11.4, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/4 Burning Blade Augur slain
						provider = { "n", 4663 },	-- Burning Blade Augur
					}),
					objective(2, {	-- 0/4 Burning Blade Reaver slain
						provider = { "n", 4664 },	-- Burning Blade Reaver
					}),
					objective(3, {	-- 0/4 Burning Blade Adept slain
						provider = { "n", 4665 },	-- Burning Blade Adept
					}),
					objective(4, {	-- 0/4 Burning Blade Felsworn slain
						provider = { "n", 4666 },	-- Burning Blade Felsworn
					}),
				},
			}),
		}),
		n(RARES, {
			n(14229, {	-- Accursed Slitherblade
				coords = {
					{ 35.8, 3.8, MAP.DESOLACE },
					{ 40.6, 12.8, MAP.DESOLACE },
					{ 29.6, 13.0, MAP.DESOLACE },
					{ 30.8, 19.8, MAP.DESOLACE },
				},
				groups = {
					i(284713, {	-- Accursed Legguards
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(11688, {	-- Cursed Centaur
				isBounty = true,
				coords = {
					{ 29.8, 62.6, MAP.DESOLACE },
				},
			}),
			n(14228, {	-- Giggler
				coords = {
					{ 50.8, 9.2, MAP.DESOLACE },
					{ 57.4, 10.0, MAP.DESOLACE },
					{ 60.2, 24.8, MAP.DESOLACE },
					{ 66.6, 17.4, MAP.DESOLACE },
					{ 67.2, 23.4, MAP.DESOLACE },
					{ 63.8, 34.8, MAP.DESOLACE },
				},
				groups = {
					i(284712, {	-- Hyena Hide Helm
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(14227, {	-- Hissperak
				coords = {
					{ 55.6, 49.8, MAP.DESOLACE },
					{ 43.6, 42.6, MAP.DESOLACE },
					{ 41.8, 47.8, MAP.DESOLACE },
					{ 43.6, 51.0, MAP.DESOLACE },
					{ 46.6, 54.4, MAP.DESOLACE },
					{ 43.8, 61.8, MAP.DESOLACE },
				},
				groups = {
					i(284707, {	-- Basilisk Sinew Belt
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(14226, {	-- Kaskk
				coords = {
					{ 49.6, 68.8, MAP.DESOLACE },
					{ 50.6, 75.8, MAP.DESOLACE },
					{ 51.0, 80.8, MAP.DESOLACE },
					{ 52.0, 85.8, MAP.DESOLACE },
					{ 57.0, 74.6, MAP.DESOLACE },
				},
				groups = {
					i(284708, {	-- Demonstrike Emblem
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(14225, {	-- Prince Kellen
				coords = {
					{ 74.6, 13.4, MAP.DESOLACE },
					{ 76.4, 18.6, MAP.DESOLACE },
					{ 77.8, 23.2, MAP.DESOLACE },
				},
				groups = {
					i(284717, {	-- Royal Satyr Slicer
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		n(TREASURES, {
			o(613836, {	-- Burning Keystone
				description = "The key to the tower where Gimashi is, for Notes on Draenethyst.",
				coord = { 82.4, 81.1, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(259357),	-- Burning Keystone
				},
			}),
			o(423898, {	-- Mysterious Book
				coord = { 55.1, 26.2, MAP.DESOLACE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(215817),	-- Demons and You
				},
			}),
			o(176582, {	-- Shellfish Trap
				description = "You can interact with Shellfish Traps only during the quest |cFFE50D12Fish in a Bucket|r (5421).\n\nIf you want to obtain the |cFFFFFFFFBig Iron Fishing Pole|r, |cFFFFFFFFDO NOT|r turn in the quest until you do.",
				coords = {
					{ 20.3, 71.3, MAP.DESOLACE },
					{ 23.4, 77.1, MAP.DESOLACE },
					{ 18.1, 86.5, MAP.DESOLACE },
				},
				races = HORDE_ONLY,
				groups = {
					i(6367),	-- Big Iron Fishing Pole
					i(13545),	-- Shellfish
				},
			}),
		}),
		n(VENDORS, {
			n(12960, {	-- Christi Galvanis <General Goods>
				coord = { 66.4, 6.8, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					3108,	-- Heavy Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
					3131,	-- Weighted Throwing Axe
					15327,	-- Wicked Throwing Dagger
				}},
			}),
			n(253139, {	-- Gorhak <Magram Clan Quartermaster>
				coord = { 66.2, 79.4, MAP.DESOLACE },
				minReputation = { FACTION_MAGRAM_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(249486, {	-- Formula: Enchant Bracer - Lesser Agility (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(249489, {	-- Formula: Enchant Bracer - Lesser Healing Power (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(274491, {	-- Pattern: Centaur Hoofwarmers (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(252833, {	-- Pattern: Mystic Thick Armor Kit (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(253974, {	-- Pattern: Silk Reagent Bag (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(254682, {	-- Pattern: Stormcloth Gloves (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(251390, {	-- Plans: Hard Gold Gauntlet (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(251458, {	-- Plans: Iron Morningstar (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(250985, {	-- Recipe: Greater Frenzy Potion (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(250979, {	-- Recipe: Greater Spellblasting Potion (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(269901, {	-- Schematic: Centaur Banner Deployment Device (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(269903, {	-- Schematic: Hoof-Shaped Foot Pedal (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
				},
			}),
			n(1322, {	-- Maxton Strang <Mail Armor Merchant>
				coords = {
					{ 67.8, 8.4, MAP.DESOLACE },
					{ 67.8, 8.6, MAP.DESOLACE },
				},
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_AUGMENTED_CHAIN"),	-- Augmented Chain
					{ "pop" },
					{ "select", "itemID",
						2448,	-- Heavy Pavise
						17189,	-- Metal Buckler
					},
				},
			}),
			n(253140, {	-- Molkar <Gelkis Clan Quartermaster>
				coord = { 35.6, 92.0, MAP.DESOLACE },
				minReputation = { FACTION_GELKIS_CLAN_CENTAUR, FRIENDLY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(249486, {	-- Formula: Enchant Bracer - Lesser Agility (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(249489, {	-- Formula: Enchant Bracer - Lesser Healing Power (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(274491, {	-- Pattern: Centaur Hoofwarmers (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(252833, {	-- Pattern: Mystic Thick Armor Kit (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(253974, {	-- Pattern: Silk Reagent Bag (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(254682, {	-- Pattern: Stormcloth Gloves (RECIPE!)
						cost = { { "i", 254432, 15 } },	-- 15x Carved Centaur Totem
					}),
					i(251390, {	-- Plans: Hard Gold Gauntlet (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(251458, {	-- Plans: Iron Morningstar (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(250985, {	-- Recipe: Greater Frenzy Potion (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(250979, {	-- Recipe: Greater Spellblasting Potion (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(269901, {	-- Schematic: Centaur Banner Deployment Device (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
					i(269903, {	-- Schematic: Hoof-Shaped Foot Pedal (RECIPE!)
						cost = { { "i", 254432, 60 } },	-- 60x Carved Centaur Totem
					}),
				},
			}),
			n(12045, {	-- Hae'Wilani <Axecrafter>
				coords = {
					{ 25.8, 71.0, MAP.DESOLACE },
				},
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					2523,	-- Bullova
					2522,	-- Crescent Axe
					2530,	-- Francisca
					2531,	-- Great Axe
					12249,	-- Merciless Axe
				}},
				groups = {
					i(12250, {	-- Midnight Axe
						isLimited = true,
					}),
				},
			}),
			n(8150, {	-- Janet Hommers <Food & Drink>
				coord = { 66.2, 6.6, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_FOOD_DRINK,	-- Drink
						SymSelector.VENDOR_FOOD_MUSHROOM,	-- Mushroom
					},
					{ "pop" },
				},
				groups = {
					i(12240),	-- Recipe: Heavy Kodo Stew (RECIPE!)
					i(12233),	-- Recipe: Mystery Stew (RECIPE!)
				},
			}),
			n(9636, {	-- Kireena <Trade Goods>
				coord = { 51.0, 53.4, MAP.DESOLACE },
				races = HORDE_ONLY,
				groups = {
					i(7114, {	-- Pattern: Azure Silk Gloves (RECIPE!)
						isLimited = true,
					}),
					i(12232),	-- Recipe: Carrion Surprise (RECIPE!)
					i(12240),	-- Recipe: Heavy Kodo Stew (RECIPE!)
				},
			}),
			n(8878, {	-- Muuran <Superior Macecrafter>
				coord = { 55.6, 56.6, MAP.DESOLACE },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					2527,	-- Battle Staff
					2532,	-- Morning Star
					2524,	-- Truncheon
					2525,	-- War Hammer
					2533,	-- War Maul
					2535,	-- War Staff
				}},
				groups = {
					i(10858, {	-- Plans: Solid Iron Maul (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(12246, {	-- Super-Seller 680
				coord = { 40.6, 79.2, MAP.DESOLACE },
				sym = {{ "select", "itemID",
					11284,	-- Accurate Slugs
					4498,	-- Brown Leather Satchel
					3137,	-- Deadly Throwing Axe
					4471,	-- Flint and Tinder
					15326,	-- Gleaming Throwing Axe
					4497,	-- Heavy Brown Bag
					2519,	-- Heavy Shot
					3108,	-- Heavy Throwing Dagger
					11285,	-- Jagged Arrow
					3107,	-- Keen Throwing Knife
					1205,	-- Melon Juice
					1645,	-- Moonberry Juice
					3030,	-- Razor Arrow
					159,	-- Refreshing Spring Water
					1477,	-- Scroll of Agility II
					2290,	-- Scroll of Intellect II
					4421,	-- Scroll of Protection III
					4424,	-- Scroll of Spirit III
					1711,	-- Scroll of Stamina II
					2289,	-- Scroll of Strength II
					2515,	-- Sharp Arrow
					3135,	-- Sharp Throwing Axe
					4470,	-- Simple Wood
					3033,	-- Solid Shot
					11291,	-- Star Wood
					1708,	-- Sweet Nectar
					15327,	-- Wicked Throwing Dagger
				}},
				groups = {
					i(7087),	-- Pattern: Crimson Silk Cloak (RECIPE!)
					i(6401),	-- Pattern: Dark Silk Shirt (RECIPE!)
					i(14630),	-- Pattern: Enchanter's Cowl (RECIPE!)
					i(4609),	-- Recipe: Barbecued Buzzard Wing (RECIPE!)
					i(3734),	-- Recipe: Big Bear Steak (RECIPE!)
					i(12229),	-- Recipe: Hot Wolf Ribs (RECIPE!)
					i(12227),	-- Recipe: Lean Wolf Steak (RECIPE!)
					i(12233),	-- Recipe: Mystery Stew (RECIPE!)
					i(13310),	-- Schematic: Accurate Scope (RECIPE!)
					i(7561),	-- Schematic: Goblin Jumper Cables (RECIPE!)
					i(13308),	-- Schematic: Ice Deflector (RECIPE!)
				},
			}),
			n(12027, {	-- Tukk <General Goods Vendor>
				coord = { 25.0, 71.8, MAP.DESOLACE },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					3108,	-- Heavy Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
					3131,	-- Weighted Throwing Axe
					15327,	-- Wicked Throwing Dagger
				}},
			}),
			n(12245, {	-- Vendor-Tron 1000
				coord = { 60.2, 38.0, MAP.DESOLACE },
				sym = {{ "select", "itemID",
					2325,	-- Black Dye
					6532,	-- Bright Baubles
					3857,	-- Coal
					2320,	-- Coarse Thread
					6217,	-- Copper Rod
					8925,	-- Crystal Vial
					2928,	-- Dust of Decay
					3371,	-- Empty Vial
					2321,	-- Fine Thread
					6256,	-- Fishing Pole
					4340,	-- Gray Dye
					1710,	-- Greater Healing Potion
					8343,	-- Heavy Silken Thread
					4400,	-- Heavy Stock
					2692,	-- Hot Spices
					3372,	-- Leaded Vial
					3827,	-- Mana Potion
					2678,	-- Mild Spices
					2901,	-- Mining Pick
					6530,	-- Nightcrawlers
					4342,	-- Purple Dye
					2604,	-- Red Dye
					4289,	-- Salt
					4291,	-- Silken Thread
					7005,	-- Skinning Knife
					3713,	-- Soothing Spices
					3466,	-- Strong Flux
					2880,	-- Weak Flux
					4399,	-- Wooden Stock
					4341,	-- Yellow Dye
				}},
				groups = {
					i(5973),	-- Pattern: Barbaric Leggings (RECIPE!)
					i(7613),	-- Pattern: Green Leather Armor (RECIPE!)
					i(7451),	-- Pattern: Green Whelp Bracers (RECIPE!)
					i(12232),	-- Recipe: Carrion Surprise (RECIPE!)
					i(5642),	-- Recipe: Free Action Potion (RECIPE!)
					i(5643),	-- Recipe: Great Rage Potion (RECIPE!)
					i(12240),	-- Recipe: Heavy Kodo Stew (RECIPE!)
					i(3735),	-- Recipe: Hot Lion Chops (RECIPE!)
					i(12231),	-- Recipe: Jungle Stew (RECIPE!)
					i(5489),	-- Recipe: Lean Venison (RECIPE!)
					i(12228),	-- Recipe: Roast Raptor (RECIPE!)
					i(6068),	-- Recipe: Shadow Oil (RECIPE!)
				},
			}),
			n(12033, {	-- Wulan <Cooking Supplies>
				coord = { 26.2, 69.8, MAP.DESOLACE },
				races = HORDE_ONLY,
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
				groups = {
					i(16072, {	-- Expert Cookbook
						rank = 3,
					}),
					i(17062),	-- Recipe: Mithril Head Trout (RECIPE!)
					i(6369),	-- Recipe: Rockscale Cod (RECIPE!)
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(2620, {	-- Augural Shroud
				coords = {
					{ 52.2, 83.6, MAP.DESOLACE },
					{ 48.2, 75.8, MAP.DESOLACE },
					{ 53.2, 71.0, MAP.DESOLACE },
				},
				crs = {
					4684,	-- Nether Sorceress
				},
			}),
			i(254432, {	-- Carved Centaur Totem
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(249488, {	-- Formula: Enchant Bracer - Agility (RECIPE!)
				cr = 4681,	-- Mage Hunter
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(254016, {	-- Pattern: Earthen Silk Hood (RECIPE!)
				cr = 4719,	-- Slitherblade Sea Witch
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(211247, {	-- Pattern: Phoenix Bindings (RECIPE!)
				cr = 4663,	-- Burning Blade Augur
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(254681, {	-- Pattern: Stormcloth Pants (RECIPE!)
				cr = 4658,	-- Maraudine Stormer
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(251387, {	-- Plans: Hard Gold Bracers (RECIPE!)
				cr = 4711,	-- Slitherblade Naga
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(251392, {	-- Plans: Shining Mithril Breastplate (RECIPE!)
				crs = {
					11559,	-- Outcast Necromancer
					253272,	-- Magram Necromancer
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(250370, {	-- Recipe: Elixir of Fortitude (RECIPE!)
				cr = 4632,	-- Kolkar Centaur
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(250363, {	-- Recipe: Potion of Predatory Senses (RECIPE!)
				cr = 4684,	-- Nether Sorceress
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(6074, {	-- War Horn Mouthpiece
				crs = {
					6070,	-- Maraudine Khan Advisor
					6069,	-- Maraudine Khan Guard
					4659,	-- Maraudine Marauder
					4656,	-- Maraudine Mauler
					4654,	-- Maraudine Scout
					4658,	-- Maraudine Stormer
					4657,	-- Maraudine Windchaser
					4655,	-- Maraudine Wrangler
				},
			}),
		}),
	},
});
root(ROOTS.HiddenQuestTriggers, {
	q(8458, {	-- Completes with The Corrupter (2/5) (1481)
		races = HORDE_ONLY,
	}),
	q(92822, {	-- Accepting Umarak's offer to change your centaur clan (Gelkis to Magram, per a report)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(92823, {	-- Accepting Umarak's offer to change your centaur clan (Magram to Gelkis, per a report)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
});
