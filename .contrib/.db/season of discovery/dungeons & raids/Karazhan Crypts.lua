-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local TBC_THIS_IS_A_NEW_DUNGEON_ADDED_IN_DESCRIPTION = createLocalizationString({
	readable = "[TBC] This is a new dungeon added in SoD Phase 7. The current loot table is not accurat...",
	constant = "TBC_THIS_IS_A_NEW_DUNGEON_ADDED_IN_DESCRIPTION",
	export = true,
	text = {
		en = "[TBC] \nThis is a new dungeon added in SoD Phase 7.\nThe current loot table is not accurate. If you get items not in the boss drop, please report it in Discord #classic-errors.\n\nNOTE: Kharon drop all rewards, please do not report any that are known to be dropped by other bosses but not by Kharon.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "[燃烧的远征] \n这是探索赛季第7阶段新增的地下城。\n当前掉落表并不准确。如果你获得了不在首领掉落列表中的物品，请在Discord的#classic-errors频道反馈。\n\n注意：卡隆会掉落所有奖励，请不要反馈任何已知由其他首领掉落但卡隆不掉落的物品。",
		-- TODO: tw = "",
	},
});
local LOOT_FROM_LVL_ELITE_RED_DRAGON_IN_THE_DESCRIPTION = createLocalizationString({
	readable = "loot from lvl 60 Elite Red Dragon, in the right side of Wetland.",
	constant = "LOOT_FROM_LVL_ELITE_RED_DRAGON_IN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "loot from lvl 60 Elite Red Dragon, in the right side of Wetland.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由湿地右侧的60级精英红龙掉落。",
		-- TODO: tw = "",
	},
});
local THESE_ENCHANTS_ARE_LEARNED_FROM_AN_ENCRYPTED_TEXT_DESCRIPTION = createLocalizationString({
	readable = "These enchants are learned from an Encrypted Text inside Karazhan Crypts. Encrypted Tex...",
	constant = "THESE_ENCHANTS_ARE_LEARNED_FROM_AN_ENCRYPTED_TEXT_DESCRIPTION",
	export = true,
	text = {
		en = "These enchants are learned from an Encrypted Text inside Karazhan Crypts. Encrypted Texts are found throughout the dungeon and can be decyphered by enchanters and mages using enchanting materials or Comprehension Charms respectively. Once the text is decyphered, it becomes a scroll; click on it to learn the recipe. Although the enchanting recipes are in randomized locations, the materials needed to decypher them are fixed by enchant according to the list below. This is helpful to know so you don't waste materials trying to learn enchants you already have.\n\n1x Nexus Crystal\nEnchant 2H Weapon - Spellblasting\nEnchant Off-Hand - Excellent Spirit\nEnchant Off-Hand - Superior Intellect\n\n1x Large Brilliant Shard\nEnchant Off-Hand - Wisdom\nEnchant Shield - Critical Strike\nEnchant Shield - Excellent Stamina\n\n1x Greater Eternal Essence\nEnchant Cloak - Agility\nEnchant Bracer - Greater Spellpower\nEnchant Gloves - Superior Strength",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些附魔可以从卡拉赞墓穴中的“加密文本”处习得。加密文本遍布整个地下城，附魔师和法师可以分别使用附魔材料或“理解护符”来破译。破译后，文本会变成一卷卷轴；点击即可学习配方。虽然附魔配方的位置是随机的，但破译它们所需的材料与附魔的对应关系是固定的，如下表所示。了解这一点很有帮助，这样你就不会浪费材料去学习已经拥有的附魔。\n\n1个连结水晶\n附魔双手武器 - 法术爆破\n附魔副手 - 卓越精神\n附魔副手 - 强效智力\n\n1个大块魔光碎片\n附魔副手 - 智慧\n附魔盾牌 - 爆击\n附魔盾牌 - 卓越耐力\n\n1个强效不灭精华\n附魔披风 - 敏捷\n附魔护腕 - 强效法术强度\n附魔手套 - 强效力量",
		-- TODO: tw = "",
	},
});
local THERE_ARE_FAILED_APPRENTICES_LOCKED_IN_CELLS_THE_DESCRIPTION = createLocalizationString({
	readable = "There are 3 Failed Apprentices locked in cells. The Warden can be found patrolling the...",
	constant = "THERE_ARE_FAILED_APPRENTICES_LOCKED_IN_CELLS_THE_DESCRIPTION",
	export = true,
	text = {
		en = "There are 3 Failed Apprentices locked in cells. The Warden can be found patrolling the Prison, if you kill him, he drops Portcullis Key. You can use this key to free one of the Failed Apprentices",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "有3名“失败的学徒”被锁在牢房里。典狱官会在监狱区域巡逻，击杀他会掉落“吊闸钥匙”。你可以用这把钥匙解救其中一名失败的学徒。",
		-- TODO: tw = "",
	},
});
local IN_THE_LIBRARY_USE_THE_TORCH_TO_OPEN_DESCRIPTION = createLocalizationString({
	readable = "In the Library, use the torch to open the secret room behind the bookshelf. Mage, or Wa...",
	constant = "IN_THE_LIBRARY_USE_THE_TORCH_TO_OPEN_DESCRIPTION",
	export = true,
	text = {
		en = "In the Library, use the torch to open the secret room behind the bookshelf. Mage, or Warlock should speak to Alfwhit Grigdert. He will spawn a portal and teleport back up to the Dark Rider room. Speak with Alfwhit Grigdert again and the boss will spawn. He will give Mark of the Master, a 25% attackspeed & 25% castspeed for 15minutes, when killed",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在图书馆中，使用火把打开书架后面的密室。法师或术士应与阿尔夫维特·格里德特交谈。他会生成一个传送门，把你传送回上方的黑暗骑士房间。再次与阿尔夫维特·格里德特交谈，首领就会出现。击杀他会获得“大师印记”，在15分钟内提高25%攻击速度和25%施法速度。",
		-- TODO: tw = "",
	},
});
local PLAYERS_CAN_SUMMON_KHARON_BY_INTERACTING_WITH_DIALOGUES_DESCRIPTION = createLocalizationString({
	readable = "Players can summon Kharon by interacting with Dialogues of the Dead at his Altar. Kharo...",
	constant = "PLAYERS_CAN_SUMMON_KHARON_BY_INTERACTING_WITH_DIALOGUES_DESCRIPTION",
	export = true,
	text = {
		en = "Players can summon Kharon by interacting with Dialogues of the Dead at his Altar.\n\nKharon's loots are special, as it will loot an item from the loot table of all dungeon bosses, including the Opera, plus Kharon's own loots.\nKharon's exclusive loot is ilv86, which has an additional random 1 of 6 Enchantments",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "玩家可以在卡隆的祭坛处与“亡者对话”互动来召唤他。\n\n卡隆的战利品很特别，因为它会从所有地下城首领（包括歌剧院）的掉落表中各掉落一件物品，再加上卡隆自己的战利品。\n卡隆的专属战利品物品等级为86，并且会额外随机附带6种附魔中的1种。",
		-- TODO: tw = "",
	},
});
local TO_SUMMON_THE_DARK_RIDER_BOSS_YOU_WILL_DESCRIPTION = createLocalizationString({
	readable = "To summon the Dark Rider Boss, you will need to collect 3 Mysterious Relics - a Staff,...",
	constant = "TO_SUMMON_THE_DARK_RIDER_BOSS_YOU_WILL_DESCRIPTION",
	export = true,
	text = {
		en = "To summon the Dark Rider Boss, you will need to collect 3 Mysterious Relics - a Staff, Sword, and Scythe. Once you have these you can use them to summon Dark Rider in the Prison",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要召唤黑暗骑士首领，你需要收集3件神秘圣物——一根法杖、一把剑和一把镰刀。集齐后，你可以在监狱中使用它们召唤黑暗骑士。",
		-- TODO: tw = "",
	},
});

