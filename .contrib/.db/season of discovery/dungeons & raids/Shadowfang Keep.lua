-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local THE_RARE_CREATURES_ONLY_SPAWN_IF_A_ROGUE_DESCRIPTION = createLocalizationString({
	readable = "The Rare Creatures only spawn if a Rogue enters the instance alone while on the quest T...",
	constant = "THE_RARE_CREATURES_ONLY_SPAWN_IF_A_ROGUE_DESCRIPTION",
	export = true,
	text = {
		en = "The Rare Creatures only spawn if a Rogue enters the instance alone while on the quest The Horn of Xelthos.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有当一名潜行者在进行“泽尔索斯之角”任务时独自进入副本，稀有生物才会生成。",
		-- TODO: tw = "",
	},
});
local FOUND_SHORTLY_AFTER_BARON_SILVERLAINE_HEAD_UP_THE_DESCRIPTION = createLocalizationString({
	readable = "Found shortly after Baron Silverlaine. Head up the stairs behind the boss, and take a r...",
	constant = "FOUND_SHORTLY_AFTER_BARON_SILVERLAINE_HEAD_UP_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Found shortly after Baron Silverlaine.\nHead up the stairs behind the boss, and take a right, Gefell should be in a room up the stairs around the corner.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在击败希尔瓦兰男爵后不久即可找到。\n从首领身后的楼梯上去，然后右转，格费尔应该就在拐角处上楼后的一个房间里。",
		-- TODO: tw = "",
	},
});
local JUST_AFTER_THE_KITCHEN_IN_BARON_SILVERLAINES_ROOM_DESCRIPTION = createLocalizationString({
	readable = "Just after the Kitchen in Baron Silverlaine's room.",
	constant = "JUST_AFTER_THE_KITCHEN_IN_BARON_SILVERLAINES_ROOM_DESCRIPTION",
	export = true,
	text = {
		en = "Just after the Kitchen in Baron Silverlaine's room.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "就在厨房之后，位于希尔瓦兰男爵的房间内。",
		-- TODO: tw = "",
	},
});
local ONCE_YOUVE_GOTTEN_BOTH_OF_THE_HALF_KEYS_DESCRIPTION = createLocalizationString({
	readable = "Once you've gotten both of the half keys from pick pocketing the npcs, combine them and...",
	constant = "ONCE_YOUVE_GOTTEN_BOTH_OF_THE_HALF_KEYS_DESCRIPTION",
	export = true,
	text = {
		en = "Once you've gotten both of the half keys from pick pocketing the npcs, combine them and bring the twin key to the ornamented chest in the stables.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "从那些角色身上偷取到两把半钥匙后，将它们合成为一把双生钥匙，然后带到马厩里带雕饰的宝箱处。",
		-- TODO: tw = "",
	},
});
local MINUTES_OR_SO_AFTER_YOU_TURN_IN_THE_DESCRIPTION = createLocalizationString({
	readable = "15 minutes or so after you turn in the first part of the Horn of Xelthos, you'll receiv...",
	constant = "MINUTES_OR_SO_AFTER_YOU_TURN_IN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "15 minutes or so after you turn in the first part of the Horn of Xelthos, you'll receive another mail from C and be able to loot the rune from the dead drop outside of SFK.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在交付“泽尔索斯之角”的第一部分约15分钟后，你会收到C的另一封邮件，然后就能从影牙城堡外的藏匿点拾取符文。",
		-- TODO: tw = "",
	},
});

