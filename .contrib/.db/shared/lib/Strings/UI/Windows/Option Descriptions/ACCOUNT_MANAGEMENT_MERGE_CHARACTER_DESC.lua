-- #if FOREVER
createLocalizationString({
	readable = "Review an older character record before merging its saved progress into your current character.",
	constant = "ACCOUNT_MANAGEMENT_MERGE_CHARACTER_DESC",
	export = true,
	text = {
		en = "Review an older character record before merging its saved progress into your current character.",
		de = "Prüfe einen älteren Charaktereintrag, bevor du dessen Fortschritt mit dem deines aktuellen Charakters zusammenführst.",	-- TODO: verify it.
		es = "Revisa un registro anterior antes de combinar su progreso guardado con el de tu personaje actual.",	-- TODO: verify it.
		mx = "Revisa un registro anterior antes de combinar su progreso guardado con el de tu personaje actual.",	-- TODO: verify it.
		fr = "Vérifiez les anciennes données d’un personnage avant de les fusionner avec la progression de votre personnage actuel.",	-- TODO: verify it.
		it = "Controlla i dati precedenti di un personaggio prima di unirne i progressi salvati a quelli del personaggio attuale.",	-- TODO: verify it.
		ko = "이전 캐릭터 기록을 확인한 후 저장된 진행 상황을 현재 캐릭터에 병합합니다.",	-- TODO: verify it.
		pt = "Confira um registro anterior antes de mesclar o progresso salvo com o do personagem atual.",	-- TODO: verify it.
		ru = "Проверьте старую запись персонажа перед объединением сохранённого прогресса с прогрессом текущего персонажа.",	-- TODO: verify it.
		cn = "查看旧角色记录，确认后将已保存的进度合并到当前角色。",	-- TODO: verify it.
		tw = "檢視舊角色的紀錄，確認後將進度合併到目前的角色。",	-- TODO: verify it.
	},
})
-- #else
createLocalizationString({
	readable = "Click here to initiate a process to merge old data from your current character's old server. This will merge most of the larger cached tables. (Spells, Quests, Flight Paths, Exploration, etc)",
	constant = "ACCOUNT_MANAGEMENT_MERGE_CHARACTER_DESC",
	export = true,
	text = {
		en = "Click here to initiate a process to merge old data from your current character's old server. This will merge most of the larger cached tables. (Spells, Quests, Flight Paths, Exploration, etc)",
		de = "Klicke hier, um alte Daten vom alten Server deines aktuellen Charakters zusammenzuführen. Dabei werden die meisten größeren zwischengespeicherten Tabellen zusammengeführt. (Zauber, Quests, Flugpunkte, Erkundung usw.)",	-- TODO: verify it.
		es = "Haz clic aquí para iniciar la fusión de los datos antiguos del servidor anterior de tu personaje actual. Esto fusiona la mayoría de las tablas en caché más grandes. (Hechizos, misiones, rutas de vuelo, exploración, etc.)",	-- TODO: verify it.
		mx = "Haz click aquí para iniciar la fusión de los datos antiguos del servidor anterior de tu personaje actual. Esto fusiona la mayoría de las tablas en caché más grandes. (Hechizos, misiones, rutas de vuelo, exploración, etc.)",	-- TODO: verify it.
		fr = "Cliquez ici pour fusionner les anciennes données de l'ancien serveur de votre personnage actuel. La plupart des grandes tables en cache seront fusionnées. (Sorts, quêtes, trajets aériens, exploration, etc.)",	-- TODO: verify it.
		it = "Clicca qui per unire i vecchi dati del reame precedente del tuo personaggio attuale. Verrà unita la maggior parte delle tabelle in cache più grandi. (Incantesimi, missioni, percorsi di volo, esplorazione, ecc.)",	-- TODO: verify it.
		ko = "현재 캐릭터의 이전 서버에 있던 오래된 데이터를 병합하는 과정을 시작하려면 여기를 클릭하세요. 캐시된 큰 테이블 대부분이 병합됩니다. (주문, 퀘스트, 비행 경로, 탐험 등)",	-- TODO: verify it.
		pt = "Clique aqui para iniciar um processo de mesclagem dos dados antigos do servidor antigo do seu personagem atual. Isso mesclará a maioria das tabelas maiores em cache. (Feitiços, Missões, Pontos de voo, Exploração etc.)",	-- TODO: verify it.
		ru = "Нажмите здесь, чтобы объединить старые данные со старого сервера Вашего текущего персонажа. Будет объединена большая часть крупных кэшированных таблиц. (Заклинания, задания, маршруты полётов, исследование и т. д.)",	-- TODO: verify it.
		cn = "点击此处启动一个流程，用于合并你当前角色旧服务器上的旧数据。这会合并大部分较大的缓存表。（法术、任务、飞行路线、探索等）",
		tw = "點擊此處，將目前角色舊伺服器上的舊資料合併至目前角色。這會合併大部分較大的快取資料表（法術、任務、飛行路線、探索等）。",
	},
})
-- #endif
