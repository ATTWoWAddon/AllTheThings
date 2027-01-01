-- Create a Phase. Returns a UNIQUE ID, starting at 1.
--- Initializes phase registration, identifier allocation, and localized formatting.
(function()
--if not NextPhaseID then
	NextPhaseID = 1;
	PhaseAssignments = {};
--end
local phases = {};
local phasesByReadable, phasesByConstant = {}, {};
Phases = phases;	-- This is global, so that it can be found by Parser!
VALID_PHASES = {}	-- This is global, so that it can be found by Parser!
local defaultStateColors = {
	"FFFF0000",
	"FFFFAAAA",
	"FFAAFFAA",
	"FFAAFFAA",
	"FFAAFFAA",
};
--- A phase definition consumed by the parser's phase registry.
---@class ATTPhaseDefinition
---@field text string|table<string, string> # Display text; a string requires an explicit readable key.
---@field readable? string # Stable key; derived from English text when omitted.
---@field constant? string # Optional exported constant name.
---@field phaseID? ATTPhaseID # Explicit phase ID, otherwise assigned during registration.
---@field state? integer # State selecting the default description color.
---@field color? string # Override for the description color.
---@field description? table<string, string> # Localized descriptions.
---@field lore? table<string, string> # Localized lore.
---@field minimumBuildVersion? integer # Earliest applicable build.
---@field buildVersion? integer # Specific build associated with the phase.
---@field originalTimelines? string[] # Original patch-version strings.
---@field release? integer # Release timestamp.
---@field export? boolean # Whether the phase is exported.
---@field filepath? string # Source file recorded by registration.

--- Release phases require localized text for formatted descriptions and lore.
---@class ATTReleasePhaseDefinition: ATTPhaseDefinition
---@field text ATTLocalizationStringTable # Locale-indexed names, including required English text.

--- Season of Discovery phases require a minimum build version.
---@class ATTSodPhaseDefinition: ATTReleasePhaseDefinition
---@field minimumBuildVersion integer # Minimum build used for flavor conversion.

--- Validates and registers a phase, allocating an ID if necessary.
---@param data? ATTPhaseDefinition # Phase definition, or nil for an invalid request.
---@return ATTPhaseID|nil # Assigned ID, or nil when validation fails.
createPhase = function(data)
	if not data then
		print("INVALID PHASE: You must pass data into the createPhase function.");
	--elseif not data.readable then
	--	print("INVALID PHASE (missing 'readable')", data.readable or (type(data.text) == "table" and data.text.en) or data.text);
	elseif not (data.text and (type(data.text) == "string" or (type(data.text) == "table" and data.text.en))) then
		print("INVALID PHASE", data.readable, data.text);
	else
		if not data.readable then data.readable = data.text.en; end
		if data.constant then
			if phasesByConstant[data.constant] then
				error("ERROR: PHASE CONSTANT " .. data.constant .. " ALREADY ASSIGNED TO " .. phasesByConstant[data.constant].text.en .. ". Please double check that the definition is unique or reuse the same phase.");
			else
				phasesByConstant[data.constant] = data;
			end
		end
		if phasesByReadable[data.readable] then
			--error("ERROR: PHASE READABLE " .. data.readable .. " ALREADY ASSIGNED TO " .. phasesByReadable[data.readable].text.en .. ". Please double check that the definition is unique or reuse the same phase.");
		else
			phasesByReadable[data.readable] = data;
		end

		-- Try to find the phaseID assignment from the readable table.
		local phaseID = data.phaseID or PhaseAssignments[data.readable];
		if not phaseID then
			phaseID = NextPhaseID;
			NextPhaseID = NextPhaseID + 1;
		end
		data.phaseID = phaseID;
		PhaseAssignments[data.readable] = phaseID;
		if phases[phaseID] then
			error("ERROR: PHASE ID " .. phaseID .. " ALREADY ASSIGNED TO " .. phases[phaseID].readable .. ", but attempting to assign to " .. data.readable .. ". Please double check that the phase definitions are different");
			return;
		end
		phases[phaseID] = data;
		VALID_PHASES[#VALID_PHASES + 1] = phaseID
		---@diagnostic disable-next-line: undefined-global
		data.filepath = CurrentSubFileName or CurrentFileName;
		--print("PHASE", phaseID .. ":", data.readable or (type(data.text) == "table" and data.text.en) or data.text);

		-- We want our descriptions to be color coded by state if a color wasn't manually supplied.
		local color = data.color or defaultStateColors[data.state];
		if color then
			local description = data.description;
			if description then
				for key,value in pairs(description) do
					if string.sub(value, 1, 2):lower() ~= "|c" then
						description[key] = "|c" .. color .. value .. "|r";
					end
				end
			end
		end
		local lore = data.lore;
		if lore then
			for key,value in pairs(lore) do
				if string.sub(value, 1, 2):lower() ~= "|c" then
					lore[key] = "|cFFFFAAAA" .. value .. "|r";
				end
			end
		end
		return phaseID;
	end
end
end)();

-- Unobtainable Filters
NEVER_IMPLEMENTED = createPhase({
	readable = "Never Implemented",
	constant = "NEVER_IMPLEMENTED",
	export = true,
	phaseID = 1,
	state = 1,
	text = {
		en = "Never Implemented [NYI]",
		-- de = "",
		es = "Nunca implementado [NYI]",
		mx = "Nunca implementado [NYI]",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Никогда Не Доступны [NYI]",
		cn = "从未实施 [NYI]",
		tw = "從未實裝 [NYI]",
	},
	description = {
		en = "This was never available to players.",
		-- de = "",
		es = "Esto nunca estuvo disponible para los jugadores",
		mx = "Esto nunca estuvo disponible para los jugadores",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Никогда не был доступен игрокам.",
		cn = "此项玩家永远无法获得。",
		tw = "此內容從未對玩家開放。",
	},
});
REMOVED_FROM_GAME = createPhase({
	readable = "Removed From Game",
	constant = "REMOVED_FROM_GAME",
	export = true,
	phaseID = 2,
	state = 1,
	text = {
		en = "Removed From Game",
		-- TODO: de = "",
		es = "Eliminado del juego",
		mx = "Removido del juego",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Убраны Из Игры",
		cn = "从游戏中移除",
		tw = "已從遊戲中移除",
	},
	description = {
		en = "This has been removed from the game.",
		-- de = "",
		es = "Esto ha sido eliminado del juego.",
		mx = "Esto ha sido removido del juego.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Был убран из игры.",
		cn = "此项已从游戏中删除。",
		tw = "此項已從遊戲中刪除。",
	},
});
REAL_MONEY = createPhase({
	readable = "Real Money",
	constant = "REAL_MONEY",
	export = true,
	phaseID = 3,
	state = 3,
	text = {
		en = "Real Money",
		de = "Battle.net-Guthaben",
		es = "Dinero Real",
		mx = "Dinero Real",
		fr = "Porte-monnaie Battle.net",
		it = "Saldo Battle.net",
		ko = "배틀코인",
		pt = "Saldo Battle.net",
		ru = "Кошелек Battle.net",
		cn = "战网点数",
		tw = "真實貨幣",
	},
	description = {
		en = "This Thing is locked behind a paywall which requires Battle.net Balance or Real Money.",
		-- de = "",
		es = "Esta cosa está bloqueada detrás de un muro de pago que requiere saldo de Battle.net o dinero real.",
		mx = "Esta cosa está bloqueada detrás de un muro de pago que requiere saldo de Battle.net o dinero real.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Может быть скрыто за вложением денег, возможно, игровой магазин, другая игра Blizzard и \"Пригласи Друга\".",
		cn = "该物品需要付费解锁，需使用战网余额或真实货币购买。",
		tw = "此內容需使用 Battle.net點數或真實貨幣付費才能解鎖。",
	},
	lore = {
		en = "The act of encouraging the use of real money in any version of the game is widely frowned upon. Participate in this content at your own risk.",
		-- de = "",
		es = "Fomentar el uso de dinero real en cualquier versión del juego está ampliamente mal visto. Participa en este contenido bajo tu propia responsabilidad.",
		mx = "Fomentar el uso de dinero real en cualquier versión del juego está ampliamente mal visto. Participa en este contenido bajo tu propia responsabilidad.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		-- ru = "",
		cn = "在游戏的任何版本中，鼓励使用真实货币的行为均不受认可。参与此类内容需自行承担风险。",
		tw = "在遊戲的任何版本中，鼓勵使用真實貨幣的行為均不受認可。參與此類內容需自行承擔風險。",
	},
});
-- In classic we don't care about the distinction between these two pieces of content.
-- Forever and MoP Classic have a Black Market Auction House which is paid with gold, so it gets its own phase there.
local BLACK_MARKET_IS_REAL_MONEY = false;
-- #if ANYCLASSIC
-- #if NOT FOREVER
-- #if BEFORE MOP
BLACK_MARKET_IS_REAL_MONEY = true;
-- #endif
-- #endif
-- #endif
BLACK_MARKET = BLACK_MARKET_IS_REAL_MONEY and REAL_MONEY or createPhase({
	readable = "Black Market",
	constant = "BLACK_MARKET",
	export = true,
	phaseID = 9,
	state = 3,
	text = {
		en = "Black Market AH [BMAH]",
		de = "Schwarzmarkt-Auktionshaus [BMAH]",
		es = "Casa de subasta del mercado negro [BMAH]",
		mx = "Casa de subasta del mercado negro [BMAH]",
		fr = "Hôtel des ventes au marché noir [BMAH]",
		it = "Casa d'Aste del Mercato Nero [BMAH]",
		ko = "암시장 경매장 [BMAH]",
		pt = "Casa de Leilões do Mercado Negro [BMAH]",
		ru = "Аукцион черного рынка [BMAH]",
		cn = "黑市拍卖行 [BMAH]",
		tw = "黑市拍賣場 [BMAH]",
	},
	description = {
		en = "This item is available on the Black Market Auction House. The original source may have been removed.",
		-- de = "",
		es = "Este artículo está disponible en la Casa de Subastas del Mercado Negro. Es posible que se haya eliminado la fuente original.",
		mx = "Este artículo está disponible en la Casa de Subastas del Mercado Negro. Es posible que se haya eliminado la fuente original.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		-- ru = "",
		cn = "此物品可在黑市拍卖行购买。原始来源可能已被删除。",
		tw = "此物品可在黑市拍賣場購買。原始來源可能已被刪除。",
	},
});
-- #if ANYCLASSIC
TCG = REAL_MONEY;
-- #else
TCG = createPhase({
	readable = "Trading Card Game",
	constant = "TCG",
	export = true,
	phaseID = 10,
	state = 3,
	text = {
		en = "Trading Card Game [TCG]",
		-- de = "",
		es = "Juego de cartas[TCG]",
		mx = "Juego de cartas[TCG]",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Коллекционная карточная игра [TCG]",
		cn = "集换式卡牌游戏 [TCG]",
		tw = "集換式卡牌遊戲 [TCG]",
	},
	description = {
		en = "Originally obtained via a TCG card that is no longer in print, but may still be available via the Black Market, In-Game, or Real Life Auction House.",
		-- de = "",
		es = "Originalmente se obtuvo a través de una tarjeta TCG que ya no se imprime, pero aún puede estar disponible a través del mercado negro, en el juego o en una casa de subastas de la vida real.",
		mx = "Originalmente se obtuvo a través de una tarjeta TCG que ya no se imprime, pero aún puede estar disponible a través del mercado negro, en el juego o en una casa de subastas de la vida real.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Первоначально доступно через карту TCG, которая больше не печатается, но все еще может быть доступна на черном рынке, в игре или на аукционах в реальной жизни.",
		cn = "最初通过不再印刷的 TCG 卡获得，但仍可通过黑市、游戏内或现实中的拍卖行获得。",
		tw = "最初通過不再印刷的 TCG 卡獲得，但仍可通過黑市、遊戲內或現實中的拍賣行獲得。",
	},
});
-- #endif
-- #if NOT FOREVER
TRADING_POST = createPhase({
	readable = "Trading Post",
	constant = "TRADING_POST",
	export = true,
	phaseID = 7,
	state = 3,
	text = {
		-- #if AFTER DF
		en = [[~TRANSMOG_SOURCE_7]],
		-- #else
		en = "Trading Post",
		de = "Handelsposten",
		es = "Puesto comercial",
		mx = "Puesto de venta",
		fr = "Comptoir",
		it = "Emporio",
		ko = "교역소",
		pt = "Posto Comercial",
		ru = "Торговая лавка",
		cn = "商栈",
		tw = "貿易站",
		-- #endif
	},
	description = {
		en = "This Thing is available in the Trading Post.",
		-- de = "",
		es = "Este artículo está disponible en el puesto comercial.",
		mx = "Este artículo está disponible en el puesto de venta",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Эта Штучка доступна в Торговой лавке.",
		cn = "该物品可在商栈购买。",
		tw = "此內容可透過貿易站取得。",
	},
});
-- #endif
ELITE_PVP_REQUIREMENT = createPhase({
	readable = "Elite PvP",
	constant = "ELITE_PVP_REQUIREMENT",
	export = true,
	phaseID = 4,
	state = 2,
	text = {
		en = "PvP Elite/Gladiator",
		-- de = "",
		es = "PvP Elite/Gladiador",
		mx = "PvP Elite/Gladiador",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "ПвП Элита / Гладиатор",
		cn = "PvP 精良/角斗士",
		tw = "PvP 精英／鬥士",
	},
	description = {
		en = "This can no longer be purchased or unlocked as Transmog unless you have the required PvP title or rating, or met that season's ranking cutoff.",
		-- de = "",
		es = "Esto ya no se puede comprar ni desbloquear como transfiguración a menos que tengas el título PvP requerido, la calificación PvP requerida o estés en el porcentaje superior de esa temporada.",
		mx = "Esto ya no se puede comprar ni desbloquear como transfiguración a menos que tengas el título PvP requerido, la calificación PvP requerida o estés en el porcentaje superior de esa temporada.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Это больше нельзя будет купить или получить в коллекцию, если у вас нет необходимого PvP титула или если вы не входили в топ % лучших в этом сезоне.",
		cn = "除非您拥有所需的 PvP 头衔、所需的 PvP 等级或处于该赛季的前 %，否则无法再购买或解锁幻化。",
		tw = "除非你擁有所需的 PvP 頭銜、達到所需的 PvP 積分，或曾達到該賽季的排名門檻，否則無法再購買此內容或解鎖其塑形。",
	},
});
UNLEARNABLE = createPhase({
	readable = "Unlearnable",
	constant = "UNLEARNABLE",
	export = true,
	phaseID = 5,
	state = 2,
	text = {
		en = "Unlearnable",
		-- de = "",
		es = "No aprendible",
		mx = "No aprendible",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Неизучаемые",
		cn = "不可学",
		tw = "不可學",
	},
	description = {
		en = "This cannot be permanently collected, learned or used for transmog.",
		-- de = "",
		es = "Esto no se puede recolectar, aprender ni usar para transfiguración de forma permanente.",
		mx = "Esto no se puede recolectar, aprender ni usar para transfiguración de forma permanente.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Это нельзя собрать, выучить навсегда или использовать для трансмогрификации.",
		cn = "这不能永久收集、学习或用于幻化。",
		tw = "這不能永久收集、學習或用於塑形。",
	},
});
TRAINING = UNLEARNABLE;

-- #if NOT FOREVER
-- TODO: Refactor this to be 'Conditionally Available'. Each thing should toggle based on if the condition is met.
CONDITIONALLY_AVAILABLE = createPhase({
	readable = "Requires Summoning Items",
	phaseID = 6,	-- NOTE: This used to be 11.
	state = 2,
	text = {
		en = "Requires Summoning Items",
		-- de = "",
		es = "Requiere objetos para una invocación",
		mx = "Requiere objetos para una invocación",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Требуются предметы для призыва",
		cn = "需要召唤物品",
		tw = "需要召喚物品",
	},
	description = {
		en = "This is no longer available unless you know someone that has access to the items used to summon the boss.",
		-- de = "",
		es = "Esto ya no está disponible a menos que conozcas a alguien que tenga acceso a los objetos utilizados para invocar al jefe.",
		mx = "Esto ya no está disponible a menos que conozcas a alguien que tenga acceso a los objetos utilizados para invocar al jefe.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Это больше не доступно, если вы не знаете кого-то, у кого есть доступ к предметам, используемым для вызова босса.",
		cn = "除非您认识可以使用用于召唤首领的物品的人，否则这将不再可用。",
		tw = "除非您認識能取得召喚首領所需物品的人，否則此內容已無法取得。",
	},
	lore = {
		en = "Note: Most Summoning Items can be reobtained if you had them in the past by talking to the respective NPC.",
		-- de = "",
		es = "Nota: la mayoría de los objetos de invocación se pueden volver a obtener si los tenías en el pasado hablando con el NPC correspondiente.",
		mx = "Nota: la mayoría de los objetos de invocación se pueden volver a obtener si los tenías en el pasado hablando con el NPC correspondiente.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Примечание: Большинство предметов призыва можно получить повторно, если они у Вас были раньше, поговорив с соответствующим NPC.",
		cn = "注意：如果过去拥有大多数召唤物品，则可以通过与相应的 NPC 交谈来重新获得它们。",
		tw = "注意：只要您過去曾擁有，大多數召喚物品都可透過與對應的 NPC 交談重新取得。",
	},
});

-- TODO: Convert this to a phase eventually, once retail supports phases. (if it ever does, for that matter)
TEMP_MOP_LEGENDARY_CLOAK_PHASE = createPhase({
	readable = "MOP - Ordos - Legendary Cloak",
	phaseID = 38,
	state = 2,
	text = {
		en = "Ordos - Legendary Cloak",
		-- de = "",
		es = "Ordos - Capa legendaria",
		mx = "Ordos - Capa legendaria",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Ордос - Легендарный плащ",
		cn = "斡耳朵斯 - 传奇披风",
		tw = "歐朵斯－傳說披風",
	},
	description = {
		en = "In Retail, accounts that previously completed the original Mists of Pandaria legendary cloak questline or earned the legendary cloak appearances in Mists of Pandaria Remix can access Ordos. Some of his drops are also available from the Black Market Auction House. To buy legendary quest rewards from the Blacktalon Quartermaster, the character must have completed the corresponding quests in the original questline.",
		-- de = "",
		es = "Solo disponible para los jugadores que completaron la cadena de misiones de la Capa legendaria durante Mists of Pandaria, obtuvieron la apariencia de Capa legendaria durante MoP: Remix o mediante la BMAH.",
		mx = "Solo disponible para los jugadores que completaron la cadena de misiones de la Capa legendaria durante Mists of Pandaria, obtuvieron la apariencia de Capa legendaria durante MoP: Remix o mediante la BMAH.",
		-- fr = "",
		-- it = "",
		-- ko = "",
		-- pt = "",
		ru = "Это доступно только игрокам, которые выполнили цепочку квестов «Легендарный плащ» во время Mists of Pandaria или через BMAH.",
		cn = "这仅适用于在《熊猫人之谜》完成传奇披风任务链、《熊猫人之谜：幻境新生》获取成就的玩家或通过黑市拍卖行获取。",
		tw = "在現代版中，曾完成原版《潘達利亞之謎》的傳說披風任務線，或曾在《混搭再造：潘達利亞之謎》取得傳說披風外觀的帳號，皆可挑戰歐朵斯。歐朵斯的部分戰利品也可在黑市拍賣場取得。黑爪軍需官販售的傳說任務獎勵，須由曾完成原版對應任務的角色購買。",
	},
});
-- #endif

-- Classic Phases
-- Retail preprocessing selects the ANYCLASSIC #else text below.
-- Retail only resolves IDs for these release phases, so the text is kept for reference.
local CurrentClassicExpansion;
local defaultDescription = {
	en = "This was not available until %s of %s.",
	de = "Dies war erst %s von %s verfügbar.",
	es = "Esto no estuvo disponible hasta %s de %s.",
	mx = "Esto no estuvo disponible hasta %s de %s.",
	fr = "Ceci n'était pas disponible avant le %s du %s.",
	it = "Questo non era disponibile fino al %s di %s.",
	ko = "%s(%s)까지 사용할 수 없습니다.",
	pt = "Isto não estava disponível até %s de %s.",
	ru = "Это было недоступно до %s из %s.",
	cn = "该功能直到 %s 的 %s 才可用。",
	tw = "此內容自 %s（%s）開放後才可取得。",
};
local defaultLore = {
	en = "If %s of %s is active on your server, simply turn this on.",
	de = "Wenn %s von %s auf Ihrem Server aktiv ist, schalten Sie dies einfach ein.",
	es = "Si %s de %s está activo en su servidor, simplemente actívelo.",
	mx = "Si %s de %s está activo en su servidor, simplemente actívelo.",
	fr = "Si %s de %s est actif sur votre serveur, activez-le simplement.",
	it = "Se %s di %s è attivo sul tuo server, attivalo semplicemente.",
	ko = "%s(%s)이 서버에서 활성화된 경우 이 기능을 켜기만 하면 됩니다.",
	pt = "Se %s de %s estiver ativo no seu servidor, basta ativar esta opção.",
	ru = "Если %s из %s активен на вашем сервере, просто включите это.",
	cn = "如果 %s 中的 %s 在您的服务器上处于活动状态，只需将其打开即可。",
	tw = "如果你的伺服器已開放 %s（%s），請開啟此選項。",
};
--- Formats and registers a release phase for its expansion.
---@param data ATTReleasePhaseDefinition
---@param expansionText ATTLocalizationStringTable
---@return ATTPhaseID|nil
local function registerExpansionPhase(data, expansionText)
	local description = data.description;
	if not description then
		description = {};
		for key,value in pairs(defaultDescription) do
			description[key] = value;
		end
		data.description = description;
	end
	for key,value in pairs(description) do
		description[key] = value:format(data.text[key] or data.text.en, expansionText[key] or expansionText.en);
	end
	local lore = data.lore;
	if not lore then
		lore = {};
		for key,value in pairs(defaultLore) do
			lore[key] = value;
		end
		data.lore = lore;
	end
	for key,value in pairs(lore) do
		lore[key] = value:format(data.text[key] or data.text.en, expansionText[key] or expansionText.en);
	end
	if not data.state then
		data.state = 2;
	end
	if not data.readable then
		data.readable = expansionText.en .. " - " .. data.text.en;
	end
	data.color = "FFAAFFAA";
	--data.export = true;
	return createPhase(data);
end

--- Resolves Classic phase IDs used by the shared Parser helpers.
---@param data ATTReleasePhaseDefinition
---@return ATTPhaseID|nil
local function createClassicPhase(data)
	return data.phaseID;
end
-- #if ANYCLASSIC
-- #if NOT FOREVER
createClassicPhase = function(data)
	return registerExpansionPhase(data, CurrentClassicExpansion.text);
end
-- #endif
-- #endif
--- Converts legacy phase tuples into phase definitions.
---@param phases table<ATTPhaseID, table> # Tuples keyed by phase ID, including text and optional build metadata.
local function convertClassicPhases(phases)
	for phaseID,phaseData in pairs(phases) do
		local data = {
			minimumBuildVersion = phaseData[4],
			buildVersion = phaseData[5],
			phaseID = phaseID,
			text = {
				en = phaseData[3],
			},
		};
		local description = phaseData[2];
		if description then data.description = { en = description }; end
		local lore = phaseData[6];
		if lore then data.lore = { en = lore }; end
		createClassicPhase(data);
	end
end
-- If someone wants to translate this stuff at some point that'd be neat.
--[[
de = "",
es = "",
mx = "",
fr = "",
it = "",
ko = "",
pt = "",
ru = "",
cn = "",
tw = "",
]]--

-- Phases for WoW Classic
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "WoW Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "经典旧世",
		tw = "《魔獸世界》經典版",
		-- #else
		en = "Vanilla",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "经典旧世",
		tw = "香草時代",
		-- #endif
	},
};
PHASE_ONE = createClassicPhase({
	readable = "WoW Classic - Phase 1",
	minimumBuildVersion = 1130100,	-- This will prevent it from being turned off.
	buildVersion = 11301,
	phaseID = 11,
	text = {
		en = "Phase 1",
		-- TODO: de = "",
		es = "Fase 1",
		mx = "Fase 1",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段1",
		tw = "第1階段",
	},
	lore = {
		en = "Included Molten Core and Onyxia's Lair.",
		-- TODO: de = "",
		es = "Incluidos Núcleo de magma y La guarida de Onyxia.",
		mx = "Incluidos Núcleo de magma y La guarida de Onyxia.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含熔火之心和奥妮克希亚的巢穴。",
		tw = "包含熔火之心和奧妮克希亞的巢穴。",
	},
});
PHASE_ONE_DIREMAUL = createClassicPhase({
	readable = "WoW Classic - Dire Maul",
	minimumBuildVersion = 11301,
	buildVersion = 11301,
	phaseID = 1101,
	text = {
		en = "Dire Maul",
		-- TODO: de = "",
		es = "La masacre",
		mx = "La masacre",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "厄运之槌",
		tw = "厄運之槌",
	},
	description = {
		en = "This became available with the %s Phase Release of %s.",
		-- TODO: de = "",
		es = "Esto estuvo disponible con el lanzamiento de la fase %s de %s.",
		mx = "Esto estuvo disponible con el lanzamiento de la fase %s de %s.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这在 %s 的 %s 阶段发布时可用了。",
		tw = "此內容隨 %s 開放（%s）。",
	},
	lore = {
		en = "Included Dire Maul.",
		-- TODO: de = "",
		es = "Incluye La masacre",
		mx = "Incluye La masacre",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含厄运之槌。",
		tw = "包含厄運之槌。",
	},
});
PHASE_TWO = createClassicPhase({
	readable = "WoW Classic - Phase 2",
	minimumBuildVersion = 11301,
	buildVersion = 11302,
	phaseID = 12,
	text = {
		en = "Phase 2",
		-- TODO: de = "",
		es = "Fase 2",
		mx = "Fase 2",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段2",
		tw = "第2階段",
	},
	lore = {
		en = "Included World PvP and PvP Honor Titles.",
		-- TODO: de = "",
		es = "Incluidos JvJ de mundo y titulos de honor JvJ.",
		mx = "Incluidos JvJ de mundo y titulos de honor JvJ.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含世界 PvP 和 PvP 荣誉称号。",
		tw = "包含世界 PvP 和 PvP 榮譽頭銜。",
	},
});
PHASE_THREE = createClassicPhase({
	readable = "WoW Classic - Phase 3",
	minimumBuildVersion = 11301,
	buildVersion = 11303,
	phaseID = 13,
	text = {
		en = "Phase 3",
		-- TODO: de = "",
		es = "Fase 3",
		mx = "Fase 3",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段3",
		tw = "第3階段",
	},
	lore = {
		en = "Included Blackwing Lair and the completion for Thunderfury.",
		-- TODO: de = "",
		es = "Incluidos Guarida de Alanegra y la finalización de Trueno furioso",
		mx = "Incluidos Guarida de Alanegra y la finalización de Trueno furioso",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含黑翼之巢和完成的雷霆之怒。",
		tw = "包含黑翼之巢，並可完成雷霆之怒的取得任務。",
	},
});
PHASE_THREE_DMF_CARDS = PHASE_THREE;
PHASE_THREE_ENCHANTS = PHASE_THREE;
PHASE_THREE_RECIPES = PHASE_THREE;
PHASE_THREE_SILITHUS_EXPEDITION_QUESTS = PHASE_THREE;
PHASE_FOUR = createClassicPhase({
	readable = "WoW Classic - Phase 4",
	minimumBuildVersion = 11301,
	buildVersion = 11304,
	phaseID = 14,
	text = {
		en = "Phase 4",
		-- TODO: de = "",
		es = "Fase 4",
		mx = "Fase 4",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段4",
		tw = "第4階段",
	},
	lore = {
		en = "Included Zul'Gurub and the World Dragons.",
		-- TODO: de = "",
		es = "Incluidos Zul'Gurub y los dragones del mundo.",
		mx = "Incluidos Zul'Gurub y los dragones del mundo.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含祖尔格拉布和世界巨龙。",
		tw = "包含祖爾格拉布和夢魘之龍。",
	},
});
PHASE_FOUR_DARKIRON_RECIPES = PHASE_FOUR;
PHASE_FOUR_SUNKEN_TEMPLE_CLASS_QUESTS = PHASE_FOUR;
PHASE_FIVE = createClassicPhase({
	readable = "WoW Classic - Phase 5",
	minimumBuildVersion = 11301,
	buildVersion = 11305,
	phaseID = 15,
	text = {
		en = "Phase 5",
		-- TODO: de = "",
		es = "Fase 5",
		mx = "Fase 5",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段5",
		tw = "第5階段",
	},
	lore = {
		en = "Included Ahn'Qiraj, which was pre-faced by a unique opening event.",
		-- TODO: de = "",
		es = "Se incluyó Ahn'Qiraj, que fue precedido por un evento de apertura único.",
		mx = "Se incluyó Ahn'Qiraj, que fue precedido por un evento de apertura único.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含安其拉，其前身举办了一场独特的开幕活动。",
		tw = "包含安其拉，開放前有一場獨特的開門活動。",
	},
});
PHASE_FIVE_RECIPES = PHASE_FIVE;
PHASE_FIVE_TIER_ZERO_POINT_FIVE_SETS = PHASE_FIVE;
PHASE_FIVE_SILITHUS_FIELD_DUTY_QUESTS = PHASE_FIVE;
PHASE_FIVE_WAR_EFFORT = createClassicPhase({
	readable = "WoW Classic - AQ War Effort",
	minimumBuildVersion = 11301,
	phaseID = 1501,
	text = {
		en = "AQ War Effort",
		-- TODO: de = "",
		es = "Esfuerzo de guerra de AQ",
		mx = "Esfuerzo de guerra de AQ",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "安其拉战争活动",
		tw = "安其拉抗戰準備",
	},
	description = {
		en = "This was only available during the Ahn'Qiraj War Effort.",
		-- TODO: de = "",
		es = "Esto solo estuvo disponible durante el esfuerzo de guerra de Ahn'Qiraj.",
		mx = "Esto solo estuvo disponible durante el esfuerzo de guerra de Ahn'Qiraj.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅在安其拉战争期间可用。",
		tw = "此內容僅在安其拉抗戰準備期間開放。",
	},
	lore = {
		en = "If the War Effort has been completed on your server, simply turn this off.",
		-- TODO: de = "",
		es = "Si el esfuerzo de guerra se ha completado en tu servidor, simplemente desactiva esta opción.",
		mx = "Si el esfuerzo de guerra se ha completado en tu servidor, simplemente desactiva esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上的战争行动已经完成，只需将其关闭即可。",
		tw = "如果你所在的伺服器已完成安其拉抗戰準備，請關閉此選項。",
	},
});
PHASE_FIVE_GONG = createClassicPhase({
	readable = "WoW Classic - Gates Unopened",
	minimumBuildVersion = 11301,
	phaseID = 1502,
	text = {
		en = "Bang a Gong!",
		-- TODO: de = "",
		es = "Puertas cerradas",
		mx = "Puertas cerradas",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "大门未开启",
		tw = "敲響甲蟲之鑼！",
	},
	description = {
		en = "This quest and its mount reward remained available until 10 hours after the gong was first rung on your realm.",
		-- TODO: de = "",
		es = "Esto solo estuvo disponible hasta que los Señores Escarabajo de tu servidor tocaron el gong.",
		mx = "Esto solo estuvo disponible hasta que los Señores Escarabajo de tu servidor tocaron el gong.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这项功能仅在你们服务器上的圣甲虫领主敲响战锣之前有效。",
		tw = "這項任務及其坐騎獎勵會開放至你的伺服器首次敲響甲蟲之鑼後十小時。",
	},
	lore = {
		en = "If the Ten-Hour War has ended on your realm, turn this off.",
		-- TODO: de = "",
		es = "Si se han abierto las Puertas de Ahn'Qiraj en tu servidor, simplemente desactiva esto.",
		mx = "Si se han abierto las Puertas de Ahn'Qiraj en tu servidor, simplemente desactiva esto.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上已开启安其拉之门，只需将其关闭即可。",
		tw = "如果十小時戰爭已在你的伺服器上結束，請關閉此選項。",
	},
});
PHASE_FIVE_WAR = createClassicPhase({
	readable = "WoW Classic - 10-Hour War",
	minimumBuildVersion = 11301,
	phaseID = 1503,
	text = {
		en = "10-Hour War",
		-- TODO: de = "",
		es = "Guerra de 10 horas",
		mx = "Guerra de 10 horas",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "10小时战争",
		tw = "十小時戰爭",
	},
	description = {
		en = "This was only available during the 10 Hour War after the Scarab Lord(s) bang the gong.",
		-- TODO: de = "",
		es = "Esto solo estaba disponible durante la Guerra de las 10 horas después de que el/los Señor(es) Escarabajo(s) tocaran el gong.",
		mx = "Esto solo estaba disponible durante la Guerra de las 10 horas después de que el/los Señor(es) Escarabajo(s) tocaran el gong.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅在十小时战争期间，圣甲虫领主敲响战锣后方可获得。",
		tw = "此內容僅在聖甲蟲領主敲響甲蟲之鑼後的十小時戰爭期間開放。",
	},
	lore = {
		en = "If the Ten-Hour War has ended on your realm, turn this off.",
		-- TODO: de = "",
		es = "Si se han abierto las Puertas de Ahn'Qiraj en tu servidor, simplemente desactiva esto.",
		mx = "Si se han abierto las Puertas de Ahn'Qiraj en tu servidor, simplemente desactiva esto.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上已开启安其拉之门，只需将其关闭即可。",
		tw = "如果十小時戰爭已在你的伺服器上結束，請關閉此選項。",
	},
});
PHASE_FIVE_CATCH_UP = createClassicPhase({
	readable = "WoW Classic - Catch-Up",
	minimumBuildVersion = 11301,
	buildVersion = 11306,
	phaseID = 1504,
	text = {
		en = "Catch-Up",
		-- TODO: de = "",
		es = "Ponerse al día",
		mx = "Ponerse al día",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "追赶",
		tw = "追趕裝備",
	},
	description = {
		en = "This became available near the end of Phase 5 in order to provide Catch-Up Nature Resist gear for those still working on AQ40.",
		-- TODO: de = "",
		es = "Esto estuvo disponible cerca del final de la Fase 5 para proporcionar equipo de resistencia a la naturaleza para aquellos que todavía estaban trabajando en AQ40.",
		mx = "Esto estuvo disponible cerca del final de la Fase 5 para proporcionar equipo de resistencia a la naturaleza para aquellos que todavía estaban trabajando en AQ40.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这在第五阶段末期推出，目的是为仍在挑战安其拉神殿（AQ40）的玩家提供追赶自然抗性装备。",
		tw = "這批自然抗性裝備於第5階段末期推出，供仍在挑戰安其拉神廟（AQ40）的玩家追趕進度。",
	},
	lore = {
		en = "If the Catch-Up Gear is available, simply turn this on.",
		-- TODO: de = "",
		es = "Si el equipo de ponerse al día está disponible, simplemente actívelo",
		mx = "Si el equipo de ponerse al día está disponible, simplemente actívelo",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果追赶模式可用，只需将其打开即可。",
		tw = "如果追趕裝備已開放，請開啟此選項。",
	},
});
PHASE_SIX = createClassicPhase({
	readable = "WoW Classic - Phase 6",
	minimumBuildVersion = 11301,
	buildVersion = 11306,
	phaseID = 16,
	text = {
		en = "Phase 6",
		-- TODO: de = "",
		es = "Fase 6",
		mx = "Fase 6",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段6",
		tw = "第6階段",
	},
	lore = {
		en = "Included Naxxramas, which was heralded by the Scourge Invasion.",
		-- TODO: de = "",
		es = "Se Incluyó Naxxramas, que fue anunciado por la Invasión de la Plaga.",
		mx = "Se Incluyó Naxxramas, que fue anunciado por la Invasión de la Plaga.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含纳克萨玛斯，它以天灾入侵为标志。",
		tw = "包含納克薩瑪斯，天譴軍團入侵為其開放揭開序幕。",
	},
});
PHASE_SIX_CLASS_BOOKS = PHASE_SIX;
PHASE_SIX_SCOURGE_INVASION = createClassicPhase({
	readable = "WoW Classic - Scourge Invasion",
	minimumBuildVersion = 11301,
	phaseID = 1601,
	text = {
		en = "Scourge Invasion",
		-- TODO: de = "",
		es = "Invasión de la Plaga",
		mx = "Invasión de la Plaga",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天灾入侵",
		tw = "天譴軍團入侵",
	},
	description = {
		en = "This was only available during the Scourge Invasion.",
		-- TODO: de = "",
		es = "Esto solo estaba disponible durante la Invasión de la Plaga.",
		mx = "Esto solo estaba disponible durante la Invasión de la Plaga.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅在天灾入侵期间可用。",
		tw = "此內容僅在天譴軍團入侵期間開放。",
	},
	lore = {
		en = "If the Scourge Invasion has ended on your server, simply turn this off.",
		-- TODO: de = "",
		es = "Si la invasión de la Plaga ha finalizado en tu servidor, simplemente desactiva esta opción.",
		mx = "Si la invasión de la Plaga ha finalizado en tu servidor, simplemente desactiva esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上的天灾入侵已经结束，只需关闭此功能即可。",
		tw = "如果天譴軍團入侵已在你的伺服器上結束，請關閉此選項。",
	},
});
PHASE_SIX_SILITHYST = createClassicPhase({
	readable = "WoW Classic - Silithyst",
	minimumBuildVersion = 11301,
	buildVersion = 11306,
	phaseID = 1602,
	text = {
		en = "Silithyst",
		-- TODO: de = "",
		es = "Silitista",
		mx = "Silitista",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "水晶尘",
		tw = "希利塞斯紅塵",
	},
	description = {
		en = "This was only available during the Silithyst Must Flow World PVP Event.",
		-- TODO: de = "",
		es = "Esto solo estuvo disponible durante el evento JcJ de mundo El silitista debe fluir.",
		mx = "Esto solo estuvo disponible durante el evento JcJ de mundo El silitista debe fluir.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅在“水晶尘必须流动”世界 PVP 活动期间可用。",
		tw = "此內容僅在爭奪希利塞斯紅塵的世界 PvP 活動期間開放。",
	},
	lore = {
		en = "If the World PVP Event is available, simply turn this on.",
		-- TODO: de = "",
		es = "Si el evento JcJ de mundo está disponible, simplemente actívelo.",
		mx = "Si el evento JcJ de mundo está disponible, simplemente actívelo.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果世界 PVP 活动可用，只需将其开启即可。",
		tw = "如果世界 PvP 活動已開放，請開啟此選項。",
	},
});
PHASE_SIX_CLASSICERA = createClassicPhase({
	readable = "WoW Classic - Classic Era",
	minimumBuildVersion = 11301,
	buildVersion = 11307,
	phaseID = 1603,
	text = {
		en = "Classic Era",
		-- TODO: de = "",
		es = "Era Clásica",
		mx = "Era Clásica",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "经典时代",
		tw = "經典時期",
	},
	description = {
		en = "This was only available after the start of Classic Era.",
		-- TODO: de = "",
		es = "Esto solo estuvo disponible después del inicio de la Era Clásica.",
		mx = "Esto solo estuvo disponible después del inicio de la Era Clásica.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅在经典时代开始后才可用。",
		tw = "此內容自經典時期開始後才開放。",
	},
	lore = {
		en = "If the Classic Era has begun, simply turn this on.",
		-- TODO: de = "",
		es = "Si la Era Clásica ha comenzado, simplemente active esto.",
		mx = "Si la Era Clásica ha comenzado, simplemente active esto.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果经典时代已经开始，只需打开这个开关即可。",
		tw = "如果經典時期已開始，請開啟此選項。",
	},
});

