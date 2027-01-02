---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CAN_BE_LOOTED_FROM_ENEMIES_NEAR_MAISARA_CAVERNS_DESCRIPTION = createLocalizationString({
	readable = "Can be looted from enemies near Maisara Caverns dungeon",
	constant = "CAN_BE_LOOTED_FROM_ENEMIES_NEAR_MAISARA_CAVERNS_DESCRIPTION",
	export = true,
	text = {
		en = "Can be looted from enemies near Maisara Caverns dungeon",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可从迈萨拉洞穴地下城附近的敌人身上拾取。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.ZULAMAN, {
	n(ZONE_DROPS, {
		i(259361,{	-- Vile Essence
			description = CAN_BE_LOOTED_FROM_ENEMIES_NEAR_MAISARA_CAVERNS_DESCRIPTION,
		}),
	}),
});
