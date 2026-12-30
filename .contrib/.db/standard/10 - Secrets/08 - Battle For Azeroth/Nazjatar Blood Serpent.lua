-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local THESE_ARE_A_WORLD_DROP_IN_ANY_ZONE_DESCRIPTION = createLocalizationString({
	readable = "These are a World Drop in any zone and can be bought from the Auction House. Once you c...",
	constant = "THESE_ARE_A_WORLD_DROP_IN_ANY_ZONE_DESCRIPTION",
	export = true,
	text = {
		en = "These are a World Drop in any zone and can be bought from the Auction House. Once you collect 20, combine them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些是世界掉落物，可在任意区域获得，也可以从拍卖行购买。收集 20 个后将它们合并。",
		-- TODO: tw = "",
	},
});
local USE_THIS_ON_THE_ABYSSAL_ICON_LOCATED_AT_DESCRIPTION = createLocalizationString({
	readable = "Use this on the \"Abyssal Icon\" located at 73.5, 23.6 in Stormsong Valley. The cave entr...",
	constant = "USE_THIS_ON_THE_ABYSSAL_ICON_LOCATED_AT_DESCRIPTION",
	export = true,
	text = {
		en = "Use this on the \"Abyssal Icon\" located at 73.5, 23.6 in Stormsong Valley. The cave entrance is behind a waterfall.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在斯托颂谷地坐标 73.5, 23.6 处的“深渊神像”上使用此物品。洞穴入口位于瀑布后面。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, expansion(EXPANSION.BFA, {
	header(HEADERS.Item, 161479, {	-- Nazjatar Blood Serpent (MOUNT!)
		timeline = { ADDED_8_0_1_LAUNCH },
		groups = {
			i(161344, {	-- Abyssal Fragment
				description = THESE_ARE_A_WORLD_DROP_IN_ANY_ZONE_DESCRIPTION,
				maps = {
					VOLDUN,
					NAZMIR,
					ZULDAZAR,
					DRUSTVAR,
					TIRAGARDE_SOUND,
					STORMSONG_VALLEY,
				},
			}),
			i(161345, {	-- Abhorrent Essence of the Abyss
				description = USE_THIS_ON_THE_ABYSSAL_ICON_LOCATED_AT_DESCRIPTION,
				cost = {{"i",161344,20}},	-- Abyssal Fragment
				coord = { 73.5, 23.6, STORMSONG_VALLEY },
			}),
			n(140474, {	-- Adherent of the Abyss
				cost = {{"i",161345,1}},	-- Abhorrent Essence of the Abyss
				coord = { 73.5, 23.6, STORMSONG_VALLEY },
				groups = {
					i(161479),	-- Nazjatar Blood Serpent (MOUNT!)
					i(163929),	-- Aether of the Abyss
				},
			}),
		},
	}),
}))