CurrentClassicExpansion = {
	text = {
		en = "Season of Mastery",
		-- TODO: de = "",
		es = "Temporada de maestría",
		mx = "Temporada de maestría",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赛季服",
		tw = "大師賽季",
	},
};
SOM_PHASE_ONE = createClassicPhase({
	readable = "Season of Mastery - Phase 1",
	minimumBuildVersion = 11301,
	phaseID = 1604,
	text = {
		en = "Season of Mastery",
		-- TODO: de = "",
		es = "Temporada de maestría",
		mx = "Temporada de maestría",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赛季服",
		tw = "大師賽季",
	},
	description = {
		en = "This was only available during Season of Mastery.",
		-- TODO: de = "",
		es = "Esto solo estuvo disponible durante la Temporada de maestría.",
		mx = "Esto solo estuvo disponible durante la Temporada de maestría.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅在赛季服期间可用。",
		tw = "此內容僅在大師賽季期間開放。",
	},
	lore = {
		en = "If Season of Mastery is active on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la Temporada de Maestría está activa en tu servidor, simplemente actíva esto.",
		mx = "Si la Temporada de Maestría está activa en tu servidor, simplemente actíva esto.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器已启用赛季，只需开启此选项即可。",
		tw = "如果你的伺服器正在進行大師賽季，請開啟此選項。",
	},
});

