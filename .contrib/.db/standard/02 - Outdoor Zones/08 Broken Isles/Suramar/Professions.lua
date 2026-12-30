---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_IN_THE_DESCRIPTION = createLocalizationString({
	readable = "This Fisherfriend NPC is located at: 50.6, 49.3 in The Grand Promenade near the edge of...",
	constant = "THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_IN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "This Fisherfriend NPC is located at: |cFFFFFFFF50.6, 49.3|r in The Grand Promenade near the edge of Suramar City.\n\nThe Fisherfriend NPCs will not always be up and only one is up at any given time. You will have to either travel to the zone, ask a friend or check group finder to see if they are up.\n\nWhen fishing for the item for this particular fisherfriend make sure that you are close enough so that you receive the buff |cFFFFD700Something's Fishy|r, otherwise you won't be able to receive the turn-in items or the boss that is summoned.\n\nIt is recommended to be in a group in order to be able to reach Best Friend the quickest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这位渔夫之友非玩家角色位于：|cFFFFFFFF50.6, 49.3|r，在苏拉玛城边缘附近的大长廊。\n\n渔夫之友非玩家角色并非总会出现，且同一时间只会出现一位。你需要前往该区域、询问朋友或查看队伍查找器，确认他们是否已经出现。\n\n为这位特定的渔夫之友钓取物品时，请确保距离足够近，以便获得|cFFFFD700事有蹊跷|r增益效果，否则你将无法获得可上交的物品，也无法获得所召唤的首领。\n\n建议组队前往，以便尽快达到“挚友”关系。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, SURAMAR, {
	n(PROFESSIONS, {
		prof(FISHING, {
			faction(FACTION_SHALETH, {	-- Sha'leth
				creatureID = 120459,
				coord = { 50.6, 49.3, SURAMAR },
				description = THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_IN_THE_DESCRIPTION,
				requireSkill = FISHING,
				groups = {
					i(146962, {		-- Golden Minnow
						-- extra info for the item can go here
					}),
					i(147311, {	-- Crate of Bobbers: Replica Gondola (TOY!)
						cost = { { "i", 146962, 100 } },	-- 100x Golden Minnow
					}),
					i(133717, {	-- Enchanted Lure
						cost = { { "i", 146962, 25 } },	-- 25x Golden Minnow
						sym = {{"fill"}},
					}),
					i(133719, {	-- Sleeping Murloc
						cost = { { "i", 146962, 25 } },	-- 25x Golden Minnow
						sym = {{"fill"}},
					}),
					i(133720, {	-- Demonic Detritus
						cost = { { "i", 146962, 25 } },	-- 25x Golden Minnow
						sym = {{"fill"}},
					}),
					i(124111, {	-- Runescale Koi
						cost = { { "i", 146962, 10 } },	-- 10x Golden Minnow
					}),
					i(143748, {	-- Leyscale Koi
						cost = { { "i", 146962, 5 } },	-- 5x Golden Minnow
					}),
				},
			}),
			i(137845),	-- Design: Maelstrom Band [Rank 3] (RECIPE!)
		}),
	}),
});
