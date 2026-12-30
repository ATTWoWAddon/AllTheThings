---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local TO_UNLOCK_THIS_FACTION_YOU_MUST_COMPLETE_THE_DESCRIPTION = createLocalizationString({
	readable = "To unlock this faction, you must complete The Final Atonement questline in Revendreth....",
	constant = "TO_UNLOCK_THIS_FACTION_YOU_MUST_COMPLETE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "To unlock this faction, you must complete |cFFFFD700The Final Atonement|r questline in Revendreth.\n\nReputation with The Avowed is gained first by killing Depraved mobs outside the Halls of Atonement. Once you reach Friendly, use your |cFFFFFFFFSinstone Fragments|r to complete daily quests and summon Inquisitors, High Inquisitors, and Grand Inquisitors.\n\nMembers of the |cFFfe040fVenthyr Covenant|r can purchase a special mount and cosmetic cloak from the Avowed quartermaster that are unavailable to other covenants.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要解锁这个阵营，你必须完成雷文德斯的|cFFFFD700最后的赎罪|r任务线。\n\n首先可以通过击杀赎罪大厅外的堕落者怪物来获得悔罪者声望。达到友好后，使用你的|cFFFFFFFF罪碑碎片|r完成日常任务，并召唤审判官、高阶审判官和大审判官。\n\n|cFFfe040f温西尔盟约|r的成员可以从悔罪者军需官处购买特殊坐骑和装饰披风，这些物品不对其他盟约开放。",
		-- TODO: tw = "",
	},
});
local FUGITIVE_SOULS_ARE_FRIENDLY_NPCS_THAT_CAN_BE_DESCRIPTION = createLocalizationString({
	readable = "Fugitive Souls are friendly NPCs that can be found all over the Court of Harvesters. Fi...",
	constant = "FUGITIVE_SOULS_ARE_FRIENDLY_NPCS_THAT_CAN_BE_DESCRIPTION",
	export = true,
	text = {
		en = "Fugitive Souls are friendly NPCs that can be found all over the Court of Harvesters. Find them and bring them to an Avowed Ritualist to perform a ritual of absolution.\n\nOnly one soul can be picked up at a time.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "逃亡之魂是友好的非玩家角色，分布于收割者之庭各处。找到它们，并带到一个悔罪者仪式师那里执行赦罪仪式。\n\n一次只能带走一个灵魂。",
		-- TODO: tw = "",
	},
});
local REQUIRES_INQUISITOR_OTILIAS_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION = createLocalizationString({
	readable = "Requires Inquisitor Otilia's Sinstone to summon. Sinstones have a chance of dropping fr...",
	constant = "REQUIRES_INQUISITOR_OTILIAS_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff18bb0aInquisitor Otilia's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff18bb0a审判官奥蒂莉亚的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_INQUISITOR_PETRES_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION = createLocalizationString({
	readable = "Requires Inquisitor Petre's Sinstone to summon. Sinstones have a chance of dropping fro...",
	constant = "REQUIRES_INQUISITOR_PETRES_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff18bb0aInquisitor Petre's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff18bb0a审判官佩特雷的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_INQUISITOR_SORINS_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION = createLocalizationString({
	readable = "Requires Inquisitor Sorin's Sinstone to summon. Sinstones have a chance of dropping fro...",
	constant = "REQUIRES_INQUISITOR_SORINS_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff18bb0aInquisitor Sorin's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff18bb0a审判官索林的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_INQUISITOR_TRAIANS_SINSTONE_TO_SUMMON_INQUISITOR_TRAIAN_DESCRIPTION = createLocalizationString({
	readable = "Requires Inquisitor Traian's Sinstone to summon. Inquisitor Traian is killed as part of...",
	constant = "REQUIRES_INQUISITOR_TRAIANS_SINSTONE_TO_SUMMON_INQUISITOR_TRAIAN_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff18bb0aInquisitor Traian's Sinstone|r to summon. Inquisitor Traian is killed as part of the quest |cFFFFD700Hunting an Inquisitor|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff18bb0a审判官特拉扬的罪碑|r才能召唤。审判官特拉扬会在任务|cFFFFD700猎杀审判官|r中被击杀。",
		-- TODO: tw = "",
	},
});
local REQUIRES_HIGH_INQUISITOR_DACIANS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION = createLocalizationString({
	readable = "Requires High Inquisitor Dacian's Sinstone to summon. Sinstones have a chance of droppi...",
	constant = "REQUIRES_HIGH_INQUISITOR_DACIANS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff0c5baeHigh Inquisitor Dacian's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff0c5bae高阶审判官达契安的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_HIGH_INQUISITOR_GABIS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION = createLocalizationString({
	readable = "Requires High Inquisitor Gabi's Sinstone to summon. Sinstones have a chance of dropping...",
	constant = "REQUIRES_HIGH_INQUISITOR_GABIS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff0c5baeHigh Inquisitor Gabi's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff0c5bae高阶审判官加比的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_HIGH_INQUISITOR_MAGDAS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION = createLocalizationString({
	readable = "Requires High Inquisitor Magda's Sinstone to summon. Sinstones have a chance of droppin...",
	constant = "REQUIRES_HIGH_INQUISITOR_MAGDAS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff0c5baeHigh Inquisitor Magda's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff0c5bae高阶审判官玛格达的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_HIGH_INQUISITOR_RADUS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION = createLocalizationString({
	readable = "Requires High Inquisitor Radu's Sinstone to summon. Sinstones have a chance of dropping...",
	constant = "REQUIRES_HIGH_INQUISITOR_RADUS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff0c5baeHigh Inquisitor Radu's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff0c5bae高阶审判官拉杜的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_GRAND_INQUISITOR_AURICAS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION = createLocalizationString({
	readable = "Requires Grand Inquisitor Aurica's Sinstone to summon. Sinstones have a chance of dropp...",
	constant = "REQUIRES_GRAND_INQUISITOR_AURICAS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff712daaGrand Inquisitor Aurica's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff712daa大审判官奥莉卡的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_GRAND_INQUISITOR_NICUS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION = createLocalizationString({
	readable = "Requires Grand Inquisitor Nicu's Sinstone to summon. Sinstones have a chance of droppin...",
	constant = "REQUIRES_GRAND_INQUISITOR_NICUS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION",
	export = true,
	text = {
		en = "Requires |cff712daaGrand Inquisitor Nicu's Sinstone|r to summon. Sinstones have a chance of dropping from the Depraved mobs around Halls of Atonement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff712daa大审判官尼库的罪碑|r才能召唤。罪碑有几率从赎罪大厅周围的堕落者怪物身上掉落。",
		-- TODO: tw = "",
	},
});
local THERE_IS_A_CHANCE_TO_FIND_THIS_VENDOR_DESCRIPTION = createLocalizationString({
	readable = "There is a chance to find this vendor when opening a crypt with an Atonement Crypt Key....",
	constant = "THERE_IS_A_CHANCE_TO_FIND_THIS_VENDOR_DESCRIPTION",
	export = true,
	text = {
		en = "There is a chance to find this vendor when opening a crypt with an |cFFFFFFFFAtonement Crypt Key|r.\n\nHe runs away shortly after exiting the crypt, so make your purchases quickly!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "用|cFFFFFFFF赎罪地窖钥匙|r打开地窖时，有几率找到这个商人。\n\n他出地窖后不久就会逃跑，所以请尽快购买！",
		-- TODO: tw = "",
	},
});
local PANCHA_PERIODICALLY_BRINGS_OUT_A_SOUL_TO_HELP_DESCRIPTION = createLocalizationString({
	readable = "Pancha periodically brings out a soul to help it earn atonement. When she has a soul an...",
	constant = "PANCHA_PERIODICALLY_BRINGS_OUT_A_SOUL_TO_HELP_DESCRIPTION",
	export = true,
	text = {
		en = "Pancha periodically brings out a soul to help it earn atonement. When she has a soul and the broken bell next to her is present, you can repair it for 30 |cFFFFFFFFInfused Rubies|r. Depending on which soul Caretaker Pancha has, you will get a 20-minute buff that helps you earn reputation with The Avowed.\n\nThe bell will be unavailable from :00 to :30, at which point Caretaker Pancha will bring out a new soul until the next hour begins. Once the bell is repaired, anyone can ring it to get the buff, but it disappears a few minutes later.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "潘恰会定期带出一个灵魂，帮助它获得赎罪。当她带有一个灵魂且身旁的破损之钟在场时，你可以用 30 颗|cFFFFFFFF注能红宝石|r将其修复。根据看护者潘恰所带的灵魂不同，你将获得一个持续 20 分钟的增益效果，帮助你获得悔罪者声望。\n\n破损之钟在每小时的 :00 到 :30 期间不可用，此时看护者潘恰会带出一个新的灵魂，直到下一个整点开始。破损之钟被修复后，任何人都可以敲响它来获得增益效果，但增益效果几分钟后就会消失。",
		-- TODO: tw = "",
	},
});
local REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_DESCRIPTION = createLocalizationString({
	readable = "Repairing the Broken Bell when this soul is present will increase your chance to find A...",
	constant = "REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_DESCRIPTION",
	export = true,
	text = {
		en = "Repairing the Broken Bell when this soul is present will increase your chance to find |cFFFFFFFFAtonement Crypt Keys|r, but enemy venthyr will detect you from further away.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当这个灵魂在场时修复破损之钟，会提高你找到|cFFFFFFFF赎罪地窖钥匙|r的几率，但敌对温西尔会从更远的距离发现你。",
		-- TODO: tw = "",
	},
});
local REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_D20F8_DESCRIPTION = createLocalizationString({
	readable = "Repairing the Broken Bell when this soul is present will increase the amount of Sinston...",
	constant = "REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_D20F8_DESCRIPTION",
	export = true,
	text = {
		en = "Repairing the Broken Bell when this soul is present will increase the amount of |cFFFFFFFFSinstones|r you loot, but your damage will be reduced.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当这个灵魂在场时修复破损之钟，会增加你拾取的|cFFFFFFFF罪碑|r数量，但你的伤害会降低。",
		-- TODO: tw = "",
	},
});
local REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_31496_DESCRIPTION = createLocalizationString({
	readable = "Repairing the Broken Bell when this soul is present will increase your reputation from...",
	constant = "REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_31496_DESCRIPTION",
	export = true,
	text = {
		en = "Repairing the Broken Bell when this soul is present will increase your reputation from killing mobs, but you will take more damage.\n\nCharacters who are Friendly or higher with The Avowed will get +1 Avowed reputation per kill and occasionally +50 with Court of Harvesters.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当这个灵魂在场时修复破损之钟，会提高你击杀怪物获得的声望，但你受到的伤害会增加。\n\n与悔罪者声望达到友好或更高的角色，每次击杀会获得 +1 点悔罪者声望，偶尔还会获得 +50 点收割者之庭声望。",
		-- TODO: tw = "",
	},
});
local REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_DEF55_DESCRIPTION = createLocalizationString({
	readable = "Repairing the Broken Bell when this soul is present will increase your reputation from...",
	constant = "REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_DEF55_DESCRIPTION",
	export = true,
	text = {
		en = "Repairing the Broken Bell when this soul is present will increase your reputation from killing Inquisitors, but vengeful souls will periodically attack you.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当这个灵魂在场时修复破损之钟，会提高你击杀审判官获得的声望，但复仇之魂会周期性地攻击你。",
		-- TODO: tw = "",
	},
});
local REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_3626D_DESCRIPTION = createLocalizationString({
	readable = "Repairing the Broken Bell when this soul is present will increase your reputation from...",
	constant = "REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_3626D_DESCRIPTION",
	export = true,
	text = {
		en = "Repairing the Broken Bell when this soul is present will increase your reputation from absolving Fugitive Souls, but enemy venthyr will detect you from further away.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当这个灵魂在场时修复破损之钟，会提高你赦免逃亡之魂获得的声望，但敌对温西尔会从更远的距离发现你。",
		-- TODO: tw = "",
	},
});

