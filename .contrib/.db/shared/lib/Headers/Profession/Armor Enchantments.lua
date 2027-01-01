ARMOR_ENCHANTMENTS = createHeader({
	readable = "Armor Enchantments",
	icon =
		-- #if CLASSIC_ANNIVERSARY
		136031,	-- Spell_Nature_EnchantArmor
		-- #else
		237019,
		-- #endif
	text = {
		en = "Armor Enchantments",	-- select(1,C_TradeSkillUI.GetCategoryInfo(657))
		-- TODO: de = "",
		es = "Encantamientos de armadura",
		mx = "Encantamientos de armadura",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Наложение чар на броню",
		cn = "护甲附魔",
		tw = "護甲附魔",
	},
});
