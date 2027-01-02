--------------------------------------------
--       E V E N T S    M O D U L E       --
--------------------------------------------

-- Descriptions used by this file.
local LOCATED_IN_KARAZHAN_CAN_BE_FOUND_IN_THE_DESCRIPTION = createLocalizationString({
	readable = "Located in Karazhan. Can be found in the Guardhouse, behind a Bloodstained Door above t...",
	constant = "LOCATED_IN_KARAZHAN_CAN_BE_FOUND_IN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Located in Karazhan.\n\nCan be found in the Guardhouse, behind a Bloodstained Door above the stables where Attumen resides, which can be accessed through the stairs after Attumen, or through the ballroom where Moroes resides.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于卡拉赞。\n\n可在守卫室中找到，就在阿图门所在马厩上方的染血之门后；击败阿图门后走楼梯，或穿过莫罗斯所在的舞厅，均可到达。",
		-- TODO: tw = "",
	},
});
local DROPS_FOR_EVERYONE_IN_THE_RAID_GET_ONE_DESCRIPTION = createLocalizationString({
	readable = "Drops for everyone in the raid. Get one on all of your alts!",
	constant = "DROPS_FOR_EVERYONE_IN_THE_RAID_GET_ONE_DESCRIPTION",
	export = true,
	text = {
		en = "Drops for everyone in the raid. Get one on all of your alts!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "团队副本中的每名玩家都会掉落一件。让你的所有小号都去拿一个吧！",
		-- TODO: tw = "",
	},
});
local ONLY_ONE_OF_THESE_DROPS_PER_RAID_HELP_DESCRIPTION = createLocalizationString({
	readable = "Only ONE of these drops per raid. Help your friends get one on their account by bringin...",
	constant = "ONLY_ONE_OF_THESE_DROPS_PER_RAID_HELP_DESCRIPTION",
	export = true,
	text = {
		en = "Only ONE of these drops per raid. Help your friends get one on their account by bringing your alts! Highly recommend 6-8 manning the boss for this item and hard reserving it for one person per raid group.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每次团队副本只会掉落其中一件。带上你的小号，帮助你的朋友在他们的账号上获得一件吧！强烈建议以 6-8 人击杀该首领来获取此物品，并在每个团队中硬性将其预留给一名玩家。",
		-- TODO: tw = "",
	},
});
local THIS_IS_PROBABLY_ONE_OF_THE_COOLEST_ITEMS_DESCRIPTION = createLocalizationString({
	readable = "This is probably one of the coolest items in the game. DO NOT GET RID OF IT.",
	constant = "THIS_IS_PROBABLY_ONE_OF_THE_COOLEST_ITEMS_DESCRIPTION",
	export = true,
	text = {
		en = "This is probably one of the coolest items in the game. DO NOT GET RID OF IT.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这大概是游戏中最酷的物品之一。千万不要把它丢掉。",
		-- TODO: tw = "",
	},
});

local THE_SCOURGE_INVASION = createHeader({
	readable = "The Scourge Invasion",
	icon = 135228,
	text = {
		en = "Scourge Invasion",
		-- TODO: de = "",
		es = "Invasión de la plaga",
		mx = "Invasión de la plaga",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Вторжение Плети",
		cn = "天灾入侵",
		tw = "天譴軍團入侵",
	},
	description = {
		en = "The Scourge Invasion was a world event in Patch 1.11 and again during the Wrath of the Lich King Pre-Patch during 3.0.1 that heralded the opening of Naxxramas, the citadel of the dreaded Kel'Thuzad.\n\nSeveral regions of Azeroth came under attack by Scourge forces. Members of the Argent Dawn organized a worldwide counter to the Scourge invasion, keeping an eye out for any necropolis sightings and passing on their information to all adventurers willing to aid them in their struggle.\n\nWith each victory against the Scourge, the defense grows stronger. As more and more invasion attempts are beaten back by the defenders, the Argent Dawn will be able to bestow increasingly more powerful blessings upon those fighting the invaders. If the mortal races focus on clearing the Scourge camps all over the world that have sprung up beneath each necropolis, perhaps the invasion can effectively be halted or even repelled. Those who wish to take up arms against the undead invaders should speak with a representative of the Argent Dawn to learn what regions need help and how the defense is holding up.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天灾入侵是1.11补丁中的一项世界事件，并在巫妖王之怒前置补丁3.0.1中再度开启，预示着令人闻风丧胆的克尔苏加德的要塞 ——纳克萨玛斯即将开放。\n\n艾泽拉斯的多个地区遭到了天灾军团部队的袭击。银色黎明的成员组织了一场对抗天灾入侵的全球反击，他们密切监视着任何浮空死灵城堡的动向，并将情报分享给所有愿意投身这场战斗的冒险者。\n\n每一次对天灾军团的胜利，都会让防线愈发坚固。随着越来越多的入侵企图被守军击退，银色黎明将为抗击入侵者的勇士们赋予越来越强大的祝福。\n\n如果凡人们齐心协力，清除散落在世界各地、每一座浮空死灵城堡下方出现的天灾营地，这场入侵或许就能被有效遏制，甚至彻底击退。\n\n凡有意拿起武器对抗亡灵入侵者的勇士，可与银色黎明的代表交谈，了解哪些地区需要支援，以及防线当前的状况。",
		tw = "Scourge Invasion 是 1.11 更新檔中的世界事件，在《巫妖王之怒》3.0.1 前夕更新期間再次登場，預告令人畏懼的科爾蘇加德所居住的堡壘──納克薩瑪斯即將開放。\n\n艾澤拉斯的數個地區遭到天譴軍團襲擊。銀色黎明成員組織了全球性的反擊行動，監視任何浮空城的蹤跡，並向所有願意協助奮戰的冒險者分享情報。\n\n每一次對抗天譴軍團的勝利，都會讓防線更堅固。隨著守軍擊退越來越多入侵行動，銀色黎明便能為對抗入侵者的人賜予越來越強大的祝福。如果凡人種族集中力量，清除世界各地每座浮空城下方出現的天譴營地，或許就能有效遏止，甚至擊退入侵。願意拿起武器對抗不死入侵者的人，可以與銀色黎明的代表交談，了解哪些地區需要協助，以及目前的防禦狀況。",	-- TODO: verify it.
	},
});

