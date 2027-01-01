WEAPON_ENCHANTMENTS = createHeader({
	readable = "Weapon Enchantments",
	icon =
		-- #if CLASSIC_ANNIVERSARY
		135792,	-- Spell_Fire_EnchantWeapon
		-- #else
		237018,
		-- #endif
	text = {
		en = "Weapon Enchantments",	-- ~select(1,C_TradeSkillUI.GetCategoryInfo(658)),
		-- TODO: de = "",
		es = "Encantamientos de armas",
		mx = "Encantamientos de armas",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Наложение чар на оружие",
		cn = "武器附魔",
		tw = "武器附魔",
	},
});