CurrentClassicExpansion = {
	text = {
		en = "Season of Discovery",
		-- TODO: de = "",
		-- TODO: es = "",
		mx = "Temporada de descubrimiento",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "探索赛季",
		tw = "探索賽季",
	},
};
--- Adjusts a Season of Discovery phase for the active flavor and delegates registration.
---@param data ATTSodPhaseDefinition # Phase including its minimum build.
---@return ATTPhaseID|nil # Registered or existing ID; nil when unavailable.
local function createClassicPhaseForSOD(data)
	-- #if NOT SEASON_OF_DISCOVERY
	-- If for some reason the du-*ehem* "smartest individuals" at Blizzard decide to copy this bloat to other versions, you'll want to remove this if statement and then burst into raging tears. Godspeed.  - Crieve
	data.minimumBuildVersion = data.minimumBuildVersion * 1000;
	data.buildVersion = nil;
	-- #endif
	return createClassicPhase(data);
end
SOD_PHASE_ONE = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 1",
	minimumBuildVersion = 11500,
	buildVersion = 11500,
	phaseID = 1605,
	text = {
		en = "Season of Discovery",
		-- TODO: de = "",
		es = "Temporada del descubrimiento",
		mx = "Temporada de descubrimiento",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "探索赛季",
		tw = "探索賽季",
	},
	description = {
		en = "This was not available until Phase 1 of Season of Discovery.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta la Fase 1 de la Temporada del Descubrimiento.",
		mx = "Esto no estuvo disponible hasta la Fase 1 de la Temporada de Descubrimiento.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "直到探索季第一阶段才推出此功能。",
		tw = "此內容自探索賽季第1階段起開放。",
	},
	lore = {
		en = "Included the Blackfathom Deeps raid, Ashenvale World PvP, and had a level cap of 25.",
		-- TODO: de = "",
		es = "Incluye la banda Cavernas de Brazanegra, el JvJ del mundo de Vallefresno y tenía un límite de nivel de 25.",
		mx = "Incluye la banda Cavernas de Brazanegra, el JvJ del mundo de Vallefresno y tenía un límite de nivel de 25.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含黑石深渊团队副本、灰谷世界 PvP，等级上限为25级。",
		tw = "包含黑澗深淵團隊副本和梣谷世界 PvP，等級上限為 25 級。",
	},
});
SOD_PHASE_TWO = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 2",
	minimumBuildVersion = 11500,
	buildVersion = 11501,
	phaseID = 1606,
	text = {
		en = "Phase 2",
		-- TODO: de = "",
		es = "Fase 2",
		mx = "Fase 2",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段2",
		tw = "第2階段",
	},
	lore = {
		en = "Included the Gnomeregan raid, Stranglethorn Vale World PvP, and raised the level cap to 40.",
		-- TODO: de = "",
		es = "Incluye la banda Gnomeregan, el JvJ del mundo de Vega de tuercespina, y aumento el limite de nivel a 40.",
		mx = "Incluye la banda Gnomeregan, el JvJ del mundo de Vega de Tuercespina, y aumento el limite de nivel a 40.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "新增了诺莫瑞根团队副本、荆棘谷世界 PvP，并将等级上限提升至40级。",
		tw = "包含諾姆瑞根團隊副本和荊棘谷世界 PvP，並將等級上限提升至 40 級。",
	},
});
SOD_PHASE_THREE = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 3",
	minimumBuildVersion = 11500,
	buildVersion = 11502,
	phaseID = 1607,
	text = {
		en = "Phase 3",
		-- TODO: de = "",
		es = "Fase 3",
		mx = "Fase 3",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段3",
		tw = "第3階段",
	},
	lore = {
		en = "Included the Sunken Temple raid and raised the level cap to 50.",
		-- TODO: de = "",
		es = "Incluye la banda Templo sumergido y aumento el limite de nivel a 50.",
		mx = "Incluye la banda Templo sumergido y aumento el limite de nivel a 50.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "新增了沉没的神庙副本，并将等级上限提升至50级。",
		tw = "包含沉沒的神廟團隊副本，並將等級上限提升至 50 級。",
	},
});
SOD_PHASE_FOUR = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 4",
	minimumBuildVersion = 11500,
	buildVersion = 11503,
	phaseID = 1608,
	text = {
		en = "Phase 4",
		-- TODO: de = "",
		es = "Fase 4",
		mx = "Fase 4",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段4",
		tw = "第4階段",
	},
	lore = {
		en = "Included Molten Core, Onyxia's Lair, Demon Fall Canyon, the Storm Cliffs, the Tainted Scar, and raised the level cap to 60.",
		-- TODO: de = "",
		es = "Incluye Núcleo de magma, La guarida de Onyxia, Barranco del Demonio, Acantilados Tormentosos, Escara Impía, y aumento el limite de nivel a 60.",
		mx = "Incluye Núcleo de magma, La guarida de Onyxia, Barranco del Demonio, Acantilados de la Tormenta, Escara Impía, y aumento el limite de nivel a 60.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "新增了熔火之心、奥妮克希亚的巢穴、屠魔峡谷、风暴悬崖和腐烂之痕，并将等级上限提升至60级。",
		tw = "包含熔火之心、奧妮克希亞的巢穴、屠魔峽谷、暴風崖和腐爛之痕，並將等級上限提升至 60 級。",
	},
});
SOD_PHASE_FIVE = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 5",
	minimumBuildVersion = 11500,
	buildVersion = 11504,
	phaseID = 1609,
	text = {
		en = "Phase 5",
		-- TODO: de = "",
		es = "Fase 5",
		mx = "Fase 5",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段5",
		tw = "第5階段",
	},
	lore = {
		en = "Included Blackwing Lair, Zul'Gurub, and the new Crystal Vale raid.",
		-- TODO: de = "",
		es = "Incluye Guarida de Alanegra, Zul'Gurub, y la nueva banda Vega de Cristal.",
		mx = "Incluye Guarida de Alanegra, Zul'Gurub, y la nueva banda La Vega de Cristal.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括黑翼之巢、祖尔格拉布和新的水晶谷团队副本。",
		tw = "包含黑翼之巢、祖爾格拉布和新的水晶谷團隊副本。",
	},
});
SOD_PHASE_SIX = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 6",
	minimumBuildVersion = 11500,
	buildVersion = 11505,
	phaseID = 1610,
	text = {
		en = "Phase 6",
		-- TODO: de = "",
		es = "Fase 6",
		mx = "Fase 6",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段6",
		tw = "第6階段",
	},
	lore = {
		en = "Included Ahn'Qiraj, and the new Nightmare Grove raid",
		-- TODO: de = "",
		es = "Incluye Ahn'Qiraj, y la nueva banda Arboleda de la Pesadilla",
		mx = "Incluye Ahn'Qiraj, y la nueva banda Arboleda de la Pesadillas",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括安其拉和新的梦魇林地团队副本",
		tw = "包含安其拉和新的夢魘林地團隊副本。",
	},
});
SOD_PHASE_SEVEN = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 7",
	minimumBuildVersion = 11500,
	buildVersion = 11506,
	phaseID = 1611,
	text = {
		en = "Phase 7",
		-- TODO: de = "",
		es = "Fase 7",
		mx = "Fase 7",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段7",
		tw = "第7階段",
	},
	lore = {
		en = "Included Naxxramas, and the new Karazhan Crypts dungeon",
		-- TODO: de = "",
		es = "Incluye Naxxramas, y la nueva mazmorra Las Criptas de Karazhan",
		mx = "Incluye Naxxramas, y el nuevo calabozo Las Criptas de Karazhan",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括纳克萨玛斯和新的卡拉赞地牢地下城",
		tw = "包含納克薩瑪斯和新的卡拉贊墓穴地城。",
	},
});
SOD_PHASE_EIGHT = createClassicPhaseForSOD({
	readable = "Season of Discovery - Phase 8",
	minimumBuildVersion = 11500,
	buildVersion = 11507,
	phaseID = 1612,
	text = {
		en = "Phase 8",
		-- TODO: de = "",
		es = "Fase 8",
		mx = "Fase 8",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段8",
		tw = "第8階段",
	},
	lore = {
		en = "Included the Scarlet Enclave raid, new outdoor and profession content in New Avalon, and a new Legendary weapon questline.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含血色领地团队副本、新阿瓦隆的全新户外与专业技能内容，以及全新的传说武器任务线。",
		tw = "包含血色領區團隊副本、新亞法隆的全新戶外與專業技能內容和全新的傳說武器任務線。",
	},
});
-- #if SEASON_OF_DISCOVERY
PHASE_SIX_CLASSICERA = SOD_PHASE_ONE;	-- Chronoboons were available right away.

