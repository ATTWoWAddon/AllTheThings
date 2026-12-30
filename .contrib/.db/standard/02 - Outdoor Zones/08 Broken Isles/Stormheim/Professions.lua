---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_ON_SHIELDS_DESCRIPTION = createLocalizationString({
	readable = "This Fisherfriend NPC is located at: 90.6, 10.6 on Shield's Rest. The Fisherfriend NPCs...",
	constant = "THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_ON_SHIELDS_DESCRIPTION",
	export = true,
	text = {
		en = "This Fisherfriend NPC is located at: |cFFFFFFFF90.6, 10.6|r on Shield's Rest.\n\nThe Fisherfriend NPCs will not always be up and only one is up at any given time. You will have to either travel to the zone, ask a friend or check group finder to see if they are up.\n\nWhen fishing for the item for this particular fisherfriend make sure that you are close enough so that you receive the buff |cFFFFD700Something's Fishy|r, otherwise you won't be able to receive the turn-in items or the boss that is summoned.\n\nIt is recommended to be in a group in order to be able to reach Best Friend the quickest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这位渔夫之友非玩家角色位于：|cFFFFFFFF90.6, 10.6|r，在盾憩地。\n\n渔夫之友非玩家角色并非总会出现，且同一时间只会出现一位。你需要前往该区域、询问朋友或查看队伍查找器，确认他们是否已经出现。\n\n为这位特定的渔夫之友钓取物品时，请确保距离足够近，以便获得|cFFFFD700事有蹊跷|r增益效果，否则你将无法获得可上交的物品，也无法获得所召唤的首领。\n\n建议组队前往，以便尽快达到“挚友”关系。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, STORMHEIM, {
	n(PROFESSIONS, {
		prof(FISHING, {
			faction(FACTION_CORBYN, {	-- Corbyn
				creatureID = 120458,
				coord = { 90.6, 10.6, STORMHEIM },
				description = THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_ON_SHIELDS_DESCRIPTION,
				requireSkill = FISHING,
				groups = {
					i(146961, {		-- Shiny Bauble
						-- extra info for the item can go here
					}),
					i(147307, {	-- Crate of Bobbers: Carved Wooden Helm (TOY!)
						cost = { { "i", 146961, 100 } },	-- 100x Shiny Bauble
					}),
					i(152574, {	-- Corbyn's Beacon (TOY!)
						cost = { { "i", 146961, 50 } },	-- 50x Shiny Bauble
					}),
					i(133713, {	-- Moosehorn Hook
						cost = { { "i", 146961, 25 } },	-- 25x Shiny Bauble
						sym = {{"fill"}},
					}),
					i(133715, {	-- Ancient Vrykul Ring
						cost = { { "i", 146961, 25 } },	-- 25x Shiny Bauble
						sym = {{"fill"}},
					}),
					i(133716, {	-- Soggy Drakescale
						cost = { { "i", 146961, 25 } },	-- 25x Shiny Bauble
						sym = {{"fill"}},
					}),
					i(124110, {	-- Stormray
						cost = { { "i", 146961, 10 } },	-- 10x Shiny Bauble
					}),
				},
			}),
		}),
	}),
});
