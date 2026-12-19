-- #if FOREVER
createLocalizationString({
	readable = "Group characters in tooltips by faction. You can also group them by ruleset.",
	constant = "GROUP_BY_FACTION_CHECKBOX_TOOLTIP",
	export = true,
	text = {
		en = "Group characters in tooltips by faction. You can also group them by ruleset.",
		de = "Gruppiert Charaktere in Tooltips nach Fraktion. Du kannst sie zusätzlich nach Regelwerk gruppieren.",	-- TODO: verify it.
		es = "Agrupa a los personajes en las descripciones por facción. También puedes agruparlos por conjunto de reglas.",	-- TODO: verify it.
		mx = "Agrupa a los personajes en las descripciones por facción. También puedes agruparlos por conjunto de reglas.",	-- TODO: verify it.
		fr = "Regroupe les personnages des infobulles par faction. Vous pouvez aussi les regrouper par ensemble de règles.",	-- TODO: verify it.
		it = "Raggruppa i personaggi nei suggerimenti per fazione. Puoi anche raggrupparli per set di regole.",	-- TODO: verify it.
		ko = "툴팁에서 캐릭터를 진영별로 묶습니다. 규칙별 묶기도 함께 사용할 수 있습니다.",	-- TODO: verify it.
		pt = "Agrupa os personagens nas dicas de tela por facção. Você também pode agrupá-los por conjunto de regras.",	-- TODO: verify it.
		ru = "Группировать персонажей в подсказках по фракциям. Можно также включить группировку по набору правил.",	-- TODO: verify it.
		cn = "在鼠标提示中按阵营分组角色。可同时按游戏规则分组。",	-- TODO: verify it.
		tw = "在指標提示中依陣營將角色分組，也可以同時依遊戲規則分組。",	-- TODO: verify it.
	},
})
-- #else
createLocalizationString({
	readable = "Group character lists in Known By, Completed By, Owned By, and Useful For tooltip information by faction. This option can be used together with Group Characters by Realm.",
	constant = "GROUP_BY_FACTION_CHECKBOX_TOOLTIP",
	export = true,
	text = {
		en = "Group character lists in Known By, Completed By, Owned By, and Useful For tooltip information by faction. This option can be used together with Group Characters by Realm.",
		de = "Gruppiert die Charakterlisten in den Tooltip-Informationen 'Bekannt durch', 'Abgeschlossen von', 'Im Besitz von' und 'Nützlich für' nach Fraktion. Diese Option kann zusammen mit 'Charaktere nach Realm gruppieren' verwendet werden.",	-- TODO: verify it.
		es = "Agrupa por facción las listas de personajes de Conocido por, Completado por, Poseído por y Útil para en las descripciones emergentes. Esta opción se puede combinar con Agrupar personajes por reino.",	-- TODO: verify it.
		mx = "Agrupa por facción las listas de personajes de Conocido por, Completado por, Poseído por y Útil para en las descripciones emergentes. Esta opción se puede combinar con Agrupar personajes por reino.",	-- TODO: verify it.
		fr = "Regroupe par faction les listes de personnages des informations d'infobulle Connu par, Complété par, Possédé par et Utile pour. Cette option peut être utilisée avec Regrouper les personnages par royaume.",	-- TODO: verify it.
		it = "Raggruppa per fazione gli elenchi dei personaggi nelle informazioni del tooltip Conosciuto da, Completato da, Posseduto da e Utile per. Questa opzione può essere usata insieme a Raggruppa personaggi per reame.",	-- TODO: verify it.
		ko = "툴팁 정보의 알고 있는 캐릭터, 완료한 캐릭터, 보유한 캐릭터, 유용한 캐릭터 목록을 진영별로 묶습니다. 서버별로 캐릭터 묶기와 함께 사용할 수 있습니다.",	-- TODO: verify it.
		pt = "Agrupa por facção as listas de personagens nas informações de dica Conhecido por, Concluído por, Possuído por e Útil para. Esta opção pode ser usada junto com Agrupar Personagens por Reino.",	-- TODO: verify it.
		ru = "Группирует списки персонажей в подсказках 'Изучено', 'Выполнено', 'Имеется' и 'Полезно для' по фракциям. Эту опцию можно использовать вместе с 'Группировать персонажей по игровым мирам'.",	-- TODO: verify it.
		cn = "将鼠标提示中“已知”、“已完成”、“已拥有”和“适用角色”的角色列表按阵营分组。此选项可与“按服务器分组角色”同时启用。",
		tw = "將指標提示中「已知」、「已完成」、「已擁有」和「適用角色」的角色列表依陣營分組。此選項可與「依伺服器分組角色」同時啟用。",
	},
})
-- #endif
