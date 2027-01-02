---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOU_NEED_TO_COLLECT_THREE_BONES_FROM_VARIOUS_DESCRIPTION = createLocalizationString({
	readable = "You need to collect three bones from various locations around the zone. After you have...",
	constant = "YOU_NEED_TO_COLLECT_THREE_BONES_FROM_VARIOUS_DESCRIPTION",
	export = true,
	text = {
		en = "You need to collect three bones from various locations around the zone. After you have done the initial collection and summoning process, you can always summon the rare.\n\nYou must have |cFFFFFFFFCall of the Devourer|r in your inventory to be able to see the bones.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要在该区域各处收集三块骨头。完成最初的收集和召唤流程后，你随时都可以再次召唤该稀有精英。\n\n你的背包里必须持有|cFFFFFFFF吞噬者的召唤|r，才能看到这些骨头。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, ARGUS, ANTORAN_WASTES, {
	n(QUESTS, {
		q(49007, {	-- Commander on Deck!
			description = [[~L.COLLECT_SMASHED_PORTAL_GENERATOR_CONDUCTIVE_SHEATH_ARC_CIRCUIT_DESCRIPTION]],
			qs = 152965,	-- Vishax's Portal Generator (QS!)
			groups = {
				objective(1, {	-- 0/1 Use Vishax's Portal
					provider = { "n", 127943 },	-- Vishax's Portal
				}),
			},
		}),
		q(48605, {	-- Commander's Downfall
			sourceQuests = { 48513 },	-- Invasion Point Offensive
			qgs = {
				120978,	-- Illidan Stormrage
				126408,	-- Illidan Stormrage
				127051,	-- Illidan Stormrage
				127057,	-- Illidan Stormrage
			},
			coords = {
				{ 31.4, 60.0, THE_VINDICAAR_ANTORAN_WASTES_UPPER },
				{ 39.1, 19.8, THE_VINDICAAR_KROKUUN_UPPER },
				{ 47.4, 19.7, THE_VINDICAAR_EREDATH_UPPER },
				{ 68.8, 25.9, ANTORAN_WASTES },
			},
		}),
		q(48448, {	-- Hindering the Legion War Machine
			sourceQuests = {
				48446,	-- Relics of the Ancient Eredar
				48654,	-- Beneath Oronaar
			},
			provider = { "n", 124312 },	-- High Exarch Turalyon
			coords = {
				{ 39.7, 26.3, THE_VINDICAAR_KROKUUN_UPPER },
				{ 45.8, 24.9, THE_VINDICAAR_EREDATH_UPPER },
			},
		}),
		q(47473, {	-- Sizing Up The Opposition (Light's Purchase)
			sourceQuests = { 48201 },	-- Reinforce Light's Purchase
			provider = { "n", 127033 },	-- Alleria Windrunner
			coord = { 72.4, 74.8, ANTORAN_WASTES },
		}),
		q(48929, {	-- Sizing Up The Opposition (The Veiled Den)
			sourceQuests = { 48202 },	-- Reinforce the Veiled Den
			provider = { "n", 127051 },	-- Illidan Stormrage
			coord = { 68.8, 25.9, ANTORAN_WASTES },
		}),
		q(48600, {	-- Take the Edge Off
			sourceQuests = { 48448 },	-- Hindering the Legion War Machine
			provider = { "n", 124312 },	-- High Exarch Turalyon
			coord = {
				{ 39.7, 26.3, THE_VINDICAAR_KROKUUN_UPPER },
				{ 45.8, 24.9, THE_VINDICAAR_EREDATH_UPPER },
			},
		}),
		q(48870, {	-- The Many-Faced Devourer
			description = YOU_NEED_TO_COLLECT_THREE_BONES_FROM_VARIOUS_DESCRIPTION,
			cost = {
				{ "i", 152993, 1 },	-- Ur'zul Bone
				{ "i", 152992, 1 },	-- Imp Bone
				{ "i", 152991, 1 },	-- Fiend Bone
			},
			groups = {
				objective(1, {	-- 0/1 Call of the Devourer
					provider = { "i", 152786 },	-- Call of the Devourer
					crs = {
						126171,	-- Tormented Ritualist
						126193,	-- Antoran Defender
					},
				}),
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(ARGUS, {
			timeline = { ADDED_7_3_0 },
			groups = {
				m(ANTORAN_WASTES, {
					n(QUESTS, {
						q(48984, {	-- Triggers when combining the Smashed Portal Generator and other parts to make Vishax's Portal Generator
							name = "Vishax's Portal Generator repaired",
						}),
						q(49162),	-- Triggers when completing 'Sizing Up The Opposition' (questID 48929) (spellID 254549)
					}),
					n(TREASURES, {
						q(49023),	-- Triggers when looting Ancient Legion War Cache. Probably achievement criteria as chests have their own questIDs
						q(49024),	-- Triggers when looting Fel-Bound Chest. Probably achievement criteria as chests have their own questIDs
					}),
				}),
			},
		}),
	}),
}));
