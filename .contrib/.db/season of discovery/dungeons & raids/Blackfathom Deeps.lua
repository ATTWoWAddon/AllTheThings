-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local PROTIP_COMPLETING_THIS_QUEST_GIVES_YOU_A_PORTAL_DESCRIPTION = createLocalizationString({
	readable = "PROTIP: Completing this quest gives you a portal to BFD!",
	constant = "PROTIP_COMPLETING_THIS_QUEST_GIVES_YOU_A_PORTAL_DESCRIPTION",
	export = true,
	text = {
		en = "PROTIP: Completing this quest gives you a portal to BFD!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "小提示：完成此任务会给予你一个通往黑暗深渊的传送门！",
		-- TODO: tw = "",
	},
});
local AFTER_DEALING_WITH_AKUMAI_YOU_CAN_HEAD_BACK_DESCRIPTION = createLocalizationString({
	readable = "After dealing with Aku'mai, you can head back to Lady Sarevess' cave and delve deeper,...",
	constant = "AFTER_DEALING_WITH_AKUMAI_YOU_CAN_HEAD_BACK_DESCRIPTION",
	export = true,
	text = {
		en = "After dealing with Aku'mai, you can head back to Lady Sarevess' cave and delve deeper, now that the waterfall is gone. At the very end of the cave, you will be able to loot the recipes from a table.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "解决阿库麦尔之后，你可以回到萨利维丝夫人的洞穴并深入探索，此时瀑布已经消失。在洞穴最深处，你可以从一张桌子上拾取那些配方。",
		-- TODO: tw = "",
	},
});
local THE_TWILIGHT_ARMOR_SETS_CAN_DROP_FROM_ANY_DESCRIPTION = createLocalizationString({
	readable = "The Twilight armor sets can drop from any of the last 4 bosses.",
	constant = "THE_TWILIGHT_ARMOR_SETS_CAN_DROP_FROM_ANY_DESCRIPTION",
	export = true,
	text = {
		en = "The Twilight armor sets can drop from any of the last 4 bosses.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "暮光护甲套装可以从最后4个首领中的任意一个身上掉落。",
		-- TODO: tw = "",
	},
});
local BARON_AQUANIS_SITS_STATIONARY_ATOP_THREE_BROKEN_PLATFORMS_DESCRIPTION = createLocalizationString({
	readable = "Baron Aquanis sits stationary atop three broken platforms, and raid members must dodge...",
	constant = "BARON_AQUANIS_SITS_STATIONARY_ATOP_THREE_BROKEN_PLATFORMS_DESCRIPTION",
	export = true,
	text = {
		en = "Baron Aquanis sits stationary atop three broken platforms, and raid members must dodge his mechanics to avoid being thrown into the water and possibly aggroing extra enemies - Bubble Beam knocks enemies in front of him, and Depth Charge knocks back anyone close to the target! In addition to this, players must jump through platforms to avoid Torrential Downpour damage.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阿奎尼斯男爵静止地坐在三座残破的平台上，团队成员必须躲开他的技能，以免被抛入水中并可能引来额外的敌人——气泡光束会击退他面前的敌人，深水炸弹则会击退目标附近的任何人！除此之外，玩家必须在平台间跳跃以躲避暴雨倾盆的伤害。",
		-- TODO: tw = "",
	},
});
local GHAMOO_RA_PATROLS_AROUND_AN_ISLAND_AND_REQUIRES_DESCRIPTION = createLocalizationString({
	readable = "Ghamoo-ra patrols around an island and requires clearing around the area before being e...",
	constant = "GHAMOO_RA_PATROLS_AROUND_AN_ISLAND_AND_REQUIRES_DESCRIPTION",
	export = true,
	text = {
		en = "Ghamoo-ra patrols around an island and requires clearing around the area before being engageed. In the fight itself, tanks must taunt swap to avoid massive stacks of Crunch Armor, while other members of the raid must deal with Ghamoo-ra's shield, Aqua Shell - Deal damage to break it. Once Aqua Shell is broken, DPS the turtle down while dealing with massive raid-wide damage!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "加摩拉在一座岛屿周围巡逻，在与其交战前需要清理周边区域。战斗本身中，坦克必须通过嘲讽换手来避免“碾碎护甲”层数过高，同时团队中的其他成员必须处理加摩拉的护盾“水之甲壳”——造成伤害将其打破。一旦水之甲壳被打破，就一边应对大量的全团伤害，一边集火击杀这只乌龟！",
		-- TODO: tw = "",
	},
});
local LADY_SAREVESS_IS_ACCOMPANIED_BY_A_TANKY_BLACKFATHOM_DESCRIPTION = createLocalizationString({
	readable = "Lady Sarevess is accompanied by a tanky Blackfathom Elite that needs to be off-tanked....",
	constant = "LADY_SAREVESS_IS_ACCOMPANIED_BY_A_TANKY_BLACKFATHOM_DESCRIPTION",
	export = true,
	text = {
		en = "Lady Sarevess is accompanied by a tanky Blackfathom Elite that needs to be off-tanked. The main mechanic players must deal with is Freezing Arrow, in which a player is randomly targetted by an arrow that leaves a frost patch that the off-tank can move the Blackfathom Elite to stun it for a short duration. In addition to this, spread out to not chain Forked Lightning damage!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "萨利维丝夫人由一只皮糙肉厚的黑暗深渊精英陪同，需要副坦克拉住。玩家必须处理的主要机制是冰霜之箭：随机一名玩家会被一支箭矢锁定，箭矢会留下一片冰霜区域，副坦克可以将黑暗深渊精英带到该区域使其短暂昏迷。除此之外，请分散站位，以免叉状闪电的伤害连锁传递！",
		-- TODO: tw = "",
	},
});
local GELIHAST_HAS_A_QUITE_DANGEROUS_CURSE_WITH_CURSE_DESCRIPTION = createLocalizationString({
	readable = "Gelihast has a quite dangerous curse with Curse of Blackfathom, so you must have ways t...",
	constant = "GELIHAST_HAS_A_QUITE_DANGEROUS_CURSE_WITH_CURSE_DESCRIPTION",
	export = true,
	text = {
		en = "Gelihast has a quite dangerous curse with Curse of Blackfathom, so you must have ways to decurse it off. The raid must avoid getting hit by Shadow Crash while the tanks taunt swap to prevent reaching high stacks of Shadow Strike. Healers can also dispel the random Fear he throws at people.\n\nThe big mechanic happens once the boss reaches 10% - March of the Murlocs will begin, spawning dozens of murlocs that players must dodge while the boss heals himself and throws more Shadow Crashes. Once fully healed, the fight starts again, with Gelihast summoning low-health Blackfathom Tendril that must be killed. Gelihast will heal himself to full twice with March of the Murlocs before finally dying.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "格里哈斯特有一个相当危险的诅咒“黑暗深渊诅咒”，因此你必须拥有解除诅咒的手段。团队必须躲开暗影冲撞，同时坦克要嘲讽换手，以防暗影打击叠加过高。治疗者还可以驱散他随机施加给玩家的恐惧效果。\n\n关键机制在首领生命值降至10%时触发——“鱼人进行曲”开始，会生成数十只鱼人，玩家必须躲避它们，同时首领为自己治疗并投出更多暗影冲撞。一旦完全治愈，战斗便会重新开始，格里哈斯特会召唤生命值较低的黑暗深渊触须，必须将其击杀。格里哈斯特会通过“鱼人进行曲”让自己回满两次血，之后才会真正死亡。",
		-- TODO: tw = "",
	},
});
local LORGUS_JETT_CAN_BE_FOUND_BEHIND_A_GAUNTLET_DESCRIPTION = createLocalizationString({
	readable = "Lorgus Jett can be found behind a gauntlet of Naga and Murlocs that must be dealt with...",
	constant = "LORGUS_JETT_CAN_BE_FOUND_BEHIND_A_GAUNTLET_DESCRIPTION",
	export = true,
	text = {
		en = "Lorgus Jett can be found behind a gauntlet of Naga and Murlocs that must be dealt with before engaging the boss itself. Lorgus Jett himself has 3 totems he will use - One totem is spawned every 10 seconds in a set order. You can simply ignore two out of the three totems and DPS Lorgus Jett:\n\n    Corrupted Windfury Totem - Ignore and tank through his enhanced attacks;\n    Corrupted Lightning Shield Totem - Kill this totem immediately once it spawns;\n    Corrupted Molten Fury Totem - Ignore this totem and dodge the molten boulders it spawns.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "洛古斯·杰特位于一群娜迦和鱼人之后，在与他交战前必须先解决它们。洛古斯·杰特本人会使用3个图腾——每隔10秒会按照固定顺序生成一个图腾。你完全可以无视三个图腾中的两个，直接集火洛古斯·杰特：\n\n    腐化风怒图腾——无视它，硬扛他强化的攻击；\n    腐化闪电之盾图腾——图腾一出现就立刻击杀；\n    腐化熔岩之怒图腾——无视该图腾，并躲开它生成的熔岩巨石。",
		-- TODO: tw = "",
	},
});
local KELRIS_IS_A_TWO_PHASE_FIGHT_WITH_PHASE_DESCRIPTION = createLocalizationString({
	readable = "Kelris is a two-phase fight with Phase 1 starting on pull and Phase 2 starting at 35%,...",
	constant = "KELRIS_IS_A_TWO_PHASE_FIGHT_WITH_PHASE_DESCRIPTION",
	export = true,
	text = {
		en = "Kelris is a two-phase fight with Phase 1 starting on pull and Phase 2 starting at 35%, so DPS must hold their big cooldowns until Kelris enters Phase 2. Through the fight, players must dodge Shadow Crashes and interrupt Shadowy Chains (priority) and Mind Blast.\n\nThe main difficult in the fight is the Dream Realm mechanic - Every so often, the two closest players to Kelris will be put to Sleep, being sent to a Dream Realm in which they need to kill neutral Phantasmal Priestesses for a chance to spawn a portal to be sent back to reality. After 30 seconds in the Dream Phase, the Priestesses will become aggressive and attack the two players on the Dream Realm. If possible, avoid using casters to go to the Dream Realm, as the Priestesses have high magical resistance.\n\nOnce Kelris reaches 35%, Phase 2 will start - Kelris will no longer send players to the Dream Realm, but will deal increased damage, in addition to his previous interruptible spells now being immune to interrupts. Save your resources and spread around the room to burn the boss down!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "克尔里斯是一场分为两个阶段的战斗，阶段1在开怪时开始，阶段2在35%时开始，因此输出职业必须将大技能保留到克尔里斯进入阶段2。整场战斗中，玩家必须躲开暗影冲撞，并打断暗影锁链（优先）和心灵震爆。\n\n战斗的主要难点是梦境领域机制——每隔一段时间，距离克尔里斯最近的两名玩家会被催眠，送往梦境领域，在那里他们需要击杀中立的幻影女祭司，才有机会生成一道传送门以便返回现实世界。在梦境阶段持续30秒后，女祭司们会变得具有攻击性，并攻击梦境领域中的这两名玩家。如果可能，尽量避免让法系职业进入梦境领域，因为女祭司拥有很高的魔法抗性。\n\n一旦克尔里斯降至35%，阶段2就会开始——克尔里斯不再将玩家送往梦境领域，但会造成更高的伤害，并且他之前可打断的法术现在也将免疫打断。节省你的资源，在房间中分散站位，全力击杀首领！",
		-- TODO: tw = "",
	},
});
local ONCE_ENGAGED_ALL_RAID_MEMBERS_SHOULD_STAY_CLOSE_DESCRIPTION = createLocalizationString({
	readable = "Once engaged, all raid members should stay close to Aku'mai at all times, to easily dod...",
	constant = "ONCE_ENGAGED_ALL_RAID_MEMBERS_SHOULD_STAY_CLOSE_DESCRIPTION",
	export = true,
	text = {
		en = "Once engaged, all raid members should stay close to Aku'mai at all times, to easily dodge the Corrosive Blast cones. Getting hit by this gives a stack of Corrosion. Tanks will naturally be affected with Corrosion over time, and once they reach 3-4 stacks of Corrosion, they must drag themselves and the boss to one of the four Cleansing Pool scattered across the room - Cleansing themselves and generating adds that must be killed.\n\nOnce Aku'mai hits 50%, he will enter Phase 2 by casting Dark Protection becoming big and voidlike. His abilities remain mostly the same, but now deal Shadow damage instead of Nature. The main difference is that Corrosion becomes Shadow Seep, and tanks must taunt swap to avoid getting high stacks of the debuff. It is possible to cleanse these the same way as you did Corrosion in Phase 1, but it is largely unnecessary if your DPS is good.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "交战之后，所有团队成员应始终靠近阿库麦尔，以便轻松躲开腐蚀冲击的锥形攻击。被击中会获得一层腐蚀。坦克会随时间自然受到腐蚀影响，一旦腐蚀达到3-4层，他们必须将自己和首领拖到散布在房间中的四个净化水池之一——净化自身并生成必须击杀的增援。\n\n一旦阿库麦尔的生命值降至50%，他会施放黑暗庇护进入阶段2，变得巨大且呈虚空形态。他的技能基本保持不变，但现在造成的是暗影伤害而非自然伤害。主要区别在于腐蚀会变为暗影渗透，坦克必须嘲讽换手以避免该减益叠加过高。你可以像在阶段1处理腐蚀那样净化它，但如果你的输出足够好，通常没有必要。",
		-- TODO: tw = "",
	},
});