-- Phase 3 Updates
PHASE_FOUR_SUNKEN_TEMPLE_CLASS_QUESTS = SOD_PHASE_THREE;	-- Sunken Temple Class Quests came out with Phase 3 of SOD.

-- Phase 4 Updates
PHASE_ONE_DIREMAUL = SOD_PHASE_FOUR;	-- Dire Maul actually came out with Phase 4 of SOD.
PHASE_TWO = SOD_PHASE_FOUR;	-- Azuregos, Lord Kazzak, and PVP Battlegrounds were immediately available with Phase 4 of SOD.
PHASE_THREE_ENCHANTS = SOD_PHASE_FOUR;	-- A number of these actually came out with Phase 4 of SOD. (CRIEVE NOTE: Not actually sure since I can't check the AH for these...)
PHASE_THREE_RECIPES = SOD_PHASE_FOUR;	-- A number of these actually came out with Phase 4 of SOD.
PHASE_FOUR_DARKIRON_RECIPES = SOD_PHASE_FOUR;	-- A number of these actually came out with Phase 4 of SOD.
PHASE_FIVE_RECIPES = SOD_PHASE_FOUR;	-- A number of these actually came out with Phase 4 of SOD.
PHASE_FIVE_TIER_ZERO_POINT_FIVE_SETS = SOD_PHASE_FOUR;	-- T0.5 Sets actually came out with Phase 4 of SOD.
PHASE_SIX_CLASS_BOOKS = SOD_PHASE_FOUR;	-- A number of these actually came out with Phase 4 of SOD.
PHASE_SIX_SILITHYST = SOD_PHASE_FOUR;	-- The Silithyst Quests actually came out with Phase 4 of SOD.
PHASE_FIVE_SILITHUS_FIELD_DUTY_QUESTS = SOD_PHASE_FOUR;

-- Phase 5 Updates
PHASE_THREE = SOD_PHASE_FIVE;	-- Blackwing Lair came out with Phase 5 of SOD.
PHASE_THREE_DMF_CARDS = SOD_PHASE_FIVE;	-- TODO: Confirm this.
PHASE_THREE_ENCHANTS = SOD_PHASE_FIVE;	-- TODO: Confirm this.
PHASE_THREE_RECIPES = SOD_PHASE_FIVE;	-- TODO: Confirm this.
PHASE_THREE_SILITHUS_EXPEDITION_QUESTS = SOD_PHASE_FIVE;	-- TODO: Confirm this. CRIEVE NOTE: On SOD Phase 4, none of these quests were available.
PHASE_FOUR = SOD_PHASE_FIVE;	-- Zul'Gurub came out with Phase 5 of SOD.
PHASE_FOUR_DARKIRON_RECIPES = SOD_PHASE_FIVE;	-- TODO: Confirm this.

-- Phase 6 Updates
PHASE_FIVE = SOD_PHASE_SIX;	-- TODO: Confirm this.
PHASE_FIVE_RECIPES = SOD_PHASE_SIX;	-- TODO: Confirm this.
PHASE_FIVE_TIER_ZERO_POINT_FIVE_SETS = SOD_PHASE_SIX;	-- TODO: Confirm this.
PHASE_FIVE_SILITHUS_FIELD_DUTY_QUESTS = SOD_PHASE_SIX;	-- TODO: Confirm this.
PHASE_FIVE_WAR_EFFORT = SOD_PHASE_SIX;	-- TODO: Confirm this.
PHASE_FIVE_GONG = SOD_PHASE_SIX;	-- TODO: Confirm this.
PHASE_FIVE_WAR = SOD_PHASE_SIX;	-- TODO: Confirm this.
PHASE_FIVE_CATCH_UP = SOD_PHASE_SIX;	-- TODO: Confirm this.

-- Phase 7 Updates
PHASE_SIX = SOD_PHASE_SEVEN;	-- TODO: Confirm this.
PHASE_SIX_CLASS_BOOKS = SOD_PHASE_SEVEN;	-- TODO: Confirm this.
PHASE_SIX_SCOURGE_INVASION = SOD_PHASE_SEVEN;
PHASE_SIX_SILITHYST = SOD_PHASE_SEVEN;	-- TODO: Confirm this.
-- #endif


-- TBC Classic Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "Burning Crusade Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "燃烧的远征",
		tw = "《燃燒的遠征》經典版",
		-- #else
		en = "The Burning Crusade",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "燃烧的远征",
		tw = "燃燒的遠征",
		-- #endif
	},
};
TBC_PHASE_ONE = createClassicPhase({
	readable = "TBC Classic - Phase 1",
	minimumBuildVersion = 20501,
--	buildVersion = 20501,	-- TBC Classic 2020-2021
	buildVersion = 20505,	-- TBC anniversary 2026-2027
	phaseID = 17,
	text = {
		en = "Phase 1",
		de = "Phase 1",
		es = "Fase 1",
		mx = "Fase 1",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段1",
		tw = "第1階段",
	},
	lore = {
		en = "Included Karazhan, Magtheridon's Lair, and Gruul's Lair.",
		-- TODO: de = "",
		es = "Incluye Karazhan, Guarida de Magtheridon y la Guarida de Gruul.",
		mx = "Incluye Karazhan, Guarida de Magtheridon y la Guarida de Gruul.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括卡拉赞、玛瑟里顿巢穴和格鲁尔的巢穴。",
		tw = "包含卡拉贊、瑪瑟里頓的巢穴和戈魯爾之巢。",
	},
});
TBC_PHASE_ONE_DARKPORTAL = createClassicPhase({
	readable = "TBC Classic - Dark Portal Opens",
	minimumBuildVersion = 20501,
-- #if BEFORE 2.5.6
--	buildVersion = 20501,	-- TBC Classic 2020-2021
	buildVersion = 20505,	-- TBC anniversary 2026-2027
-- #endif
	phaseID = 1701,
	text = {
		en = "Dark Portal Opens",
		-- TODO: de = "",
		es = "Apertura del portal oscuro",
		mx = "Apertura del portal oscuro",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "黑暗之门开启",
		tw = "黑暗之門的開啟",
	},
	description = {
		en = "This was only available during the Opening of the Dark Portal event before the launch of TBC.",
		-- TODO: de = "",
		es = "Esto solo estuvo disponible durante el evento Apertura del Portal Oscuro antes del lanzamiento de TBC.",
		mx = "Esto solo estuvo disponible durante el evento Apertura del Portal Oscuro antes del lanzamiento de TBC.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅在《燃烧的远征》上线前的黑暗之门开启活动期间可用。",
		tw = "此內容僅在《燃燒的遠征》推出前的「黑暗之門的開啟」活動期間開放。",
	},
	lore = {
		en = "If the Dark Portal has been opened on your server, simply turn this off.",
		-- TODO: de = "",
		es = "Si se ha abierto el Portal Oscuro en tu servidor, simplemente desactíva esto.",
		mx = "Si se ha abierto el Portal Oscuro en tu servidor, simplemente desactíva esto.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上已开启黑暗之门，只需将其关闭即可。",
		tw = "如果你的伺服器上已開啟黑暗之門，請關閉此選項。",
	},
});
TBC_PHASE_TWO = createClassicPhase({
	readable = "TBC Classic - Phase 2",
	minimumBuildVersion = 20501,
--	buildVersion = 20502,	-- TBC Classic 2020-2021
	buildVersion = 20505,	-- TBC anniversary 2026-2027
	phaseID = 18,
	text = {
		en = "Phase 2",
		-- TODO: de = "",
		es = "Fase 2",
		mx = "Fase 2",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段2",
		tw = "第2階段",
	},
	lore = {
		en = "Included Serpentshrine Cavern, Tempest Keep: The Eye, and Swift Druid Flight Forms.",
		-- TODO: de = "",
		es = "Incluye Caverna Santuario Serpiente, El castillo de la tempestad: El ojo, y la forma de vuelo rápido del druida.",
		mx = "Incluye Caverna Santuario Serpiente, El castillo de la tempestad: El ojo, y la forma de vuelo rápido del druida.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含毒蛇神殿洞穴、风暴要塞：眼睛和迅捷德鲁伊飞行形态。",
		tw = "包含毒蛇神殿洞穴、風暴要塞之眼和德魯伊的迅捷飛行形態。",
	},
});
TBC_PHASE_TWO_OGRILA = createClassicPhase({
	readable = "TBC Classic - Ogri'la",
	minimumBuildVersion = 20501,
--	buildVersion = 20502,	-- TBC Classic 2020-2021
	buildVersion = 20505,	-- TBC anniversary 2026-2027
	phaseID = 1801,
	text = {
		en = "Ogri'la",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "奥格瑞拉",
		tw = "歐格利拉",
	},
	description = {
		en = "This became available with the Ogri'la Faction during TBC Classic.",
		-- TODO: de = "",
		es = "Esto se volvió disponible con la Facción Ogri'la durante TBC Classic.",
		mx = "Esto se volvió disponible con la Facción Ogri'la durante TBC Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在 TBC 经典版中，加入奥格瑞拉阵营后即可获得此功能。",
		tw = "此內容在《燃燒的遠征》經典版期間隨歐格利拉陣營開放。",
	},
	lore = {
		en = "If the Ogri'la Faction is available on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la facción Ogri'la está disponible en tu servidor, simplemente activa esta opción.",
		mx = "Si la facción Ogri'la está disponible en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上有奥格瑞拉阵营，只需开启此选项即可。",
		tw = "如果你的伺服器已開放歐格利拉陣營，請開啟此選項。",
	},
});
TBC_PHASE_TWO_SKYGUARD = createClassicPhase({
	readable = "TBC Classic - Skyguard",
	minimumBuildVersion = 20501,
--	buildVersion = 20502,	-- TBC Classic 2020-2021
	buildVersion = 20505,	-- TBC anniversary 2026-2027
	phaseID = 1802,
	text = {
		en = "Skyguard",
		-- TODO: de = "",
		es = "Guardia del cielo",
		mx = "Guardia del cielo",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天空卫队",
		tw = "薩塔禦天者",
	},
	description = {
		en = "This became available with the Skyguard Faction during TBC Classic.",
		-- TODO: de = "",
		es = "Esto se volvió disponible con la Facción Guardia del cielo durante TBC Classic.",
		mx = "Esto se volvió disponible con la Facción Guardia del cielo durante TBC Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在 TBC 经典版中，天空卫队阵营提供了这项功能。",
		tw = "此內容在《燃燒的遠征》經典版期間隨薩塔禦天者陣營開放。",
	},
	lore = {
		en = "If the Skyguard Faction is available on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la facción Guardia del cielo está disponible en tu servidor, simplemente activa esta opción.",
		mx = "Si la facción Guardia del cielo está disponible en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上有天空卫队阵营，只需将其开启即可。",
		tw = "如果你的伺服器已開放薩塔禦天者陣營，請開啟此選項。",
	},
});
TBC_PHASE_TWO_SWIFTFLIGHTFORM = TBC_PHASE_TWO;
TBC_PHASE_THREE = createClassicPhase({
	readable = "TBC Classic - Phase 3",
	minimumBuildVersion = 20501,
--	buildVersion = 20503,	-- TBC Classic 2020-2021
	buildVersion = 20506,	-- TBC anniversary 2026-2027
	phaseID = 19,
	text = {
		en = "Phase 3",
		-- TODO: de = "",
		es = "Fase 3",
		mx = "Fase 3",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段3",
		tw = "第3階段",
	},
	lore = {
		en = "Included Hyjal Summit and the Black Temple in addition to the vast majority of end game daily / faction content.",
		-- TODO: de = "",
		es = "Incluye la Cima del Hyjal y el Templo Oscuro, además de la gran mayoría del contenido de maximo nivel diario/de facción del juego.",
		mx = "Incluye la Cima del Hyjal y el Templo Oscuro, además de la gran mayoría del contenido de maximo nivel diario/de facción del juego.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "除了绝大多数的终局日常/阵营内容外，还包括海加尔山峰和黑暗神殿。",
		tw = "包含海加爾山之戰、黑暗神廟和絕大多數滿等日常任務及陣營內容。",
	},
});
TBC_PHASE_THREE_NETHERWING = createClassicPhase({
	readable = "TBC Classic - Netherwing",
	minimumBuildVersion = 20501,
--	buildVersion = 20503,	-- TBC Classic 2020-2021
	buildVersion = 20506,	-- TBC anniversary 2026-2027
	phaseID = 1901,
	text = {
		en = "Netherwing",
		-- TODO: de = "",
		es = "Ala abisal",
		mx = "Ala abisal",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "灵翼之龙",
		tw = "虛空之翼",
	},
	description = {
		en = "This became available with the Netherwing Faction during TBC Classic.",
		-- TODO: de = "",
		es = "Esto se volvió disponible con la Facción Ala abisal durante TBC Classic.",
		mx = "Esto se volvió disponible con la Facción Ala abisal durante TBC Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在 TBC 经典版中，加入灵翼之龙阵营后即可获得此功能。",
		tw = "此內容在《燃燒的遠征》經典版期間隨虛空之翼陣營開放。",
	},
	lore = {
		en = "If the Netherwing Faction is available on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la facción Ala abisal está disponible en tu servidor, simplemente activa esta opción.",
		mx = "Si la facción Ala abisal está disponible en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上有灵翼之龙阵营，只需将其开启即可。",
		tw = "如果你的伺服器已開放虛空之翼陣營，請開啟此選項。",
	},
});
TBC_PHASE_THREE_GLAIVEPRIO = createClassicPhase({
	readable = "TBC Classic - Glaive Prio",
	minimumBuildVersion = 20501,
	buildVersion = 30001,
	phaseID = 1902,
	text = {
		en = "Glaive Prio",
		-- TODO: de = "",
		es = "Prioridad de las gujas",
		mx = "Prioridad de las gujas",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "战刃优先",
		tw = "戰刃拾取優先權",
	},
	description = {
		en = "The wielder of this Glaive was prepared!",
		-- TODO: de = "",
		es = "¡El portador de esta guja estaba preparado!",
		mx = "¡El portador de esta guja estaba preparado!",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这把战刃的使用者做好了准备！",
		tw = "戰刃的持有者已經準備好了！",
	},
	lore = {
		en = "Due to the exclusivity of the Warglaives and how prio isn't always given to collectors over sweaties, Crieve decided it was appropriate for now to provide a filter to reduce guild drama.\n\nThis filter will be defaulted on after wrath prepatch.\n\nIf you do actually have Glaive prio, simply turn this on.",
		-- TODO: de = "",
		es = "Debido a la exclusividad de las Gujas de Guerra y a que la prioridad no siempre se otorga a los coleccionistas en lugar de a los sudorosos, Crieve decidió que era apropiado por ahora proporcionar un filtro para reducir el conflicto entre hermandades.\n\nEste filtro se activará por defecto después del pre-parche de Wrath.\n\nSi ya tienes la prioridad de Gujas, simplemente actívala.",
		mx = "Debido a la exclusividad de las Gujas de Guerra y a que la prioridad no siempre se otorga a los coleccionistas en lugar de a los sudorosos, Crieve decidió que era apropiado por ahora proporcionar un filtro para reducir el conflicto entre hermandades.\n\nEste filtro se activará por defecto después del pre-parche de Wrath.\n\nSi ya tienes la prioridad de Gujas, simplemente actívala.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由于埃辛诺斯战刃的独特性，而且在分配时，并不总是优先考虑收藏玩家而非追求高难度玩法的玩家，克里夫觉得目前设置一个筛选机制来减少公会内部矛盾是恰当的。\n\n这个筛选机制在巫妖王之怒前夕补丁上线后将默认开启。\n\n如果你确实拥有战刃优先权，只需打开此功能即可。",
		tw = "埃辛諾斯戰刃稀有，公會分配戰利品時也可能優先考量團隊進度。為了減少公會內的紛爭，Crieve 加入了這個篩選選項。\n\n《巫妖王之怒》前夕更新後，此選項將預設開啟。\n\n如果你有戰刃的拾取優先權，請開啟此選項。",
	},
});
TBC_PHASE_FOUR = createClassicPhase({
	readable = "TBC Classic - Phase 4",
	minimumBuildVersion = 20501,
--	buildVersion = 20504,	-- TBC Classic 2020-2021
	buildVersion = 20506,	-- TBC anniversary 2026-2027
	phaseID = 20,
	text = {
		en = "Phase 4",
		-- TODO: de = "",
		es = "Fase 4",
		mx = "Fase 4",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段4",
		tw = "第4階段",
	},
	lore = {
		en = "Included Zul'Aman.",
		-- TODO: de = "",
		es = "Incluye Zul'Aman.",
		mx = "Incluye Zul'Aman.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含祖阿曼。",
		tw = "包含祖阿曼。",
	},
});
TBC_PHASE_FIVE = createClassicPhase({
	readable = "TBC Classic - Phase 5",
	minimumBuildVersion = 20501,
--	buildVersion = 20504,	-- TBC Classic 2020-2021
	buildVersion = 20508,	-- TBC Classic 2026-2027
	phaseID = 21,
	text = {
		en = "Phase 5",
		-- TODO: de = "",
		es = "Fase 5",
		mx = "Fase 5",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段5",
		tw = "第5階段",
	},
	lore = {
		en = "Included Sunwell Plateau and the Isle of Quel'Danas daily content.",
		-- TODO: de = "",
		es = "Incluye la Meseta del fuente del Sol y contenido diario de la Isla de Quel'Danas.",
		mx = "Incluye la Meseta del fuente del Sol y contenido diario de la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含太阳之井高地和奎尔丹纳斯岛的日常内容。",
		tw = "包含太陽之井高地和奎爾達納斯之島的日常任務。",
	},
});
TBC_PHASE_FIVE_OFFENSIVE_PHASE_ONE = TBC_PHASE_FIVE;
TBC_PHASE_FIVE_OFFENSIVE_PHASE_TWO = createClassicPhase({
	readable = "TBC Classic - Sanctum",
	minimumBuildVersion = 20501,
	buildVersion = 30400,
	phaseID = 2101,
	text = {
		en = "Sanctum",
		-- TODO: de = "",
		es = "Santuario",
		mx = "Santuario",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "圣殿",
		tw = "日境聖所",
	},
	description = {
		en = "This became available after the Shattered Sun Offensive retook the Sanctum on the Isle of Quel'Danas.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta que se completó el Santuario en la Isla de Quel'Danas.",
		mx = "Esto no estuvo disponible hasta que se completó el Santuario en la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "直到奎尔丹纳斯岛上的圣殿建成后，此项才可用。",
		tw = "此內容在破碎之日進攻部隊奪回奎爾達納斯之島的日境聖所後才開放。",
	},
	lore = {
		en = "If the Shattered Sun Offensive has retaken the Sanctum and begun retaking the Armory and setting up the Portal on your realm, turn this on.",
		-- TODO: de = "",
		es = "Si la Ofensiva Sol Devastado ya ha desbloqueado el Santuario y ha comenzado a trabajar en la Armería y el Portal en tu servidor, simplemente activa esta opción.",
		mx = "Si la Ofensiva Sol Devastado ya ha desbloqueado el Santuario y ha comenzado a trabajar en la Armería y el Portal en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果破碎残阳已经解锁了圣殿，并且已经开始在您的服务器上建造军械库和传送门，只需开启此功能即可。",
		tw = "如果破碎之日進攻部隊已在你的伺服器奪回日境聖所，並開始奪回日境軍械庫和架設傳送門，請開啟此選項。",
	},
});
TBC_PHASE_FIVE_OFFENSIVE_PHASE_TWO_B = createClassicPhase({
	readable = "TBC Classic - Portal",
	minimumBuildVersion = 20501,
	buildVersion = 30400,
	phaseID = 2102,
	text = {
		en = "Portal",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "传送门",
		tw = "傳送門",
	},
	description = {
		en = "This was not available until the Portal on the Isle of Quel'Danas was completed.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta que se completó el Portal en la Isla de Quel'Danas.",
		mx = "Esto no estuvo disponible hasta que se completó el Portal en la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "直到奎尔丹纳斯岛上的传送门建成后，此项才可用。",
		tw = "此內容在奎爾達納斯之島的傳送門完成後才開放。",
	},
	lore = {
		en = "If the Shattered Sun Offensive has already unlocked the Portal on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la Ofensiva Sol Devastado ya ha desbloqueado el Portal en tu servidor, simplemente activa esta opción.",
		mx = "Si la Ofensiva Sol Devastado ya ha desbloqueado el Portal en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果破碎残阳已经解锁了服务器上的传送门，只需开启此功能即可。",
		tw = "如果破碎之日進攻部隊已在你的伺服器解鎖傳送門，請開啟此選項。",
	},
});
TBC_PHASE_FIVE_OFFENSIVE_PHASE_THREE = createClassicPhase({
	readable = "TBC Classic - Armory",
	minimumBuildVersion = 20501,
	buildVersion = 30400,
	phaseID = 2103,
	text = {
		en = "Armory",
		-- TODO: de = "",
		es = "Armería",
		mx = "Armería",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "军械库",
		tw = "日境軍械庫",
	},
	description = {
		en = "This became available after the Shattered Sun Offensive retook the Armory on the Isle of Quel'Danas.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta que se completó la armería en la Isla de Quel'Danas.",
		mx = "Esto no estuvo disponible hasta que se completó la armería en la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn ="直到奎尔丹纳斯岛上的军械库建成后，此项才可用。",
		tw = "此內容在破碎之日進攻部隊奪回奎爾達納斯之島的日境軍械庫後才開放。",
	},
	lore = {
		en = "If the Shattered Sun Offensive has retaken the Armory and begun retaking the Harbor and building the Anvil on your realm, turn this on.",
		-- TODO: de = "",
		es = "Si la Ofensiva Sol Devastado ya ha desbloqueado la armería en tu servidor, simplemente activa esta opción.",
		mx = "Si la Ofensiva Sol Devastado ya ha desbloqueado la armería en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果破碎残阳已经解锁了军械库，并且已经开始在您的服务器上建造港口和铁砧，只需开启此功能即可。",
		tw = "如果破碎之日進攻部隊已在你的伺服器奪回日境軍械庫，並開始奪回日境港和打造鐵砧，請開啟此選項。",
	},
});
TBC_PHASE_FIVE_OFFENSIVE_PHASE_THREE_B = createClassicPhase({
	readable = "TBC Classic - Anvil",
	minimumBuildVersion = 20501,
	buildVersion = 30400,
	phaseID = 2104,
	text = {
		en = "Anvil",
		-- TODO: de = "",
		es = "Yunque",
		mx = "Yunque",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "铁砧",
		tw = "鐵砧",
	},
	description = {
		en = "This was not available until the Anvil on the Isle of Quel'Danas was completed.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta que se completó el yunque en la Isla de Quel'Danas.",
		mx = "Esto no estuvo disponible hasta que se completó el yunque en la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "直到奎尔丹纳斯岛上的铁砧建成后，此项才可用。",
		tw = "此內容在奎爾達納斯之島的鐵砧完成後才開放。",
	},
	lore = {
		en = "If the Shattered Sun Offensive has already unlocked the Anvil on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la Ofensiva Sol Devastado ya ha desbloqueado el yunque en tu servidor, simplemente activa esta opción.",
		mx = "Si la Ofensiva Sol Devastado ya ha desbloqueado el yunque en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果您的服务器上破碎残阳已经解锁了铁砧，只需开启此功能即可。",
		tw = "如果破碎之日進攻部隊已在你的伺服器解鎖鐵砧，請開啟此選項。",
	},
});
TBC_PHASE_FIVE_OFFENSIVE_PHASE_FOUR = createClassicPhase({
	readable = "TBC Classic - Harbor",
	minimumBuildVersion = 20501,
	buildVersion = 30400,
	phaseID = 2105,
	text = {
		en = "Harbor",
		-- TODO: de = "",
		es = "Puerto",
		mx = "Puerto",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "港口",
		tw = "日境港",
	},
	description = {
		en = "This became available after the Shattered Sun Offensive retook the Harbor on the Isle of Quel'Danas.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta que se completó el puerto en la Isla de Quel'Danas.",
		mx = "Esto no estuvo disponible hasta que se completó el puerto en la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "直到奎尔丹纳斯岛港口建成后，此项才可用。",
		tw = "此內容在破碎之日進攻部隊奪回奎爾達納斯之島的日境港後才開放。",
	},
	lore = {
		en = "If the Shattered Sun Offensive has already unlocked the Harbor and has begun working on the Alch Lab and Monument on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la Ofensiva Sol Devastado ya ha desbloqueado el puerto en tu servidor, simplemente activa esta opción.",
		mx = "Si la Ofensiva Sol Devastado ya ha desbloqueado el puerto en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果在你的服务器上，破碎残阳攻势已经解锁了港口，并且已经开始对炼金实验室和纪念碑开展相关工作，那就直接把这个打开。",
		tw = "如果破碎之日進攻部隊已在你的伺服器解鎖日境港，並開始建造鍊金實驗室和紀念碑，請開啟此選項。",
	},
});
TBC_PHASE_FIVE_OFFENSIVE_PHASE_FOUR_B = createClassicPhase({
	readable = "TBC Classic - Monument",
	minimumBuildVersion = 20501,
	buildVersion = 30400,
	phaseID = 2106,
	text = {
		en = "Monument",
		-- TODO: de = "",
		es = "Monumento",
		mx = "Monumento",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "纪念碑",
		tw = "紀念碑",
	},
	description = {
		en = "This was not available until the Monument on the Isle of Quel'Danas was completed.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta que se completó el monumento en la Isla de Quel'Danas.",
		mx = "Esto no estuvo disponible hasta que se completó el monumento en la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "直到奎尔丹纳斯岛的纪念碑建成，此项才可用。",
		tw = "此內容在奎爾達納斯之島的紀念碑完成後才開放。",
	},
	lore = {
		en = "If the Shattered Sun Offensive has already unlocked the Monument on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la Ofensiva Sol Devastado ya ha desbloqueado el monumento en tu servidor, simplemente activa esta opción.",
		mx = "Si la Ofensiva Sol Devastado ya ha desbloqueado el monumento en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果在你的服务器上，破碎残阳攻势已解锁该纪念碑，直接开启此项即可。",
		tw = "如果破碎之日進攻部隊已在你的伺服器解鎖紀念碑，請開啟此選項。",
	},
});
TBC_PHASE_FIVE_OFFENSIVE_PHASE_FOUR_C = createClassicPhase({
	readable = "TBC Classic - Alch Lab",
	minimumBuildVersion = 20501,
	buildVersion = 30400,
	phaseID = 2107,
	text = {
		en = "Alch Lab",
		-- TODO: de = "",
		es = "Laboratorio de alquimia",
		mx = "Laboratorio de alquimia",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "炼金实验室",
		tw = "鍊金實驗室",
	},
	description = {
		en = "This was not available until the Alch Lab on the Isle of Quel'Danas was completed.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta que se completó el laboratorio de alquimia en la Isla de Quel'Danas.",
		mx = "Esto no estuvo disponible hasta que se completó el laboratorio de alquimia en la Isla de Quel'Danas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "直到奎尔丹纳斯岛的炼金实验室建成，此项才可用。",
		tw = "此內容在奎爾達納斯之島的鍊金實驗室完成後才開放。",
	},
	lore = {
		en = "If the Shattered Sun Offensive has already unlocked the Alch Lab on your server, simply turn this on.",
		-- TODO: de = "",
		es = "Si la Ofensiva Sol Devastado ya ha desbloqueado el laboratorio de alquimia en tu servidor, simplemente activa esta opción.",
		mx = "Si la Ofensiva Sol Devastado ya ha desbloqueado el laboratorio de alquimia en tu servidor, simplemente activa esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果在你的服务器上，破碎残阳攻势已经解锁了炼金实验室，直接打开此项。",
		tw = "如果破碎之日進攻部隊已在你的伺服器解鎖鍊金實驗室，請開啟此選項。",
	},
});
TBC_PHASE_FIVE_SCOURGE_INVASION = createClassicPhase({
	readable = "TBC Classic - Scourge Invasion",
	minimumBuildVersion = 20501,
	phaseID = 2108,
	text = {
		en = "Scourge Invasion",
		-- TODO: de = "",
		es = "Invasión de la Plaga",
		mx = "Invasión de la Plaga",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天灾入侵",
		tw = "天譴軍團入侵",
	},
	description = {
		en = "This was only available during the Scourge Invasion.",
		-- TODO: de = "",
		es = "Esto sólo estaba disponible durante la Invasión de la Plaga.",
		mx = "Esto sólo estaba disponible durante la Invasión de la Plaga.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在天灾入侵期间，此项才可用。",
		tw = "此內容僅在天譴軍團入侵期間開放。",
	},
	lore = {
		en = "If the Scourge Invasion has ended on your server, simply turn this off.",
		-- TODO: de = "",
		es = "Si la Invasión de la Plaga ha terminado en tu servidor, simplemente desactiva esta opción.",
		mx = "Si la Invasión de la Plaga ha terminado en tu servidor, simplemente desactiva esta opción.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果在你的服务器上天灾入侵已经结束，直接关闭此项。",
		tw = "如果天譴軍團入侵已在你的伺服器上結束，請關閉此選項。",
	},
});

