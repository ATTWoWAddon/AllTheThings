---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_AT_THE_DESCRIPTION = createLocalizationString({
	readable = "This Fisherfriend NPC is located at: 32.4, 40.9 at the bottom of Thunder Totem in the b...",
	constant = "THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_AT_THE_DESCRIPTION",
	export = true,
	text = {
		en = "This Fisherfriend NPC is located at: |cFFFFFFFF32.4, 40.9|r at the bottom of Thunder Totem in the boat on the water.\n\nThe Fisherfriend NPCs will not always be up and only one is up at any given time. You will have to either travel to the zone, ask a friend or check group finder to see if they are up.\n\nWhen fishing for the item for this particular fisherfriend make sure that you are close enough so that you receive the buff |cFFFFD700Something's Fishy|r, otherwise you won't be able to receive the turn-in items or the boss that is summoned.\n\nIt is recommended to be in a group in order to be able to reach Best Friend the quickest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该渔友非玩家角色位于：|cFFFFFFFF32.4, 40.9|r，在雷霆图腾底部水面上的小船里。\n\n渔友非玩家角色不会始终出现，任意时间只会刷新其中一位。你需要亲自前往该区域、询问朋友，或查看队伍查找器来确认他们是否出现。\n\n当为这位特定的渔友钓鱼获取物品时，请确保你离得足够近，以便获得|cFFFFD700垂钓之乐|r增益效果，否则你将无法获得可上交的物品，也无法召唤首领。\n\n建议组队进行，以便尽快达到“挚友”等级。",
		-- TODO: tw = "",
	},
});
local CAN_DROP_FROM_ANY_FELTOTEM_DESCRIPTION = createLocalizationString({
	readable = "Can drop from any Feltotem.",
	constant = "CAN_DROP_FROM_ANY_FELTOTEM_DESCRIPTION",
	export = true,
	text = {
		en = "Can drop from any Feltotem.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可从任意邪能图腾成员身上掉落。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, HIGHMOUNTAIN, {
	n(PROFESSIONS, {
		prof(FISHING, {
			faction(FACTION_AKULE_RIVERHORN, {	-- Akule Riverhorn
				description = THIS_FISHERFRIEND_NPC_IS_LOCATED_AT_AT_THE_DESCRIPTION,
				requireSkill = FISHING,
				creatureID = 120457,
				coord = { 32.4, 40.9, 750 },	-- Highmountain (Thunder Totem)
				groups = {
					i(146960, {		-- Ancient Totem Fragment
						-- extra info for the item can go here
					}),
					i(147310, {	-- Crate of Bobbers: Floating Totem (TOY!)
						cost = { { "i", 146960, 100 } },	-- 100x Ancient Totem Fragment
					}),
					i(152556, {	-- Trawler Totem (TOY!)
						cost = { { "i", 146960, 50 } },	-- 50x Ancient Totem Fragment
					}),
					i(133709, {	-- Funky Sea Snail
						cost = { { "i", 146960, 25 } },	-- 25x Ancient Totem Fragment
						sym = {{"fill"}},
					}),
					i(133711, {	-- Swollen Murloc Egg
						cost = { { "i", 146960, 25 } },	-- 25x Ancient Totem Fragment
						sym = {{"fill"}},
					}),
					i(133712, {	-- Frost Worm
						cost = { { "i", 146960, 25 } },	-- 25x Ancient Totem Fragment
						sym = {{"fill"}},
					}),
					i(124109, {	-- Highmountain Salmon
						cost = { { "i", 146960, 10 } },	-- 10x Ancient Totem Fragment
					}),
				},
			}),
		}),
		prof(TAILORING, {
			i(137681, {	-- Pattern: Bloodtotem Saddle Blanket
				description = CAN_DROP_FROM_ANY_FELTOTEM_DESCRIPTION,
			}),
		}),
	}),
});
