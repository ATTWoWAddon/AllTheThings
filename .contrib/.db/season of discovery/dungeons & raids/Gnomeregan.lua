-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local YOU_CAN_TECHNICALLY_SKIP_THIS_QUEST_IF_YOU_DESCRIPTION = createLocalizationString({
	readable = "You can technically skip this quest if you get summoned to the next one... But you're a...",
	constant = "YOU_CAN_TECHNICALLY_SKIP_THIS_QUEST_IF_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "You can technically skip this quest if you get summoned to the next one... But you're a Completionist, right? Right?!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "理论上讲，如果你被召唤去接下一个任务，就能跳过这个任务……但你是全收集玩家，对吧？对吧？！",
		-- TODO: tw = "",
	},
});
local LOCATED_IN_THE_CLEAN_ZONE_DESCRIPTION = createLocalizationString({
	readable = "Located in the Clean Zone.",
	constant = "LOCATED_IN_THE_CLEAN_ZONE_DESCRIPTION",
	export = true,
	text = {
		en = "Located in the Clean Zone.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于洁净区。",
		-- TODO: tw = "",
	},
});
local CONTAINS_RANDOM_REAGENTS_AND_WORLD_DROPS_WITHIN_CAN_DESCRIPTION = createLocalizationString({
	readable = "Contains random reagents and world drops within. Can also contain epics!",
	constant = "CONTAINS_RANDOM_REAGENTS_AND_WORLD_DROPS_WITHIN_CAN_DESCRIPTION",
	export = true,
	text = {
		en = "Contains random reagents and world drops within. Can also contain epics!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "内含随机材料与世界掉落物。还可能包含史诗物品！",
		-- TODO: tw = "",
	},
});
local THE_FOLLOWING_CAN_DROP_FROM_THREE_OF_THE_DESCRIPTION = createLocalizationString({
	readable = "The following can drop from three of the bosses.",
	constant = "THE_FOLLOWING_CAN_DROP_FROM_THREE_OF_THE_DESCRIPTION",
	export = true,
	text = {
		en = "The following can drop from three of the bosses.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "以下物品可能由三名首领掉落。",
		-- TODO: tw = "",
	},
});
local THE_GRUBBIS_FIGHT_STARTS_WITH_A_SHORT_GAUNTLET_DESCRIPTION = createLocalizationString({
	readable = "The Grubbis fight starts with a short gauntlet style fight, a mix of Troggs will spawn...",
	constant = "THE_GRUBBIS_FIGHT_STARTS_WITH_A_SHORT_GAUNTLET_DESCRIPTION",
	export = true,
	text = {
		en = "The Grubbis fight starts with a short gauntlet style fight, a mix of Troggs will spawn in small waves followed by Poison Clouds, you should kite the Troggs into the Poison Clouds. This causes the Poison Clouds to explode and kill the Troggs and then despawn.\n\nAfter a few waves, Grubbis spawns alongside his basilisk pet - Chomper, because of his pet this fight easier to manage with two tanks, but not required with disciplined damage dealers who focus Grubbis himself - this makes threat more manageable. Additionally, everyone with an interrupt must be paying close attention to Chomper's casts, to kick the Petrify cast - otherwise the only tank will lose threat of both bosses.\n\nOnce he spawns, the waves of Troggs and Poison Clouds continue to spawn, these can be managed through the same means as during the gauntlet by kiting the creatures into the clouds. It is possible to ignore the clouds for uptime and cleave or ignore the adds while focusing the boss but it is not recommended for the average raid.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "格鲁比斯之战以一段短促的冲关式战斗开场：一群混合的穴居人会分成小波出现，随后出现毒云。你应当把穴居人风筝进毒云里，使毒云爆炸并杀死穴居人，然后毒云消失。\n\n几波之后，格鲁比斯会与他的石化蜥蜴宠物“咀嚼者”一同出现。由于宠物的存在，这场战斗用两名坦克处理会更容易；但并非必需，只要输出职业能纪律严明地集中攻击格鲁比斯本人，仇恨也会更好控制。此外，所有拥有打断技能的人都必须密切关注咀嚼者的施法，及时打断“石化”——否则唯一的坦克会同时丢失两个首领的仇恨。\n\n他出现后，穴居人波次和毒云仍会继续生成，可以用与冲关阶段相同的方式应对：把生物风筝进毒云。也可以为了输出时间无视毒云并顺劈，或是无视小怪直接集火首领，但不建议普通团队这么做。",
		-- TODO: tw = "",
	},
});
local HE_WILL_DROP_POOLS_OF_TOXIC_SLIME_THAT_DESCRIPTION = createLocalizationString({
	readable = "He will drop pools of toxic slime that both damages and slows those that stand on it. M...",
	constant = "HE_WILL_DROP_POOLS_OF_TOXIC_SLIME_THAT_DESCRIPTION",
	export = true,
	text = {
		en = "He will drop pools of toxic slime that both damages and slows those that stand on it. Making sure to move the boss out of these will make it a lot easier for healers.\n\nThe Viscous Fallout boss will also sometimes spawn in 3x Irradiated Goo, these will run towards the fallen Desiccated Fallout in the ground, make sure to kill them before they make it to the corpses or they will respawn the Desiccated Fallout which cause a lot more raid-wide damage if not interrupted. This can be made easier by initially moving the boss to further from the Desiccated Fallout corpses to give longer leeway for killing the Irradiated Goo.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "他会丢下成滩的有毒软泥，对站在其中的人造成伤害并减速。确保把首领带离这些软泥，会让治疗轻松很多。\n\n首领“黏稠沉降物”有时还会生成3个“辐射黏泥”，它们会冲向地上的“干枯沉降物”尸体。务必在它们抵达尸体前将其击杀，否则它们会复活“干枯沉降物”，若不打断，后者会对全团造成高得多的伤害。开局时把首领拉得离“干枯沉降物”的尸体更远一些，可以留出更多击杀“辐射黏泥”的余地，从而让处理更轻松。",
		-- TODO: tw = "",
	},
});
local THE_MAIN_MECHANIC_OF_THIS_FIGHT_COMES_FROM_DESCRIPTION = createLocalizationString({
	readable = "The main mechanic of this fight comes from Static Arc, this ability does a chain lightn...",
	constant = "THE_MAIN_MECHANIC_OF_THIS_FIGHT_COMES_FROM_DESCRIPTION",
	export = true,
	text = {
		en = "The main mechanic of this fight comes from Static Arc, this ability does a chain lightning cast on a player and it bounces twice, hitting a total of three players - these get debuffed and cannot be hit by it again twice in a row or the 500% damage increase will kill them.\n\nThe way to deal with it is to have two pre-assigned groups be moving in and out of close proximity to the boss in order to soak every other Static Arc. Doing this will make the mechanic safe. Ideally have the caster damage dealers do this so that the melee can keep up high uptime on the boss. Healers can potentially be assigned for moving in and out as well, but ideally it's important that they can heal freely since the fight has somewhat respectable damage throughout.\n\nLastly, Magnetic Pulse is an ability that must be respected by everyone, if targeted the player must move out to a empty space or pre-assigned spot in order to avoid damaging other players as well. Just be aware that if targeted, the player should not by any means ever be further away from the boss than the groups soaking Static Arc, otherwise you'll get targeted by it instead and potentially killing the players with the debuff that are currently standing near the boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这场战斗的主要机制是“静电弧”，该技能会对一名玩家施放闪电链并弹跳两次，总共击中三名玩家——他们会中减益，不能连续两次被击中，否则500%的伤害提升会杀死他们。\n\n应对方式是预先指定两个小组轮流靠近和远离首领，以分别承受每隔一次的“静电弧”。这样做就能安全处理该机制。理想情况下让法系输出职业来做，使近战能持续对首领保持高输出时间。治疗也可能被安排进出，但理想情况下，他们能自由治疗很重要，因为整场战斗的伤害相当可观。\n\n最后，“磁力脉冲”是每个人都必须认真应对的技能。如果被点名，玩家必须跑到空位或预先安排的位置，以免伤害到其他玩家。要注意，被点名时绝不能站得比承受“静电弧”的小组离首领更远，否则你会抢到点名，可能杀死那些正站在首领附近、带有减益的玩家。",
		-- TODO: tw = "",
	},
});
local THIS_FIGHT_ONLY_REQUIRES_ONE_TANK_AND_SHOULD_DESCRIPTION = createLocalizationString({
	readable = "This fight only requires one tank and should just be tanked normally, the tank should b...",
	constant = "THIS_FIGHT_ONLY_REQUIRES_ONE_TANK_AND_SHOULD_DESCRIPTION",
	export = true,
	text = {
		en = "This fight only requires one tank and should just be tanked normally, the tank should be careful to not get knocked back in order to help with melee dps uptime.\n\nThe boss will initially throw out two gears onto the floor using Gear Toss, which you must dodge as they run linearly through the boss area, they're pretty slow so just position with them in mind since they can knock the players off the platforms and kill them.\n\nOccasionally, the boss will shoot out a frontal Gnomeregan Smash which targets a player and shoots a large projectile that will knock back and kill mainly via fall damage, this can easily be dodged by looking at the boss's feet to see where he's facing since the upper half of the body can be facing elsewhere.\n\nTowards the end of the fight (30%) the boss will also be able to cast The Claw! which will target a random player and dash to grab them and do significant damage - this is telegraphed quite well so healers should pay attention to it and keep that player alive through the initial damage and follow up.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这场战斗只需要一名坦克，按常规方式抗住即可；坦克要注意别被击退，以帮助近战输出保持输出时间。\n\n首领开局会用“投掷齿轮”将两个齿轮扔到地上，你必须躲开它们，因为它们会沿直线穿过首领战区域。它们速度相当慢，只要把它们考虑进站位即可，因为它们可能把玩家撞下平台摔死。\n\n首领偶尔会施放正面范围的“诺莫瑞根猛击”，瞄准一名玩家并射出一个大型投射物，将人击飞，主要靠坠落伤害杀死目标。这个技能很容易躲：看首领的脚来确认朝向，因为他的上半身可能朝向别处。\n\n战斗临近结束时（30%），首领还会施放“巨爪！”，随机瞄准一名玩家并冲刺抓住对方，造成大量伤害——这个技能的前兆很明显，所以治疗应当留意它，并在初始伤害及后续伤害中保住那名玩家。",
		-- TODO: tw = "",
	},
});
local THE_CHICKEN_SQUIRREL_AND_WHELP_MUST_BE_TANKED_DESCRIPTION = createLocalizationString({
	readable = "The chicken, squirrel and whelp must be tanked, meaning it requires at least two tanks....",
	constant = "THE_CHICKEN_SQUIRREL_AND_WHELP_MUST_BE_TANKED_DESCRIPTION",
	export = true,
	text = {
		en = "The chicken, squirrel and whelp must be tanked, meaning it requires at least two tanks.\n\nThe sheep instead of being tanked, targets a player and slowly moves towards them. It must be kited, ideally somewhat near the other three but not close enough where it'll Binary Bleat silence the melee and tanks.\n\nRanged should stand near the middle so that the tank and melee can kite the bosses around the perimeter of the boss area.\n\nThe dps should try to damage the bosses somewhat evenly - but pay attention to which boss the whelp applies Overheat onto, since this causes that target to get damaged 25% more while the buff is active, making it more effective to focus while it's up.\n\nEvery boss should die at the same time, otherwise they cast Self Repair which only gets canceled by all of them being at 1hp - this ability will heal them for 31% of their total health.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "鸡、松鼠和幼龙必须被坦克拉住，这意味着至少需要两名坦克。\n\n绵羊则不会被坦克拉住，它会瞄准一名玩家并缓慢向其移动。必须风筝它，理想情况下让它离另外三个首领近一些，但又不能近到会用“二进制咩叫”沉默近战和坦克。\n\n远程职业应站在中间附近，这样坦克和近战才能绕首领战区域的外围风筝首领。\n\n输出职业应尽量让各首领的伤害保持均衡——但要注意幼龙把“过热”施放到了哪个首领身上，因为增益持续期间该目标受到的伤害会提高25%，在增益期间集火它会更有效。\n\n所有首领必须同时死亡，否则他们会施放“自我修复”，只有在所有首领都剩1点生命值时，该技能才会被打断——这个技能会为他们恢复总生命值的31%。",
		-- TODO: tw = "",
	},
});
local THIS_FIGHT_REQUIRES_TWO_TANKS_AS_EACH_PHASE_DESCRIPTION = createLocalizationString({
	readable = "This fight requires two tanks, as each phase has a different forced tank swap mechanic....",
	constant = "THIS_FIGHT_REQUIRES_TWO_TANKS_AS_EACH_PHASE_DESCRIPTION",
	export = true,
	text = {
		en = "This fight requires two tanks, as each phase has a different forced tank swap mechanic.\n\nThroughout the fight, the six pillars around the boss arena will occasionally activate and spawn in bombs of different types depending on the current phase. These pillars must be turned off by clicking the red button on their right side.\n\nDuring the first phase, the fire boss will be stacking Sprocketfire on the tank, via either Sprocketfire Punch, Furnace Surge, and Incendiary Bombs; and on the raid through the latter two. Furnace Surge can be avoided entirely even by the tank by running directly away from the boss while it does its frontal. Between 5 and 7 stacks, the off-tank should taunt and pick up the boss until the main tank's Sprocketfire runs out.\n\nDuring the second phase, the frost boss will be stacking Freezing on the raid, via Coolant Discharge, and Frost Bomb; and on the tank, via Supercooled Smash. This debuff can be dispelled, meaning one tank can handle the boss the entire phase - without worrying about getting Frozen Solid. Make sure to keep the tank and the raid below 9 stacks, because during the 10th, it will freeze the target, and when Coolant Discharge is cast, it'll cause a raid-wipe.\n\nDuring the third phase, the nature boss will be stacking Radiation Sickness on the raid via Radioactive Bomb; and on the tank through Hazardous Hammer. These stacks should be either dispelled, or at least kept low. Otherwise, when the Toxic Ventilation gets cast, it'll have massive AoE damage. Toxic Ventilation can be interrupted, but the lack of a cast bar can make it more challenging than normal - so those with kicks should pay close attention.\n\nDuring the fourth phase, STX-99/XD will spawn and have all of the abilities mentioned above, although it sounds chaotic, it makes each individual mechanic somewhat easier to deal with, since none of the three stacks will be a major concern as long as you continue dealing with the bombs, and remember the previous basic mechanics.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这场战斗需要两名坦克，因为每个阶段都有不同的强制换坦机制。\n\n整场战斗中，首领场地周围的六根柱子会偶尔激活，并根据当前阶段生成不同类型的炸弹。必须点击柱子右侧的红色按钮来关闭它们。\n\n第一阶段，火焰首领会在坦克身上叠加“链轮烈焰”，可通过“链轮烈焰拳”、“熔炉涌动”和“燃烧弹”施加；团队则会通过后两个技能叠加。即使是坦克，也能完全避开“熔炉涌动”：当其施放正面技能时，直接朝远离首领的方向跑即可。叠加到5到7层时，副坦克应当嘲讽并接手首领，直到主坦克的“链轮烈焰”消退。\n\n第二阶段，冰霜首领会在团队成员身上叠加“冻结”，来源是“冷却液排放”和“冰霜炸弹”；坦克则通过“过冷猛击”叠加。该减益可以被驱散，意味着一名坦克可以独自扛完整个阶段——无需担心被“彻底冻结”。务必要让坦克和团队都保持在9层以下，因为叠到第10层时，目标会被冻结，而此时若施放“冷却液排放”，就会导致团灭。\n\n第三阶段，自然首领会在团队成员身上叠加“辐射病”，来源是“放射性炸弹”；坦克则通过“危险之锤”叠加。这些层数应被驱散，或至少保持在较低水平。否则，当施放“毒性通风”时，会造成大量范围伤害。“毒性通风”可以打断，但它没有读条，所以比平时更难判断——拥有打断技能的人要格外留意。\n\n第四阶段，STX-99/XD会生成，并拥有上述所有技能。虽然听起来很混乱，但各个单独机制反而会好处理一些，因为只要继续处理炸弹并记住之前的基础机制，三种层数都不会成为大问题。",
		-- TODO: tw = "",
	},
});

