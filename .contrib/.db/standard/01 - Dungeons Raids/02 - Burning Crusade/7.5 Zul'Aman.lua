-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local LOCATED_IN_THE_BIG_HUT_JUST_SOUTHEAST_OF_DESCRIPTION = createLocalizationString({
	readable = "Located in the big hut just southeast of Halazzi's room.",
	constant = "LOCATED_IN_THE_BIG_HUT_JUST_SOUTHEAST_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Located in the big hut just southeast of Halazzi's room.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于哈尔拉兹房间东南方不远处的大棚屋里。",
		-- TODO: tw = "",
	},
});
local RIGHT_SIDE_BEFORE_BEAR_BOSS_DESCRIPTION = createLocalizationString({
	readable = "Right side before bear boss.",
	constant = "RIGHT_SIDE_BEFORE_BEAR_BOSS_DESCRIPTION",
	export = true,
	text = {
		en = "Right side before bear boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "熊神首领前的右侧。",
		-- TODO: tw = "",
	},
});
local WARNING_THIS_WILL_DESPAWN_IF_YOU_LEAVE_THE_DESCRIPTION = createLocalizationString({
	readable = "WARNING: This will despawn if you leave the instance!",
	constant = "WARNING_THIS_WILL_DESPAWN_IF_YOU_LEAVE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "WARNING: This will despawn if you leave the instance!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "警告：如果你离开副本，它会消失！",
		-- TODO: tw = "",
	},
});
local USE_AN_AMANI_HEX_STICK_ON_A_FOREST_DESCRIPTION = createLocalizationString({
	readable = "Use an Amani Hex Stick on a Forest Frog for a chance to have Mojo spawn and hop into yo...",
	constant = "USE_AN_AMANI_HEX_STICK_ON_A_FOREST_DESCRIPTION",
	export = true,
	text = {
		en = "Use an Amani Hex Stick on a Forest Frog for a chance to have Mojo spawn and hop into your bags.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "对森林蛙使用阿曼尼妖术杖，有机会使魔汁出现并跳进你的背包。",
		-- TODO: tw = "",
	},
});
local THE_EVENT_STARTS_AS_SOON_AS_YOU_OPEN_DESCRIPTION = createLocalizationString({
	readable = "The event starts as soon as you open the gate. You now have 20 minutes to defeat the fi...",
	constant = "THE_EVENT_STARTS_AS_SOON_AS_YOU_OPEN_DESCRIPTION",
	export = true,
	text = {
		en = "The event starts as soon as you open the gate. You now have 20 minutes to defeat the first animal-boss of your choice. Any of the loa spirit bosses will do and there is no required order, however killing Nalorakk will add 15 minutes and killing Akil'zon will add an additional 10 minutes to your timer. This is generally why players kill these two bosses first.\n\nThe loot from the event is dependent on the number of hostages you rescue, not which chest you loot first.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "打开大门后事件即刻开始。你需要在20分钟内击败任选的第一位动物首领。任意一位神灵首领都可以，没有规定的击杀顺序；不过击杀纳洛拉克会为你的计时增加15分钟，击杀埃基尔松则会额外增加10分钟。这通常就是玩家们先击杀这两位首领的原因。\n\n该事件的战利品取决于你营救的人质数量，而不是你先打开哪个箱子。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_COULD_ONLY_BE_FOUND_AFTER_THE_DESCRIPTION = createLocalizationString({
	readable = "This item could only be found after the fourth animal boss had been defeated within the...",
	constant = "THIS_ITEM_COULD_ONLY_BE_FOUND_AFTER_THE_DESCRIPTION",
	export = true,
	text = {
		en = "This item could only be found after the fourth animal boss had been defeated within the required time limit for the event.\n\nOnly one player can receive this within a given raid lockout.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此物品只能在活动规定时限内击败第四个动物首领后找到。\n\n在每个团队副本锁定周期内，只有一名玩家能获得此物品。",
		-- TODO: tw = "",
	},
});
local TO_OBTAIN_THIS_TALK_TO_BUDD_NEDRECK_AFTER_DESCRIPTION = createLocalizationString({
	readable = "To obtain this, talk to Budd Nedreck after completing 'Promises, Promises...', click th...",
	constant = "TO_OBTAIN_THIS_TALK_TO_BUDD_NEDRECK_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "To obtain this, talk to Budd Nedreck after completing 'Promises, Promises...', click the dialog \"You gave the crew disguises?\", and look in your inventory.\n\n|Cffff0000WARNING: If you complete 'X Marks... Your Doom!' this option is NOT available to you!|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要获得此物品，请在完成“承诺，承诺……”后与巴德·内德雷克对话，点击对话选项“你给船员们发了伪装？”，然后查看你的背包。\n\n|Cffff0000警告：如果你完成了“叉号标记……你的末日！”，此选项将无法选择！|r",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.TBC, applyclassicphase(TBC_PHASE_FOUR, {
	inst(77, {	-- Zul'Aman
		lore = "When the high elves were first exiled and landed in Lordaeron, they met violent clashes with the forest trolls, who viewed them as defiling their homeland. At the time of the founding of Quel'Thalas, the Amani Empire was the most powerful empire in the Eastern Kingdoms; they still held much of northern Lordaeron in their territorial grasp.\n\nEventually, the high elves joined with the humans of Arathor and defeated the forest trolls in an immense battle that signaled the end of the forest trolls' empire. The Amani would never recover enough to extend their land beyond their home province of Zul'Aman, but they continued to be an enemy of humans and elves for thousands of years.\n\nZul'jin, planning to take revenge against Quel'Thalas, saw the opportunity when most of the blood elves and Horde were busy fighting on Outland. He had his champions harness the power of the loa with the help of the cunning Hex Lord Malacrass.",
		-- #if BEFORE WRATH
		zoneTextAreaID = 3805,	-- Zul'Aman
		-- #endif
		mapID = ZULAMAN,
		coord = { 81.8, 64.3, GHOSTLANDS },	-- Zul'Aman, Ghostlands
		isRaid = true,
		timeline = { ADDED_2_3_0, REMOVED_4_1_0 },
		lvl = lvlsquish(68, 68, 30),
		groups = {
			-- #if AFTER CATA
			d(DIFFICULTY.DUNGEON.NORMAL , {	-- Legacy
			-- #endif
				n(QUESTS, {
					q(11165, {	-- A Troll Among Trolls
						sourceQuest = 11164,	-- Tuskin' Raiders
						qg = 23761,	-- Prigmon
						coord = { 71.0, 68.9, GHOSTLANDS },
						-- #if BEFORE CATA
						lvl = 70,
						-- #endif
					}),
					q(11178, {	-- Blood of the Warlord
						qs = 33102,	-- Blood of Zul'jin (QS!)
						maps = { GHOSTLANDS },
						-- #if BEFORE CATA
						lvl = 70,
						-- #endif
					}),
					q(11171, {	-- Hex Lord? Hah!
						sourceQuest = 11166,	-- X Marks... Your Doom!
						qg = 23559,	-- Budd
						coord = { 70.3, 67.8, GHOSTLANDS },
						-- #if BEFORE CATA
						lvl = 70,
						-- #endif
						groups = {
							objective(1, {	-- Hex Lord Malacrass slain
								provider = { "n", 24239 },	-- Hex Lord Malacrass
							}),
							-- #if BEFORE CATA
							BADGE_OF_JUSTICE(5),	-- Badge of Justice x5
							-- #endif
						},
					}),
					q(11130, {	-- Oooh, Shinies!
						qg = 19227,	-- Griftah
						qi = 33010,	-- Griftah's Note
						coord = { 65.6, 68.8, SHATTRATH_CITY },
						isBreadcrumb = true,
						-- #if BEFORE CATA
						lvl = 70,
						-- #endif
					}),
					q(11195, {	-- Playin' With Dolls
						-- #if BEFORE CATA
						description = LOCATED_IN_THE_BIG_HUT_JUST_SOUTHEAST_OF_DESCRIPTION,
						lvl = 70,
						-- #endif
						sourceQuest = 11165,	-- A Troll Among Trolls
						qg = 23897,	-- Zungam
						qi = 33107,	-- Tattered Voodoo Doll
						coord = { 59.3, 36.6, ZULAMAN },
						groups = {
							i(34256),	-- Charmed Amani Jewel
						},
					}),
					q(11132, {	-- Promises, Promises...
						sourceQuest = 11130,	-- Oooh, Shinies!
						qg = 23559,	-- Budd
						coord = { 70.3, 67.8, GHOSTLANDS },
						-- #if BEFORE CATA
						lvl = 70,
						-- #endif
						groups = {
							objective(1, {	-- 0/1 Budd's Map of Zul'Aman
								providers = {
									{ "i",  33013 },	-- Budd's Map of Zul'Aman
									{ "o", 186733 },	-- The Map of Zul'Aman
								},
								description = RIGHT_SIDE_BEFORE_BEAR_BOSS_DESCRIPTION,
							}),
							i(34067),	-- Tattered Hexcloth Sack
						},
					}),
					q(11164, {	-- Tuskin' Raiders
						sourceQuest = 11130,	-- Oooh, Shinies!
						qg = 23761,	-- Prigmon
						coord = { 71.0, 68.9, GHOSTLANDS },
						-- #if BEFORE CATA
						lvl = 70,
						-- #endif
						groups = {
							objective(1, {	-- 0/10 Forest Troll Tusk
								provider = { "i", 33106 },	-- Forest Troll Tusk
								crs = {
									23542,	-- Amani'shi Axe Thrower
									24059,	-- Amani'shi Beast Tamer
									24374,	-- Amani'shi Berserker
									23596,	-- Amani'shi Flame Caster
									23581,	-- Amani'shi Medicine Man
									24180,	-- Amani'shi Protector
									24549,	-- Amani'shi Tempest
									23774,	-- Amani'shi Trainer
									23582,	-- Amani'shi Tribesman
									23580,	-- Amani'shi Warbringer
									24179,	-- Amani'shi Wind Walker
									33107,	-- Tattered Voodoo Doll
								},
							}),
						},
					}),
					q(11163, {	-- Undercover Sister
						sourceQuest = 11178,	-- Blood of the Warlord
						qg = 23858,	-- Donna Brascoe
						coord = { 70.5, 68.3, GHOSTLANDS },
						-- #if BEFORE CATA
						lvl = 70,
						groups = {
							BADGE_OF_JUSTICE(10),	-- Badge of Justice x10
						},
						-- #endif
					}),
					q(11166, {	-- X Marks... Your Doom!
						sourceQuest = 11132,	-- Promises, Promises...
						qg = 23559,	-- Budd
						coord = { 70.3, 67.8, GHOSTLANDS },
						-- #if BEFORE CATA
						lvl = 70,
						groups = {
							objective(1, {	-- Examine Halazzi's chamber
								coord = { 52.2, 21.3, ZULAMAN },
							}),
							objective(2, {	-- Examine Jan'alai's platform
								coord = { 47.1, 75.0, ZULAMAN },
							}),
							objective(3, {	-- Examine Akil'zon's platform
								coord = { 27.3, 25.1, ZULAMAN },
							}),
						},
						-- #endif
					}),
				}),
				n(ZONE_DROPS, {
					i(33865, {	-- Amani Hex Stick
						-- #if BEFORE CATA
						description = WARNING_THIS_WILL_DESPAWN_IF_YOU_LEAVE_THE_DESCRIPTION,
						-- #endif
					}),
				}),
				n(COMMON_BOSS_DROPS, {
					i(33307),	-- Formula: Enchant Weapon - Executioner (RECIPE!)
				}),
				n(24396, {	-- Forest Frog
					description = USE_AN_AMANI_HEX_STICK_ON_A_FOREST_DESCRIPTION,
					cost = { { "i", 33865, 1 } },	-- Amani Hex Stick
					groups = {
						i(33993),	-- Mojo (PET!)
						i(33931),	-- Amani Charm of Mighty Mojo
						i(33930),	-- Amani Charm of the Bloodletter
						i(33933),	-- Amani Charm of the Raging Defender
						i(33932),	-- Amani Charm of the Witch Doctor
					},
				}),
				n(ZULAMAN_TIMED_EVENT, {
					description = THE_EVENT_STARTS_AS_SOON_AS_YOU_OPEN_DESCRIPTION,
					groups = {
						n(ZULAMAN_CHEST_1, {
							i(33489),	-- Mantle of Ill Intent
							i(33481),	-- Pauldrons of Stone Resolve
							i(33590),	-- Cloak of Fiends
							i(33591),	-- Shadowcaster's Drape
							i(33480),	-- Cord of Braided Troll Hair
							i(33483),	-- Life-Step Belt
							i(33971),	-- Elunite Imbued Leggings
							i(33805),	-- Shadowhunter's Treads
						}),
						n(ZULAMAN_CHEST_2, {
							i(33494),	-- Amani Divining Staff
							i(33495),	-- Rage
							i(33490),	-- Staff of Dark Mending
							i(33492),	-- Trollbane
							i(33491),	-- Tuskbreaker
							i(33493),	-- Umbral Shiv
						}),
						n(ZULAMAN_CHEST_3, {
							i(33497),	-- Mana Attuned Band
							i(33500),	-- Signet of Eternal Life
							i(33499),	-- Signet of the Last Defender
							i(33496),	-- Signet of Primal Wrath
							i(33498),	-- Signet of the Quiet Forest
						}),
						n(ZULAMAN_CHEST_4, {
							description = THIS_ITEM_COULD_ONLY_BE_FOUND_AFTER_THE_DESCRIPTION,
							groups = {
								ach(430, {	-- Amani War Bear
									provider = { "i", 33809 },	-- Amani War Bear
									timeline = { REMOVED_3_0_2 },
									filterID = MOUNTS,
								}),
								i(33809, {	-- Amani War Bear (MOUNT!)
									timeline = { REMOVED_3_0_2 },
								}),
							},
						}),
					},
				}),
				n(VENDORS, {
					n(23559, {	-- Budd
						coord = { 71.0, 67.2, GHOSTLANDS },
						groups = {
							i(33105, {	-- Budd's Guise of Zul'aman
								description = TO_OBTAIN_THIS_TALK_TO_BUDD_NEDRECK_AFTER_DESCRIPTION,
								sourceQuest = 11132,	-- Promises, Promises...
								timeline = { ADDED_2_3_0, REMOVED_4_0_1 },	-- Conditionally removed based on quest progress.
							}),
						},
					}),
				}),
				e(186, {	-- Akil'zon
					creatureID = 23574,
					groups = {
						i(33214),	-- Akil'zon's Talonblade
						i(33283),	-- Amani Punisher
						i(33286),	-- Mojo-Mender's Mask
						i(33281),	-- Brooch of Nature's Mercy
						i(33215),	-- Bloodstained Elven Battlevest
						i(33216),	-- Chestguard of Hidden Purpose
						i(33293),	-- Signet of Ancient Magics
					},
				}),
				e(187, {	-- Nalorakk
					creatureID = 23576,
					groups = {
						i(33640),	-- Fury
						i(33327),	-- Mask of Introspection
						i(33206),	-- Pauldrons of Primal Fury
						i(33203),	-- Robes of Heavenly Purpose
						i(33285),	-- Fury of the Ursine
						i(33211),	-- Bladeangel's Money Belt
						i(33191),	-- Jungle Stompers
						i(33013, {	-- The Map of Zul'Aman
							coord = { 31.6, 87.7, ZULAMAN },
						}),
					},
				}),
				e(188, {	-- Jan'alai
					creatureID = 23578,
					groups = {
						i(33354),	-- Wub's Cursed Hexblade
						i(33326),	-- Bulwark of the Amani Empire
						i(33332),	-- Enamelled Disc of Mojo
						i(33356),	-- Helm of Natural Regeneration
						i(33328),	-- Arrow-Fall Chestguard
						i(33329),	-- Shadowtooth Trollskin Cuirass
						i(33357),	-- Footpads of Madness
					},
				}),
				e(189, {	-- Halazzi
					creatureID = 23577,
					groups = {
						i(33297),	-- The Savage's Choker
						i(33300),	-- Shoulderpads of Dancing Blades
						i(33299),	-- Spaulders of the Advocate
						i(33317),	-- Robe of Departed Spirits
						i(33322),	-- Shimmer-Pelt Vest
						i(33533),	-- Avalanche Leggings
						i(33303),	-- Skullshatter Warboots
					},
				}),
				e(190, {	-- Hex Lord Malacrass
					creatureID = 24239,
					groups = {
						i(33389),	-- Dagger of Bad Mojo
						i(33388),	-- Heartless
						i(33298),	-- Prowler's Strikeblade
						i(33465),	-- Staff of Primal Fury
						i(33421),	-- Battleworn Tuskguard
						i(33432),	-- Coif of the Jungle Stalker
						i(33453),	-- Hood of Hexing
						i(33463),	-- Hood of the Third Eye
						i(33464),	-- Hex Lord's Voodoo Pauldrons
						i(33592),	-- Cloak of Ancient Rituals
						i(33446),	-- Girdle of Stromgarde's Hope
						i(33829),	-- Hex Shrunken Head
						i(34029),	-- Tiny Voodoo Mask
						i(33828),	-- Tome of Diabolic Remedy
					},
				}),
				e(191, {	-- Zul'jin [Old ID: 23863, they reused it for Daakara in the Cata remake]
					crs = {
						-- #if AFTER BFA
						130255,	-- NEW ID from BFA
						-- #else
						23863,	-- OLD ID from TBC
						-- #endif
					},
					hideText = true,
					groups = {
						ach(691),	-- Zul'Aman: Defeat Zul'jin in the Zul'Aman raid.
						i(33102),	-- Blood of Zul'jin
						i(33474),	-- Ancient Amani Longbow
						i(33467),	-- Blade of Twisted Visions
						i(33476),	-- Cleaver of the Unforgiving
						i(33468),	-- Dark Blessing
						i(33478),	-- Jin'rohk, The Great Apocalypse
						i(33479),	-- Grimgrin Faceguard
						i(33473),	-- Chestguard of the Warlord
						i(33469),	-- Hauberk of the Empire's Champion
						i(33471),	-- Two-Toed Sandals
						i(33830),	-- Ancient Aqir Artifact
						i(33831),	-- Berserker's Call
						i(33466),	-- Loop of Cursed Bones
					},
				}),
			-- #if AFTER CATA
			}),
			-- #endif
		},
	}),
})));