APPRENTICE = createHeader({
	readable = "Apprentice",
	text = {
		en = "Apprentice",
		de = "Lehrling",
		es = "Aprendiz",
		mx = "Aprendiz",
		fr = "Apprenti",
		-- TODO: it = "",
		ko = "수습생",
		pt = "Aprendiz",
		ru = "Ученик",
		cn = "学徒",
		tw = "(初級)學徒",
	},
	description = {
		en = "Only 1 of 3 Apprentices can be chosen to challenge.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "3名学徒中只有1名可被选中挑战。",
		tw = "3 名學徒中只能選 1 名接受挑戰。",
	},
});
local OPERA_OF_MALEDICTION = createHeader({
	readable = "Opera of Malediction",
	text = {
		en = "Opera of Malediction",
		de = "Oper der Verwünschung",
		es = "Ópera de la maldición",
		mx = "Ópera de imprecación",
		fr = "Opéra de malédiction",
		-- TODO: it = "",
		ko = "악심의 오페라",
		pt = "Ópera da Maldição",
		ru = "Проклятая опера",
		cn = "邪咒歌剧",
		tw = "詛咒歌劇",
	},
	description = {
		en = "1 of 3 Operas will be randomly selected every day.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每天会随机选取3场歌剧中的1场。",
		tw = "每天會隨機選出 3 場歌劇中的 1 場。",
	},
});