local MATRIX_PUNCHOGRAPH_A = o(142345, {	-- Matrix Punchograph 3005-A
	description = [[~L.THIS_IS_LOCATED_OUTSIDE_OF_THE_INSTANCE_JUST_DESCRIPTION]],
	cost = { { "i", 9279, 1 } },	-- White Punch Card
	groups = {
		i(9280),	-- Yellow Punch Card
	},
});
local MATRIX_PUNCHOGRAPH_B = o(142475, {	-- Matrix Punchograph 3005-B
	description = [[~L.THIS_IS_LOCATED_IN_THE_BOTTOM_OF_THE_DESCRIPTION]],
	cost = { { "i", 9280, 1 } },	-- Yellow Punch Card
	groups = {
		i(9282),	-- Blue Punch Card
		i(14639, {	-- Schematic: Minor Recombobulator (RECIPE!)
			description = [[~L.IF_YOU_ARE_AN_ENGINEER_YOU_WILL_ALSO_DESCRIPTION]],
		}),
	},
});
local MATRIX_PUNCHOGRAPH_C = o(142476, {	-- Matrix Punchograph 3005-C
	description = [[~L.THIS_IS_LOCATED_AT_THE_BOTTOM_OF_THE_DESCRIPTION]],
	cost = { { "i", 9282, 1 } },	-- Blue Punch Card
	groups = {
		i(9281),	-- Red Punch Card
	},
});
local MATRIX_PUNCHOGRAPH_D = o(142696, {	-- Matrix Punchograph 3005-D
	description = [[~L.THIS_IS_LOCATED_IN_THE_WORKSHOP_BELOW_CROWD_DESCRIPTION]],
	cost = { { "i", 9281, 1 } },	-- Red Punch Card
	groups = {
		i(9316),	-- Prismatic Punch Card
		i(4413, {	-- Schematic: Discombobulator Ray (RECIPE!)
			description = [[~L.IF_YOU_ARE_AN_ENGINEER_AND_HAVE_A_DESCRIPTION]],
			provider = { "i", 9327 },	-- Security DELTA Data Access Card
		}),
	},
});