local REMOVED_WITH_NAXX_RELEASE = REMOVED_2_0_1;
local ADDED_WITH_WRATH_PREPATCH = ADDED_3_0_2;
local REMOVED_WITH_NAXX_RELEASE_OR_SOD = REMOVED_WITH_NAXX_RELEASE;
-- #if ANYCLASSIC
local REMOVED_AFTER_WRATH_PREPATCH = REMOVED_3_0_3;
local BUBBLE_DOWN_FILTER = function(t)
	-- Do not apply the bubble down data to things removed with the first invasion.
	local timeline = t.timeline;
	if timeline then
		local phase = timeline[#timeline];
		if phase == REMOVED_WITH_NAXX_RELEASE or phase == REMOVED_WITH_NAXX_RELEASE_OR_SOD then
			return false;
		end
	end
	return not t.phase or t.phase ~= PHASE_SIX_SCOURGE_INVASION;
end;
-- So the idea here is that for Classic Wrath it would dynamically set the RWP down to 3.0.1 and mark everything removed from game if you have Wrath Phase 2 activated.
local SCOURGE_INVASION_ONUPDATE = FUNCTION_TEMPLATES.GenerateOnUpdateRemovedWithPhase(WRATH_PHASE_ONE, 30001);
-- #else
local REMOVED_AFTER_WRATH_PREPATCH = REMOVED_3_0_2;
local BUBBLE_DOWN_FILTER = function(t) return true; end;
-- #endif

local invasion = n(THE_SCOURGE_INVASION, bubbleDownFiltered({
	timeline = { REMOVED_AFTER_WRATH_PREPATCH },
	-- #if ANYCLASSIC
	-- #if BEFORE WRATH
	-- #if AFTER TBC
	OnUpdate = SCOURGE_INVASION_ONUPDATE,
	-- #endif
	-- #endif
	-- #endif
}, BUBBLE_DOWN_FILTER, {
	maps = {
		AZSHARA,
		BLASTED_LANDS,
		BURNING_STEPPES,
		EASTERN_PLAGUELANDS,
		TANARIS,
		WINTERSPRING,
		-- #if AFTER TBC
		SHATTRATH_CITY,
		-- #endif
	},
	groups = {
		n(ACHIEVEMENTS, {
			ach(2116, {	-- Tabard of the Argent Dawn
				provider = { "i", 22999 },	-- Tabard of the Argent Dawn
				-- #if BEFORE WRATH
				timeline = { REMOVED_3_0_2 },
				-- #endif
			}),
		}),
		n(QUESTS, {
			-- TODO: Find quest giver information for A Desperate Alliance / Desperate Research, all I have resource-wise is "Commoners in Major Cities".
			q(12753, {	-- A Desperate Alliance [Dwarf]
				qg = 20102,	-- Goblin Commoner
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				races = { DWARF },
				lvl = 65,
			}),
			q(12772, {	-- A Desperate Alliance [Night Elf]
				qg = 19173,	-- Night Elf Commoner
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { DARNASSUS },
				races = { NIGHTELF },
				lvl = 65,
			}),
			q(12775, {	-- A Desperate Alliance [Human]
				qg = 18927,	-- Human Commoner
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { STORMWIND_CITY },
				races = { HUMAN },
				lvl = 65,
			}),
			q(12777, {	-- A Desperate Alliance [Draenei]
				qg = 18927,	-- Human Commoner
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { STORMWIND_CITY },
				races = { DRAENEI },
				lvl = 65,
			}),
			q(12808, {	-- A Desperate Alliance [Gnome]
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				races = { GNOME },
				lvl = 65,
			}),
			applyclassicphase(PHASE_SIX_SCOURGE_INVASION, {	-- Argent Dawn Gloves
				allianceQuestData = q(9094, {	-- Argent Dawn Gloves [A]
					qg = 16786,	-- Argent Quartermaster <The Argent Dawn>
					coords = {
						{ 54.7, 62.2, STORMWIND_CITY },
						{ 34.0, 66.4, IRONFORGE },
						{ 64.3, 44.5, DARNASSUS },
						{ 81.0, 59.8, EASTERN_PLAGUELANDS },
					},
				}),
				hordeQuestData = q(9333, {	-- Argent Dawn Gloves [H]
					qg = 16787,	-- Argent Outfitter <The Argent Dawn>
					coords = {
						{ 43.7, 52.6, THUNDER_BLUFF },
						{ 52.5, 73.7, ORGRIMMAR },
						{ 49.9, 29.4, UNDERCITY },
						{ 80.8, 59.6, EASTERN_PLAGUELANDS },
					},
				}),
				sourceQuest =
					9153,	-- Under the Shadow
				timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/30 Necrotic Rune
						cost = {{ "i", 22484, 30 }},	-- Necrotic Rune
					}),
					i(23084, {	-- Gloves of Undead Cleansing
						timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
					}),
					i(23081, {	-- Handwraps of Undead Slaying
						timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
					}),
					i(23082, {	-- Handguards of Undead Slaying
						timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
					}),
					i(23078, {	-- Gauntlets of Undead Slaying
						timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
					}),
				},
			}),
			applyclassicphase(PHASE_SIX_SCOURGE_INVASION, {	-- Blessed Wizard Oil
				allianceQuestData = q(9318, {	-- Blessed Wizard Oil [A]
					qg = 16786,	-- Argent Quartermaster <The Argent Dawn>
					coords = {
						{ 54.7, 62.2, STORMWIND_CITY },
						{ 34.0, 66.4, IRONFORGE },
						{ 64.3, 44.5, DARNASSUS },
						{ 81.0, 59.8, EASTERN_PLAGUELANDS },
					},
				}),
				hordeQuestData = q(9334, {	-- Blessed Wizard Oil [H]
					qg = 16787,	-- Argent Outfitter <The Argent Dawn>
					coords = {
						{ 43.7, 52.6, THUNDER_BLUFF },
						{ 52.5, 73.7, ORGRIMMAR },
						{ 49.9, 29.4, UNDERCITY },
						{ 80.8, 59.6, EASTERN_PLAGUELANDS },
					},
				}),
				sourceQuest =
					9153,	-- Under the Shadow
				timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/8 Necrotic Rune
						cost = {{ "i", 22484, 8 }},	-- Necrotic Rune
					}),
					i(23123),	-- Blessed Wizard Oil
				},
			}),
			q(12616, {	-- Chamber of Secrets
				qg = 16285,	-- Argent Emissary <The Argent Dawn>
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { KARAZHAN },
				lvl = 70,
				groups = {
					i(40354),	-- Monster Slayer's Kit
				},
			}),
			applyclassicphase(PHASE_SIX_SCOURGE_INVASION, {	-- Consecrated Sharpening Stones
				allianceQuestData = q(9317, {	-- Consecrated Sharpening Stones [A]
					qg = 16786,	-- Argent Quartermaster <The Argent Dawn>
					coords = {
						{ 54.7, 62.2, STORMWIND_CITY },
						{ 34.0, 66.4, IRONFORGE },
						{ 64.3, 44.5, DARNASSUS },
						{ 81.0, 59.8, EASTERN_PLAGUELANDS },
					},
				}),
				hordeQuestData = q(9335, {	-- Consecrated Sharpening Stones [H]
					qg = 16787,	-- Argent Outfitter <The Argent Dawn>
					coords = {
						{ 43.7, 52.6, THUNDER_BLUFF },
						{ 52.5, 73.7, ORGRIMMAR },
						{ 49.9, 29.4, UNDERCITY },
						{ 80.8, 59.6, EASTERN_PLAGUELANDS },
					},
				}),
				sourceQuest =
					9153,	-- Under the Shadow
				timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/8 Necrotic Rune
						cost = {{ "i", 22484, 8 }},	-- Necrotic Rune
					}),
					i(23122),	-- Consecrated Sharpening Stone
				},
			}),
			q(9292, {	-- Cracked Necrotic Crystal
				description = [[~L.IF_YOU_HEAR_THE_YELL_ACROSS_THE_CITY_DESCRIPTION]],
				qg = 16431,	-- Cracked Necrotic Crystal
				qi = 22949,	-- Cracked Necrotic Crystal
				maps = { STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				isYearly = true,
				lvl = 1,
				sym = {{ "select", "itemID",
					23123,	-- Blessed Wizard Oil
					23122,	-- Consecrated Sharpening Stone
				}},
			}),
			q(12773, {	-- Darnassus
				sourceQuest = 12753,	-- A Desperate Alliance
				qg = 29087,	-- Bishop Lazaril
				qi = 39698,	-- Light-Infused Artifact
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { DARNASSUS },
				races = { NIGHTELF },
				lvl = 65,
			}),
			q(12783, {	-- Desperate Research [Troll]
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				races = { TROLL },
				lvl = 65,
			}),
			q(12752, {	-- Desperate Research [Undead]
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				races = { UNDEAD },
				lvl = 65,
			}),
			q(12782, {	-- Desperate Research [Blood Elf]
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				races = { BLOODELF },
				lvl = 65,
			}),
			q(12784, {	-- Desperate Research [Tauren]
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				races = { TAUREN },
				lvl = 65,
			}),
			q(12811, {	-- Desperate Research [Orc]
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				races = { ORC },
				lvl = 65,
			}),
			q(9304, {	-- Document from the Front
				qs = 22975,	-- A Smudged Document (QS!)
				qi = 22948,	-- A Smudged Document (PQI!)
				lvl = 45,
			}),
			q(9301, {	-- Envelope from the Front
				qs = 22970,	-- A Bloodstained Envelope (QS!)
				qi = 22930,	-- A Bloodstained Envelope (PQI!)
				lvl = 45,
			}),
			q(9310, {	-- Faint Necrotic Crystal
				description = [[~L.IF_YOU_HEAR_THE_YELL_ACROSS_THE_CITY_AC581_DESCRIPTION]],
				qg = 16531,	-- Faint Necrotic Crystal
				qi = 22950,	-- Faint Necrotic Crystal
				maps = { TIRISFAL_GLADES, UNDERCITY },
				races = HORDE_ONLY,
				isYearly = true,
				lvl = 1,
				sym = {{ "select", "itemID",
					23123,	-- Blessed Wizard Oil
					23122,	-- Consecrated Sharpening Stone
				}},
			}),
			q(9262, {	-- Investigate the Scourge of Darnassus
				qg = 16495,	-- Lieutenant Beitha <The Argent Dawn>
				coord = { 77.7, 42.7, DARNASSUS },
				maps = { TELDRASSIL },
				races = ALLIANCE_ONLY,
				isYearly = true,
				lvl = 1,
				groups = {
					objective(1, {	-- 0/3 Dim Necrotic Stone
						provider = { "i", 22892 },	-- Dim Necrotic Stone
						crs = {
							16423,	-- Spectral Apparition
							16422,	-- Skeletal Soldier
							16437,	-- Spectral Spirit
							16438,	-- Skeletal Trooper
						},
					}),
				},
			}),
			q(9261, {	-- Investigate the Scourge of Ironforge
				qg = 16484,	-- Lieutenant Nevell <The Argent Dawn>
				coord = { 53.2, 35.0, DUN_MOROGH },
				maps = { IRONFORGE },
				races = ALLIANCE_ONLY,
				isYearly = true,
				lvl = 1,
				groups = {
					objective(1, {	-- 0/3 Dim Necrotic Stone
						provider = { "i", 22892 },	-- Dim Necrotic Stone
						crs = {
							16423,	-- Spectral Apparition
							16422,	-- Skeletal Soldier
							16437,	-- Spectral Spirit
							16438,	-- Skeletal Trooper
						},
					}),
				},
			}),
			q(9263, {	-- Investigate the Scourge of Orgrimmar
				qg = 16493,	-- Lieutenant Dagel <The Argent Dawn>
				coord = { 51.7, 83.3, ORGRIMMAR },
				maps = { DUROTAR },
				races = HORDE_ONLY,
				isYearly = true,
				lvl = 1,
				groups = {
					objective(1, {	-- 0/3 Dim Necrotic Stone
						provider = { "i", 22892 },	-- Dim Necrotic Stone
						crs = {
							16423,	-- Spectral Apparition
							16422,	-- Skeletal Soldier
							16437,	-- Spectral Spirit
							16438,	-- Skeletal Trooper
						},
					}),
				},
			}),
			q(9260, {	-- Investigate the Scourge of Stormwind
				qg = 16478,	-- Lieutenant Orrin <The Argent Dawn>
				coord = { 63.8, 75.5, STORMWIND_CITY },
				maps = { ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				isYearly = true,
				lvl = 1,
				groups = {
					objective(1, {	-- 0/3 Dim Necrotic Stone
						provider = { "i", 22892 },	-- Dim Necrotic Stone
						crs = {
							16423,	-- Spectral Apparition
							16422,	-- Skeletal Soldier
							16437,	-- Spectral Spirit
							16438,	-- Skeletal Trooper
						},
					}),
				},
			}),
			q(9265, {	-- Investigate the Scourge of the Undercity
				qg = 16494,	-- Lieutenant Rukag <The Argent Dawn>
				coord = { 66.2, 21.4, UNDERCITY },
				maps = { TIRISFAL_GLADES },
				races = HORDE_ONLY,
				isYearly = true,
				lvl = 1,
				groups = {
					objective(1, {	-- 0/3 Dim Necrotic Stone
						provider = { "i", 22892 },	-- Dim Necrotic Stone
						crs = {
							16423,	-- Spectral Apparition
							16422,	-- Skeletal Soldier
							16437,	-- Spectral Spirit
							16438,	-- Skeletal Trooper
						},
					}),
				},
			}),
			q(9264, {	-- Investigate the Scourge of Thunder Bluff
				qg = 16490,	-- Lieutenant Lisande <The Argent Dawn>
				coord = { 33.1, 59.9, THUNDER_BLUFF },
				maps = { MULGORE },
				races = HORDE_ONLY,
				isYearly = true,
				lvl = 1,
				groups = {
					objective(1, {	-- 0/3 Dim Necrotic Stone
						provider = { "i", 22892 },	-- Dim Necrotic Stone
						crs = {
							16423,	-- Spectral Apparition
							16422,	-- Skeletal Soldier
							16437,	-- Spectral Spirit
							16438,	-- Skeletal Trooper
						},
					}),
				},
			}),
			q(12771, {	-- Ironforge (Dwarf)
				sourceQuest = 12753,	-- A Desperate Alliance
				qg = 29087,	-- Bishop Lazaril
				qi = 39698,	-- Light-Infused Artifact
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { IRONFORGE },
				races = { DWARF },
				lvl = 65,
			}),
			q(12809, {	-- Ironforge (Gnome)
				sourceQuest = 12808,	-- A Desperate Alliance
				qg = 29087,	-- Bishop Lazaril
				qi = 39698,	-- Light-Infused Artifact
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { IRONFORGE },
				races = { GNOME },
				lvl = 65,
			}),
			q(9295, {	-- Letter from the Front
				qs = 22977,	-- A Torn Letter (QS!)
				qi = 22932,	-- A Torn Letter (PQI!)
				lvl = 45,
			}),
			q(9154, {	-- Light's Hope Chapel
				providers = {
					{ "n", 16241 },	-- Argent Recruiter <The Argent Dawn>
					{ "n", 16255 },	-- Argent Scout <The Argent Dawn>
				},
				qi = 22595,	-- Call to Arms Announcement (PQI!)
				coords = {
					{ 64.5, 44.2, DARNASSUS },
					{ 77.3, 42.8, DARNASSUS },
					{ 53.1, 35.0, DUN_MOROGH },
					{ 35.3, 68.7, IRONFORGE },
					{ 53.1, 73.6, ORGRIMMAR },
					{ 51.7, 83.6, ORGRIMMAR },
					{ 55.0, 62.0, STORMWIND_CITY },
					{ 64.1, 75.0, STORMWIND_CITY },
					{ 32.9, 60.1, THUNDER_BLUFF },
					{ 43.5, 53.2, THUNDER_BLUFF },
					{ 49.5, 32.1, UNDERCITY },
					{ 65.9, 21.4, UNDERCITY },
				},
				isYearly = true,
				lvl = 50,
			}),
			applyclassicphase(PHASE_SIX_SCOURGE_INVASION, {	-- Major Healing Potion
				allianceQuestData = q(9321, {	-- Major Healing Potion [A]
					qg = 16786,	-- Argent Quartermaster <The Argent Dawn>
					coords = {
						{ 54.7, 62.2, STORMWIND_CITY },
						{ 34.0, 66.4, IRONFORGE },
						{ 64.3, 44.5, DARNASSUS },
						{ 81.0, 59.8, EASTERN_PLAGUELANDS },
					},
				}),
				hordeQuestData = q(9336, {	-- Major Healing Potion [H]
					qg = 16787,	-- Argent Outfitter <The Argent Dawn>
					coords = {
						{ 43.7, 52.6, THUNDER_BLUFF },
						{ 52.5, 73.7, ORGRIMMAR },
						{ 49.9, 29.4, UNDERCITY },
						{ 80.8, 59.6, EASTERN_PLAGUELANDS },
					},
				}),
				sourceQuest =
					9153,	-- Under the Shadow
				timeline = { REMOVED_WITH_NAXX_RELEASE },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/15 Necrotic Rune
						cost = {{ "i", 22484, 15 }},	-- Necrotic Rune
					}),
					i(13446),	-- Major Healing Potion
				},
			}),
			applyclassicphase(PHASE_SIX_SCOURGE_INVASION, {	-- Major Mana Potion
				allianceQuestData = q(9337, {	-- Major Mana Potion [A]
					qg = 16786,	-- Argent Quartermaster <The Argent Dawn>
					coords = {
						{ 54.7, 62.2, STORMWIND_CITY },
						{ 34.0, 66.4, IRONFORGE },
						{ 64.3, 44.5, DARNASSUS },
						{ 81.0, 59.8, EASTERN_PLAGUELANDS },
					},
				}),
				hordeQuestData = q(9320, {	-- Major Mana Potion [H]
					qg = 16787,	-- Argent Outfitter <The Argent Dawn>
					coords = {
						{ 43.7, 52.6, THUNDER_BLUFF },
						{ 52.5, 73.7, ORGRIMMAR },
						{ 49.9, 29.4, UNDERCITY },
						{ 80.8, 59.6, EASTERN_PLAGUELANDS },
					},
				}),
				sourceQuest =
					9153,	-- Under the Shadow
				timeline = { REMOVED_WITH_NAXX_RELEASE },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/15 Necrotic Rune
						cost = {{ "i", 22484, 15 }},	-- Necrotic Rune
					}),
					i(13444),	-- Major Mana Potion
				},
			}),
			q(9302, {	-- Missive from the Front
				qs = 22973,	-- A Crumpled Missive (QS!)
				qi = 22944,	-- A Crumpled Missive (PQI!)
				lvl = 45,
			}),
			q(9299, {	-- Note from the Front
				qs = 22972,	-- A Careworn Note (QS!)
				qi = 22945,	-- A Careworn Note (PQI!)
				lvl = 45,
			}),
			q(12785, {	-- Orgrimmar (Troll)
				sourceQuest = 12783,	-- Desperate Research
				qg = 28318,	-- Grand Apothecary Putress
				qi = 40482,	-- Dual-Plagued Brain
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { ORGRIMMAR },
				races = { TROLL },
				lvl = 65,
			}),
			q(12812, {	-- Orgrimmar (Orc)
				sourceQuest = 12811,	-- Desperate Research
				qg = 28318,	-- Grand Apothecary Putress
				qi = 40482,	-- Dual-Plagued Brain
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { ORGRIMMAR },
				races = { ORC },
				lvl = 65,
			}),
			q(9300, {	-- Page from the Front
				qs = 22974,	-- A Ragged Page (QS!)
				qi = 22946,	-- A Ragged Page (PQI!)
				lvl = 45,
			}),
			q(9085, {	-- Shadows of Doom
				qg = 16361,	-- Commander Thomas Helleran <The Argent Dawn>
				coord = { 81.1, 60.6, EASTERN_PLAGUELANDS },
				isYearly = true,
				lvl = 50,
				sym = {{ "select", "itemID",
					23123,	-- Blessed Wizard Oil
					23122,	-- Consecrated Sharpening Stone
				}},
				groups = {
					objective(1, {	-- 0/1 Shadow of Doom slain
						provider = { "n", 16143 },	-- Shadow of Doom
					}),
				},
			}),
			q(12788, {	-- Silvermoon
				sourceQuest = 12782,	-- Desperate Research
				qg = 28318,	-- Grand Apothecary Putress
				qi = 40482,	-- Dual-Plagued Brain
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { SILVERMOON_CITY },
				races = { BLOODELF },
				lvl = 65,
			}),
			q(12774, {	-- Stormwind
				sourceQuest = 12775,	-- A Desperate Alliance
				qg = 29087,	-- Bishop Lazaril
				qi = 39698,	-- Light-Infused Artifact
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { STORMWIND_CITY },
				races = { HUMAN },
				lvl = 65,
			}),
			applyclassicphase(PHASE_SIX_SCOURGE_INVASION, {	-- Tabard of the Argent Dawn
				allianceQuestData = q(9341, {	-- Tabard of the Argent Dawn [A]
					qg = 16786,	-- Argent Quartermaster <The Argent Dawn>
					coords = {
						{ 54.7, 62.2, STORMWIND_CITY },
						{ 34.0, 66.4, IRONFORGE },
						{ 64.3, 44.5, DARNASSUS },
						{ 81.0, 59.8, EASTERN_PLAGUELANDS },
					},
				}),
				hordeQuestData = q(9343, {	-- Tabard of the Argent Dawn [H]
					qg = 16787,	-- Argent Outfitter <The Argent Dawn>
					coords = {
						{ 43.7, 52.6, THUNDER_BLUFF },
						{ 52.5, 73.7, ORGRIMMAR },
						{ 49.9, 29.4, UNDERCITY },
						{ 80.8, 59.6, EASTERN_PLAGUELANDS },
					},
				}),
				sourceQuest =
					9153,	-- Under the Shadow
				timeline = { REMOVED_WITH_NAXX_RELEASE },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/10 Necrotic Rune
						cost = {{ "i", 22484, 10 }},	-- Necrotic Rune
					}),
					i(22999),	-- Tabard of the Argent Dawn
				},
			}),
			q(12776, {	-- The Exodar
				sourceQuest = 12777,	-- A Desperate Alliance
				qg = 29087,	-- Bishop Lazaril
				qi = 39698,	-- Light-Infused Artifact
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { THE_EXODAR },
				races = { DRAENEI },
				lvl = 65,
			}),
			q(9247, {	-- The Keeper's Call
				description = [[~L.YOU_SHOULD_RECEIVE_THIS_IN_THE_MAIL_AT_DESCRIPTION]],
				qs = 22723,	-- A Letter from the Keeper of the Rolls [You get this in the mail.]
				coord = { 81.1, 60.5, EASTERN_PLAGUELANDS },
				cr = 16281,	-- Keeper of the Rolls <The Argent Dawn>
				isYearly = true,
				lvl = 60,
				sym = {{ "select", "itemID",
					23123,	-- Blessed Wizard Oil
					23122,	-- Consecrated Sharpening Stone
				}},
			}),
			q(12787, {	-- The Undercity
				sourceQuest = 12752,	-- Desperate Research
				qg = 28318,	-- Grand Apothecary Putress
				qi = 40482,	-- Dual-Plagued Brain
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { UNDERCITY },
				races = { UNDEAD },
				lvl = 65,
			}),
			q(12786, {	-- Thunder Bluff
				sourceQuest = 12784,	-- Desperate Research
				qg = 28318,	-- Grand Apothecary Putress
				qi = 40482,	-- Dual-Plagued Brain
				timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				maps = { THUNDER_BLUFF },
				races = { TAUREN },
				lvl = 65,
			}),
			q(9153, {	-- Under the Shadow
				qg = 16361,	-- Commander Thomas Helleran <The Argent Dawn>
				coord = { 81.1, 60.6, EASTERN_PLAGUELANDS },
				isYearly = true,
				lvl = 50,
				sym = {{ "select", "itemID",
					23123,	-- Blessed Wizard Oil
					23122,	-- Consecrated Sharpening Stone
				}},
				groups = {
					objective(1, {	-- 0/10 Necrotic Rune
						cost = {{ "i", 22484, 10 }},	-- 10x Necrotic Rune
					}),
				},
			}),
		}),
		n(14684, {	-- Balzaphon
			description = [[~L.LOCATED_IN_STRATHOLME_CAN_BE_FOUND_WANDERING_IN_DESCRIPTION]],
			maps = { STRATHOLME },
			groups = {
				i(23124),	-- Staff of Balzaphon
				i(23125),	-- Chains of the Lich
				i(23126),	-- Waistband of Balzaphon
			},
		}),
		n(14686, {	-- Lady Falther'ess
			description = [[~L.LOCATED_IN_RAZORFEN_DOWNS_CAN_BE_FOUND_INSIDE_DESCRIPTION]],
			maps = { RAZORFEN_DOWNS },
			groups = {
				i(23177),	-- Lady Falther'ess' Finger
				i(23178),	-- Mantle of Lady Falther'ess
			},
		}),
		n(14695, {	-- Lord Blackwood
			description = [[~L.LOCATED_IN_SCHOLOMANCE_CAN_BE_FOUND_IN_THE_DESCRIPTION]],
			maps = { SCHOLOMANCE },
			groups = {
				i(23156),	-- Blackwood's Thigh
				i(23132),	-- Lord Blackwood's Blade
				i(23139),	-- Lord Blackwood's Buckler
			},
		}),
		n(14690, {	-- Revanchion
			description = [[~L.LOCATED_IN_DIRE_MAUL_WEST_CAN_BE_FOUND_DESCRIPTION]],
			maps = { DIRE_MAUL },
			groups = {
				i(23127),	-- Cloak of Revanchion
				i(23129),	-- Bracers of Mending
				i(23128),	-- The Shadow's Grasp
			},
		}),
		n(14693, {	-- Scorn
			description = [[~L.LOCATED_IN_SCARLET_MONASTERY_GRAVEYARD_HE_PATROLS_THE_DESCRIPTION]],
			maps = { SCARLET_MONASTERY },
			groups = {
				i(23168),	-- Scorn's Focal Dagger
				i(23169),	-- Scorn's Icy Choker
				i(23170),	-- The Frozen Clutch
			},
		}),
		n(14682, {	-- Sever
			description = [[~L.LOCATED_IN_SHADOWFANG_KEEP_CAN_BE_FOUND_IN_DESCRIPTION]],
			maps = { SHADOWFANG_KEEP },
			groups = {
				i(23171),	-- The Axe of Severing
				i(23173),	-- Abomination Skin Leggings
			},
		}),
		n(16143, {	-- Shadow of Doom
			description = [[~L.TO_SUMMON_THIS_MOB_SPEAK_TO_THE_CULTIST_DESCRIPTION]],
			cost = { { "i", 22484, 8 } },	-- Necrotic Rune
			groups = {
				i(22484),	-- Necrotic Rune
				i(43069, {	-- Blessed Breastplate of Undead Slaying
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				i(43080, {	-- Blessed Hauberk of Undead Slaying
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				i(43072, {	-- Blessed Robe of Undead Cleansing
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				i(43076, {	-- Blessed Tunic of Undead Slaying
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23087, {	-- Breastplate of Undead Slaying
					timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
				})),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23088, {	-- Chestguard of Undead Slaying
					timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
				})),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23085, {	-- Robe of Undead Cleansing
					timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
				})),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23089, {	-- Tunic of Undead Slaying
					timeline = { REMOVED_WITH_NAXX_RELEASE_OR_SOD },
				})),
			},
		}),
		n(28194, {	-- Prince Tenris Mirkblood
			description = LOCATED_IN_KARAZHAN_CAN_BE_FOUND_IN_THE_DESCRIPTION,
			timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
			maps = { KARAZHAN },
			groups = {
				ach(2456, {	-- Vampire Hunter
					provider = { "i", 38658 },	-- Vampiric Batling Pet
					-- #if BEFORE WRATH
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_3_0_2 },
					-- #else
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					-- #endif
				}),
				i(38658, {	-- Vampiric Batling (PET!)
					-- #if ANYCLASSIC
					description = DROPS_FOR_EVERYONE_IN_THE_RAID_GET_ONE_DESCRIPTION,
					-- #endif
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				i(39769, {	-- Arcanite Ripper
					-- #if ANYCLASSIC
					description = ONLY_ONE_OF_THESE_DROPS_PER_RAID_HELP_DESCRIPTION,
					-- #endif
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
			},
		}),
		-- #if AFTER WRATH
		n(VENDORS, {
			n(16786, {	-- Argent Quartermaster <The Argent Dawn>
				coords = {
					{ 54.7, 62.2, STORMWIND_CITY },
					{ 34.0, 66.4, IRONFORGE },
					{ 43.7, 52.6, THUNDER_BLUFF },
					{ 52.5, 73.7, ORGRIMMAR },
					{ 49.9, 29.4, UNDERCITY },
					{ 64.3, 44.5, DARNASSUS },
					{ 80.9, 59.6, EASTERN_PLAGUELANDS },
				},
				groups = {
					i(22999, {	-- Tabard of the Argent Dawn
						cost = { { "i", 22484, 8 } },	-- Necrotic Rune
					}),
					i(43074, {	-- Blessed Mantle of Undead Cleansing
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43073, {	-- Blessed Gloves of Undead Cleansing
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43077, {	-- Blessed Shoulderpads of Undead Slaying
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43078, {	-- Blessed Grips of Undead Slaying
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43081, {	-- Blessed Pauldrons of Undead Slaying
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43082, {	-- Blessed Handguards of Undead Slaying
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43068, {	-- Blessed Spaulders of Undead Slaying
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43070, {	-- Blessed Gauntlets of Undead Slaying
						cost = { { "i", 22484, 15 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(40601, {	-- Argent Dawn Banner
						cost = { { "i", 22484, 8 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(40593, {	-- Argent Tome
						cost = { { "i", 22484, 30 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(40492, {	-- Argent War Horn
						cost = { { "i", 22484, 40 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(23123, {	-- Blessed Wizard Oil
						cost = { { "i", 22484, 8 } },	-- Necrotic Rune
					}),
					i(23122, {	-- Consecrated Sharpening Stone
						cost = { { "i", 22484, 8 } },	-- Necrotic Rune
					}),
					i(43531, {	-- Argent Healing Potion
						cost = { { "i", 22484, 20 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
					i(43530, {	-- Argent Mana Potion
						cost = { { "i", 22484, 20 } },	-- Necrotic Rune
						timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
					}),
				},
			}),
		}),
		-- #endif
		n(ZONE_DROPS, {
			crs = {
				16383,	-- Flameshocker
				16141,	-- Ghoul Berserker
				16299,	-- Skeletal Shocktrooper
				16298,	-- Spectral Soldier
			},
			groups = {
				i(22484),	-- Necrotic Rune
				i(22970),	-- A Bloodstained Envelope
				i(22972),	-- A Careworn Note
				i(22973),	-- A Crumpled Missive
				i(22974),	-- A Ragged Page
				i(22975),	-- A Smudged Document
				i(22977),	-- A Torn Letter
				i(40110, {	-- Haunted Memento
					description = THIS_IS_PROBABLY_ONE_OF_THE_COOLEST_ITEMS_DESCRIPTION,
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
			},
		}),
		n(RARES, {
			crs = {
				16380,	-- Bone Witch
				14697,	-- Lumbering Horror
				16379,	-- Spirit of the Damned
			},
			groups = {
				i(43083, {	-- Blessed Greaves of Undead Slaying
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				i(43079, {	-- Blessed Leggings of Undead Slaying
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				i(43071, {	-- Blessed Legplates of Undead Slaying
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				i(43075, {	-- Blessed Trousers of Undead Cleansing
					timeline = { ADDED_WITH_WRATH_PREPATCH, REMOVED_AFTER_WRATH_PREPATCH },
				}),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23091, {	-- Bracers of Undead Cleansing
					timeline = { REMOVED_WITH_NAXX_RELEASE },
				})),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23093, {	-- Wristwraps of Undead Slaying
					timeline = { REMOVED_WITH_NAXX_RELEASE },
				})),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23092, {	-- Wristguards of Undead Slaying
					timeline = { REMOVED_WITH_NAXX_RELEASE },
				})),
				applyclassicphase(PHASE_SIX_SCOURGE_INVASION, i(23090, {	-- Bracers of Undead Slaying
					timeline = { REMOVED_WITH_NAXX_RELEASE },
				})),
			},
		}),
		n(REWARDS, {
			description = [[~L.THE_REPORTS_ARE_MAILED_TO_YOU_ABOUT_HOURS_DESCRIPTION]],
			groups = {
				i(23196, {	-- Greater Mark of the Dawn
					description = [[~L.STAMINA_FOR_EVERY_LEVELS_FOR_HOUR_AVAILABLE_AFTER_DESCRIPTION]],
					crs = {
						16436,	-- Argent Dawn Priest <The Argent Dawn>
						16434,	-- Argent Dawn Champion <The Argent Dawn>
					},
				}),
				i(23194, {	-- Lesser Mark of the Dawn
					description = [[~L.STAMINA_FOR_EVERY_LEVELS_FOR_HOUR_AVAILABLE_AFTER_C2AEF_DESCRIPTION]],
					crs = {
						16384,	-- Argent Dawn Initiate <The Argent Dawn>
						16395,	-- Argent Dawn Paladin <The Argent Dawn>
					},
				}),
				i(23195, {	-- Mark of the Dawn
					description = [[~L.STAMINA_FOR_EVERY_LEVELS_FOR_HOUR_AVAILABLE_AFTER_C49B2_DESCRIPTION]],
					crs = {
						16435,	-- Argent Dawn Cleric <The Argent Dawn>
						16433,	-- Argent Dawn Crusader <The Argent Dawn>
					},
				}),
				i(23008),	-- Sealed Research Report
				i(23010),	-- Sealed Research Report
				i(23011),	-- Sealed Research Report
				i(23012),	-- Sealed Research Report
				i(23013),	-- Sealed Research Report
				i(23016),	-- Sealed Research Report
			},
		}),
	},
}));
-- #if AFTER TBC
applyclassicphase(TBC_PHASE_FIVE_SCOURGE_INVASION, invasion);
-- #else
applyclassicphase(PHASE_SIX_SCOURGE_INVASION, invasion);
-- #endif
root(ROOTS.WorldEvents, invasion);
