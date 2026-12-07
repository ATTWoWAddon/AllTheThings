-- #if FOREVER
createLocalizationString({
	readable = "When realm names are hidden, group characters by ruleset. Enable Show Character Region to also group them by region.",
	constant = "GROUP_BY_REALM_CHECKBOX_TOOLTIP",
	export = true,
	text = {
		en = "When realm names are hidden, group characters by ruleset. Enable Show Character Region to also group them by region.",
		de = "Sind die Realmnamen verborgen, werden Charaktere nach Regelwerk gruppiert. Aktiviere „Charakterregion anzeigen“, um sie zusätzlich nach Region zu gruppieren.",	-- TODO: verify it.
		es = "Si los nombres de los reinos están ocultos, agrupa los personajes por conjunto de reglas. Activa «Mostrar la región del personaje» para agruparlos también por región.",	-- TODO: verify it.
		mx = "Si los nombres de los reinos están ocultos, agrupa los personajes por conjunto de reglas. Activa «Mostrar la región del personaje» para agruparlos también por región.",	-- TODO: verify it.
		fr = "Quand les noms des royaumes sont masqués, regroupe les personnages par règles de jeu. Activez « Afficher la région du personnage » pour les regrouper également par région.",	-- TODO: verify it.
		it = "Quando i nomi dei reami sono nascosti, raggruppa i personaggi per regole di gioco. Attiva «Mostra la regione del personaggio» per raggrupparli anche per regione.",	-- TODO: verify it.
		ko = "서버 이름이 숨겨져 있으면 게임 규칙별로 캐릭터를 묶습니다. ‘캐릭터 지역 표시’를 켜면 지역별로도 구분합니다.",	-- TODO: verify it.
		pt = "Quando os nomes dos reinos estiverem ocultos, agrupa os personagens por conjunto de regras. Ative “Mostrar a região do personagem” para agrupá-los também por região.",	-- TODO: verify it.
		ru = "Когда названия игровых миров скрыты, персонажи группируются по правилам игры. Включите «Показывать регион персонажа», чтобы также группировать их по регионам.",	-- TODO: verify it.
		cn = "服务器名称被隐藏时，按游戏规则分组角色。启用“显示角色地区”后，还会按地区分组。",	-- TODO: verify it.
		tw = "伺服器名稱隱藏時，依遊戲規則分組角色。啟用「顯示角色地區」後，也會依地區分組。",	-- TODO: verify it.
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
