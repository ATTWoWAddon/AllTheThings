-- #if FOREVER
local discordChannel = '#forever-general';
-- #elseif ANYCLASSIC
local discordChannel = '#classic-general';
-- #else
local discordChannel = '#retail-general';
-- #endif
createLocalizationString({
	readable = "All items that were removed from game that you could probably still collect for a... nominal fee.\n\nAlso if you have found something here, feel free to post about it on the ATT Discord's " .. discordChannel .. " channel! I'm sure some folks might want to find these.",
	constant = "AUCTIONS_REMOVED_ITEMS_DESC",
	export = true,
	text = {
		en = "All items that were removed from game that you could probably still collect for a... nominal fee.\n\nAlso if you have found something here, feel free to post about it on the ATT Discord's " .. discordChannel .. " channel! I'm sure some folks might want to find these.",
		de = "Alle aus dem Spiel entfernten Gegenstände, die du wahrscheinlich noch für eine... geringe Gebühr sammeln kannst.\n\nWenn du hier etwas gefunden hast, poste es gern im " .. discordChannel .. "-Kanal des ATT-Discords! Sicher wollen einige Leute diese finden.",	-- TODO: verify it.
		es = "Todos los objetos retirados del juego que probablemente aún puedes coleccionar por una... módica suma.\n\nSi encuentras algo aquí, ¡no dudes en publicarlo en el canal " .. discordChannel .. " del Discord de ATT! Seguro que a alguien le interesa encontrarlos.",	-- TODO: verify it.
		mx = "Todos los objetos retirados del juego que probablemente aún puedes coleccionar por una... módica suma.\n\nSi encuentras algo aquí, ¡no dudes en publicarlo en el canal " .. discordChannel .. " del Discord de ATT! Seguro que a alguien le interesa encontrarlos.",	-- TODO: verify it.
		fr = "Tous les objets retirés du jeu que vous pouvez sans doute encore collectionner pour une... modique somme.\n\nSi vous trouvez quelque chose ici, n'hésitez pas à le signaler sur le Discord d'ATT dans le salon " .. discordChannel .. " ! Certains voudront sûrement les trouver.",	-- TODO: verify it.
		it = "Tutti gli oggetti rimossi dal gioco che probabilmente puoi ancora collezionare per un... modico prezzo.\n\nSe trovi qualcosa qui, segnalalo pure sul Discord di ATT nel canale " .. discordChannel .. "! Di sicuro qualcuno vorrà trovarli.",	-- TODO: verify it.
		ko = "게임에서 삭제되었지만 아마도... 약간의 수수료로 아직 수집할 수 있는 모든 아이템입니다.\n\n여기서 무언가를 찾았다면 ATT 디스코드의 " .. discordChannel .. " 채널에 자유롭게 올려 주세요! 분명 찾고 싶어 하는 사람이 있을 거예요.",	-- TODO: verify it.
		pt = "Todos os itens removidos do jogo que você provavelmente ainda pode colecionar por uma... pequena taxa.\n\nSe você encontrou algo aqui, fique à vontade para postar no canal " .. discordChannel .. " do Discord do ATT! Com certeza alguém vai querer encontrá-los.",	-- TODO: verify it.
		ru = "Все удаленные из игры предметы, которые, вероятно, еще можно собрать за... символическую плату.\n\nЕсли вы что-то здесь нашли, напишите об этом на Discord ATT в канале " .. discordChannel .. "! Уверены, кто-то захочет их найти.",	-- TODO: verify it.
		cn = "所有已从游戏移除、但你大概仍能花点小钱收集到的物品。\n\n另外，如果你在这里发现了什么，欢迎在 ATT Discord 的 " .. discordChannel .. " 频道发帖！我相信有些人会想找到这些东西。",
		tw = "所有已從遊戲中移除、但你大概仍能以……象徵性的費用收集到的物品。\n\n另外，如果你在這裡找到物品，歡迎到 ATT Discord 的 " .. discordChannel .. " 頻道發文！我想一定也有人想找到它們。",
	},
})
