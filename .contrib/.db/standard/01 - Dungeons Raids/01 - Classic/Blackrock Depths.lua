-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

local DETENTION_BLOCK = createHeader({
	readable = "Detention Block",
	icon = 236718,
	text = {
		en = [[~DUNGEON_FLOOR_BLACKROCKDEPTHS1]],
	},
});
local SHADOWFORGE_CITY = createHeader({
	readable = "Shadowforge City",
	icon = 236718,
	text = {
		en = [[~DUNGEON_FLOOR_BLACKROCKDEPTHS2]],
	},
});

local REPUTATION_FROM_CORES, REPUTATION_FROM_LEATHER, REPUTATION_FROM_DARKIRON = 500, 350, 75;	-- These are the reputation values after TBC, other than for Classic.

-- #if BEFORE TBC
-- Reputation in Classic
REPUTATION_FROM_CORES = 200;
REPUTATION_FROM_LEATHER = 150;
REPUTATION_FROM_DARKIRON = 50;
-- #else
-- #if ANYCLASSIC
-- #if AFTER CATA
-- Reputation in Cata Classic
-- CRIEVE NOTE: Not sure if it is intended, but the reputation gained from these skyrocketed in Cataclysm Classic. It might be unintentional.
REPUTATION_FROM_CORES = 2200;
REPUTATION_FROM_LEATHER = 1540;
REPUTATION_FROM_DARKIRON = 300;
-- #endif
-- #endif
-- #endif

ExportDB.OnTooltipDB.ThoriumBrotherhood = [[~function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < 42000 then
		local addRepInfo = _.Modules.FactionData.AddReputationTooltipInfo;
		addRepInfo(tooltipInfo, reputation, "Turn In Blood & Cores (1x each)",]] .. REPUTATION_FROM_CORES .. [[, 42000);
		addRepInfo(tooltipInfo, reputation, "Turn In Core Leather (2x each)",]] .. REPUTATION_FROM_LEATHER .. [[, 42000);
		addRepInfo(tooltipInfo, reputation, "Turn In Dark Iron Ore (10x each)",]] .. REPUTATION_FROM_DARKIRON .. [[, 42000);
	end
end]];

