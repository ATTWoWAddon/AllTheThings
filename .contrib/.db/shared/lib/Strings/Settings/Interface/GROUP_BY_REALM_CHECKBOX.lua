-- #if FOREVER
createLocalizationString({
	readable = "Group Characters by Ruleset",
	constant = "GROUP_BY_REALM_CHECKBOX",
	export = true,
	text = {
		en = "Group Characters by Ruleset",
		de = "Charaktere nach Regelwerk gruppieren",	-- TODO: verify it.
		es = "Agrupar personajes por conjunto de reglas",	-- TODO: verify it.
		mx = "Agrupar personajes por conjunto de reglas",	-- TODO: verify it.
		fr = "Regrouper les personnages par règles de jeu",	-- TODO: verify it.
		it = "Raggruppa i personaggi per regole di gioco",	-- TODO: verify it.
		ko = "게임 규칙별로 캐릭터 묶기",	-- TODO: verify it.
		pt = "Agrupar personagens por conjunto de regras",	-- TODO: verify it.
		ru = "Группировать персонажей по правилам игры",	-- TODO: verify it.
		cn = "按游戏规则分组角色",	-- TODO: verify it.
		tw = "依遊戲規則分組角色",	-- TODO: verify it.
	},
})
-- #else
createLocalizationString({
	readable = "Group Characters by Realm",
	constant = "GROUP_BY_REALM_CHECKBOX",
	export = true,
	text = {
		en = "Group Characters by Realm",
		de = "Charaktere nach Realm gruppieren",	-- TODO: verify it.
		es = "Agrupar personajes por reino",	-- TODO: verify it.
		mx = "Agrupar personajes por reino",	-- TODO: verify it.
		fr = "Regrouper les personnages par royaume",	-- TODO: verify it.
		it = "Raggruppa personaggi per reame",	-- TODO: verify it.
		ko = "서버별로 캐릭터 묶기",	-- TODO: verify it.
		pt = "Agrupar Personagens por Reino",	-- TODO: verify it.
		ru = "Группировать персонажей по игровым мирам",	-- TODO: verify it.
		cn = "按服务器分组角色",
		tw = "依伺服器分組角色",
	},
})
-- #endif
