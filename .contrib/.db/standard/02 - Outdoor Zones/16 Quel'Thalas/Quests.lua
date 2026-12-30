---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local POPS_UP_ON_ALTS_THE_FIRST_TIME_YOU_DESCRIPTION = createLocalizationString({
	readable = "Pops up on Alts the first time you enter Sanctum of Light and leads you to the Scouting...",
	constant = "POPS_UP_ON_ALTS_THE_FIRST_TIME_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "Pops up on Alts the first time you enter Sanctum of Light and leads you to the Scouting Map so you can chose where to start your Campaign.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "其他角色首次进入圣光秘殿时会出现，并引导你前往侦察地图，以便选择开始战役的区域。",
		-- TODO: tw = "",
	},
});
local AVAILABLE_AFTER_COMPLETING_ONE_OF_THE_OPTIONAL_ZONES_DESCRIPTION = createLocalizationString({
	readable = "Available after completing one of the optional zones after Eversong's campaign.",
	constant = "AVAILABLE_AFTER_COMPLETING_ONE_OF_THE_OPTIONAL_ZONES_DESCRIPTION",
	export = true,
	text = {
		en = "Available after completing one of the optional zones after Eversong's campaign.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在完成永歌战役后，完成其中一个可选区域即可解锁。",
		-- TODO: tw = "",
	},
});
local BECOMES_AVAILABLE_AFTER_ACCEPTING_A_PATH_FORWARD_DESCRIPTION = createLocalizationString({
	readable = "Becomes available after accepting 'A Path Forward' (92689).",
	constant = "BECOMES_AVAILABLE_AFTER_ACCEPTING_A_PATH_FORWARD_DESCRIPTION",
	export = true,
	text = {
		en = "Becomes available after accepting 'A Path Forward' (92689).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“前进之路”（92689）后解锁。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_THE_CUTSCENE_DURING_FROM_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after the cutscene during 'From Darkness, Light' (90867).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_THE_CUTSCENE_DURING_FROM_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after the cutscene during 'From Darkness, Light' (90867).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在“黑暗之中，光明”（90867）任务的过场动画结束后可进行此对话。",
		-- TODO: tw = "",
	},
});
local BECOMES_AVAILABLE_AFTER_ENTERING_THE_SCARLET_MONASTERY_DESCRIPTION = createLocalizationString({
	readable = "Becomes available after entering the Scarlet Monastery.",
	constant = "BECOMES_AVAILABLE_AFTER_ENTERING_THE_SCARLET_MONASTERY_DESCRIPTION",
	export = true,
	text = {
		en = "Becomes available after entering the Scarlet Monastery.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "进入血色修道院后解锁。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, {
	timeline = { ADDED_12_0_1_LAUNCH },
	groups = {
		n(QUESTS, {
			q(95008, {	-- Adventuring in Midnight (Alliance only?)
				qg = 259153,	-- Soridormi
				coord = { 55.7, 70.0, MAP.MIDNIGHT.SILVERMOON_CITY },
			}),
			q(94993, {	-- Adventuring in Midnight (Horde only?)
				description = POPS_UP_ON_ALTS_THE_FIRST_TIME_YOU_DESCRIPTION,
				coord = { 45.7, 67.7, MAP.MIDNIGHT.SILVERMOON_CITY },
				lockCriteria = { 1, "lvl", 80 },	-- Added because this quest pops up only on Alts and can't be completed on a Main Character.	-- Exo
			}),
			q(91854, {	-- Deepening Shadows
				description = AVAILABLE_AFTER_COMPLETING_ONE_OF_THE_OPTIONAL_ZONES_DESCRIPTION,
				qg = 248631,	-- Commander Koruth Mountainfist
				coord = { 45.4, 70.2, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					objective(3, {	-- 0/5 Doomsayers rebuffed
						providers = {
							{ "n", 248826 },	-- Doomsayer
							{ "n", 249040 },	-- Twilight's Blade Cultist
						},
						coord = { 45.6, 58.0, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
				},
			}),
			header(HEADERS.Achievement, 41805, {	-- Arator's Journey
				header(HEADERS.AchCriteria, 41805.01, {	-- The Path of Light
					q(89193, {	-- Arator
						sourceQuest = 86650,	-- Fractured
						qg =240523,	-- Scouting Map
						coord = { 45.5, 70.4, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(86837, {	-- Meet at the Sunwell
						sourceQuest = 89193,	-- Arator
						qg = 237565,	-- Alonsus Faol
						coord = { 45.8, 65.8, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							objective(1, {	-- 0/1 Alonsus Faol slain
								provider = { "n", 237565 },	-- Alonsus Faol <Bishop of Secrets>
								coord = { 45.6, 65.8, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
							objective(2, {	-- 0/1 Speak with Arator
								provider = { "n", 244644 },	-- Arator
								coord = { 45.2, 60.4, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
						},
					}),
					q(86838, {	-- Renewal for the Weary
						sourceQuest = 89193,	-- Arator
						qg = 240240,	-- Alonsus Faol
						coord = { 52.9, 55.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						qi = 237811,	-- Faol's Benediction (QI!)
						groups = {
							objective(1, {	-- 0/10 Sunwell Channeler renewed
								providers = {
									{ "n", 237563 },	-- Sunwell Channeler
									{ "n", 242609 },	-- Faerin Lothar <Lamplighter>
									{ "n", 242614 },	-- Captain Fareeya
									{ "n", 248317 },	-- Nolaki <Tyr's Guard>
									{ "n", 248323 },	-- Taelia Fordragon
									{ "n", 242606 },	-- Valunei <Tyr's Guard>
									{ "n", 242610 },	-- Salandria
									{ "n", 242615 },	-- Mariella Ward
									{ "n", 248318 },	-- Captain Fareeya
									{ "n", 248324 },	-- Tahu Sagewind
									{ "n", 242607 },	-- Nolaki <Tyr's Guard>
									{ "n", 242611 },	-- Mehlar Dawnblade
								},
							}),
							objective(2, {	-- 0/2 Sunwell Channeler slain
								providers = {
									{ "n", 237563 },	-- Sunwell Channeler
									{ "n", 242609 },	-- Faerin Lothar <Lamplighter>
									{ "n", 242614 },	-- Captain Fareeya
									{ "n", 248317 },	-- Nolaki <Tyr's Guard>
									{ "n", 248323 },	-- Taelia Fordragon
									{ "n", 242606 },	-- Valunei <Tyr's Guard>
									{ "n", 242610 },	-- Salandria
									{ "n", 242615 },	-- Mariella Ward
									{ "n", 248318 },	-- Captain Fareeya
									{ "n", 248324 },	-- Tahu Sagewind
									{ "n", 242607 },	-- Nolaki <Tyr's Guard>
									{ "n", 242611 },	-- Mehlar Dawnblade
								},
							}),
							objective(3, {	-- 0/7 Sunwell Channeler slain
								providers = {
									{ "n", 237563 },	-- Sunwell Channeler
									{ "n", 242609 },	-- Faerin Lothar <Lamplighter>
									{ "n", 242614 },	-- Captain Fareeya
									{ "n", 248317 },	-- Nolaki <Tyr's Guard>
									{ "n", 248323 },	-- Taelia Fordragon
									{ "n", 242606 },	-- Valunei <Tyr's Guard>
									{ "n", 242610 },	-- Salandria
									{ "n", 242615 },	-- Mariella Ward
									{ "n", 248318 },	-- Captain Fareeya
									{ "n", 248324 },	-- Tahu Sagewind
									{ "n", 242607 },	-- Nolaki <Tyr's Guard>
									{ "n", 242611 },	-- Mehlar Dawnblade
								},
							}),
							i(251274),	-- Gloves of Renewal
							i(251277),	-- Hands of Renewal
							i(251276),	-- Touch of Renewal
							i(251275),	-- Wraps of Renewal
						},
					}),
					q(86839, {	-- Relics of Light's Hope
						sourceQuest = 86838,	-- Renewal for the Weary
						qg = 240240,	-- Alonsus Faol
						coord = { 52.9, 55.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						groups = {
							objective(2, {	-- 0/1 Speak with Alonsus Faol
								provider = { "n", 240240 },	-- Alonsus Faol <Bishop of Secrets>
								coord = { 52.8, 55.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							}),
							objective(3, {	-- 0/1 Arator and Faol Depart
								provider = { "n", 237273 },	-- Arator
								coord = { 52.8, 55.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							}),
						},
					}),
					------ Stay awhile and listen ------
					--hqt(??, {	-- Stay awhile and listen: Alonsus Faol
					--	name = "Stay awhile and listen: Alonsus Faol",
					--	description = "Dialogue becomes available after accepting 'Relics of Light's Hope' (86839).",
					--	sourceQuest = 86838,	-- Renewal for the Weary
					--	qg = 240240,	-- Alonsus Faol
					--	coord = { 52.9, 55.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					--}),
					--
					q(86840, {	-- Flickering Hope
						sourceQuest = 86839,	-- To Light's Hope
						qg = 237594,	-- Lord Maxwell Tyrosus
						coord = { 73.9, 53.6, EASTERN_PLAGUELANDS },
						groups = {
							objective(1, {	-- 0/100% Light's Hope defended
								providers = {
									{ "n", 237731 },	-- Ravaging Abomination
									{ "n", 237739 },	-- Scourge Remnant
								},
							}),
							i(251720),	-- Light's Hope Epaulets
							i(251719),	-- Light's Hope Mantle
							i(251722),	-- Light's Hope Shoulderpads
							i(251721),	-- Light's Hope Shoulders
						},
					}),
					q(86841, {	-- Relics of Paladins Past
						sourceQuest = 86840,	-- Flickering Hope
						qg = 237594,	-- Lord Maxwell Tyrosus
						coord = { 73.9, 53.6, EASTERN_PLAGUELANDS },
						groups = {
							objective(2, {	-- 0/1 Lena Stormpike's Stein
								providers = {
									{ "i", 237518 },	-- Lena Stormpike's Stein
									{ "o", 508705 },	-- Lena Stormpike's Stein
								},
								coord = { 60.1, 27.6, LIGHTS_HOPE_CHAPEL },
							}),
							objective(3, {	-- 0/1 Vindicator Maraad's Meditation Crystal
								providers = {
									{ "i", 237513 },	-- Vindicator Maraad's Meditation Crystal
									{ "o", 523388 },	-- Maraad's Meditation Crystal
								},
								coord = { 70.4, 42.5, LIGHTS_HOPE_CHAPEL },
							}),
							objective(4, {	-- 0/1 Uther's Healing Kit
								providers = {
									{ "i", 237519 },	-- Uther's Healing Kit
									{ "o", 523391 },	-- Uther's Healing Kit
								},
								coord = { 72.8, 14.7, LIGHTS_HOPE_CHAPEL },
							}),
							objective(5, {	-- 0/1 Krohm Dawnhammer's Smithing Hammer
								providers = {
									{ "i", 237574 },	-- Krohm Dawnhammer's Smithing Hammer
									{ "o", 523389 },	-- Krohm Dawnhammer's Smithing Hammer
								},
								coord = { 76.5, 32.6, LIGHTS_HOPE_CHAPEL },
							}),
							objective(6, {	-- 0/1 Mara Fordragon's Prayer Book
								providers = {
									{ "i", 237573 },	-- Mara Fordragon's Prayer Book
									{ "o", 523390 },	-- Mara Fordragon's Prayer Book
								},
								coord = { 79.2, 23.7, LIGHTS_HOPE_CHAPEL },
							}),
							objective(7, {	-- 0/1 Arator is Parked
								provider = { "n", 241255 },	-- Arator
							}),
						},
					}),
					q(86842, {	-- Scarlet Power
						sourceQuest = 86841,	-- Relics of Paladins Past
						qg = 237601,	-- Alonsus Faol
						coord = { 73.8, 53.5, EASTERN_PLAGUELANDS },
						maps = { 2438 },	-- Scarlet Halls
						groups = {
							objective(3, {	-- 0/1 Meet Faol inside the Monastery
								provider = { "n", 240714 },	-- Alonsus Faol <Bishop of Secrets>
							}),
						},
					}),
					------ Stay awhile and listen ------
					--hqt(??, {	-- Stay awhile and listen: Arator
					--	name = "Stay awhile and listen: Arator",
					--	description = "Dialogue becomes available during 'Scarlet Power' (86842).",
					--	sourceQuest = 86841,	-- Relics of Paladins Past
					--	qg = 241255,	-- Arator
					--	coord = { 73.9, 53.7, EASTERN_PLAGUELANDS },
					--}),
					--
					q(86843, {	-- Light Miswielded
						sourceQuest = 86842,	-- Scarlet Power
						qg = 237602,	-- Alonsus Faol
						coord = { 47.3, 90.8, 2438 },	-- Scarlet Halls
						groups = {
							objective(1, {	-- 0/100% Defeat Scarlet forces
								providers = {
									{ "n", 237801 },	-- Scarlet Footman
									{ "n", 237802 },	-- Scarlet Cleric
									{ "n", 237782 },	-- Scarlet Mage
									{ "n", 237803 },	-- Champion Aelyse
									{ "n", 237783 },	-- Instructor Meyer
									{ "n", 238033 },	-- Abbot Benthar
									{ "n", 237772 },	-- Scarlet Initiate
								},
							}),
						},
					}),
					q(86844, {	-- Light Repurposed
						sourceQuest = 86842,	-- Scarlet Power
						qg = 237602,	-- Alonsus Faol
						coord = { 47.3, 90.8, 2438 },	-- Scarlet Halls
						groups = {
							objective(1, {	-- 0/1 Meyer's Rod of Castigation
								provider = { "i", 237579 },	-- Meyer's Rod of Castigation
								cr = 237783,	-- Instructor Meyer
							}),
							objective(3, {	-- 0/1 Aelyse's Gleaming Falchion
								provider = { "i", 237761 },	-- Aelyse's Gleaming Falchion
							}),
							objective(4, {	-- 0/1 Benthar's Scarlet Spire
								provider = { "i", 237576 },	-- Benthar's Scarlet Spire
								cr = 238033,	-- Abbot Benthar
							}),
							i(251725),	-- Repurposed Scarlet Axe
							i(251732),	-- Repurposed Scarlet Battlestaff
							i(251728),	-- Repurposed Scarlet Blade
							i(251733),	-- Repurposed Scarlet Bow
							i(251729),	-- Repurposed Scarlet Broadsword
							i(251731),	-- Repurposed Scarlet Cane
							i(251730),	-- Repurposed Scarlet Claymore
							i(251726),	-- Repurposed Scarlet Cleaver
							i(251734),	-- Repurposed Scarlet Shiv
							i(251724),	-- Repurposed Scarlet Skullsplitter
							i(251727),	-- Repurposed Scarlet Sword
						},
					}),
					q(92136, {	-- Infusion of Hope
						sourceQuests = {
							86843,	-- Light Miswielded
							86844,	-- Light Repurposed
						},
						qg = 237602,	-- Alonsus Faol
						coords = {
							{ 41.3, 28.8, 2438 },	-- Scarlet Halls
							{ 47.3, 90.8, 2438 },	-- Scarlet Halls
						},
						groups = {
							objective(1, {	-- 0/1 Tell Alonsus you're ready to depart
								provider = { "n", 237602 },	-- Alonsus Faol <Bishop of Secrets>
							}),
						},
					}),
					q(86902, {	-- Relinquishing Relics
						sourceQuest = 92136,	-- Relic Delivery
						qg = 251355,	-- Alonsus Faol
						coord = { 52.6, 55.9, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						groups = { i(257240) },	-- Relinquished Scarlet Charger (MOUNT!)
					}),
					q(86845, {	-- The Sunwalker Path
						sourceQuest = 86902,	-- Relinquishing Relics
						qg = 251355,	-- Alonsus Faol
						coord = { 52.6, 55.9, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						groups = {
							objective(1, {	-- 0/1 Tell Alonsus you're ready to depart
								provider = { "n", 237511 },	-- Alonsus Faol <Bishop of Secrets>
								coord = { 45.6, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
						},
					}),
					q(91000, {	-- A Humble Servant
						sourceQuest = 86845,	-- The Sunwalker Path
						qg = 245186,	-- Sunwalker Dezco
						coord = { 68.9, 37.7, 2372 },	-- Arathi Highlands
						groups = {
							objective(1, {	-- 0/100% Aid Hammerfall
								providers = {
									{ "o", 525458 },	-- Trash Pile
									{ "o", 525459 },	-- Charred Rubble
									{ "n", 240579 },	-- Hungry Rat
									{ "n", 240581 },	-- Disgusting Cockroach
									{ "n", 245257 },	-- Injured Peon
								},
							}),
							objective(2, {	-- 0/1 Speak with Sunwalker Malu
								provider = { "n", 238101 },	-- Sunwalker Malu
							}),
							objective(3, {	-- 0/1 Speak with Sunwalker Nadura
								provider = { "n", 238081 },	-- Sunwalker Nadura
							}),
							i(251818),	-- Humble Servant's Briefs
							i(251819),	-- Humble Servant's Leggings
							i(251816),	-- Humble Servant's Pants
							i(251817),	-- Humble Servant's Tights
						},
					}),
					q(86846, {	-- Resupplying Our Suppliers
						sourceQuest = 86845,	-- The Sunwalker Path
						qg = 245186,	-- Sunwalker Dezco
						coord = { 68.9, 37.7, 2372 },	-- Arathi Highlands
						groups = {
							objective(1, {	-- 0/1 Tailoring supplies for Jun'ha
								provider = { "n", 232033 },	-- Jun'ha <Tailoring Supplies>
							}),
							objective(2, {	-- 0/1 Butcher supplies for Slagg
								provider = { "n", 232031 },	-- Slagg <Superior Butcher>
							}),
							objective(3, {	-- 0/1 Leatherworking supplies for Tunkk
								provider = { "n", 232036 },	-- Tunkk <Leatherworking Supplies>
							}),
							objective(4, {	-- 0/1 Faol Walks Off
								provider = { "n", 240747 },	-- Alonsus Faol <Bishop of Secrets>
							}),
							objective(5, {	-- 0/1 Bowyer supplies for Mu'uta
								provider = { "n", 232037 },	-- Mu'uta <Bowyer>
							}),
							objective(6, {	-- 0/1 Trade goods for Keena
								provider = { "n", 232035 },	-- Keena <Trade Goods>
							}),
						},
					}),
					q(89338, {	-- Gathering Plowshares
						sourceQuests = {
							91000,	-- A Humble Servant
							86846,	-- Resupplying Our Suppliers
						},
						qg = 247299,	-- Sunwalker Dezco
						coord = { 68.5, 32.2, 2372 },	-- Arathi Highlands
						groups = {
							objective(2, {	-- 0/4 Fallen Longsword
								providers = {
									{ "i", 238516 },	-- Fallen Longsword
									{ "o", 525493 },	-- Fallen Longsword
								},
								coords = {
									{ 64.4, 36.0, 2372 },
									{ 64.4, 40.7, 2372 },
									{ 65.3, 39.5, 2372 },
									{ 65.6, 34.0, 2372 },
									{ 65.6, 41.6, 2372 },
									{ 65.7, 37.9, 2372 },
									{ 65.8, 40.9, 2372 },
									{ 66.1, 35.4, 2372 },
									{ 66.8, 42.6, 2372 },
									{ 68.0, 46.2, 2372 },
									{ 68.7, 40.3, 2372 },
									{ 69.3, 45.4, 2372 },
									{ 70.0, 40.9, 2372 },
									{ 70.9, 43.0, 2372 },
								},
							}),
							objective(3, {	-- 0/4 Forgotten Skullcleaver
								providers = {
									{ "i", 238515 },	-- Forgotten Skullcleaver
									{ "o", 525492 },	-- Forgotten Skullcleaver
								},
								coords = {
									{ 64.0, 37.0, 2372 },
									{ 64.1, 39.2, 2372 },
									{ 64.4, 42.7, 2372 },
									{ 64.7, 34.8, 2372 },
									{ 65.9, 33.9, 2372 },
									{ 65.9, 36.8, 2372 },
									{ 66.0, 40.4, 2372 },
									{ 66.2, 45.2, 2372 },
									{ 66.6, 47.7, 2372 },
									{ 66.7, 39.3, 2372 },
									{ 68.0, 40.2, 2372 },
									{ 68.9, 42.0, 2372 },
									{ 70.0, 44.4, 2372 },
									{ 70.8, 41.2, 2372 },
								},
							}),
						},
					}),
					------ Stay awhile and listen ------
					--hqt(??, {	-- Stay awhile and listen: Sunwalker Dezco
					--	name = "Stay awhile and listen: Sunwalker Dezco",
					--	description = "Dialogue becomes available after accepting 'Gathering Plowshares' (89338).",
					--	sourceQuest = 86846,	-- Resupplying our Suppliers
					--	qg = 247299,	-- Sunwalker Dezco
					--	coord = { 68.9, 37.7, 2372 },	-- Arathi Highlands
					--}),
					--
				}),
				header(HEADERS.AchCriteria, 41805.02, {	-- Regrets of the Past
					q(86822, {	-- One Final Relic
						sourceQuest = 89338,	-- Gathering Plowshares
						qg = 240747,	-- Alonsus Faol
						coord = { 68.6, 32.0, 2372 },	-- Arathi Highlands
						groups = {
							objective(1, {	-- 0/1 Let Alonsus know you are ready
								provider = { "n", 240747 },	-- Alonsus Faol <Bishop of Secrets>
							}),
							objective(2, {	-- 0/1 Speak with Alonsus Faol
								provider = { "n", 246863 },	-- Alonsus Faol <Bishop of Secrets>
							}),
						},
					}),
					q(86823, {	-- The Dark Horde
						sourceQuest = 86822,	-- One Final Relic
						qg = 237224,	-- Eitrigg
						coord = { 33.5, 48.6, BURNING_STEPPES },
						groups = {
							objective(1, {	-- 0/12 Blackrock forces slain
								providers = {
									{ "n", 7025 },	-- Blackrock Soldier
									{ "n", 48118 },	-- Smolderthorn Shaman
									{ "n", 48121 },	-- Firegut Flamespeaker
									{ "n", 248159 },	-- Firegut Apprentice
									{ "n", 7026 },	-- Blackrock Sorcerer
									{ "n", 48119 },	-- Smolderthorn Assassin
									{ "n", 48201 },	-- Blackrock Sergeant
									{ "n", 7027 },	-- Blackrock Slayer
									{ "n", 48120 },	-- Firegut Reaver
									{ "n", 248158 },	-- Smolderthorn Cadet
								},
							}),
						},
					}),
					q(86824, {	-- None Left Standing
						sourceQuest = 86822,	-- One Final Relic
						qg = 237224,	-- Eitrigg
						coord = { 33.5, 48.6, BURNING_STEPPES },
						groups = {
							objective(1, {	-- 0/2 Dark Horde Banners burned
								provider = { "i", 239130 },	-- Torch
							}),
						},
					}),
					q(86825, {	-- Faithful Servant, Faithless Cause
						sourceQuest = 86822,	-- One Final Relic
						qg = 237224,	-- Eitrigg
						coord = { 33.5, 48.6, BURNING_STEPPES },
						groups = {
							objective(1, {	-- 0/1 Mar'kag slain
								provider = { "n", 245718 },	-- Mar'kag
							}),
							objective(2, {	-- 0/1 Mar'kag's Buckle
								provider = { "i", 246704 },	-- Mar'kag's Buckle
								cr = 245718,	-- Mar'kag
							}),
							i(251832),	-- Mar'kag's Anklet
							i(251831),	-- Mar'kag's Bracers
							i(251829),	-- Mar'kag's Handless Gloves
							i(251830),	-- Mar'kag's Oversized Ring
						},
					}),
					q(91391, {	-- Still Scouting
						sourceQuests = {
							86825,	-- Faithful Servant, Faithless Cause
							86824,	-- None Left Standing
							86823,	-- The Dark Horde
						},
						qg = 237224,	-- Eitrigg
						coord = { 33.5, 48.6, BURNING_STEPPES },
					}),
					q(86827, {	-- Due Recognition
						sourceQuest = 91391,	-- Still Scouting
						qg = 237268,	-- Kurdran Wildhammer
						coord = { 21.1, 39.8, BURNING_STEPPES },
						groups = {
							objective(2, {	-- 0/8 Stone Guard's Badge
								provider = { "i", 247218 },	-- Stone Guard's Badge
								crs = {
									237322,	-- Dark Horde Warrior
									237548,	-- Hulking Crusher
								},
							}),
						},
					}),
					q(86826, {	-- Nagosh the Scarred
						sourceQuest = 91391,	-- Still Scouting
						qg = 237268,	-- Kurdran Wildhammer
						coord = { 21.1, 39.8, BURNING_STEPPES },
						groups = {
							objective(1, {	-- 0/1 Nagosh the Scarred slain
								provider = { "n", 245719 },	-- Nagosh the Scarred
							}),
							objective(2, {	-- 0/1 Nagosh's Relic Fragment
								provider = { "i", 246699 },	-- Nagosh's Relic Fragment
								cr = 245719,	-- Nagosh the Scarred
							}),
							i(251826),	-- Medallion of the Dark Horde
							i(251828),	-- Scarred Blackrock Choker
						},
					}),
					q(91842, {	-- Disarm the Dark Horde
						sourceQuest = 91391,	-- Still Scouting
						qg = 237268,	-- Kurdran Wildhammer
						coord = { 21.1, 39.8, BURNING_STEPPES },
						groups = {
							objective(1, {	-- 0/8 Weapon Rack destroyed
								provider = { "o", 570668 },	-- Dark Horde Weapon Rack
							}),
						},
					}),
					q(86828, {	-- Not Just a Troll's Bane
						sourceQuests = {
							91842,	-- Disarm the Dark Horde
							86827,	-- Due Recognition
							86826,	-- Nagosh the Scarred
						},
						qg = 237268,	-- Kurdran Wildhammer
						coord = { 21.1, 39.8, BURNING_STEPPES },
						groups = {
							objective(1, {	-- 0/1 Kurdran Departure
								provider = { "n", 237268 },	-- Kurdran Wildhammer <Sons of Lothar>
							}),
						},
					}),
					q(86831, {	-- Warriors Without a Warlord
						sourceQuest = 86828,	-- Not Just a Troll's Bane
						qg = 242120,	-- Danath Trollbane
						coord = { 31.6, 37.6, BURNING_STEPPES },
						groups = {
							objective(2, {	-- 0/1 Grazla's Relic Fragment
								provider = { "i", 235625 },	-- Grazla's Relic Fragment
								cr = 242343,	-- Warlord Grazla
							}),
							objective(3, {	-- 0/1 Arator is Parked
								provider = { "n", 237507 },	-- Arator
							}),
							i(251822),	-- Dark Horde Circle
							i(251824),	-- Dark Horde Cowl
							i(251823),	-- Dark Horde Helm
							i(251825),	-- Dark Horde Helmet
						},
					}),
					q(86830, {	-- A True Horde of Dark Horde
						sourceQuest = 86828,	-- Not Just a Troll's Bane
						qg = 242120,	-- Danath Trollbane
						coord = { 31.6, 37.6, BURNING_STEPPES },
						groups = {
							objective(2, {	-- 0/3 Dark Horde Sergeants defeated
								provider = { "n", 48201 },	-- Blackrock Sergeant
							}),
							objective(3, {	-- 0/1 Arator is Parked
								provider = { "n", 237507 },	-- Arator
							}),
						},
					}),
					q(86829, {	-- A Landmark Moment
						sourceQuests = {
							86830,	-- A True Horde of Dark Horde
							86831,	-- Warriors Without a Warlord
						},
						qg = 242120,	-- Danath Trollbane
						coord = { 31.6, 37.6, BURNING_STEPPES },
					}),
					q(91726, {	-- Unstoppable Force
						sourceQuest = 86829,	-- A Landmark Moment
						qg = 248250,	-- Kurdran Wildhammer
						coord = { 36.8, 51.0, BURNING_STEPPES },
					}),
					q(86832, {	-- A Worthy Forge
						sourceQuest = 91726,	-- Unstoppable Force
						qg = 237508,	-- Arator
						coord = { 36.7, 51.1, BURNING_STEPPES },
					}),
					q(86833, {	-- A Bulwark Remade
						sourceQuest = 86832,	-- To Silvermoon
						qg = 237511,	-- Alonsus Faol
						coord = { 45.8, 65.5, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							objective(2, {	-- 0/1 Speak with Arator
								provider = { "n", 237510 },	-- Arator
								coord = { 40.6, 66.0, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
						},
					}),
					q(86903, {	-- The Arcantina
						sourceQuest = 86833,	-- A Bulwark Remade
						qg = 253125,	-- Kurdran Wildhammer
						coord = { 40.6, 66.1, MAP.MIDNIGHT.SILVERMOON_CITY },
						maps = { ARCANTINA },
						qi = 248131,	-- Key to the Arcantina (PQI!)
						groups = {
							objective(3, {	-- 0/1 A Round of Drinks
								provider = { "i", 254838 },	-- A Round of Drinks
							}),
							objective(5, {	-- 0/4 Drinks served
								provider = { "o", 584421 },	-- Drink
							}),
							i(253629),	-- Personal Key to the Arcantina (TOY!)
						},
					}),
					q(91787, {	-- The Journey Ends
						sourceQuest = 86903,	-- The Arcantina
						qg = 237502,	-- Arator
						coord = { 52.2, 60.6, ARCANTINA },
					}),
				}),
			}),
			header(HEADERS.Achievement, 60891, {	-- The Crimson Rogue
				header(HEADERS.AchCriteria, 60891.01, {	-- The Regent's Request
					q(91822, {	-- The Regent's Request
						sourceQuest = 86636,	-- Void Walk With Me
						qg = 242381,	-- Valeera Sanguinar
						coord = { 52.5, 78.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(91823, {	-- Lines Cut, Tongues Silenced
						sourceQuest = 91822,	-- The Regent's Request
						qg = 248750,	-- Valeera Sanguinar
						coord = { 61.9, 68.3, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							objective(1, {	-- 0/4 Communications Orb destroyed
								provider = { "o", 565928 },	-- Communications Orb
								coord = { 62.7, 69.7, MAP.MIDNIGHT.EVERSONG_WOODS },
							}),
						},
					}),
					q(91824, {	-- The Thieves' Trail
						sourceQuest = 91822,	-- The Regent's Request
						qg = 248750,	-- Valeera Sanguinar
						coord = { 61.9, 68.3, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							objective(1, {	-- 0/10 Quel'dorei Artifact
								provider = { "i", 248614 },	-- Quel'dorei Artifact
								crs = {
									248797,	-- Twilight Bonebreaker
									248798,	-- Twilight Voidcaster
									248800,	-- Twilight Crystal Seer
									248801,	-- Twilight Agent
								},
							}),
						},
					}),
					q(91825, {	-- Dead Men Keep No Secrets
						sourceQuest = 91822,	-- The Regent's Request
						qg = 248750,	-- Valeera Sanguinar
						coord = { 61.9, 68.3, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							objective(1, {	-- 0/1 Infiltrator's Cache
								provider = { "i", 248615 },	-- Infiltrator's Cache
								coord = { 63.0, 70.6, MAP.MIDNIGHT.EVERSONG_WOODS },
								cr = 248792,	-- Gareth the Listener <Twilight Spy>
							}),
						},
					}),
					q(91826, {	-- Tripwire Tango
						sourceQuests = {
							91825,	-- Dead Men Keep No Secrets
							91823,	-- Lines Cut, Tongues Silenced
							91824,	-- The Thieves' Trail
						},
						qgs = {
							248750,	-- Valeera Sanguinar
							248874,	-- Valeera Sanguinar
						},
						coord = { 61.9, 68.3, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							objective(2, {	-- 0/1 Stolen Documents
								providers = {
									{ "i", 248720 },	-- Stolen Documents
									{ "o", 566101 },	-- Unlocked Strongbox
								},
								coord = { 61.9, 68.4, MAP.MIDNIGHT.EVERSONG_WOODS },
							}),
						},
					}),
					q(91827, {	-- No Loose Ends
						sourceQuest = 91826,	-- Tripwire Tango
						qg = 248874,	-- Valeera Sanguinar
						coord = { 61.9, 68.3, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				}),
				header(HEADERS.AchCriteria, 60891.02, {	-- A Favor for the Lion
					q(91828, {	-- A Favor for the Lion
						sourceQuests = {
							91827,	-- No Loose Ends
							86522,	-- Daylight is Breaking
						},
						qg = 242381,	-- Valeera Sanguinar
						coord = { 52.5, 78.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							objective(1, {	-- 0/1 Letter read
								provider = { "o", 565733 },	-- Unsealed Letter
								coord = { 52.7, 78.5, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
						},
					}),
					q(91829, {	-- One by One
						sourceQuest = 91828,	-- A Favor for the Lion
						qgs = {
							248982,	-- Valeera Sanguinar
							250295,	-- Valeera Sanguinar (mobileNPC)
						},
						coord = { 40.4, 71.7, MAP.MIDNIGHT.ZULAMAN },
						groups = {
							objective(2, {	-- 0/1 Mordrag the Tainted slain
								provider = { "n", 249048 },	-- Mordrag the Tainted <Voice of Twilight>
								coord = { 38.2, 73.6, MAP.MIDNIGHT.ZULAMAN },
							}),
						},
					}),
					q(91830, {	-- Intercepted
						sourceQuest = 91828,	-- A Favor for the Lion
						qgs = {
							248982,	-- Valeera Sanguinar
							250295,	-- Valeera Sanguinar (mobileNPC)
						},
						coord = { 40.4, 71.7, MAP.MIDNIGHT.ZULAMAN },
						groups = {
							objective(1, {	-- 0/6 Cult Orders
								providers = {
									{ "i", 248928 },	-- Cult Orders
									{ "o", 567202 },	-- Cult Orders
								},
								coords = {
									{ 35.6, 71.9, MAP.MIDNIGHT.ZULAMAN },
									{ 35.7, 73.5, MAP.MIDNIGHT.ZULAMAN },
									{ 37.2, 73.8, MAP.MIDNIGHT.ZULAMAN },
									{ 37.3, 72.4, MAP.MIDNIGHT.ZULAMAN },
									{ 37.4, 71.1, MAP.MIDNIGHT.ZULAMAN },
									{ 38.1, 72.9, MAP.MIDNIGHT.ZULAMAN },
									{ 38.2, 70.8, MAP.MIDNIGHT.ZULAMAN },
									{ 38.8, 70.1, MAP.MIDNIGHT.ZULAMAN },
									{ 38.8, 72.8, MAP.MIDNIGHT.ZULAMAN },
									{ 39.0, 72.2, MAP.MIDNIGHT.ZULAMAN },
									{ 39.8, 71.4, MAP.MIDNIGHT.ZULAMAN },
								},
							}),
						},
					}),
					q(91831, {	-- Keys Are Optional
						sourceQuest = 91828,	-- A Favor for the Lion
						qgs = {
							248982,	-- Valeera Sanguinar
							250295,	-- Valeera Sanguinar (mobileNPC)
						},
						coord = { 40.4, 71.7, MAP.MIDNIGHT.ZULAMAN },
						groups = {
							objective(2, {	-- 0/1 1
								provider = { "o", 567168 },	-- Shackling Post
								coord = { 37.6, 71.1, MAP.MIDNIGHT.ZULAMAN },
							}),
							objective(3, {	-- 0/1 2
								provider = { "o", 572157 },	-- Shackling Post
								coord = { 36.3, 71.3, MAP.MIDNIGHT.ZULAMAN },
							}),
							objective(4, {	-- 0/1 3
								provider = { "o", 572158 },	-- Shackling Post
								coord = { 39.9, 71.8, MAP.MIDNIGHT.ZULAMAN },
							}),
							objective(5, {	-- 0/1 4
								provider = { "o", 572159 },	-- Shackling Post
								coord = { 36.6, 73.4, MAP.MIDNIGHT.ZULAMAN },
							}),
						},
					}),
					q(91918, {	-- Delves: Measure Once, Cut Twice
						sourceQuests = {
							91830,	-- Intercepted
							91831,	-- Keys Are Optional
							91829,	-- One by One
						},
						qg = 250295,	-- Valeera Sanguinar (mobileNPC)
						coord = { 40.4, 71.7, MAP.MIDNIGHT.ZULAMAN },	-- Vignette location on the map
					}),
				}),
			}),
			header(HEADERS.Achievement, 42117, {	-- The War of Light and Shadow
				header(HEADERS.AchCriteria, 42117.01, {	-- Foothold
					q(90777, {	-- Feeding the Flame
						sourceQuest = 86522,	-- Daylight is Breaking
						qg = 235787,	-- Lor'themar Theron
						coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(88696, {	-- The Devouring Citadel
						sourceQuest = 90777,	-- Feeding the Flame
						qg = 247414,	-- Lady Liadrin
						coord = { 53.1, 58.7, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					q(88697, {	-- Clarity of Purpose
						sourceQuest = 88696,	-- The Devouring Citadel
						qg = 239810,	-- High Exarch Turalyon
						coord = { 45.4, 63.1, MAP.MIDNIGHT.VOIDSTORM },
					}),
					q(88698, {	-- Master of Mayhem
						sourceQuest = 88697,	-- Clarity of Purpose
						qg = 239828,	-- Magister Umbric
						coord = { 45.4, 63.1, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							objective(1, {	-- 0/100% Overcroft forces weakened
								providers = {
									{ "n", 239422 },	-- Overcroft Militant
									{ "n", 239441 },	-- Overcroft Technician
									{ "n", 244836 },	-- Overcroft Inquisitor
									{ "n", 239438 },	-- Overcroft Skypiercer
									{ "n", 239439 },	-- Overcroft Automaton
									{ "n", 239440 },	-- Overcroft Ascendant
								},
							}),
							i(257165),	-- Voidbreaker's Casque
							i(257164),	-- Voidbreaker's Diadem
							i(257167),	-- Voidbreaker's Greathelm
							i(257166),	-- Voidbreaker's Shroud
						},
					}),
					q(88699, {	-- Powerless
						sourceQuest = 88697,	-- Clarity of Purpose
						qg = 239828,	-- Magister Umbric
						coord = { 45.4, 63.1, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							i(257178),	-- Voidbreaker's Flames
							i(257179),	-- Voidbreaker's Mantle
							i(257182),	-- Voidbreaker's Shoulderplates
							i(257181),	-- Voidbreaker's Spaulders
						},
					}),
					q(88700, {	-- Two Tons of Metal and Holy Fire
						sourceQuests = {
							88698,	-- Master of Mayhem
							88699,	-- Powerless
						},
						qg = 239810,	-- High Exarch Turalyon
						coord = { 45.4, 63.1, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							i(262610),	-- Swirling Ritual Pedestal (DECOR!)
							i(257190),	-- Voidbreaker's Armguards
							i(257187),	-- Voidbreaker's Bracers
							i(257189),	-- Voidbreaker's Clasps
							i(257188),	-- Voidbreaker's Wristwraps
						},
					}),
					q(91417, {	-- Seek out Arator
						sourceQuest = 88700,	-- Two Tons of Metal and Holy Fire
						qg = 239810,	-- High Exarch Turalyon
						coord = { 45.4, 63.1, MAP.MIDNIGHT.VOIDSTORM },
					}),
					q(88701, {	-- The Memory Remains
						sourceQuest = 91417,	-- Seek out Arator
						qgs = {
							239827,	-- Arator
							244093,	-- Sunwell Defender / Arator (mobileNPC)
						},
						coord = { 46.0, 64.9, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							objective(1, {	-- 0/8 Fallen Vanguard's Memento
								providers = {
									{ "i", 237827 },	-- Fallen Vanguard's Memento
									{ "o", 531891 },	-- Vanguard Scout
								},
							}),
							i(257208),	-- Voidbreaker's Clasp
							i(257207),	-- Voidbreaker's Cord
							i(257206),	-- Voidbreaker's Sash
							i(257205),	-- Voidbreaker's Waistguard
						},
					}),
					q(88702, {	-- Aegis of the Redeemer
						sourceQuest = 91417,	-- Seek out Arator
						qgs = {
							239827,	-- Arator
							244093,	-- Sunwell Defender / Arator (mobileNPC)
						},
						coord = { 46.0, 64.9, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							i(257213),	-- Voidbreaker's Faulds
							i(257209),	-- Voidbreaker's Leggings
							i(257212),	-- Voidbreaker's Legguards
							i(257210),	-- Voidbreaker's Pants
						},
					}),
					q(91426, {	-- The People's Champion
						sourceQuests = {
							88701,	-- The Memory Remains
							88702,	-- Aegis of the Redeemer
						},
						qg = 244093,	-- Sunwell Defender / Arator (mobileNPC)
						coord = { 46.3, 63.2, MAP.MIDNIGHT.VOIDSTORM },	-- Vignette location on the map
					}),
					q(88703, {	-- The Night Before
						sourceQuest = 91426,	-- The People's Champion
						qg = 254884,	-- Arator
						coord = { 46.3, 63.2, MAP.MIDNIGHT.VOIDSTORM },
					}),
					q(88704, {	-- The Patient Hunter
						sourceQuest = 88703,	-- The Night Before
						qg = 239826,	-- Alleria Windrunner
						coord = { 51.7, 65.0, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							i(257218),	-- Voidbreaker's Sabatons
							i(257214),	-- Voidbreaker's Soles
							i(257216),	-- Voidbreaker's Striders
							i(257217),	-- Voidbreaker's Waders
						},
					}),
					q(88705, {	-- Killing Blow
						sourceQuest = 88704,	-- The Patient Hunter
						qg = 243886,	-- Nadia Brighton
						coord = { 56.3, 65.1, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							i(257203),	-- Voidbreaker's Gauntlets
							i(257201),	-- Voidbreaker's Glovettes
							i(257202),	-- Voidbreaker's Grasps
							i(257204),	-- Voidbreaker's Handguards
						},
					}),
					q(88706, {	-- Nothing Stands Forever
						sourceQuest = 88705,	-- Killing Blow
						qg = 239826,	-- Alleria Windrunner
						coord = { 55.9, 64.8, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							i(264660),	-- Ren'dorei Spired Tent (DECOR!)
							i(257186),	-- Voidbreaker's Breastplate
							i(257185),	-- Voidbreaker's Cuirass
							i(257184),	-- Voidbreaker's Jacket
							i(257183),	-- Voidbreaker's Robe
						},
					}),
					------ Stay awhile and listen ------
					--hqt(XXXXX, {	-- Stay awhile and listen: High Exarch Turalyon
					--	name = "Stay awhile and listen: High Exarch Turalyon",
					--	description = "Dialogue becomes available before turning in 'Nothing Stands Forever' (88706).",
					--	sourceQuest = 88705,	-- Killing Blow
					--	qg = 239810,	-- High Exarch Turalyon
					--	coord = { 45.2, 62.9, MAP.MIDNIGHT.VOIDSTORM },
					--}),
					--
				}),
				header(HEADERS.AchCriteria, 42117.02, {	-- The Voidspire
					q(90690, {	-- Charge of the Vanguard
						sourceQuest = 88706,	-- Nothing Stands Forever
						qg = 235787,	-- Lor'themar Theron
						coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						isBreadcrumb = true,
					}),
					q(88709, {	-- The Voidspire
						sourceQuest = 90690,	-- Charge of the Vanguard
						qg = 239810,	-- High Exarch Turalyon
						coord = { 45.4, 63.0, MAP.MIDNIGHT.VOIDSTORM },
						groups = {
							i(257172),	-- Voidbreaker's Cape
							i(257173),	-- Voidbreaker's Drape
							i(257174),	-- Voidbreaker's Mantle
							i(257175),	-- Voidbreaker's Wrap
						},
					}),
					q(90724, {	-- The Broken Sky
						sourceQuest = 88709,	-- The Voidspire
						qgs = {
							244297,	-- Arator
							253603,	-- Arator
						},
						coords = {
							{ 44.5, 66.1, MAP.MIDNIGHT.VOIDSTORM },
							{ 45.7, 49.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						},
						maps = {
							2529,	-- Voidspire
							2530,	-- Crown of the Cosmos
						},
					}),
					q(92520, {	-- Wake of the Darkwell
						sourceQuest = 90724,	-- The Broken Sky
						qg = 235787,	-- Lor'themar Theron
						coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							objective(1, {	-- 0/1 Anduin Wrynn recovered
								provider = { "n", 251868 },	-- Anduin Wrynn
								coord = { 49.6, 81.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							}),
							objective(2, {	-- 0/1 Prophet Velen recovered
								provider = { "n", 251869 },	-- Prophet Velen
								coord = { 45.6, 68.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							}),
							objective(3, {	-- 0/1 Faerin Lothar recovered
								provider = { "n", 251870 },	-- Faerin Lothar <Lamplighter>
								coord = { 45.2, 38.8, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							}),
							objective(4, {	-- 0/4 Other survivors recovered
								providers = {
									{ "n", 251933 },	-- High Prelate Rata
									{ "n", 251931 },	-- Taelia Fordragon
									{ "n", 251932 },	-- Moira Thaurissan
									{ "n", 251934 },	-- Calia Menethil <The Pallid Lady>
									{ "n", 251939 },	-- Tahu Sagewind
								},
							}),
							objective(5, {	-- 0/1 Calia Menethil slain
								provider = { "n", 251934 },	-- Calia Menethil <The Pallid Lady>
								coord = { 47.8, 61.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							}),
						},
					}),
				}),
				header(HEADERS.AchCriteria, 42117.03, {	-- Gathering of the Elves
					q(88920, {	-- The Kaldorei
						sourceQuest = 92520,	-- Wake of the Darkwell
						qg = 240267,	-- Arator
						coords = {
							{ 45.9, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 45.3, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						},
						groups = {
							objective(2, {	-- 0/1 Take the portal to Bel'ameth
								provider = { "o", 573355 },	-- Portal to Bel'ameth
								coord = { 47.1, 70.0, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
						},
					}),
					q(88923, {	-- Children of the Stars
						sourceQuest = 88920,	-- The Kaldorei
						qg = 240334,	-- Shandris Feathermoon
						coord = { 48.3, 70.7, AMIRDRASSIL },
						groups = {
							objective(1, {	-- 0/1 Hear Lor'themar's plea
								provider = { "n", 240335 },	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
							}),
							objective(2, {	-- 0/1 Hear Umbric's plea
								provider = { "n", 253613 },	-- Magister Umbric
							}),
							objective(3, {	-- 0/1 Hear Thalyssra's plea
								provider = { "n", 250853 },	-- First Arcanist Thalyssra
							}),
						},
					}),
					q(88925, {	-- Awaken the Ancient of War
						sourceQuest = 88923,	-- Children of the Stars
						qg = 240334,	-- Shandris Feathermoon
						coord = { 48.3, 70.7, AMIRDRASSIL },
						-- Rewards various trinkets. From Midnignt Zone Rewards to Quest Rewards
						groups = {
							objective(1, {	-- 0/1 Speak with Venlinal to learn how to awaken the Ancient of War
								provider = { "n", 255711 },	-- Venlinal <Keeper of the Grove>
							}),
							objective(2, {	-- 0/3 Root of War severed
								provider = { "o", 614650 },	-- Root of War
							}),
							objective(3, {	-- 0/1 Ancient of War freed
								provider = { "o", 614672 },	-- Root of War
							}),
						},
					}),
					q(88927, {	-- Awaken the Ancient Protector
						sourceQuest = 88923,	-- Children of the Stars
						qg = 240334,	-- Shandris Feathermoon
						coord = { 48.3, 70.7, AMIRDRASSIL },
						groups = {
							objective(1, {	-- 0/1 Speak with Uylian to learn how to awaken the Ancient Protector
								provider = { "n", 255792 },	-- Uylian <Keeper of the Grove>
							}),
							objective(2, {	-- 0/4 Fetch Large Boulders
								provider = { "o", 586648 },	-- Large Mossrock
							}),
							i(257252),	-- Voidbreaker's Bardiche
							i(257238),	-- Voidbreaker's Dagger
							i(257289),	-- Voidbreaker's Glaive
							i(257237),	-- Voidbreaker's Longbow
							i(257271),	-- Voidbreaker's Longsword
							i(257250),	-- Voidbreaker's Mace
							i(257251),	-- Voidbreaker's Poleaxe
							i(257269),	-- Voidbreaker's Ritual Sword
							i(257256),	-- Voidbreaker's Staff
							i(257234),	-- Voidbreaker's Waraxe
							i(257249),	-- Voidbreaker's War Mace
						},
					}),
					q(88937, {	-- Awaken the Ancient of Lore
						sourceQuest = 88923,	-- Children of the Stars
						qg = 240334,	-- Shandris Feathermoon
						coord = { 48.3, 70.7, AMIRDRASSIL },
						groups = {
							objective(1, {	-- 0/1 Speak with Malastral to learn how to awaken the Ancient of Lore
								provider = { "n", 255687 },	-- Malastral <Keeper of the Grove>
							}),
							objective(2, {	-- 0/25 Wisps collected
								provider = { "n", 255615 },	-- Angry Wisp
							}),
							i(257687),	-- Voidbreaker's Basher
							i(257270),	-- Voidbreaker's Blade
							i(257284),	-- Voidbreaker's Greatsword
							i(257248),	-- Voidbreaker's Hammer
							i(257686),	-- Voidbreaker's Kukri
							i(257242),	-- Voidbreaker's Sight
							i(257254),	-- Voidbreaker's Spike
							i(257537),	-- Voidbreaker's Wall
							i(257688),	-- Voidbreaker's Warbow
						},
					}),
					q(88922, {	-- The Quel'dorei
						sourceQuests = {
							88925,	-- Awaken the Ancient of War
							88927,	-- Awaken the Ancient Protector
							88937,	-- Awaken the Ancient of Lore
						},
						qg = 251335,	-- Arator
						coord = { 48.3, 70.5, AMIRDRASSIL },
					}),
					------ Stay awhile and listen ------
					--hqt(XXXXX, {	-- Stay awhile and listen: Shandris Feathermoon
					--	name = "Stay awhile and listen: Shandris Feathermoon",
					--	description = "Dialogue becomes available after accepting 'The Quel'dorei' (88922).",
					--	sourceQuests = {
					--		88925,	-- Awaken the Ancient of War
					--		88927,	-- Awaken the Ancient Protector
					--		88937,	-- Awaken the Ancient of Lore
					--	},
					--	qg = 240334,	-- Shandris Feathermoon
					--	coord = { 48.3, 70.7, AMIRDRASSIL },
					--}),
					--
					q(88939, {	-- Rest for the Restless
						sourceQuest = 88922,	-- The Quel'dorei
						qg = 240295,	-- Vereesa Windrunner
						coord = { 31.2, 91.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							objective(1, {	-- 0/10 Remains of the Fallen
								provider = { "i", 258041 },	-- Remains of the Fallen
								coord = { 31.0, 92.6, MAP.MIDNIGHT.EVERSONG_WOODS },
								cr = 240300,	-- Purged of Dalaran <The Sunreavers>
							}),
						},
					}),
					q(88938, {	-- Symbols of the Past
						sourceQuest = 88922,	-- The Quel'dorei
						qg = 240295,	-- Vereesa Windrunner
						coord = { 31.2, 91.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							objective(2, {	-- 0/1 Crown of the High King
								providers = {
									{ "i", 251904 },	-- Crown of the High King
									{ "o", 573743 },	-- Crown of the High King
								},
								coord = { 30.2, 90.8, MAP.MIDNIGHT.EVERSONG_WOODS },
							}),
							objective(3, {	-- 0/1 Anasterian's Book of Law
								provider = { "i", 251899 },	-- Anasterian's Book of Law
								cr = 255848,	-- Anasterian's Book of Law
							}),
							o(573743, {	-- Crown of the High King
								coord = { 30.2, 90.8, MAP.MIDNIGHT.EVERSONG_WOODS },
								groups = {
									i(251904, {	-- Crown of the High King (QI!)
										sourceID = 298430,
										collectible = false,
									}),
								},
							}),
							--
							i(264286),	-- Voidbreaker's Choker
							i(257171),	-- Voidbreaker's Pendant
						},
					}),
					------ Stay awhile and listen ------
					--hqt(XXXXX, {	-- Stay awhile and listen: Arator
					--	name = "Stay awhile and listen: Arator",
					--	description = "Dialogue becomes available after accepting 'Symbols of the Past' (88938).",
					--	sourceQuest = 88922,	-- The Quel'dorei
					--	qg = 240296,	-- Arator
					--	coord = { 31.2, 91.4, MAP.MIDNIGHT.EVERSONG_WOODS },
					--}),
					--
					q(88941, {	-- For Quel'Thalas
						sourceQuests = {
							88939,	-- Rest for the Restless
							88938,	-- Symbols of the Past
						},
						qg = 240295,	-- Vereesa Windrunner
						coord = { 31.2, 91.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							i(251914),	-- Sumptuous Berry Pie (DECOR!)
							i(257220),	-- Voidbreaker's Band
							i(257169),	-- Voidbreaker's Signet
						},
					}),
					q(88928, {	-- The Shal'dorei
						sourceQuest = 88941,	-- For Quel'Thalas
						qg = 240255,	-- First Arcanist Thalyssra
						coord = { 45.7, 70.0, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							objective(1, {	-- 0/1 Oculeth's Suramar Portal used
								provider = { "o", 524860 },	-- Portal to Suramar
								coord = { 47.3, 69.9, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
						},
					}),
					q(88930, {	-- Drained Mana
						sourceQuest = 88928,	-- The Shal'dorei
						qg = 250958,	-- Seneschal Ulen
						coord = { 70.5, 74.2, SURAMAR },
						groups = {
							objective(1, {	-- 0/1 Protector investigated
								provider = { "n", 251509 },	-- Drained Protector
							}),
							objective(2, {	-- 0/1 Ley Line Coil investigated
								provider = { "o", 573838 },	-- Ley Line Coil
							}),
							i(264287),	-- Voidbreaker's Circle
							i(264288),	-- Voidbreaker's Ring
						},
					}),
					q(88929, {	-- An Illusion!
						sourceQuest = 88928,	-- The Shal'dorei
						qg = 240302,	-- First Arcanist Thalyssra
						coord = { 70.6, 74.3, SURAMAR },
						qi = 248920,	-- Nightwatch Mask (QI!)
						groups = {
							objective(1, {	-- 0/5 Imposters slain
								providers = {
									{ "n", 244079 },	-- Twilight Voidcaller
									{ "n", 244080 },	-- Nighthold Citizen
								},
							}),
						},
					}),
					q(88919, {	-- Into the Darkway
						sourceQuests = {
							88930,	-- Drained Mana
							88929,	-- An Illusion!
						},
						qg = 256046,	-- First Arcanist Thalyssra
						coord = { 70.6, 74.3, SURAMAR },
						groups = {
							objective(1, {	-- 0/100% Enter the Darkway
								providers = {
									{ "n", 251015 },	-- Infiltrator Gulkat
									{ "n", 251600 },	-- Infiltrator Gulkat
								},
							}),
						},
					}),
					q(88942, {	-- The Elves are Going to War
						sourceQuest = 88919,	-- Into the Darkway
						qg = 254654,	-- First Arcanist Thalyssra
						coord = { 40.4, 32.9, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							-- Rewards various trinkets. From Midnignt Zone Rewards to Quest Rewards
							i(246458),	-- Grand Aethercharged Crystal (DECOR!)
						},
					}),
				}),
				header(HEADERS.AchCriteria, 42117.04, {	-- The Battle of the Bridge
					q(88769, {	-- The Battle of the Bridge
						sourceQuest = 88942,	-- The Elves are Going to War
						qg = 240267,	-- Arator
						coord = { 45.9, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						maps = { 2443 },	-- Silvermoon City, The Bazaar (The Battle of the Bridge scenario)
						groups = {
							i(258122),	-- Emerald Hatchling (PET!)
							i(260233),	-- Emerald Hawkstrider (MOUNT!)
						},
					}),
				}),
				header(HEADERS.AchCriteria, 42117.05, {	-- The Darkwell
					q(90748, {	-- Quel'Danas
						sourceQuest = 88769,	-- The Battle of the Bridge
						qg = 235787,	-- Lor'themar Theron
						coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						isBreadcrumb = true,
					}),
					q(88710, {	-- March on Quel'Danas
						sourceQuest = 90748,	-- Quel'Danas
						qgs = {
							245061,	-- Arator
							243824,	-- Arator
						},
						coord = { 52.6, 90.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						maps = 2533,	-- March on Quel'Danas
						groups = { i(257736) },	-- Lightcalled Hearthstone (TOY!)
					}),
				}),
				header(HEADERS.AchCriteria, 42117.06, {	-- Dawn of a New Well
					q(92689, {	-- A Path Forward
						sourceQuest = 88710,	-- March on Quel'Danas
						qg = 235787,	-- Lor'themar Theron
						coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(90876, {	-- Reluctant Hand
						description = BECOMES_AVAILABLE_AFTER_ACCEPTING_A_PATH_FORWARD_DESCRIPTION,
						sourceQuest = 92689,	-- A Path Forward
						qg = 244701,	-- Grand Magister Rommath
						coord = { 53.4, 60.1, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							objective(1, {	-- 0/1 Harmonial dusted
								provider = { "o", 555773 },	-- Umbric's Harmonial
								coord = { 54.2, 59.6, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
							objective(2, {	-- 0/1 Lab Bench cleaned off
								provider = { "o", 555781 },	-- Umbric's Old Lab Bench
								coord = { 53.9, 58.8, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
							objective(3, {	-- 0/1 Proclamation reviewed
								provider = { "o", 555786 },	-- Deed to the Umbral Atrium
								coord = { 54.3, 59.2, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
						},
					}),
					q(90871, {	-- The Silversun Compact
						description = BECOMES_AVAILABLE_AFTER_ACCEPTING_A_PATH_FORWARD_DESCRIPTION,
						sourceQuest = 92689,	-- A Path Forward
						qg = 244699,	-- Vereesa Windrunner
						coord = { 40.1, 89.5, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = {
							objective(1, {	-- 0/1 Flame of the Covenant lit
								provider = { "o", 555910 },	-- Flame of the Covenant
								coord = { 39.9, 87.5, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
							objective(2, {	-- 0/1 Flame of the Sunreavers lit
								provider = { "o", 555912 },	-- Flame of the Sunreavers
								coord = { 41.3, 86.3, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
							objective(3, {	-- 0/1 The Silversun Compact reviewed
								provider = { "o", 556449 },	-- The Silversun Compact
								coord = { 41.1, 88.7, MAP.MIDNIGHT.SILVERMOON_CITY },
							}),
							-- spell(1280609),	-- Silversun Compact Regalia, rewards following item appearances (not items themselves)
							i(267466),	-- Silversun Compact Cape (COSMETIC!)
							i(267467),	-- Silversun Compact Tabard (COSMETIC!)
							i(267468),	-- Silversun Compact Shoulderpads (COSMETIC!)
						},
					}),
					q(90861, {	-- Those Left Behind
						sourceQuests = {
							90876,	-- Reluctant Hand
							90871,	-- The Silversun Compact
						},
						qg = 235787,	-- Lor'themar Theron
						coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(90862, {	-- In Times of Need
						sourceQuest = 90861,	-- Those Left Behind
						qg = 244557,	-- Arator
						coord = { 52.7, 58.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					q(90867, {	-- From Darkness, Light
						sourceQuest = 90862,	-- In Times of Need
						qg = 244576,	-- Lady Liadrin
						coord = { 52.6, 46.1, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						groups = {
							objective(1, {	-- 0/1 Speak with Liadrin to begin the Ritual
								provider = { "n", 244576 },	-- Lady Liadrin <Blood Knight Matriarch>
								coord = { 52.6, 46.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							}),
							i(265631),	-- Farstriders' Glory Statue (DECOR!)
							i(265106),	-- Farstriders' Pride Statue (DECOR!)
							i(257143),	-- Peridot Dragonhawk (MOUNT!)
						},
					}),
					------ Stay awhile and listen ------
					hqt(92802, {	-- Stay awhile and listen: Arator
						name = "Stay awhile and listen: Arator",
						description = DIALOGUE_BECOMES_AVAILABLE_AFTER_THE_CUTSCENE_DURING_FROM_DESCRIPTION,
						sourceQuest = 90862,	-- In Times of Need
						qg = 246789,	-- Arator
						coord = { 52.6, 45.9, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					hqt(92810, {	-- Stay awhile and listen: Faerin Lothar
						name = "Stay awhile and listen: Faerin Lothar",
						description = DIALOGUE_BECOMES_AVAILABLE_AFTER_THE_CUTSCENE_DURING_FROM_DESCRIPTION,
						sourceQuest = 90862,	-- In Times of Need
						qg = 253144,	-- Faerin Lothar
						coord = { 53.2, 47.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					hqt(92757, {	-- Stay awhile and listen: Grand Magister Rommath
						name = "Stay awhile and listen: Grand Magister Rommath",
						description = DIALOGUE_BECOMES_AVAILABLE_AFTER_THE_CUTSCENE_DURING_FROM_DESCRIPTION,
						sourceQuest = 90862,	-- In Times of Need
						qg = 244578,	-- Grand Magister Rommath
						coord = { 51.2, 44.5, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					--
				}),
			}),
			header(HEADERS.Achievement, 63713, {	-- The Coreway Advance
				timeline = { ADDED_12_1_7 },
				groups = {
					q(95287, {	-- The Coreway Advance
						qg = 235787,	-- Lor'themar Theron
						coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						maps = { DORNOGAL },
					}),
					q(95302, {	-- To the Core of the Matter
						sourceQuest = 95287,	-- The Coreway Advance
						qgs = {
							260512,	-- Arator
							279616,	-- Arator
						},
						coord = { 30.0, 59.6, DORNOGAL },
						maps = { HALLOWFALL },
					}),
					q(95291, {	-- Repair and Resist
						sourceQuest = 95302,	-- To the Core of the Matter
						qg = 260511,	-- Dagran Thaurissan II
						coord = { 75.1, 46.1, HALLOWFALL },
						groups = {
							objective(1, {	-- 0/3 Damaged Power Suits patched
								provider = { "n", 263233 },	-- Damaged Power Suit
							}),
							objective(2, {	-- 0/8 Overwhelmed Earthen reassured
								provider = { "n", 262782 },	-- Overwhelmed Earthen
							}),
						},
					}),
					q(95292, {	-- Draw Its Ire
						sourceQuest = 95302,	-- To the Core of the Matter
						qg = 260511,	-- Dagran Thaurissan II
						coord = { 75.1, 46.1, HALLOWFALL },
						groups = {
							objective(1, {	-- 0/1 Skardyn Behemoth slain
								provider = { "n", 260526 },	-- Skardyn Behemoth
							}),
						},
					}),
					q(95289, {	-- No Stalling
						sourceQuest = 95302,	-- To the Core of the Matter
						qg = 260510,	-- Arator
						coord = { 75.1, 46.0, HALLOWFALL },
					}),
					q(95297, {	-- Path of the Keeper
						sourceQuests = {
							95291,	-- Repair and Resist
							95292,	-- Draw Its Ire
							95289,	-- No Stalling
						},
						qg = 260514,	-- Dagran Thaurissan II
						coord = { 76.3, 44.9, HALLOWFALL },
						maps = { ISLE_OF_DORN },
					}),
					q(95298, {	-- Access Granted
						sourceQuest = 95297,	-- Path of the Keeper
						qg = 266226,	-- High Speaker Brinthe
						coord = { 27.8, 68.5, ISLE_OF_DORN },
						groups = {
							objective(2, {	-- 0/1 Tyr's Security Disc
								providers = {
									{ "i", 275914 },	-- Tyr's Security Disc
									{ "o", 655555 },	-- Tyr's Security Disc
								},
								coord = { 27.9, 68.7, ISLE_OF_DORN },
							}),
						},
					}),
					q(95299, {	-- Family Road Trip
						sourceQuest = 95298,	-- Access Granted
						qg = 260658,	-- Dagran Thaurissan II
						coord = { 27.9, 68.7, ISLE_OF_DORN },
						maps = { 2603 },	-- Hall of the Keepers, Uldaman
					}),
					------ Stay awhile and listen ------
					--hqt(??, {	-- Stay awhile and listen: High Speaker Brinthe
					--	name = "Stay awhile and listen: High Speaker Brinthe",
					--	description = "Dialogue becomes available after accepting 'Family Road Trip' (95299).",
					--	sourceQuest = 95298,	-- Access Granted
					--	qg = 260657,	-- High Speaker Brinthe
					--	coord = { 27.9, 68.7, ISLE_OF_DORN },
					--}),
					--
					q(95301, {	-- No Competition
						sourceQuest = 95299,	-- Family Road Trip
						qg = 260664,	-- Brann Bronzebeard
						coord = { 19.4, 28.0, 2603 },	-- Hall of the Keepers, Uldaman
					}),
					q(95300, {	-- Clearance Chase
						sourceQuest = 95299,	-- Family Road Trip
						qg = 260665,	-- Dagran Thaurissan II
						coord = { 19.7, 28.5, 2603 },	-- Hall of the Keepers, Uldaman
						groups = {
							objective(1, {	-- 0/6 Security Disc Fragment
								provider = { "i", 269266 },	-- Security Disc Fragment
								crs = {
									260584,	-- Refti Hallwarden
									260585,	-- Refti Protocol-Keeper
								},
							}),
						},
					}),
					q(95305, {	-- Synthesis Scrap
						sourceQuests = {
							95301,	-- No Competition
							95300,	-- Clearance Chase
						},
						qg = 260667,	-- Dagran Thaurissan II
						coord = { 32.7, 73.8, 2603 },	-- Hall of the Keepers, Uldaman
						groups = { i(281399) },	-- Ancient Uldaman Tome (DECOR!)
					}),
					q(95303, {	-- Security Training
						sourceQuest = 95305,	-- Synthesis Scrap
						qg = 260667,	-- Dagran Thaurissan II
						coord = { 32.8, 73.7, 2603 },	-- Hall of the Keepers, Uldaman
						groups = {
							objective(1, {	-- 0/6 Constructs activated
								providers = {
									{ "n", 261092 },	-- Inactive Custodian
									{ "n", 265589 },	-- Inactive Protocol-Keeper
								},
							}),
						},
					}),
					q(95306, {	-- Final Thoughts
						sourceQuest = 95303,	-- Security Training
						qg = 260668,	-- Brann Bronzebeard
						coord = { 68.4, 62.5, 2603 },	-- Hall of the Keepers, Uldaman
						groups = {
							objective(2, {	-- 0/1 Tyr's Security Disc
								providers = {
									{ "i", 275924 },	-- Tyr's Security Disc
									{ "o", 639242 },	-- Tyr's Security Disc
								},
								coord = { 69.5, 62.2, 2603 },
							}),
							objective(3, {	-- 0/1 Archaedas's Security Disc
								providers = {
									{ "i", 275915 },	-- Archaedas's Security Disc
									{ "o", 631254 },	-- Archaedas
								},
								coord = { 77.3, 63.3, 2603 },
							}),
						},
					}),
					q(95307, {	-- Worldcore Revealed
						sourceQuest = 95306,	-- Final Thoughts
						qg = 226543,	-- Dagran Thaurissan II
						coord = { 50.9, 61.7, VAULT_OF_MEMORY },
						groups = {
							i(281401),	-- Broken Uldaman Statue (DECOR!)
							i(288355),	-- Runic Archive Orb (QS!)
						},
					}),
				},
			}),
			header(HEADERS.Achievement, 63519, {	-- The Promise of Tomorrow
				timeline = { ADDED_12_1_5 },
				groups = {
					header(HEADERS.AchCriteria, 63519.01, {	-- Sins of the Past
						q(95533, {	-- The Aqir Swarm
							qg = 235787,	-- Lor'themar Theron
							coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
							groups = {
								objective(3, {	-- 0/1 Investigate aqir corpse within Silvermoon
									provider = { "n", 261877 },	-- Aqir Scout
									coord = { 31.6, 88.2, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								i(280050),	-- Aqir Hunter's Trophy (DECOR!)
							},
						}),
						q(95187, {	-- All Along the Watchtowers
							sourceQuest = 95533,	-- The Aqir Swarm
							qg = 235787,	-- Lor'themar Theron
							coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
							maps = { 2605 },	-- Silvermoon City, Falconwing Square (Aqir Invasion scenario)
						}),
						q(95190, {	-- Double-Edged Swords
							sourceQuest = 95187,	-- All Along the Watchtowers
							qg = 260155,	-- Lady Liadrin
							coord = { 60.3, 81.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						q(95192, {	-- Rendering Aid
							sourceQuest = 95187,	-- All Along the Watchtowers
							qg = 260155,	-- Lady Liadrin
							coord = { 60.3, 81.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						q(95191, {	-- The Slumbering Swarm
							sourceQuest = 95187,	-- All Along the Watchtowers
							qg = 260160,	-- Lor'themar Theron
							coord = { 62.5, 81.5, MAP.MIDNIGHT.EVERSONG_WOODS },
							groups = {
								objective(1, {	-- 0/12 Aqir Scarab slain
									provider = { "n", 261715 },	-- Aqir Scarab
									coord = { 60.6, 82.6, MAP.MIDNIGHT.EVERSONG_WOODS },
								}),
								objective(2, {	-- 0/6 Aqir Drone slain
									provider = { "n", 261913 },	-- Aqir Drone
									coord = { 61.0, 82.0, MAP.MIDNIGHT.EVERSONG_WOODS },
								}),
								objective(3, {	-- 0/3 Aqir Hivetender slain
									provider = { "n", 261911 },	-- Aqir Hivetender
									coord = { 61.2, 83.4, MAP.MIDNIGHT.EVERSONG_WOODS },
								}),
							},
						}),
						q(95193, {	-- The Amani Impasse
							sourceQuests = {
								95190,	-- Double-Edged Swords
								95192,	-- Rendering Aid
								95191,	-- The Slumbering Swarm
							},
							qg = 260160,	-- Lor'themar Theron
							coord = { 60.3, 81.4, MAP.MIDNIGHT.EVERSONG_WOODS },
							groups = {
								i(280036),	-- Veilshroud Gauntlets
								i(280033),	-- Veilshroud Grips
								i(280035),	-- Veilshroud Vambraces
								i(277894),	-- Veilshroud Wraps
							},
						}),
						q(95197, {	-- The Long Way Around
							sourceQuest = 95193,	-- The Amani Impasse
							qg = 260155,	-- Lady Liadrin
							coord = { 60.3, 81.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						q(95199, {	-- Tenuous Alliances
							sourceQuest = 95197,	-- The Long Way Around
							qg = 261975,	-- Lady Liadrin
							coord = { 36.9, 17.9, MAP.MIDNIGHT.ZULAMAN },
						}),
						q(95200, {	-- An Offering for Halazzi
							sourceQuest = 95197,	-- The Long Way Around
							qg = 260164,	-- Zul'jarra
							coord = { 36.9, 17.9, MAP.MIDNIGHT.ZULAMAN },
							groups = {
								objective(1, {	-- 0/6 Fresh Beast Heart
									provider = { "i", 269991 },	-- Fresh Beast Heart
									crs = {
										261507,	-- Doridax
										262935,	-- Cove Thresher
										262936,	-- Cragspine Amazard
										262937,	-- Stonemaw Amazard
									},
								}),
								i(279067),	-- Symbol of Halazzi, Loa of the Hunt (DECOR!)
							},
						}),
						q(95203, {	-- The Ties That Bind
							sourceQuests = {
								95199,	-- Tenuous Alliances
								95200,	-- An Offering for Halazzi
							},
							qg = 260155,	-- Lady Liadrin
							coord = { 35.8, 17.6, MAP.MIDNIGHT.ZULAMAN },
							groups = { i(264718) },	-- Amani Fishing Canoe (DECOR!)
						}),
						q(95208, {	-- Back to Back
							sourceQuest = 95203,	-- The Ties That Bind
							qg = 260155,	-- Lady Liadrin
							coord = { 24.7, 58.3, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						q(95206, {	-- Breaking the Blade
							sourceQuest = 95203,	-- The Ties That Bind
							qg = 261088,	-- Halduron Brightwing
							coord = { 24.8, 58.2, MAP.MIDNIGHT.THE_COILED_ISLE },
							groups = {
								objective(1, {	-- 0/100% Twilight's Blade disrupted
									providers = {
										{ "n", 261132 },	-- Kith'ixi Blackguard
										{ "n", 261162 },	-- Kith'ixi Drone
										{ "n", 261171 },	-- Kith'ixi Harvester
										{ "n", 275820 },	-- Swarming Drone
										{ "n", 261135 },	-- Kith'ixi Doomsayer
										{ "n", 261169 },	-- Engorged Kith'ixi Scarab
										{ "n", 261134 },	-- Kith'ixi Iconoclast
										{ "n", 261170 },	-- Kith'ixi Shadowflayer
										{ "n", 263377 },	-- Kith'ixi Annihilator
										{ "n", 275828 },	-- Kith'ixi Swarmsinger
										{ "n", 261138 },	-- Kith'ixi Obliterator
										{ "n", 265496 },	-- Kith'ixi Iconoclast
									},
								}),
							},
						}),
						q(95209, {	-- The Unheard Voice
							sourceQuests = {
								95208,	-- Back to Back
								95206,	-- Breaking the Blade
							},
							qg = 261088,	-- Halduron Brightwing
							coord = { 28.9, 64.9, MAP.MIDNIGHT.THE_COILED_ISLE },
							groups = {
								objective(1, {	-- 0/1 Interlocked Twilight Runes
									provider = { "i", 270342 },	-- Interlocked Twilight Runes
									coord = { 30.6, 64.8, MAP.MIDNIGHT.THE_COILED_ISLE },
									cr = 261139,	-- Swarmservant Drez'kor
								}),
								i(277881),	-- Fetid Reliquary Greaves
								i(280038),	-- Fetid Reliquary Sabatons
								i(280040),	-- Fetid Reliquary Slippers
								i(280039),	-- Fetid Reliquary Treads
							},
						}),
						q(95210, {	-- In the Mouth of Madness
							sourceQuest = 95209,	-- The Unheard Voice
							qg = 260155,	-- Lady Liadrin
							coord = { 32.5, 64.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						}),
						q(96707, {	-- In the Belly of the Beast
							sourceQuest = 95210,	-- In the Mouth of Madness
							qg = 265961,	-- Lady Liadrin
							coord = { 55.8, 30.0, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
						}),
						q(95211, {	-- The Unbinding of Kith'ix
							sourceQuest = 96707,	-- In the Belly of the Beast
							qg = 275672,	-- Lady Liadrin
							coord = { 71.6, 7.7, MAP.MIDNIGHT.VAULTS_UNDERBELLY },
							groups = {
								objective(2, {	-- 0/1 Complete the Unbinding of Kith'ix raid on any difficulty
									provider = { "n", 267861 },	-- Kith'ix
								}),
								i(277897),	-- Bloodmark Signet
								i(281136),	-- Hiveborne Hearthstone (TOY!)
								i(277886),	-- Pendant of Venomous Vigil
							},
						}),
						------ Stay awhile and listen ------
						--hqt(??, {	-- Stay awhile and listen: Lady Liadrin
						--	name = "Stay awhile and listen: Lady Liadrin",
						--	description = "Dialogue becomes available after accepting 'The Unbinding of Kith'ix' (95211).",
						--	sourceQuest = 96707,	-- In the Belly of the Beast
						--	qg = 275672,	-- Lady Liadrin
						--	coord = { 71.6, 7.7, MAP.MIDNIGHT.VAULTS_UNDERBELLY },
						--}),
						--
					}),
					header(HEADERS.AchCriteria, 63519.02, {	-- To the Faithful
						q(95811, {	-- In Victory, Grief
							sourceQuest = 95211,	-- The Unbinding of Kith'ix
							qg = 264992,	-- Lor'themar Theron
							coord = { 63.8, 32.2, MAP.MIDNIGHT.VAULTS_UNDERBELLY },	-- Can be accepted here if not accepted inside the raid
							maps = { 2669, 2670 },	-- The Unbinding of Kith'ix
							groups = {
								objective(1, {	-- 0/1 Meet Lor'themar in the Gardens of Remembrance in Silvermoon
									provider = { "n", 262755 },	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
									coord = { 30.6, 70.2, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								i(274937),	-- Shield of the Blood Knight Matriarch (COSMETIC!)
							},
						}),
						q(95808, {	-- To the Faithful
							sourceQuest = 95811,	-- In Victory, Grief
							qg = 262755,	-- Lor'themar Theron
							coord = { 30.6, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						q(95812, {	-- Last Wishes
							sourceQuest = 95808,	-- To the Faithful
							qg = 262758,	-- Zul'jarra
							coord = { 32.0, 69.2, MAP.MIDNIGHT.SILVERMOON_CITY },
							groups = {
								objective(2, {	-- 0/1 Meet Orweyna at Silvermoon Harbor
									provider = { "n", 262877 },	-- Orweyna
									coord = { 27.4, 10.8, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
							},
						}),
						hqt(98431, {	-- Stay awhile and listen: Memorial Wreath
							name = "Stay awhile and listen: Memorial Wreath",
							sourceQuest = 95812,	-- Last Wishes
							qg = 268839,	-- Memorial Wreath
							coord = { 35.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						q(95813, {	-- What the World Sees
							sourceQuest = 95812,	-- Last Wishes
							qg = 262877,	-- Orweyna
							coord = { 27.6, 10.9, MAP.MIDNIGHT.SILVERMOON_CITY },
							groups = { i(274934) },	-- Blade of the Blood Knight Matriarch (COSMETIC!)
						}),
					}),
				},
			}),
			header(HEADERS.Achievement, 64856, {	-- Forging Their Own Path
				timeline = { ADDED_12_2_0 },
				groups = {
					q(99284, {	-- The Moon Casts No Light
						qg = 276522,	-- Amara Nightwalker
						coord = { 47.1, 72.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(99286, {	-- Impatience Is Not a Virtue
						sourceQuest = 99284,	-- The Moon Casts No Light
						qg = 276516,	-- Delas Moonfang
						coord = { 47.0, 72.4, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(99287, {	-- Retribution Is Mine!
						sourceQuest = 99286,	-- Impatience Is Not a Virtue
						qgs = {
							276644,	-- Amara Nightwalker
							276724,	-- Amara Nightwalker (mobileNPC)
						},
						coord = { 22.4, 61.0, MAP.MIDNIGHT.ZULAMAN },
					}),
					q(99288, {	-- A More Reasoned Approach
						sourceQuest = 99286,	-- Impatience Is Not a Virtue
						qg = 276677,	-- Delas Moonfang
						coord = { 22.4, 61.0, MAP.MIDNIGHT.ZULAMAN },
					}),
					q(99289, {	-- Deatholme Bound
						sourceQuests = {
							99287,	-- Retribution Is Mine!
							99288,	-- A More Reasoned Approach
						},
						qg = 276677,	-- Delas Moonfang
						coord = { 22.4, 61.0, MAP.MIDNIGHT.ZULAMAN },
					}),
					q(99290, {	-- Relationships Are Hard
						sourceQuest = 99289,	-- Deatholme Bound
						qg = 276906,	-- Amara Nightwalker
						coord = { 44.8, 83.3, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(99291, {	-- Dark Mirror
						sourceQuest = 99290,	-- Relationships Are Hard
						qg = 277078,	-- Amara Nightwalker
						coord = { 41.8, 85.9, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(99292, {	-- By Blood and Honor We Serve
						sourceQuest = 99291,	-- Dark Mirror
						qg = 276516,	-- Delas Moonfang
						coord = { 47.0, 72.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						groups = { i(289770) },	-- Silver Hand Standard (DECOR!)
					}),
				},
			}),
			header(HEADERS.Achievement, 64855, {	-- Different Beginnings
				timeline = { ADDED_12_2_0 },
				groups = {
					q(96736, {	-- It Just Takes One
						qg = 266066,	-- Keeta
						coord = { 54.3, 62.9, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(96737, {	-- Surges of Light
						sourceQuest = 96736,	-- It Just Takes One
						qg = 266096,	-- Knight-Lord Vitallaen
						coord = { 32.4, 76.1, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(96738, {	-- Simple Lessons
						sourceQuest = 96737,	-- Surges of Light
						qg = 266223,	-- Knight-Lord Vitallaen
						coord = { 58.3, 52.1, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = {
							o_repeated({	-- Giant Growth Potion
								i(276878),	-- Training Dummy Part (QI!)
								o(660287, { coord = { 58.0, 51.8, MAP.MIDNIGHT.EVERSONG_WOODS } }),	-- Training Crate
								o(659382, { coord = { 58.2, 51.9, MAP.MIDNIGHT.EVERSONG_WOODS } }),	-- Training Dummy Torso
								o(660291, { coord = { 58.2, 51.2, MAP.MIDNIGHT.EVERSONG_WOODS } }),	-- Training Shield
								o(660289, { coord = { 58.0, 52.5, MAP.MIDNIGHT.EVERSONG_WOODS } }),	-- Training Spear
							}),
						},
					}),
					q(97135, {	-- Intense Training
						sourceQuest = 96738,	-- Simple Lessons
						qg = 266129,	-- Keeta
						coord = { 62.8, 50.5, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(96740, {	-- Cauterization
						sourceQuest = 97135,	-- Intense Training
						qg = 266129,	-- Keeta
						coord = { 62.8, 50.5, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(96739, {	-- Practical Application
						sourceQuest = 97135,	-- Intense Training
						qg = 266129,	-- Keeta
						coord = { 62.8, 50.5, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(96741, {	-- Take a Breath
						sourceQuests = {
							96740,	-- Cauterization
							96739,	-- Practical Application
						},
						qg = 268185,	-- Blood Knight Trainee (Keeta) (mobileNPC)
						coord = { 61.7, 59.0, MAP.MIDNIGHT.EVERSONG_WOODS },	-- Coordinate depends on where you turn in previous quests. QuestPOI points here.
					}),
					q(96993, {	-- Intent and Ignorance
						sourceQuest = 96741,	-- Take a Breath
						qg = 266224,	-- Salandria
						coord = { 58.2, 60.6, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(96742, {	-- Unworthy
						sourceQuest = 96993,	-- Intent and Ignorance
						qg = 268260,	-- Keeta
						coord = { 62.6, 62.9, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(96743, {	-- Believe
						sourceQuest = 96742,	-- Unworthy
						qg = 268295,	-- Salandria
						coord = { 62.0, 62.8, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					q(97468, {	-- Sharing Light
						sourceQuest = 96743,	-- Believe
						qg = 268306,	-- Keeta
						coord = { 62.1, 62.8, MAP.MIDNIGHT.EVERSONG_WOODS },
						groups = { i(253483) },	-- Blood Knight Marker (DECOR!)
					}),
				},
			}),
			header(HEADERS.Achievement, 64854, {	-- Order of the Martyr
				timeline = { ADDED_12_2_0 },
				groups = {
					q(95665, {	-- Forsake Not the Light
						qg = 265458,	-- Alonsus Faol
						coord = { 45.0, 74.5, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(95666, {	-- Searching for Compassion
						sourceQuest = 95665,	-- Forsake Not the Light
						qg = 262192,	-- Alonsus Faol
						coord = { 52.1, 83.3, WESTERN_PLAGUELANDS },
					}),
					q(95740, {	-- An Affliction Shared
						sourceQuest = 95665,	-- Forsake Not the Light
						qg = 262203,	-- Leonid Barthalomew the Revered
						coord = { 52.1, 83.2, WESTERN_PLAGUELANDS },
					}),
					q(95741, {	-- Flowers for Andorhal
						sourceQuests = {
							95666,	-- Searching for Compassion
							95740,	-- An Affliction Shared
						},
						qg = 262203,	-- Leonid Barthalomew the Revered
						coord = { 52.1, 83.2, WESTERN_PLAGUELANDS },
					}),
					q(95742, {	-- Burden of the Son
						sourceQuest = 95741,	-- Flowers for Andorhal
						qg = 262375,	-- Argent Squire Adria
						coord = { 15.2, 28.1, EASTERN_PLAGUELANDS },
					}),
					q(95743, {	-- One's Own Grave
						sourceQuest = 95742,	-- Burden of the Son
						qg = 262192,	-- Alonsus Faol
						coord = { 15.3, 28.1, EASTERN_PLAGUELANDS },
					}),
					------ Stay awhile and listen ------
					--hqt(??, {	-- Stay awhile and listen: Leonid Barthalomew the Revered
					--	name = "Stay awhile and listen: Leonid Barthalomew the Revered",
					--	description = "Dialogue becomes available after accepting 'One's Own Grave' (95743).",
					--	sourceQuest = 95742,	-- Burden of the Son
					--	qg = 268241,	-- Leonid Barthalomew the Revered
					--	coord = { 15.3, 28.0, EASTERN_PLAGUELANDS },
					--}),
					--
					q(95744, {	-- A Scarlet Trail
						sourceQuest = 95743,	-- One's Own Grave
						qg = 272983,	-- Alonsus Faol
						coord = { 79.2, 40.9, TIRISFAL_GLADES },
					}),
					q(95746, {	-- Holiness in Retribution
						sourceQuest = 95744,	-- A Scarlet Trail
						qg = 262215,	-- Renault Mograine
						coord = { 79.2, 41.0, TIRISFAL_GLADES },
						maps = { 2662 },	-- Scarlet Monastery
					}),
					q(95745, {	-- Blood on the Flagstones
						description = BECOMES_AVAILABLE_AFTER_ENTERING_THE_SCARLET_MONASTERY_DESCRIPTION,
						sourceQuest = 95744,	-- A Scarlet Trail
						qg = 265275,	-- Renault Mograine
						coord = { 33.5, 78.4, 2662 },	-- Scarlet Monastery
					}),
					q(95747, {	-- May the Dead Stay Dead
						sourceQuests = {
							95746,	-- Holiness in Retribution
							95745,	-- Blood on the Flagstones
						},
						qg = 265277,	-- Alonsus Faol
						coord = { 49.1, 78.9, 2662 },	-- Scarlet Monastery
					}),
					q(95749, {	-- Unbury the Past
						sourceQuest = 95747,	-- May the Dead Stay Dead
						qg = 265275,	-- Renault Mograine
						coord = { 49.1, 89.9, 2662 },	-- Scarlet Monastery
					}),
					q(95750, {	-- A Hallowed Legacy
						sourceQuest = 95749,	-- Unbury the Past
						qg = 265277,	-- Alonsus Faol
						coord = { 41.7, 79.4, 2662 },	-- Scarlet Monastery
					}),
					q(97221, {	-- Order of the Martyr
						sourceQuest = 95750,	-- A Hallowed Legacy
						qg = 262192,	-- Alonsus Faol
						coord = { 52.1, 83.3, WESTERN_PLAGUELANDS },
						groups = { i(289772) },	-- Silver Hand Candelabra (DECOR!)
					}),
				},
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		n(QUESTS, {
			-- During questing
			q(89196, {repeatable=true}),	-- Zone Choice Active (spellID 1254861), after accepting questID 89193 (Arator)
			q(89247),	-- [DNT] (spellID 1227720), after accepting questID 86837 (Meet at the Sunwell)
			--q(89196),	-- unflagged (???), after turn in questID 86839 (To Light's Hope)
			--q(89247),	-- unflagged (???), after turn in questID 86903 (The Arcantina)
			--q(94623),	-- Building the Voidforge	-- completed with q:92630
			q(95247, { timeline = { ADDED_12_0_0 } }),	-- when picking up q:92630 in Dornogal
			q(95044, { timeline = { ADDED_12_0_1 } }),	-- Triggered after turning in 'The Silversun Compact' (90871), probably related to the 'Silversun Compact Regalia' spell
			q(92896, { timeline = { ADDED_12_1_0 } }),	-- Triggered after turning in 'Dead End' (93012)
		}),
	}),
}));
