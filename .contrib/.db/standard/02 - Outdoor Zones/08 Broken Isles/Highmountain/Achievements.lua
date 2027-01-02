---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_ACHIEVEMENT_CAN_BE_SOLOED_SINCE_AFTER_BATTLE_DESCRIPTION = createLocalizationString({
	readable = "This achievement can be soloed since after 'Battle for Azeroth'. Repeatedly jump for 1-...",
	constant = "THIS_ACHIEVEMENT_CAN_BE_SOLOED_SINCE_AFTER_BATTLE_DESCRIPTION",
	export = true,
	text = {
		en = "This achievement can be soloed since after 'Battle for Azeroth'. Repeatedly jump for 1-3 minutes in the middle ring on the lower floor of Thunder Totem. It CANNOT be completed while you are on 'Assault on Thunder Totem' and you must be able to hear the drum beats to know the achievement is working.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "自“争霸艾泽拉斯”版本起，该成就可以单刷。在雷霆图腾下层中间的圆环区域连续跳跃1-3分钟。进行“突袭雷霆图腾”期间无法完成该成就，而且你必须能听到鼓声，才能确认成就正在正常计数。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, HIGHMOUNTAIN, {
	n(ACHIEVEMENTS, {
		ach(11264),	-- Adventurer of Highmountain (automated)
		ach(10059),	-- Ain't No Mountain High Enough (automated)
		ach(10398, {	-- Drum Circle
			description = THIS_ACHIEVEMENT_CAN_BE_SOLOED_SINCE_AFTER_BATTLE_DESCRIPTION,
			groups = {
				i(257721, {	-- Skyhorn Arrow Kite (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		ach(10667),	-- Explore Highmountain
		ach(10626, {	-- Zoom!
			i(137298),	-- Zoom (PET!)
		}),
		ach(10774, {	-- Hatchling of the Talon
			sourceQuests = { 41094 },	-- Hatchlings of the Talon
			groups = {
				i(139773),	-- Emerald Winds (TOY!)
			},
		}),
		ach(12292),	-- Highmountain Tribe
		ach(11257, {	-- Treasures of Highmountain (mostly-automated)
			crit(33537, {	-- 40 Treasures
				-- _quests = {  },	-- 40 Treasures (apparently this triggers inconsistently, questID 40610)
			}),
			i(245460, {	-- Skyhorn Storage Chest (DECOR!)
				timeline = { ADDED_11_2_7 },
			}),
		}),
	}),
});