-- Princess Moira's loot was removed in 4.0.3, but characters who completed The Princess's Surprise or The Princess Saved? still receive it.
local PRINCESS_MOIRA_LOOT_OnUpdate = [[function(t)
	if _.IsQuestFlaggedCompleted(4363) or _.IsQuestFlaggedCompleted(4004) then
		t.u = nil;
		t.rwp = nil;
	end
end]];

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	inst(228, {	-- Blackrock Depths
		gameMapID = 230,	-- Blackrock Depths (dungeon)
		-- #if BEFORE MOP
		lore = "Once the capital city of the Dark Iron dwarves, this volcanic labyrinth now serves as the seat of power for Ragnaros the Firelord. Ragnaros has uncovered the secret to creating life from stone and plans to build an army of unstoppable golems to aid him in conquering the whole of Blackrock Mountain. Obsessed with defeating Nefarian and his draconic minions, Ragnaros will go to any extreme to achieve final victory.",
		zoneTextAreaID = 1584,	-- Blackrock Depths
		-- #else
		journalInstanceID = 228,	-- Blackrock Depths (dungeon)
		-- #endif
		description = "The best route for a full clear is to enter Shadowforge City first time through the Dark Iron Highway. The Detention Block can be cleared whenever.",
		mapID = BLACKROCK_DEPTHS,
		coord = { 39.06, 18.12, BLACKROCK_MOUNTAIN_LEVEL3 },
		maps = { BLACKROCK_DEPTHS_LEVEL2 },
		lvl = 42,
		groups = {
			n(FACTIONS, {
				faction(FACTION_THORIUM_BROTHERHOOD, {	-- Thorium Brotherhood
					maps = { SEARING_GORGE },
					OnTooltip = [[_.OnTooltipDB.ThoriumBrotherhood]],
				}),
			}),
			n(QUESTS, {
				q(7604, {	-- A Binding Contract
					qs = 18628,	-- Thorium Brotherhood Contract (QS!)
					lvl = lvlsquish(60, 60, 20),
					groups = {
						objective(1, {	-- 0/1 Sulfuron Ingot
							provider = { "i", 17203 },	-- Sulfuron Ingot
							cr = 11988,	-- Golemagg the Incinerator
						}),
						i(18592),	-- Plans: Sulfuron Hammer (RECIPE!)
						i(256673, {	-- Stormwind Forge (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
					},
				}),
				q(4264, {	-- A Crumpled Up Note
					-- #if BEFORE 3.0.2
					description = "After completing the Abandoned Hope quest, kill trash until this item drops for you. If your group has not yet killed the Dark Keeper, they have a fairly high chance to drop this item as well.",
					-- #endif
					sourceQuest = 4242,	-- Abandoned Hope
					qs = 11446,	-- A Crumpled Up Note (QS!)
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 50,
				}),
				q(4282, {	-- A Shred of Hope
					sourceQuest = 4264,	-- A Crumpled Up Note
					qg = 9023,	-- Marshal Windsor
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- 0/1 Marshal Windsor's Lost Information
							provider = { "i", 11464 },	-- Marshal Windsor's Lost Information
						}),
						objective(2, {	-- 0/1 Marshal Windsor's Lost Information
							provider = { "i", 11465 },	-- Marshal Windsor's Lost Information
						}),
					},
				}),
				q(4022, {	-- A Taste of Flame (1/2) (A)
					-- #if BEFORE 4.0.3
					description = "If you completed the quest 'Trinkets...' in Searing Gorge, you can complete this quest immediately without having to fight the elite dragon by bringing the Black Dragonflight Molt with you.",
					-- #endif
					sourceQuest = 3481,	-- Trinkets...
					altQuests = { 4023 },	-- A Taste of Flame
					qg = 9459,	-- Cyrus Therepentous
					coord = { 95.09, 31.56, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					lvl = 52,
					groups = {
						objective(1, {	-- 0/1 Black Dragonflight Molt
							cost = {{ "i", 10575, 1 }},	-- Black Dragonflight Molt
						}),
					},
				}),
				q(4023, {	-- A Taste of Flame (1/2) (B)
					altQuests = { 4022 },	-- A Taste of Flame (1/2) (A)
					qg = 9459,	-- Cyrus Therepentous
					coord = { 95.09, 31.56, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					lvl = 52,
					groups = {
						objective(1, {	-- 0/1 Black Dragonflight Molt
							provider = { "i", 10575 },	-- Black Dragonflight Molt
							coord = { 93.2, 32.6, BURNING_STEPPES },
							cr = 9461,	-- Frenzied Black Drake <Cyrus's Minion>
						}),
					},
				}),
				q(4024, {	-- A Taste of Flame (2/2)
					sourceQuests = {
						4022,	-- A Taste of Flame (1/2) (A)
						4023,	-- A Taste of Flame (1/2) (B)
					},
					qg = 9459,	-- Cyrus Therepentous
					coord = { 95.09, 31.56, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					groups = {
						objective(1, {	-- 0/1 Encased Fiery Essence
							providers = {
								{ "i", 11230 },	-- Encased Fiery Essence
								{ "i", 11231 },	-- Altered Black Dragonflight Molt
							},
							cr = 9016,	-- Bael'Gar
						}),
						i(12066),	-- Shaleskin Cape
						i(12082),	-- Wyrmhide Spaulders
						i(12083),	-- Valconian Sash
					},
				}),
				q(4242, {	-- Abandoned Hope
					sourceQuest = 4241,	-- Marshal Windsor
					qg = 9023,	-- Marshal Windsor
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					groups = {
						i(12018),	-- Conservator Helm
						i(12021),	-- Shieldplate Sabatons
						i(12041),	-- Windshear Leggings
					},
				}),
				q(3981, {	-- Commander Gor'shak
					sourceQuest = 3906,	-- Disharmony of Flame
					qg = 9081,	-- Galamav the Marksman <Kargath Expeditionary Force>
					coord = { 5.8, 47.6, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
				}),
				q(3801, {	-- Dark Iron Legacy (1/2)
					-- #if BEFORE 4.0.3
					description = "You must be a ghost in order to interact with this quest giver. He's in the middle of Blackrock Mountain on the floating island on top of his tomb.",
					-- #endif
					qg = 8888,	-- Franclorn Forgewright
					timeline = { REMOVED_4_0_3 },
					maps = { BLACKROCK_MOUNTAIN },
					lvl = 48,
				}),
				q(3802, {	-- Dark Iron Legacy (2/2)
					sourceQuest = 3801,	-- Dark Iron Legacy (1/2)
					providers = {
						{ "n",   8888 },	-- Franclorn Forgewright
						{ "o", 164689 },	-- Monument of Franclorn Forgewright
					},
					timeline = { REMOVED_4_0_3 },
					maps = { BLACKROCK_MOUNTAIN },
					lvl = 48,
					groups = {
						objective(1, {	-- 0/1 Ironfel
							provider = { "i", 10999 },	-- Ironfel
							cr = 9056,	-- Fineous Darkvire <Chief Architect>
						}),
						i(11000, {	-- Shadowforge Key
							timeline = { DELETED_4_0_3 },
						}),
					},
				}),
				q(3906, {	-- Disharmony of Flame
					qg = 9084,	-- Thunderheart <Kargath Expeditionary Force>
					coord = { 3.3, 48.3, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					maps = { BLACKROCK_MOUNTAIN },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/1 Overmaster Pyron slain
							provider = { "n", 9026 },	-- Overmaster Pyron
						}),
					},
				}),
				q(3907, {	-- Disharmony of Fire
					sourceQuest = 3906,	-- Disharmony of Flame
					qg = 9084,	-- Thunderheart <Kargath Expeditionary Force>
					coord = { 3.3, 48.3, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/1 Lord Incendius slain
							provider = { "n", 9017 },	-- Lord Incendius
						}),
						objective(2, {	-- 0/1 Tablet of Kurniya
							provider = { "i", 11126 },	-- Tablet of Kurniya
						}),
						i(12112),	-- Crypt Demon Bracers
						i(12114),	-- Nightfall Gloves
						i(12115),	-- Stalwart Clutch
						i(12113),	-- Sunborne Cape
					},
				}),
				q(4182, {	-- Dragonkin Menace
					-- #if BEFORE 3.0.2
					description = "You should finish this full quest chain up to Marshal Windsor before joining a Blackrock Depths group.",
					-- #endif
					qg = 9562,	-- Helendis Riverhorn
					coord = { 85.8, 69.0, BURNING_STEPPES },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/15 Black Broodling slain
							provider = { "n", 7047 },	-- Black Broodling
						}),
						objective(2, {	-- 0/10 Black Dragonspawn slain
							provider = { "n", 7040 },	-- Black Dragonspawn
						}),
						objective(3, {	-- 0/1 Black Drake slain
							provider = { "n", 7044 },	-- Black Drake
						}),
						objective(4, {	-- 0/4 Black Wyrmkin slain
							provider = { "n", 7041 },	-- Black Wyrmkin
						}),
					},
				}),
				q(6646, {	-- Favor Amongst the Brotherhood, Blood of the Mountain
					qg = 12944,	-- Lokhtos Darkbargainer
					maxReputation = { FACTION_THORIUM_BROTHERHOOD, EXALTED },
					repeatable = true,
					lvl = 60,
					groups = {
						objective(1, {	-- 0/1 Blood of the Mountain
							cost = {{ "i", 11382, 1 }},	-- Blood of the Mountain
						}),
					},
				}),
				q(6645, {	-- Favor Amongst the Brotherhood, Core Leather
					qg = 12944,	-- Lokhtos Darkbargainer
					maxReputation = { FACTION_THORIUM_BROTHERHOOD, EXALTED },
					repeatable = true,
					lvl = 60,
					groups = {
						objective(1, {	-- 0/2 Core Leather
							cost = {{ "i", 17012, 2 }},	-- 2x Core Leather
						}),
					},
				}),
				q(6642, {	-- Favor Amongst the Brotherhood, Dark Iron Ore
					qg = 12944,	-- Lokhtos Darkbargainer
					maxReputation = { FACTION_THORIUM_BROTHERHOOD, EXALTED },
					repeatable = true,
					lvl = 60,
					groups = {
						objective(1, {	-- 0/10 Dark Iron Ore
							cost = {{ "i", 11370, 10 }},	-- 10x Dark Iron Ore
						}),
					},
				}),
				q(6643, {	-- Favor Amongst the Brotherhood, Fiery Core
					qg = 12944,	-- Lokhtos Darkbargainer
					maxReputation = { FACTION_THORIUM_BROTHERHOOD, EXALTED },
					repeatable = true,
					lvl = 60,
					groups = {
						objective(1, {	-- 0/1 Fiery Core
							cost = {{ "i", 17010, 1 }},	-- Fiery Core
						}),
					},
				}),
				q(6644, {	-- Favor Amongst the Brotherhood, Lava Core
					qg = 12944,	-- Lokhtos Darkbargainer
					maxReputation = { FACTION_THORIUM_BROTHERHOOD, EXALTED },
					repeatable = true,
					lvl = 60,
					groups = {
						objective(1, {	-- 0/1 Lava Core
							cost = {{ "i", 17011, 1 }},	-- Lava Core
						}),
					},
				}),
				q(4122, {	-- Grark Lorkrub
					sourceQuests = 4082,	-- KILL ON SIGHT: High Ranking Dark Iron Officials
					qg = 9080,	-- Lexlort <Kargath Expeditionary Force>
					qi = 11286,	-- Thorium Shackles
					coord = { 5.9, 47.6, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 52,
				}),
				q(4126, {	-- Hurley Blackbreath
					sourceQuest = 4128,	-- Ragnar Thunderbrew
					qg = 1267,	-- Ragnar Thunderbrew
					coord = { 46.8, 52.4, DUN_MOROGH },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- 0/1 Lost Thunderbrew Recipe
							provider = { "i", 11312 },	-- Lost Thunderbrew Recipe
							crs = {
								9537,	-- Hurley Blackbreath
								9541,	-- Blackbreath Crony
							},
						}),
						i(12000),	-- Limb Cleaver
						i(11964),	-- Swiftstrike Cudgel
						i(12003),	-- Dark Dwarven Lager
					},
				}),
				q(4263, {	-- Incendius!
					sourceQuest = 4262,	-- Overmaster Pyron
					qg = 9561,	-- Jalinda Sprig
					coord = { 85.4, 70.1, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/1 Lord Incendius slain
							provider = { "n", 9017 },	-- Lord Incendius
						}),
						i(12112),	-- Crypt Demon Bracers
						i(12114),	-- Nightfall Gloves
						i(12115),	-- Stalwart Clutch
						i(12113),	-- Sunborne Cape
					},
				}),
				q(4322, {	-- Jail Break!
					sourceQuest = 4282,	-- A Shred of Hope
					qg = 9023,	-- Marshal Windsor
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- Jail Break!
							provider = { "n", 9023 },	-- Marshal Windsor
						}),
						i(12061),	-- Blade of Reckoning
						i(12062),	-- Skilled Fighting Blade
						i(12065),	-- Ward of the Elements
					},
				}),
				q(4341, {	-- Kharan Mighthammer
					sourceQuest = 3701,	-- The Smoldering Ruins of Thaurissan (2/2)
					qg = 2784,	-- King Magni Bronzebeard <Lord of Ironforge>
					coord = { 39.09, 56.19, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 50,
				}),
				q(4342, {	-- Kharan's Tale
					sourceQuest = 4341,	-- Kharan Mighthammer
					qg = 9021,	-- Kharan Mighthammer
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 50,
				}),
				q(4081, {	-- KILL ON SIGHT: Dark Iron Dwarves
					provider = { "o", 164867 },	-- WANTED
					coord = { 3.9, 47.4, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/10 Anvilrage Guardsman slain
							provider = { "n", 8891 },	-- Anvilrage Guardsman
						}),
						objective(2, {	-- 0/10 Anvilrage Warden slain
							provider = { "n", 8890 },	-- Anvilrage Warden
						}),
						objective(3, {	-- 0/10 Anvilrage Footman slain
							provider = { "n", 8892 },	-- Anvilrage Footman
						}),
					},
				}),
				q(4082, {	-- KILL ON SIGHT: High Ranking Dark Iron Officials
					sourceQuest = 4081,	-- KILL ON SIGHT: Dark Iron Dwarves
					provider = { "o", 164868 },	-- KILL ON SIGHT
					coord = { 3.9, 47.4, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/10 Anvilrage Medic slain
							provider = { "n", 8894 },	-- Anvilrage Medic
						}),
						objective(2, {	-- 0/10 Anvilrage Soldier slain
							provider = { "n", 8893 },	-- Anvilrage Soldier
						}),
						objective(3, {	-- 0/10 Anvilrage Officer slain
							provider = { "n", 8895 },	-- Anvilrage Officer
						}),
					},
				}),
				q(4134, {	-- Lost Thunderbrew Recipe
					sourceQuest = 4133,	-- Vivian Lagrave
					qg = 9078,	-- Shadowmage Vivian Lagrave <Kargath Expeditionary Force>
					coord = { 2.9, 47.8, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- 0/1 Lost Thunderbrew Recipe
							provider = { "i", 11312 },	-- Lost Thunderbrew Recipe
							crs = {
								9537,	-- Hurley Blackbreath
								9541,	-- Blackbreath Crony
							},
						}),
						i(12000),	-- Limb Cleaver
						i(11964),	-- Swiftstrike Cudgel
					},
				}),
				q(4241, {	-- Marshal Windsor
					sourceQuest = 4224,	-- The True Masters (6/6)
					qg = 9560,	-- Marshal Maxwell
					coord = { 84.74, 69.02, BURNING_STEPPES },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
				}),
				-- Crieve NOTE: If a Blizzard Dev ever reads this, please know that this is why I have trust issues.
				-- #if BEFORE SL
				q(28258, {	-- Meet with Ander Germaine / Meet with Signilda Hardforge / [SL+]
					qgs = {
						17120,	-- Behomat
						4087,	-- Arias'ta Bladesinger
					},
					coords = {
						{ 56.4, 46.2, THE_EXODAR },	-- Behomat
						{ 56.4, 46.2, DARNASSUS },	-- Arias'ta Bladesinger
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { WARRIOR },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if AFTER SL
				q(28302, {	-- Meet with Avaros Dawnglaive [SL+] / Meet with Sunwalker Atohmo
					qgs = {
						43795,	-- Aponi Brightmane
						20406,	-- Champion Cyssa Dawnrose
					},
					coords = {
						{ 63.2, 79.8, THUNDER_BLUFF },	-- Aponi Brightmane
						{ 57.8, 90.2, UNDERCITY },	-- Champion Cyssa Dawnrose
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { PALADIN },
					races = { TAUREN },
					isBreadcrumb = true,
				}),
				q(28303, {	-- Meet With Avaros Dawnglaive [SL+] / Meet with Master Pyreanor
					qgs = {
						43795,	-- Aponi Brightmane
						16681,	-- Champion Bachi
						20406,	-- Champion Cyssa Dawnrose
					},
					coords = {
						{ 63.2, 79.8, THUNDER_BLUFF },	-- Aponi Brightmane
						{ 92.0, 37.2, SILVERMOON_CITY },	-- Champion Bachi
						{ 57.8, 90.2, UNDERCITY },	-- Champion Cyssa Dawnrose
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { PALADIN },
					races = { BLOODELF },
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if AFTER SL
				q(28260, {	-- Meet with Dalgrun Steelpine [SL+] / Meet with Wulf Hansreim
					qgs = {
						17122,	-- Vord
						5115,	-- Daera Brightspear
						4138,	-- Jeen'ra Nightrunner
					},
					coords = {
						{ 47.2, 88.4, THE_EXODAR },	-- Vord
						{ 47.2, 88.4, IRONFORGE },	-- Daera Brightspear
						{ 43.4, 26.0, DARNASSUS },	-- Jeen'ra Nightrunner
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { HUNTER },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				q(28259, {	-- Meet with Demisette Cloyce / Meet with Evelyn Thorn [SL+]
					qg = 5173,	-- Alexander Calder
					coord = { 50.2, 6.8, IRONFORGE },
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { WARLOCK },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #if AFTER SL
				q(28268, {	-- Meet with Ezul'aan [SL+] / Meet with Lord Grayson Shadowbreaker
					qgs = {
						16761,	-- Baatun
						35281,	-- Rukua
						5147,	-- Valgar Highforge
					},
					coords = {
						{ 39.0, 84.2, THE_EXODAR },	-- Baatun
						{ 43.6, 78.4, DARNASSUS },	-- Rukua
						{ 23.6, 5.6, IRONFORGE },	-- Valgar Highforge
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { PALADIN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28287, {	-- Meet with Farseer Umbrua / Meet with Mulric Boldrock [SL+]
					qgs = {
						52292,	-- Droha
						23127,	-- Farseer Javad
					},
					coords = {
						{ 43.8, 78.8, DARNASSUS },	-- Droha
						{ 55.2, 29.0, IRONFORGE },	-- Farseer Javad
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { SHAMAN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if AFTER SL
				q(28300, {	-- Meet with Feenix Arcshine [SL+] / Meet with Ureda
					qgs = {
						3047,	-- Archmage Shymm
						4566,	-- Kaelystia Hatebringer
						16653,	-- Inethven
					},
					coords = {
						{ 22.6, 15.0, THUNDER_BLUFF },	-- Archmage Shymm
						{ 59.2, 19.7, SILVERMOON_CITY },	-- Inethven
						{ 85.2, 14.2, UNDERCITY },	-- Kaelystia Hatebringer
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { MAGE },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if AFTER SL
				q(28263, {	-- Meet with Frazzle Frostfingers [SL+] / Meet with Maginor Dumas
					qgs = {
						16749,	-- Edirah
						50690,	-- Tarelvir
						5146,	-- Nittlebur Sparkfizzle
					},
					coords = {
						{ 26.2, 6.2, THE_EXODAR },	-- Edirah
						{ 37.6, 80.0, DARNASSUS },	-- Tarelvir
						{ 26.2, 6.2, IRONFORGE },	-- Nittlebur Sparkfizzle
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { MAGE },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28285, {	-- Meet with High Priestess Laurena / Meet with Patrice Lancaster [SL+]
					qgs = {
						11401,	-- Priestess Alathea
						11406,	-- High Priest Rohan
						16756,	-- Caedmos
					},
					coords = {
						{ 43.4, 79.2, DARNASSUS },	-- Priestess Alathea
						{ 25.0, 8.2, IRONFORGE },	-- High Priest Rohan
						{ 38.5, 50.9, THE_EXODAR },	-- Caedmos
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { PRIEST },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if AFTER SL
				q(28301, {	-- Meet with Hretar Riverspeaker [SL+] / Meet with Terga Earthbreaker
					qgs = {
						51639,	-- Kador Cloudsong
						16661,	-- Gez'li
					},
					coords = {
						{ 22.2, 19.0, THUNDER_BLUFF },	-- Kador Cloudsong
						{ 71.8, 56.0, SILVERMOON_CITY },	-- Gez'li
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { SHAMAN },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if AFTER WOD
				q(28299, {	-- Meet with Kranosh [WOD+] / Meet with Kazak Darkscream [SL+] / Meet with Zevrost
					qgs = {
						43881,	-- Delano Morisett
						4563,	-- Kaal Soulreaper
						16648,	-- Zanien
						-- #if AFTER MID
						241482,	-- Zanien Silvermoon <Warlock Trainer>
						-- #endif
					},
					coords = {
						{ 25.2, 14.4, THUNDER_BLUFF },	-- Delano Morisett
						{ 73.2, 45.2, SILVERMOON_CITY },	-- Zanien
						{ 86.0, 15.6, UNDERCITY },	-- Kaal Soulreaper
						-- #if AFTER MID
						{ 50.9, 61.0, MAP.MIDNIGHT.SILVERMOON_CITY },	-- Zanien <Warlock Trainer>
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { WARLOCK },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if BEFORE SL
				q(28268, {	-- Meet with Lord Grayson Shadowbreaker / Meet with Ezul'aan [SL+]
					qgs = {
						16761,	-- Baatun
						35281,	-- Rukua
						5147,	-- Valgar Highforge
					},
					coords = {
						{ 39.0, 84.2, THE_EXODAR },	-- Baatun
						{ 43.6, 78.4, DARNASSUS },	-- Rukua
						{ 23.6, 5.6, IRONFORGE },	-- Valgar Highforge
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { PALADIN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28262, {	-- Meet with Lord Tony Romano / Meet with Veruca Darkstream [SL+]
					qgs = {
						4214,	-- Erion Shadewhisper
						5165,	-- Hulfdan Blackbeard
					},
					coords = {
						{ 40.0, 39.6, DARNASSUS },	-- Erion Shadewhisper
						{ 51.6, 14.6, IRONFORGE },	-- Hulfdan Blackbeard
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { ROGUE },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28263, {	-- Meet with Maginor Dumas / Meet with Frazzle Frostfingers [SL+]
					qgs = {
						16749,	-- Edirah
						50690,	-- Tarelvir
						5146,	-- Nittlebur Sparkfizzle
					},
					coords = {
						{ 26.2, 6.2, THE_EXODAR },	-- Edirah
						{ 37.6, 80.0, DARNASSUS },	-- Tarelvir
						{ 26.2, 6.2, IRONFORGE },	-- Nittlebur Sparkfizzle
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { MAGE },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28303, {	-- Meet with Master Pyreanor / Meet With Avaros Dawnglaive [SL+]
					qgs = {
						43795,	-- Aponi Brightmane
						16681,	-- Champion Bachi
						20406,	-- Champion Cyssa Dawnrose
					},
					coords = {
						{ 63.2, 79.8, THUNDER_BLUFF },	-- Aponi Brightmane
						{ 92.0, 37.2, SILVERMOON_CITY },	-- Champion Bachi
						{ 57.8, 90.2, UNDERCITY },	-- Champion Cyssa Dawnrose
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { PALADIN },
					races = { BLOODELF },
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if AFTER SL
				q(28287, {	-- Meet with Mulric Boldrock [SL+] / Meet with Farseer Umbrua
					qgs = {
						52292,	-- Droha
						23127,	-- Farseer Javad
					},
					coords = {
						{ 43.8, 78.8, DARNASSUS },	-- Droha
						{ 55.2, 29.0, IRONFORGE },	-- Farseer Javad
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { SHAMAN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28297, {	-- Meet with Ormak Grimshot / Meet with Tamanji [SL+]
					qgs = {
						39116,	-- Apolos
						3039,	-- Holt Thunderhorn
						16674,	-- Zandine
					},
					coords = {
						{ 57.4, 89.2, THUNDER_BLUFF },	-- Holt Thunderhorn
						{ 84.4, 28.0, SILVERMOON_CITY },	-- Zandine
						{ 49.6, 29.0, UNDERCITY },	-- Apolos
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { HUNTER },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if AFTER SL
				q(28285, {	-- Meet with Patrice Lancaster [SL+] / Meet with High Priestess Laurena
					qgs = {
						11401,	-- Priestess Alathea
						11406,	-- High Priest Rohan
						16756,	-- Caedmos
					},
					coords = {
						{ 43.4, 79.2, DARNASSUS },	-- Priestess Alathea
						{ 25.0, 8.2, IRONFORGE },	-- High Priest Rohan
						{ 38.5, 50.9, THE_EXODAR },	-- Caedmos
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { PRIEST },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if AFTER SL
				q(28258, {	-- Meet with Signilda Hardforge [SL+] / Meet with Ander Germaine
					qgs = {
						17120,	-- Behomat
						4087,	-- Arias'ta Bladesinger
					},
					coords = {
						{ 56.4, 46.2, THE_EXODAR },	-- Behomat
						{ 56.4, 46.2, DARNASSUS },	-- Arias'ta Bladesinger
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { WARRIOR },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28302, {	-- Meet with Sunwalker Atohmo / Meet with Avaros Dawnglaive [SL+]
					qgs = {
						43795,	-- Aponi Brightmane
						20406,	-- Champion Cyssa Dawnrose
					},
					coords = {
						{ 63.2, 79.8, THUNDER_BLUFF },	-- Aponi Brightmane
						{ 57.8, 90.2, UNDERCITY },	-- Champion Cyssa Dawnrose
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { PALADIN },
					races = { TAUREN },
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if AFTER SL
				q(28297, {	-- Meet with Tamanji [SL+] / Meet with Ormak Grimshot
					qgs = {
						39116,	-- Apolos
						3039,	-- Holt Thunderhorn
						16674,	-- Zandine
					},
					coords = {
						{ 57.4, 89.2, THUNDER_BLUFF },	-- Holt Thunderhorn
						{ 84.4, 28.0, SILVERMOON_CITY },	-- Zandine
						{ 49.6, 29.0, UNDERCITY },	-- Apolos
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { HUNTER },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if BEFORE SL
				q(28301, {	-- Meet with Terga Earthbreaker / Meet with Hretar Riverspeaker [SL+]
					qgs = {
						51639,	-- Kador Cloudsong
						16661,	-- Gez'li
					},
					coords = {
						{ 22.2, 19.0, THUNDER_BLUFF },	-- Kador Cloudsong
						{ 71.8, 56.0, SILVERMOON_CITY },	-- Gez'li
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { SHAMAN },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if BEFORE SL
				q(28300, {	-- Meet with Ureda / Meet with Feenix Arcshine [SL+]
					qgs = {
						3047,	-- Archmage Shymm
						4566,	-- Kaelystia Hatebringer
						16653,	-- Inethven
					},
					coords = {
						{ 22.6, 15.0, THUNDER_BLUFF },	-- Archmage Shymm
						{ 53.0, 19.6, SILVERMOON_CITY },	-- Inethven
						{ 85.2, 14.2, UNDERCITY },	-- Kaelystia Hatebringer
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { MAGE },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif
				-- #if AFTER SL
				q(28262, {	-- Meet with Veruca Darkstream [SL+] / Meet with Lord Tony Romano
					qgs = {
						4214,	-- Erion Shadewhisper
						5165,	-- Hulfdan Blackbeard
					},
					coords = {
						{ 40.0, 39.6, DARNASSUS },	-- Erion Shadewhisper
						{ 51.6, 14.6, IRONFORGE },	-- Hulfdan Blackbeard
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { ROGUE },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28260, {	-- Meet with Wulf Hansreim / Meet with Dalgrun Steelpine [SL+]
					qgs = {
						17122,	-- Vord
						5115,	-- Daera Brightspear
						4138,	-- Jeen'ra Nightrunner
					},
					coords = {
						{ 47.2, 88.4, THE_EXODAR },	-- Vord
						{ 47.2, 88.4, IRONFORGE },	-- Daera Brightspear
						{ 43.4, 26.0, DARNASSUS },	-- Jeen'ra Nightrunner
					},
					timeline = { ADDED_4_0_3 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					classes = { HUNTER },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE WOD
				q(28299, {	-- Meet with Zevrost / Meet with Kranosh [WOD+] / Meet with Kazak Darkscream [SL+]
					qgs = {
						43881,	-- Delano Morisett
						4563,	-- Kaal Soulreaper
						16648,	-- Zanien
					},
					coords = {
						{ 25.2, 14.4, THUNDER_BLUFF },	-- Delano Morisett
						{ 73.2, 45.2, SILVERMOON_CITY },	-- Zanien
						{ 86.0, 15.6, UNDERCITY },	-- Kaal Soulreaper
					},
					timeline = { ADDED_4_0_3 },
					maps = { ORGRIMMAR },
					classes = { WARLOCK },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				-- #endif






				q(4132, {	-- Operation: Death to Angerforge
					sourceQuest = 4121,	-- Precarious Predicament
					qg = 9077,	-- Warlord Goretooth <Kargath Expeditionary Force>
					coord = { 5.8, 47.5, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 52,
					groups = {
						objective(1, {	-- 0/1 General Angerforge slain
							provider = { "n", 9033 },	-- General Angerforge
						}),
						i(12059),	-- Conqueror's Medallion
					},
				}),
				q(4262, {	-- Overmaster Pyron
					qg = 9561,	-- Jalinda Sprig
					coord = { 85.4, 70.1, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					maps = { BLACKROCK_MOUNTAIN },
					races = ALLIANCE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/1 Overmaster Pyron slain
							provider = { "n", 9026 },	-- Overmaster Pyron
						}),
					},
				}),
				q(4121, {	-- Precarious Predicament
					sourceQuest = 4122,	-- Grark Lorkrub
					qg = 9520,	-- Grark Lorkrub
					coord = { 40.2, 34.2, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 52,
					groups = {
						objective(1, {	-- 0/1 Thorium Shackles
							provider = { "i", 11286 },	-- Thorium Shackles
						}),
						objective(2, {	-- Prisoner Transport
							provider = { "i", 11286 },	-- Thorium Shackles
						}),
					},
				}),
				q(4128, {	-- Ragnar Thunderbrew
					qg = 9540,	-- Enohar Thunderbrew
					coord = { 63.6, 20.6, BLASTED_LANDS },
					timeline = { REMOVED_4_0_3 },
					maps = { DUN_MOROGH },
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
					lvl = 50,
				}),
				q(4136, {	-- Ribbly Screwspigot
					sourceQuest = 4324,	-- Yuka Screwspigot
					qg = 9544,	-- Yuka Screwspigot
					coord = { 66.1, 21.9, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					lvl = 48,
					groups = {
						objective(1, {	-- 0/1 Ribbly's Head
							provider = { "i", 11313 },	-- Ribbly's Head
						}),
						i(11963),	-- Penance Spaulders
						i(12049),	-- Splintsteel Armor
						i(11865),	-- Rancor Boots
					},
				}),
				q(4295, {	-- Rocknot's Ale
					qg = 9503,	-- Private Rocknot
					repeatable = true,
					groups = {
						objective(1, {	-- 0/2 Dark Iron Ale Mug
							cost = {{ "i", 11325, 2 }},	-- 2x Dark Iron Ale Mug
						}),
					},
				}),
				q(28401, {	-- Slaves of the Firelord (A)
					sourceQuest = 28287,	-- Meet with Farseer Umbrua / Meet with Mulric Boldrock [SL+]
					qgs = {
						-- #if AFTER SL
						164945,	-- Mulric Boldrock
						-- #else
						20407,	-- Farseer Umbrua
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 78.2, 70.9, STORMWIND_CITY },
						-- #else
						{ 64.6, 33.0, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { SHAMAN },
					races = ALLIANCE_ONLY,
					qi = 64312,	-- Totem of Freedom (PQI!)
					groups = {
						objective(1, {	-- 0/6 Fireguards freed
							provider = { "n", 48516 },	-- Fireguard's Essence
						}),
						i(65640),	-- Mask of the Farseer
						i(65622),	-- Headcover of the Farseer
					},
				}),
				q(28465, {	-- Slaves of the Firelord (H)
					sourceQuest = 28301,	-- Meet with Terga Earthbreaker / Meet with Hretar Riverspeaker [SL+]
					qgs = {
						-- #if AFTER SL
						168628,	-- Hretar Riverspeaker <Shaman Trainer>
						-- #else
						72939,	-- Terga Earthbreaker
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 73.6, 43.3, ORGRIMMAR },
						-- #else
						{ 39.0, 47.4, ORGRIMMAR },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { SHAMAN },
					races = HORDE_ONLY,
					qi = 64312,	-- Totem of Freedom (PQI!)
					groups = {
						objective(1, {	-- 0/6 Fireguards freed
							provider = { "n", 48516 },	-- Fireguard's Essence
						}),
						i(65643),	-- Mask of the Speaker
						i(65630),	-- Headcover of the Speaker
					},
				}),
				q(28399, {	-- Stones of Binding (A)
					sourceQuest = 28259,	-- Meet with Demisette Cloyce / Meet with Evelyn Thorn [SL+]
					qgs = {
						-- #if AFTER SL
						164942,	-- Evelyn Thorn
						-- #else
						461,	-- Demisette Cloyce
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 79.5, 69.9, STORMWIND_CITY },
						-- #else
						{ 39.4, 84.8, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					classes = { WARLOCK },
					groups = {
						objective(1, {	-- 0/6 Elemental Binding Stone
							provider = { "i", 64308 },	-- Elemental Binding Stone
						}),
						i(65621),	-- Horns of Justified Sins
					},
				}),
				q(28459, {	-- Stones of Binding (H)
					sourceQuest = 28299,	-- Meet with Zevrost / Meet with Kranosh [WOD+] / Meet with Kazak Darkscream [SL+]
					qgs = {
						-- #if AFTER SL
						168623,	-- Kazak Darkscream
						-- #ELSE
						88705,	-- Kranosh
						-- #ENDIF
					},
					coords = {
						-- #if AFTER SL
						{ 74.6, 47.4, ORGRIMMAR },
						-- #ELSE
						{ 49.0, 55.2, ORGRIMMAR },
						-- #ENDIF
					},
					timeline = { ADDED_4_0_3 },
					classes = { WARLOCK },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/6 Elemental Binding Stone
							provider = { "i", 64308 },	-- Elemental Binding Stone
						}),
						i(65627),	-- Horns of the Left Hand Path
					},
				}),
				q(6402, {	-- Stormwind Rendezvous
					sourceQuest = 4322,	-- Jail Break!
					qg = 9560,	-- Marshal Maxwell
					coord = { 84.7, 69.0, BURNING_STEPPES },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 50,
				}),
				q(4361, {	-- The Bearer of Bad News
					sourceQuest = 4342,	-- Kharan's Tale
					qg = 9021,	-- Kharan Mighthammer
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 50,
				}),
				q(28406, {	-- The Dark Iron Army (A)
					sourceQuest = 28262,	-- Meet with Lord Tony Romano / Meet with Veruca Darkstream [SL+]
					qgs = {
						-- #if AFTER SL
						164946,	-- Veruca Darkstream
						-- #else
						13283,	-- Lord Tony Romano
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 78.7, 70.6, STORMWIND_CITY },
						-- #else
						{ 79.6, 60.8, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					classes = { ROGUE },
					qi = 64341,	-- Fast-Acting Poison (PQI!)
					groups = {
						objective(1, {	-- 0/6 Poison Grain Rations
							provider = { "o", 207165 },	-- Grain Rations
						}),
						i(65624),	-- SI:7 Special Issue Facemask
					},
				}),
				q(28463, {	-- The Dark Iron Army (H)
					sourceQuest = 28298,	-- Meet with Gordul (Cata+) / Meet with Thega Graveblade (SL+)
					qgs = {
						-- #if AFTER SL
						168598,	-- Thega Graveblade
						-- #else
						47233,	-- Gordul
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 75.4, 47.4, ORGRIMMAR },
						-- #else
						{ 44.6, 61.4, ORGRIMMAR },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { ROGUE },
					races = HORDE_ONLY,
					qi = 64341,	-- Fast-Acting Poison (PQI!)
					groups = {
						objective(1, {	-- 0/6 Poison Grain Rations
							provider = { "o", 207165 },	-- Grain Rations
						}),
						i(65629),	-- Facemask of the Shattered Hand
					},
				}),
				q(6501, {	-- The Dragon's Eye
					-- #if BEFORE 3.0.2
					description = "Go to Haleh in Winterspring. Use the blue rune on the ground inside the cave to reach her. Don't bother going to Dustwallow Marsh.",
					-- #endif
					sourceQuest = 6403,	-- The Great Masquerade
					qg = 1748,	-- Highlord Bolvar Fordragon
					qi = 16662,	-- Fragment of the Dragon's Eye
					coord = { 78.2, 18.1, STORMWIND_CITY },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 50,
				}),
				q(4002, {	-- The Eastern Kingdoms
					sourceQuest = 4001,	-- What Is Going On? (2/2)
					qg = 4949,	-- Thrall <Warchief>
					coord = { 31.61, 37.83, ORGRIMMAR },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
				}),
				q(4362, {	-- The Fate of the Kingdom
					sourceQuest = 4361,	-- The Bearer of Bad News
					qg = 2784,	-- King Magni Bronzebeard <Lord of Ironforge>
					coord = { 39.09, 56.19, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- 0/1 Emperor Dagran Thaurissan slain
							provider = { "n", 9019 },	-- Emperor Dagran Thaurissan
						}),
					},
				}),
				q(6403, {	-- The Great Masquerade
					-- #if BEFORE 3.0.2
					description = "This quest can be solo'd. Do NOT touch anything and let Bolvar take care of the dragons. They do heavy AOE, you will likely die unless you're in a raid group of 20+.",
					-- #endif
					sourceQuest = 6402,	-- Stormwind Rendezvous
					qg = 12580,	-- Reginald Windsor
					coord = { 64.7, 76.8, STORMWIND_CITY },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- Reginald's March
							provider = { "n", 12580 },	-- Reginald Windsor
						}),
					},
				}),
				q(28394, {	-- The Golem Lord's Creations (A)
					sourceQuest = 28260,	-- Meet with Wulf Hansreim / Meet with Dalgrun Steelpine [SL+]
					qgs = {
						-- #if AFTER SL
						164960,	-- Dalgrun Steelpine <Hunter Trainer>
						-- #else
						44247,	-- Wulf Hansreim
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 79.2, 71.2, STORMWIND_CITY },
						-- #else
						{ 79.0, 71.0, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { HUNTER },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Elemental Golem Blueprints
							provider = { "i", 64303 },	-- Elemental Golem Blueprints
							cr = 8983,	-- Golem Lord Argelmach
						}),
						objective(2, {	-- 0/5 Elemental Module
							provider = { "i", 64304 },	-- Elemental Module
							crs = {
								8906,	-- Ragereaver Golem
								8907,	-- Wrath Hammer Construct
							},
						}),
						i(65619),	-- Helm of the Crown
					},
				}),
				q(28461, {	-- The Golem Lord's Creations (H)
					sourceQuest = 28297,	-- Meet with Ormak Grimshot / Meet with Tamanji [SL+]
					qgs = {
						-- #if AFTER SL
						168551,	-- Tamanji
						-- #else
						3352,	-- Ormak Grimshot
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 73.8, 43.8, ORGRIMMAR },
						-- #else
						{ 63.8, 32.8, ORGRIMMAR },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { HUNTER },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Elemental Golem Blueprints
							provider = { "i", 64303 },	-- Elemental Golem Blueprints
							cr = 8983,	-- Golem Lord Argelmach
						}),
						objective(2, {	-- 0/5 Elemental Module
							provider = { "i", 64304 },	-- Elemental Module
							crs = {
								8906,	-- Ragereaver Golem
								8907,	-- Wrath Hammer Construct
							},
						}),
						i(65628),	-- Helm of the Great Hunter
					},
				}),
				q(4286, {	-- The Good Stuff
					qg = 9177,	-- Oralius
					coord = { 84.6, 68.7, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- 0/20 Dark Iron Fanny Pack
							provider = { "i", 11468 },	-- Dark Iron Fanny Pack
						}),
						i(11883),	-- A Dingy Fanny Pack
					},
				}),
				q(4123, {	-- The Heart of the Mountain
					qg = 9536,	-- Maxwort Uberglint
					coord = { 65.2, 23.9, BURNING_STEPPES },
					timeline = { REMOVED_4_0_3 },
					lvl = 50,
					groups = {
						objective(1, {	-- 0/1 The Heart of the Mountain
							providers = {
								{ "i", 11309 },	-- The Heart of the Mountain
								{ "o", 165554 },	-- Heart of the Mountain
							},
							description = "This spawns after defeating Watchman Doomgrip.",
						}),
					},
				}),
				q(7201, {	-- The Last Element
					sourceQuest = 3906,	-- Disharmony of Flame
					qg = 9078,	-- Shadowmage Vivian Lagrave <Kargath Expeditionary Force>
					coord = { 2.9, 47.76, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- 0/10 Essence of the Elements
							provider = { "i", 11129 },	-- Essence of the Elements
						}),
						i(12038),	-- Lagrave's Seal
					},
				}),
				q(4201, {	-- The Love Potion
					qg = 9500,	-- Mistress Nagmara
					timeline = { REMOVED_4_0_3 },
					maps = { AZSHARA, UNGORO_CRATER },
					lvl = 50,
					groups = {
						objective(1, {	-- 0/4 Gromsblood
							provider = { "i", 8846 },	-- Gromsblood
						}),
						objective(2, {	-- 0/10 Giant Silver Vein
							provider = { "i", 11405 },	-- Giant Silver Vein
							coord = { 68.0, 17.0, AZSHARA },
							crs = {
								6146,	-- Cliff Breaker
								6147,	-- Cliff Thunderer
								6148,	-- Cliff Walker
							},
						}),
						objective(3, {	-- 0/1 Nagmara's Filled Vial
							providers = {
								{ "i", 11413 },	-- Nagmara's Filled Vial
								{ "i", 11412 },	-- Nagmara's Vial
							},
							coord = { 31.0, 49.0, UNGORO_CRATER },
						}),
						i(11962),	-- Manacle Cuffs
						i(11866),	-- Nagmara's Whipping Belt
					},
				}),
				q(4004, {	-- The Princess Saved?
					sourceQuest = 4003,	-- The Royal Rescue
					qg = 8929,	-- Princess Moira Bronzebeard <Princess of Ironforge>
					timeline = { REMOVED_4_0_3 },
					maps = { ORGRIMMAR },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						i(12545),	-- Eye of Orgrimmar
						i(12544),	-- Thrall's Resolve
					},
				}),
				q(4363, {	-- The Princess's Surprise
					sourceQuest = 4362,	-- The Fate of the Kingdom
					qg = 8929,	-- Princess Moira Bronzebeard <Princess of Ironforge>
					timeline = { REMOVED_4_0_3 },
					maps = { IRONFORGE },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						i(12548),	-- Magni's Will
						i(12543),	-- Songstone of Ironforge
					},
				}),
				q(28398, {	-- The Pyromancer's Grimoire (A)
					sourceQuest = 28263,	-- Meet with Maginor Dumas / Meet with Frazzle Frostfingers [SL+]
					qgs = {
						-- #if AFTER SL
						164955,	-- Frazzle Frostfingers
						-- #else
						331,	-- Maginor Dumas
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 80.0, 69.6, STORMWIND_CITY },
						-- #else
						{ 49.2, 87.6, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					classes = { MAGE },
					groups = {
						objective(1, {	-- 0/6 Twilight Emissary slain
							provider = { "n", 8913 },	-- Twilight Emissary
						}),
						objective(2, {	-- 0/1 Loregrain's Grimoire
							provider = { "i", 64305 },	-- Loregrain's Grimoire
							cr = 9024,	-- Pyromancer Loregrain
						}),
						i(65620),	-- Hood of the Royal Wizard
					},
				}),
				q(28458, {	-- The Pyromancer's Grimoire (H)
					sourceQuest = 28300,	-- Meet with Ureda / Meet with Feenix Arcshine [SL+]
					qgs = {
						-- #if AFTER SL
						168626,	-- Feenix Arcshine
						-- #else
						47246,	-- Ureda
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 74.6, 43.5, ORGRIMMAR },
						-- #else
						{ 48.4, 62.6, ORGRIMMAR },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { MAGE },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/6 Twilight Emissary slain
							provider = { "n", 8913 },	-- Twilight Emissary
						}),
						objective(2, {	-- 0/1 Loregrain's Grimoire
							provider = { "i", 64305 },	-- Loregrain's Grimoire
							cr = 9024,	-- Pyromancer Loregrain
						}),
						i(65626),	-- Hood of the Arcane Path
					},
				}),
				q(4061, {	-- The Rise of the Machines (1/3)
					qg = 9079,	-- Hierophant Theodora Mulvadania <Kargath Expeditionary Force>
					coord = { 3.02, 47.81, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					maps = { BURNING_STEPPES },
					races = HORDE_ONLY,
					lvl = 52,
					groups = {
						objective(1, {	-- 0/10 Fractured Elemental Shard
							provider = { "i", 11266 },	-- Fractured Elemental Shard
							crs = {
								7032,	-- Greater Obsidian Elemental
								8981,	-- Malfunctioning Reaver
								7039,	-- War Reaver
							},
						}),
					},
				}),
				q(4062, {	-- The Rise of the Machines (2/3)
					sourceQuest = 4061,	-- The Rise of the Machines (1/3)
					qg = 9079,	-- Hierophant Theodora Mulvadania <Kargath Expeditionary Force>
					qi = 11267,	-- Elemental Shard Sample
					coord = { 3.02, 47.81, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 52,
				}),
				q(4063, {	-- The Rise of the Machines (3/3)
					sourceQuest = 4062,	-- The Rise of the Machines (2/3)
					qg = 2921,	-- Lotwil Veriatus
					coord = { 25.95, 44.87, BADLANDS },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 52,
					groups = {
						objective(1, {	-- 0/1 Head of Argelmach
							provider = { "i", 11268 },	-- Head of Argelmach
						}),
						objective(2, {	-- 0/10 Intact Elemental Core
							provider = { "i", 11269 },	-- Intact Elemental Core
							crs = {
								8905,	-- Warbringer Construct
								8906,	-- Ragereaver Golem
								8907,	-- Wrath Hammer Construct
								8908,	-- Molten War Golem
							},
						}),
						i(12110),	-- Raincaster Drape
						i(12109),	-- Azure Moon Amice
						i(12111),	-- Lavaplate Gauntlets
						i(12108),	-- Basaltscale Armor
					},
				}),
				q(4003, {	-- The Royal Rescue
					sourceQuest = 4002,	-- The Eastern Kingdoms
					qg = 4949,	-- Thrall <Warchief>
					coord = { 31.61, 37.83, ORGRIMMAR },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- 0/1 Emperor Dagran Thaurissan slain
							provider = { "n", 9019 },	-- Emperor Dagran Thaurissan
						}),
					},
				}),
				q(3702, {	-- The Smoldering Ruins of Thaurissan (1/2)
					qg = 8879,	-- Royal Historian Archesonus
					coord = { 38.37, 55.31, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- Story of Thaurissan
							provider = { "n", 8879 },	-- Royal Historian Archesonus
						}),
					},
				}),
				q(3701, {	-- The Smoldering Ruins of Thaurissan (2/2)
					sourceQuest = 3702,	-- The Smoldering Ruins of Thaurissan (1/2)
					qg = 8879,	-- Royal Historian Archesonus
					coord = { 38.37, 55.31, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					maps = { BURNING_STEPPES },
					races = ALLIANCE_ONLY,
					lvl = 50,
					groups = {
						objective(1, {	-- 0/12 Information Recovered
							provider = { "o", 153556 },	-- Thaurissan Relic
						}),
						i(12102),	-- Ring of the Aristocrat
					},
				}),
				q(4083, {	-- The Spectral Chalice
					description = "If you are a miner with 230 skill, speak with Gloom'rel to have him summon the Spectral Chalice.\n\nAfter you deposit the required items, speak to Gloom'rel again to learn how to smelt Dark Iron Ore.",
					provider = { "o", 164869 },	-- Spectral Chalice
					requireSkill = MINING,
					cr = 9037,	-- Gloom'rel
					lvl = 40,
					groups = {
						objective(1, {	-- 0/2 Star Ruby
							cost = {{ "i", 7910, 2 }},	-- 2x Star Ruby
						}),
						objective(2, {	-- 0/20 Gold Bar
							cost = {{ "i", 3577, 20 }},	-- 20x Gold Bar
						}),
						objective(3, {	-- 0/10 Truesilver Bar
							cost = {{ "i", 6037, 10 }},	-- 10x Truesilver Bar
						}),
						r(14891),	-- Smelt Dark Iron
					},
				}),
				q(4183, {	-- The True Masters (1/6)
					sourceQuest = 4182,	-- Dragonkin Menace
					qg = 9562,	-- Helendis Riverhorn
					qi = 11366,	-- Helendis Riverhorn's Letter
					coord = { 85.8, 69.0, BURNING_STEPPES },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
				}),
				q(4184, {	-- The True Masters (2/6)
					sourceQuest = 4183,	-- The True Masters (1/6)
					qg = 344,	-- Magistrate Solomon
					qi = 11367,	-- Solomon's Plea to Bolvar
					coord = { 30.0, 44.5, REDRIDGE_MOUNTAINS },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
				}),
				q(4185, {	-- The True Masters (3/6)
					sourceQuest = 4184,	-- The True Masters (2/6)
					qg = 1748,	-- Highlord Bolvar Fordragon
					coord = { 78.2, 18.1, STORMWIND_CITY },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- Advice from Lady Prestor
							provider = { "n", 1749 },	-- Lady Katrana Prestor
						}),
					},
				}),
				q(4186, {	-- The True Masters (4/6)
					sourceQuest = 4185,	-- The True Masters (3/6)
					qg = 1748,	-- Highlord Bolvar Fordragon
					qi = 11368,	-- Bolvar's Decree
					coord = { 78.2, 18.1, STORMWIND_CITY },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
				}),
				q(4223, {	-- The True Masters (5/6)
					sourceQuest = 4186,	-- The True Masters (4/6)
					qg = 344,	-- Magistrate Solomon
					coord = { 30.0, 44.5, REDRIDGE_MOUNTAINS },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
				}),
				q(4224, {	-- The True Masters (6/6)
					sourceQuest = 4223,	-- The True Masters (5/6)
					qg = 9560,	-- Marshal Maxwell
					coord = { 84.74, 69.02, BURNING_STEPPES },
					timeline = { REMOVED_3_0_2 },
					races = ALLIANCE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- Ragged John's Story
							provider = { "n", 9563 },	-- Ragged John
							coord = { 65.0, 23.8, BURNING_STEPPES },
						}),
					},
				}),
				q(4133, {	-- Vivian Lagrave
					qg = 5204,	-- Apothecary Zinge <Royal Apothecary Society>
					coord = { 50.1, 68.0, UNDERCITY },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					isBreadcrumb = true,
					lvl = 50,
				}),
				q(28405, {	-- Weapons of Darkness (A)
					sourceQuest = 28268,	-- Meet with Lord Grayson Shadowbreaker
					qgs = {
						-- #if AFTER SL
						164952,	-- Ezul'aan <Paladin Trainer>
						-- #else
						928,	-- Lord Grayson Shadowbreaker
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 79.2, 69.6, STORMWIND_CITY },
						-- #else
						{ 52.6, 45.0, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { PALADIN },
					races = ALLIANCE_ONLY,
					groups = {
						objective(2, {	-- 0/5 Elemental-Imbued Weapon
							provider = { "i", 64313 },	-- Elemental-Imbued Weapon
						}),
						i(65623),	-- Helm of the Order
						i(65641),	-- Faceguard of the Order
						i(65646),	-- Headguard of the Order
					},
				}),
				q(28466, {	-- Weapons of Darkness (Tauren)
					sourceQuest = 28302,	-- Meet with Sunwalker Atohmo / Meet with Avaros Dawnglaive [SL+]
					qg = 44725,	-- Sunwalker Atohmo
					coord = { 45.2, 53.4, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { PALADIN },
					races = { TAUREN },
					groups = {
						objective(2, {	-- 0/5 Elemental-Imbued Weapon
							provider = { "i", 64313 },	-- Elemental-Imbued Weapon
						}),
						i(65631),	-- Helm of the Sunwalker
						i(65644),	-- Faceguard of the Sunwalker
						i(65647),	-- Headguard of the Sunwalker
						-- You get these when completing the quest
						i(141976, {	-- Headguard of the Order
							description = "May need to re-login to the game to properly trigger this collected from Blizzard.",
							timeline = { ADDED_7_0_3 },
						}),
						i(141977, {	-- Faceguard of the Order
							description = "May need to re-login to the game to properly trigger this collected from Blizzard.",
							timeline = { ADDED_7_0_3 },
						}),
						i(141978, {	-- Helm of the Order
							description = "May need to re-login to the game to properly trigger this collected from Blizzard.",
							timeline = { ADDED_7_0_3 },
						}),
					},
				}),
				q(28473, {	-- Weapons of Darkness (Blood Elf)
					sourceQuest = 28303,	-- Meet with Master Pyreanor / Meet With Avaros Dawnglaive [SL+]
					qgs = {
						23128,	-- Master Pyreanor
						-- #if AFTER SL
						168597,	-- Avaros Dawnglaive <Paladin Trainer>
						-- #endif
					},
					coord = { 49.2, 71.2, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { PALADIN },
					races = { BLOODELF },
					groups = {
						objective(2, {	-- 0/5 Elemental-Imbued Weapon
							provider = { "i", 64313 },	-- Elemental-Imbued Weapon
						}),
						i(65632),	-- Helm of the Order
						i(65645),	-- Faceguard of the Order
						i(65648),	-- Headguard of the Order
						i(25549),	-- Blood Knight Tabard
					},
				}),
				q(3982, {	-- What Is Going On? (1/2)
					sourceQuest = 3981,	-- Commander Gor'shak
					qg = 9020,	-- Commander Gor'shak <Kargath Expeditionary Force>
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- Survive the Onslaught
							provider = { "n", 9020 },	-- Commander Gor'shak <Kargath Expeditionary Force>
						}),
					},
				}),
				q(4001, {	-- What Is Going On? (2/2)
					sourceQuest = 3982,	-- What Is Going On? (1/2)
					qg = 9020,	-- Commander Gor'shak <Kargath Expeditionary Force>
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 48,
					groups = {
						objective(1, {	-- Information Gathered from Kharan
							provider = { "n", 9021 },	-- Kharan Mighthammer
						}),
					},
				}),
				q(4324, {	-- Yuka Screwspigot
					qg = 9706,	-- Yorba Screwspigot
					coord = { 67.0, 24.0, TANARIS },
					timeline = { REMOVED_4_0_3 },
					isBreadcrumb = true,
					lvl = 48,
				}),
				q(28393, {	-- A Dangerous Alliance [A]
					sourceQuest = 28258,	-- Meet with Ander Germaine / Meet with Signilda Hardforge / [SL+]
					qgs = {
						-- #if BEFORE SL
						914,	-- Ander Germaine
						-- #else
						164939,	-- Signilda Hardforge <Warrior Trainer>
						-- #endif
					},
					coords = {
						-- #if AFTER SL
						{ 80.3, 70.4, STORMWIND_CITY },
						-- #else
						{ 79.4, 69.0, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { WARRIOR },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(50, 50, 20),
					groups = {
						objective(1, {	-- 0/6 Fireguard Destroyer slain
							provider = { "n", 8911 },	-- Fireguard Destroyer
						}),
						objective(2, {	-- 0/1 General's Attack Plans
							provider = { "i", 64302 },	-- General's Attack Plans
							cr = 9033,	-- General Angerforge
						}),
						i(65618),	-- Faceguard of the Crown
						i(65639),	-- Headguard of the Crown
					},
				}),
				q(28457, {	-- A Dangerous Alliance [H]
					sourceQuest = 28290,	-- Meet with Grezz Ragefist (Cata+) / Meet with Gormok Ogrefist (SL+)
					qg = 168596,	-- Gormok Ogrefist
					coord = { 73.6, 45.6, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { WARRIOR },
					races = HORDE_ONLY,
					lvl = lvlsquish(50, 50, 20),
					groups = {
						objective(1, {	-- 0/6 Fireguard Destroyer slain
							provider = { "n", 8911 },	-- Fireguard Destroyer
						}),
						objective(2, {	-- 0/1 General's Attack Plans
							provider = { "i", 64302 },	-- General's Attack Plans
							cr = 9033,	-- General Angerforge
						}),
						i(65625),	-- Faceguard of the Horde
						i(65642),	-- Headguard of the Horde
					},
				}),
				-- #if AFTER SL
				q(28304, {	-- Journey to Orgrimmar [Undead] (SL+) / Meet with Dark Cleric Cecille (Cata+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { UNDEAD },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28307, {	-- Journey to Orgrimmar [Blood Elf] (SL+) / Meet with Tyelis (Cata+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { BLOODELF },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28308, {	-- Journey to Orgrimmar [Tauren] (SL+) / Meet with Seer Liwatha (Cata+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { TAUREN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28309, {	-- Journey to Orgrimmar [Troll] (SL+) / Meet with Shadow-Walker Zuru (Cata+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { TROLL },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28323, {	-- Journey to Orgrimmar [Goblin] (SL+) / Meet with Brother Silverhallow (Cata+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { GOBLIN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28323, {	-- Meet with Brother Silverhallow (Cata+) / Journey to Orgrimmar [Goblin] (SL+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { GOBLIN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28304, {	-- Meet with Dark Cleric Cecille (Cata+) / Journey to Orgrimmar [Goblin] (SL+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { UNDEAD },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28298, {	-- Meet with Gordul (Cata+) / Meet with Thega Graveblade (SL+)
					qgs = {
						16684,	-- Zelanis <Rogue Trainer>
						4584,	-- Gregory Charles <Rogue Trainer>
					},
					coords = {
						{ 79.4, 52.0, SILVERMOON_CITY },
						{ 84.6, 73.2, UNDERCITY },	-- Gregory Charles (Undercity)
					},
					timeline = { ADDED_4_0_3 },
					classes = { ROGUE },
					races = HORDE_ONLY,
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if AFTER SL
				q(28290, {	-- Meet with Gormok Ogrefist (SL+) / Meet with Grezz Ragefist (Cata+)
					qgs = {
						43009,	-- Alsudar the Bastion
						3042,	-- Sark Ragetotem
						4593,	-- Christoph Walker
					},
					coords = {
						{ 81.0, 37.8, SILVERMOON_CITY },	-- Alsudar the Bastion
						{ 57.2, 89.0, THUNDER_BLUFF },	-- Sark Ragetotem
						{ 47.2, 15.2, UNDERCITY },	-- Christoph Walker
					},
					timeline = { ADDED_4_0_3 },
					classes = { WARRIOR },
					races = HORDE_ONLY,
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28290, {	-- Meet with Grezz Ragefist (Cata+) / Meet with Gormok Ogrefist (SL+)
					qgs = {
						43009,	-- Alsudar the Bastion
						3042,	-- Sark Ragetotem
						4593,	-- Christoph Walker
					},
					coords = {
						{ 81.0, 37.8, SILVERMOON_CITY },	-- Alsudar the Bastion
						{ 57.2, 89.0, THUNDER_BLUFF },	-- Sark Ragetotem
						{ 47.2, 15.2, UNDERCITY },	-- Christoph Walker
					},
					timeline = { ADDED_4_0_3 },
					classes = { WARRIOR },
					races = HORDE_ONLY,
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28308, {	-- Meet with Seer Liwatha (Cata+) / Journey to Orgrimmar [Tauren] (SL+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { TAUREN },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				q(28309, {	-- Meet with Shadow-Walker Zuru (Cata+) / Journey to Orgrimmar [Troll] (SL+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { TROLL },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if AFTER SL
				q(28298, {	-- Meet with Thega Graveblade (SL+) / Meet with Gordul (Cata+)
					qgs = {
						16684,	-- Zelanis <Rogue Trainer>
						4584,	-- Gregory Charles <Rogue Trainer>
					},
					coords = {
						{ 79.4, 52.0, SILVERMOON_CITY },
						{ 84.6, 73.2, UNDERCITY },	-- Gregory Charles (Undercity)
					},
					timeline = { ADDED_4_0_3 },
					classes = { ROGUE },
					races = HORDE_ONLY,
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif
				-- #if BEFORE SL
				q(28307, {	-- Meet with Tyelis (Cata+) / Journey to Orgrimmar [Blood Elf] (SL+)
					qgs = {
						16658,	-- Aldrae <Priest Trainer>
						3045,	-- Malakai Cross <Priest Trainer>
						43870,	-- Seer Beryl <Priest Trainer>
						4606,	-- Aelthalyste <Priest Trainer>
					},
					coords = {
						{ 53.2, 26.6, SILVERMOON_CITY },	-- Aldrae <Priest Trainer>
						{ 24.8, 22.4, THUNDER_BLUFF },	-- Malakai Cross <Priest Trainer>
						{ 75.4, 28.0, THUNDER_BLUFF },	-- Seer Beryl <Priest Trainer>
						{ 49.3, 17.1, UNDERCITY },	-- Aelthalyste <Priest Trainer>
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { BLOODELF },
					isBreadcrumb = true,
					lvl = lvlsquish(50, 50, 20),
				}),
				-- #endif

				q(28475, {	-- Twilight Scheming [Blood Elf]
					sourceQuest = 28307,	-- Meet with Tyelis (Cata+) / Journey to Orgrimmar [Blood Elf] (SL+)
					qg = 45337,	-- Tyelis
					coord = { 49.0, 71.0, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { BLOODELF },
					lvl = lvlsquish(50, 50, 20),
					qi = 63428,	-- Glowing Torch (PQI!)
					groups = {
						objective(1, {	-- 0/8 Copies of The Twilight Creed burned
							provider = { "o", 207088 },	-- The Twilight Creed
						}),
						i(65634),	-- Crown of the Sunchaser
					},
				}),
				q(28478, {	-- Twilight Scheming [Goblin]
					sourceQuest = 28323,	-- Meet with Brother Silverhallow (Cata+) / Journey to Orgrimmar [Goblin] (SL+)
					qg = 45347,	-- Brother Silverhallow
					coord = { 37.8, 87.4, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { GOBLIN },
					lvl = lvlsquish(50, 50, 20),
					qi = 63428,	-- Glowing Torch (PQI!)
					groups = {
						objective(1, {	-- 0/8 Copies of The Twilight Creed burned
							provider = { "o", 207088 },	-- The Twilight Creed
						}),
						i(65637),	-- Crown of Golden Worship
					},
				}),
				q(28474, {	-- Twilight Scheming [Undead]
					sourceQuest = 28304,	-- Meet with Dark Cleric Cecille (Cata+) / Journey to Orgrimmar [Goblin] (SL+)
					qg = 45339,	-- Dark Cleric Cecille
					coord = { 48.2, 72.8, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { UNDEAD },
					lvl = lvlsquish(50, 50, 20),
					qi = 63428,	-- Glowing Torch (PQI!)
					groups = {
						objective(1, {	-- 0/8 Copies of The Twilight Creed burned
							provider = { "o", 207088 },	-- The Twilight Creed
						}),
						i(65633),	-- Crown of Forsaken Faith
					},
				}),
				q(28476, {	-- Twilight Scheming [Tauren]
					sourceQuest = 28308,	-- Meet with Seer Liwatha (Cata+) / Journey to Orgrimmar [Tauren] (SL+)
					qg = 44735,	-- Seer Liwatha
					coord = { 45.4, 53.4, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { TAUREN },
					lvl = lvlsquish(50, 50, 20),
					qi = 63428,	-- Glowing Torch (PQI!)
					groups = {
						objective(1, {	-- 0/8 Copies of The Twilight Creed burned
							provider = { "o", 207088 },	-- The Twilight Creed
						}),
						i(65635),	-- Crown of the Earthmother
						-- You get these when completing the quest
						i(141979),	-- Crown of the Hallowed
						i(141980),	-- Crown of the Hallowed
						i(141981),	-- Crown of the Hallowed
						i(141982),	-- Crown of the Hallowed
					},
				}),
				q(28477, {	-- Twilight Scheming [Troll]
					sourceQuest = 28309,	-- Meet with Shadow-Walker Zuru (Cata+) / Journey to Orgrimmar [Troll] (SL+)
					qg = 45137,	-- Shadow-Walker Zuru
					coord = { 35.4, 69.2, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = { TROLL },
					lvl = lvlsquish(50, 50, 20),
					qi = 63428,	-- Glowing Torch (PQI!)
					groups = {
						objective(1, {	-- 0/8 Copies of The Twilight Creed burned
							provider = { "o", 207088 },	-- The Twilight Creed
						}),
						i(65636),	-- Crown of the Shadow-Walker
					},
				}),
				q(28328, {	-- Twilight Scheming [Alliance]
					sourceQuest = 28285,	-- Meet with High Priestess Laurena / Meet with Patrice Lancaster [SL+]
					providers = {
						-- #if ANYCLASSIC
						{ "n", 376 },	-- High Priestess Laurena
						-- #else
						{"n", 164949 },	-- Patrice Lancaster
						-- #endif
					},
					coords = {
						-- #if ANYCLASSIC
						{ 49.6, 44.8, STORMWIND_CITY },
						-- #else
						{ 78.9, 69.8, STORMWIND_CITY },
						-- #endif
					},
					timeline = { ADDED_4_0_3 },
					classes = { PRIEST },
					races = ALLIANCE_ONLY,
					qi = 63428,	-- Glowing Torch (PQI!)
					groups = {
						objective(1, {	-- 0/8 Copies of The Twilight Creed burned
							provider = { "o", 207088 },	-- The Twilight Creed
						}),
						i(65616),	-- Crown of the Hallowed
						-- you are supposed to get these when doing the quest, but i completed it on 2 characters and haven't received them :) possible unknown race requirement?
						-- Crieve note: The following items are still sourceless on WoWHead, so it's quite possible the intent was to make versions for Allied Races, but Blizzard realized that'd be dumb and smacked the intern that was doing the dumb.
						-- i(141979),	-- Crown of the Hallowed
						-- i(141980),	-- Crown of the Hallowed
						-- i(141981),	-- Crown of the Hallowed
						-- i(141982),	-- Crown of the Hallowed
					},
				}),

				q(27569, {	-- Dark Iron Tacticians
					sourceQuest = 27568,	-- Infilitrating Shadowforge City [Alliance]
					qg = 45894,	-- Prospector Seymour
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 General Angerforge slain
							provider = { "n", 9033 },	-- General Angerforge
						}),
						objective(2, {	-- 0/1 Golem Lord Argelmach slain
							provider = { "n", 8983 },	-- Golem Lord Argelmach
						}),
					},
				}),
				q(27568, {	-- Infiltrating Shadowforge City [Alliance]
					qg = 45891,	-- Oralius
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
				}),
				q(27582, {	-- Infiltrating Shadowforge City [Horde]
					qg = 45839,	-- Galamav the Marksman
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
				}),
				q(27565, {	-- Into the Prison [Alliance]
					qg = 45892,	-- Jalinda Sprig
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
				}),
				q(27579, {	-- Into the Prison [Horde]
					qg = 45821,	-- Thal'trak Proudtusk
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
				}),
				q(27585, {	-- The 109th Division
					sourceQuest = 27582,	-- Infiltrating Shadowforge City [Horde]
					qg = 45820,	-- Razal'blade
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 General Angerforge slain
							provider = { "n", 9033 },	-- General Angerforge
						}),
						objective(2, {	-- 0/1 Golem Lord Argelmach slain
							provider = { "n", 8983 },	-- Golem Lord Argelmach
						}),
					},
				}),
				q(27596, {	-- The Heart of the Mountain
					qg = 45850,	-- Maxwort Uberglint
					timeline = { ADDED_4_0_3 },
					groups = {
						objective(1, {	-- 0/1 The Heart of the Mountain
							provider = { "i", 11309 },	-- The Heart of the Mountain
						}),
					},
				}),
				q(27603, {	-- The Sealed Gate
					qg = 45849,	-- Tinkee Steamboil
					timeline = { ADDED_4_0_3 },
					groups = {
						objective(1, {	-- 0/1 Bael'Gar slain
							provider = { "n", 9016 },	-- Bael'Gar
						}),
					},
				}),
				q(27567, {	-- Twilight?! No! [Alliance]
					sourceQuest = 27565,	-- Into the Prison [Alliance]
					qg = 45898,	-- Kevin Dawson
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 High Interrogator Gerstahn slain
							provider = { "n", 9018 },	-- High Interrogator Gerstahn <Twilight's Hammer Interrogator>
						}),
					},
				}),
				q(27581, {	-- Twilight?! No! [Horde]
					sourceQuest = 27579,	-- Into the Prison [Horde]
					qg = 45818,	-- Lexlort
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 High Interrogator Gerstahn slain
							provider = { "n", 9018 },	-- High Interrogator Gerstahn <Twilight's Hammer Interrogator>
						}),
					},
				}),
				q(27578, {	-- Morgan's Fruition
					sourceQuest = 27573,	-- The Dark Iron Pact [Alliance]
					qg = 45890,	-- Marshal Maxwell
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Emperor Dagran Thaurissan slain
							provider = { "n", 9019 },	-- Emperor Dagran Thaurissan
						}),
						i(65956),	-- Maxwell's Cloak
						i(65932),	-- Thaurissan's Breastplate
						i(65980),	-- Dark Iron Band
					},
				}),
				q(27593, {	-- Rebirth of the K.E.F
					sourceQuest = 27591,	-- The Dark Iron Pact [Horde]
					qg = 45840,	-- Warlord Goretooth
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Emperor Dagran Thaurissan slain
							provider = { "n", 9019 },	-- Emperor Dagran Thaurissan
						}),
						i(68054),	-- Dark Iron Band
						i(68052),	-- Kargath Cloak
						i(68053),	-- Thaurissan's Breastplate
					},
				}),
				q(27573, {	-- The Dark Iron Pact [Alliance]
					sourceQuest = 27571,	-- The Grim Guzzler [Alliance]
					qg = 45899,	-- Mountaineer Orfus
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Ambassador Flamelash slain
							provider = { "n", 9156 },	-- Ambassador Flamelash
						}),
						objective(2, {	-- 0/1 Doom'rel slain
							provider = { "n", 9039 },	-- Doom'rel
						}),
					},
				}),
				q(27591, {	-- The Dark Iron Pact [Horde]
					sourceQuest = 27589,	-- The Grim Guzzler [Horde]
					qg = 45824,	-- Thunderheart
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Ambassador Flamelash slain
							provider = { "n", 9156 },	-- Ambassador Flamelash
						}),
						objective(2, {	-- 0/1 Doom'rel slain
							provider = { "n", 9039 },	-- Doom'rel
						}),
					},
				}),
				q(27571, {	-- The Grim Guzzler [Alliance]
					sourceQuest = 27569,	-- Dark Iron Tacticians
					qg = 45888,	-- Mayara Brightwing
					timeline = { ADDED_4_0_3 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Hurley Blackbreath slain
							provider = { "n", 9537 },	-- Hurley Blackbreath
						}),
						objective(2, {	-- 0/1 Plugger Spazzring slain
							provider = { "n", 9499 },	-- Plugger Spazzring
						}),
						objective(3, {	-- 0/1 Ribbly Screwspigot slain
							provider = { "n", 9543 },	-- Ribbly Screwspigot
						}),
					},
				}),
				q(27589, {	-- The Grim Guzzler [Horde]
					sourceQuest = 27585,	-- The 109th Division
					qg = 45817,	-- Hierophant Theodora Mulvadania
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Hurley Blackbreath slain
							provider = { "n", 9537 },	-- Hurley Blackbreath
						}),
						objective(2, {	-- 0/1 Plugger Spazzring slain
							provider = { "n", 9499 },	-- Plugger Spazzring
						}),
						objective(3, {	-- 0/1 Ribbly Screwspigot slain
							provider = { "n", 9543 },	-- Ribbly Screwspigot
						}),
					},
				}),
			}),
			n(TREASURES, {
				i(11614, {	-- Plans: Dark Iron Mail (RECIPE!)
					description = "|cFFFFD700Plans: Dark Iron Mail|r can spawn in one of four spots.\n\n|cFFFFFFFFLocation 1:|r Located in the |cFFFFD700West Garrison|r. After going up the ramp from where |cFFFFD700General Angerforge|r is located on your left are some tables. It will be located in the back corner where the Fireguard Destroyer is and two tables in front of it. This table is close to the table that has vases on it that is near the keg.\n\n|cFFFFFFFFLocation 2:|r In |cFFFFD700Golem Lord Argelmach's|r room. When you walk into the room it will be in the back left corner where in between barrels. There will be two barrels to the left and one barrel to the right of it.\n\n|cFFFFFFFFLocation 3:|r In |cFFFFD700The Manufactory|r, on a bench.\n\n|cFFFFFFFFLocation 4:|r After leaving the room with |cFFFFD700Ambassador Flamelash|r you will cross a bridge that leads into the |cFFFFD700Mold Foundry|r. Once you enter the room you will continue straight until you see the ramp. Instead of going down the ramp you will jump off the ledge to the right of the ramp. After landing on the ground you will see the plans located here.",
					provider = { "o", 173232 },	-- Blacksmithing Plans
				}),
				i(11615, {	-- Plans: Dark Iron Shoulders (RECIPE!)
					description = "|cFFFFD700Plans: Dark Iron Shoulders|r spawn in one of two spots.\n\n|cFFFFFFFFLocation 1:|r In |cFFFFD700General Angerforge's|r room. They are sitting on the bottom shelf next to the floating crystal.\n\n|cFFFFFFFFLocation 2:|r On the ground in the |cFFFFD700Detention Block|r. After passing Lexlort you will continue down into the room. When you come across the first split into two rooms you will enter the room on the left. They will be located on the seat behind the bench which is located next to the 3 red jugs.",
					provider = { "o", 173232 },	-- Blacksmithing Plans
				}),
				i(18235, {	-- Schematic: Field Repair Bot 74A (RECIPE!)
					description = "On the floor next to Golem Lord Argelmach.",
					provider = { "o", 179552 },	-- Schematic: Field Repair Bot 74A
				}),
			}),
			n(VENDORS, {
				n(12944, bubbleDownClassicRep(FACTION_THORIUM_BROTHERHOOD, {	-- Lokhtos Darkbargainer <The Thorium Brotherhood>
					{	-- Neutral
						i(18628, {	-- Thorium Brotherhood Contract
							description = "With a Sulfuron Ingot in your bags, speak with Lokhtos and click on the new chat option to obtain a Thorium Brotherhood Contract.",
							cost = { { "i", 17203, 1 } },	-- Sulfuron Ingot
							lvl = lvlsquish(60, 60, 20),
						}),
					},
					{	-- Friendly
						applyclassicphase(PHASE_THREE_ENCHANTS, i(19444)),	-- Formula: Enchant Weapon - Strength (RECIPE!)
						i(17022),	-- Pattern: Corehound Boots (RECIPE!)
						i(17018),	-- Pattern: Flarecore Gloves (RECIPE!)
						i(17023),	-- Pattern: Molten Helm (RECIPE!)
						i(17051),	-- Plans: Dark Iron Bracers (RECIPE!)
						applyclassicphase(PHASE_FIVE, i(20761)),	-- Recipe: Transmute Elemental Fire (RECIPE!)
					},
					{	-- Honored
						applyclassicphase(PHASE_THREE_ENCHANTS, i(19448)),	-- Formula: Enchant Weapon - Mighty Versatility / CLASSIC: Formula: Enchant Weapon - Mighty Spirit (RECIPE!)
						i(17025),	-- Pattern: Black Dragonscale Boots (RECIPE!)
						i(17017),	-- Pattern: Flarecore Mantle (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19219)),	-- Pattern: Flarecore Robe (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19330)),	-- Pattern: Lava Belt (RECIPE!)
						i(17060),	-- Plans: Dark Iron Destroyer (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19206)),	-- Plans: Dark Iron Helm (RECIPE!)
						i(17059),	-- Plans: Dark Iron Reaver (RECIPE!)
						i(17049),	-- Plans: Fiery Chain Girdle (RECIPE!)

					},
					{	-- Revered
						applyclassicphase(PHASE_THREE_ENCHANTS, i(19449)),	-- Formula: Enchant Weapon - Mighty Intellect (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19331)),	-- Pattern: Chromatic Gauntlets (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19332)),	-- Pattern: Corehound Belt (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19220)),	-- Pattern: Flarecore Leggings (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19333)),	-- Pattern: Molten Belt (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19208)),	-- Plans: Black Amnesty (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19209)),	-- Plans: Blackfury (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19207)),	-- Plans: Dark Iron Gauntlets (RECIPE!)
						i(17052),	-- Plans: Dark Iron Leggings (RECIPE!)
						i(17053),	-- Plans: Fiery Chain Shoulders (RECIPE!)
					},
					{	-- Exalted
						applyclassicphase(PHASE_THREE_RECIPES, i(19211)),	-- Plans: Blackguard (RECIPE!)
						applyclassicphase(PHASE_FOUR_DARKIRON_RECIPES,  i(20040)),	-- Plans: Dark Iron Boots (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19210)),	-- Plans: Ebon Hand (RECIPE!)
						applyclassicphase(PHASE_THREE_RECIPES, i(19212)),	-- Plans: Nightfall (RECIPE!)
					},
				})),
				n(9499, {	-- Plugger Spazzring
					i(15759),	-- Pattern: Black Dragonscale Breastplate (RECIPE!)
					i(13483),	-- Recipe: Transmute Fire to Earth (RECIPE!)
					i(11325),	-- Dark Iron Ale Mug
				}),
				n(45843, {	-- Yuka Screwspigot <Engineering Supplies>
					timeline = { ADDED_4_0_1 },
					groups = {
						i(10602),	-- Schematic: Deadly Scope (RECIPE!)
					},
				}),
			}),
			n(ZONE_DROPS, {
				i(11468),	-- Dark Iron Fanny Pack
				i(18945),	-- Dark Iron Residue
				applyclassicphase(PHASE_FIVE, i(22528)),	-- Dark Iron Scraps
				i(11129),	-- Essence of the Elements
				i(11269, {	-- Intact Elemental Core
					crs = {
						8908,	-- Molten War Golem
						8906,	-- Ragereaver Golem
						8905,	-- Warbringer Construct
						8907,	-- Wrath Hammer Construct
					},
				}),
				i(15781, {	-- Pattern: Black Dragonscale Leggings (RECIPE!)
					cr = 8903,	-- Anvilrage Captain
				}),
				i(15770, {	-- Pattern: Black Dragonscale Shoulders (RECIPE!)
					cr = 8898,	-- Anvilrage Marshal
				}),
				i(11611, {	-- Plans: Dark Iron Sunderer (RECIPE!)
					crs = {
						9554,	-- Hammered Patron
						10043,	-- Ribbly's Crony
					},
				}),
				i(16049, {	-- Schematic: Dark Iron Bomb (RECIPE!)
					cr = 8920,	-- Weapon Technician
				}),
				i(16048, {	-- Schematic: Dark Iron Rifle (RECIPE!)
					cr = 8897,	-- Doomforge Craftsman
				}),
				i(18654, {	-- Schematic: Gnomish Alarm-o-Bot (RECIPE!)
					cr = 8920,	-- Weapon Technician
				}),
				i(16053, {	-- Schematic: Master Engineer's Goggles
					-- #if AFTER 2.0.1
					description = "This is now learned from the trainer.",
					-- #endif
					timeline = { REMOVED_2_0_1 },
					cr = 8900,	-- Doomforge Arcanasmith
				}),
				i(18661, {	-- Schematic: World Enlarger (RECIPE!)
					cr = 8920,	-- Weapon Technician
				}),
				i(12546),	-- Aristocratic Cuffs
				i(12555),	-- Battlechaser's Greaves
				i(12552),	-- Blisterbane Wrap
				i(12549),	-- Braincage
				i(12535),	-- Doomforged Straightedge
				i(12542),	-- Funeral Pyre Vestment
				i(12547),	-- Mar Alom's Grip
				i(11078),	-- Relic Coffer Key
				i(12527),	-- Ribsplitter
				i(12550),	-- Runed Golem Shackles
				i(12531),	-- Searing Needle
				i(12532),	-- Spire of the Stoneshaper
				i(12551),	-- Stoneshield Cloak
				i(12528),	-- The Judge's Gavel
			}),
			n(DETENTION_BLOCK, {
				e(369, {	-- High Interrogator Gerstahn
					dungeonEncounterID = 227,	-- High Interrogator Gerstahn
					-- #if AFTER MOP
					journalEncounterID = 369,	-- High Interrogator Gerstahn
					-- #endif
					creatureID = 9018,
					groups = {
						i(11140),	-- Prison Cell Key
						i(11625),	-- Enthralled Sphere
						i(11626),	-- Blackveil Cape
						i(11624),	-- Kentic Amice
						applyclassicphase(PHASE_FIVE, i(22240)),	-- Greaves of Withering Despair
					},
				}),
				e(370, {	-- Lord Roccor
					dungeonEncounterID = 228,	-- Lord Roccor
					-- #if AFTER MOP
					journalEncounterID = 370,	-- Lord Roccor
					-- #endif
					creatureID = 9025,
					groups = {
						i(45050, {	-- Formula: Smoking Heart of the Mountain [BOP] (RECIPE!)
							timeline = { ADDED_3_1_0 },
						}),
						i(11813, {	-- Formula: Smoking Heart of the Mountain [BOE] (RECIPE!)
							timeline = { REMOVED_3_1_0 },
						}),
						i(11631),	-- Stoneshell Guard
						i(11632),	-- Earthslag Shoulders
						applyclassicphase(PHASE_FIVE, i(22234)),	-- Mantle of Lost Hope
						-- #if AFTER 7.3.2
						applyclassicphase(PHASE_FIVE, i(22271)),	-- Leggings of Frenzied Magic
						i(11679),	-- Rubicund Armguards
						-- #endif
						applyclassicphase(PHASE_FIVE, i(22397, {	-- Idol of Ferocity
							timeline = { REMOVED_5_0_4 },
						})),
						i(11630, {	-- Rockshard Pellets
							timeline = { DELETED_4_0_1 },
						}),
					},
				}),
				e(371, {	-- Houndmaster Grebmar
					dungeonEncounterID = 229,	-- Houndmaster Grebmar
					-- #if AFTER MOP
					journalEncounterID = 371,	-- Houndmaster Grebmar
					-- #endif
					creatureID = 9319,
					groups = {
						i(11628),	-- Houndmaster's Bow
						i(11629),	-- Houndmaster's Rifle
						i(11627),	-- Fleetfoot Greaves
						i(11623),	-- Spritecaster Cape
					},
				}),
				e(372, {	-- Ring of Law
					dungeonEncounterID = 230,	-- Ring of Law
					-- #if AFTER MOP
					journalEncounterID = 372,	-- Ring of Law
					-- #endif
					description = "Approaching the center of the ring will start an event, and the High Justice will appear and approach one of the gates and release three waves of non-elite enemies, followed by one of six possible mini-bosses.",
					creatureID = 10096,	-- High Justice Grimstone
					groups = {
						n(9031, {	-- Anub'shiah
							i(11677),	-- Graverot Cape
							i(11678),	-- Carapace of Anub'shiah
							i(11731),	-- Savage Gladiator Greaves
							i(11675),	-- Shadefiend Boots
						}),
						n(9029, {	-- Eviscerator
							i(11685),	-- Splinthide Shoulders
							-- #if BEFORE 7.3.2
							i(11679),	-- Rubicund Armguards
							-- #endif
							i(11730),	-- Savage Gladiator Grips
							i(11686),	-- Girdle of Beastial Fury
						}),
						n(9027, {	-- Gorosh the Dervish
							applyclassicphase(PHASE_FIVE, i(22266)),	-- Flarethorn
							i(11726),	-- Savage Gladiator Chain
							-- #if AFTER 7.3.2
							i(11662),	-- Ban'thok Sash
							-- #endif
							applyclassicphase(PHASE_FIVE, i(22271)),	-- Leggings of Frenzied Magic
							applyclassicphase(PHASE_FIVE, i(22257)),	-- Bloodclot Band
						}),
						n(9028, {	-- Grizzle
							i(11610),	-- Plans: Dark Iron Pulverizer (RECIPE!)
							i(11702),	-- Grizzle's Skinner
							i(11722),	-- Dregmetal Spaulders
							i(11703),	-- Stonewall Girdle
							applyclassicphase(PHASE_FIVE, i(22270)),	-- Entrenching Boots
						}),
						n(9032, {	-- Hedrum the Creeper
							i(11635),	-- Hookfang Shanker
							i(11729),	-- Savage Gladiator Helm
							i(11633),	-- Spiderfang Carapace
							i(11634),	-- Silkweb Gloves
						}),
						n(9030, {	-- Ok'thor the Breaker
							i(11665),	-- Ogreseer Fists
							i(11662),	-- Ban'thok Sash
							i(11728),	-- Savage Gladiator Leggings
							i(11824),	-- Cyclopean Band
						}),
						applyclassicphase(PHASE_FIVE_TIER_ZERO_POINT_FIVE_SETS, n_conditional(16059, {	-- Theldren
							description = "Requires Banner of Provocation (Dungeon Set 2 Questline) to summon this boss. Loot the grey chest on the grey grate after killing the mobs. You must use the banner before the non-elites are killed.\nSummon Location: Ring of Law.",
							timeline = { REMOVED_4_0_3 },
							-- #if AFTER 4.0.3
							sourceQuest = 9015,	-- The Challenge
							u_sqs = true,	-- remove the u flag if sourcequests are completed
							-- #endif
							provider = { "o", 181074 },	-- Arena Spoils
							attunement = { { "i", 21986 } },	-- Banner of Provocation
							groups = {
								i(22047),	-- Top Piece of Lord Valthalak's Amulet
								i(22305),	-- Ironweave Mantle
								i(22317),	-- Lefty's Brass Knuckle
								i(22318),	-- Malgen's Long Bow
								i(22330),	-- Shroud of Arcane Mastery
							},
						})),
					},
				}),
				e(377, {	-- Bael'gar
					dungeonEncounterID = 235,	-- Bael'Gar
					-- #if AFTER MOP
					journalEncounterID = 377,	-- Bael'Gar
					-- #endif
					creatureID = 9016,
					groups = {
						i(11803),	-- Force of Magma
						i(11805),	-- Rubidium Hammer
						i(11807),	-- Sash of the Burning Heart
						i(11802),	-- Lavacrest Leggings
						-- #if AFTER 7.3.2
						applyclassicphase(PHASE_FIVE, i(22257)),	-- Bloodclot Band
						-- #endif
					},
				}),
				e(374, {	-- Lord Incendius
					dungeonEncounterID = 232,	-- Lord Incendius
					-- #if AFTER MOP
					journalEncounterID = 374,	-- Lord Incendius
					-- #endif
					creatureID = 9017,
					groups = {
						applyclassicphase(PHASE_FIVE, i(21987)),	-- Incendicite of Incendius
						i(11126),	-- Tablet of Kurniya
						i(11766),	-- Flameweave Cuffs
						i(11764),	-- Cinderhide Armsplints
						i(11765),	-- Pyremail Wristguards
						i(11767),	-- Emberplate Armguards
						i(11768, {	-- Incendic Bracers
							-- #if BEFORE 10.1.7
							-- #if AFTER 2.0.1
							isBounty = true,
							-- #endif
							-- #endif
							timeline = { REMOVED_2_0_1, ADDED_10_1_7 },	-- 07.09.2023 ATT DISCORD
						}),
						applyclassicphase(PHASE_THREE_DMF_CARDS, i(19268)),	-- Ace of Elementals
					},
				}),
				e(376, {	-- Fineous Darkvire <Chief Architect>
					dungeonEncounterID = 234,	-- Fineous Darkvire
					-- #if AFTER MOP
					journalEncounterID = 376,	-- Fineous Darkvire
					-- #endif
					creatureID = 9056,
					groups = {
						i(11840),	-- Master Builder's Shirt
						i(11839),	-- Chief Architect's Monocle
						applyclassicphase(PHASE_FIVE, i(22223)),	-- Foreman's Head Protector
						i(151406, {	-- Belt of the Eminent Mason
							timeline = { ADDED_7_3_0 },
						}),
						i(11842),	-- Land Surveyor's Mantle
						i(11841),	-- Senior Designer's Pantaloons
					},
				}),
			}),
			n(SHADOWFORGE_CITY, {
				e(373, {	-- Pyromancer Loregrain
					dungeonEncounterID = 231,	-- Pyromancer Loregrain
					-- #if AFTER MOP
					journalEncounterID = 373,	-- Pyromancer Loregrain
					-- #endif
					creatureID = 9024,
					groups = {
						i(11207),	-- Formula: Enchant Weapon - Fiery Weapon (RECIPE!)
						i(11750),	-- Kindling Stave
						i(11748),	-- Pyric Caduceus
						i(11747),	-- Flamestrider Robes
						i(11749),	-- Searingscale Leggings
						-- #if AFTER 7.3.2
						applyclassicphase(PHASE_FIVE, i(22270)),	-- Entrenching Boots
						-- #endif
					},
				}),
				e(375, {	-- Warder Stilgiss
					dungeonEncounterID = 233,	-- Warder Stilgiss
					-- #if AFTER MOP
					journalEncounterID = 375,	-- Warder Stilgiss
					-- #endif
					creatureID = 9041,
					groups = {
						i(11784),	-- Arbiter's Blade
						i(11782),	-- Boreal Mantle
						applyclassicphase(PHASE_FIVE, i(22241)),	-- Dark Warder's Pauldrons
						i(11783),	-- Chillsteel Girdle
						i(151405, {	-- Cold-Forged Chestplate
							timeline = { ADDED_7_3_0 },
						}),
					},
				}),
				n(9042, {	-- Verek
					i(11755),	-- Verek's Collar
					applyclassicphase(PHASE_FIVE, i(22242)),	-- Verek's Leash
				}),
				n(9476, {	-- Watchman Doomgrip
					description = "Watchman Doomgrip spawns once all twelve Relic Coffers have been opened using Relic Coffer Keys that can drop from any Dark Iron mob in the instance. Upon defeating all enemies, a hidden door beneath the Dark Coffer will open allowing access to the Secret Safe as well as the Heart of the Mountain.",
					cost = { { "i", 11078, 12 } },	-- Relic Coffer Key
					groups = {
						o(160836, {	-- Relic Coffer
							description = "Relic Coffer Keys can drop from any Dark Iron mob in the instance.",
							groups = {
								i(11946),	-- Fire Opal Necklace
								i(11945),	-- Dark Iron Ring
								i(11938),	-- Sack of Gems
								i(11966),	-- Small Sack of Coins
								i(11937),	-- Fat Sack of Coins
								i(11944),	-- Dark Iron Baby Booties
							},
						}),
						o(161495, {	-- Secret Safe
							description = "This spawns after defeating Watchman Doomgrip.",
							groups = {
								-- #if BEFORE 1.13.5
								i(11923),	-- The Hammer of Grace
								i(11920),	-- Wraith Scythe
								i(11926),	-- Deathdealer Breastplate
								i(11929),	-- Haunting Specter Leggings
								-- #endif
								applyclassicphase(PHASE_FIVE, i(22256)),	-- Mana Shaping Handwraps
								applyclassicphase(PHASE_FIVE, i(22205)),	-- Black Steel Bindings
								applyclassicphase(PHASE_FIVE, i(22254)),	-- Wand of Eternal Light
								applyclassicphase(PHASE_FIVE, i(22255)),	-- Magma Forged Band
							},
						}),
					},
				}),
				o(164820, {	-- Dark Keeper Nameplate
					description = "Inspect the portrait in front of the coffer room. Opening it will tell you the name of the Dark Keeper you need and where he is located. Only one will spawn each reset.\n\n|cff3399ffDark Keepers:|r\n\n|cFFFFD700Dark Keeper Bethek|r spawns inside the vault room as soon as you open the portrait.\n\n|cFFFFD700Dark Keeper Ofgut|r is located in |cFFFFD700General Angerforge's|r room. When you come down the stairs and are looking straight at |cFFFFD700General Angerforge|r, you will see him located directly to the left near the crystal.\n\n|cFFFFD700Dark Keeper Pelver|r is located in |cFFFFD700The Domicile|r. For quicker access, you can take any of the mole machines and click |cFFFFD700Into the Domicile|r and he will be on top of it.\n\n|cFFFFD700Dark Keeper Uggel|r is quite a close walk; go outside the vault room and turn right to the last room. He is near the entrance where all the golems are.\n\n|cFFFFD700Dark Keeper Vorfalk|r is located at the |cFFFFD700Grim Guzzler|r. When you first enter the room after coming from the bridge, he will be located on your right side in the corner (in front of the band's playing spot).\n\n|cFFFFD700Dark Keeper Zimrel|r is located on the second floor of the |cFFFFD700Ring of Law|r. When entering this floor from the |cFFFFD700East Garrison|r (room with the Shadowforge Lock), you will go around to your right and he will be sitting in the middle of the seats.",
					crs = {
						9438,	-- Dark Keeper Bethek
						9442,	-- Dark Keeper Ofgut
						9443,	-- Dark Keeper Pelver
						9439,	-- Dark Keeper Uggel
						9437,	-- Dark Keeper Vorfalk
						9441,	-- Dark Keeper Zimrel
					},
					groups = {
						o(160845, {	-- Dark Coffer
							sharedDescription =
								-- #if BEFORE 4.0.3
								"Is used to turn in Librams.",
								-- #else
								"Was used to turn in Librams prior to Cataclysm, is now without any purpose.",
								-- #endif
							cost = { { "i", 11197, 1 } },	-- Dark Keeper Key
							groups = {
								i(11752),	-- Black Blood of the Tormented
								i(11751),	-- Burning Essence
								i(11753),	-- Eye of Kajal
							},
						}),
						i(11197),	-- Dark Keeper Key
					},
				}),
				e(378, {	-- General Angerforge
					dungeonEncounterID = 236,	-- General Angerforge
					-- #if AFTER MOP
					journalEncounterID = 378,	-- General Angerforge
					-- #endif
					creatureID = 9033,
					groups = {
						i(11464),	-- Marshal Windsor's Lost Information
						i(11816),	-- Angerforge's Battle Axe
						-- #if AFTER 7.3.2
						i(11932),	-- Guiding Stave of Wisdom
						-- #endif
						i(11817),	-- Lord General's Sword
						-- #if AFTER 7.3.2
						i(12557, {	-- Ebonsteel Spaulders
							timeline = { REMOVED_4_0_3, ADDED_8_1_0 },
						}),
						-- #endif
						i(11820),	-- Royal Decorated Armor
						i(11821),	-- Warstrife Leggings
						i(11810),	-- Force of Will
						-- #if BEFORE 1.13.5
						i(11815),	-- Hand of Justice
						-- #endif
					},
				}),
				e(379, {	-- Golem Lord Argelmach
					dungeonEncounterID = 237,	-- Golem Lord Argelmach
					-- #if AFTER MOP
					journalEncounterID = 379,	-- Golem Lord Argelmach
					-- #endif
					creatureID = 8983,
					groups = {
						i(11268),	-- Head of Argelmach
						i(11465),	-- Marshal Windsor's Lost Information
						applyclassicphase(TBC_PHASE_ONE, i(21956, {	-- Design: Dark Iron Scorpid (RECIPE!)
							timeline = { ADDED_2_0_5 },
						})),
						i(11823),	-- Luminary Kilt
						i(11822),	-- Omnicast Boots
						i(11669),	-- Naglering
						i(11819),	-- Second Wind
					},
				}),
				e(380, {	-- Hurley Blackbreath
					dungeonEncounterID = 238,	-- Hurley Blackbreath
					-- #if AFTER MOP
					journalEncounterID = 380,	-- Hurley Blackbreath
					-- #endif
					creatureID = 9537,
					provider = { "o", 164911 },	-- Thunderbrew Lager Keg
					description = "Break the 3 Thunderbrew Lager Kegs to start the encounter.",
					groups = {
						i(11312),	-- Lost Thunderbrew Recipe
						-- #if AFTER 7.3.2
						i(11922),	-- Blood-Etched Blade
						-- #endif
						i(18044),	-- Hurley's Tankard
						i(11735),	-- Ragefury Eyepatch
						i(151408, {	-- Dark Iron Dredger's Pauldrons
							timeline = { ADDED_7_3_0 },
						}),
						i(151407, {	-- Blackened Pit Trousers
							timeline = { ADDED_7_3_0 },
						}),
						i(18043),	-- Coal Miner Boots
						applyclassicphase(PHASE_FIVE, i(22275)),	-- Firemoss Boots
					},
				}),
				e(9543, {	-- Ribbly Screwspigot
					dungeonEncounterID = 240,	-- Ribbly Screwspigot
					-- #if MOP
					journalEncounterID = 382,	-- Ribbly Screwspigot. ATT keeps his NPC ID as the encounter key.
					-- #endif
					creatureID = 9543,
					description = "Speak to him to start the encounter.",
					groups = {
						i(11313),	-- Ribbly's Head
						i(11612),	-- Plans: Dark Iron Plate (RECIPE!)
						i(2663, {	-- Ribbly's Bandolier
							timeline = { REMOVED_4_0_1 },
						}),
						i(2662, {	-- Ribbly's Quiver
							timeline = { REMOVED_4_0_1 },
						}),
						i(11742),	-- Wayfarer's Knapsack
					},
				}),
				e(383, {	-- Plugger Spazzring
					dungeonEncounterID = 241,	-- Plugger Spazzring
					-- #if AFTER MOP
					journalEncounterID = 383,	-- Plugger Spazzring
					-- #endif
					creatureID = 9499,
					groups = {
						i(18653),	-- Schematic: Goblin Jumper Cables XL (RECIPE!)
						i(12791),	-- Barman Shanker
						i(11602, {	-- Grim Guzzler Key
							description = "Pickpocketed from Plugger Spazzring.",
						}),
						i(12793),	-- Mixologist's Tunic
						i(151410, {	-- Bottle-Popper Ring
							timeline = { ADDED_7_3_0 },
						}),
					},
				}),
				applyclassicphase(TBC_PHASE_FOUR, n(28067, {	-- Dark Iron Brewer
					description = "Speak to him until he passes out, a Mug will appear on the ground",
					timeline = { ADDED_2_4_3 },
					groups = {
						o(190394, {	-- Mug of Dire Brew
							i(38320),	-- Dire Brew
						}),
					},
				})),
				e(381, {	-- Phalanx
					dungeonEncounterID = 239,	-- Phalanx
					-- #if AFTER MOP
					journalEncounterID = 381,	-- Phalanx
					-- #endif
					creatureID = 9502,
					description = "Private Rocknot must be sent into a drunken rage to aggro Phalanx.\nTo do that, give him 6 dark iron ale mugs, which can be bought from Plugger Spazzring.\nRocknot will break one of the kegs, it'll blow the door open and Phalanx will be angry.",
					groups = {
						i(11744),	-- Bloodfist
						i(11743, {	-- Rockfist
							-- #if BEFORE 10.1.7
							-- #if AFTER 2.0.1
							isBounty = true,
							-- #endif
							-- #endif
							timeline = { REMOVED_2_0_1, ADDED_10_1_7 },
						}),
						-- #if BEFORE 7.3.2
						i(11746),	-- Golem Skull Helm
						-- #endif
						applyclassicphase(PHASE_FIVE, i(22212)),	-- Golem Fitted Pauldrons
						applyclassicphase(PHASE_FIVE, i(22204)),	-- Wristguards of Renown
						i(11745),	-- Fists of Phalanx
						i(151409, {	-- Ferrous Cord
							timeline = { ADDED_7_3_0 },
						}),
					},
				}),
				e(384, {	-- Ambassador Flamelash
					dungeonEncounterID = 242,	-- Ambassador Flamelash
					-- #if AFTER MOP
					journalEncounterID = 384,	-- Ambassador Flamelash
					-- #endif
					creatureID = 9156,
					groups = {
						i(11809),	-- Flame Wrath
						i(11808),	-- Circle of Flame
						i(11812),	-- Cape of the Fire Salamander
						i(11814),	-- Molten Fists
						i(11832),	-- Burst of Knowledge
					},
				}),
				n(RARES, {
					n(8923, {	-- Panzor the Invincible
						i(11786),	-- Stone of the Earth
						i(11785),	-- Rock Golem Bulwark
						i(11787),	-- Shalehusk Boots
						applyclassicphase(PHASE_FIVE, i(22245)),	-- Soot Encrusted Footwear
					}),
				}),
				e(385, {	-- The Seven
					dungeonEncounterID = 243,	-- The Seven
					-- #if AFTER MOP
					journalEncounterID = 385,	-- The Seven
					-- #endif
					creatureID = 9039,	-- Doom'rel
					provider = { "o", 169243 },	-- Chest of The Seven
					modelScale = 3,
					groups = {
						-- #if BEFORE 7.3.2
						i(11922),	-- Blood-Etched Blade
						-- #endif
						i(11921),	-- Impervious Giant
						i(11923),	-- The Hammer of Grace
						i(11920),	-- Wraith Scythe
						i(11925),	-- Ghostshroud
						i(11926),	-- Deathdealer Breastplate
						i(11929),	-- Haunting Specter Leggings
						i(11927),	-- Legplates of the Eternal Guardian
					},
				}),
				e(386, {	-- Magmus
					dungeonEncounterID = 244,	-- Magmus
					-- #if AFTER MOP
					journalEncounterID = 386,	-- Magmus
					-- #endif
					creatureID = 9938,
					groups = {
						applyclassicphase(PHASE_FIVE, i(22208)),	-- Lavastone Hammer
						i(11935),	-- Magmus Stone
						i(11746),	-- Golem Skull Helm
						i(151411, {	-- Molten-Warder Leggings
							timeline = { ADDED_7_3_0 },
						}),
						i(22275),	-- Firemoss Boots
						applyclassicphase(PHASE_FIVE, i(22400, {	-- Libram of Truth
							timeline = { DELETED_5_0_4 },
						})),
						applyclassicphase(PHASE_FIVE, i(22395, {	-- Totem of Rage
							timeline = { DELETED_5_0_4 },
						})),
					},
				}),
				-- #if BEFORE 7.3.2
				n(8929, {	-- Princess Moira Bronzebeard <Princess of Ironforge> / Thaurissan High Priest
					-- #if BEFORE TBC
					dungeonEncounterID = 2789,	-- Princess Moira Bronzebeard
					-- #endif
					description = "In order to be eligible for this loot, you need to have completed The Princess's Surprise or The Princess Saved?. Those quests were removed in 4.0.3, but characters who completed them before then still receive this loot.",
					sourceQuests = {
						4363,	-- The Princess's Surprise
						4004,	-- The Princess Saved?
					},
					groups = {
						i(12557, {	-- Ebonsteel Spaulders
							timeline = { REMOVED_4_0_3, ADDED_8_1_0 },
							-- #if ANYCLASSIC
							OnUpdate = PRINCESS_MOIRA_LOOT_OnUpdate,
							-- #endif
						}),
						i(12554, {	-- Hands of the Exalted Herald
							timeline = { REMOVED_4_0_3, ADDED_7_3_2 },
							-- #if ANYCLASSIC
							OnUpdate = PRINCESS_MOIRA_LOOT_OnUpdate,
							-- #endif
						}),
						i(12556, {	-- High Priestess Boots
							timeline = { REMOVED_4_0_3, ADDED_7_3_2 },
							-- #if ANYCLASSIC
							OnUpdate = PRINCESS_MOIRA_LOOT_OnUpdate,
							-- #endif
						}),
						i(12553, {	-- Swiftwalker Boots
							timeline = { REMOVED_4_0_3, ADDED_7_3_2 },
							-- #if ANYCLASSIC
							OnUpdate = PRINCESS_MOIRA_LOOT_OnUpdate,
							-- #endif
						}),
					},
				}),
				-- #endif
				e(387, {	-- Emperor Dagran Thaurissan
					-- #if CLASSIC
					dungeonEncounterID = 2790,	-- Emperor Dagran Thaurissan
					-- #else
					dungeonEncounterID = 245,	-- Emperor Dagran Thaurissan
					-- #endif
					-- #if AFTER MOP
					journalEncounterID = 387,	-- Emperor Dagran Thaurissan
					-- #endif
					creatureID = 9019,
					groups = {
						ach(642),	-- Blackrock Depths
						ach(5051, {	-- Blackrock Depths Guild Run
							timeline = { ADDED_4_0_3 },
						}),
						i(246429, {	-- Dark Iron Chandelier (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(11931),	-- Dreadforge Retaliator
						-- #if BEFORE 7.3.2
						i(11932),	-- Guiding Stave of Wisdom
						-- #endif
						i(11684),	-- Ironfoe
						i(11928),	-- Thaurissan's Royal Scepter
						i(11933),	-- Imperial Jewel
						i(11930),	-- The Emperor's New Cape
						i(11924),	-- Robes of the Royal Crown
						applyclassicphase(PHASE_FIVE, i(22204)),	-- Wristguards of Renown
						-- #if AFTER 7.3.2
						i(12554, {	-- Hands of the Exalted Herald
							timeline = { REMOVED_4_0_3, ADDED_7_3_2 },
						}),
						-- #endif
						-- #if BEFORE 1.13.5
						i(16724, {	-- Lightforge Gauntlets
							timeline = { REMOVED_4_0_3 },
						}),
						-- #endif
						applyclassicphase(PHASE_FIVE, i(22207)),	-- Sash of the Grand Hunt
						-- #if AFTER 7.3.2
						i(12556, {	-- High Priestess Boots
							timeline = { REMOVED_4_0_3, ADDED_7_3_2 },
						}),
						i(12553, {	-- Swiftwalker Boots
							timeline = { REMOVED_4_0_3, ADDED_7_3_2 },
						}),
						-- #endif
						i(11934),	-- Emperor's Seal
						-- #if AFTER 1.13.5
						i(11815),	-- Hand of Justice
						-- #endif
						i(12033),	-- Thaurissan Family Jewels
					},
				}),
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, {
	expansion(EXPANSION.WOD, {
		inst(228, {
			-- journalInstanceID = 228, gameMapID = 230,	-- Blackrock Depths (inherited from the main declaration)
			q(35899),	-- Blackrock Depths (Detention Block) Reward Quest - Normal completion
			q(35901),	-- Blackrock Depths (Detention Bonus) Reward Quest
			q(35902),	-- Blackrock Depths (Upper City) Reward Quest - Normal completion
			q(35903),	-- Blackrock Depths (Detention Bonus) Reward Quest
			q(35904),	-- Blackrock Depths (Everything) Reward Quest
		}),
	}),
	expansion(EXPANSION.TWW, {
		inst(228, {
			-- journalInstanceID = 228, gameMapID = 230,	-- Blackrock Depths (inherited from the main declaration)
			timeline = { ADDED_11_0_5 },
			groups = {
				q(82739),	-- ???
				q(82740),	-- Twilight Scheming (New 11.0 ID)
				-- Both of these keep getting reported completed on turnin of seemingly any BRD class quest regardless of race or faction
			},
		}),
	}),
});
