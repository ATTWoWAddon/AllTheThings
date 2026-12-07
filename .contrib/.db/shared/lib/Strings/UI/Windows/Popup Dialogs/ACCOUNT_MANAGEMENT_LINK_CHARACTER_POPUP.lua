-- #if FOREVER
createLocalizationString({
	readable = "Enter the character’s full name, including their surname. Leave out the realm name.",
	constant = "ACCOUNT_MANAGEMENT_LINK_CHARACTER_POPUP",
	export = true,
	text = {
		en = "Enter the character’s full name, including their surname. Leave out the realm name.",
		de = "Gib den vollständigen Namen des Charakters mit Nachnamen ein. Lass den Realmnamen weg.",	-- TODO: verify it.
		es = "Escribe el nombre completo del personaje, incluido el apellido. Omite el nombre del reino.",	-- TODO: verify it.
		mx = "Escribe el nombre completo del personaje, incluido el apellido. Omite el nombre del reino.",	-- TODO: verify it.
		fr = "Saisissez le nom complet du personnage, nom de famille compris. Omettez le nom du royaume.",	-- TODO: verify it.
		it = "Inserisci il nome completo del personaggio, cognome incluso. Ometti il nome del reame.",	-- TODO: verify it.
		ko = "캐릭터의 이름과 성을 모두 입력하세요. 서버 이름은 생략하세요.",	-- TODO: verify it.
		pt = "Digite o nome completo do personagem, incluindo o sobrenome. Omita o nome do reino.",	-- TODO: verify it.
		ru = "Введите полное имя персонажа вместе с фамилией. Название игрового мира указывать не нужно.",	-- TODO: verify it.
		cn = "请输入角色的完整姓名，包括姓氏。无需输入服务器名称。",	-- TODO: verify it.
		tw = "請輸入角色的完整姓名，包含姓氏。無須輸入伺服器名稱。",	-- TODO: verify it.
	},
})
-- #else
createLocalizationString({
	readable = "Please type the name of the character to link to. You can use Name or Name-Realm as the format. This is case-sensitive!",
	constant = "ACCOUNT_MANAGEMENT_LINK_CHARACTER_POPUP",
	export = true,
	text = {
		en = "Please type the name of the character to link to. You can use Name or Name-Realm as the format. This is case-sensitive!",
		de = "Bitte den Namen des zu verknüpfenden Charakters eingeben. Als Format kann Name oder Name-Realm verwendet werden. Groß- und Kleinschreibung beachten!",	-- TODO: verify it.
		es = "Escribe el nombre del personaje que quieres vincular. Puedes usar el formato Nombre o Nombre-Reino. ¡Distingue entre mayúsculas y minúsculas!",	-- TODO: verify it.
		mx = "Escribe el nombre del personaje que quieres vincular. Puedes usar el formato Nombre o Nombre-Reino. ¡Distingue entre mayúsculas y minúsculas!",	-- TODO: verify it.
		fr = "Saisissez le nom du personnage à lier. Vous pouvez utiliser le format Nom ou Nom-Royaume. Respectez les majuscules et minuscules !",	-- TODO: verify it.
		it = "Digita il nome del personaggio da collegare. Puoi usare il formato Nome o Nome-Reame. Fai attenzione a maiuscole e minuscole!",	-- TODO: verify it.
		ko = "연결할 캐릭터의 이름을 입력하세요. 이름 또는 이름-서버 형식을 사용할 수 있습니다. 대소문자를 구분합니다!",	-- TODO: verify it.
		pt = "Digite o nome do personagem a ser vinculado. Você pode usar o formato Nome ou Nome-Reino. Diferencia maiúsculas de minúsculas!",	-- TODO: verify it.
		ru = "Введите имя персонажа для связи. Можно использовать формат Имя или Имя-Мир. Регистр букв имеет значение!",	-- TODO: verify it.
		cn = "请输入要关联的角色名。可以使用“名字”或“名字-服务器”的格式。此输入区分大小写！",
		tw = "請輸入要連結的角色名稱。格式可為「角色名稱」或「角色名稱-伺服器」。此欄位區分大小寫！",
	},
})
-- #endif