-- Wrath Classic Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "Wrath Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "巫妖王之怒",
		tw = "《巫妖王之怒》經典版",
		-- #else
		en = "Wrath of the Lich King",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "巫妖王之怒",
		tw = "巫妖王之怒",
		-- #endif
	},
};
WRATH_PHASE_ONE = createClassicPhase({
	readable = "Wrath Classic - Phase 1",
	minimumBuildVersion = 30400,
	buildVersion = 30400,
	phaseID = 30,
	text = {
		en = "Phase 1",
		-- TODO: de = "",
		es = "Fase 1",
		mx = "Fase 1",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段1",
		tw = "第1階段",
	},
	lore = {
		en = "Included Naxxramas, Obsidian Sanctum, and Eye of Eternity.",
		-- TODO: de = "",
		es = "Incluye Naxxramas, Sagrario obsidiana, y El ojo de la eternidad.",
		mx = "Incluye Naxxramas, Sagrario obsidiana, y El ojo de la eternidad.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含纳克萨玛斯、黑曜石圣殿和永恒之眼。",
		tw = "包含納克薩瑪斯、黑曜聖所和永恆之眼。",
	},
});
WRATH_PHASE_ONE_REALM_FIRST = createClassicPhase({
	readable = "Wrath Classic - Realm First",
	minimumBuildVersion = 30400,
	phaseID = 3001,
	text = {
		en = "Realm First",
		-- TODO: de = "",
		es = "Primero del reino",
		mx = "Primero del reino",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "服务器第一",
		tw = "伺服器第一",
	},
	description = {
		en = "Only players who took part in their realm's first defeat of Kel'Thuzad in 25-player Naxxramas could earn this achievement.",
		-- TODO: de = "",
		es = "¡Esto solo estaba disponible para el primer jugador que hiciera la acción en tu reino!",
		mx = "¡Esto solo estaba disponible para el primer jugador que hiciera la acción en tu reino!",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这仅对您服务器上首个完成此事的玩家可用！",
		tw = "只有在納克薩瑪斯 25 人模式中參與伺服器首殺科爾蘇加德的玩家，才能取得這項成就。",
	},
	lore = {
		en = "But if you were realm first, good for you.",
		-- TODO: de = "",
		es = "Pero si fuiste el primero en el reino, bien por ti.",
		mx = "Pero si fuiste el primero en el reino, bien por ti.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "但要是你是服务器第一个做到的，那你可真厉害。",
		tw = "不過，如果你拿下了伺服器第一，恭喜你。",
	},
});
WRATH_PHASE_TWO = createClassicPhase({
	readable = "Wrath Classic - Phase 2",
	minimumBuildVersion = 30400,
	buildVersion = 30401,
	phaseID = 31,
	text = {
		en = "Phase 2",
		-- TODO: de = "",
		es = "Fase 2",
		mx = "Fase 2",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段2",
		tw = "第2階段",
	},
	lore = {
		en = "Included Ulduar.",
		-- TODO: de = "",
		es = "Incluye Ulduar.",
		mx = "Incluye Ulduar.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含奥杜尔。",
		tw = "包含奧杜亞。",
	},
});
WRATH_PHASE_TWO_HAMMERPRIO = createClassicPhase({
	readable = "Wrath Classic - Hammer Prio",
	minimumBuildVersion = 20501,
	buildVersion = 40001,
	phaseID = 3101,
	text = {
		en = "Hammer Prio",
		-- TODO: de = "",
		es = "Prioridad del martillo",
		mx = "Prioridad del martillo",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "锤子优先",
		tw = "戰錘拾取優先權",
	},
	description = {
		en = "The wielder of this Hammer was on time!",
		-- TODO: de = "",
		es = "¡El portador de este martillo llegó a tiempo!",
		mx = "¡El portador de este martillo llegó a tiempo!",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "持有这把锤子的人很准时！",
		tw = "這把戰錘的持有者準時到場了！",
	},
	lore = {
		en = "Due to the exclusivity of the Hammer and how prio isn't always given to collectors over sweaties, Crieve decided it was appropriate for now to provide a filter to reduce guild drama.\n\nThis filter will be defaulted on after cata prepatch.\n\nIf you do actually have Hammer prio, simply turn this on.",
		-- TODO: de = "",
		es = "Debido a la exclusividad del Martillo y a que la prioridad no siempre se otorga a los coleccionistas en lugar de a los que sudan, Crieve decidió que era apropiado por ahora proporcionar un filtro para reducir el drama de hermandad.\n\nEste filtro se activará por defecto después del pre-parche de Cataclysm.\n\nSi ya tienes la prioridad del Martillo, simplemente actívala.",
		mx = "Debido a la exclusividad del Martillo y a que la prioridad no siempre se otorga a los coleccionistas en lugar de a los que sudan, Crieve decidió que era apropiado por ahora proporcionar un filtro para reducir el drama de hermandad.\n\nEste filtro se activará por defecto después del pre-parche de Cataclysm.\n\nSi ya tienes la prioridad del Martillo, simplemente actívala.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由于这把锤子的独特性，以及优先级并非总是优先给予收藏者而非热衷竞技者，克里夫决定目前设置一个筛选器来减少公会内的纷争，此举是恰当的。\n\n这个筛选器在《大灾变》预补丁之后将默认开启。\n\n如果你确实拥有这把锤子的优先获取权，直接打开此项即可。",
		tw = "這把戰錘稀有，公會分配戰利品時也可能優先考量團隊進度。為了減少公會內的紛爭，Crieve 加入了這個篩選選項。\n\n《浩劫與重生》前夕更新後，此選項將預設開啟。\n\n如果你有戰錘的拾取優先權，請開啟此選項。",
	},
});
WRATH_PHASE_THREE = createClassicPhase({
	readable = "Wrath Classic - Phase 3",
	minimumBuildVersion = 30400,
	buildVersion = 30402,
	phaseID = 32,
	text = {
		en = "Phase 3",
		-- TODO: de = "",
		es = "Fase 3",
		mx = "Fase 3",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段3",
		tw = "第3階段",
	},
	lore = {
		en = "Included Trial of the Crusader.",
		-- TODO: de = "",
		es = "Incluye la Prueba del cruzado",
		mx = "Incluye la Prueba del cruzado",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含十字军试炼。",
		tw = "包含十字軍試煉。",
	},
});
WRATH_PHASE_FOUR = createClassicPhase({
	readable = "Wrath Classic - Phase 4",
	minimumBuildVersion = 30400,
	buildVersion = 30403,
	phaseID = 33,
	text = {
		en = "Phase 4",
		-- TODO: de = "",
		es = "Fase 4",
		mx = "Fase 4",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段4",
		tw = "第4階段",
	},
	lore = {
		en = "Included Icecrown Citadel.",
		-- TODO: de = "",
		es = "Incluye La ciudadela corona de hielo",
		mx = "Incluye La ciudadela corona de hielo",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含冰冠堡垒。",
		tw = "包含冰冠城塞。",
	},
});
WRATH_PHASE_FOUR_SHADOWMOURNE = createClassicPhase({
	readable = "Wrath Classic - Shadowmourne Prio",
	minimumBuildVersion = 30400,
	buildVersion = 40001,
	phaseID = 3301,
	text = {
		en = "Shadowmourne Prio",
		-- TODO: de = "",
		es = "Prioridad de la Agonía de sombras",
		mx = "Prioridad de la Agonía de sombras",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "影之哀伤优先",
		tw = "影之哀傷拾取優先權",
	},
	description = {
		en = "The wielder of Shadowmournes for all the people that don't have it.",
		-- TODO: de = "",
		es = "El portador de Agonias de sombras para todos los que no la tienen.",
		mx = "El portador de Agonias de sombras para todos los que no la tienen.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "获取影之哀伤者可将其提供给尚未拥有该物品的玩家。",
		tw = "影之哀傷的持有者，替所有還沒有這把武器的人哀傷。",
	},
	lore = {
		en = "Due to the exclusivity of Shadowmourne and how prio isn't always given to collectors over sweaties, Crieve decided it was appropriate for now to provide a filter to reduce guild drama.\n\nThis filter will be defaulted on after cata prepatch.\n\nIf you do actually have Shadowmourne prio, simply turn this on.",
		-- TODO: de = "",
		es = "Debido a la exclusividad de Agonía de Sombras y a que la prioridad no siempre se otorga a los coleccionistas en lugar de a los que sudan, Crieve decidió que era apropiado por ahora proporcionar un filtro para reducir el drama de hermandad.\n\nEste filtro se activará por defecto después del pre-parche de Cataclysm.\n\nSi de hecho tienes la prioridad de Agonía de Sombras, simplemente actívala.",
		mx = "Debido a la exclusividad de Agonía de Sombras y a que la prioridad no siempre se otorga a los coleccionistas en lugar de a los que sudan, Crieve decidió que era apropiado por ahora proporcionar un filtro para reducir el drama de hermandad.\n\nEste filtro se activará por defecto después del pre-parche de Cataclysm.\n\nSi de hecho tienes la prioridad de Agonía de Sombras, simplemente actívala.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由于影之哀伤的唯一性，加上优先级分配时，收藏党并不总能优先于冲进度的玩家，Crieve 认为目前有必要提供一个筛选器，以减少公会内部矛盾。\n\n该筛选器将在大地的裂变前夕版本后默认开启。\n\n如果你确实拥有影之哀伤的拾取优先权，只需将其开启即可。",
		tw = "影之哀傷稀有，公會分配戰利品時也可能優先考量團隊進度。為了減少公會內的紛爭，Crieve 加入了這個篩選選項。\n\n《浩劫與重生》前夕更新後，此選項將預設開啟。\n\n如果你有影之哀傷的拾取優先權，請開啟此選項。",
	},
});
WRATH_PHASE_FOUR_RUBYSANCTUM = createClassicPhase({
	readable = "Wrath Classic - Ruby Sanctum",
	minimumBuildVersion = 30400,
	buildVersion = 30403,
	phaseID = 3302,
	text = {
		en = "Ruby Sanctum",
		-- TODO: de = "",
		es = "Sagrario rubí",
		mx = "Sagrario rubí",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "红玉圣殿",
		tw = "晶紅聖所",
	},
	description = {
		en = "This became available with the release of Ruby Sanctum during Wrath Classic.",
		-- TODO: de = "",
		es = "Esto estuvo disponible con el lanzamiento del Sagrario rubí durante Wrath Classic.",
		mx = "Esto estuvo disponible con el lanzamiento del Sagrario rubí durante Wrath Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这在《巫妖王之怒》怀旧服中的红玉圣殿发布时一同推出。",
		tw = "此內容隨《巫妖王之怒》經典版的晶紅聖所一同開放。",
	},
	lore = {
		en = "Included The Ruby Sanctum.",
		-- TODO: de = "",
		es = "Incluye El sagrario rubí.",
		mx = "Incluye El sagrario rubí.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含红玉圣殿。",
		tw = "包含晶紅聖所。",
	},
});
WRATH_PHASE_FOUR_OPERATION_ZALAZANE = createClassicPhase({
	readable = "Wrath Classic - Operation Zalazane",
	minimumBuildVersion = 30400,
	buildVersion = 30403,
	phaseID = 3303,
	text = {
		en = "Operation Zalazane",
		-- TODO: de = "",
		es = "Operación Zalazane",
		mx = "Operación Zalazane",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "扎拉赞恩行动",
		tw = "行動：諾姆瑞根與札拉贊恩之死",
	},
	description = {
		en = "This became available with the release of Operation Gnomeregan and Zalazane's Fall during Wrath Classic.",
		-- TODO: de = "",
		es = "Esto estuvo disponible con el lanzamiento de Operación Gnomeregan y La Caída de Zalazane durante Wrath Classic.",
		mx = "Esto estuvo disponible con el lanzamiento de Operación Gnomeregan y La Caída de Zalazane durante Wrath Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这在《巫妖王之怒》怀旧服中 “诺莫瑞根行动” 与 “扎拉赞恩的陨落” 发布时推出。",
		tw = "此內容隨《巫妖王之怒》經典版的「行動：諾姆瑞根」與「札拉贊恩之死」一同開放。",
	},
	lore = {
		en = "Included Operation Gnomeregan and Zalazane's Fall",
		-- TODO: de = "",
		es = "Incluye Operación Gnomeregan y La Caída de Zalazane",
		mx = "Incluye Operación Gnomeregan y La Caída de Zalazane",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含诺莫瑞根行动和扎拉赞恩的陨落",
		tw = "包含「行動：諾姆瑞根」和「札拉贊恩之死」。",
	},
});
-- #if NOT FOREVER
WRATH_PHASE_FOUR_ELEMENTAL_INVASION = createClassicPhase({
	readable = "Wrath Classic - Elemental Unrest",
	minimumBuildVersion = 30400,
	buildVersion = 30404,
	phaseID = 3304,
	text = {
		en = "Elemental Unrest",
		-- TODO: de = "",
		es = "Inestabilidad elemental",
		mx = "Inestabilidad elemental",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "元素动乱",
		tw = "元素入侵",	-- TODO: verify it.
	},
	description = {
		-- TODO: de = "",
		es = "Esto estuvo disponible con el lanzamiento del evento Inestabilidad elemental previo al parche Cataclysm durante Wrath Classic.",	-- TODO: Correct event availability for Cataclysm Classic.
		mx = "Esto estuvo disponible con el lanzamiento del evento Inestabilidad elemental previo al parche Cataclysm durante Wrath Classic.",	-- TODO: Correct event availability for Cataclysm Classic.
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这在《巫妖王之怒》怀旧服期间，随着 “元素动乱（大灾变预补丁事件）” 的发布而推出。",	-- TODO: Correct event availability for Cataclysm Classic.
		-- #if ANYCLASSIC
		en = "This content was available during Elemental Unrest, the pre-expansion event for the original Cataclysm. The event did not return in Cataclysm Classic.",
		tw = "此內容於原版《浩劫與重生》推出前的「元素入侵」活動期間開放。《浩劫與重生》經典版未舉辦這項活動。",	-- TODO: verify it.
		-- #else
		en = "This content was available during Elemental Unrest, the pre-expansion event for the original Cataclysm.",
		tw = "此內容於原版《浩劫與重生》推出前的「元素入侵」活動期間開放。",	-- TODO: verify it.
		-- #endif
	},
	lore = {
		en = "The Elemental Unrest Pre-Expansion Event?",
		-- TODO: de = "",
		es = "¿Inestabilidad elemental evento Pre-parche?",
		mx = "¿Inestabilidad elemental evento Pre-Expansion?",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "元素动乱前夕事件？",
		tw = "前夕活動「元素入侵」？",	-- TODO: verify it.
	},
});
-- #endif

