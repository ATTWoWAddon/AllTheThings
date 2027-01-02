---------------------------------------------------
--     P R O M O T I O N S   M O D U L E     --
---------------------------------------------------

-- Descriptions used by this file.
local THESE_REWARDS_ARE_AVAILABLE_TO_ANYONE_WHO_PURCHASED_DESCRIPTION = createLocalizationString({
	readable = "These rewards are available to anyone who purchased a World of Warcraft: Forever Skybor...",
	constant = "THESE_REWARDS_ARE_AVAILABLE_TO_ANYONE_WHO_PURCHASED_DESCRIPTION",
	export = true,
	text = {
		en = "These rewards are available to anyone who purchased a World of Warcraft: Forever Skyborne Heroic Pack, Skyborne Epic Pack or Warcraft Forever Collection.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些奖励面向所有购买了《魔兽世界：无限》苍穹英雄礼包、苍穹史诗礼包或《魔兽永恒》典藏合集的玩家。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Promotions, n(COLLECTORS_EDITION, bubbleDownSelf({ u = REAL_MONEY }, {
	n(WORLD_OF_WARCRAFT_FOREVER_COLLECTORS, {
		description = THESE_REWARDS_ARE_AVAILABLE_TO_ANYONE_WHO_PURCHASED_DESCRIPTION,
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			n(HEROIC_EDITION, {	-- Skyborne Heroic Pack
				i(280544),	-- Cerulean Prideclaw (MOUNT!)
				iensemble(271755),	-- Ensemble: Shen'dorei Skyseer's Garb (COSMETIC!)
				i(280740),	-- Shen'dorei Windwell (TOY!)
				i(280623),	-- Veteran Adventurer's Rucksack (COSMETIC!)
			}),
			n(EPIC_EDITION, {	-- Skyborne Epic Pack
				i(281168),	-- Diablo Stone (PET!)
				iensemble(279182),	-- Ensemble: Veteran Adventurer's Outdoor Wear (COSMETIC!)
				i(280404),	-- Lordaeron Forever Tabard (COSMETIC!)
				i(280614),	-- Pachimari (PET!)
				i(281166),	-- Panda Collar (PET!)
				i(280729),	-- Shen'dorei Tabard (COSMETIC!)
				i(280611),	-- Veteran Adventurer's Loyal Companion (MOUNT!)
				i(281167),	-- Zergling Leash (PET!)
			}),
		},
	}),
	expansion(EXPANSION.CLASSIC, {
		n(REWARDS, {
			timeline = { TIMELINE.REMOVED_1_60_1 },
			description = [[~L.THESE_REWARDS_WERE_MADE_AVAILABLE_TO_ANYONE_WHO_DESCRIPTION]],
			groups = {
				i(13584),	-- Mini Diablo (PET!)
				i(13583),	-- Panda Cub (PET!)
				i(13582),	-- Zergling (PET!)
			},
		}),
	}),
})));
