createLocalizationString({
	readable = "Enable this setting if you want to show content which requires Skyriding within the game.",
	constant = "SHOW_SKYRIDING_CHECKBOX_TOOLTIP",
	export = true,
	text = {
		-- #if AFTER TWW
		en = "Enable this setting if you want to show content which requires Skyriding within the game.",
		de = "Diese Einstellung aktivieren, um Inhalte anzuzeigen, die Himmelsreiten im Spiel erfordern.",	-- TODO: verify it.
		es = "Habilita esta configuración si deseas mostrar contenido que requiera Vuelo surcacielos dentro del juego.",
		mx = "Habilita esta configuración si deseas mostrar contenido que requiera Cielonáutica dentro del juego.",
		fr = "Activez cette option si vous souhaitez afficher le contenu nécessitant le vol dynamique dans le jeu.",	-- TODO: verify it.
		it = "Attiva questa impostazione se vuoi mostrare i contenuti che richiedono il Volo dinamico nel gioco.",	-- TODO: verify it.
		ko = "게임 내 하늘비행이 필요한 콘텐츠를 표시하려면 이 설정을 활성화하세요.",	-- TODO: verify it.
		pt = "Ative esta configuração se quiser mostrar conteúdo que exige Pilotagem Aérea no jogo.",	-- TODO: verify it.
		ru = "Включите данную опцию, если Вы хотите отображать контент, требующий высшего пилотажа в игре.",	-- TODO: verify it.
		cn = "如果想在游戏中显示需要驭空术的内容，请启用此设置。",
		tw = "如果想在遊戲中顯示需要天空騎術的內容，請啟用此選項。",
		-- #else
		en = "Enable this setting if you want to show content which requires Dragonriding within the game.",
		-- TODO: de = "",
		es = "Habilita esta configuración si deseas mostrar contenido que requiera Jinete de dragones dentro del juego.",
		mx = "Habilita esta configuración si deseas mostrar contenido que requiera Dracoequitación dentro del juego.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果想在游戏中显示需要驭龙术的内容，请启用此设置。",
		tw = "如果想在遊戲中顯示需要飛龍騎術的內容，請啟用此選項。",	-- TODO: verify it.
		-- #endif
	},
})