-- Cataclysm Classic Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "Cataclysm Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "大地的裂变",
		tw = "《浩劫與重生》經典版",
		-- #else
		en = "Cataclysm",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "大地的裂变",
		tw = "浩劫與重生",
		-- #endif
	},
};
CATA_PHASE_ONE = createClassicPhase({
	readable = "Cataclysm Classic - Phase 1",
	minimumBuildVersion = 40400,
	buildVersion = 40400,
	phaseID = 40,
	text = {
		en = "Phase 1",
		-- TODO: de = "",
		es = "Fase 1",
		mx = "Fase 1",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段1",
		tw = "第1階段",
	},
	lore = {
		en = "Included Bastion of Twilight, Throne of the Four Winds, and Blackwing Descent.",
		-- TODO: de = "",
		es = "Incluye Bastión del Crepúsculo, Trono de los Cuatro Vientos y Descenso de Alanegra.",
		mx = "Incluye Bastión del Crepúsculo, Trono de los Cuatro Vientos y Descenso de Alanegra.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括暮光堡垒、四风王座和黑翼血环。",
		tw = "包含暮光堡壘、四風王座和黑翼陷窟。",
	},
});
CATA_PHASE_RISE_OF_THE_ZANDALARI = createClassicPhase({
	readable = "Cataclysm Classic - Rise of the Zandalari",
	minimumBuildVersion = 40400,
	buildVersion = 40400,	-- ZA/ZG [Per Cata Dev, this phase wasn't a big enough release to justify incrementing the build number]
	phaseID = 4001,
	text = {
		en = "Rise of the Zandalari",
		-- TODO: de = "",
		es = "La Rebelión de los Zandalari",
		mx = "La Rebelión de los Zandalari",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赞达拉的崛起",
		tw = "贊達拉崛起",
	},
	description = {
		en = "This was not available until the Rise of the Zandalari during Cataclysm Classic.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta La Rebelión de los Zandalari durante Cataclysm Classic.",
		mx = "Esto no estuvo disponible hasta La Rebelión de los Zandalari durante Cataclysm Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在《大灾变》经典服“赞达拉的崛起”内容推出之前，这些是无法获取/使用的。 ",
		tw = "此內容自《浩劫與重生》經典版推出「贊達拉崛起」後才開放。",
	},
	lore = {
		en = "Included Zul'Aman and Zul'Gurub Heroic Dungeons.",
		-- TODO: de = "",
		es = "Incluye las mazmorras heroicas Zul'Aman y Zul'Gurub.",
		mx = "Incluye los calabozos heroicos Zul'Aman y Zul'Gurub.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括祖阿曼和祖尔格拉布英雄难度地下城。",
		tw = "包含英雄難度的祖阿曼和祖爾格拉布地城。",
	},
});
CATA_PHASE_ADJUSTED_WORLD_BOSS_LOOT = CATA_PHASE_RISE_OF_THE_ZANDALARI;	-- World Boss Loot was originally blue, they got upgraded to Epic later.
CATA_PHASE_MOLTEN_FRONT = createClassicPhase({
	readable = "Cataclysm Classic - Molten Front",
	minimumBuildVersion = 40400,
	buildVersion = 40400,	-- Molten Front dailies came out before Firelands did during Cata Classic.
	phaseID = 4002,
	text = {
		en = "Molten Front",
		-- TODO: de = "",
		es = "Frente de magma",
		mx = "Frente de magma",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "熔火前线",
		tw = "熔岩前線",
	},
	description = {
		en = "This was not available until the Molten Front became available during Cataclysm Classic.",
		-- TODO: de = "",
		es = "Esto no estaba disponible hasta que el Frente de Magma estuvo disponible durante Cataclysm Classic.",
		mx = "Esto no estaba disponible hasta que el Frente de Magma estuvo disponible durante Cataclysm Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在《大灾变》经典服中，直到熔火前线开放，这个才可用。",
		tw = "此內容自《浩劫與重生》經典版的熔岩前線開放後才可取得。",
	},
	lore = {
		en = "Included the Molten Front Dailies.",
		-- TODO: de = "",
		es = "Incluye las diarias del Frente de magma.",
		mx = "Incluye las diarias del Frente de magma.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含熔火前线日常任务。",
		tw = "包含熔岩前線的日常任務。",
	},
});
CATA_PHASE_RAGE_OF_THE_FIRELANDS = createClassicPhase({
	readable = "Cataclysm Classic - Rage of the Firelands",
	minimumBuildVersion = 40400,
	buildVersion = 40401,
	phaseID = 41,
	text = {
		en = "Rage of the Firelands",
		-- TODO: de = "",
		es = "Furia de las Tierras de Fuego",
		mx = "Furia de las Tierras de Fuego",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "火焰的愤怒",
		tw = "怒戰火源之界",
	},
	description = {
		en = "This was not available until the Rage of the Firelands during Cataclysm Classic.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta la Furia de las Tierras de Fuego durante Cataclysm Classic.",
		mx = "Esto no estuvo disponible hasta la Furia de las Tierras de Fuego durante Cataclysm Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在《大灾变》经典服中，直到火焰的愤怒内容上线，这个才可用。",
		tw = "此內容自《浩劫與重生》經典版推出「怒戰火源之界」後才開放。",
	},
	lore = {
		en = "Included Firelands.",
		-- TODO: de = "",
		es = "Incluye Las tierras de fuego",
		mx = "Incluye Las tierras de fuego",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含火源之地。",
		tw = "包含火源之界。",
	},
});
CATA_PHASE_HOUR_OF_TWILIGHT = createClassicPhase({
	readable = "Cataclysm Classic - Hour of Twilight",
	minimumBuildVersion = 40400,
	buildVersion = 40402,
	phaseID = 42,
	text = {
		en = "Hour of Twilight",
		-- TODO: de = "",
		es = "La hora del crepúsculo",
		mx = "La hora del crepúsculo",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "暮光审判",
		tw = "暮光之時",
	},
	description = {
		en = "This was not available until the Hour of Twilight during Cataclysm Classic.",
		-- TODO: de = "",
		es = "Esto no estuvo disponible hasta la Hora del Crepúsculo durante Cataclysm Classic.",
		mx = "Esto no estuvo disponible hasta la Hora del Crepúsculo durante Cataclysm Classic.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在《大灾变》经典服中，直到 “暮光审判”（版本更新）时，这个才可用。",
		tw = "此內容自《浩劫與重生》經典版推出「暮光之時」後才開放。",
	},
	lore = {
		en = "Included Dragon Soul.",
		-- TODO: de = "",
		es = "Incluye El alma del dragón",
		mx = "Incluye El alma del dragón",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含巨龙之魂。",
		tw = "包含巨龍之魂。",
	},
});

-- Mists of Pandaria Classic Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "Mists of Pandaria Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "熊猫人之谜",
		tw = "《潘達利亞之謎》經典版",
		-- #else
		en = "Mists of Pandaria",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "熊猫人之谜",
		tw = "潘達利亞之謎",
		-- #endif
	},
};
MOP_PHASE_ONE = createClassicPhase({
	readable = "Mists Classic - Phase 1",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 50,
	text = {
		en = "Phase 1",
		-- TODO: de = "",
		es = "Fase 1",
		mx = "Fase 1",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "阶段1",
		tw = "第1階段",
	},
	lore = {
		en = "Included Level 85 Theramore's Fall scenario and the updated talent system.",
		-- TODO: de = "",
		es = "Incluido la gesta de la Caída de Theramore de nivel 85 y el sistema de talentos actualizado.",
		mx = "Incluido la gesta de la Caída de Theramore de nivel 85 y el sistema de talentos actualizado.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含85级的塞拉摩的沦陷场景战役以及更新后的天赋系统。",
		tw = "包含 85 級事件「塞拉摩攻防戰」和更新後的天賦系統。",
	},
});
MOP_PHASE_ONE_MOGUSHAN_VAULTS = createClassicPhase({
	readable = "Mogu'shan Vaults",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 5001,
	release = os.time({
		year=2025,
		month=7,
		day=31,
	}),
	text = {
		en = "Mogu'shan Vaults",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "魔古山宝库",
		tw = "魔古山寶庫",
	},
	lore = {
		en = "Included Mogu'shan Vaults.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含魔古山宝库。",
		tw = "包含魔古山寶庫。",
	},
});
MOP_PHASE_ONE_CELESTIAL_DUNGEONS_MSV = createClassicPhase({
	readable = "Celestial Dungeons (MSV)",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 5002,
	release = os.time({
		year=2025,
		month=8,
		day=12,
	}),
	text = {
		en = "Celestial Dungeons (MSV)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天神地下城（魔古山宝库）",
		tw = "天尊地城（魔古山寶庫）",
	},
	lore = {
		en = "Included Celestial Dungeons with MSV loot.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含掉落魔古山宝库（MSV）战利品的天神地下城。",
		tw = "包含可取得魔古山寶庫戰利品的天尊地城。",
	},
});
MOP_PHASE_ONE_HEART_OF_FEAR = createClassicPhase({
	readable = "Heart of Fear",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 5003,
	release = os.time({
		year=2025,
		month=8,
		day=21,
	}),
	text = {
		en = "Heart of Fear",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "恐惧之心",
		tw = "恐懼之心",
	},
	lore = {
		en = "Included Heart of Fear.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含恐惧之心。",
		tw = "包含恐懼之心。",
	},
});
MOP_PHASE_ONE_SHA_OF_ANGER_TIER_14 = createClassicPhase({
	readable = "Sha of Anger (Tier Available)",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 5004,
	release = os.time({
		year=2025,
		month=8,
		day=26,
	}),
	text = {
		en = "Sha of Anger (Tier Available)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "怒之煞（套装可获取）",
		tw = "憤怒之煞（可取得套裝）",
	},
	lore = {
		en = "Included Tier 14 Gear from Sha of Anger.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含怒之煞掉落的 T14套装。",
		tw = "包含憤怒之煞掉落的 T14 裝備。",
	},
});
MOP_PHASE_ONE_CELESTIAL_DUNGEONS_HOF = createClassicPhase({
	readable = "Celestial Dungeons (HOF)",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 5005,
	release = os.time({
		year=2025,
		month=9,
		day=2,
	}),
	text = {
		en = "Celestial Dungeons (HOF)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天神地下城（恐惧之心）",
		tw = "天尊地城（恐懼之心）",
	},
	lore = {
		en = "Included Heart of Fear LFR gear for Celestial Dungeons.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含用于天神地下城的恐惧之心随机团队副本装备。",
		tw = "包含可從天尊地城取得的恐懼之心團隊搜尋器難度裝備。",
	},
});
MOP_PHASE_ONE_TERRACE_OF_ENDLESS_SPRINGS = createClassicPhase({
	readable = "Terrace of Endless Springs",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 5006,
	release = os.time({
		year=2025,
		month=9,
		day=4,
	}),
	text = {
		en = "Terrace of Endless Springs",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "永春台",
		tw = "豐泉台",
	},
	lore = {
		en = "Included Terrace of Endless Springs.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含永春台。",
		tw = "包含豐泉台。",
	},
});
MOP_PHASE_ONE_CELESTIAL_DUNGEONS_TOES = createClassicPhase({
	readable = "Celestial Dungeons (ToES)",
	originalTimelines = { "5.0.4" },
	minimumBuildVersion = 50500,
	buildVersion = 50500,
	phaseID = 5007,
	release = os.time({
		year=2025,
		month=9,
		day=16,
	}),
	text = {
		en = "Celestial Dungeons (ToES)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天神地下城（永春台）",
		tw = "天尊地城（豐泉台）",
	},
	lore = {
		en = "Included Terrace of Endless Springs LFR gear for Celestial Dungeons.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含用于天神地下城的永春台随机团队副本装备。",
		tw = "包含可從天尊地城取得的豐泉台團隊搜尋器難度裝備。",
	},
});
MOP_PHASE_LANDFALL = createClassicPhase({
	readable = "Mists Classic - Landfall",
	originalTimelines = { "5.1.0" },
	minimumBuildVersion = 50499,
	buildVersion = 50501,
	phaseID = 51,
	text = {
		en = "Landfall",
		-- TODO: de = "",
		es = "Desembarco",
		mx = "Desembarco",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "夺岛奇兵",
		tw = "火線登陸",
	},
	lore = {
		en = "Includes the Pandaria Campaign quest line in Krasarang Wilds and the Brawler's Guild.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括卡桑琅丛林的潘达利亚战役任务线以及搏击俱乐部。",
		tw = "包含喀撒朗蠻荒的潘達利亞戰役任務線和鬥陣俱樂部。",
	},
});
MOP_PHASE_RISE_OF_THE_THUNDER_KING = createClassicPhase({
	readable = "Mists Classic - Rise of the Thunder King",
	originalTimelines = { "5.2.0" },
	minimumBuildVersion = 50500,
	buildVersion = 50503,
	phaseID = 52,
	text = {
		en = "Rise of the Thunder King",
		-- TODO: de = "",
		es = "El Rey del Trueno",
		mx = "El Rey del Trueno",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "雷神再临",
		tw = "雷王再臨",
	},
	lore = {
		en = "Included Throne of Thunder, the Isle of Giants, and the Isle of Thunder.",
		-- TODO: de = "",
		es = "Incluye el Trono del Trueno, la Isla de los Gigantes y la Isla del Trueno.",
		mx = "Incluye el Trono del Trueno, la Isla de los Gigantes y la Isla del Trueno.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包括雷电王座、巨兽岛和雷神岛。",
		tw = "包含雷霆王座、巨獸島和雷王島。",
	},
});
MOP_PHASE_RISE_OF_THE_THUNDER_KING_CELESTIAL_DUNGEONS = createClassicPhase({
	readable = "Celestial Dungeons (ToT)",
	originalTimelines = { "5.2.0" },
	minimumBuildVersion = 50500,
	buildVersion = 50503,
	phaseID = 5201,
	release = os.time({
		year=2025,
		month=12,
		day=17,
	}),
	text = {
		en = "Celestial Dungeons (ToT)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天神地下城（雷电王座）",
		tw = "天尊地城（雷霆王座）",
	},
	lore = {
		en = "Included Throne of Thunder LFR gear for Celestial Dungeons.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含适用于天神地下城的雷电王座随机团队难度装备。",
		tw = "包含可從天尊地城取得的雷霆王座團隊搜尋器難度裝備。",
	},
});
MOP_PHASE_ESCALATION = createClassicPhase({
	readable = "Mists Classic - Escalation",
	originalTimelines = { "5.3.0" },
	minimumBuildVersion = 50500,
	buildVersion = 50503,
	phaseID = 53,
	text = {
		en = "Escalation",
		-- TODO: de = "",
		es = "Intensificación del Conflicto",
		mx = "Intensificación del Conflicto",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "绝地反击",
		tw = "一觸即發",
	},
	lore = {
		en = "Included new scenarios, Heroic Scenarios, and the Battlefield: Barrens outdoor event.",
		-- TODO: de = "",
		es = "Incluia gestas heroicas, Campo de batalla: Gesta Los Baldíos, Cañón del Céfiro y la arena La cima del Tigre.",
		mx = "Incluia gestas heroicas, Campo de batalla: Gesta Los Baldíos, Cañón del Céfiro y la arena La cima del Tigre.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含英雄场景战役、战场：贫瘠之地场景战役、深风峡谷以及虎踞峰竞技场。",
		tw = "包含新事件、英雄事件和戶外活動「戰場：貧瘠之地」。",
	},
});
MOP_PHASE_SIEGE_OF_ORGRIMMAR = createClassicPhase({
	readable = "Mists Classic - Siege of Orgrimmar",
	originalTimelines = { "5.4.0" },
	minimumBuildVersion = 50500,
	buildVersion = 50504,
	phaseID = 54,
	text = {
		en = "Siege of Orgrimmar",
		-- TODO: de = "",
		es = "Asedio de Orgrimmar",
		mx = "Asedio de Orgrimmar",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "决战奥格瑞玛",
		tw = "圍攻奧格瑪",
	},
	lore = {
		en = "Included Siege of Orgrimmar and the Timeless Isle.",
		-- TODO: de = "",
		es = "Incluye Asedio de Orgrimmar y la Isla intemporal.",
		mx = "Incluye Asedio de Orgrimmar y la Isla intemporal.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含围攻奥格瑞玛和永恒岛。",
		tw = "包含圍攻奧格瑪和永恆之島。",
	},
});
MOP_PHASE_SIEGE_OF_ORGRIMMAR_CELESTIAL_DUNGEONS = createClassicPhase({
	readable = "Celestial Dungeons (SoO)",
	originalTimelines = { "5.4.0" },
	minimumBuildVersion = 50500,
	buildVersion = 50504,
	phaseID = 5401,
	release = os.time({
		year=2026,
		month=6,
		day=16,
	}),
	text = {
		en = "Celestial Dungeons (SoO)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "天神地下城（围攻奥格瑞玛）",
		tw = "天尊地城（圍攻奧格瑪）",
	},
	lore = {
		en = "Included Siege of Orgrimmar LFR gear for Celestial Dungeons.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含用于天神地下城的围攻奥格瑞玛随机团队副本装备。",
		tw = "包含可從天尊地城取得的圍攻奧格瑪團隊搜尋器難度裝備。",
	},
});