instanceroot(64, {	-- Shadowfang Keep
	lore = "During the Third War, the wizards of the Kirin Tor battled against the undead armies of the Scourge. When the wizards of Dalaran died in battle, they would rise soon after - adding their former might to the growing Scourge. Frustrated by their lack of progress (and against the advice of his peers) the Archmage, Arugal elected to summon extra-dimensional entities to bolster Dalaran's diminishing ranks. Arugal's summoning brought the ravenous worgen into the world of Azeroth. The feral wolf-men slaughtered not only the Scourge, but quickly turned on the wizards themselves. The worgen sieged the keep of the noble, Baron Silverlaine. Situated above the tiny hamlet of Pyrewood, the keep quickly fell into shadow and ruin. Driven mad with guilt, Arugal adopted the worgen as his children and retreated to the newly dubbed 'Shadowfang Keep'. It's said he still resides there, protected by his massive pet, Fenrus - and haunted by the vengeful ghost of Baron Silverlaine.",
	zoneTextAreaID = 209,	-- Shadowfang Keep
	coords = {
		{ 36.6, 65.6, SILVERPINE_FOREST },
	},
	maps = {
		SHADOWFANG_KEEP,
		SHADOWFANG_KEEP_LEVEL2,
		SHADOWFANG_KEEP_LEVEL3,
		SHADOWFANG_KEEP_LEVEL4,
		SHADOWFANG_KEEP_LEVEL5,
		SHADOWFANG_KEEP_LEVEL6,
		SHADOWFANG_KEEP_LEVEL7
	},
	lvl = 14,
	groups = {
		pickpocketing({
			description = THE_RARE_CREATURES_ONLY_SPAWN_IF_A_ROGUE_DESCRIPTION,
			groups = {
				applyclassicphase(SOD_PHASE_ONE, i(210212, {	-- Brother's Half-Key
					description = FOUND_SHORTLY_AFTER_BARON_SILVERLAINE_HEAD_UP_THE_DESCRIPTION,
					classes = { ROGUE },
					cr = 211764,	-- Gefell
				})),
				applyclassicphase(SOD_PHASE_ONE, i(210213, {	-- Sister's Half-Key
					description = JUST_AFTER_THE_KITCHEN_IN_BARON_SILVERLAINES_ROOM_DESCRIPTION,
					classes = { ROGUE },
					cr = 211765,	-- Gemela
				})),
			},
		}),
		n(QUESTS, {
			q(1014, {	-- Arugal Must Die
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.8, SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Head of Arugal
						provider = { "i", 5442 },	-- Head of Arugal
					}),
					i(6414),	-- Seal of Sylvanas
				},
			}),
			q(1098, {	-- Deathstalkers in Shadowfang
				qg = 1952,	-- High Executor Hadrec
				coord = { 43.4, 40.8, SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 18,
				groups = {
					i(3324),	-- Ghostly Mantle
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78261, {	-- The Horn of Xelthos (1/2)
				providers = {
					{ "o", 410369 },	-- Dead Drop
					{ "i", 210186 },	-- Breaching Charge
				},
				coord = { 47.1, 71.1, SILVERPINE_FOREST },
				classes = { ROGUE },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Horn of Xelthos
						providers = {
							{ "i", 210183 },	-- Horn of Xelthos
							{ "o", 410528 },	-- Ornamented Chest
							{ "i", 210209 },	-- Twin Key
							{ "i", 210212 },	-- Brother's Half-Key
							{ "i", 210213 },	-- Sister's Half-Key
						},
						description = ONCE_YOUVE_GOTTEN_BOTH_OF_THE_HALF_KEYS_DESCRIPTION,
					}),
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, q(78307, {	-- The Horn of Xelthos (2/2)
				description = MINUTES_OR_SO_AFTER_YOU_TURN_IN_THE_DESCRIPTION,
				sourceQuest = 78261,	-- The Horn of Xelthos (1/2)
				provider = { "o", 410369 },	-- Dead Drop
				coord = { 47.1, 71.1, SILVERPINE_FOREST },
				classes = { ROGUE },
				lvl = 20,
				groups = {
					i(203994, {	-- Rune of Deadly Brew
						classes = { ROGUE },
						groups = {
							recipe(400080),	-- Engrave Chest - Deadly Brew
						},
					}),
				},
			})),
			q(1013, {	-- The Book of Ur
				qg = 2934,	-- Keeper Bel'dugur
				coord = { 54.0, 54.6, UNDERCITY },
				races = HORDE_ONLY,
				lvl = 16,
				groups = {
					objective(1, {	-- 0/1 The Book of Ur
						providers = {
							{ "i", 6283 },	-- The Book of Ur
							{ "o", 36738 },	-- The Book of Ur
						},
						description = [[~L.CAN_BE_FOUND_ON_A_BOOKSHELF_IN_THE_DESCRIPTION]],
					}),
					i(4534),	-- Steel-Clasped Bracers
					i(6335),	-- Grizzled Boots
				},
			}),
			q(1740, {	-- The Orb of Soran'ruk
				qg = 6247,	-- Doan Karhan
				coord = { 49.2, 57.2, THE_BARRENS },
				maps = { BLACKFATHOM_DEEPS },
				classes = { WARLOCK },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/3 Soran'ruk Fragment
						provider = { "i", 6914 },	-- Soran'ruk Fragment
						cr = 4809,	-- Twilight Acolyte
					}),
					objective(2, {	-- 0/1 Large Soran'ruk Fragment
						provider = { "i", 6915 },	-- Large Soran'ruk Fragment
						cr = 3855,	-- Shadowfang Darksoul
					}),
					i(6898),	-- Orb of Soran'ruk
					i(15109),	-- Staff of Soran'ruk
				},
			}),
		}),
			n(ZONE_DROPS, {
				i(1935),	-- Assassin's Blade
				i(3194),	-- Black Malice
				i(2205, {	-- Duskbringer
					crs = {
						3863,	-- Lupine Horror
						3857,	-- Shadowfang Glutton
						3859,	-- Shadowfang Ragetooth
						2529,	-- Son of Arugal
						3873,	-- Tormented Officer
						3877,	-- Wailing Guardsman
					},
				}),
				i(1483),	-- Face Smasher
				i(1489, {	-- Gloomshroud Armor
					crs = {
						3863,	-- Lupine Horror
						3859,	-- Shadowfang Ragetooth
						2529,	-- Son of Arugal
						3873,	-- Tormented Officer
						3866,	-- Vile Bat
						3877,	-- Wailing Guardsman
					},
				}),
				i(2807),	-- Guillotine Axe
				i(1974),	-- Mindthrust Bracers
				i(2292, {	-- Necrology Robes
					crs = {
						3863,	-- Lupine Horror
						3859,	-- Shadowfang Ragetooth
						2529,	-- Son of Arugal
						3873,	-- Tormented Officer
						3877,	-- Wailing Guardsman
					},
				}),
				i(1318),	-- Night Reaver
				i(1482),	-- Shadowfang
				i(1484),	-- Witching Stave
			}),
			n(3914, {	-- Rethilgore <The Cell Keeper>
				groups = {
					i(5254),	-- Rugged Spaulders
				},
			}),
			n(3864, {	-- Fel Steed/Shadow Charger
				i(6341),	-- Eerie Stable Lantern
				i(932),	-- Fel Steed Saddlebags
			}),
			n(3886, {	-- Razorclaw the Butcher
				groups = {
					i(1292),	-- Butcher's Cleaver
					i(6633),	-- Butcher's Slicer
					i(6226),	-- Bloody Apron
				},
			}),
			e(97, {	-- Baron Silverlaine
				creatureID = 3887,
				groups = {
					i(6323),	-- Baron's Scepter
					i(6321),	-- Silverlaine's Family Seal
				},
			}),
			e(98, {	-- Commander Springvale
				creatureID = 4278,
				groups = {
					i(3191),	-- Arced War Axe
					i(6320),	-- Commander's Crest
					i(6341),	-- Eerie Stable Lantern
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, i(209872, {	-- Dragonslayer's Helm
				provider = { "o", 409758 },	-- Discarded Helm
				classes = { WARRIOR },
			})),
			n(RARES, {
				n(3872, {	-- Deathsworn Captain
					description = [[~L.CAN_BE_FOUND_IN_PLACE_OF_A_TORMENTED_DESCRIPTION]],
					groups = {
						i(6641),	-- Haunting Blade
						i(6642),	-- Phantom Armor
					},
				}),
			}),
			n(4279, {	-- Odo the Blindwatcher
				groups = {
					i(6318),	-- Odo's Ley Staff
					i(6319),	-- Girdle of the Blindwatcher
				},
			}),
			n(4274, {	-- Fenrus the Devourer
				groups = {
					i(3230),	-- Black Wolf Bracers
					i(6340),	-- Fenrus' Hide
				},
			}),
			n(4627, {	-- Arugal's Voidwalker
				groups = {
					i(5943),	-- Rift Bracers
				},
			}),
			n(3927, {	-- Wolf Master Nandos
				groups = {
					i(3748),	-- Feline Mantle
					i(6314),	-- Wolfmaster Cape
				},
			}),
			n(4275, {	-- Archmage Arugal
				groups = {
					ach(631, {	-- Shadowfang Keep
						races = HORDE_ONLY,
					}),
					i(5442),	-- Head of Arugal
					i(6220),	-- Meteor Shard
					i(6324),	-- Robes of Arugal
					i(6392),	-- Belt of Arugal
				},
			}),
	},
});