instanceroot(231, {	-- Gnomeregan
	lore = "Located in Dun Morogh, the technological wonder known as Gnomeregan has been the gnomes' capital city for generations. Recently, a hostile race of mutant troggs infested several regions of Dun Morogh - including the great gnome city. In a desperate attempt to destroy the invading troggs, High Tinker Mekkatorque ordered the emergency venting of the city's radioactive waste tanks. Several gnomes sought shelter from the airborne pollutants as they waited for the troggs to die or flee. Unfortunately, though the troggs became irradiated from the toxic assault - their siege continued, unabated. Those gnomes who were not killed by noxious seepage were forced to flee, seeking refuge in the nearby dwarven city of Ironforge. There, High Tinker Mekkatorque set out to enlist brave souls to help his people reclaim their beloved city.\n\nIt is rumored that Mekkatorque's once-trusted advisor, Mekgineer Thermaplug, betrayed his people by allowing the invasion to happen. Now, his sanity shattered, Thermaplug remains in Gnomeregan - furthering his dark schemes and acting as the city's new techno-overlord.",
	zoneTextAreaID = 133,	-- Gnomeregan
	mapID = GNOMEREGAN,
	coords = {
		{ 18.4, 38.6, DUN_MOROGH },	-- Gnomeregan [Dun Morogh]
	},
	maps = { GNOMEREGAN_LEVEL2, GNOMEREGAN_LEVEL3, GNOMEREGAN_LEVEL4 },
	sharedLockout = 1,
	isRaid = true,
	lvl = 19,
	groups = {
		n(ZONE_DROPS, {
			i(9510, {	-- Caverndeep Trudgers
				crs = {
					6228,	-- Dark Iron Ambassador
					6235,	-- Electrocutioner 6000
					7800,	-- Mekgineer Thermaplugg
					7079,	-- Viscous Fallout
				},
			}),
			i(5108, {	-- Dark Iron Leather
				cr = 6212,	-- Dark Iron Agent
			}),
			applyclassicphase(SOD_PHASE_TWO, i(216634, { timeline = { ADDED_1_15_1 } })),	-- GG12-082 Cartridge Fuse
			i(9490, {	-- Gizmotron Megachopper
				crs = {
					6232,	-- Arcane Nullifier X-21
					6207,	-- Caverndeep Ambusher
					6206,	-- Caverndeep Burrower
					6212,	-- Dark Iron Agent
					6220,	-- Irradiated Horror
					6329,	-- Irradiated Pillager
					7603,	-- Leprous Assistant
					6223,	-- Leprous Defender
					6222,	-- Leprous Technician
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6226,	-- Mechano-Flamewalker
					6227,	-- Mechano-Frostwalker
					6225,	-- Mechano-Tank
					6230,	-- Peacekeeper Security Suit
				},
			}),
			i(9308),	-- Grime-Encrusted Object
			i(9326, {	-- Grime-Encrusted Ring
				timeline = { REMOVED_1_15_1 },
				cr = 6212,	-- Dark Iron Agent
			}),
			applyclassicphase(SOD_PHASE_TWO, i(216661, {	-- Grime-Encrusted Ring
				timeline = { ADDED_1_15_1 },
				crs = {
					6212,	-- Dark Iron Agent
					6228,	-- Dark Iron Ambassador
				},
			})),
			applyclassicphase(SOD_PHASE_TWO, i(216661, { timeline = { ADDED_1_15_1 } })),	-- Grime-Encrusted Salvage
			applyclassicphase(SOD_PHASE_TWO, i(215430, { timeline = { ADDED_1_15_1 } })),	-- Gnomeregan Fallout
			i(9489, {	-- Gyromatic Icemaker
				crs = {
					6232,	-- Arcane Nullifier X-21
					6212,	-- Dark Iron Agent
					6220,	-- Irradiated Horror
					7603,	-- Leprous Assistant
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6227,	-- Mechano-Frostwalker
					6230,	-- Peacekeeper Security Suit
				},
			}),
			i(9487, {	-- Hi-Tech Supergun
				crs = {
					6232,	-- Arcane Nullifier X-21
					6207,	-- Caverndeep Ambusher
					6206,	-- Caverndeep Burrower
					6211,	-- Caverndeep Reaver
					6212,	-- Dark Iron Agent
					6391,	-- Holdout Warrior
					6220,	-- Irradiated Horror
					6329,	-- Irradiated Pillager
					7603,	-- Leprous Assistant
					6223,	-- Leprous Defender
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6230,	-- Peacekeeper Security Suit
				},
			}),
			i(9491),	-- Hotshot Pilot's Gloves
			i(9508, {	-- Mechbuilder's Overalls
				crs = {
					6232,	-- Arcane Nullifier X-21
					6212,	-- Dark Iron Agent
					6223,	-- Leprous Defender
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6230,	-- Peacekeeper Security Suit
				},
				-- TODO: new itemdb file required to remove this requirement
			}),
			i(9488, {	-- Oscillating Power Hammer
				crs = {
					6232,	-- Arcane Nullifier X-21
					6207,	-- Caverndeep Ambusher
					6206,	-- Caverndeep Burrower
					6211,	-- Caverndeep Reaver
					6212,	-- Dark Iron Agent
					6329,	-- Irradiated Pillager
					7603,	-- Leprous Assistant
					6223,	-- Leprous Defender
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6226,	-- Mechano-Flamewalker
					6227,	-- Mechano-Frostwalker
					6225,	-- Mechano-Tank
					6230,	-- Peacekeeper Security Suit
				},
			}),
			i(9509, {	-- Petrolspill Leggings
				crs = {
					6232,	-- Arcane Nullifier X-21
					6207,	-- Caverndeep Ambusher
					6206,	-- Caverndeep Burrower
					6212,	-- Dark Iron Agent
					6391,	-- Holdout Warrior
					6220,	-- Irradiated Horror
					6329,	-- Irradiated Pillager
					6218,	-- Irradiated Slime
					7603,	-- Leprous Assistant
					6223,	-- Leprous Defender
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6227,	-- Mechano-Frostwalker
					6230,	-- Peacekeeper Security Suit
				},
			}),
			i(9309, {	-- Robo-mechanical Guts
				description = [[~L.THESE_CAN_DROP_FROM_ANY_MECHANICAL_UNIT_IN_DESCRIPTION]],
				races = ALLIANCE_ONLY,
			}),
			i(9486, {	-- Supercharger Battle Axe
				crs = {
					6232,	-- Arcane Nullifier X-21
					6207,	-- Caverndeep Ambusher
					6206,	-- Caverndeep Burrower
					6211,	-- Caverndeep Reaver
					6212,	-- Dark Iron Agent
					6392,	-- Holdout Medic
					6220,	-- Irradiated Horror
					6329,	-- Irradiated Pillager
					6223,	-- Leprous Defender
					6224,	-- Leprous Machinesmith
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6227,	-- Mechano-Frostwalker
					6225,	-- Mechano-Tank
					6230,	-- Peacekeeper Security Suit
				},
			}),
			i(9485, {	-- Vibroblade
				crs = {
					6232,	-- Arcane Nullifier X-21
					6207,	-- Caverndeep Ambusher
					6206,	-- Caverndeep Burrower
					6212,	-- Dark Iron Agent
					6220,	-- Irradiated Horror
					6329,	-- Irradiated Pillager
					7603,	-- Leprous Assistant
					6223,	-- Leprous Defender
					6234,	-- Mechanized Guardian
					6233,	-- Mechanized Sentry
					6226,	-- Mechano-Flamewalker
					6227,	-- Mechano-Frostwalker
					6230,	-- Peacekeeper Security Suit
				},
			}),
			i(9279, {	-- White Punch Card
				description = [[~L.THIS_CAN_BE_LOOTED_FROM_CREATURES_OUTSIDE_OF_DESCRIPTION]],
			}),
		}),
		MATRIX_PUNCHOGRAPH_A,
		MATRIX_PUNCHOGRAPH_B,
		MATRIX_PUNCHOGRAPH_C,
		MATRIX_PUNCHOGRAPH_D,
		-- In Season of Discovery, this version of the instance has been deprecated and removed in favor of the raid.
		d(DIFFICULTY.DUNGEON.NORMAL, bubbleDownTimelineEventSelf(REMOVED_1_15_1, {
		n(QUESTS, {
			header(HEADERS.Object, 142487, {	-- The Sparklematic 5200
				q(2951, {	-- The Sparklematic 5200!
					provider = { "o", 142487 },	-- The Sparklematic 5200
					groups = {
						objective(1, {	-- 0/1 Grime-Encrusted Object
							cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
						}),
					},
				}),
				q(4601, {	-- The Sparklematic 5200!
					providers = {
						{ "o", 15084 },	-- The Sparklematic 5200
					},
					groups = {
						objective(1, {	-- 0/1 Grime-Encrusted Object
							cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
						}),
					},
				}),
				q(4602, {	-- The Sparklematic 5200!
					providers = {
						{ "o", 15085 },	-- The Sparklematic 5200
					},
					groups = {
						objective(1, {	-- 0/1 Grime-Encrusted Object
							cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
						}),
					},
				}),
				q(2952, {	-- The Sparklematic 5200!
					sourceQuest = 2951,	-- The Sparklematic 5200!
					provider = { "o", 142487 },	-- The Sparklematic 5200
					cost = { { "i", 9308, 1 } },	-- Grime-Encrusted Object
					groups = {
						i(9363),	-- Sparklematic-Wrapped Box
					},
				}),
				q(4605, {	-- The Sparklematic 5200!
					sourceQuest = 4601,	-- The Sparklematic 5200!
					providers = {
						{ "o", 15084 },	-- The Sparklematic 5200
					},
					cost = { { "i", 9308, 1 } },	-- Grime-Encrusted Object
					groups = {
						i(9363),	-- Sparklematic-Wrapped Box
					},
				}),
				q(4606, {	-- The Sparklematic 5200!
					sourceQuest = 4602,	-- The Sparklematic 5200!
					providers = {
						{ "o", 15085 },	-- The Sparklematic 5200
					},
					cost = { { "i", 9308, 1 } },	-- Grime-Encrusted Object
					groups = {
						i(9363),	-- Sparklematic-Wrapped Box
					},
				}),
				q(2953, {	-- More Sparklematic Action
					sourceQuest = 2952,	-- The Sparklematic 5200!
					provider = { "o", 142487 },	-- The Sparklematic 5200
					repeatable = true,
					groups = {
						objective(1, {	-- 0/1 Grime-Encrusted Object
							cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
						}),
						i(9363),	-- Sparklematic-Wrapped Box
					},
				}),
				q(4603, {	-- More Sparklematic Action
					sourceQuest = 4605,	-- The Sparklematic 5200!
					providers = {
						{ "o", 15084 },	-- The Sparklematic 5200
					},
					repeatable = true,
					groups = {
						objective(1, {	-- 0/1 Grime-Encrusted Object
							cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
						}),
						i(9363),	-- Sparklematic-Wrapped Box
					},
				}),
				q(4604, {	-- More Sparklematic Action
					sourceQuest = 4606,	-- The Sparklematic 5200!
					providers = {
						{ "o", 15085 },	-- The Sparklematic 5200
					},
					repeatable = true,
					groups = {
						objective(1, {	-- 0/1 Grime-Encrusted Object
							cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
						}),
						i(9363),	-- Sparklematic-Wrapped Box
					},
				}),
			}),
			q(2904, {	-- A Fine Mess
				qg = 7850,	-- Kernobee
				maps = { STRANGLETHORN_VALE },
				lvl = 20,
				groups = {
					objective(1, {	-- Kernobee Rescue
						provider = { "n", 7850 },	-- Kernobee
					}),
					i(9536),	-- Fairywing Mantle
					i(9535),	-- Fire-welded Bracers
				},
			}),
			q(2931, {	-- Castpipe's Task
				qg = 4077,	-- Gaxim Rustfizzle
				coord = { 59.6, 67.0, STONETALON_MOUNTAINS },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 25,
			}),
			q(2842, {	-- Chief Engineer Scooty
				description = [[~L.ALTHOUGH_THIS_QUEST_IS_AVAILABLE_FROM_LEVEL_IF_DESCRIPTION]],
				qg = 3413,	-- Sovik <Engineering Supplies>
				coord = { 75.6, 25.2, ORGRIMMAR },
				maps = { STRANGLETHORN_VALE },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(2930, {	-- Data Rescue
				sourceQuest = 2931,	-- Castpipe's Task
				qg = 7950,	-- Master Mechanic Castpipe
				coord = { 70.2, 48.4, IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Prismatic Punch Card
						provider = { "i", 9316 },	-- Prismatic Punch Card
					}),
					i(9604),	-- Mechanic's Pipehammer
					i(9605),	-- Repairman's Cape
				},
			}),
			q(2924, {	-- Essential Artificials
				sourceQuest = 2925,	-- Klockmort's Essentials
				qg = 6169,	-- Klockmort Spannerspan
				coord = { 68.2, 46.2, IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/12 Essential Artificial
						providers = {
							{ "i",   9278 },	-- Essential Artificial
							{ "o", 142344 },	-- Artificial Extrapolator
						},
						description = [[~L.THESE_ARE_SCATTERED_THROUGHOUT_THE_INSTANCE_THEY_ARE_DESCRIPTION]],
					}),
				},
			}),
			q(2926, {	-- Gnogaine
				sourceQuest = 2927,	-- The Day After
				qg = 1268,	-- Ozzie Togglevolt
				coord = { 45.8, 49.2, DUN_MOROGH },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Full Leaden Collection Phial
						providers = {
							{ "i", 9284 },	-- Full Leaden Collection Phial
							{ "i", 9283 },	-- Empty Leaden Collection Phial
						},
						cr = 6329,	-- Irradiated Pillager
					}),
				},
			}),
			q(2948, {	-- Gnome Improvement
				sourceQuest = 2947,	-- Return of the Ring [Alliance]
				qg = 6826,	-- Talvash del Kissel
				coord = { 36.2, 3.8, IRONFORGE },
				cost = {
					{ "i", 9362, 1 },	-- Brilliant Gold Ring
					{ "g", 3000 },	-- 30s
				},
				races = ALLIANCE_ONLY,
				lvl = 28,
				groups = {
					objective(1, {	-- 0/1 Silver Bar
						cost = {{ "i", 2842, 1 }},	-- Silver Bar
					}),
					objective(2, {	-- 0/1 Moss Agate
						cost = {{ "i", 1206, 1 }},	-- Moss Agate
					}),
					i(9538),	-- Talvash's Gold Ring
				},
			}),
			q(2843, {	-- Gnomer-gooooone!
				sourceQuest = 2842,	-- Chief Engineer Scooty
				qg = 7853,	-- Scooty <Chief Engineer>
				coord = { 27.6, 77.4, STRANGLETHORN_VALE },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					i(9173, {	-- Goblin Transponder
						description = [[~L.YOU_DO_NOT_NEED_TO_KEEP_THIS_IN_DESCRIPTION]],
					}),
				},
			}),
			q(2945, {	-- Grime-Encrusted Ring
				description = [[~L.TAKE_THIS_TO_THE_SPARKLEMATIC_DESCRIPTION]],
				qs = 9326,	-- Grime-Encrusted Ring (QS!)
				lvl = 24,
				groups = {
					i(9362),	-- Brilliant Gold Ring
				},
			}),
			q(2928, {	-- Gyrodrillmatic Excavationators
				qg = 6579,	-- Shoni the Shilent
				coords = {
					{ 55.5, 12.5, STORMWIND_CITY },
				},
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/24 Robo-mechanical Guts
						provider = { "i", 9309 },	-- Robo-mechanical Guts
					}),
					i(9608),	-- Shoni's Disarming Tool
					i(9609),	-- Shilly Mitts
				},
			}),
			q(2925, {	-- Klockmort's Essentials
				qg = 6142,	-- Mathiel
				coord = { 59.2, 45.2, DARNASSUS },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 24,
			}),
			q(2950, {	-- Nogg's Ring Redo
				sourceQuest = 2949,	-- Return of the Ring [Horde]
				qg = 3412,	-- Nogg <Expert Engineer>
				coords = {
					{ 75.8, 25.2, ORGRIMMAR },
				},
				cost = {
					{ "i", 9362, 1 },	-- Brilliant Gold Ring
					{ "g", 3000 },	-- 30s
				},
				races = HORDE_ONLY,
				lvl = 28,
				groups = {
					objective(1, {	-- 0/1 Silver Bar
						cost = {{ "i", 2842, 1 }},	-- Silver Bar
					}),
					objective(2, {	-- 0/1 Moss Agate
						cost = {{ "i", 1206, 1 }},	-- Moss Agate
					}),
					i(9588),	-- Nogg's Gold Ring
				},
			}),
			q(2947, {	-- Return of the Ring [Alliance]
				sourceQuest = 2945,	-- Grime-Encrusted Ring
				provider = { "o", 142487 },	-- The Sparklematic 5200
				maps = { IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 28,
				groups = {
					i(9362),	-- Brilliant Gold Ring
				},
			}),
			q(2949, {	-- Return of the Ring [Horde]
				sourceQuest = 2945,	-- Grime-Encrusted Ring
				provider = { "o", 142487 },	-- The Sparklematic 5200
				maps = { ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 28,
				groups = {
					i(9362),	-- Brilliant Gold Ring
				},
			}),
			q(2841, {	-- Rig Wars
				qg = 3412,	-- Nogg <Expert Engineer>
				coord = { 75.8, 25.2, ORGRIMMAR },
				races = HORDE_ONLY,
				lockCriteria = { 1, "questID", 2842 },	-- Chief Engineer Scooty
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Rig Blueprints
						providers = {
							{ "i",   9153 },	-- Rig Blueprints
							{ "o", 142477 },	-- Thermaplugg's Safe
						},
					}),
					objective(2, {	-- 0/1 Thermaplugg's Safe Combination
						provider = { "i", 9299 },	-- Thermaplugg's Safe Combination
						cr = 7800,	-- Mekgineer Thermaplugg
					}),
					i(9623),	-- Civinad Robes
					i(9625),	-- Dual Reinforced Leggings
					i(9624),	-- Triprunner Dungarees
				},
			}),
			q(2922, {	-- Save Techbot's Brain!
				sourceQuest = 2923,	-- Tinkmaster Overspark
				qg = 7944,	-- Tinkmaster Overspark <Master Gnome Engineer>
				coord = { 70.4, 49.4, IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Techbot's Memory Core
						provider = { "i", 9277 },	-- Techbot's Memory Core
					}),
				},
			}),
			q(2927, {	-- The Day After
				qg = 6569,	-- Gnoarn
				coord = { 69.6, 50.6, IRONFORGE },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(2929, {	-- The Grand Betrayal
				qg = 7937,	-- High Tinker Mekkatorque <King of Gnomes>
				coord = { 69.2, 49.2, IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Mekgineer Thermaplugg
						provider = { "n", 7800 },	-- Mekgineer Thermaplugg
					}),
					i(9623),	-- Civinad Robes
					i(9625),	-- Dual Reinforced Leggings
					i(9624),	-- Triprunner Dungarees
				},
			}),
			q(2962, {	-- The Only Cure is More Green Glow
				sourceQuest = 2926,	-- Gnogaine
				qg = 1268,	-- Ozzie Togglevolt
				coord = { 45.8, 49.2, DUN_MOROGH },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 High Potency Radioactive Fallout
						providers = {
							{ "i", 9365 },	-- High Potency Radioactive Fallout
							{ "i", 9364 },	-- Heavy Leaden Collection Phial
						},
						cr = 6219,	-- Corrosive Lurker
					}),
				},
			}),
			q(2923, {	-- Tinkmaster Overspark
				qg = 7917,	-- Brother Sarno
				coords = {
					{ 40.6, 30.0, STORMWIND_CITY },
				},
				maps = { IRONFORGE },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
		}),
		n(REWARDS, {
			container(9363, {	-- Sparklematic-Wrapped Box
				description = [[~L.KILL_HOSTILE_CREATURES_FOR_GRIME_ENCRUSTED_OBJECT_CLEAN_DESCRIPTION]],
				groups = {
					i(9280),	-- Yellow Punch Card
					i(10299),	-- Gnomeregan Amulet
					i(10298),	-- Gnomeregan Band
				},
			}),
		}),
		n(6231, {	-- Techbot
			description = [[~L.LOCATED_OUTSIDE_THE_INSTANCE_NEAR_THE_TELEPORTER_DESCRIPTION]],
			groups = {
				i(9277),	-- Techbot's Memory Core
				i(9444),	-- Techbot CPU Shell
			},
		}),
		e(419, {	-- Grubbis
			creatureID = 7361,
			groups = {
				i(9445),	-- Grubbis Paws
			},
		}),
		e(420, {	-- Viscous Fallout
			creatureID = 7079,
			groups = {
				i(9452),	-- Hydrocane
				i(9453),	-- Toxic Revenger
				i(9454),	-- Acidic Walkers
			},
		}),
		e(421, {	-- Electrocutioner 6000
			creatureID = 6235,
			groups = {
				i(6893, {	-- Workshop Key
					description = [[~L.THIS_KEY_ALLOWS_YOU_TO_GET_INTO_THE_DESCRIPTION]],
				}),
				i(9446),	-- Electrocutioner Leg
				i(9448),	-- Spidertank Oilrag
				i(9447),	-- Electrocutioner Lagnut
			},
		}),
		e(418, {	-- Crowd Pummeler 9-60
			creatureID = 6229,
			groups = {
				i(9449),	-- Manual Crowd Pummeler
				i(9450),	-- Gnomebot Operating Boots
			},
		}),
		n(RARES, {
			n(6228, {	-- Dark Iron Ambassador
				i(5108),	-- Dark Iron Leather
				i(9456),	-- Glass Shooter
				i(9457),	-- Royal Diplomatic Scepter
				i(9455),	-- Emissary Cuffs
			}),
		}),
		e(422, {	-- Mekgineer Thermaplugg
			creatureID = 7800,
			groups = {
				ach(634),	-- Gnomeregan
				i(9459),	-- Thermaplugg's Left Arm
				i(9458),	-- Thermaplugg's Central Core
				i(9492),	-- Electromagnetic Gigaflux Reactivator
				i(9461),	-- Charged Gear
				i(4415),	-- Schematic: Craftsman's Monocle (RECIPE!)
				i(4413),	-- Schematic: Discombobulator Ray (RECIPE!)
				i(6716),	-- Schematic: EZ-Thro Dynamite (RECIPE!)
				i(4411),	-- Schematic: Flame Deflector (RECIPE!)
				i(6672),	-- Schematic: Flash Bomb (RECIPE!)
				i(7742),	-- Schematic: Gnomish Cloaking Device (RECIPE!)
				i(7560),	-- Schematic: Gnomish Universal Remote (RECIPE!)
				i(7561),	-- Schematic: Goblin Jumper Cables (RECIPE!)
				i(4416),	-- Schematic: Goblin Land Mine (RECIPE!)
				i(7192),	-- Schematic: Goblin Rocket Boots
				i(4417),	-- Schematic: Large Seaforium Charge (RECIPE!)
				i(4408),	-- Schematic: Mechanical Squirrel Box (RECIPE!)
				i(4412),	-- Schematic: Moonsight Rifle (RECIPE!)
				i(4414),	-- Schematic: Portable Bronze Mortar (RECIPE!)
				i(4410),	-- Schematic: Shadow Goggles (RECIPE!)
				i(4409),	-- Schematic: Small Seaforium Charge (RECIPE!)
			},
		}),
		})),
		applyclassicphase(SOD_PHASE_TWO, d(DIFFICULTY.SOD.PLAYER10, {
			description = [[~L.THIS_INSTANCE_WAS_CONVERTED_FROM_A_NORMAL_DIFFICULTY_DESCRIPTION]],
			timeline = { ADDED_1_15_1 },
			lvl = 40,
			groups = {
				n(QUESTS, {
					q(79985, {	-- A Fine Mess
						qg = 7850,	-- Kernobee
						maps = { STRANGLETHORN_VALE },
						lvl = 40,
						groups = {
							i(9536),	-- Fairywing Mantle
							i(9535),	-- Fire-welded Bracers
						},
					}),
					q(80133, {	-- Chief Engineer Scooty
						qg = 3413,	-- Sovik <Engineering Supplies>
						coord = { 75.6, 25.2, ORGRIMMAR },
						maps = { STRANGLETHORN_VALE },
						races = HORDE_ONLY,
						lvl = 40,
					}),
					q(80143, {	-- Data Rescue
						qg = 7950,	-- Master Mechanic Castpipe
						coord = { 70.2, 48.4, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Prismatic Punch Card
								provider = { "i", 9316 },	-- Prismatic Punch Card
							}),
							i(217005),	-- Repairman's Cape
							i(217006),	-- Mechanic's Pipehammer
						},
					}),
					q(80136, {	-- Essential Artificials
						sourceQuest = 80135,	-- Klockmort's Essentials
						qg = 6169,	-- Klockmort Spannerspan
						coord = { 68.2, 46.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/12 Essential Artificial
								providers = {
									{ "i",   9278 },	-- Essential Artificial
									{ "o", 142344 },	-- Artificial Extrapolator
								},
								description = [[~L.THESE_ARE_SCATTERED_THROUGHOUT_THE_INSTANCE_THEY_ARE_DESCRIPTION]],
							}),
						},
					}),
					q(80139, {	-- Gnogaine
						sourceQuest = 2927,	-- The Day After
						qg = 1268,	-- Ozzie Togglevolt
						coord = { 45.8, 49.2, DUN_MOROGH },
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Full Leaden Collection Phial
								providers = {
									{ "i", 9284 },	-- Full Leaden Collection Phial
									{ "i", 9283 },	-- Empty Leaden Collection Phial
								},
								cr = 6329,	-- Irradiated Pillager
							}),
						},
					}),
					q(80131, {	-- Gnome Improvement
						sourceQuest = 79987,	-- Return of the Ring [Alliance]
						qg = 6826,	-- Talvash del Kissel
						coord = { 36.2, 3.8, IRONFORGE },
						cost = {
							{ "i", 216662, 1 },	-- Brilliant Gold Ring
							{ "g", 3000 },	-- 30s
						},
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Silver Bar
								cost = {{ "i", 2842, 1 }},	-- Silver Bar
							}),
							objective(2, {	-- 0/1 Moss Agate
								cost = {{ "i", 1206, 1 }},	-- Moss Agate
							}),
							i(216673),	-- Talvash's Brilliant Gold Ring
						},
					}),
					q(80134, {	-- Gnomer-gooooone!
						sourceQuest = 80133,	-- Chief Engineer Scooty
						qg = 7853,	-- Scooty <Chief Engineer>
						coord = { 27.6, 77.4, STRANGLETHORN_VALE },
						races = HORDE_ONLY,
						lvl = 40,
						groups = {
							i(9173, {	-- Goblin Transponder
								description = [[~L.YOU_DO_NOT_NEED_TO_KEEP_THIS_IN_DESCRIPTION]],
							}),
						},
					}),
					q(79986, {	-- Grime-Encrusted Ring
						description = [[~L.TAKE_THIS_TO_THE_SPARKLEMATIC_DESCRIPTION]],
						qs = 216661,	-- Grime-Encrusted Ring (QS!)
						lvl = 40,
						groups = {
							i(216662),	-- Brilliant Gold Ring
						},
					}),
					q(80181, {	-- Gyrodrillmatic Excavationators
						qg = 6579,	-- Shoni the Shilent
						coords = {
							{ 55.5, 12.5, STORMWIND_CITY },
						},
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/24 Robo-mechanical Guts
								provider = { "i", 9309 },	-- Robo-mechanical Guts
							}),
							i(216679),	-- Shoni's Dismantling Tool
							i(216680),	-- Shilly Mittens
						},
					}),
					q(80135, {	-- Klockmort's Essentials
						qg = 6142,	-- Mathiel
						coord = { 59.2, 45.2, DARNASSUS },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						lvl = 40,
					}),
					q(80160, {	-- More Sparklematic Action
						sourceQuest = 80153,	-- The Sparklematic 5200!
						provider = { "o", 175084 },	-- The Sparklematic 5200
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Grime-Encrusted Object
								cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
							}),
							i(9363),	-- Sparklematic-Wrapped Box
						},
					}),
					q(80155, {	-- More Sparklematic Action
						sourceQuest = 80158,	-- The Sparklematic 5200!
						provider = { "o", 142487 },	-- The Sparklematic 5200
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Grime-Encrusted Object
								cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
							}),
							i(9363),	-- Sparklematic-Wrapped Box
						},
					}),
					q(80141, {	-- Nogg's Ring Redo
						sourceQuest = 80140,	-- Return of the Ring [Horde]
						qg = 3412,	-- Nogg <Expert Engineer>
						coords = {
							{ 75.8, 25.2, ORGRIMMAR },
						},
						cost = {
							{ "i", 216662, 1 },	-- Brilliant Gold Ring
							{ "g", 3000 },	-- 30s
						},
						races = HORDE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Silver Bar
								cost = {{ "i", 2842, 1 }},	-- Silver Bar
							}),
							objective(2, {	-- 0/1 Moss Agate
								cost = {{ "i", 1206, 1 }},	-- Moss Agate
							}),
							i(216674),	-- Nogg's Brilliant Gold Ring
						},
					}),
					q(79984, {	-- Quadrangulation
						description = YOU_CAN_TECHNICALLY_SKIP_THIS_QUEST_IF_YOU_DESCRIPTION,
						sourceQuest = 79981,	-- The Corroded Core
						qg = 7853,	-- Scooty <Chief Engineer>
						coord = { 27.6, 77.4, STRANGLETHORN_VALE },
						maps = {
							DUSTWALLOW_MARSH,
							DESOLACE,
							TANARIS,
							FERALAS,
						},
						lvl = 40,
						groups = {
							objective(1, {	-- Quadrangulation Beacon 001
								provider = { "o", 424074 },	-- Quadrangulation Beacon 001
								coord = { 58.6, 13.0, DUSTWALLOW_MARSH },
							}),
							objective(2, {	-- Quadrangulation Beacon 002
								provider = { "o", 424075 },	-- Quadrangulation Beacon 002
								coord = { 32.01, 72.72, DESOLACE },
							}),
							objective(3, {	-- Quadrangulation Beacon 003
								provider = { "o", 424076 },	-- Quadrangulation Beacon 003
								coord = { 37.8, 27.3, TANARIS },
							}),
							objective(4, {	-- Quadrangulation Beacon 004
								provider = { "o", 424077 },	-- Quadrangulation Beacon 004
								coord = { 29.3, 93.8, FERALAS },
							}),
						},
					}),
					q(79987, {	-- Return of the Ring [Alliance]
						sourceQuest = 79986,	-- Grime-Encrusted Ring
						provider = { "o", 142487 },	-- The Sparklematic 5200
						qs = 216662,	-- Brilliant Gold Ring (QS!)
						maps = { IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 40,
					}),
					q(80140, {	-- Return of the Ring [Horde]
						sourceQuest = 79986,	-- Grime-Encrusted Ring
						provider = { "o", 142487 },	-- The Sparklematic 5200
						qs = 216662,	-- Brilliant Gold Ring (QS!)
						maps = { ORGRIMMAR },
						races = HORDE_ONLY,
						lvl = 40,
					}),
					q(80132, {	-- Rig Wars
						qg = 3412,	-- Nogg <Expert Engineer>
						coord = { 75.8, 25.2, ORGRIMMAR },
						races = HORDE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Rig Blueprints
								providers = {
									{ "i",   9153 },	-- Rig Blueprints
									{ "o", 142477 },	-- Thermaplugg's Safe
								},
							}),
							objective(2, {	-- 0/1 Thermaplugg's Safe Combination
								provider = { "i", 9299 },	-- Thermaplugg's Safe Combination
								cr = 7800,	-- Mekgineer Thermaplugg
							}),
							i(216675),	-- Pristine Civinad Robes
							i(216676),	-- Nimble Triprunner Dungarees
							i(216678),	-- Triple Reinforced Leggings
						},
					}),
					q(79705, {	-- Salvaging the Salvagematic
						sourceQuest = 79626,	-- The Salvagematic 9000!
						qg = 217689,	-- Ziri "The Wrench" Littlesprocket <Gearhead>
						lvl = 40,
						groups = {
							objective(1, {	-- 0/10 Mithril Bar
								cost = {{ "i", 3860, 10 }},	-- 10x Mithril Bar
							}),
							objective(2, {	-- 0/5 Greater Mystic Essence
								cost = {{ "i", 11135, 5 }},	-- 5x Greater Mystic Essence
							}),
							objective(3, {	-- 0/3 GG12-082 Cartridge Fuse
								cost = {{ "i", 216634, 3 }},	-- 3x GG12-082 Cartridge Fuse
							}),
							objective(4, {	-- 0/1 Pristine G-7 C.O.R.E. Processor
								cost = {{ "i", 213735, 1 }},	-- Pristine G-7 C.O.R.E. Processor
							}),
						},
					}),
					q(80137, {	-- Save Techbot's Brain!
						sourceQuest = 80138,	-- Tinkmaster Overspark
						qg = 7944,	-- Tinkmaster Overspark <Master Gnome Engineer>
						coord = { 70.4, 49.4, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Techbot's Memory Core
								provider = { "i", 9277 },	-- Techbot's Memory Core
							}),
						},
					}),
					q(79981, {	-- The Corroded Core
						qg = 218237,	-- Wirdal Wondergear <Gnomeregan Refugee>
						qs = 213736,	-- Corroded G-7 C.O.R.E. Processor (QS!)
						maps = { FERALAS },
						lvl = 40,
					}),
					q(80180, {	-- The Grand Betrayal
						qg = 7937,	-- High Tinker Mekkatorque <King of Gnomes>
						coord = { 69.2, 49.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Mekgineer Thermaplugg
								provider = { "n", 218537 },	-- Mekgineer Thermaplugg
							}),
							i(216675),	-- Pristine Civinad Robes
							i(216676),	-- Nimble Triprunner Dungarees
							i(216678),	-- Triple Reinforced Leggings
						},
					}),
					q(80324, {	-- The Mad King [Alliance]
						qg = 7937,	-- High Tinker Mekkatorque <King of Gnomes>
						qs = 217350,	-- Thermaplugg's Engineering Notes (A) (QS!)
						coord = { 69.0, 49.0, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							i(213344),	-- Gnomeregan Peace Officer's Torque
							i(213343),	-- Justice Badge
							i(213346),	-- Pendant of Homecoming
							i(213345),	-- Piston Pendant
						},
					}),
					q(80325, {	-- The Mad King [Horde]
						qg = 3412,	-- Nogg <Expert Engineer>
						qs = 217351,	-- Thermaplugg's Engineering Notes (B) (QS!)
						coord = { 75.8, 25.2, ORGRIMMAR },
						races = HORDE_ONLY,
						lvl = 40,
						groups = {
							i(213344),	-- Gnomeregan Peace Officer's Torque
							i(213343),	-- Justice Badge
							i(213346),	-- Pendant of Homecoming
							i(213345),	-- Piston Pendant
						},
					}),
					q(80182, {	-- The Only Cure is More Green Glow
						sourceQuest = 80139,	-- Gnogaine
						qg = 1268,	-- Ozzie Togglevolt
						coord = { 45.8, 49.2, DUN_MOROGH },
						races = ALLIANCE_ONLY,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 High Potency Radioactive Fallout
								providers = {
									{ "i", 9365 },	-- High Potency Radioactive Fallout
									{ "i", 9364 },	-- Heavy Leaden Collection Phial
								},
								cr = 6219,	-- Corrosive Lurker
							}),
						},
					}),
					q(79626, {	-- The Salvagematic 9000!
						provider = { "o", 422483 },	-- The Salvagematic 9000
						cost = {
							{ "g", 3000 },	-- 30s
						},
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Grime-Encrusted Salvage
								cost = {{ "i", 213427, 1 }},	-- Grime-Encrusted Salvage
							}),
						},
					}),
					q(79704, {	-- The Salvagematic 9000!
						sourceQuest = 79705,	-- Salvaging the Salvagematic
						provider = { "o", 422483 },	-- The Salvagematic 9000
						cost = {
							{ "g", 3000 },	-- 30s
						},
						repeatable = true,	-- TODO: Confirm this?
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Grime-Encrusted Salvage
								cost = {{ "i", 213427, 1 }},	-- Grime-Encrusted Salvage
							}),
							i(213641, {	-- Box of Gnomeregan Salvage
								i(216637),	-- A Pile of Random Parts
								i(213378),	-- Unstable Microfilament
								i(213370),	-- Irradiated Leather Scraps
								i(213381),	-- Pile of Tarnished Gears
								i(213371),	-- Crate of Tainted Gniodine Solution
								i(213373),	-- Reflective Scrapmetal
							}),
						},
					}),
					q(80161, {	-- The Sparklematic 5200!
						provider = { "o", 175084 },	-- The Sparklematic 5200
						cost = { { "i", 9308, 1 } },	-- Grime-Encrusted Object
						lvl = 40,
						groups = {
							i(9363),	-- Sparklematic-Wrapped Box
						},
					}),
					q(80153, {	-- The Sparklematic 5200!
						sourceQuest = 80161,	-- The Sparklematic 5200!
						provider = { "o", 175084 },	-- The Sparklematic 5200
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Grime-Encrusted Object
								cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
							}),
							i(9363),	-- Sparklematic-Wrapped Box
						},
					}),
					q(80157, {	-- The Sparklematic 5200!
						provider = { "o", 142487 },	-- The Sparklematic 5200
						cost = { { "i", 9308, 1 } },	-- Grime-Encrusted Object
						lvl = 40,
						groups = {
							i(9363),	-- Sparklematic-Wrapped Box
						},
					}),
					q(80158, {	-- The Sparklematic 5200!
						sourceQuest = 80157,	-- The Sparklematic 5200!
						provider = { "o", 142487 },	-- The Sparklematic 5200
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Grime-Encrusted Object
								cost = {{ "i", 9308, 1 }},	-- Grime-Encrusted Object
							}),
							i(9363),	-- Sparklematic-Wrapped Box
						},
					}),
					q(80138, {	-- Tinkmaster Overspark
						qg = 7917,	-- Brother Sarno
						coords = {
							{ 40.6, 30.0, STORMWIND_CITY },
						},
						maps = { IRONFORGE },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						lvl = 40,
					}),
					q(79982, {	-- Warranty Claim
						sourceQuest = 79981,	-- The Corroded Core
						qg = 218237,	-- Wirdal Wondergear <Gnomeregan Refugee>
						coord = { 84.2, 43.8, FERALAS },
						lvl = 40,
						groups = {
							objective(1, {	-- 0/1 Charged Voidcore
								providers = {
									{ "i", 216636 },	-- Charged Voidcore
									{ "i", 216635 },	-- Spent Voidcore
									{ "i", 216645 },	-- Mote of Darkness
								},
							}),
							i(213735),	-- Pristine G-7 C.O.R.E. Processor
						},
					}),
				}),
				n(VENDORS, {
					n(217689, {	-- Ziri "The Wrench" Littlesprocket <Gearhead>
						sourceQuest = 79705,	-- Salvaging the Salvagematic
						description = LOCATED_IN_THE_CLEAN_ZONE_DESCRIPTION,
						groups = {
							-- Recipes
							i(215141, {	-- Enchanted Sigil: Innovation
								cost = 250000,	-- 25g
							}),
							i(215138, {	-- Formula: Enchant Chest - Retricutioner (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215129, {	-- Formula: Enchant Weapon - Dismantle (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215367, {	-- Pattern: Faintly Glowing Leather (RECIPE!)
								cost = 150000,	-- 15g
							}),
							i(215152, {	-- Pattern: Glowing Gneuro-Linked Cowl (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215422, {	-- Pattern: Glowing Hyperconductive Scale Coif (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215423, {	-- Pattern: Gneuro-Conductive Channeler's Hood (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215149, {	-- Pattern: Gneuro-Linked Arcano-Filament Monocle (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215368, {	-- Pattern: Hyperconductive Arcano-Filament (RECIPE!)
								cost = 150000,	-- 15g
							}),
							i(215424, {	-- Pattern: Rad-Resistant Scale Hood (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215384, {	-- Plans: Low-Background Truesilver Plates (RECIPE!)
								cost = 150000,	-- 15g
							}),
							i(215383, {	-- Plans: Reflective Truesilver Braincage (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215155, {	-- Plans: Tempered Interference-Negating Helmet (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215433, {	-- Recipe: Insulating Gniodine (RECIPE!)
								cost = 150000,	-- 15g
							}),
							i(215163, {	-- Recipe: Mildly-Irradiated Rejuvenation Potion (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215432, {	-- Schematic: Ez-Thro Radiation Bomb (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215431, {	-- Schematic: High-Yield Radiation Bomb (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215156, {	-- Schematic: Hyperconductive Goldwrap (RECIPE!)
								cost = 250000,	-- 25g
							}),
							i(215429, {	-- Schematic: Polished Truesilver Gears (RECIPE!)
								cost = 250000,	-- 15g
							}),
							i(215153, {	-- Schematic: Whirling Truesilver Gearwall (RECIPE!)
								cost = 250000,	-- 25g
							}),
							-- Plate
							i(213316, {	-- H.A.Z.A.R.D. Breastplate
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(213330, {	-- H.A.Z.A.R.D. Legplates
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(213335, {	-- H.A.Z.A.R.D. Boots
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							i(216485, {	-- Shockforged Breastplate
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(216486, {	-- Shockforged Legplates
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(216484, {	-- Shockforged Battleboots
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							-- Mail
							i(213314, {	-- Electromantic Chainmail
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(213315, {	-- Electromantic Chainshirt
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(213333, {	-- Electromantic Chausses
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(213334, {	-- Electromantic Gambeson
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(213338, {	-- Electromantic Grounding Boots
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							i(213339, {	-- Electromantic Grounding Sabatons
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							-- Leather
							i(213312, {	-- Insulated Apron
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(213331, {	-- Insulated Leggings
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(213342, {	-- Insulated Galoshes
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							i(213313, {	-- Insulated Chestguard
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(213332, {	-- Insulated Legguards
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(213341, {	-- Insulated Workboots
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							-- Cloth
							i(213311, {	-- Hyperconductive Robe
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(213328, {	-- Hyperconductive Pantaloons
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(213337, {	-- Hyperconductive Sandals
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							i(213310, {	-- Hyperconductive Shimmershirt
								cost = { { "i", 217008, 1 } },	-- Power Depleted Chest
							}),
							i(213329, {	-- Hyperconductive Skirt
								cost = { { "i", 217009, 1 } },	-- Power Depleted Legs
							}),
							i(213336, {	-- Hyperconductive Walkers
								cost = { { "i", 217007, 1 } },	-- Power Depleted Boots
							}),
							i(216646, {	-- Ziri's Mystery Crate
								description = CONTAINS_RANDOM_REAGENTS_AND_WORLD_DROPS_WITHIN_CAN_DESCRIPTION,
								cost = { { "i", 216637, 3 } },	-- A Pile of Random Parts
							}),
						},
					}),
				}),
				n(COMMON_BOSS_DROPS, {
					description = THE_FOLLOWING_CAN_DROP_FROM_THREE_OF_THE_DESCRIPTION,
					crs = {
						220072,	-- Electrocutioner 6000
						218537,	-- Mekgineer Thermaplugg
						218242,	-- STX-04/BD
					},
					groups = {
						i(217008),	-- Power Depleted Chest
						i(217009),	-- Power Depleted Legs
						i(217007),	-- Power Depleted Boots
						i(215377),	-- Irradiated Robe
						i(215379),	-- Irradiated Trousers
						i(215378),	-- Irradiated Boots
					},
				}),
				n(216666, {	-- Techbot
					description = [[~L.LOCATED_OUTSIDE_THE_INSTANCE_NEAR_THE_TELEPORTER_DESCRIPTION]],
					groups = {
						i(213736),	-- Corroded G-7 C.O.R.E. Processor
						i(9277),	-- Techbot's Memory Core
						i(9444),	-- Techbot CPU Shell
					},
				}),
				n(217280, {	-- Grubbis
					description = THE_GRUBBIS_FIGHT_STARTS_WITH_A_SHORT_GAUNTLET_DESCRIPTION,
					groups = {
						i(213542),	-- The Necro-Gnomicon
						i(213351),	-- Irradiated Tower Shield
						i(213327),	-- Belt of the Trogg Berserker
						i(213294),	-- Caverndeep Sabatons
						i(213326),	-- Girdle of Reclamation
						i(213288),	-- Grubbis Grubby Gauntlets
						i(213324),	-- Electromagnetic Waistcord
						i(213304),	-- Troggslayer Pauldrons
						i(213323),	-- Cord of Deep Earth
						i(213322),	-- Skullduggery Waistband
						i(213321),	-- Volatile Concoction Belt
						i(215437),	-- Trogg Transfigurator 3000
						i(216490),	-- Idol of Wrath
						i(215435),	-- Libram of Benediction
						i(215436),	-- Totem of Invigorating Flame
					},
				}),
				n(220007, {	-- Viscous Fallout
					description = HE_WILL_DROP_POOLS_OF_TOXIC_SLIME_THAT_DESCRIPTION,
					groups = {
						i(213291),	-- Toxic Revenger II
						i(213352),	-- Gear-Mender's Grace
						i(213353),	-- Defibrillating Staff
						i(213289),	-- Hydrostaff
						i(213355),	-- Falco's Sting
						i(213307),	-- Drape of Dismantling
						i(213413),	-- Generously Padded Shoulderpads
						i(213302),	-- Mantle of the Cunning Negotiator
						i(213299),	-- Petrolspill Pants
						i(213301),	-- Synthetic Mantle
						i(213285),	-- Lev's Oil-Stained Bindings
						i(213290),	-- Acidic Waders
					},
				}),
				n(220072, {	-- Electrocutioner 6000
					description = THE_MAIN_MECHANIC_OF_THIS_FIGHT_COMES_FROM_DESCRIPTION,
					groups = {
						i(213560),	-- Mechanostrider Muffler
						i(213286),	-- Electrocutioner's Needle
						i(213354),	-- Staff of the Evil Genius
						i(213293),	-- Hi-tech Supergun Mk.VII
						i(213559),	-- Mechanostrider Gear Shifter
						i(213309),	-- Cloak of Invention
						i(213418),	-- Welded Truesilver Ringlets
						i(213279),	-- Reflective Skullcap
						i(213319),	-- Machinist's Gloves
						i(213300),	-- Fighter Ace Gloves
						i(213414),	-- Mech-Mender's Sash
						i(213298),	-- Mechbuilder's Overalls
						i(213287),	-- Electrocutioner Hexnut
						i(216494),	-- Aragriar's Whimsical World Warper
					},
				}),
				n(215728, {	-- Crowd Pummeler 9-60
					description = THIS_FIGHT_ONLY_REQUIRES_ONE_TANK_AND_SHOULD_DESCRIPTION,
					groups = {
						i(213442),	-- Cogmaster's Claw
						i(213295),	-- Ultrasonic Vibroblade
						i(210741),	-- Automatic Crowd Pummeler
						i(213292),	-- Gizmotron Gigachopper
						i(213408),	-- Gyromatic Macro-Adjustor
						i(213419),	-- 9-60 Repair Manual
						i(213412),	-- Dielectric Safety Shield
						i(213305),	-- Machined Alloy Shoulderplates
						i(213317),	-- Experimental Aim Stabilizers
						i(213278),	-- Bonk-Maestro's Handguards
						i(213340),	-- Gnomebot Operators Boots
						i(213415),	-- Tinker's Wrist Wraps
						i(215449),	-- World Shrinker
					},
				}),
				n(218242, {	-- Mechanical Menagerie (STX-04/BD)
					description = THE_CHICKEN_SQUIRREL_AND_WHELP_MUST_BE_TANKED_DESCRIPTION,
					groups = {
						i(213410),	-- Glimmering Gizmoblade
						i(213297),	-- Oscillating Blasthammer
						i(213296),	-- Supercharged Headchopper
						i(213411),	-- Izzleflick's Inextinguishable Igniter
						i(213306),	-- Ingenuity's Cover
						i(213308),	-- Prototype Parachute Cloak
						i(213280),	-- Marksman's Scopevisor
						i(213303),	-- Lightning Rod Spaulders
						i(213320),	-- Fingers of Arcane Accuracy
						i(213325),	-- Darkvision Girdle
						i(215380),	-- Power-Assisted Lifting Belt
						i(213318),	-- Ornate Dark Iron Bangles
						i(213417),	-- Truesilver Filament Coif
						i(4415),	-- Schematic: Craftsman's Monocle (RECIPE!)
						i(4413),	-- Schematic: Discombobulator Ray (RECIPE!)
						i(6716),	-- Schematic: EZ-Thro Dynamite (RECIPE!)
						i(4411),	-- Schematic: Flame Deflector (RECIPE!)
						i(6672),	-- Schematic: Flash Bomb (RECIPE!)
						i(7742),	-- Schematic: Gnomish Cloaking Device (RECIPE!)
						i(7560),	-- Schematic: Gnomish Universal Remote (RECIPE!)
						i(4416),	-- Schematic: Goblin Land Mine (RECIPE!)
						i(7192),	-- Schematic: Goblin Rocket Boots
						i(4417),	-- Schematic: Large Seaforium Charge (RECIPE!)
						i(4408),	-- Schematic: Mechanical Squirrel Box (RECIPE!)
						i(4412),	-- Schematic: Moonsight Rifle (RECIPE!)
						i(4414),	-- Schematic: Portable Bronze Mortar (RECIPE!)
						i(4409),	-- Schematic: Small Seaforium Charge (RECIPE!)
					},
				}),
				n(218537, {	-- Mekgineer Thermaplugg
					description = THIS_FIGHT_REQUIRES_TWO_TANKS_AS_EACH_PHASE_DESCRIPTION,
					groups = {
						i(13325),	-- Fluorescent Green Mechanostrider (MOUNT!)
						i(217350),	-- Thermaplugg's Engineering Notes (A)
						i(217351),	-- Thermaplugg's Engineering Notes (H)
						-- Fist Weapons
						i(213409),	-- Mekkatorque's Arcano-Shredder
						-- Guns
						i(213356),	-- Thermaplugg's Custom Blaster
						-- Two-Handed Axe
						i(213416),	-- Thermaplugg's Rocket Cleaver
						-- Cloth
						i(213281),	-- Electromagnetic Hyperflux Reactivator
						i(216608),	-- Radiant Ray Reflectors
						-- Rings
						i(213283),	-- Hypercharged Gear of Conflagration
						i(213284),	-- Hypercharged Gear of Devastation
						i(213282),	-- Hypercharged Gear of Innovation
						-- Trinkets
						i(215461),	-- Domesticated Attack Chicken
						i(213349),	-- Gniodine Pill Bottle
						i(213348),	-- Gyromatic Experiment 420b
						i(213347),	-- Miniaturized Combustion Chamber
						i(213350),	-- Wirdal's Hardened Core
						-- Original recipe drops.
						i(4415),	-- Schematic: Craftsman's Monocle (RECIPE!)
						i(4413),	-- Schematic: Discombobulator Ray (RECIPE!)
						i(6716),	-- Schematic: EZ-Thro Dynamite (RECIPE!)
						i(4411),	-- Schematic: Flame Deflector (RECIPE!)
						i(6672),	-- Schematic: Flash Bomb (RECIPE!)
						i(7742),	-- Schematic: Gnomish Cloaking Device (RECIPE!)
						i(7560),	-- Schematic: Gnomish Universal Remote (RECIPE!)
						i(7561),	-- Schematic: Goblin Jumper Cables (RECIPE!)
						i(4416),	-- Schematic: Goblin Land Mine (RECIPE!)
						i(7192),	-- Schematic: Goblin Rocket Boots
						i(4417),	-- Schematic: Large Seaforium Charge (RECIPE!)
						i(4408),	-- Schematic: Mechanical Squirrel Box (RECIPE!)
						i(4412),	-- Schematic: Moonsight Rifle (RECIPE!)
						i(4414),	-- Schematic: Portable Bronze Mortar (RECIPE!)
						i(4410),	-- Schematic: Shadow Goggles (RECIPE!)
						i(4409),	-- Schematic: Small Seaforium Charge (RECIPE!)
					},
				}),
			},
		})),
	},
});

