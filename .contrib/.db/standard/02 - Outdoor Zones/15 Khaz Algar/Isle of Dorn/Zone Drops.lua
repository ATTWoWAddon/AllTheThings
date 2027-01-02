---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local SHARDS_CAN_DROP_FROM_ANY_MOB_BUT_RARE_DESCRIPTION = createLocalizationString({
	readable = "Shards can drop from any mob, but rare mobs have an increased chance. Best Route is kil...",
	constant = "SHARDS_CAN_DROP_FROM_ANY_MOB_BUT_RARE_DESCRIPTION",
	export = true,
	text = {
		en = "Shards can drop from any mob, but rare mobs have an increased chance.\n\nBest Route is killing the following rare mobs:\nBloodmaw\nEmperor Pitfang\nRustul Titancap\nSandres\nSpringbubble\nWarphorn\n\nShards continue to drop even when you already killed the rare for the day.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "碎片可以从任何敌人身上掉落，但稀有敌人掉落的几率更高。\n\n最佳路线是击杀以下稀有敌人：\n血口\n坑牙皇帝\n拉斯图尔·巨菌盖\n桑德雷斯\n泉泡\n曲角\n\n即使你当天已经击杀过该稀有敌人，碎片仍会继续掉落。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, ISLE_OF_DORN, {
	n(ZONE_DROPS, {
		i(224025, {	-- Crackling Shard
			description = SHARDS_CAN_DROP_FROM_ANY_MOB_BUT_RARE_DESCRIPTION,
			groups = {
				i(224026, {	-- Storm Vessel (CI!)
					cost = { { "i", 224025, 10 } },	-- 10x Crackling Shard
				}),
			},
		}),
		i(222906, {	-- Plump Snapcrab
			crs = { 223159 },	-- Plump Snapcrab
			coord = { 40.6, 59.9, ISLE_OF_DORN },
		}),
		i(225557),	-- Sizzling Cinderpollen
	}),
});
