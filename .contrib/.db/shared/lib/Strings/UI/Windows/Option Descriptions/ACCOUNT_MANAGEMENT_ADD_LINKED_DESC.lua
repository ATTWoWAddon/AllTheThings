-- #if FOREVER
createLocalizationString({
	readable = "Link a character from the same faction as your current character. After linking, select the character in the list below to sync.",
	constant = "ACCOUNT_MANAGEMENT_ADD_LINKED_DESC",
	export = true,
	text = {
		en = "Link a character from the same faction as your current character. After linking, select the character in the list below to sync.",
		de = "Verknüpfe einen Charakter derselben Fraktion wie dein aktueller Charakter. Wähle ihn anschließend in der Liste unten aus, um die Synchronisierung zu starten.",	-- TODO: verify it.
		es = "Vincula un personaje de la misma facción que tu personaje actual. Una vez vinculado, selecciónalo en la lista de abajo para sincronizar.",	-- TODO: verify it.
		mx = "Vincula un personaje de la misma facción que tu personaje actual. Una vez vinculado, selecciónalo en la lista de abajo para sincronizar.",	-- TODO: verify it.
		fr = "Liez un personnage de la même faction que votre personnage actuel. Une fois le lien établi, sélectionnez le personnage dans la liste ci-dessous pour lancer la synchronisation.",	-- TODO: verify it.
		it = "Collega un personaggio della stessa fazione del tuo personaggio attuale. Dopo averlo collegato, selezionalo nell’elenco qui sotto per avviare la sincronizzazione.",	-- TODO: verify it.
		ko = "현재 캐릭터와 같은 진영의 캐릭터를 연결하세요. 연결한 뒤 아래 목록에서 해당 캐릭터를 선택하면 동기화가 시작됩니다.",	-- TODO: verify it.
		pt = "Vincule um personagem da mesma facção do seu personagem atual. Depois de vincular, selecione o personagem na lista abaixo para sincronizar.",	-- TODO: verify it.
		ru = "Привяжите персонажа той же фракции, что и ваш текущий персонаж. Затем выберите его в списке ниже, чтобы начать синхронизацию.",	-- TODO: verify it.
		cn = "关联一个与当前角色同阵营的角色。关联后，从下方列表中选择该角色即可开始同步。",	-- TODO: verify it.
		tw = "連結一個與目前角色同陣營的角色。連結後，在下方清單中選取該角色即可開始同步。",	-- TODO: verify it.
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