local SINSTONE_FRAGMENTS = 1816;

maproot(SHADOWLANDS, REVENDRETH, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(FACTIONS, {
			header(HEADERS.Faction, FACTION_THE_AVOWED, {	-- The Avowed
				icon = 458226,
				description = TO_UNLOCK_THIS_FACTION_YOU_MUST_COMPLETE_THE_DESCRIPTION,
				sourceQuests = { 57929 },	-- Hunting an Inquisitor (unlocks ability to collect Sinstone Fragments + gain reputation)
				groups = {
					faction(FACTION_THE_AVOWED, {	-- The Avowed
						icon = 458226,
					}),
					n(ACHIEVEMENTS, {
						ach(14274, {	-- Absolution for All
							description = FUGITIVE_SOULS_ARE_FRIENDLY_NPCS_THAT_CAN_BE_DESCRIPTION,
							crs = { 156150 },	-- Fugitive Soul
						}),
						ach(14273, {	-- Crypt Kicker
							sourceQuests = { 57928 },	-- Atonement Crypt Key
							cost = { { "i", 172957, 50 } },	-- 50x Atonement Crypt Key
						}),
						ach(14276, {	-- It's Always Sinny in Revendreth
							crit(48135, {	-- Inquisitor Otilia
								_npcs = { 156918 },
							}),
							crit(48134, {	-- Inquisitor Petre
								_npcs = { 156919 },
							}),
							crit(48133, {	-- Inquisitor Sorin
								_npcs = { 156916 },
							}),
							crit(48136, {	-- Inquisitor Traian
								_npcs = { 159151 },
							}),
							crit(48140, {	-- High Inquisitor Dacian
								_npcs = { 159155 },
							}),
							crit(48137, {	-- High Inquisitor Gabi
								_npcs = { 159152 },
							}),
							crit(48139, {	-- High Inquisitor Magda
								_npcs = { 159154 },
							}),
							crit(48138, {	-- High Inquisitor Radu
								_npcs = { 159153 },
							}),
							crit(48142, {	-- Grand Inquisitor Aurica
								_npcs = { 159157 },
							}),
							crit(48141, {	-- Grand Inquisitor Nicu
								_npcs = { 159156 },
							}),
						}),
						ach(14277, {	-- The Accuser's Avowed
							-- Meta Achievement
							sym = {{"meta_achievement",
								14274,	-- Absolution for All
								14273,	-- Crypt Kicker
								14276,	-- It's Always Sinny in Revendreth
							}},
							groups = { title(423) },	-- Cryptkeeper
						}),
					}),
					n(QUESTS, sharedData({
						sourceQuests = { 57929 },	-- Hunting an Inquisitor
						provider = { "n", 160248 },	-- Archivist Fane
						coord = { 73.0, 52.0, REVENDRETH },
						repeatable = true,
					}, {
						q(58127, {	-- Inquisitor Sinstone
							cost = { { "c", SINSTONE_FRAGMENTS, 100 } },
							groups = {
								i(173793, {	-- Inquisitor Sinstone
									sym = {{"select","itemID",
										172998,	-- Inquisitor Otilia's Sinstone
										172997,	-- Inquisitor Petre's Sinstone
										172996,	-- Inquisitor Sorin's Sinstone
										172999,	-- Inquisitor Traian's Sinstone
									}},
								}),
							},
						}),
						q(58128, {	-- High Inquisitor Sinstone
							cost = { { "c", SINSTONE_FRAGMENTS, 250 } },
							groups = {
								i(173794, {	-- High Inquisitor Sinstone
									sym = {{"select","itemID",
										173006,	-- High Inquisitor Dacian's Sinstone
										173000,	-- High Inquisitor Gabi's Sinstone
										173005,	-- High Inquisitor Magda's Sinstone
										173001,	-- High Inquisitor Radu's Sinstone
									}},
								}),
							},
						}),
						q(58129, {	-- Grand Inquisitor Sinstone
							groups = {
								objective(1, {	-- 0/10 Grand Inquisitor's Sinstone Fragment
									cost = {{ "i", 180451, 10 }},	-- 10x Grand Inquisitor's Sinstone Fragment
								}),
								i(173795, {	-- Grand Inquisitor Sinstone
									sym = {{"select","itemID",
										173008,	-- Grand Inquisitor Aurica's Sinstone
										173007,	-- Grand Inquisitor Nicu's Sinstone
									}},
								}),
							},
						}),
					})),
					n(QUESTS, {
						q(62653, {	-- Stop the Inquisition
							sourceQuests = { 57929 },	-- Hunting an Inquisitor
							provider = { "n", 167332 },	-- Gresit
							coord = { 71.7, 40.3, REVENDRETH },
							isWeekly = true,
							groups = {
								objective(1, {	-- 0/1 Inquisitor slain
									providers = {
										{ "n", 156916 },	-- Inquisitor Sorin
										{ "n", 159151 },	-- Inquisitor Traian
										{ "n", 159154 },	-- High Inquisitor Magda
										{ "n", 159157 },	-- Grand Inquisitor Aurica
										{ "n", 156918 },	-- Inquisitor Otilia
										{ "n", 159152 },	-- High Inquisitor Gabi
										{ "n", 159155 },	-- High Inquisitor Dacian
										{ "n", 156919 },	-- Inquisitor Petre
										{ "n", 159153 },	-- High Inquisitor Radu
										{ "n", 159156 },	-- Grand Inquisitor Nicu
									},
								}),
							},
						}),
					}),
					n(RARES, {
						n(INQUISITORS, {
							n(COMMON_BOSS_DROPS, {
								crs = {
									156918,	-- Inquisitor Otilia
									156919,	-- Inquisitor Petre
									156916,	-- Inquisitor Sorin
									159151,	-- Inquisitor Traian
								},
								groups = {
									i(173721),	-- Love and Terror
									i(184214),	-- Chained Manacles
									i(180451),	-- Grand Inquisitor's Sinstone Fragment
									i(180493),	-- Inquisitor's Robes
									i(184213),	-- Ritualist's Soles
									i(184217),	-- Sinstone Stompers
								},
							}),
							n(156918, {	-- Inquisitor Otilia
								description = REQUIRES_INQUISITOR_OTILIAS_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION,
								coord = { 64.8, 46.6, REVENDRETH },
								provider = { "i", 172998 },	-- Inquisitor Otilia's Sinstone
							}),
							n(156919, {	-- Inquisitor Petre
								description = REQUIRES_INQUISITOR_PETRES_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION,
								coord = { 67.2, 43.6, REVENDRETH },
								provider = { "i", 172997 },	-- Inquisitor Petre's Sinstone
							}),
							n(156916, {	-- Inquisitor Sorin
								description = REQUIRES_INQUISITOR_SORINS_SINSTONE_TO_SUMMON_SINSTONES_HAVE_DESCRIPTION,
								coord = { 69.6, 47.6, REVENDRETH },
								provider = { "i", 172996 },	-- Inquisitor Sorin's Sinstone
							}),
							n(159151, {	-- Inquisitor Traian
								description = REQUIRES_INQUISITOR_TRAIANS_SINSTONE_TO_SUMMON_INQUISITOR_TRAIAN_DESCRIPTION,
								coord = { 76.0, 51.8, REVENDRETH },
								provider = { "i", 172999 },	-- Inquisitor Traian's Sinstone
							}),
						}),
						n(HIGH_INQUISITORS, {
							-- TODO: add any missing loot (some is npc-specific, some is shared, ugh)
							n(COMMON_BOSS_DROPS, {
								crs = {
									159155,	-- High Inquisitor Dacian
									159152,	-- High Inquisitor Gabi
									159154,	-- High Inquisitor Magda
									159153,	-- High Inquisitor Radu
								},
								groups = {
									i(173721),	-- Love and Terror
									i(180451),	-- Grand Inquisitor's Sinstone Fragment
									i(184211),	-- High Inquisitor's Banded Cincture
									i(184212),	-- Intimidator Trainer's Cuffs
									i(184214),	-- Chained Manacles
									i(184215),	-- Depraved Houndmaster's Grips
									i(184216),	-- Stoneborn Bodyguard's Shoulderplates
								},
							}),
							n(159155, {	-- High Inquisitor Dacian
								description = REQUIRES_HIGH_INQUISITOR_DACIANS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION,
								coord = { 72.0, 53.0, REVENDRETH },
								provider = { "i", 173006 },	-- High Inquisitor Dacian's Sinstone
								groups = {
									i(180496),	-- High Inquisitor's Drape of Shame
								},
							}),
							n(159152, {	-- High Inquisitor Gabi
								description = REQUIRES_HIGH_INQUISITOR_GABIS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION,
								coord = { 75.2, 44.2, REVENDRETH },
								provider = { "i", 173000 },	-- High Inquisitor Gabi's Sinstone
								groups = {
									i(180500),	-- High Inquisitor's Bloody Cloak
								},
							}),
							n(159154, {	-- High Inquisitor Magda
								description = REQUIRES_HIGH_INQUISITOR_MAGDAS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION,
								coord = { 69.6, 52.0, REVENDRETH },
								provider = { "i", 173005 },	-- High Inquisitor Magda's Sinstone
								groups = {
									i(180498),	-- High Inquisitor's Obscene Shawl
								},
							}),
							n(159153, {	-- High Inquisitor Radu
								description = REQUIRES_HIGH_INQUISITOR_RADUS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION,
								coord = { 71.4, 42.2, REVENDRETH },
								provider = { "i", 173001 },	-- High Inquisitor Radu's Sinstone
								groups = {
									i(180499),	-- High Inquisitor's Cloak of Fanaticism
								},
							}),
						}),
						n(GRAND_INQUISITORS, {
							n(COMMON_BOSS_DROPS, {
								crs = {
									159157,	-- Grand Inquisitor Aurica
									159156,	-- Grand Inquisitor Nicu
								},
								groups = {
									i(173721),	-- Love and Terror
									i(177803),	-- Grand Inquisitor's Stave
									i(184210),	-- Spiked Cudgel fo the Inquisition (sic)
								},
							}),
							n(159157, {	-- Grand Inquisitor Aurica
								description = REQUIRES_GRAND_INQUISITOR_AURICAS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION,
								coord = { 69.7, 45.4, REVENDRETH },
								provider = { "i", 173008 },	-- Grand Inquisitor Aurica's Sinstone
							}),
							n(159156, {	-- Grand Inquisitor Nicu
								description = REQUIRES_GRAND_INQUISITOR_NICUS_SINSTONE_TO_SUMMON_SINSTONES_DESCRIPTION,
								coord = { 64.6, 52.6, REVENDRETH },
								provider = { "i", 173007 },	-- Grand Inquisitor Nicu's Sinstone
							}),
						}),
					}),
					n(TREASURES, {
						o(364482, {	-- Collected Sinstone Fragments
							coord = { 72.9, 52.0, REVENDRETH },
							isWeekly = true,
							groups = { currency(SINSTONE_FRAGMENTS) },
						}),
					}),
					n(VENDORS, {
						n(173705, {	-- Archivist Janeera <Avowed Quartermaster>
							coord = { 73.0, 52.0, REVENDRETH },
							groups = bubbleDownClassicRep(FACTION_THE_AVOWED, {
								{		-- Neutral
								}, {	-- Friendly
								}, {	-- Honored
									i(184222, {	-- Lemet's Requisition Orders (CI!)
										cost = { { "c", SINSTONE_FRAGMENTS, 350 } },
									}),
									i(182660, {	-- Recipe: Shadestone (RECIPE!)
										cost = { { "c", SINSTONE_FRAGMENTS, 35 } },
									}),
								}, {	-- Revered
									n(VENTHYR, sharedData({customCollect = "SL_COV_VEN" }, {
										i(180940, {	-- Ebony Crypt Keeper's Mantle
											cost = { { "c", SINSTONE_FRAGMENTS, 500 } },
										}),
									})),
									i(182890, {	-- Rapid Recitation Quill (TOY!)
										cost = { { "c", SINSTONE_FRAGMENTS, 500 } },
									}),
									i(184219, {	-- Treatise on Sinstone Fragment Acquisition (CI!)
										cost = { { "c", SINSTONE_FRAGMENTS, 600 } },
									}),
								}, {	-- Exalted
									i(184221, {	-- Archivist's Quill
										cost = { { "c", SINSTONE_FRAGMENTS, 1000 } },
									}),
									i(184220, {	-- Encyclopedia of Sinstone Fragment Recovery (CI!)
										cost = { { "c", SINSTONE_FRAGMENTS, 1200 } },
									}),
									n(VENTHYR, sharedData({customCollect = "SL_COV_VEN" }, {
										i(182954, {	-- Inquisition Gargon (MOUNT!)
											cost = { { "c", SINSTONE_FRAGMENTS, 2000 } },
										}),
									})),
									i(184218, {	-- Vulgarity Arbiter (TOY!)
										cost = { { "c", SINSTONE_FRAGMENTS, 1000 } },
									}),
								},
							}),
						}),
						n(159088, {	-- Bored Dredger
							description = THERE_IS_A_CHANCE_TO_FIND_THIS_VENDOR_DESCRIPTION,
							sourceQuests = { 57928 },	-- Atonement Crypt Key
							groups = {
								i(177231, {	-- Crown of Honor (EC!)
									cost = 1000000,	-- 100g
									customCollect = "SL_COV_VEN",
								}),
								i(180780, {	-- Recipe: Red Noggin Candle (RECIPE!)
									cost = { { "c", 1820, 10 } },	-- 10x Infused Ruby
								}),
							},
						}),
					}),
					n(ZONE_DROPS, {
						i(172998),	-- Inquisitor Otilia's Sinstone
						i(172997),	-- Inquisitor Petre's Sinstone
						i(172996),	-- Inquisitor Sorin's Sinstone
						i(172999),	-- Inquisitor Traian's Sinstone
						i(173006),	-- High Inquisitor Dacian's Sinstone
						i(173000),	-- High Inquisitor Gabi's Sinstone
						i(173005),	-- High Inquisitor Magda's Sinstone
						i(173001),	-- High Inquisitor Radu's Sinstone
						i(173008),	-- Grand Inquisitor Aurica's Sinstone
						i(173007),	-- Grand Inquisitor Nicu's Sinstone
					}),
					-- there are 10 different broken bells, 5 sets of 2 with the same name. not sure what the difference is, as they are not tied to specific souls (i saw Khongordzolo with two different bells in a row)
					-- just putting this info here because it doesn't really belong in a specific header, it's just buffs you can get to boost your faction rep. will only show up in debug, but put tooltips on associated NPCs
					n(176006, {	-- Caretaker Pancha
						description = PANCHA_PERIODICALLY_BRINGS_OUT_A_SOUL_TO_HELP_DESCRIPTION,
					}),
					n(176043, {	-- Gahiji the Tomb Raider
						description = REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_DESCRIPTION,
					}),
					n(176051, {	-- Ick the Illiterate
						description = REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_D20F8_DESCRIPTION,
					}),
					n(176050, {	-- Khongordzolo the Manipulator
						description = REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_31496_DESCRIPTION,	-- TODO: can't figure out how the CoH rep works. not sure if it's only for the ~5 minutes the bell is resonating or if you're in the area of the bell, or both, or something totally different
					}),
					n(176049, {	-- Werimu the Traitor-King
						description = REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_DEF55_DESCRIPTION,	-- TODO: add reputation info
					}),
					n(176004, {	-- Yevkek the Slaver
						description = REPAIRING_THE_BROKEN_BELL_WHEN_THIS_SOUL_IS_3626D_DESCRIPTION,	-- TODO: add reputation info
					}),
				},
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(REVENDRETH, {
			header(HEADERS.Faction, FACTION_THE_AVOWED, {
				timeline = { ADDED_9_0_1 },
				groups = {
					q(63090),	-- looting weekly chest of Sinstone Fragments next to Archivist Fane
				},
			}),
		}),
	}),
}));
