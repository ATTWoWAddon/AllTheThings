---------------------------------------------------
--          Z O N E S       M O D U L E          --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_IS_ONLY_AVAILABLE_IN_THE_DARK_IRON_DESCRIPTION = createLocalizationString({
	readable = "This is only available in the Dark Iron Dwarf starter zone, NOT the instance. Use the M...",
	constant = "THIS_IS_ONLY_AVAILABLE_IN_THE_DARK_IRON_DESCRIPTION",
	export = true,
	text = {
		en = "This is only available in the Dark Iron Dwarf starter zone, NOT the instance.\nUse the Mole Machine on any Dark Iron Dwarf to purchase this.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此内容仅在黑铁矮人新手区域可用，而非地下城。\n使用任意黑铁矮人角色，施放“钻探机”前往新手区域购买。",
		-- TODO: tw = "",
	},
});

maproot(EASTERN_KINGDOMS, 1186, {	-- Blackrock Depths: Shadowforge City
	lore = "Known for their fiery tempers and fierce determination, Dark Iron dwarves have a turbulent history with the other clans. A failed coup in Ironforge ignited the War of the Three Hammers, and many of the Dark Iron once fought in the service of Ragnaros the Firelord. Though one faction of the dwarves is pledged to Queen-Regent Moira Thaurissan, others refuse to stand alongside their kin. The Alliance seeks a united Dark Iron clan to harness the power of azerite and aid their struggle against the Horde",
	icon = 1786406,
	timeline = { ADDED_8_0_1 },
	races = { DARKIRON },
	isRaid = true,
	groups = {
		n(VENDORS, {
			n(144129, {	-- Plugger Spazzring
				coord = { 49.9, 32.5, 1186 },
				groups = {
					i(245291, {	-- Replica Dark Iron Mole Machine (DECOR!)
						cost = 25000000,	-- 2500g
						description = THIS_IS_ONLY_AVAILABLE_IN_THE_DARK_IRON_DESCRIPTION,
						races = { DARKIRON },
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
	},
})
