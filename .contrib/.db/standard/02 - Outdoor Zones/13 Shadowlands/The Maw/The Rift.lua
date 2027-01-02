---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_5FCE2_DESCRIPTION = createLocalizationString({
	readable = "The things in this section are only accessible when you are in The Rift, a version of t...",
	constant = "THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_5FCE2_DESCRIPTION",
	export = true,
	text = {
		en = "The things in this section are only accessible when you are in The Rift, a version of the Maw populated by shades.\n\nThis phase can be accessed by using a |cFF1eff00Repaired Riftkey|r on a |cFFFFFFFFMaw Rift|r in Korthia or by using a |cFF0070ddCollapsing Riftstone|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "本节中的内容只有在裂隙中才能获取；裂隙是噬渊的一个位面，其中遍布幽影。\n\n在刻希亚，你可以使用|cFF1eff00已修复的裂隙钥匙|r开启|cFFFFFFFF噬渊裂隙|r，或使用|cFF0070dd崩塌的裂隙石|r，来进入该位面。",
		-- TODO: tw = "",
	},
});
local PATROLS_IN_A_CIRCLE_AROUND_A_LARGE_ROCK_DESCRIPTION = createLocalizationString({
	readable = "Patrols in a circle around a large rock formation in the Beastwarrens.",
	constant = "PATROLS_IN_A_CIRCLE_AROUND_A_LARGE_ROCK_DESCRIPTION",
	export = true,
	text = {
		en = "Patrols in a circle around a large rock formation in the Beastwarrens.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在野兽密径的一块大型岩石构造周围绕圈巡逻。",
		-- TODO: tw = "",
	},
});
local AT_THE_BACK_OF_THE_CAVE_COLLECT_RINGS_DESCRIPTION = createLocalizationString({
	readable = "At the back of the cave. Collect 5 rings from throughout the Maw and place them on the...",
	constant = "AT_THE_BACK_OF_THE_CAVE_COLLECT_RINGS_DESCRIPTION",
	export = true,
	text = {
		en = "At the back of the cave. Collect 5 rings from throughout the Maw and place them on the Hand to receive the mount.\n\nThe 4 pieces that make up the Stone Ring require the Necrolord Assault; 2 pieces additionally require the quest |cFF349cffPutting a Plan Together|r. The Hand of Nilganihmaht and the Runed Band are both in the Rift, which requires either the Night Fae Covenant Assault quest |cFF349cffA Shady Place|r or the use of a |cFF1eff00Repaired Riftkey|r in Korthia.\n\nThe other 3 rings can be collected at any time in the normal phase of the Maw.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在洞穴深处。从噬渊各处收集5枚指环，并将它们放到手上，即可获得坐骑。\n\n组成石环的4个部件需要通灵领主突袭；其中2个部件还需要任务|cFF349cff《携手制定计划》|r。尼尔加尼玛特之手和符文指环都在裂隙中，这需要法夜盟约突袭任务|cFF349cff《幽暗之地》|r，或在刻希亚使用|cFF1eff00已修复的裂隙钥匙|r。\n\n其余3枚指环可以在噬渊正常位面的任何时候收集。",
		-- TODO: tw = "",
	},
});
local PART_OF_THE_VENARI_DAILY_QUEST_FULL_OF_DESCRIPTION = createLocalizationString({
	readable = "Part of the Ve'nari daily quest Full of Surprises. The chest shows up on the main map a...",
	constant = "PART_OF_THE_VENARI_DAILY_QUEST_FULL_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Part of the Ve'nari daily quest |cFF349cffFull of Surprises|r. The chest shows up on the main map and minimap when you are close to it. Turn it in to Ve'nari at |cFFFFFFFF44.7, 51.4.|r\n\nIf you return the chest to Ve'nari before picking up the daily quest, you cannot turn the quest in.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "威·娜莉的日常任务|cFF349cff《惊喜连连》|r的一部分。当你靠近时，宝箱会显示在主地图和小地图上。将宝箱交给位于|cFFFFFFFF44.7, 51.4.|r的威·娜莉。\n\n如果你在接取该日常任务之前就把宝箱还给了威·娜莉，你将无法交付该任务。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, THE_MAW, {
	header(HEADERS.Spell, 354778, {	-- The Rift
		description = THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_5FCE2_DESCRIPTION,
		timeline = { ADDED_9_1_0 },
		cost = {
			{ "i", 186969, 1 },	-- Collapsing Riftstone
			{ "i", 186731, 1 },	-- Repaired Riftkey
		},
		groups = {
			n(QUESTS, {
				q(64282, {	-- Full of Surprises
					provider = { "n", 179904 },	-- Ve'nari
					coord = { 44.7, 51.4, THE_MAW },
					isDaily = true,
				}),
			}),
			n(RARES, sharedData({ isDaily = true }, {
				n(179853, {	-- Blinding Shadow
					coord = { 34.7, 41.9, THE_MAW },
					questID = 64276,
					groups = {
						i(187406),	-- Band of Blinding Shadows
						i(187361),	-- Rift-Bound Shadow Piercer
					},
				}),
				n(179851, {	-- Guard Orguluus
					description = PATROLS_IN_A_CIRCLE_AROUND_A_LARGE_ROCK_DESCRIPTION,
					coord = { 51.1, 71.1, THE_MAW },
					questID = 64272,
					groups = {
						i(187398),	-- Chestguard of the Shadeguard
						i(187363),	-- Orguluus' Spear
					},
				}),
				n(179735, {	-- Torglluun
					coord = { 28.5, 24.9, THE_MAW },
					questID = 64232,
					groups = {
						i(187139),	-- Bottled Shade Heart (TOY!)
						i(187389),	-- Lord of Shade's Binders
						i(187360),	-- Orb of Enveloping Rifts
						i(186605),	-- Nilganihmaht's Runed Band
					},
				}),
			})),
			n(SPECIAL, {
				n(179572, {	-- Hand of Nilganihmaht
					description = AT_THE_BACK_OF_THE_CAVE_COLLECT_RINGS_DESCRIPTION,
					coord = { 25.6, 32.0, THE_MAW },
					groups = {
						q(64197, {	-- Placing Stone Ring
							name = "Placing Stone Ring",
							cost = { { "i", 186603, 1 } },	-- Nilganihmaht's Stone Ring (combine 4 green Quartered Rings)
							lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
						}),
						q(64198, {	-- Placing Runed Band
							name = "Placing Runed Band",
							cost = { { "i", 186605, 1 } },	-- Nilganihmaht's Runed Band
							lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
						}),
						q(64199, {	-- Placing Gold Band
							name = "Placing Gold Band",
							cost = { { "i", 186608, 1 } },	-- Nilganihmaht's Gold Band
							-- no lock criteria, it's apparently able to be done again after learning the mount (@Rustedchurl 2022-04-24)
						}),
						q(64200, {	-- Placing Silver Ring
							name = "Placing Silver Ring",
							cost = { { "i", 186607, 1 } },	-- Nilganihmaht's Silver Ring
							lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
						}),
						q(64201, {	-- Placing Signet Ring
							name = "Placing Signet Ring",
							cost = { { "i", 186606, 1 } },	-- Nilganihmaht's Signet Ring
							lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
						}),
						q(64202, {	-- Gotta Hand It To Ya
							sourceQuests = {
								64197,	-- Placing Stone Ring
								64198,	-- Placing Runed Band
								64199,	-- Placing Gold Band
								64200,	-- Placing Silver Ring
								64201,	-- Placing Signet Ring
							},
							groups = {
								objective(1, {	-- 0/1 Containment Orb
									provider = { "i", 184513 },	-- Containment Orb
								}),
								i(186713),	-- Hand of Nilganihmaht (MOUNT!)
							},
						}),
					},
				}),
				n(179883, {	-- Zovaal's Vault
					description = PART_OF_THE_VENARI_DAILY_QUEST_FULL_OF_DESCRIPTION,
					coords = {
						{ 33.0, 66.3, THE_MAW },
						{ 47.2, 79.6, THE_MAW },
						{ 66.4, 58.2, THE_MAW },
						{ 62.2, 64.2, THE_MAW },
					},
					groups = {
						o(369262, {	-- Zovaal's Vault
							coord = { 44.6, 51.5, THE_MAW },
							questID = 64283,
							isDaily = true,
							groups = {
								i(187416),	-- Jailer's Cage (TOY!)
								i(187113),	-- Personal Ball and Chain (TOY!)
								i(187251),	-- Shaded Skull Shoulderguards
								i(186969),	-- Collapsing Riftstone
							},
						}),
					},
				}),
			}),
			n(TREASURES, {
				-- TODO: Stolen Anima Vessels are tied to their Covenant it seems?, move them to respective Covenants as checked
				o(369235, {	-- Stolen Anima Vessel
					-- Both Night Fae / Kyrian Assaults? Any?
					questID = 64269,
					isWeekly = true,
					coords = {
						{ 32.4, 43.1, THE_MAW },
						{ 35.7, 46.4, THE_MAW },
					},
				}),
			}),
			n(ZONE_DROPS, {
				i(187174),	-- Shaded Judgment Stone (TOY!)
			}),
		},
	}),
});