instanceroot(2875, applyclassicphase(SOD_PHASE_SEVEN, {	-- Karazhan Crypts
	description = TBC_THIS_IS_A_NEW_DUNGEON_ADDED_IN_DESCRIPTION,
	zoneTextAreaID = 16074,	-- Karazhan Crypts
	sourceQuest = 86970,
	coord = { 39.8, 73.6, DEADWIND_PASS },
	timeline = { ADDED_1_15_6 },
	lvl = 58,
	groups = {
		n(QUESTS, {
			q(86964, {	-- For Gold and Glory!
				provider = { "o", 509510 },	-- the Bulletin Board
				coord = { 81.3, 58.8, EASTERN_PLAGUELANDS },
				lvl = 60,
				groups = {
					objective(1, {
						provider = { "n", 237820 },	-- Deceased Adventurer
						coord = { 40.0, 74.2, DEADWIND_PASS },
					}),
				},
			}),
			q(86965, {	-- No Ordinary Shadows
				sourceQuest = 86964,	-- For Gold and Glory!
				qg = 237820,	-- Deceased Adventurer
				coord = { 40.0, 74.2, DEADWIND_PASS },
				lvl = 60,
				groups = {
					objective(1, {
						provider = { "n", 218920 },	-- Agent Keanna <Violet Eye>
						coord = { 52.0, 34.0, DEADWIND_PASS },
					}),
				},
			}),
			q(86966, {	-- Seeking Survivors
				sourceQuest = 86965,	-- No Ordinary Shadows
				qg = 218920,	-- Dalaran Agent <Violet Eye>
				coord = { 52.0, 34.0, DEADWIND_PASS },
				lvl = 60,
				groups = {
					objective(1, {
						provider = { "n", 237819 },
						coords = {
							{ 59.2, 73.4, DEADWIND_PASS },	-- Entrance of the Ogre Cave
							{ 65.2, 78.6, DEADWIND_PASS },	-- Injured Adventurer
						},
					}),
				},
			}),
			q(86967, {	-- To the Rescue
				sourceQuest = 86966,	-- Seeking Survivors
				qg = 237819,	-- Injured Adventurer
				coord = { 65.2, 78.6, DEADWIND_PASS },
				lvl = 60,
				groups = {
					objective(1, {
						provider = { "i", 235785 },	-- Deadwind Cage "Key"
						crs = {
							7372,	-- Deadwind Warlock
							7379,	-- Deadwind Ogre Mage
							7371,	-- Deadwind Mauler
							7369,	-- Deadwind Brute
						},
					}),
					objective(2, {
						provider = { "n", 237818 },	-- Harrison Jones
						coord = { 52.2, 34.2, DEADWIND_PASS },
					}),
				},
			}),
			q(86968, {	-- Are You Afraid of the Dark?
				sourceQuest = 86967,	-- To the Rescue
				qg = 237818,	-- Harrison Jones
				coord = { 52.2, 34.2, DEADWIND_PASS },
				lvl = 60,
			}),
			q(86969, {	-- The Hypothesis
				sourceQuest = 86968,	-- Are You Afraid of the Dark?
				qg = 218920,	-- Dalaran Agent <Violet Eye>
				coord = { 52.0, 34.6, DEADWIND_PASS },
				lvl = 60,
				groups = {
					i(236002),	-- List of Components
					objective(1, {	-- 0/1 Flame of Life
						description = LOOT_FROM_LVL_ELITE_RED_DRAGON_IN_THE_DESCRIPTION,
						provider = { "i", 235789 },	-- Flame of Life (QI!)
						crs = {
							1045,	-- Red Dragonspawn
							1047,	-- Red Scalebane
							1048,	-- Scalebane Lieutenant
							1049,	-- Wyrmkin Firebrand
							1050,	-- Scalebane Royal Guard
						},
					}),
					objective(2, {	-- 0/1 Ancient Ironwood Branch
						provider = { "i", 235787 },	-- Ancient Ironwood Branch (QI!)
						crs = {
							11489,	-- Tendris Warpwood
							226923,	-- Grimroot <The Mourning Guardian>
						},
					}),
					objective(3, {	-- 0/1 Enthusiastic Wisp
						provider = { "i", 235788 },	-- Enthusiastic Wisp (QI!)
						cr = 238431,	-- Enthusiastic Wisp
					}),
				},
			}),
			q(86970, {	-- Testing Our Hypothesis
				sourceQuest = 86969,	-- The Hypothesis
				qg = 218920,	-- Dalaran Agent <Violet Eye>
				coord = { 52.0, 34.6, DEADWIND_PASS },
				lvl = 60,
			}),
		}),
		d(DIFFICULTY.DUNGEON.NORMAL, {
		--	sharedDescription = "[TBC]\nIf the boss loot that is not in the boss's loot table, @NORPG on Discord.",
			groups = {
				n(COMMON_BOSS_DROPS, {	-- Common Boss Drops
					i(226404),	-- Tarnished Undermine Real
					i(238681, {	-- Dusty Bag
						i(22484),	-- Necrotic Rune
					}),
				}),
				n(PROFESSIONS, {
					prof(ENCHANTING, {
						n(238270, {	-- Encrypted Text
							description = THESE_ENCHANTS_ARE_LEARNED_FROM_AN_ENCRYPTED_TEXT_DESCRIPTION,
							groups = {
								r(1219577),	-- Enchant Off-Hand - Superior Intellect
								r(1219578),	-- Enchant Off-Hand - Excellent Spirit
								r(1219579),	-- Enchant Off-Hand - Wisdom
								r(1219580),	-- Enchant 2H Weapon - Spellblasting
								r(1219581),	-- Enchant Shield - Excellent Stamina
								r(1219586),	-- Enchant Gloves - Superior Strength
								r(1219587),	-- Enchant Cloak - Agility
								r(1220623),	-- Enchant Shield - Critical Strike
								r(1220624),	-- Enchant Bracer - Greater Spellpower
							},
						}),
					}),
				}),
				n(ZONE_DROPS, {
					i(236878),	-- Mysterious Relic (Sword)
					i(236879),	-- Mysterious Relic (Staff)
					n(238657, {	-- Crypt Dweller
						i(236880),	-- Mysterious Relic (Scythe)
					}),
					n(238511, {	-- The Gravekeeper
						i(237024),	-- Opera Ticket
					}),
					i(235867),	-- Scrap of Parchment
					i(236708),	-- Breastplate of Undead Slaying
					i(236709),	-- Chestguard of Undead Slaying
					i(236718),	-- Robe of Undead Cleansing
					i(236736),	-- Chestguard of Undead Cleansing
					i(236707),	-- Tunic of Undead Slaying
					i(236727),	-- Tunic of Undead Cleansing
					i(236721),	-- Robe of Undead Purification
					i(236730),	-- Tunic of Undead Purification
					i(236742),	-- Chestguard of Undead Purification
					i(236745),	-- Breastplate of Undead Purification
					i(236724),	-- Robe of Undead Warding
					i(236733),	-- Tunic of Undead Warding
					i(236739),	-- Chestguard of Undead Warding
					i(236748),	-- Breastplate of Undead Warding
					i(236716),	-- Bracers of Undead Cleansing
					i(236725),	-- Wristwraps of Undead Slaying
					i(236710),	-- Wristguards of Undead Slaying
					i(236712),	-- Bracers of Undead Slaying
					i(236740),	-- Wristguards of Undead Purification
					i(236737),	-- Wristguards of Undead Warding
					i(236743),	-- Bracers of Undead Purification
					i(236746),	-- Bracers of Undead Warding
					i(236734),	-- Wristguards of Undead Cleansing
					i(236731),	-- Wristwraps of Undead Warding
					i(236728),	-- Wristwraps of Undead Purification
					i(236722),	-- Bracers of Undead Warding
					i(236711),	-- Wristwraps of Undead Slaying
					i(236719),	-- Bracers of Undead Purification
					i(236710),	-- Wristguards of Undead Slaying
					i(236712),	-- Bracers of Undead Slaying
				}),
				n(APPRENTICE , {	-- Apprentice
					description = THERE_ARE_FAILED_APPRENTICES_LOCKED_IN_CELLS_THE_DESCRIPTION,
					groups = {
						n(238560, {		-- The Warden
							i(237011),	-- Portcullis Key
						}),
						n(COMMON_BOSS_DROPS, {	-- Common Boss Drops
							cost = { { "i", 237011, 1 } },	-- Portcullis Key
							crs = {
								238233,	-- Kaigy Maryla <The Failed Apprentice>
								238213,	-- Sairuh Maryla <The Failed Apprentice>
								238234,	-- Barian Maryla <The Failed Apprentice>
							},
							groups = {
								i(235894),	-- Doomsayer's Demise
								i(235880),	-- Pauper Soles
								i(235879),	-- Nimble Links
								i(235873),	-- Crypt's Keepers
							},
						}),
						n(238233, {	-- Kaigy Maryla <The Failed Apprentice>
							cost = { { "i", 237011, 1 } },	-- Portcullis Key
							groups = {
								i(235886),	-- Kaigy's Clasp
							},
						}),
						n(238213, {	-- Sairuh Maryla <The Failed Apprentice>
							cost = { { "i", 237011, 1 } },	-- Portcullis Key
							groups = {
								i(236782),	-- Sairuh's Collar
							},
						}),
						n(238234, {	-- Barian Maryla <The Failed Apprentice>
							cost = { { "i", 237011, 1 } },	-- Portcullis Key
							groups = {
								i(235887),	-- Barian's Choker
							},
						}),
					},
				}),
				n(OPERA_OF_MALEDICTION, {	-- Opera of Malediction
					i(235889),	-- Servant's Quarterstaff
					i(235883),	-- Well Diver's Stumble
					i(235878),	-- Malefic Belt
					i(235893),	-- Shadowbound Grimoire
					i(235870),	-- Rattlechain Helm
				}),
				n(238024, {	-- Creeping Malison	(5)
					i(235888),	-- Clobberclub
					i(235881),	-- Dreaded Treaders
					i(235885),	-- Ghastly Ring
					i(235884),	-- Spectral Signet
				}),
				n(237964, {	-- Harbinger of Sin	(0)
					i(235891),	-- Ol' Reliable
					i(235890),	-- Shadow Weaver's Needle
					i(235869),	-- The Master's Cowl
					i(235882),	-- Clattering Steps
				}),
				n(238678, {	--Unk'omon <The Winged Sorrow>
					description = IN_THE_LIBRARY_USE_THE_TORCH_TO_OPEN_DESCRIPTION,
					-- Nothing worth listining. Drops Felcloth, Demonic Rune, a sack of gems, random BoE greens/blues, and has a chance of dropping Sanctified armor
				}),
				n(237439, {	-- Kharon			(2)
					description = PLAYERS_CAN_SUMMON_KHARON_BY_INTERACTING_WITH_DIALOGUES_DESCRIPTION,
					groups = {
						i(235874),	-- Cultist's Handwraps
						i(236642),	-- Mender's Handwraps
						i(235875),	-- Gravedigger's Gloves
						i(235876),	-- Sinner's Handguards
						i(235877),	-- Fanatic's Gauntlets
						i(236645),	-- Lightwielder's Gauntlets
						i(236643),	-- Nightwatcher's Gloves
						i(236644),	-- Mourner's Handguards
					},
				}),
				n(238365, {	-- Dark Rider		(4)
					description = TO_SUMMON_THE_DARK_RIDER_BOSS_YOU_WILL_DESCRIPTION,
					cost = {
						{ "i", 236878, 1 },	-- Mysterious Relic (Sword)
						{ "i", 236879, 1 },	-- Mysterious Relic (Staff)
						{ "i", 236880, 1 },	-- Mysterious Relic (Scythe)
					},
					groups = {
						i(235892),	-- Darkrider's Spine
						i(235868),	-- Bulwark of Ire
						i(235872),	-- Stalker's Bands
						i(235871),	-- Clutching Death Helm
					},
				}),
				n(238678),	-- Unk'omon <The Winged Sorrow>	(6)
			},
		}),
	},
}));