-- Warlords of Draenor Classic Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "WOD Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "德拉诺之王",
		tw = "《德拉諾之霸》經典版",	-- TODO: verify it.
		-- #else
		en = "Warlords of Draenor",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "德拉诺之王",
		tw = "德拉諾之霸",
		-- #endif
	},
};
WOD_PHASE_ONE = 60;
WOD_PHASE_TWO = 61;
WOD_PHASE_THREE = 62;


-- Legion Classic Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "Legion Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "军团再临",
		tw = "《軍臨天下》經典版",	-- TODO: verify it.
		-- #else
		en = "Legion",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "军团再临",
		tw = "軍臨天下",
		-- #endif
	},
};
LEGION_PHASE_ONE = 70;
LEGION_PHASE_TWO = 71;
LEGION_PHASE_THREE = 72;


-- Battle for Azeroth Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "BFA Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "争霸艾泽拉斯",
		tw = "《決戰艾澤拉斯》經典版",	-- TODO: verify it.
		-- #else
		en = "Battle for Azeroth",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "争霸艾泽拉斯",
		tw = "決戰艾澤拉斯",
		-- #endif
	},
};
BFA_PHASE_ONE = 80;
BFA_PHASE_TWO = 81;
BFA_PHASE_THREE = 82;


-- Shadowlands Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "Shadowlands Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "暗影国度",
		tw = "《暗影之境》經典版",	-- TODO: verify it.
		-- #else
		en = "Shadowlands",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "暗影国度",
		tw = "暗影之境",
		-- #endif
	},
};
SL_PHASE_ONE = 90;
SL_PHASE_TWO = 91;
SL_PHASE_THREE = 92;


