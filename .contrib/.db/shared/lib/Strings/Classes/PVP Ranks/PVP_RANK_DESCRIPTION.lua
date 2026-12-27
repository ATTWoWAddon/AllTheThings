-- Forever also defines CLASSIC, but ranks there use Rank Points rather than weekly Honor.
-- #if FOREVER
local rankProgressTW = "參加符合條件的戰場或完成加基森的指定 PvP 任務可獲得軍銜點數，提升軍銜並解鎖獎勵。奧特蘭克山谷不會提供軍銜點數。"
-- #elseif CLASSIC
local rankProgressTW = "每週重置時，系統會依據你當週獲得的榮譽點數和目前的軍銜計算晉升進度。"
-- #else
local rankProgressTW = "在最初的榮譽系統中，晉升軍銜可解鎖頭銜與 PvP 獎勵。"
-- #endif

createLocalizationString({
	readable = "There are a total of 14 ranks for both factions. Each rank requires a minimum amount of Rating Points to be calculated every week, then calculated in comparison to other players on your server.\n\nEach rank grants access to different rewards, from PvP consumables to Epic Mounts that do not require Epic Riding Skill and Epic pieces of gear at the highest ranks. Each rank is also applied to your character as a Title.",
	constant = "PVP_RANK_DESCRIPTION",
	export = true,
	text = {
		en = "There are a total of 14 ranks for both factions. Each rank requires a minimum amount of Rating Points to be calculated every week, then calculated in comparison to other players on your server.\n\nEach rank grants access to different rewards, from PvP consumables to Epic Mounts that do not require Epic Riding Skill and Epic pieces of gear at the highest ranks. Each rank is also applied to your character as a Title.",
		de = "Es gibt insgesamt 14 Ränge für beide Fraktionen. Jeder Rang erfordert eine Mindestanzahl an Wertungspunkten, die jede Woche berechnet und dann mit anderen Spielern auf Eurem Server verglichen werden.\n\nJeder Rang gewährt Zugang zu verschiedenen Belohnungen, von PvP-Verbrauchsgütern bis hin zu epischen Reittieren, die keine epische Reitfertigkeit erfordern, und epischen Ausrüstungsteilen in den höchsten Rängen. Jeder Rang wird Eurem Charakter außerdem als Titel verliehen.",	-- TODO: verify it.
		es = "Hay un total de 14 rangos para ambas facciones. Cada rango requiere un mínimo de Puntos de Clasificación que se calcula semanalmente y se compara con otros jugadores de tu servidor. Cada rango otorga acceso a diferentes recompensas, desde consumibles JcJ hasta Monturas Épicas que no requieren la Habilidad de Montar Épica y piezas de equipo Épicas en los rangos más altos. Cada rango también se aplica a tu personaje como un Título.",
		mx = "Hay un total de 14 rangos para ambas facciones. Cada rango requiere un mínimo de Puntos de Clasificación que se calcula semanalmente y se compara con otros jugadores de tu servidor. Cada rango otorga acceso a diferentes recompensas, desde consumibles JcJ hasta Monturas Épicas que no requieren la Habilidad de Montar Épica y piezas de equipo Épicas en los rangos más altos. Cada rango también se aplica a tu personaje como un Título.",
		fr = "Il existe au total 14 rangs pour chaque faction. Chaque rang exige un nombre minimal de points de classement, calculés chaque semaine puis comparés à ceux des autres joueurs de votre serveur.\n\nChaque rang donne accès à différentes récompenses, des consommables JcJ aux montures épiques ne nécessitant pas la compétence de monte épique, ainsi qu’à des pièces d’équipement épiques aux rangs les plus élevés. Chaque rang est également attribué à votre personnage sous forme de titre.",	-- TODO: verify it.
		it = "Ci sono in totale 14 gradi per entrambe le fazioni. Ogni grado richiede un numero minimo di punti di valutazione, calcolati ogni settimana e poi confrontati con quelli degli altri giocatori del tuo server.\n\nOgni grado dà accesso a ricompense diverse, dai consumabili PvP alle cavalcature epiche che non richiedono l'abilità di cavalcatura epica, fino a pezzi di equipaggiamento epici ai gradi più alti. Ogni grado viene inoltre assegnato al tuo personaggio come titolo.",	-- TODO: verify it.
		ko = "양 진영 모두 총 14개의 계급이 있습니다. 각 계급에는 매주 계산되는 최소 평점이 필요하며, 이 평점은 서버의 다른 플레이어와 비교하여 산정됩니다.\n\n각 계급은 PvP 소모품부터, 최고 계급에서는 상급 탈것 숙련 없이 탈 수 있는 에픽 탈것과 에픽 장비까지 다양한 보상을 제공합니다. 각 계급은 칭호로도 캐릭터에 적용됩니다.",	-- TODO: verify it.
		pt = "Há um total de 14 graus para ambas as facções. Cada grau exige uma quantidade mínima de Pontos de Classificação, calculada toda semana e depois comparada com a de outros jogadores do seu servidor.\n\nCada grau dá acesso a recompensas diferentes, de consumíveis JxJ a Montarias Épicas que não exigem a Perícia de Montaria Épica e peças de equipamento Épicas nos graus mais altos. Cada grau também é aplicado ao seu personagem como um Título.",	-- TODO: verify it.
		ru = "Всего существует 14 рангов для обеих фракций. Для каждого ранга требуется минимальное количество очков рейтинга, которое рассчитывается каждую неделю, а затем сравнивается с другими игроками на Вашем сервере.\n\nКаждый ранг открывает доступ к различным наградам: от расходуемых предметов PvP до эпических средств передвижения, не требующих навыка эпической верховой езды, и эпических предметов экипировки на высших рангах. Каждый ранг также присваивается Вашему персонажу в качестве звания.",	-- TODO: verify it.
		cn = "双方阵营共有14个军衔等级。每周会根据玩家在服务器中的排名情况，通过评定战点数来划分军衔——每个军衔都设有对应的最低战点数要求。\n\n不同军衔将解锁相应奖励：从 PvP 消耗品、无需高级骑术即可骑乘的史诗坐骑，到最高军衔专属的史诗级装备。所有军衔都会以称号形式永久附加在角色名称上。",
		tw = "聯盟與部落各有 14 個軍銜。" .. rankProgressTW,	-- TODO: verify it.
	},
})
