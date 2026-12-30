-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_AWAKENED_DRAGONFLIGHT_RAID_BOSSES_DESCRIPTION = createLocalizationString({
	readable = "Drops from Awakened Dragonflight Raid bosses.",
	constant = "DROPS_FROM_AWAKENED_DRAGONFLIGHT_RAID_BOSSES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Awakened Dragonflight Raid bosses.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由巨龙时代觉醒团本首领掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_DRAGONFLIGHT_DUNGEON_RAID_CERTAIN_OUTDOOR_CONTENT_DESCRIPTION = createLocalizationString({
	readable = "Drops from Dragonflight Dungeon/Raid & certain Outdoor content. Enable 'Debug Mode' to...",
	constant = "DROPS_FROM_DRAGONFLIGHT_DUNGEON_RAID_CERTAIN_OUTDOOR_CONTENT_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Dragonflight Dungeon/Raid & certain Outdoor content.\n\nEnable 'Debug Mode' to see the drop limitations for this Item for your character.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由巨龙时代地下城/团队副本及某些户外内容掉落。\n\n启用“调试模式”可查看此物品对你角色的掉落限制。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.DF, {
	n(COMMON_BOSS_DROPS, {
		d(DIFFICULTY.RAID.MULTI.ALL, {
			i(213089, {	-- Antique Bronze Bullion
				description = DROPS_FROM_AWAKENED_DRAGONFLIGHT_RAID_BOSSES_DESCRIPTION,
				timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_TWW_LAUNCH },
			}),
			i(211515, {	-- Splintered Spark of Awakening
				description = DROPS_FROM_DRAGONFLIGHT_DUNGEON_RAID_CERTAIN_OUTDOOR_CONTENT_DESCRIPTION,
				timeline = { ADDED_10_2_6_SEASON_FOUR },
				groups = {
					-- TODO: maybe a more interesting way to link 'drop amounts' via currency/HQT into Items in the future
					currency(2800),	-- 10.2.6 Professions - Personal Tracker - S4 Spark Drops (Hidden)
				},
			}),
		}),
	}),
}));
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	q(80540, {
		name = "Bullion Capped",	-- Triggered when Bullion Cap is met for the week
		timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_TWW_LAUNCH }
	}),
}));