-- Dragonflight Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "Dragonflight Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "巨龙时代",
		tw = "《巨龍崛起》經典版",	-- TODO: verify it.
		-- #else
		en = "Dragonflight",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "巨龙时代",
		tw = "巨龍崛起",
		-- #endif
	},
};
DF_PHASE_ONE = 100;
DF_PHASE_TWO = 101;
DF_PHASE_THREE = 102;


-- The War Within Phases
CurrentClassicExpansion = {
	text = {
		-- #if ANYCLASSIC
		en = "TWW Classic",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "地心之战",
		tw = "《地心之戰》經典版",	-- TODO: verify it.
		-- #else
		en = "The War Within",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "地心之战",
		tw = "地心之戰",
		-- #endif
	},
};
TWW_PHASE_ONE = 110;
TWW_PHASE_TWO = 111;
TWW_PHASE_THREE = 112;

-- Done defining Phases for Classic


-- #if FOREVER
-- Defining Phases for Forever
local foreverExpansion = {
	text = {
		en = "Forever",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "无限",
		tw = "永恆",
	},
	lore = {
		en = "Forever is a new flavor for World of Warcraft that takes place in a new world called Azeroth Forever. It features new zones, dungeons, raids, and a new storyline that continues the story of the original game.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "无限是《魔兽世界》的一个新版本，发生在名为“Azeroth Forever”的新世界中。它包含了新的区域、地下城、团本和一个新的故事情节，延续了原版游戏的故事。",
		tw = "永恆是《魔獸世界》的一個新版本，發生在名為“Azeroth Forever”的新世界中。它包含新的區域、地下城、團隊副本和一個新的故事情節，延續了原版遊戲的故事。",
	},
};
FOREVER_PHASE_ONE = registerExpansionPhase({
	readable = "Forever beta - Phase 1",
	originalTimelines = { "1.60.1" },
	minimumBuildVersion = 16001,
	buildVersion = 16001,
	phaseID = 600,
	text = {
		en = "beta - Phase 1",
		-- TODO: de = "",
		es = "beta - Fase 1",
		mx = "beta - Fase 1",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "封測阶段1",
		tw = "封測第1階段",
	},
	lore = {
		en = "WOW:Forever Beta content 1, available up to level 20.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "《魔兽世界：无限》Beta测试内容1，开放至20级。",
		tw = "《魔獸世界：永恆》Beta測試內容1，開放至20級。",
	},
}, foreverExpansion.text);
FOREVER_PHASE_TWO = registerExpansionPhase({
	readable = "Forever beta - Phase 2",
	originalTimelines = { "1.60.1" },
	minimumBuildVersion = 16001,
	buildVersion = 16001,
	phaseID = 601,
	text = {
		en = "beta - Phase 2",
		-- TODO: de = "",
		es = "beta - Fase 2",
		mx = "beta - Fase 2",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "封測阶段2",
		tw = "封測第2階段",
	},
	lore = {
		en = "WOW:Forever Beta content 2, available up to level 30.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "《魔兽世界：无限》Beta测试内容2，开放至30级。",
		tw = "《魔獸世界：永恆》Beta測試內容2，開放至30級。",
	},
}, foreverExpansion.text);
-- Done defining Phases for Forever
-- #endif
