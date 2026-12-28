-- #if FOREVER
createLocalizationString({
	readable = "Link a character of the same faction by full name. Select the linked character below to start syncing.",
	constant = "ACCOUNT_MANAGEMENT_ADD_LINKED_DESC",
	export = true,
	text = {
		en = "Link a character of the same faction by full name. Select the linked character below to start syncing.",
		de = "Verknüpfe einen Charakter derselben Fraktion über seinen vollständigen Namen. Wähle ihn unten aus, um die Synchronisierung zu starten.",	-- TODO: verify it.
		es = "Vincula por su nombre completo a un personaje de tu facción. Selecciónalo en la lista de abajo para iniciar la sincronización.",	-- TODO: verify it.
		mx = "Vincula por su nombre completo a un personaje de tu facción. Selecciónalo en la lista de abajo para iniciar la sincronización.",	-- TODO: verify it.
		fr = "Associez un personnage de votre faction en saisissant son nom complet. Sélectionnez-le dans la liste ci-dessous pour lancer la synchronisation.",	-- TODO: verify it.
		it = "Collega un personaggio della tua fazione usando il nome completo. Selezionalo nell’elenco qui sotto per avviare la sincronizzazione.",	-- TODO: verify it.
		ko = "같은 진영 캐릭터의 전체 이름을 입력해 연결합니다. 아래 목록에서 연결한 캐릭터를 선택하면 동기화를 시작합니다.",	-- TODO: verify it.
		pt = "Vincule um personagem da mesma facção pelo nome completo. Selecione-o na lista abaixo para iniciar a sincronização.",	-- TODO: verify it.
		ru = "Укажите полное имя персонажа своей фракции для привязки. Выберите его в списке ниже, чтобы начать синхронизацию.",	-- TODO: verify it.
		cn = "输入同阵营角色的完整姓名进行关联。选择下方列表中已关联的角色即可开始同步。",	-- TODO: verify it.
		tw = "輸入同陣營角色的完整姓名以建立連結。選取下方清單中已連結的角色即可開始同步。",	-- TODO: verify it.
	},
})
-- #else
createLocalizationString({
	readable = "Click here to link a character to your account.\n\nOnce Linked, click on the Linked Character in the list below to initiate a sync with that character.\n\nNOTE: Your character must be on the same faction (and server when not using Battle.net sync) as your current character to sync.",
	constant = "ACCOUNT_MANAGEMENT_ADD_LINKED_DESC",
	export = true,
	text = {
		en = "Click here to link a character to your account.\n\nOnce Linked, click on the Linked Character in the list below to initiate a sync with that character.\n\nNOTE: Your character must be on the same faction (and server when not using Battle.net sync) as your current character to sync.",
		de = "Klicke hier, um einen Charakter mit deinem Account zu verknüpfen.\n\nKlicke nach dem Verknüpfen in der Liste unten auf den verknüpften Charakter, um eine Synchronisierung mit diesem Charakter zu starten.\n\nHINWEIS: Dein Charakter muss für die Synchronisierung derselben Fraktion angehören (und ohne Battle.net-Synchronisierung auch auf demselben Server sein) wie dein aktueller Charakter.",	-- TODO: verify it.
		es = "Haz clic aquí para conectar un personaje a tu cuenta.\n\nUna vez conectado, haz clic en el personaje conectado en la lista de abajo para iniciar una sincronización con él.\n\nNOTA: Tu personaje debe ser de la misma facción (y del mismo servidor si no usas la sincronización de Battle.net) que tu personaje actual para sincronizar.",	-- TODO: verify it.
		mx = "Haz click aquí para conectar un personaje a tu cuenta.\n\nUna vez conectado, haz click en el personaje conectado en la lista de abajo para iniciar una sincronización con él.\n\nNOTA: Tu personaje debe ser de la misma facción (y del mismo servidor si no usas la sincronización de Battle.net) que tu personaje actual para sincronizar.",	-- TODO: verify it.
		fr = "Cliquez ici pour lier un personnage à votre compte.\n\nUne fois lié, cliquez sur le personnage lié dans la liste ci-dessous pour lancer une synchronisation avec ce personnage.\n\nREMARQUE : pour la synchronisation, votre personnage doit appartenir à la même faction (et au même serveur si vous n'utilisez pas la synchronisation Battle.net) que votre personnage actuel.",	-- TODO: verify it.
		it = "Clicca qui per collegare un personaggio al tuo account.\n\nUna volta collegato, clicca sul personaggio collegato nell'elenco sottostante per avviare una sincronizzazione con quel personaggio.\n\nNOTA: per sincronizzare, il personaggio deve appartenere alla stessa fazione (e allo stesso reame se non usi la sincronizzazione Battle.net) del tuo personaggio attuale.",	-- TODO: verify it.
		ko = "여기를 클릭하여 캐릭터를 계정에 연결하세요.\n\n연결한 후 아래 목록에서 연결된 캐릭터를 클릭하면 해당 캐릭터와 동기화를 시작합니다.\n\n참고: 동기화하려면 현재 캐릭터와 같은 진영(Battle.net 동기화를 사용하지 않을 때는 같은 서버)이어야 합니다.",	-- TODO: verify it.
		pt = "Clique aqui para vincular um personagem à sua conta.\n\nDepois de vinculado, clique no Personagem Vinculado na lista abaixo para iniciar uma sincronização com ele.\n\nOBSERVAÇÃO: Para sincronizar, o personagem precisa ser da mesma facção (e do mesmo servidor, quando não estiver usando a sincronização pela Battle.net) que o seu personagem atual.",	-- TODO: verify it.
		ru = "Нажмите здесь, чтобы прикрепить персонажа к Вашей учётной записи.\n\nПосле прикрепления нажмите на Прикреплённого Персонажа в списке ниже, чтобы начать синхронизацию с этим персонажем.\n\nПРИМЕЧАНИЕ: для синхронизации Ваш персонаж должен быть той же фракции (и на том же сервере, если не используется синхронизация через Battle.net), что и Ваш текущий персонаж.",	-- TODO: verify it.
		cn = "点击此处将一个角色链接到你的帐号。\n\n链接后，点击下方列表中的已链接角色即可与该角色发起同步。\n\n注意：你的角色必须与当前角色处于同一阵营（不使用战网同步时还需同一服务器）才能同步。",
		tw = "點擊此處將角色連結至你的帳號。\n\n連結後，點擊下方列表中的已連結角色，即可與該角色開始同步。\n\n注意：你的角色必須與目前角色位於同一陣營；若未使用 Battle.net 同步，還必須位於同一伺服器，才能同步。",
	},
})
-- #endif
