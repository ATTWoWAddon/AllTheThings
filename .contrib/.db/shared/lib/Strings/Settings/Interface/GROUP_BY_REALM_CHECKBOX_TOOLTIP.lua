-- #if FOREVER
createLocalizationString({
	readable = "Group characters by ruleset (PvE, PvP, RP-PvE, RP-PvP or Hardcore). Showing regions splits each group by region.",
	constant = "GROUP_BY_REALM_CHECKBOX_TOOLTIP",
	export = true,
	text = {
		en = "Group characters by ruleset (PvE, PvP, RP-PvE, RP-PvP or Hardcore). Showing regions splits each group by region.",
		de = "Gruppiert Charaktere nach Regelwerk (PvE, PvP, RP-PvE, RP-PvP oder Hardcore). Bei aktivierter Regionsanzeige werden die Gruppen zusätzlich nach Region getrennt.",	-- TODO: verify it.
		es = "Agrupa a los personajes por conjunto de reglas (PvE, PvP, RP-PvE, RP-PvP o Hardcore). Si muestras las regiones, cada grupo se divide por región.",	-- TODO: verify it.
		mx = "Agrupa a los personajes por conjunto de reglas (PvE, PvP, RP-PvE, RP-PvP o Hardcore). Si muestras las regiones, cada grupo se divide por región.",	-- TODO: verify it.
		fr = "Regroupe les personnages par ensemble de règles (PvE, PvP, RP-PvE, RP-PvP ou Hardcore). Si vous affichez les régions, chaque groupe est subdivisé par région.",	-- TODO: verify it.
		it = "Raggruppa i personaggi per set di regole (PvE, PvP, RP-PvE, RP-PvP o Hardcore). Se mostri le regioni, ogni gruppo viene suddiviso per regione.",	-- TODO: verify it.
		ko = "캐릭터를 규칙별로 묶습니다(PvE, PvP, RP-PvE, RP-PvP, Hardcore). 지역을 표시하면 각 그룹이 지역별로 나뉩니다.",	-- TODO: verify it.
		pt = "Agrupa os personagens por conjunto de regras (PvE, PvP, RP-PvE, RP-PvP ou Hardcore). Ao exibir as regiões, cada grupo é dividido por região.",	-- TODO: verify it.
		ru = "Группировать персонажей по набору правил (PvE, PvP, RP-PvE, RP-PvP или Hardcore). При отображении регионов каждая группа дополнительно разделяется по регионам.",	-- TODO: verify it.
		cn = "按游戏规则（PvE、PvP、RP-PvE、RP-PvP 或 Hardcore）分组角色。开启地区显示后，同一规则下的角色会按地区分开列出。",	-- TODO: verify it.
		tw = "依遊戲規則（PvE、PvP、RP-PvE、RP-PvP 或 Hardcore）將角色分組。開啟地區顯示後，同一規則下的角色會依地區分開列出。",	-- TODO: verify it.
	},
})
-- #else
createLocalizationString({
	readable = "Group character lists in Known By, Completed By, Owned By, and Useful For tooltip information by realm. This option can be used together with Group Characters by Faction.",
	constant = "GROUP_BY_REALM_CHECKBOX_TOOLTIP",
	export = true,
	text = {
		en = "Group character lists in Known By, Completed By, Owned By, and Useful For tooltip information by realm. This option can be used together with Group Characters by Faction.",
		de = "Gruppiert die Charakterlisten in den Tooltip-Informationen 'Bekannt durch', 'Abgeschlossen von', 'Im Besitz von' und 'Nützlich für' nach Realm. Diese Option kann zusammen mit 'Charaktere nach Fraktion gruppieren' verwendet werden.",	-- TODO: verify it.
		es = "Agrupa por reino las listas de personajes de Conocido por, Completado por, Poseído por y Útil para en las descripciones emergentes. Esta opción se puede combinar con Agrupar personajes por facción.",	-- TODO: verify it.
		mx = "Agrupa por reino las listas de personajes de Conocido por, Completado por, Poseído por y Útil para en las descripciones emergentes. Esta opción se puede combinar con Agrupar personajes por facción.",	-- TODO: verify it.
		fr = "Regroupe par royaume les listes de personnages des informations d'infobulle Connu par, Complété par, Possédé par et Utile pour. Cette option peut être utilisée avec Regrouper les personnages par faction.",	-- TODO: verify it.
		it = "Raggruppa per reame gli elenchi dei personaggi nelle informazioni del tooltip Conosciuto da, Completato da, Posseduto da e Utile per. Questa opzione può essere usata insieme a Raggruppa personaggi per fazione.",	-- TODO: verify it.
		ko = "툴팁 정보의 알고 있는 캐릭터, 완료한 캐릭터, 보유한 캐릭터, 유용한 캐릭터 목록을 서버별로 묶습니다. 진영별로 캐릭터 묶기와 함께 사용할 수 있습니다.",	-- TODO: verify it.
		pt = "Agrupa por reino as listas de personagens nas informações de dica Conhecido por, Concluído por, Possuído por e Útil para. Esta opção pode ser usada junto com Agrupar Personagens por Facção.",	-- TODO: verify it.
		ru = "Группирует списки персонажей в подсказках 'Изучено', 'Выполнено', 'Имеется' и 'Полезно для' по игровым мирам. Эту опцию можно использовать вместе с 'Группировать персонажей по фракциям'.",	-- TODO: verify it.
		cn = "将鼠标提示中“已知”、“已完成”、“已拥有”和“适用角色”的角色列表按服务器分组。此选项可与“按阵营分组角色”同时启用。",
		tw = "將指標提示中「已知」、「已完成」、「已擁有」和「適用角色」的角色列表依伺服器分組。此選項可與「依陣營分組角色」同時啟用。",
	},
})
-- #endif
