createLocalizationString({
	readable = "Core Mode enables the collectibles visible in the game's Warband Collections journal.",
	constant = "PRESET_CORE",
	export = true,
	text = {
		-- #if AFTER TWW
		en = "Core Mode enables the collectibles visible in the game's Warband Collections journal.",
		de = "Kern Modus aktiviert die Sammelobjekte, die in den Kriegsmeute-Sammlungen des Spiels sichtbar sind.",	-- TODO: verify it.
		es = "El modo básico habilita los coleccionables visibles en el diario de colecciones de la bandas guerreras.",
		mx = "El modo básico habilita los coleccionables visibles en el diario de colecciones de las tropas.",
		fr = "Le mode Essentiel active les objets de collection visibles dans le journal des collections du bataillon du jeu.",	-- TODO: verify it.
		it = "La modalità Essenziale attiva i collezionabili visibili nel diario delle Collezioni della Brigata del gioco.",	-- TODO: verify it.
		ko = "핵심 모드는 게임의 전투부대 수집품 창에 보이는 수집품을 활성화합니다.",	-- TODO: verify it.
		pt = "O modo Essencial ativa os colecionáveis visíveis no diário de Coleções do Bando de Guerra do jogo.",	-- TODO: verify it.
		ru = "Базовый режим включает коллекционные предметы, видимые в журнале коллекций отряда.",	-- TODO: verify it.
		cn = "核心模式启用游戏战团收藏日志中可见的收藏品。",
		tw = "核心模式啟用遊戲內戰隊搜集日誌中可見的收藏品",
		-- #else
		en = "Core Mode enables the collectibles visible in the game's Collections journal.",
		de = "Kern Modus aktiviert die Sammelobjekte, die in den Sammlungen des Spiels sichtbar sind.",	-- TODO: verify it.
		es = "El modo básico habilita los coleccionables visibles en el diario de colecciones del juego.",
		mx = "El modo básico habilita los coleccionables visibles en el diario de colecciones del juego.",
		fr = "Le mode Essentiel active les objets de collection visibles dans le journal des collections du jeu.",	-- TODO: verify it.
		it = "La modalità Essenziale attiva i collezionabili visibili nel diario delle Collezioni del gioco.",	-- TODO: verify it.
		ko = "핵심 모드는 게임의 수집품 창에 보이는 수집품을 활성화합니다.",	-- TODO: verify it.
		pt = "O modo Essencial ativa os colecionáveis visíveis no diário de Coleções do jogo.",	-- TODO: verify it.
		ru = "Базовый режим включает коллекционные предметы, видимые в журнале коллекций.",	-- TODO: verify it.
		cn = "核心模式启用游戏收藏日志中可见的收藏品。",
		tw = "核心模式啟用遊戲內搜集日誌中可見的收藏品",
		-- #endif
	},
})
