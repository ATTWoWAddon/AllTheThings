-- Shared between the Standard and Forever Promotions modules.
COLLECTORS_EDITION = createHeader({
	readable = "Collector's Edition",
	icon = [[~_.asset("Promotion_Collector")]],
	text = {
		en = "Collector's Edition",
		-- TODO: de = "",
		es = "Edición de coleccionista",
		mx = "Edición de coleccionista",
		fr = "Edition Collector",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Коллекционное издание",
		cn = "典藏版",
		tw = "典藏版",
	},
});
HEROIC_EDITION = createHeader({
	readable = "Heroic Edition",
	icon = [[~_.asset("Weapon_Type_Heirloom")]],
	text = {
		en = "Heroic Edition",
		-- TODO: de = "",
		es = "Edición Heroica",
		mx = "Edición Heroica",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "英雄礼包",
		tw = "英雄版",
	},
});
EPIC_EDITION = createHeader({
	readable = "Epic Edition",
	icon = [[~_.asset("Weapon_Type_Legendary")]],
	text = {
		en = "Epic Edition",
		-- TODO: de = "",
		es = "Edición Épica",
		mx = "Edición Épica",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "史诗礼包",
		tw = "史詩版",
	},
});
-- NOTE: Released on September 12, 2026. (BlizzCon 2026)
-- NOTE: No longer available on the store since ???.
WORLD_OF_WARCRAFT_FOREVER_COLLECTORS = createHeader({
	readable = "World of Warcraft: Forever",
	icon = 1120721,
	text = {
		en = "World of Warcraft: Forever",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "魔兽世界：无限",
		tw = "魔獸世界：永恆",
	},
	description = {
		en = "These rewards are available to anyone who purchased a World of Warcraft: Forever upgrade.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些奖励是提供给购买了魔兽世界：无限升级包的玩家的。",
		tw = "購買《魔獸世界：永恆》升級包的玩家皆可獲得這些獎勵。",	-- TODO: verify it.
	},
});
