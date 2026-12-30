-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------

-- Descriptions used by this file.
local CAN_CONTAIN_PROFESSION_RECIPES_DESCRIPTION = createLocalizationString({
	readable = "Can contain profession recipes.",
	constant = "CAN_CONTAIN_PROFESSION_RECIPES_DESCRIPTION",
	export = true,
	text = {
		en = "Can contain profession recipes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可能包含专业技能配方。",
		-- TODO: tw = "",
	},
});
local TO_OPEN_THE_GATES_YOU_HAVE_TO_TELL_DESCRIPTION = createLocalizationString({
	readable = "To open the gates you have to tell Vol'jin you are ready to open the gates, and then cl...",
	constant = "TO_OPEN_THE_GATES_YOU_HAVE_TO_TELL_DESCRIPTION",
	export = true,
	text = {
		en = "To open the gates you have to tell Vol'jin you are ready to open the gates, and then click ONCE on the gong when it becomes interactable. Your character will keep auto-hitting it, and Vol'jin will open the gates.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要打开大门，你必须告诉沃金你准备好开启大门了，然后在锣可以交互时点击一次。你的角色会继续自动敲锣，沃金便会打开大门。",
		-- TODO: tw = "",
	},
});
local USE_AN_AMANI_HEX_STICK_ON_A_FOREST_EDC92_DESCRIPTION = createLocalizationString({
	readable = "Use an Amani Hex Stick on a Forest Frog for a chance to get vendors and bags of gold, a...",
	constant = "USE_AN_AMANI_HEX_STICK_ON_A_FOREST_EDC92_DESCRIPTION",
	export = true,
	text = {
		en = "Use an Amani Hex Stick on a Forest Frog for a chance to get vendors and bags of gold, as well as have Mojo spawn and hop into your bags.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "对森林蛙使用阿曼尼妖术棒，有机会获得商人和金币袋，还有可能让魔汁出现并跳进你的背包。",
		-- TODO: tw = "",
	},
});
local ENTER_THE_INSTANCE_AND_TALK_TO_VOLJIN_TO_DESCRIPTION = createLocalizationString({
	readable = "Enter the instance and talk to Vol'Jin to start the event and open the doors. You will...",
	constant = "ENTER_THE_INSTANCE_AND_TALK_TO_VOLJIN_TO_DESCRIPTION",
	export = true,
	text = {
		en = "Enter the instance and talk to Vol'Jin to start the event and open the doors. You will now have 15 minutes to defeat the first animal-boss of your choice. Any of the loa spirit bosses will do and there is no required order, but two of them will add extra time to the timer.\n\nKilling Nalorakk (bear) will add 5 minutes to your timer.\nKilling Akil'zon (eagle) will add 5 minutes to your timer.\nOther bosses will not grant additional time.\n\nThe loot from the event is dependent on the number of hostages you rescue, and spawns in containers near the hostage's cage upon release.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "进入副本并与沃金交谈以开始事件并打开大门。现在你有 15 分钟时间击败你选择的第一只动物首领。任何一位洛阿神灵首领都可以，没有固定顺序，但其中两位会为计时器增加额外时间。\n\n击杀纳洛拉克（熊）会为你的计时器增加 5 分钟。\n击杀埃基尔松（鹰）会为你的计时器增加 5 分钟。\n其他首领不会给予额外时间。\n\n事件掉落的战利品取决于你解救的人质数量，并在人质获救时生成在人质笼子附近的容器中。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_IS_FOUND_IN_THE_PRISONERS_LOOT_DESCRIPTION = createLocalizationString({
	readable = "This item is found in the prisoner's loot chest associated with the fourth animal boss...",
	constant = "THIS_ITEM_IS_FOUND_IN_THE_PRISONERS_LOOT_DESCRIPTION",
	export = true,
	text = {
		en = "This item is found in the prisoner's loot chest associated with the fourth animal boss you defeat within the time limit of the event.\n\nOnly one player can receive this within a given instance lockout.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此物品可在囚犯战利品宝箱中找到，该宝箱与你在事件时限内击败的第四只动物首领相关联。\n\n在同一个副本进度锁定中，只有一名玩家能获得此物品。",
		-- TODO: tw = "",
	},
});

local AKILZON = 186;
local NALORAKK = 187;
local JANALAI = 188;
local HALAZZI = 189;
local MALACRASS = 190;
local DAAKARA = 191;

------ EncounterToCRS ------
local EncounterToCRS = {
	[AKILZON] = { 23574 },	-- Akil'zon
	[NALORAKK] = { 23576 },	-- Nalorakk
	[JANALAI] = { 23578 },	-- Jan'alai
	[HALAZZI] = { 23577 },	-- Halazzi
	[MALACRASS] = { 24239 },	-- Hex Lord Malacrass
	[DAAKARA] = { 23863 },	-- Daakara
};

------ Boss Functions ------
local InstanceHelper = CreateInstanceHelper(EncounterToCRS)
local BossOnly, Difficulty =
InstanceHelper.BossOnly, InstanceHelper.Difficulty

root(ROOTS.Instances, expansion(EXPANSION.CATA, {
	applyclassicphase(CATA_PHASE_RISE_OF_THE_ZANDALARI, inst(77, {	-- Zul'Aman
		mapID = ZULAMAN,
		coord = { 81.8, 64.3, GHOSTLANDS },	-- Zul'Aman, Ghostlands
		_drop = { "isRaid" },	-- prevent merging isRaid from BC version
		timeline = { ADDED_4_1_0 },
		groups = {
			Difficulty(DIFFICULTY.DUNGEON.HEROIC).AddGroups({
				n(QUESTS, {
					q(29188, {	-- A Troll Among Trolls
						qg = 23761,	-- Prigmon
						u = REMOVED_FROM_GAME,
					}),
					q(29217, {	-- The Captive Scouts
						qg = 52933,	-- Blood Guard Hakkuz
						groups = {
							objective(1, {	-- 0/1 Hazlek rescued
								provider = { "n", 52939 },	-- Hazlek
							}),
							objective(2, {	-- 0/1 Bakkalzu rescued
								provider = { "n", 52941 },	-- Bakkalzu
							}),
							objective(3, {	-- 0/1 Norkani rescued
								provider = { "n", 52943 },	-- Norkani
							}),
							objective(4, {	-- 0/1 Kasha rescued
								provider = { "n", 52945 },	-- Kasha
							}),
						},
					}),
					q(29186, {	-- The Hex Lord's Fetish
						qg = 52925,	-- Witch Doctor T'wansi
						groups = {
							objective(1, {	-- 0/1 The Hex Lord's Fetish
								provider = { "i", 69264 },	-- The Hex Lord's Fetish
								cr = 24239,	-- Hex Lord Malacrass
							}),
							i(69595),	-- Fetish Greaves
							i(69594),	-- T'wansi's Handwraps
							i(69748),	-- Tattered Hexcloth Bag
							i(69596),	-- Voodoo Hunting Bow
						},
					}),
					q(11196, {	-- Warlord of the Amani
						qg = 52924,	-- Vol'jin
						groups = {
							objective(1, {	-- 0/1 Daakara slain
								provider = { "n", 23863 },	-- Daakara <The Invincible>
							}),
							i(69599),	-- Pauldrons of Ambition
							i(69598),	-- Robes of Dissention
							i(69597, { timeline = { REMOVED_5_0_4 } }),	-- Zulian Throwing Axe
						},
					}),
					q(29261, {	-- Zul'Aman Voodoo
						provider = { "o", 208549 },	-- Voodoo Pile
						requireSkill = ARCHAEOLOGY,
						isRepeatable = true,
						groups = {
							objective(1, {	-- 0/1 Troll Tablet
								provider = { "i", 63128 },	-- Troll Tablet
							}),
						},
					}),
				}),
				n(TREASURES, {
					o(181665, {	-- Burial Chest
						-- coords = {
						-- 	{ 64.5, 30.4, GHOSTLANDS },
						-- 	{ 62.7, 32.5, GHOSTLANDS },
						-- 	{ 58.8, 28.6, GHOSTLANDS },
						-- 	{ 62.9, 28.0, GHOSTLANDS },
						-- },
						groups = {
							i(23923),	-- Amani Sacrificial Dagger
							i(29518),	-- Amani Scimitar
						},
					}),
				}),
				n(VENDORS, {
					n(52915, {	-- Harald
						cost = { { "i", 33865, 1 } },	-- Amani Hex Stick
						groups = {
							i(33926, {	-- Sealed Scroll Case
								-- #if BEFORE 4.1.0
								description = CAN_CONTAIN_PROFESSION_RECIPES_DESCRIPTION,	-- Only applies for the TBC version of Zul'Aman.
								-- #endif
							}),
						},
					}),
					n(52924, {	-- Vol'jin (Not a Vendor, but a placeholder for information.)
						description = TO_OPEN_THE_GATES_YOU_HAVE_TO_TELL_DESCRIPTION,
					}),
				}),
				n(ZONE_DROPS, {
					i(69801, {	-- Amani Armguards
						crs = {
							23584,	-- Amani Bear
							23834,	-- Amani Dragonhawk
							24530,	-- Amani Elder Lynx
							24043,	-- Amani Lynx
							24064,	-- Amani Lynx Cub
							23542,	-- Amani'shi Axe Thrower
							24059,	-- Amani'shi Beast Tamer
							24374,	-- Amani'shi Berserker
							23596,	-- Amani'shi Flame Caster
							23597,	-- Amani'shi Guardian
							24065,	-- Amani'shi Handler
							24175,	-- Amani'shi Lookout
							23581,	-- Amani'shi Medicine Man
							23586,	-- Amani'shi Scout
							24549,	-- Amani'shi Tempest
							23774,	-- Amani'shi Trainer
							23582,	-- Amani'shi Tribesman
							23580,	-- Amani'shi Warbringer
							24138,	-- Tamed Amani Crocolisk
						},
					}),
					i(33865),	-- Amani Hex Stick
					i(69802),	-- Band of the Gurubashi Berserker
					i(69797, {	-- Charmbinder Grips
						crs = {
							23584,	-- Amani Bear
							23834,	-- Amani Dragonhawk
							24530,	-- Amani Elder Lynx
							24043,	-- Amani Lynx
							24064,	-- Amani Lynx Cub
							23542,	-- Amani'shi Axe Thrower
							24059,	-- Amani'shi Beast Tamer
							24374,	-- Amani'shi Berserker
							23596,	-- Amani'shi Flame Caster
							23597,	-- Amani'shi Guardian
							24065,	-- Amani'shi Handler
							23581,	-- Amani'shi Medicine Man
							23586,	-- Amani'shi Scout
							24549,	-- Amani'shi Tempest
							23774,	-- Amani'shi Trainer
							23582,	-- Amani'shi Tribesman
							23580,	-- Amani'shi Warbringer
							24138,	-- Tamed Amani Crocolisk
						},
					}),
					i(69803, {	-- Gurubashi Punisher
						crs = {
							130241,	-- Zandalari Archon
							130243,	-- Zandalari Hierophant
							130245,	-- Zandalari Juggernaut
						},
					}),
					i(69798, {	-- Knotted Handwraps
						crs = {
							23584,	-- Amani Bear
							23834,	-- Amani Dragonhawk
							24530,	-- Amani Elder Lynx
							24043,	-- Amani Lynx
							24064,	-- Amani Lynx Cub
							23542,	-- Amani'shi Axe Thrower
							24059,	-- Amani'shi Beast Tamer
							24374,	-- Amani'shi Berserker
							23596,	-- Amani'shi Flame Caster
							23597,	-- Amani'shi Guardian
							24065,	-- Amani'shi Handler
							23581,	-- Amani'shi Medicine Man
							23586,	-- Amani'shi Scout
							24549,	-- Amani'shi Tempest
							23774,	-- Amani'shi Trainer
							23582,	-- Amani'shi Tribesman
							23580,	-- Amani'shi Warbringer
							24138,	-- Tamed Amani Crocolisk
						},
					}),
					i(69799),	-- Quickfinger Ring
				}),
				n(24396, {	-- Forest Frog
					description = USE_AN_AMANI_HEX_STICK_ON_A_FOREST_EDC92_DESCRIPTION,
					cost = { { "i", 33865, 1 } },	-- Amani Hex Stick
					groups = {
						i(33931),	-- Amani Charm of Mighty Mojo
						i(33930),	-- Amani Charm of the Bloodletter
						i(33933),	-- Amani Charm of the Raging Defender
						i(33932),	-- Amani Charm of the Witch Doctor
						i(33993, { timeline = { ADDED_2_3_0 } }),	-- Mojo (PET!)
						ach(5761, {	-- Hex Mix
							crit(16836, {	-- Rosa saved.
								provider = { "n", 52905 },	-- Rosa
							}),
							crit(16837, {	-- Eulinda saved.
								provider = { "n", 52914 },	-- Eulinda
							}),
							crit(16838, {	-- Lenzo saved.
								provider = { "n", 52917 },	-- Lenzo
							}),
							crit(16839, {	-- Melasong saved.
								provider = { "n", 52916 },	-- Melasong
							}),
							crit(16840, {	-- Harald saved.
								provider = { "n", 52915 },	-- Harald
							}),
							crit(16841, {	-- Relissa saved.
								provider = { "n", 52912 },	-- Relissa
							}),
							crit(16842, {	-- Kaldrick saved.
								provider = { "n", 52918 },	-- Kaldrick
							}),
							crit(16843, {	-- Arinoth saved.
								provider = { "n", 52919 },	-- Arinoth
							}),
							crit(16844, {	-- Micah saved.
								provider = { "n", 52910 },	-- Micah
							}),
							crit(16845, {	-- Tyllan saved.
								provider = { "n", 52909 },	-- Tyllan
							}),
							crit(16846, {	-- Mawago saved.
								provider = { "n", 52920 },	-- Mawago
							}),
							crit(16847, {	-- Melissa saved.
								provider = { "n", 52947 },	-- Melissa
							}),
						}),
					},
				}),
				n(ZULAMAN_TIMED_EVENT, {
					description = ENTER_THE_INSTANCE_AND_TALK_TO_VOLJIN_TO_DESCRIPTION,
					nomerge = true,
					groups = {
						n(ZULAMAN_CHEST_1, {
							i(69886),	-- Bag of Coins
						}),
						n(ZULAMAN_CHEST_2, {
							i(69587),	-- Chestplate of Hubris
							i(69584),	-- Recovered Cloak of Frostheim
							i(69588),	-- Skullcrusher Warboots
							i(69586),	-- Two-Toed Boots
							i(69585),	-- Wristwraps of Madness
						}),
						n(ZULAMAN_CHEST_3, {
							i(69593),	-- Battleplate of the Amani Empire
							i(69589),	-- Leggings of Dancing Blades
							i(69590),	-- Mojo-Mender's Gloves
							i(69592),	-- Reforged Trollbane
							i(69591),	-- Voodoo Hexblade
						}),
						n(ZULAMAN_CHEST_4, {
							description = THIS_ITEM_IS_FOUND_IN_THE_PRISONERS_LOOT_DESCRIPTION,
							groups = {
								ach(5858),	-- Bear-ly Made It
								i(69747),	-- Amani Battle Bear (MOUNT!)
							},
						}),
					},
				}),
				n(ZULAMAN_TIMED_EVENT, {
					sharedDescription = "Stay with the captives after their release to get additional loot.",
					groups = {
						n(52941),	-- Bakkalzu
						n(52939),	-- Hazlek
						n(52945),	-- Kasha
						n(52943),	-- Norkani
					},
				}),
				BossOnly(AKILZON, {
					i(69552),	-- Bracers of Hidden Purpose
					i(69551),	-- Feathers of Akil'zon
					i(69550),	-- Leggings of Ancient Magics
					i(69553),	-- Talonguard Band
					i(69549),	-- Wristguards of the Predator
				}),
				BossOnly(NALORAKK, {
					i(69556),	-- Armbands of the Bear Spirit
					i(69555),	-- Boots of the Ursine
					i(69557),	-- Jungle Striders
					i(69554),	-- Pauldrons of Nalorakk
					i(69558),	-- Spiritshield Mask
				}),
				BossOnly(JANALAI, {
					i(69559),	-- Amani'shi Bracers
					i(69562),	-- Boots of Bad Mojo
					i(69561),	-- Hawkscale Waistguard
					i(69560),	-- Jan'alai's Spaulders
					i(69563),	-- Ring of the Numberless Brood
				}),
				BossOnly(HALAZZI, {
					ach(5750),	-- Tunnel Vision
					i(69565),	-- Breastplate of Primal Fury
					i(69568),	-- Shadowmender Wristguards
					i(69566),	-- Shimmerclaw Band
					i(69564),	-- The Savager's Mask
					i(69567),	-- Wristwraps of Departed Spirits
				}),
				BossOnly(MALACRASS, {
					i(69572),	-- Hex Lord's Bloody Cloak
					i(69762),	-- Miniature Voodoo Mask
					i(69573),	-- Pauldrons of Sacrifice
					i(70080),	-- Reforged Heartless
					i(69569),	-- Shadowtooth Trollskin Breastplate
					i(69571),	-- Soul Drain Signet
					i(69570),	-- Waistband of Hexes
				}),
				BossOnly(DAAKARA, {
					ach(5769),	-- Heroic: Zul'Aman
					ach(5771),	-- Heroic: Zul'Aman Guild Run
					ach(5760),	-- Ring Out!
					i(69579),	-- Amani Headdress
					i(69581),	-- Amani Scepter of Rites
					i(69577),	-- Collar of Bones
					i(69576),	-- Headdress of Sharpened Vision
					i(69578),	-- Hexing Robes
					i(69583),	-- Legguards of the Unforgiving
					i(69575),	-- Mace of the Sacrificed
					i(69580),	-- Mask of Restless Spirits
					i(69582),	-- Skullpiercer Pauldrons
					i(69574),	-- Tusked Shoulderpads
				}),
			}),
		},
	})),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	inst(77, {
		_drop = { "isRaid" },	-- prevent merging isRaid from BC version
		groups = {
			q(35443),	-- Zul'Aman Reward Quest - Heroic completion
		},
	}),
}));
