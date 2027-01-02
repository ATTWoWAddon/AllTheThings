-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local TO_GET_THE_QUEST_ITEM_YOU_NEED_TO_DESCRIPTION = createLocalizationString({
	readable = "To get the quest item, you need to kill Naga while the world quest 'Naga Attack!' is up...",
	constant = "TO_GET_THE_QUEST_ITEM_YOU_NEED_TO_DESCRIPTION",
	export = true,
	text = {
		en = "To get the quest item, you need to kill Naga while the world quest 'Naga Attack!' is up. Complete the questline to receive the Twitching Eyeball toy.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要获得任务物品，你需要在世界任务“纳迦来袭！”进行时击杀纳迦。完成任务线以获得抽搐的眼球玩具。",
		-- TODO: tw = "",
	},
});
local TO_GET_THE_QUEST_ITEM_YOU_NEED_TO_3CAB6_DESCRIPTION = createLocalizationString({
	readable = "To get the quest item you need to kill Naga while the world quest 'Naga Attack!' is up....",
	constant = "TO_GET_THE_QUEST_ITEM_YOU_NEED_TO_3CAB6_DESCRIPTION",
	export = true,
	text = {
		en = "To get the quest item you need to kill Naga while the world quest 'Naga Attack!' is up. Complete the questline to receive the Twitching Eyeball Toy",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要获得任务物品，你需要在世界任务“纳迦来袭！”进行时击杀纳迦。完成任务线以获得抽搐的眼球玩具",
		-- TODO: tw = "",
	},
});
local YOU_ONLY_GET_THE_TOY_IF_YOU_CHOOSE_DESCRIPTION = createLocalizationString({
	readable = "You only get the toy if you choose to cleanse the gift.",
	constant = "YOU_ONLY_GET_THE_TOY_IF_YOU_CHOOSE_DESCRIPTION",
	export = true,
	text = {
		en = "You only get the toy if you choose to cleanse the gift.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有选择净化礼物才能获得这个玩具。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, {
	expansion(EXPANSION.BFA, {
		header(HEADERS.Object, 311218, {	-- Xal'atath, Blade of the Black Empire
			timeline = { ADDED_8_1_0 },
			groups = {
				q(54141, {	-- The Azsharan Medallion [A]
					description = TO_GET_THE_QUEST_ITEM_YOU_NEED_TO_DESCRIPTION,
					qs = 165605,	-- The Azsharan Medallion [A] (QS!)
					races = ALLIANCE_ONLY,
					crs = {
						144778,	-- Darktide Champion
						144769,	-- Darktide Sorceress
						144770,	-- Darktide Witch
						144816,	-- Darktide Slaver
						144777,	-- Darktide Marauder
						144780,	-- Darktide Brute
					},
					groups = {
						objective(1, {	-- 0/1 Azsharan Medallion
							provider = { "i", 165605 },	-- Azsharan Medallion
							coords = {
								{ 77.1, 66.5, ZULDAZAR },
								{ 80.0, 32.4, NAZMIR },
							},
							crs = {
								144769,	-- Darktide Sorceress
								144777,	-- Darktide Marauder
								144778,	-- Darktide Champion
							},
						}),
					},
				}),
				q(54172, {	-- The Azsharan Medallion [H]
					description = TO_GET_THE_QUEST_ITEM_YOU_NEED_TO_3CAB6_DESCRIPTION,
					qs = 165668,	-- The Azsharan Medallion [H] (QS!)
					races = HORDE_ONLY,
					crs = {
						144778,	-- Darktide Champion
						144769,	-- Darktide Sorceress
						144770,	-- Darktide Witch
						144816,	-- Darktide Slaver
						144777,	-- Darktide Marauder
						144780,	-- Darktide Brute
					},
					groups = {
						objective(1, {	-- 0/1 Azsharan Medallion
							provider = { "i", 165668 },	-- Azsharan Medallion
							coords = {
								{ 77.1, 66.5, ZULDAZAR },
								{ 80.0, 32.4, NAZMIR },
							},
							crs = {
								144769,	-- Darktide Sorceress
								144777,	-- Darktide Marauder
								144778,	-- Darktide Champion
							},
						}),
					},
				}),
				q(54144, {	-- Orders from Azshara [A, Non-Priest]
					sourceQuests = { 54141 },	-- The Azsharan Medallion [A]
					provider = { "n", 135793 },	-- Collector Kojo
					coord = { 40.4, 36.4, STORMSONG_VALLEY },
					races = ALLIANCE_ONLY,
					classes = exclude(PRIEST, ALL_CLASSES),
					groups = {
						objective(1, {	-- 0/1 Xal'atath, Blade of the Black Empire
							providers = {
								{ "i", 164761 },	-- Xal'atath, Blade of the Black Empire
								{ "o", 307091 },	-- Ominous Whispering Dagger
							},
							coord = { 40.5, 36.5, STORMSONG_VALLEY },
						}),
						objective(3, {	-- 0/1 Xal'atath placed
							provider = { "n", 147232 },	-- Xal'atath
						}),
					},
				}),
				q(54265, {	-- Orders from Azshara [A, Priest]
					sourceQuests = { 54141 },	-- The Azsharan Medallion [A]
					provider = { "n", 134345 },	-- Collector Kojo
					coord = { 71.4, 30.2, ZULDAZAR },
					classes = { PRIEST },
					races = ALLIANCE_ONLY,
					groups = {
						objective(3, {	-- 0/1 Xal'atath placed
							provider = { "n", 147232 },	-- Xal'atath
						}),
					},
				}),
				q(54174, {	-- Orders from Azshara [H, Non-Priest]
					sourceQuests = { 54172 },	-- The Azsharan Medallion [H]
					provider = { "n", 134345 },	-- Collector Kojo
					coord = { 71.4, 30.2, ZULDAZAR },
					races = HORDE_ONLY,
					classes = exclude(PRIEST, ALL_CLASSES),
					groups = {
						objective(1, {	-- 0/1 Xal'atath, Blade of the Black Empire
							providers = {
								{ "i", 164761 },	-- Xal'atath, Blade of the Black Empire
								{ "o", 307091 },	-- Ominous Whispering Dagger
							},
							coord = { 40.5, 36.5, STORMSONG_VALLEY },
						}),
						objective(3, {	-- 0/1 Xal'atath placed
							provider = { "n", 147232 },	-- Xal'atath
						}),
					},
				}),
				q(54433, {	-- Orders from Azshara [H, Priest]
					sourceQuests = { 54172 },	-- The Azsharan Medallion [H]
					provider = { "n", 134345 },	-- Collector Kojo
					coord = { 71.4, 30.2, ZULDAZAR },
					classes = { PRIEST },
					races = HORDE_ONLY,
					groups = {
						objective(3, {	-- 0/1 Xal'atath placed
							provider = { "n", 147232 },	-- Xal'atath
						}),
					},
				}),
				q(54113, {	-- Every Little Death Helps [A, Non-Priest]
					sourceQuests = { 54144 },	-- Orders from Azshara [A, Non-Priest]
					provider = { "o", 311218 },	-- Xal'atath, Blade of the Black Empire
					coord = { 34.2, 31.8, STORMSONG_VALLEY },
					races = ALLIANCE_ONLY,
					classes = exclude(PRIEST, ALL_CLASSES),
					groups = {
						objective(1, {	-- 0/1 Xal'atath fed
							providers = {
								{ "i", 164761 },	-- Xal'atath, Blade of the Black Empire
								{ "o", 307091 },	-- Ominous Whispering Dagger
							},
							coord = { 40.5, 36.4, STORMSONG_VALLEY },
						}),
					},
				}),
				q(54114, {	-- Every Little Death Helps [A, Priest]
					sourceQuests = { 54265 },	-- Orders from Azshara [A, Priest]
					provider = { "o", 311885 },	-- Xal'atath, Blade of the Black Empire
					coords = {
						{ 78.0, 36.7, ZULDAZAR },
						{ 34.2, 31.8, STORMSONG_VALLEY },
					},
					classes = { PRIEST },
					races = ALLIANCE_ONLY,
				}),
				q(54117, {	-- Every Little Death Helps [H, Non-Priest]
					sourceQuests = { 54174 },	-- Orders from Azshara [H, Non-Priest]
					provider = { "o", 311218 },	-- Xal'atath, Blade of the Black Empire
					coord = { 78.0, 36.7, ZULDAZAR },
					races = HORDE_ONLY,
					classes = exclude(PRIEST, ALL_CLASSES),
					groups = {
						objective(1, {	-- 0/1 Xal'atath fed
							providers = {
								{ "i", 164761 },	-- Xal'atath, Blade of the Black Empire
								{ "o", 307091 },	-- Ominous Whispering Dagger
							},
							coord = { 71.4, 30.2, ZULDAZAR },
						}),
					},
				}),
				q(54118, {	-- Every Little Death Helps [H, Priest]
					sourceQuests = { 54433 },	-- Orders from Azshara [H, Priest]
					provider = { "o", 311885 },	-- Xal'atath, Blade of the Black Empire
					coords = {
						{ 78.0, 36.7, ZULDAZAR },
						{ 34.2, 31.8, STORMSONG_VALLEY },
					},
					classes = { PRIEST },
					races = HORDE_ONLY,
				}),
				q(53760, {	-- Unintended Consequences [Non-Priest]
					sourceQuests = {
						54113,	-- Every Little Death Helps [A, Non-Priest]
						54117,	-- Every Little Death Helps [H, Non-Priest]
					},
					provider = { "o", 311218 },	-- Xal'atath, Blade of the Black Empire
					coords = {
						{ 78.0, 36.7, ZULDAZAR },
						{ 34.2, 31.8, STORMSONG_VALLEY },
					},
					classes = exclude(PRIEST, ALL_CLASSES),
					groups = {
						objective(1, {	-- 0/1 Void Stone found
							provider = { "n", 145920 },	-- Void Stone
						}),
						objective(2, {	-- 0/1 Stop the ritual
							providers = {
								{ "i", 164761 },	-- Xal'atath, Blade of the Black Empire
								{ "o", 307091 },	-- Ominous Whispering Dagger
							},
							coords = {
								{ 71.4, 30.2, ZULDAZAR },
								{ 40.5, 36.4, STORMSONG_VALLEY },
							},
						}),
						objective(3, {	-- 0/1 Void Stone
							providers = {
								{ "i", 164911 },	-- Void Stone
								{ "o", 309505 },	-- Void Stone
							},
							coord = { 20.1, 35.8, DRUSTVAR },
						}),
						objective(4, {	-- 0/1 Void Stone activated
							provider = { "n", 147016 },	-- Void Stone
						}),
					},
				}),
				q(54058, {	-- Unintended Consequences [Priest]
					sourceQuests = {
						54114,	-- Every Little Death Helps [A, Priest]
						54118,	-- Every Little Death Helps [H, Priest]
					},
					provider = { "o", 311885 },	-- Xal'atath, Blade of the Black Empire
					coords = {
						{ 78.0, 36.7, ZULDAZAR },
						{ 34.2, 31.8, STORMSONG_VALLEY },
					},
					classes = { PRIEST },
					groups = {
						objective(1, {	-- 0/1 Void Stone found
							provider = { "n", 145920 },	-- Void Stone
						}),
						objective(3, {	-- 0/1 Void Stone
							providers = {
								{ "i", 164911 },	-- Void Stone
								{ "o", 311163 },	-- Void Stone
							},
							coord = { 20.1, 35.8, DRUSTVAR },
						}),
						objective(4, {	-- 0/1 Void Stone activated
							provider = { "n", 147016 },	-- Void Stone
						}),
					},
				}),
				q(53761, {	-- The Pirate's Treasure
					sourceQuests = {
						53760,	-- Unintended Consequences [Non-Priest]
						54058,	-- Unintended Consequences [Priest]
					},
					provider = { "n", 144773 },	-- Xal'atath
					coord = { 20.0, 35.8, DRUSTVAR },
					groups = {
						objective(2, {	-- 0/1 Skeleton Key
							provider = { "i", 164976 },	-- Skeleton Key
							coord = { 74.8, 78.4, TIRAGARDE_SOUND },
							cr = 145230,	-- Lieutenant Elsbeth Wavecutter <Blacktooth Brawlers>
						}),
						objective(3, {	-- 0/1 Trident of Deep Ocean
							providers = {
								{ "i", 164763 },	-- Trident of Deep Ocean
								{ "o", 307066 },	-- Ocean Chest
							},
							coord = { 74.9, 78.9, TIRAGARDE_SOUND },
						}),
					},
				}),
				q(53762, {	-- The Tempest Crown
					sourceQuests = { 53761 },	-- The Pirate's Treasure
					provider = { "n", 145396 },	-- Xal'atath
					coord = { 75.0, 77.7, TIRAGARDE_SOUND },
					groups = {
						objective(1, {	-- 0/1 Toatana's Cave found
							provider = { "n", 146533 },	-- Cave
						}),
						objective(2, {	-- 0/1 Toatana slain
							provider = { "n", 147493 },	-- Toatana
							coord = { 53.4, 13.2, VOLDUN },
						}),
						objective(3, {	-- 0/1 Tempest Caller
							provider = { "i", 165018 },	-- Tempest Caller
							coord = { 53.4, 13.2, VOLDUN },
							cr = 147493,	-- Toatana
						}),
					},
				}),
				q(54126, {	-- Twist the Knife [A]
					sourceQuests = { 53762 },	-- The Tempest Crown
					provider = { "n", 146384 },	-- Xal'atath
					coords = {
						{ 51.9, 13.7, VOLDUN },
						{ 53.0, 13.6, VOLDUN },
					},
					maps = { 1363 },	-- Crucible of Storms (Scenario Map)
					races = ALLIANCE_ONLY,
					groups = {
						objective(3, {	-- 0/1 Void Stone placed
							provider = { "n", 146529 },	-- Void Stone
						}),
						objective(4, {	-- 0/1 Trident of Deep Ocean placed
							provider = { "n", 146527 },	-- Trident of Deep Ocean
						}),
						objective(5, {	-- 0/1 Tempest Caller placed
							provider = { "n", 146528 },	-- Tempest Caller
						}),
						objective(6, {	-- 0/1 Gift received
							provider = { "n", 146532 },	-- Gift Received
						}),
					},
				}),
				q(53763, {	-- Twist the Knife [H]
					sourceQuests = { 53762 },	-- The Tempest Crown
					provider = { "n", 146384 },	-- Xal'atath
					coord = { 53.0, 13.6, VOLDUN },
					maps = { 1363 },	-- Crucible of Storms (Scenario Map)
					races = HORDE_ONLY,
					groups = {
						objective(3, {	-- 0/1 Void Stone placed
							provider = { "n", 146529 },	-- Void Stone
						}),
						objective(4, {	-- 0/1 Trident of Deep Ocean placed
							provider = { "n", 146527 },	-- Trident of Deep Ocean
						}),
						objective(5, {	-- 0/1 Tempest Caller placed
							provider = { "n", 146528 },	-- Tempest Caller
						}),
						objective(6, {	-- 0/1 Gift received
							provider = { "n", 146532 },	-- Gift Received
						}),
					},
				}),
				q(53765, {	-- His Eye Upon You [A]
					description = YOU_ONLY_GET_THE_TOY_IF_YOU_CHOOSE_DESCRIPTION,
					sourceQuests = { 54126 },	-- Twist the Knife [A]
					provider = { "n", 146902 },	-- Brother Pike
					coord = { 67.4, 21.0, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Brother Pike met
							provider = { "n", 148235 },	-- Brother Pike
						}),
						i(168123),	-- Twitching Eyeball (TOY!)
					},
				}),
				q(53766, {	-- His Eye Upon You [H]
					description = YOU_ONLY_GET_THE_TOY_IF_YOU_CHOOSE_DESCRIPTION,
					sourceQuests = { 53763 },	-- Twist the Knife [H]
					qgs = {
						133050,	-- Princess Talanji
						146335,	-- Queen Talanji
					},
					coords = {
						{ 49.9, 46.6, DAZARALOR },
						{ 41.7, 66.7, THE_GREAT_SEAL },
					},
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Nailok met
							provider = { "n", 146776 },	-- Nailok
							coord = { 45.4, 14.0, DAZARALOR },
						}),
						i(168123),	-- Twitching Eyeball (TOY!)
					},
				}),
				q(54438, {	-- Crucible of Storms: Relics of Shadow [A]
					sourceQuests = { 54126 },	-- Twist the Knife [A]
					provider = { "n", 146902 },	-- Brother Pike
					coord = { 67.4, 21.0, BORALUS },
					races = ALLIANCE_ONLY,
				}),
				q(54439, {	-- Crucible of Storms: Relics of Shadow [H]
					sourceQuests = { 53763 },	-- Twist the Knife [H]
					qgs = {
						133050,	-- Princess Talanji
						146335,	-- Queen Talanji
					},
					coords = {
						{ 49.9, 46.6, DAZARALOR },
						{ 41.7, 66.7, THE_GREAT_SEAL },
					},
					races = HORDE_ONLY,
				}),
				q(54682, {	-- The Missing Blade [A]
					sourceQuests = { 54438 },	-- Crucible of Storms: Relics of Shadow [A]
					provider = { "o", 316443 },	-- Xal'atath, Blade of the Black Empire
					coord = { 27.0, 54.0, 1346 },	-- Tendril of Corruption
					races = ALLIANCE_ONLY,
				}),
				q(54683, {	-- The Black Blade [H]
					sourceQuests = { 54439 },	-- Crucible of Storms: Relics of Shadow [H]
					provider = { "o", 316443 },	-- Xal'atath, Blade of the Black Empire
					coord = { 27.0, 54.0, 1346 },	-- Tendril of Corruption
					races = HORDE_ONLY,
				}),
			},
		}),
	}),
});
