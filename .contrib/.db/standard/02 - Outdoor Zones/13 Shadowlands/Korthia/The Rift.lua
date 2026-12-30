---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_DESCRIPTION = createLocalizationString({
	readable = "The things in this section are only accessible when you are in The Rift, a version of t...",
	constant = "THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_DESCRIPTION",
	export = true,
	text = {
		en = "The things in this section are only accessible when you are in The Rift, a version of the Maw populated by shades.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "本节内容只有在裂隙中才能访问；裂隙是噬渊的一个位面，那里栖息着许多幽魂。",
		-- TODO: tw = "",
	},
});
local IF_THIS_CACHE_SPAWNS_IN_ZELNITHOPS_CAVE_IT_DESCRIPTION = createLocalizationString({
	readable = "If this cache spawns in Zelnithop's cave, it is on the lowest level and the opposite si...",
	constant = "IF_THIS_CACHE_SPAWNS_IN_ZELNITHOPS_CAVE_IT_DESCRIPTION",
	export = true,
	text = {
		en = "If this cache spawns in Zelnithop's cave, it is on the lowest level and the opposite side from where the rare spawns.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果这个宝箱生成在泽尔尼索普的洞穴中，它位于最底层，且与稀有生成的位置相对的另一侧。",
		-- TODO: tw = "",
	},
});
local THIS_HAS_A_CHANCE_TO_DROP_FROM_CREATURES_DESCRIPTION = createLocalizationString({
	readable = "This has a chance to drop from creatures in The Rift, or from the specific Rares which...",
	constant = "THIS_HAS_A_CHANCE_TO_DROP_FROM_CREATURES_DESCRIPTION",
	export = true,
	text = {
		en = "This has a chance to drop from creatures in The Rift, or from the specific Rares which are pulled out of The Rift.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品有几率从裂隙中的生物身上掉落，或从被拉出裂隙的特定稀有怪物身上掉落。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, KORTHIA, {
	timeline = { ADDED_9_1_0 },
	groups = {
		header(HEADERS.Spell, 354778, {	-- The Rift
			description = THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_DESCRIPTION,
			cost = {
				{ "i", 186969, 1 },	-- Collapsing Riftstone
				{ "i", 186731, 1 },	-- Repaired Riftkey
			},
			groups = {
				n(QUESTS, {
					q(64522, {	-- Stolen Korthian Supplies
						qs = 187276,	-- Stolen Korthian Supplies (QS!)
						minReputation = { FACTION_THE_ARCHIVISTS_CODEX, 3 },	-- Tier 3
						isWeekly = true,
						groups = {
							i(187551),	-- Small Korthian Supply Chest
						},
					}),
				}),
				n(RARES, {
					n(179914, {	-- Observer Yorik
						questID = 64440,
						coord = { 50.2, 75.4, KORTHIA },
						isDaily = true,
						groups = {
							i(187405),	-- Choker of the Hidden Observer
							i(187420),	-- Maw-Ocular Viewfinder (TOY!)
							i(187365),	-- Rift Splitter
						},
					}),
				}),
				n(TREASURES, {	-- TODO: at least some of these appear to have multiple spawnpoints, which i am sure i have not captured all of myself
					o_repeated({	-- Riftbound Cache
						-- Contains
						-- Epics
						i(187251),	-- Shaded Skull Shoulderguards
						i(187243),	-- Shadehunter's Crescent
						-- Blues
						i(187421),	-- Ashen Liniment
						i(187276),	-- Stolen Korthian Supplies
						-- Greens
						i(185050),	-- Spider Soul
						-- Whites
						i(186994),	-- Design: Shaded Stone Statue (RECIPE!)
						-- Objects
						o(369437, {	-- Riftbound Cache
							coords = {
								{ 33.4, 39.3, KORTHIA },
								{ 37.9, 35.8, KORTHIA },
								{ 39.8, 42.9, KORTHIA },
								{ 36.0, 32.5, KORTHIA },
							},
							questID = 64456,
							isDaily = true,
						}),
						o(369438, {	-- Riftbound Cache
							description = IF_THIS_CACHE_SPAWNS_IN_ZELNITHOPS_CAVE_IT_DESCRIPTION,
							coords = {
								{ 24.8, 56.1, KORTHIA },
								{ 26.0, 55.7, KORTHIA },
								{ 29.7, 39.3, 2007 },	-- In the cave
								{ 43.5, 72.9, 2007 },	-- In the cave
							},
							questID = 64470,
							isDaily = true,
						}),
						o(369440, {	-- Riftbound Cache
							coords = {
								{ 46.1, 31.9, KORTHIA },
								{ 50.7, 33.0, KORTHIA },
								{ 56.3, 18.4, KORTHIA },
								{ 64.3, 30.3, KORTHIA },
							},
							questID = 64472,
							isDaily = true,
						}),
						o(369439, {	-- Riftbound Cache
							coords = {
								{ 54.2, 54.8, KORTHIA },
								{ 54.8, 42.3, KORTHIA },
								{ 55.5, 65.0, KORTHIA },
								{ 61.0, 35.4, KORTHIA },
								{ 61.8, 58.8, KORTHIA },
							},
							questID = 64471,
							isDaily = true,
						}),
					}),
				}),
				n(ZONE_DROPS, {
					i(187174, {	-- Shaded Judgment Stone (TOY!)
						description = THIS_HAS_A_CHANCE_TO_DROP_FROM_CREATURES_DESCRIPTION,
						crs = {
							-- Korthia Rares
							179913,	-- Deadsoul Hatcher
							179608,	-- Screaming Shade
							179911,	-- Silent Soulstalker
							-- The Maw Rares
							179853,	-- Blinding Shadow
							179851,	-- Guard Orguluus
							179735,	-- Torglluun
						},
					}),
					i(187006),	-- Recipe: Twilight Tea (RECIPE!)
				}),
			},
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(KORTHIA, {
			header(HEADERS.Spell, 354778, {	-- The Rift
				timeline = { ADDED_9_1_0 },
				groups = {
					q(64704),	-- triggered when looting 48-research item Half-Completed Runeforge Pattern from Observer Yorik
				},
			}),
		}),
	}),
}));