instanceroot(227, {	-- Blackfathom Deeps
	lore = "Situated along the Zoram Strand of Ashenvale, Blackfathom Deeps was once a glorious temple dedicated to the night elves' moon-goddess, Elune. However, the great Sundering shattered the temple - sinking it beneath the waves of the Veiled Sea. There it remained untouched - until, drawn by its ancient power - the naga and satyr emerged to plumb its secrets. Legends hold that the ancient beast, Aku'mai, has taken up residence within the temple's ruins. Aku'mai, a favored pet of the primordial Old Gods, has preyed upon the area ever since. Drawn to Aku'mai's presence, the cult known as the Twilight's Hammer has also come to bask in the Old Gods' evil presence.",
	zoneTextAreaID = 719,	-- Blackfathom Deeps
	coord = { 14.0, 11.1, ASHENVALE },
	maps = { BLACKFATHOM_DEEPS, BLACKFATHOM_DEEPS_LEVEL2, BLACKFATHOM_DEEPS_LEVEL3 },
	sharedLockout = 1,
	isRaid = true,
	lvl = 19,
	groups = {
		n(ZONE_DROPS, {
			i(1454),	-- Axe of the Enforcer
			i(3414),	-- Crested Scepter
			i(3413),	-- Doomspike
			i(2567),	-- Evocator's Blade
			i(1481),	-- Grimclaw
			i(3416),	-- Martyr's Chain
			i(3417),	-- Onyx Claymore
			i(1491),	-- Ring of Precision
			i(2034),	-- Scholarly Robes
			i(2271),	-- Staff of the Blessed Seer
			i(3415),	-- Staff of the Friar
			i(1486),	-- Tree Bark Jacket
		}),
		-- In Season of Discovery, this version of the instance has been deprecated and removed in favor of the raid.
		d(DIFFICULTY.DUNGEON.NORMAL, bubbleDownTimelineEventSelf(REMOVED_1_15_0, {
		n(QUESTS, {
			q(6564, {	-- Allegiance to the Old Gods (1/2)
				description = [[~L.FOR_THIS_TO_DROP_YOU_NEED_TO_BE_DESCRIPTION]],
				sourceQuest = 6563,	-- The Essence of Aku'Mai [Pre-CATA]
				qs = 16790,	-- Damp Note (QS!)
				races = HORDE_ONLY,
				cr = 4802,	-- Blackfathom Tide Priestess
				lvl = 17,
			}),
			q(6565, {	-- Allegiance to the Old Gods (2/2)
				sourceQuest = 6564,	-- Allegiance to the Old Gods (1/2)
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/1 Lorgus Jett slain
						provider = { "n", 12902 },	-- Lorgus Jett
					}),
					i(17695),	-- Chestnut Mantle
					i(17694),	-- Band of the Fist
				},
			}),
			q(908, {	-- Amongst the Ruins
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				timeline = { REMOVED_1_2_4 },
				description = [[~L.THIS_QUEST_GETS_MARKED_AS_COMPLETED_WHEN_YOU_B8E54_DESCRIPTION]],
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					objective(1, {	-- 0/1 Fathom Core
						provider = { "i", 16762 },	-- Fathom Core
					}),
				},
			}),
			q(6921, {	-- Amongst the Ruins
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				timeline = { ADDED_1_2_4 },
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					objective(1, {	-- 0/1 Fathom Core
						provider = { "i", 16762 },	-- Fathom Core
					}),
				},
			}),
			q(6922, {	-- Baron Aquanis
				qs = 16782,	-- Strange Water Globe (QS!)
				maps = { ASHENVALE },
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					i(16886),	-- Outlaw Sabre
					i(16887),	-- Witch's Finger
				},
			}),
			q(1200, {	-- Blackfathom Villainy (A)
				sourceQuest = 1198,	-- In Search of Thaelrid
				qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
				maps = { DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Head of Kelris
						provider = { "i", 5881 },	-- Head of Kelris
						cr = 4832,	-- Twilight Lord Kelris
					}),
					i(7002),	-- Arctic Buckler
					i(7001),	-- Gravestone Scepter
				},
			}),
			q(6561, {	-- Blackfathom Villainy (H)
				qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
				maps = { THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Head of Kelris
						provider = { "i", 5881 },	-- Head of Kelris
						cr = 4832,	-- Twilight Lord Kelris
					}),
					i(7002),	-- Arctic Buckler
					i(7001),	-- Gravestone Scepter
				},
			}),
			q(1198, {	-- In Search of Thaelrid
				description = [[~L.THIS_QUEST_IS_ALSO_AVAILABLE_TO_HORDE_THOUGH_DESCRIPTION]],
				qg = 4786,	-- Dawnwatcher Shaedlass <The Argent Dawn>
				coord = { 28.7, 52.1, DARNASSUS },
				isBreadcrumb = true,
				lvl = 18,
			}),
			q(971, {	-- Knowledge in the Deeps
				sourceQuest = 968,	-- The Powers Below
				qg = 2786,	-- Gerrig Bonegrip
				coord = { 50.8, 5.6, IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Lorgalis Manuscript
						providers = {
							{ "i", 5359 },	-- Lorgalis Manuscript
							{ "o", 13949 },	-- Pitted Iron Chest
						},
						description = [[~L.GUARDED_BY_A_FEW_NAGA_IN_THE_UNDERWATER_DESCRIPTION]],
					}),
					i(6743),	-- Sustaining Ring
				},
			}),
			q(1275, {	-- Researching the Corruption
				sourceQuest = 3765,	-- The Corruption Abroad
				qg = 8997,	-- Gershala Nightwhisper
				coord = { 38.3, 43.0, DARKSHORE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/8 Corrupted Brain Stem
						provider = { "i", 5952 },	-- Corrupted Brain Stem
						crs = {
							4807,	-- Blackfathom Myrmidon
							4803,	-- Blackfathom Oracle
							4805,	-- Blackfathom Sea Witch
							4802,	-- Blackfathom Tide Priestess
							4799,	-- Fallenroot Hellcaller
							4789,	-- Fallenroot Rogue
							4788,	-- Fallenroot Satyr
							4798,	-- Fallenroot Shadowstalker
							4831,	-- Lady Sarevess
						},
					}),
					i(7003),	-- Beetle Clasps
					i(7004),	-- Prelacy Cape
				},
			}),
			q(6563, {	-- The Essence of Aku'Mai [Pre-CATA]
				sourceQuest = 6562,	-- Trouble in the Deeps
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/20 Sapphire of Aku'Mai
						providers = {
							{ "i",  16784 },	-- Sapphire of Aku'Mai
							{ "o", 178184 },	-- Sapphire of Aku'Mai
							{ "o", 178185 },	-- Sapphire of Aku'Mai
							{ "o", 178186 },	-- Sapphire of Aku'Mai
						},
					}),
				},
			}),
			q(6562, {	-- Trouble in the Deeps
				qg = 11862,	-- Tsunaman
				coord = { 47.3, 64.4, STONETALON_MOUNTAINS },
				maps = { ASHENVALE },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 17,
			}),
			q(1199, {	-- Twilight Falls
				qg = 4784,	-- Argent Guard Manados <The Argent Dawn>
				coord = { 38.3, 43.0, DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/10 Twilight Pendant
						provider = { "i", 5879 },	-- Twilight Pendant
						crs = {
							4809,	-- Twilight Acolyte
							4811,	-- Twilight Aquamancer
							4814,	-- Twilight Elementalist
							4812,	-- Twilight Loreseeker
							4810,	-- Twilight Reaver
							4813,	-- Twilight Shadowmage
						},
					}),
					i(7000),	-- Heartwood Girdle
					i(6998),	-- Nimbus Boots
				},
			}),
		}),
		n(TREASURES, {
			o(19018, {	-- Giant Clam
				i(2143),	-- Cuirboulli Boots (confirmed - Danny Donkey)
				i(5500),	-- Iridescent Pearl
				i(5504),	-- Tangy Clam Meat
			}),
		}),
		n(4887, {	-- Ghamoo-ra
			groups = {
				i(6907),	-- Tortoise Armor
				i(6908),	-- Ghamoo-ra's Bind
			},
		}),
		n(4831, {	-- Lady Sarevess
			groups = {
				i(11121),	-- Darkwater Talwar
				i(3078),	-- Naga Heartpiercer
				i(888),	-- Naga Battle Gloves
			},
		}),
		o(177964, {	-- Fathom Stone
			description = [[~L.IN_THE_WATER_BELOW_THE_TWILIGHT_BRIDGE_WARNING_DESCRIPTION]],
			sourceQuests = {
				6921,	-- Amongst the Ruins
			},
			races = HORDE_ONLY,
			groups = {
				i(16762),	-- Fathom Core
				n(12876, {	-- Baron Aquanis
					description = [[~L.THIS_BOSS_CAN_ONLY_BE_SUMMONED_BY_HORDE_DESCRIPTION]],
					groups = {
						i(16782),	-- Strange Water Globe
					},
				}),
			},
		}),
		n(6243, {	-- Gelihast
			groups = {
				i(6906),	-- Algae Fists
				i(1470),	-- Murloc Skin Bag
				i(6905),	-- Reef Axe
			},
		}),
		n(4830, {	-- Old Serra'kis
			groups = {
				i(6904),	-- Bite of Serra'kis
				i(6902),	-- Bands of Serra'kis
				i(6901),	-- Glowing Thresher Cape
			},
		}),
		n(4832, {	-- Twilight Lord Kelris
			groups = {
				i(1155),	-- Rod of the Sleepwalker
				i(6903),	-- Gaze Dreamer Pants
			},
		}),
		n(4829, {	-- Aku'mai
			groups = {
				ach(632),	-- Blackfathom Deeps
				i(6909),	-- Strike of the Hydra
				i(6911),	-- Moss Cinch
				i(6910),	-- Leech Pants
			},
		}),
		})),
		applyclassicphase(SOD_PHASE_ONE, d(DIFFICULTY.SOD.PLAYER10, {
			description = [[~L.THIS_INSTANCE_WAS_CONVERTED_FROM_A_NORMAL_DIFFICULTY_DESCRIPTION]],
			timeline = { ADDED_1_15_0 },
			lvl = 25,
			groups = {
				n(QUESTS, {
					q(78927, {	-- Allegiance to the Old Gods
						qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
						coord = { 11.6, 34.3, ASHENVALE },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Lorgus Jett slain
								provider = { "n", 12902 },	-- Lorgus Jett
							}),
							i(211467),	-- Band of the Iron Fist
							i(211468),	-- Frayed Chestnut Mantle
						},
					}),
					q(79099, {	-- Baron Aquanis (A)
						description = PROTIP_COMPLETING_THIS_QUEST_GIVES_YOU_A_PORTAL_DESCRIPTION,
						qg = 214876,	-- Davius Voidstar
						coord = { 36.8, 43.6, DARKSHORE },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Strange Water Globe
								provider = { "i", 211818 },	-- Strange Water Globe
								cr = 202699,	-- Baron Aquanis
							}),
						},
					}),
					q(78920, {	-- Baron Aquanis (H)
						qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
						qs = 211454,	-- Strange Water Globe (QS!)
						coord = { 11.6, 34.2, ASHENVALE },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							i(16886),	-- Outlaw Sabre
							i(16887),	-- Witch's Finger
						},
					}),
					q(78921, {	-- Blackfathom Villainy (A)
						qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
						maps = { DARNASSUS },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Head of Kelris
								provider = { "i", 5881 },	-- Head of Kelris
								cr = 209678,	-- Twilight Lord Kelris
							}),
							i(211460),	-- Ancient Arctic Buckler
							i(211461),	-- Inscribed Gravestone Scepter
						},
					}),
					q(78922, {	-- Blackfathom Villainy (H)
						qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
						maps = { THUNDER_BLUFF },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Head of Kelris
								provider = { "i", 5881 },	-- Head of Kelris
								cr = 209678,	-- Twilight Lord Kelris
							}),
							i(211460),	-- Ancient Arctic Buckler
							i(211461),	-- Inscribed Gravestone Scepter
						},
					}),
					q(78923, {	-- Knowledge in the Deeps
						qg = 2786,	-- Gerrig Bonegrip
						coord = { 50.8, 5.6, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Lorgalis Manuscript
								providers = {
									{ "i", 5359 },	-- Lorgalis Manuscript
									{ "o", 13949 },	-- Pitted Iron Chest
								},
								description = [[~L.GUARDED_BY_A_FEW_NAGA_IN_THE_UNDERWATER_DESCRIPTION]],
							}),
							i(211462),	-- Ever-Sustaining Ring
						},
					}),
					q(78926, {	-- Researching the Corruption
						sourceQuest = 3765,	-- The Corruption Abroad
						qg = 8997,	-- Gershala Nightwhisper
						coord = { 38.3, 43.0, DARKSHORE },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/8 Corrupted Brain Stem
								provider = { "i", 5952 },	-- Corrupted Brain Stem
								crs = {
									4807,	-- Blackfathom Myrmidon
									4803,	-- Blackfathom Oracle
									4805,	-- Blackfathom Sea Witch
									4802,	-- Blackfathom Tide Priestess
									4799,	-- Fallenroot Hellcaller
									4789,	-- Fallenroot Rogue
									4788,	-- Fallenroot Satyr
									4798,	-- Fallenroot Shadowstalker
									4831,	-- Lady Sarevess
									216660,	-- Fallenroot Rogue
									204645,	-- Blackfathom Elite
									216662,	-- Blackfathom Oracle
									216659,	-- Fallenroot Satyr
									216661,	-- Blackfathom Tide Priestess
								},
							}),
							i(211463),	-- Chittering Beetle Clasps
							i(211464),	-- Worn Prelacy Cape
						},
					}),
					q(3765, {	-- The Corruption Abroad
						qg = 4984,	-- Argos Nightwhisper
						coords = {
							{ 21.6, 55.6, STORMWIND_CITY },
						},
						maps = { DARKSHORE },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						lvl = 20,
					}),
					q(78916, {	-- The Heart of the Void (A)
						qg = 215367,	-- Dawnwatcher Selgorm <The Argent Dawn>
						qs = 209693,	-- Perfect Blackfathom Pearl (QS!)
						coord = { 56.0, 24.5, DARNASSUS },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							i(211451),	-- Acolyte's Void Pearl
							i(211449),	-- Avenger's Void Pearl
							i(211450),	-- Invoker's Void Pearl
						},
					}),
					q(78917, {	-- The Heart of the Void (H)
						qg = 9087,	-- Bashana Runetotem
						qs = 211452,	-- Perfect Blackfathom Pearl (QS!)
						coord = { 70.8, 33.8, THUNDER_BLUFF },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							i(211451),	-- Acolyte's Void Pearl
							i(211449),	-- Avenger's Void Pearl
							i(211450),	-- Invoker's Void Pearl
						},
					}),
					q(78925, {	-- Twilight Falls
						qg = 4784,	-- Argent Guard Manados <The Argent Dawn>
						coord = { 38.3, 43.0, DARNASSUS },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/10 Twilight Pendant
								provider = { "i", 5879 },	-- Twilight Pendant
								crs = {
									4809,	-- Twilight Acolyte
									4811,	-- Twilight Aquamancer
									4814,	-- Twilight Elementalist
									4812,	-- Twilight Loreseeker
									4810,	-- Twilight Reaver
									4813,	-- Twilight Shadowmage
								},
							}),
							i(211466),	-- Tender's Heartwood Girdle
							i(211465),	-- Nimbus Boots of Insight
						},
					}),
				}),
				n(PROFESSIONS, {
					n(212159, {	-- Old Serra'kis <The Devoured>
						sourceQuest = 78907,	-- Speak to the Dead
						OnUpdate = [[_.OnUpdateDB.SOD_FOR_CRAFTER]],
						groups = {
							i(211419),	-- Handful of Shifting Scales
						},
					}),
					o(411358, {	-- Artisan's Chest
						provider = { "i", 211420 },	-- Shifting Scale Talisman
						sourceQuest = 78909,	-- Shifting Scale Talisman
						OnUpdate = [[_.OnUpdateDB.SOD_FOR_CRAFTER]],
						groups = {
							i(211421),	-- The Box
						},
					}),
				}),
				n(TREASURES, {
					description = AFTER_DEALING_WITH_AKUMAI_YOU_CAN_HEAD_BACK_DESCRIPTION,
					groups = {
						i(211849, {	-- Formula: Blackfathom Mana Oil
							provider = { "o", 415614 },	-- Mysterious Formulae
						}),
						i(211846, {	-- Blackfathom Sharpening Stone
							provider = { "o", 415614 },	-- Mysterious Formulae
						}),
					},
				}),
				n(COMMON_BOSS_DROPS, {
					description = THE_TWILIGHT_ARMOR_SETS_CAN_DROP_FROM_ANY_DESCRIPTION,
					crs = {
						204921,	-- Gelihast
						207356,	-- Lorgus Jett
						209678,	-- Twilight Lord Kelris
						213334,	-- Aku'mai
					},
					groups = {
						i(211505),	-- Twilight Avenger's Helm
						i(211504),	-- Twilight Avenger's Chain
						i(211506),	-- Twilight Avenger's Boots
						i(211507),	-- Twilight Elementalist's Cowl
						i(211509),	-- Twilight Elementalist's Robe
						i(211508),	-- Twilight Elementalist's Footpads
						i(209683),	-- Twilight Invoker's Shawl
						i(209671),	-- Twilight Invoker's Robes
						i(209669),	-- Twilight Invoker's Shoes
						i(211510),	-- Twilight Slayer's Cowl
						i(211512),	-- Twilight Slayer's Tunic
						i(211511),	-- Twilight Slayer's Footpads
					},
				}),
				n(202699, {	-- Baron Aquanis
					description = BARON_AQUANIS_SITS_STATIONARY_ATOP_THREE_BROKEN_PLATFORMS_DESCRIPTION,
					groups = {
						i(211454, {	-- Strange Water Globe
							races = HORDE_ONLY,
						}),
						i(204807),	-- Fathomblade
						i(209590),	-- Cracked Water Globe
						i(209825),	-- Droplet Choker
						i(209422),	-- High Tide Choker
						i(209423),	-- Flowing Scarf
						i(209676),	-- Shoulderguards of Crushing Depths
						i(209828),	-- Sub-Zero Pauldrons
						i(204804),	-- Hydraxian Bangles
						i(211852),	-- Handwraps of Befouled Water
						i(209421),	-- Cord of Aquanis
						i(209677),	-- Loop of Swift Currents
					},
				}),
				n(201722, {	-- Ghamoo-ra
					description = GHAMOO_RA_PATROLS_AROUND_AN_ISLAND_AND_REQUIRES_DESCRIPTION,
					groups = {
						i(209436),	-- Chipped Bite of Serra'kis
						i(209830),	-- Ironhide Arbalest
						i(209424),	-- Shell Plate Barrier
						i(209523),	-- Shimmering Thresher Cape
						i(209678),	-- Mantle of the Thresher Slayer
						i(209824),	-- Shimmering Shoulderpads
						i(209418),	-- Adamantine Tortoise Armor
						i(209675),	-- Clamweave Tunic
						i(209524),	-- Bindings of Serra'kis
						i(209432),	-- Ghamoo-ra's Cinch
					},
				}),
				n(204068, {	-- Lady Sarevess
					description = LADY_SAREVESS_IS_ACCOMPANIED_BY_A_TANKY_BLACKFATHOM_DESCRIPTION,
					groups = {
						i(209564),	-- Guardian's Trident
						i(209525),	-- Honed Darkwater Talwar
						i(209563),	-- Naga Heartrender
						i(209822),	-- Strength of Purpose
						i(211789),	-- Artemis Cowl
						i(211843),	-- Mask of Scorn
						i(211842),	-- Rakkamar's Tattered Thinking Cap
						i(209680),	-- Waterproof Scarf
						i(209679),	-- Azshari Novice's Shoulderpads
						i(209527),	-- Naga Battle Gauntlets
						i(209566),	-- Leggings of the Faithful
						i(209565),	-- Band of Deep Places
						i(209823),	-- Signet of Beasts
					},
				}),
				n(204921, {	-- Gelihast
					description = GELIHAST_HAS_A_QUITE_DANGEROUS_CURSE_WITH_CURSE_DESCRIPTION,
					groups = {
						i(209567),	-- Coral Reef Axe
						i(209571),	-- Deadlight
						i(209559),	-- Twilight Sage's Walking Stick
						i(209573),	-- Wrathful Spire
						i(209570),	-- Tome of Cavern Lore
						i(209820),	-- Black Shroud Choker
						i(209568),	-- Algae Gauntlets
						i(209572),	-- Black Boiled Leathers
						i(209569),	-- Murloc Hide Kneeboots
						i(209670),	-- Skinwalkers
						i(209821),	-- Ring of Shadowsight
						i(209681),	-- Black Murloc Egg
						i(211491),	-- Bottomless Murloc Skin Bag
					},
				}),
				n(207356, {	-- Lorgus Jett
					description = LORGUS_JETT_CAN_BE_FOUND_BEHIND_A_GAUNTLET_DESCRIPTION,
					groups = {
						i(209579),	-- Crashing Thunder
						i(209577),	-- Fist of the Wild
						i(209560),	-- Hammer of Righteous Judgement
						i(209818),	-- Sun-Touched Crescent
						i(209682),	-- Sturdy Hood
						i(209578),	-- Glowing Leather Bands
						i(209581),	-- Silver Hand Sabatons
						i(209575),	-- Carved Driftwood Icon
						i(209574),	-- Discarded Tenets of the Silver Hand
						i(209576),	-- Mind-Expanding Mushroom
					},
				}),
				n(209678, {	-- Twilight Lord Kelris
					description = KELRIS_IS_A_TWO_PHASE_FIGHT_WITH_PHASE_DESCRIPTION,
					groups = {
						i(209561),	-- Rod of the Ancient Sleepwalker
						i(209694),	-- Blackfathom Ritual Dagger
						i(209674),	-- Phoenix Ignition
						i(211458),	-- Tome of Shadow Warding
						i(209673),	-- Glowing Fetish Amulet
						i(209686),	-- Jagged Bone Necklace
						i(209817),	-- Voidwalker Brooch
						i(209672),	-- Black Fingerless Gloves
						i(211455),	-- Slick Fingerless Gloves
						i(211457),	-- Twilight Defender's Girdle
						i(209667),	-- Gaze Dreamer Leggings
						i(209668),	-- Signet of the Twilight Lord
						i(209816),	-- Fetish of Mischief
						i(211492),	-- Kelris's Satchel
					},
				}),
				n(213334, {	-- Aku'mai
					description = ONCE_ENGAGED_ALL_RAID_MEMBERS_SHOULD_STAY_CLOSE_DESCRIPTION,
					groups = {
						i(209693),	-- Perfect Blackfathom Pearl
						i(211452),	-- Perfect Blackfathom Pearl
						i(211456),	-- Dagger of Willing Sacrifice
						i(209562),	-- Deadly Strike of the Hydra
						i(209691),	-- Vampiric Boot Knife
						i(209534),	-- Azshari Arbalest
						i(209688),	-- Bael Modan Blunderbuss
						i(209580),	-- Gusting Wind
						i(209690),	-- Shadowscale Coif
						i(209692),	-- Sentinel Pauldrons
						i(209687),	-- Hydra Hide Cuirass
						i(209685),	-- Ancient Moss Cinch
						i(209684),	-- Soul Leech Pants
						i(209689),	-- Crabshell Waders
					},
				}),
			},
		})),
	},
});

