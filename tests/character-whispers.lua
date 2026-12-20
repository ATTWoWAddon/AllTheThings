-- Account whisper transport integration tests.
-- Run from the repository root: lua5.1 tests/character-whispers.lua [repository-root]
--
-- Test architecture:
-- Account Management supplies the production transport, check/ACK/event handlers,
-- and linked-character popup, queue, progress, and cancellation callbacks loaded here.
-- Probe handlers expose reassembled payloads and queued replies to assertions.
-- Each fixture has fresh characters, linked senders, messages, and queues.
-- Regional names can be enabled or disabled on Forever.
-- Mock chat and Battle.net APIs record calls; window rebuilds are counted and
-- popup confirmations run immediately. A fixed clock and manually resumed
-- coroutine control the production scheduler without a WoW client.
--
-- Scenarios send messages, deliver chunks/ACKs through production event
-- handlers, and inspect queue data before updating or cancelling it.
-- Assertions cover complete native names, unchanged logical links, progress,
-- first-sync accented names without cached identity, sender filtering, numeric
-- Battle.net keys, and message-size boundaries.
-- PASS means all assertions in that scenario completed in the mocked environment;
-- an assertion or error stops the run. No messages are sent over the network.

--- Client behavior selected by the isolated transport fixture.
---@alias ATTWhisperTestMode "forever"|"retail"|"classic"

--- Values discarded by the fixture's print and debug-output mocks.
---@alias ATTWhisperTestPrintedValue string|number|boolean|nil|ATTNameTestCharacter

--- Low-level message method stored with a chunk queue.
---@alias ATTWhisperTestTransportMethod fun(target: ATTAccountTransportKey, message: string)

--- Message sender that accepts an optional queue label and text or command list.
---@alias ATTWhisperTestSender fun(target: ATTAccountTransportKey, detail: string?, message: string|string[])

--- One reply produced by a dispatched incoming command.
---@class ATTWhisperTestResponse
---@field detail string # Label displayed while the reply is queued.
---@field msg string # Encoded command text to send back to the sender.

--- Incoming command callback; the empty owner is used only by rejected-event tests.
---@alias ATTWhisperTestMessageHandler fun(owner: ATTWhisperTestWindow|{}, sender: ATTAccountTransportKey, content: string[], responses: ATTWhisperTestResponse[]): boolean?

--- Captured call to the native addon whisper API.
---@class ATTWhisperTestAddonMessage
---@field prefix string # Registered addon-message prefix.
---@field message string # Encoded payload passed to the native API.
---@field channel string # Addon chat channel; accepted sends use WHISPER.
---@field target string # Native full name or Retail/Classic name-realm recipient.

--- Captured call to the native Battle.net game-data API.
---@class ATTWhisperTestBattleNetMessage
---@field target number # Numeric Battle.net game-account ID.
---@field prefix string # Registered addon-message prefix.
---@field message string # Encoded payload passed to the native API.

--- One pending outgoing payload split into numbered chunks.
---@class ATTWhisperTestSendChunks
---@field method ATTWhisperTestTransportMethod # Native whisper or Battle.net send mock.
---@field target ATTAccountTransportKey # Exact key shared by sending and ACK lookup.
---@field chunks string[] # Ordered payload fragments.
---@field detail string # Queue label, with Unknown used when no label was supplied.
---@field cooldown number # Fixture-clock time at which the next send is allowed.
---@field acks table<integer, boolean> # Acknowledged chunk indices.
---@field uid integer # Identifier assigned to this outgoing chunk sequence.

--- One incoming sequence, including slots not yet received.
---@class ATTWhisperTestReceiveChunks
---@field chunks table<integer, string> # Received fragments keyed by chunk index.
---@field count integer # Total fragment count declared by the sender.

--- Replies waiting to pass through the normal send/chunk path.
---@class ATTWhisperTestQueuedResponses
---@field method ATTWhisperTestSender # Transport-specific message sender.
---@field target ATTAccountTransportKey # Native sender or numeric Battle.net ID.
---@field responses ATTWhisperTestResponse[] # Replies ordered by payload length.
---@field index integer # Index of the next reply to process.

--- Minimal window used by production rebuild and parent-chain calls.
---@class ATTWhisperTestWindow
---@field Rebuild fun(self: ATTWhisperTestWindow) # Count a requested queue rebuild.
---@field Update fun(self: ATTWhisperTestWindow) # Accept refresh requests from the sync handler.
---@field GetParent fun(self: ATTWhisperTestWindow): ATTWhisperTestWindow # Return this mock window.

--- Raw queue item returned by the production queue builder through CreateRawText.
---@class ATTWhisperTestQueueItem: ATTSyncQueueItem
---@field parent? ATTWhisperTestQueueGroup # Parent queue group supplied by the builder.
---@field icon? number # Queue icon selected by the production builder.
---@field GetParent? fun(self: ATTWhisperTestQueueItem|ATTWhisperTestQueueRow): ATTWhisperTestWindow # Parent hook installed when the item is selected.
---@field OnClick fun(row: ATTWhisperTestQueueRow, button: string): true # Production cancellation callback.
---@field OnTooltip fun(item: ATTWhisperTestQueueItem, lines: ATTTooltipLine[]) # Production chunk-progress tooltip callback.
---@field OnUpdate fun(item: ATTWhisperTestQueueItem): true? # Production progress callback.

--- Selected queue item with the parent hook required by cancellation.
---@class ATTWhisperTestParentedQueueItem: ATTWhisperTestQueueItem
---@field GetParent fun(self: ATTWhisperTestQueueItem|ATTWhisperTestQueueRow): ATTWhisperTestWindow # Return the fixture window.

--- Click receiver carrying the raw item rather than a real WoW button.
---@class ATTWhisperTestQueueRow
---@field ref ATTWhisperTestQueueItem # Queue data selected for cancellation.
---@field GetParent fun(self: ATTWhisperTestQueueItem|ATTWhisperTestQueueRow): ATTWhisperTestWindow # Parent hook shared with the selected item.

--- Queue group populated by the extracted production OnUpdate callback.
---@class ATTWhisperTestQueueGroup
---@field g ATTWhisperTestQueueItem[] # Current send/receive queue items.
---@field visible? boolean # Whether at least one pending transport key exists.

--- Extracted Sync Queue option, including its raw-text display properties.
---@class ATTWhisperTestQueueOption: ATTWhisperTestQueueGroup
---@field text? string # Localized Sync Queue title set by CreateRawText.
---@field icon? number # Queue section icon.
---@field description? string # Localized queue description.
---@field expanded? boolean # Whether the section is expanded.
---@field OnUpdate fun(group: ATTWhisperTestQueueGroup): true # Rebuild items from pending transport keys.

--- Incoming event entry points extracted from Account Management.
---@class ATTWhisperTestEvents
---@field CHAT_MSG_ADDON fun(owner: ATTWhisperTestWindow|{}, prefix: string, message: string, channel: string, sender: string) # Dispatch a native character whisper after filtering.
---@field BN_CHAT_MSG_ADDON fun(owner: ATTWhisperTestWindow|{}, prefix: string, message: string, channel: string, sender: number) # Dispatch a numeric Battle.net sender after filtering.

--- Production transport functions and queues exposed by the generated module.
---@class ATTWhisperTestAPI
---@field loadWindow fun(enableBattleNet?: boolean) # Run the window load callback against the saved links.
---@field click fun(key: ATTAccountTransportKey) # Select a linked-character row by its saved name or Battle.net ID.
---@field broadcast fun() # Issue the production account check to saved recipients.
---@field sendCharacter fun(character: ATTNameTestCharacter, detail: string, message: string) # Send via a saved character's available transport.
---@field send fun(target: string, detail: string?, message: string|string[]) # Send a character whisper before or through chunking.
---@field bnet fun(target: number, detail: string?, message: string|string[]) # Send to a numeric Battle.net game-account ID.
---@field target fun(identifier: ATTAccountTransportKey): ATTAccountTransportKey # Resolve regionally unique native full names.
---@field normalize fun(identifier: string|number|nil, ...: string|nil): string?, string? # Build a logical identifier and return its normalized complete name.
---@field link fun(input: string) # Add a logical link through the actual popup callback and send its initial request.
---@field events ATTWhisperTestEvents # Filtered addon-message event callbacks.
---@field handlers table<string, ATTWhisperTestMessageHandler> # Command callbacks, including the extracted check/ACK handlers and test probes.
---@field queueOption ATTWhisperTestQueueOption # Extracted queue section and its item builder.
---@field sending table<ATTAccountTransportKey, table<integer, ATTWhisperTestSendChunks>> # Outgoing sequences indexed by recipient and UID.
---@field receiving table<ATTAccountTransportKey, table<integer, ATTWhisperTestReceiveChunks>> # Incoming sequences indexed by sender and UID.
---@field responses table<ATTAccountTransportKey, table<integer, ATTWhisperTestQueuedResponses>> # Reply queues indexed by sender and UID.

--- Addon services required by the extracted transport and queue code.
---@class ATTWhisperTestApp
---@field CurrentCharacter ATTNameTestCharacter # Logged-in character supplied to the loaded account window.
---@field IsForever boolean # Whether the fixture represents Forever.
---@field HasRegionalUniqueNames? boolean # Whether native names are regionally unique.
---@field IsRetail boolean # Retail flag used by the selected fixture mode.
---@field WOWAPI { SendGameData: fun(target: number, prefix: string, message: string) } # Battle.net send wrapper mock.
---@field print fun(...: ATTWhisperTestPrintedValue) # Discard addon chat output.
---@field asset fun(name: string): string # Return the requested mock asset name unchanged.
---@field GetWindow fun(self: ATTWhisperTestApp, name: string?): ATTWhisperTestWindow # Return the shared mock window.
---@field StartATTCoroutine fun(self: ATTWhisperTestApp, name: string, callback: fun()) # Start only when no live fixture coroutine exists.
---@field CreateRawText fun(text: string, options: ATTWhisperTestQueueItem|ATTWhisperTestQueueOption): ATTWhisperTestQueueItem|ATTWhisperTestQueueOption # Attach display text to the supplied options.
---@field ShowPopupDialog fun(self: ATTWhisperTestApp, prompt: string, callback: fun()) # Confirm immediately through the supplied callback.

--- Native chat API replacement that records outgoing whispers.
---@class ATTWhisperTestChatAPI
---@field SendAddonMessage fun(prefix: string, message: string, channel: string, target: string) # Append a captured native whisper call.

--- Locale strings used by the production queue callbacks; other keys echo themselves.
---@class ATTWhisperTestLocale
---@field ACCOUNT_MANAGEMENT_CHUNK_PROGRESS string # Format for received/acknowledged progress.
---@field ACCOUNT_MANAGEMENT_DELETE_SYNC_QUEUE_POPUP string # Cancellation prompt format.
---@field [string] string # Localized string or fallback key.

--- Fully initialized state and controls for one isolated transport scenario.
---@class ATTWhisperTestFixture
---@field login fun(realm?: string): table<string,integer> # Run the SavedVariables callbacks and return persistent one-time markers.
---@field accounts table<string, integer> # Online game-account IDs indexed by character GUID.
---@field current ATTNameTestCharacter # Local character whose game region can change on reconnect.
---@field outgoing ATTWhisperTestAddonMessage[] # Captured character whispers.
---@field battleNet ATTWhisperTestBattleNetMessage[] # Captured Battle.net game-data messages.
---@field linked table<ATTAccountTransportKey, boolean|string> # Explicit allowed or disabled logical links.
---@field characters table<string, ATTNameTestCharacter> # Saved records keyed by fixture label or GUID.
---@field rebuilds integer # Number of requested mock-window rebuilds.
---@field now number # Fixture clock returned to production cooldown logic.
---@field coroutine? thread # Current synchronization coroutine, cleared when it finishes.
---@field api ATTWhisperTestAPI # Loaded production transport functions and queues.
---@field step fun(self: ATTWhisperTestFixture) # Resume the active coroutine once and surface errors.
---@field finish fun(self: ATTWhisperTestFixture) # Resume at most twelve times until the coroutine finishes.
---@field chat fun(self: ATTWhisperTestFixture, sender: string, message: string) # Deliver a native whisper using the valid addon prefix/channel.
---@field bn fun(self: ATTWhisperTestFixture, sender: number, message: string) # Deliver a Battle.net event with a numeric sender.
---@field row fun(self: ATTWhisperTestFixture, target: ATTAccountTransportKey): ATTWhisperTestParentedQueueItem # Build and select the actual queue item for a transport key.

assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1");
local root = arg[1] or ".";
local migration = "MigrateForeverCharacterLinks";
local refreshFile = assert(io.open(root .. "/lib/Refresh.lua", "rb"));
local refreshSource = refreshFile:read("*a");
refreshFile:close();
local file = assert(io.open(root .. "/src/UI/Windows/Account Management.lua", "rb"));
local source = file:read("*a"):gsub("\r\n", "\n");
file:close();
local characterFile = assert(io.open(root .. "/src/Classes/CharacterClass.lua", "rb"));
local selectCharacter = assert(characterFile:read("*a"):match("(function app%.SelectRegionalCharacter.-\nend)"));
characterFile:close();
local sendGameDataCache = assert(source:match('(local SendGameData = app%.WOWAPI%.SendGameData%;)'));
local transport = assert(source:match("(local AddonMessagePrefix, MESSAGE_HANDLERS, EnableBattleNet.-)%-%- Account Wide Data handlers"));
local messages = assert(source:match("(MESSAGE_HANDLERS%.ack = function.-)\nMESSAGE_HANDLERS%.char ="));
local linkHandlers = assert(source:match("(MESSAGE_HANDLERS%.link = function.-)MESSAGE_HANDLERS%.uptodate ="));
local serialization = assert(source:match("(%-%- Data Handling.-)local function ReceiveCharacterSummary"));
local onLoad = assert(source:match("(OnLoad = function%(self, settings%).-)\n\tOnSave ="));
local clickLinked = assert(source:match("(local function OnClickForLinkedAccount.-)%-%-%- Pending synchronization item"));
local events = assert(source:match("(handlers%.BN_CHAT_MSG_ADDON = function.-)\n\t\tlocal options ="));
local cancel = assert(source:match("(local function OnClickForSyncQueue.-)local function OnTooltipForCharacter"));
local progress = assert(source:match("(local function OnTooltipForSyncQueue.-)%-%- Implementation"));
local queueOption = assert(source:match("(app.CreateRawText%(L%.ACCOUNT_MANAGEMENT_SYNC_QUEUE,.-\n\t\t\t%}%)),"));
local linkPopup = source:sub((assert(source:find("app:ShowPopupDialogWithEditBox(L.ACCOUNT_MANAGEMENT_LINK_CHARACTER_POPUP", 1, true))));
local linkCallback = assert(linkPopup:match("(function%(cmd%).-self:Rebuild%(%)%;%s*end%s*end)"));
local program = [[
---@type ATTWhisperTestApp, ATTWhisperTestChatAPI, ATTNameTestCharacter, table<string, ATTNameTestCharacter>, table<ATTAccountTransportKey, boolean|string>, ATTWhisperTestLocale, table<string, integer>, fun(): number
local app, C_ChatInfo, CurrentCharacter, CharacterData, LinkedCharacters, L, accounts, time = ...;
local C_BattleNet = {};
--- Expose only the fixture's currently connected game accounts.
---@param guid string
---@return {gameAccountID: integer}?
function C_BattleNet.GetGameAccountInfoByGUID(guid)
	if accounts[guid] then return {gameAccountID=accounts[guid]}; end
end
local OnlineAccounts, SilentlyLinkedCharacters = {}, {};
local RecalculateAccountWideData = function() end;
--- Discard production debug messages in the isolated module.
---@type fun(...: ATTWhisperTestPrintedValue)
local DebugPrint = function() end;
local tinsert, tremove, tsort = table.insert, table.remove, table.sort;
local UNKNOWN = "Unknown";
--- Clear every entry in a queue or collection without replacing its table.
---@generic K, V
---@param t table<K, V> Mutable collection to empty.
local wipe = function(t) for k in pairs(t) do t[k] = nil; end end;
]] .. selectCharacter .. "\n" .. sendGameDataCache .. "\n" .. transport .. "\n" .. serialization .. "\n" .. messages .. "\n" .. linkHandlers .. "\n" .. clickLinked .. "\n" .. cancel .. "\n" .. progress .. [[
---@type ATTWhisperTestEvents
local eventHandlers = {};
do
	local handlers = eventHandlers;
]] .. events .. [[
end
---@type ATTWhisperTestQueueOption
local queueOption = ]] .. queueOption .. [[
---@type ATTWhisperTestWindow
local self = app:GetWindow("Account Management");
local loader = { RegisterEvent = function() end, ]] .. onLoad .. [[ };
--- Store the popup's normalized logical link and initiate its production link request.
---@type fun(input: string)
local link = ]] .. linkCallback .. "\n" .. [[
return {
	sendCharacter = SendCharacterMessage,
	send = SendAddonMessage, bnet = SendBattleNetMessage, target = GetCharacterWhisperTarget, normalize = NormalizeLinkedCharacterIdentifier, link = link,
	events = eventHandlers, handlers = MESSAGE_HANDLERS, queueOption = queueOption,
	loadWindow = function(enabled) loader:OnLoad({LinkedCharacters=LinkedCharacters,EnableBattleNet=enabled}); end,
	broadcast = function() BroadcastMessage("test","check,current"); end,
	click = function(key) OnClickForLinkedAccount({ref={datalink=key},GetParent=function() return self; end}, "LeftButton"); end,
	sending = pendingSendChunksForUser, receiving = pendingReceiveChunksForUser, responses = pendingSendResponsesForUser,
}
]];
--- Load extracted production code with the fixture's services and identity tables.
---@type fun(app: ATTWhisperTestApp, chat: ATTWhisperTestChatAPI, current: ATTNameTestCharacter, characters: table<string, ATTNameTestCharacter>, linked: table<ATTAccountTransportKey, boolean|string>, locale: ATTWhisperTestLocale, accounts: table<string, integer>, clock: fun(): number): ATTWhisperTestAPI
local chunk = assert((loadstring or load)(program, "@actual-account-whisper-transport"));
local logicalTarget, nativeTarget = "First Last-Remote Realm", "First Last";
--- Create independent transport state, API mocks, and coroutine controls for one client mode.
---@param mode ATTWhisperTestMode # Flavor behavior to exercise.
---@param regionalNames? boolean # Capability result; nil enables it only for the default Forever fixture.
---@param realm? string # A blank realm models the current Forever client.
---@return ATTWhisperTestFixture fixture # Initialized production transport and captured effects.
local function fixture(mode, regionalNames, realm)
	local h = { outgoing = {}, battleNet = {}, accounts = {}, linked = {}, characters = {}, rebuilds = 0, now = 1000 };
	local window = {};
	--- Count rebuilds requested by the production queue code.
	---@param self ATTWhisperTestWindow # Fixture window receiving the rebuild request.
	function window:Rebuild() h.rebuilds = h.rebuilds + 1; end
	--- Allow sync handlers to refresh the window without constructing a WoW frame.
	---@param self ATTWhisperTestWindow
	function window:Update() end
	--- Keep parent traversal on the shared window without constructing real frames.
	---@param self ATTWhisperTestWindow # Fixture window receiving the parent query.
	---@return ATTWhisperTestWindow parent # This same window.
	function window:GetParent() return self; end
	---@cast window ATTWhisperTestWindow
	local app = { IsForever = mode == "forever", IsRetail = mode == "retail", EmptyFunction = function() end, print = function() end, asset = function(name) return name; end };
	--- Return the shared window for all named-window requests.
	---@param self ATTWhisperTestApp # Fixture addon services.
	---@return ATTWhisperTestWindow window # Fixture queue window.
	function app:GetWindow() return window; end
	--- Create a coroutine only when the previous synchronization has finished.
	---@param self ATTWhisperTestApp # Fixture addon services.
	---@param _ string # Coroutine name, ignored by this single-coroutine fixture.
	---@param fn fun() # Production coroutine body.
	function app:StartATTCoroutine(_, fn)
		if not h.coroutine or coroutine.status(h.coroutine) == "dead" then h.coroutine = coroutine.create(fn); end
	end
	--- Attach UI text while preserving the production builder's original options object.
	---@param text string # Raw item or section label.
	---@param options ATTWhisperTestQueueItem|ATTWhisperTestQueueOption # Mutable options returned by the production queue builder.
	---@return ATTWhisperTestQueueItem|ATTWhisperTestQueueOption item # The same options object with its display text set.
	function app.CreateRawText(text, options) options.text = text; return options; end
	--- Confirm the cancellation popup immediately so its actual callback can be exercised.
	---@param self ATTWhisperTestApp # Fixture addon services.
	---@param _ string # Popup prompt, ignored by the mock.
	---@param callback fun() # Confirmation action to execute.
	function app:ShowPopupDialog(_, callback) callback(); end
	---@cast app ATTWhisperTestApp
	---@type ATTWhisperTestChatAPI
	local chat = { RegisterAddonMessagePrefix=function() end, SendAddonMessage = function(prefix, message, channel, target)
		h.outgoing[#h.outgoing+1] = { prefix=prefix, message=message, channel=channel, target=target };
	end };
	--- Record native Battle.net calls without contacting a game account.
	---@param target number # Numeric game-account ID.
	---@param prefix string # Registered addon-message prefix.
	---@param message string # Encoded payload to capture.
	local bnet = function(target, prefix, message) h.battleNet[#h.battleNet+1] = {target=target,prefix=prefix,message=message}; end;
	app.WOWAPI = { SendGameData = bnet };
	---@type ATTWhisperTestLocale
	local locale = setmetatable({ ACCOUNT_MANAGEMENT_CHUNK_PROGRESS = "%d/%d", ACCOUNT_MANAGEMENT_DELETE_SYNC_QUEUE_POPUP = "%s" }, {__index=
		--- Echo untranslated keys so queue labels remain available without the locale database.
		---@param _ ATTWhisperTestLocale # Locale table, ignored for fallback entries.
		---@param key string # Missing locale key.
		---@return string label # The key itself.
		function(_, key) return key; end});
	---@type ATTNameTestCharacter
	local current = { realm=realm or "Local Realm", name="Current Player", guid="current", lastPlayed=1000 };
	app.CurrentCharacter = current;
	h.current = current;
	if app.IsForever then app.HasRegionalUniqueNames = regionalNames ~= false; end
	h.api = chunk(app, chat, current, h.characters, h.linked, locale, h.accounts,
		--- Read the fixture clock without advancing it during production cooldown checks.
		---@return number now # Current simulated time.
		function() return h.now; end);
	-- Only the linked-character migration is pending. The account and settings persist across logins.
	local applied = { ResetSavedCharacterIdentifiers = 1 };
	for key in refreshSource:gmatch("OneTimeFixFunctions%.([%w_]+)%s*=") do
		if key ~= migration then applied[key] = 1; end
	end
	local saved = { Windows = { ["Account Management"] = { LinkedCharacters = h.linked } } };
	--- Start a fresh SavedVariables event cycle with the same account markers and linked characters.
	---@param loginRealm? string # Override the current realm for this login.
	---@return table<string,integer> applied # Account-wide one-time fix markers after login.
	function h.login(loginRealm)
		if loginRealm ~= nil then current.realm = loginRealm; end
		local callbacks = {};
		local refreshApp = setmetatable({
			AddEventHandler = function(event, fn)
				if event == "OnSavedVariablesAvailable" then callbacks[#callbacks+1] = fn; end
			end,
			GetWindow = function() error("the migration should run before windows load"); end,
		}, { __index = app });
		local refresh = assert(loadstring(refreshSource, "@lib/Refresh.lua"));
		setfenv(refresh, setmetatable({AllTheThingsSavedVariables=saved}, {__index=_G}));
		refresh("AllTheThings", refreshApp);
		for _,callback in ipairs(callbacks) do callback(current, {OneTimeFixes=applied}, h.characters); end
		return applied;
	end
	--- Resume one synchronization step and clear the handle when the coroutine ends.
	---@param self ATTWhisperTestFixture # Fixture with an active synchronization coroutine.
	function h:step()
		assert(self.coroutine and coroutine.status(self.coroutine) ~= "dead", "No active sync coroutine");
		local ok, err = coroutine.resume(self.coroutine); assert(ok, err);
		if coroutine.status(self.coroutine) == "dead" then self.coroutine = nil; end
	end
	--- Drain a bounded number of synchronization steps, failing if work remains.
	---@param self ATTWhisperTestFixture # Fixture whose coroutine should finish.
	function h:finish()
		for _=1,12 do if not self.coroutine then return; end; self:step(); end
		error("Sync coroutine did not finish");
	end
	--- Deliver a correctly prefixed native whisper through the production event handler.
	---@param self ATTWhisperTestFixture # Fixture whose handler receives the message.
	---@param sender string # Native complete character name or Retail/Classic name-realm sender.
	---@param message string # Encoded incoming command or chunk.
	function h:chat(sender, message) self.api.events.CHAT_MSG_ADDON(window, "ATTSYNC", message, "WHISPER", sender); end
	--- Deliver a correctly prefixed Battle.net message through the production event handler.
	---@param self ATTWhisperTestFixture # Fixture whose handler receives the message.
	---@param sender number # Numeric Battle.net game-account ID.
	---@param message string # Encoded incoming command or chunk.
	function h:bn(sender, message) self.api.events.BN_CHAT_MSG_ADDON(window, "ATTSYNC", message, "WHISPER", sender); end
	--- Build real production queue data and select the item matching the exact transport key.
	---@param self ATTWhisperTestFixture # Fixture containing pending send/receive queues.
	---@param target ATTAccountTransportKey # Native sender name or numeric game-account ID to select.
	---@return ATTWhisperTestParentedQueueItem row # Selected item with a mock parent hook.
	function h:row(target)
		---@type ATTWhisperTestQueueGroup
		local data = {g={}}; self.api.queueOption.OnUpdate(data);
		for _, row in ipairs(data.g) do
			if row.datalink == target then
				--- Supply the parent chain used by the production cancellation callback.
				---@param self ATTWhisperTestQueueItem|ATTWhisperTestQueueRow # Item or click receiver sharing this hook.
				---@return ATTWhisperTestWindow parent # Fixture window.
				function row:GetParent() return window; end
				---@cast row ATTWhisperTestParentedQueueItem
				return row;
			end
		end
		error("Missing actual queue row for " .. tostring(target));
	end
	---@cast h ATTWhisperTestFixture
	return h;
end
local count = 0;
--- Run one scenario and count it only after all assertions succeed.
---@param name string # Scenario label printed on success.
---@param fn fun() # Isolated scenario body.
local function test(name, fn) fn(); count=count+1; print("PASS " .. name); end
--- Return the first outgoing sequence for a transport key, failing if none exists.
---@param h ATTWhisperTestFixture # Fixture containing the outgoing queue.
---@param target ATTAccountTransportKey # Exact queue key to inspect.
---@return integer id # Sequence UID returned by the queue.
---@return ATTWhisperTestSendChunks data # Pending chunk sequence.
local function pending(h, target)
	local queue = assert(h.api.sending[target], "Missing transport queue");
	local id, data = next(queue); assert(id and data); return id, data;
end
--- Send every pending chunk and acknowledge it through the selected production event path.
--- Character transports use string keys; Battle.net transports use numeric keys.
---@overload fun(h: ATTWhisperTestFixture, target: string, sender: string, battleNet: false)
---@overload fun(h: ATTWhisperTestFixture, target: number, sender: number, battleNet: true)
---@param h ATTWhisperTestFixture # Fixture whose pending sequence will be completed.
---@param target ATTAccountTransportKey # Queue key matching the selected transport.
---@param sender ATTAccountTransportKey # Incoming ACK sender matching the selected transport.
---@param battleNet boolean # True for numeric Battle.net events, false for character whispers.
local function acknowledgeAll(h, target, sender, battleNet)
	local id, data = pending(h, target);
	for i=1,#data.chunks do
		h:step();
		if battleNet then
			---@cast sender number
			h:bn(sender, "ack," .. id .. "," .. i);
		else
			---@cast sender string
			h:chat(sender, "ack," .. id .. "," .. i);
		end
		assert(data.acks[i], "ACK did not match transport queue");
	end
	h:step(); h:finish(); assert(h.api.sending[target] == nil, "Acknowledged queue remained");
end

test("Forever uses native names when the client reports a realm", function()
	local h=fixture("forever"); h.linked[logicalTarget]=true;
	h.api.send(logicalTarget,"big",string.rep("x",600));
	local id,data=pending(h,nativeTarget);
	assert(h.api.sending[logicalTarget]==nil and h.api.target(logicalTarget)==nativeTarget);
	h:step(); assert(h.outgoing[1].target==nativeTarget);
	h:chat("Other Surname","ack,"..id..",1"); assert(data.acks[1]==nil);
	h:chat(nativeTarget,"ack,"..id..",1"); assert(data.acks[1],"Regional native sender must match the allowed logical link");
end);
test("Disabled regional names preserve realm-qualified transport", function()
	local h=fixture("forever",false); h.linked[logicalTarget]=true;
	h.api.send(logicalTarget,"big",string.rep("x",600));
	local id,data=pending(h,logicalTarget);
	assert(h.api.sending[nativeTarget]==nil and h.api.target(logicalTarget)==logicalTarget);
	h:step(); assert(h.outgoing[1].target==logicalTarget);
	h:chat(nativeTarget,"ack,"..id..",1"); assert(data.acks[1]==nil);
	h:chat(logicalTarget,"ack,"..id..",1"); assert(data.acks[1],"Original realm-qualified sender must remain authorized");
end);

test("Realm-less Forever links preserve an uncached native surname and reply to its sender", function()
	local h=fixture("forever",true,"");
	local native="Émily River-Song";
	h.api.link(native);
	assert(h.linked[h.api.normalize(native)]==native and h.outgoing[1].target==native);
	h.api.link("Émily river-song"); assert(h.outgoing[2].target==native and next(h.linked,next(h.linked))==nil);
	for _,other in ipairs({"Émily","Émily River","Émily River-Stone"}) do
		h:chat(other,"linked,other,wrong,42");
		assert(not h.characters.other and not h.api.responses[other]);
	end
	h:chat(native,"linked,new,display text,42");
	assert(h.characters.new.guid=="new" and not h.characters.new.name);
	h:finish();
	assert(h.outgoing[3].target==native and h.outgoing[3].message=="check,current");
end);
test("Optional region and ruleset round-trip on the source GUID without changing the Summary", function()
	local sender, receiver = fixture("forever",true,""), fixture("forever",true,"");
	local peer, guid, name = "Linked Peer", "known", "Asha Brightvale";
	sender.linked[peer], receiver.linked[peer] = true, true;
	sender.characters[guid] = { guid=guid, name=name, text=name, realm="", region="EU", ruleset="RP-PvP", build=16001 };
	--- Ask for the saved character and let the sender finish serializing its reply.
	---@param client ATTWhisperTestFixture
	---@return string payload # Captured rawchar response for the linked peer.
	local function request(client)
		client:chat(peer,"request,"..guid);
		client:finish();
		local message = client.outgoing[#client.outgoing];
		assert(message.target==peer);
		return message.message;
	end
	local wire = request(sender);
	local legacy = "rawchar,"..guid..",Summary;TAG;"..name..";"..name..";;1;1;1;CLASS;1;0;0;16001";
	assert(wire:sub(1,#legacy+1)==legacy..",");
	assert(wire:find(",region;3:EU",1,true) and wire:find(",ruleset;3:RP-PvP",1,true));
	receiver:chat(peer,wire);
	local cached = receiver.characters[guid];
	assert(cached.guid==guid and cached.name==name and cached.realm=="");
	assert(cached.region=="EU" and cached.ruleset=="RP-PvP");
	receiver:chat(peer,legacy);
	assert(receiver.characters[guid]==cached and cached.region=="EU" and cached.ruleset=="RP-PvP");
	local relayed = request(receiver);
	assert(relayed:find(",region;3:EU",1,true) and relayed:find(",ruleset;3:RP-PvP",1,true));
	receiver:chat(peer,"rawchar,older,"..legacy:match("(Summary;.*)"));
	assert(receiver.characters.older.region==nil and receiver.characters.older.ruleset==nil);
end);

test("A known character from another region cannot receive a local sync by name", function()
	local h = fixture("forever", true, "");
	local name = "Asha Brightvale";
	h.current.region = "TW";
	h.characters.remote = {guid="remote", name=name, realm="", region="EU"};
	h.linked[name] = true;
	h.api.loadWindow();
	h.api.broadcast();
	h.api.click(name);
	h:chat(name, "linked,unexpected,unknown,42");
	assert(#h.outgoing == 0 and not h.characters.unexpected, "A foreign link alone cannot identify a local player");
	h.characters.localAlt = {guid="localAlt", name=name, realm="", region="TW"};
	h.api.broadcast();
	assert(#h.outgoing == 1 and h.outgoing[1].target == name);
	h:chat(name, "check,current,1");
	assert(h.api.responses[name], "The local character must remain reachable");
end);

test("An online foreign namesake never suppresses the linked local character", function()
	for _,enabled in ipairs({false,true}) do
		local h = fixture("forever", true, "");
		local name = "Asha River";
		h.current.region = "TW";
		h.linked[name] = true;
		h.characters.other = {guid="other", name=name, realm="", region="EU"};
		h.characters.near = {guid="near", name=name, realm="", region="TW"};
		h.accounts.other = 17;
		h.api.loadWindow(enabled);
		h.api.broadcast();
		assert(#h.outgoing == 1 and h.outgoing[1].target == name);
		assert(#h.battleNet == (enabled and 1 or 0));
		if enabled then assert(h.battleNet[1].target == 17); end
	end
end);

test("A disconnected game account loses its implicit link and falls back to a single whisper", function()
	local h = fixture("forever", true, "");
	local name = "Asha River";
	h.current.region = "TW";
	h.linked[name] = true;
	h.characters.near = {guid="near", name=name, realm="", region="TW"};
	h.accounts.near = 42;
	h.api.loadWindow(true);
	h.api.broadcast();
	assert(#h.battleNet == 1 and h.battleNet[1].target == 42 and #h.outgoing == 0);
	assert(h.linked[42] and not rawget(h.linked,42));
	h.accounts.near = nil;
	h.api.broadcast();
	assert(not h.linked[42] and #h.battleNet == 1);
	assert(#h.outgoing == 1 and h.outgoing[1].target == name);
	h:bn(42,"linked,unknown,wrong,42");
	assert(not h.characters.unknown);
end);

test("Ambiguous names wait for a region before accepting a sender", function()
	local h = fixture("forever", true, "");
	local name = "Asha River";
	h.linked[name] = true;
	h.characters.one = {guid="one", name=name, realm="", region="EU"};
	h.characters.two = {guid="two", name=name, realm="", region="TW"};
	h.accounts.one = 88;
	h.api.loadWindow(false);
	h.api.broadcast();
	h.api.click(name);
	h:chat(name,"check,peer,1");
	assert(#h.outgoing == 0 and not next(h.api.responses));
	h.current.region = "TW";
	h:chat(name,"check,peer,1");
	assert(h.api.responses[name]);
end);

test("Battle.net fallback cannot redirect a whisper across regions", function()
	local h = fixture("forever", true, "");
	h.current.region = "TW";
	local remote = {guid="remote", name="Asha River", realm="", region="EU"};
	h.characters.remote = remote;
	h.api.loadWindow();
	h.api.sendCharacter(remote, "check", "check,current");
	assert(#h.outgoing == 0 and #h.battleNet == 0, "A remote account needs an explicit numeric transport");
	h.current.region = "EU";
	h.api.sendCharacter(remote, "check", "check,current");
	assert(#h.outgoing == 1 and h.outgoing[1].target == remote.name);
end);

test("A damaged stored whisper address never redirects a linked name", function()
	local h = fixture("forever", true, "");
	h.linked["Asha River"] = "Asha Stone";
	h.api.broadcast();
	h.api.click("Asha River");
	h:chat("Asha River", "linked,wrong,unknown,42");
	assert(#h.outgoing == 0 and not h.characters.wrong);
	h.api.link("Asha River");
	assert(h.outgoing[1].target == "Asha River");
end);

test("The initial link check replies to the same numeric Battle.net sender", function()
	local h = fixture("forever", true, "");
	h.linked[88] = true;
	h:bn(88, "linked,first,Display Name,42");
	h:finish();
	assert(h.characters.first and h.characters.first.name == nil);
	assert(#h.outgoing == 0 and #h.battleNet == 1);
	assert(h.battleNet[1].target == 88 and h.battleNet[1].message == "check,current");
end);

test("Only verified legacy links survive a blank-realm Summary and reload as native links", function()
	local h=fixture("forever",true,"");
	local native,oldKey="Asha Brightvale","Asha Brightvale-OldRealm";
	local progress={[123]=true};
	h.characters.known={guid="known",name=native,realm="Old Realm",Identifier=oldKey,Spells=progress};
	h.characters.legacy={guid="legacy",name="Milo",realm="Song"};
	h.linked[oldKey]=true; h.linked["Milo-Song"]=true; h.linked["Uncached River-Song"]=true;
	assert(h.login()[migration] == 1);
	assert(h.linked[native] and not h.linked[oldKey] and h.linked["Milo-Song"]==true);
	h:chat(native,"rawchar,known,Summary;TAG;Asha Brightvale;Asha Brightvale;;1;30;1;WARRIOR;1;45;0;16001");
	assert(h.characters.known.realm=="" and h.characters.known.Spells==progress);
	h.api.loadWindow(); h.api.broadcast();
	assert(#h.outgoing==1 and h.outgoing[1].target==native);
	for _,dormant in ipairs({"Milo-Song","Uncached River-Song"}) do
		h.api.click(dormant); h:chat(dormant,"check,player,1");
		assert(#h.outgoing==1 and not next(h.api.responses));
	end
	for _,wrong in ipairs({"Asha","Milo",oldKey}) do h:chat(wrong,"check,player,1"); assert(not next(h.api.responses)); end
	h:chat(native,"check,player,1"); assert(h.api.responses[native]);
	h.api.link("Uncached River-Song");
	assert(h.linked["Uncached River-Song"]=="Uncached River-Song");
	h:chat("Uncached River-Song","check,player,1"); assert(h.api.responses["Uncached River-Song"]);
end);

test("The migration uses the same GUID's saved identifier once, before window load", function()
	local h=fixture("forever",true,"");
	local name,key="Asha Brightvale","Asha Brightvale-OldRealm";
	h.characters.known={guid="known",name=name,realm="",Identifier=key};
	h.linked[key]=true;
	local applied=h.login();
	assert(applied[migration]==1 and applied.ResetSavedCharacterIdentifiers==1);
	assert(h.linked[name]==true and h.linked[key]==nil);

	-- Reintroduce a valid old entry to distinguish the marker from an idempotent second pass.
	h.linked[name]=nil; h.linked[key]=true;
	h.login();
	assert(h.linked[name]==nil and h.linked[key]==true);
	h.api.loadWindow(); h.api.loadWindow();
	assert(h.linked[name]==nil and h.linked[key]==true);
end);

test("The migration respects disabled links, native name collisions, and Battle.net IDs", function()
	local h=fixture("forever",true,"");
	h.characters.disabled={name="Asha Brightvale",realm="Old Realm"};
	h.linked["Asha Brightvale"]=false; h.linked["Asha Brightvale-OldRealm"]=true;
	local name,key="Milo Stone","Milo Stone-OldRealm";
	h.characters.known={name=name,realm="Old Realm"};
	h.characters.collision={name=key,realm=""};
	h.linked[key]=true; h.linked[88]=true;
	-- Two different full names and realms can produce the same old name-realm key.
	h.characters.one={name="Tess Fox",realm="Moon-River"};
	h.characters.two={name="Tess Fox-Moon",realm="River"};
	h.linked["Tess Fox-Moon-River"]=true;
	h.login();
	assert(h.linked["Tess Fox-Moon-River"]==true and h.linked["Tess Fox"]==nil and h.linked["Tess Fox-Moon"]==nil);
	assert(h.linked["Asha Brightvale"]==false, "an explicitly disabled destination must stay disabled");
	assert(h.linked["Asha Brightvale-OldRealm"], "a disabled destination blocks the whole move");
	assert(h.linked[key]==true and h.linked[name]==nil, "a native name matching the old link is ambiguous");
	h.api.loadWindow(); h.api.click(88); h.api.broadcast();
	assert(h.linked[88]==true, "preserve numeric Battle.net links");
	assert(#h.outgoing==0, "character whispers must skip ambiguous names and numeric Battle.net IDs");
end);

test("Only realm-less Forever with regional names migrates saved links", function()
	local name,key="Asha Brightvale","Asha Brightvale-OldRealm";
	for _,mode in ipairs({{"retail"},{"classic"},{"forever",false,""},{"forever",true,"Named Realm"}}) do
		local h=fixture(unpack(mode));
		h.characters.known={name=name,realm="Old Realm"}; h.linked[key]=true;
		assert(h.login()[migration]==nil, "an ineligible login must leave the migration pending");
		assert(h.linked[key]==true and h.linked[name]==nil);
		if mode[3]=="Named Realm" then
			assert(h.login("")[migration]==1 and h.linked[name]==true and h.linked[key]==nil);
		end
	end
end);

test("A legacy Summary received after the migration can identify an outstanding link", function()
	local h=fixture("forever",true,"");
	local peer,name,key="Linked Peer","Asha Brightvale","Asha Brightvale-OldRealm";
	h.linked[peer]=true; h.linked[key]=true;
	h.login(); h.api.loadWindow();
	assert(h.linked[key]==true and h.linked[name]==nil);
	h:chat(peer,"rawchar,late,Summary;TAG;"..name..";"..name..";Old Realm;1;30;1;WARRIOR;1;45;0;16001");
	assert(h.characters.late.guid=="late" and h.linked[name]==true and h.linked[key]==nil);
end);

test("A repaired surname needs the same GUID's previous identifier", function()
	local h = fixture("forever", true, "");
	h.characters.known = {guid="known", name="Asha Brightvale", realm="", Identifier="Asha-Brightvale"};
	h.characters.unknown = {guid="unknown", name="Milo River", realm=""};
	h.linked["Asha-Brightvale"], h.linked["Milo-River"] = true, true;
	h.login();
	assert(h.linked["Asha Brightvale"] == true and not h.linked["Asha-Brightvale"]);
	assert(h.linked["Milo-River"] == true and not h.linked["Milo River"]);
end);

test("A legacy key with normalized realm casing migrates only once", function()
	local h = fixture("forever", true, "");
	h.characters.known = {name="Émily River-Song", realm="Old Realm"};
	h.linked["ÉMily River-Song-Oldrealm"] = true;
	h.login();
	assert(h.linked["ÉMily River-Song"] == "Émily River-Song");
	assert(not h.linked["ÉMily River-Song-Oldrealm"]);
	h.api.loadWindow();
	h.api.broadcast();
	assert(#h.outgoing == 1 and h.outgoing[1].target == "Émily River-Song");
end);

test("Two regions sharing a full name cannot claim a legacy link", function()
	local h = fixture("forever", true, "");
	h.characters.one = {guid="one", name="Asha River", realm="Old Realm", region="TW"};
	h.characters.two = {guid="two", name="Asha River", realm="", region="EU"};
	h.linked["Asha River-OldRealm"] = true;
	h.login();
	assert(h.linked["Asha River-OldRealm"] == true and not h.linked["Asha River"]);
end);

test("Later sync recovers the exact prior pair without authorizing a rename", function()
	local h = fixture("forever", true, "");
	local sender = "Linked Peer";
	h.linked[sender], h.linked["Asha-River"], h.linked["Milo-Stone"] = true, true, true;
	h.characters.known = {guid="known", name="Asha", realm="River"};
	h.characters.other = {guid="other", name="Milo", realm="Stone"};
	h.login();
	h.api.loadWindow();
	assert(not h.linked["Asha River"] and not h.linked["Milo Stone"]);
	h:chat(sender, "rawchar,known,Summary;TAG;Asha River;Asha River;;1;30;1;WARRIOR;1;45;0;16002");
	h:chat(sender, "rawchar,other,Summary;TAG;Milo Brook;Milo Brook;;1;30;1;WARRIOR;1;45;0;16002");
	assert(h.linked["Asha River"] == true and not h.linked["Asha-River"]);
	assert(h.linked["Milo-Stone"] == true and not h.linked["Milo Brook"]);
end);

test("A still-split surname on a different GUID blocks migration", function()
	local h = fixture("forever", true, "");
	h.characters.one = {name="Asha River", realm="", Identifier="Asha-River"};
	h.characters.two = {name="Asha", realm="River"};
	h.linked["Asha-River"] = true;
	h.login();
	assert(h.linked["Asha-River"] == true and not h.linked["Asha River"]);
end);

test("Conflicting aliases and disabled sources stay untouched", function()
	local h = fixture("forever", true, "");
	h.characters.one = {name="Milo Stone", realm="Old Realm"};
	h.characters.two = {name="Asha River", realm="Old Realm"};
	h.linked["Milo Stone-OldRealm"] = true;
	h.linked["Milo Stone-Oldrealm"] = false;
	h.linked["Asha River-OldRealm"] = false;
	h.login();
	assert(h.linked["Milo Stone-OldRealm"] and h.linked["Milo Stone-Oldrealm"] == false);
	assert(h.linked["Asha River-OldRealm"] == false);
	assert(not h.linked["Milo Stone"] and not h.linked["Asha River"]);
end);

test("A sync without a new identity does not rerun the migration", function()
	local h = fixture("forever", true, "");
	h.characters.one = {guid="one", name="Milo Stone", realm="Old Realm"};
	h.linked["Linked Peer"] = true;
	h.login();
	h.api.loadWindow();
	h.linked["Milo Stone-OldRealm"] = true;
	h:chat("Linked Peer", "rawchar,one,region;3:EU");
	assert(h.characters.one.region == "EU");
	assert(h.linked["Milo Stone-OldRealm"] and not h.linked["Milo Stone"]);
end);

test("A truncated Summary cannot change a character or claim a pending link", function()
	local h = fixture("forever", true, "");
	h.linked["Linked Peer"], h.linked["Milo-River"] = true, true;
	local record = {guid="alt", name="Milo", realm="River", Spells={[7]=true}};
	h.characters.alt = record;
	h.login();
	h.api.loadWindow();
	h:chat("Linked Peer","rawchar,alt,Summary;TAG;Milo River;Milo River;");
	assert(record.name == "Milo" and record.realm == "River" and record.Spells[7]);
	assert(h.linked["Milo-River"] and not h.linked["Milo River"]);
	h:chat("Linked Peer","rawchar,alt,Summary;TAG;Milo River;Milo River;;1;30;1;WARRIOR;1;45;0;16002");
	assert(h.characters.alt == record and record.Spells[7] and h.linked["Milo River"]);
end);

test("Legacy aliases respect surname spaces and disabled destination spelling", function()
	local h = fixture("forever", true, "");
	h.characters.one = {name="Tess de Luna",realm="",Identifier="Tess-DeLuna"};
	h.characters.two = {name="Asha River",realm="Old Realm"};
	h.linked["Tess-DeLuna"], h.linked["Asha River-OldRealm"] = true, true;
	h.linked["asha river"] = false;
	h.login();
	assert(h.linked["Tess De Luna"] == "Tess de Luna" and not h.linked["Tess-DeLuna"]);
	assert(h.linked["asha river"] == false and not h.linked["Asha River"]);
	assert(h.linked["Asha River-OldRealm"], "A conflicting destination must leave the source intact");
end);

test("A later Summary migrates just its own link and ignores the sync realm placeholder", function()
	local h = fixture("forever", true, "");
	h.linked["Linked Peer"] = true;
	h.login();
	h.api.loadWindow();
	h.characters.other = {name="Tess Moon",realm="Old Realm"};
	h.linked["Tess Moon-OldRealm"], h.linked["Asha River-OldRealm"], h.linked["Milo River-Realm"] = true, true, true;
	h:chat("Linked Peer","rawchar,alt,Summary;TAG;Asha River;Asha River;Old Realm;1;30;1;WARRIOR;1;45;0;16002");
	h:chat("Linked Peer","rawchar,new,Summary;TAG;Milo River;Milo River;REALM;1;30;1;WARRIOR;1;45;0;16002");
	assert(h.linked["Asha River"] and not h.linked["Asha River-OldRealm"]);
	assert(h.linked["Tess Moon-OldRealm"] and not h.linked["Tess Moon"]);
	assert(h.linked["Milo River-Realm"] and not h.linked["Milo River"]);
end);

test("First sync preserves an uncached accented native sender", function()
	local h=fixture("forever");
	local native="Émily Star";
	local logical=assert(h.api.normalize(native));
	h.linked[logical]=true;
	-- Enough unrelated saved GUIDs make the actual check handler generate multiple chunks.
	-- None has the sender's name cached, so transport must preserve the incoming spelling.
	for i=1,20 do h.characters["Player-0001-000000"..i]={lastPlayed=1000}; end
	h:chat("Other Surname","check,Player-0001-99999999,1");
	assert(next(h.api.responses)==nil,"An unlinked check sender must not receive a reply");
	h:chat(native,"check,Player-0001-99999999,1");
	assert(h.api.responses[native],"The normalized logical link must authorize the native sender");
	h:step(); h:step();
	local _,data=pending(h,native);
	assert(data.target==native and #data.chunks>1,"The real check reply must queue multiple chunks under the native spelling");
	assert(data.chunks[1]:sub(1,6)=="chars,","The actual check handler must generate the character-list reply");
	assert(h.api.sending[logical]==nil,"Logical identity must not become the transport queue key");
	acknowledgeAll(h,native,native,false);
	for _,message in ipairs(h.outgoing) do assert(message.target==native,"The reply target must preserve the original accented name"); end
	assert(next(h.api.responses)==nil,"The first-sync response queue must finish");
	assert(h.linked[logical] and h.linked[native]==nil and next(h.linked)==logical,"First sync must preserve the original logical link key");
end);
test("An explicit remote link authorizes an uncached accented native sender", function()
	local h=fixture("forever");
	local native="Émily Star";
	local target=native.."-Remote Realm";
	local logical=assert(h.api.normalize(target));
	h.api.link(target);
	assert(logical=="ÉMily Star-RemoteRealm" and h.linked[logical] and next(h.linked)==logical,"The actual popup must store the explicit remote logical key");
	assert(next(h.characters)==nil,"No saved native spelling may assist this authorization");
	local initialRequests=#h.outgoing;
	-- Generate a real multi-chunk check response without caching this sender's identity.
	for i=1,20 do h.characters["Player-0001-000000"..i]={lastPlayed=1000}; end
	h.linked[logical]=false;
	h:chat(native,"check,Player-0001-99999999,1");
	assert(next(h.api.responses)==nil,"A disabled remote link must not authorize its native sender");
	h.linked[logical]=true;
	h:chat("Other Surname","check,Player-0001-99999999,1");
	assert(next(h.api.responses)==nil,"An unrelated native sender must not match the remote link");
	h:chat(native,"check,Player-0001-99999999,1");
	assert(h.api.responses[native],"The explicit remote logical link must authorize the original accented native sender");
	h:step(); h:step();
	local id,data=pending(h,native);
	assert(data.target==native and #data.chunks>1 and data.chunks[1]:sub(1,6)=="chars,");
	assert(h.api.sending[target]==nil and h.api.sending[logical]==nil);
	h.linked[logical]=false;
	h:chat(native,"ack,"..id..",1");
	assert(data.acks[1]==nil,"A disabled remote link must not authorize an ACK");
	h.linked[logical]=true;
	h:chat("Other Surname","ack,"..id..",1");
	assert(data.acks[1]==nil,"An unrelated sender must not acknowledge the native queue");
	acknowledgeAll(h,native,native,false);
	for i=initialRequests+1,#h.outgoing do assert(h.outgoing[i].target==native,"Replies must retain the original native sender spelling"); end
	assert(next(h.api.responses)==nil,"The remote first-sync response queue must finish");
	assert(h.linked[logical] and h.linked[native]==nil and next(h.linked)==logical,"Native transport must not rewrite the explicit remote link");
end);

test("Forever immediate sends use native full names", function()
	local h=fixture("forever");
	for _, target in ipairs({logicalTarget, nativeTarget, "First Last-RemoteRealm"}) do
		h.api.send(target, "test", "small");
		local message=h.outgoing[#h.outgoing]; assert(message.target == nativeTarget and message.channel == "WHISPER" and message.message == "small");
	end
	assert(next(h.api.sending) == nil);
end);
test("Forever linked logical realm remains distinct from native transport", function()
	local h=fixture("forever"); h.linked[logicalTarget]=true;
	h.api.send(logicalTarget, "big", string.rep("x",600));
	assert(h.api.sending[nativeTarget] and h.api.sending[logicalTarget] == nil);
	local id,data=pending(h,nativeTarget); assert(#data.chunks==3);
	h:step(); assert(h.outgoing[1].target==nativeTarget);
	h:chat("Other Surname", "ack,"..id..",1"); assert(data.acks[1]==nil);
	h:chat(nativeTarget, "ack,"..id..",1"); assert(data.acks[1]);
	local row=h:row(nativeTarget); row.OnUpdate(row); assert(row.progress==1 and row.total==3 and row.datalink==nativeTarget);
	---@type ATTTooltipLine[]
	local info={}; row.OnTooltip(row,info); local found=false; for _,line in ipairs(info) do if line.right=="1/3" then found=true; end end; assert(found);
	for i=2,#data.chunks do h:step(); h:chat(nativeTarget,"ack,"..id..","..i); assert(data.acks[i]); end
	h:step(); h:finish(); assert(h.api.sending[nativeTarget]==nil);
	assert(h.linked[logicalTarget] and h.linked[nativeTarget]==nil, "Transport must not rewrite logical links");
end);
test("Forever receive chunks and ACKs share the native sender key", function()
	local h=fixture("forever"); h.linked[logicalTarget]=true;
	local received;
	-- Capture the sender and reassembled payload dispatched by the production handler.
	h.api.handlers.probe=function(_,sender,content) received={sender,content[2]}; end;
	h:chat(nativeTarget, "chunk`99`1`2`probe,hel");
	assert(h.api.receiving[nativeTarget][99].chunks[1]=="probe,hel");
	assert(h.outgoing[1].target==nativeTarget and h.outgoing[1].message=="ack,99,1");
	local row=h:row(nativeTarget); row.OnUpdate(row); assert(row.progress==1 and row.total==2);
	h:chat(nativeTarget, "chunk`99`2`2`lo");
	assert(received[1]==nativeTarget and received[2]=="hello"); assert(h.api.receiving[nativeTarget]==nil);
	assert(h.outgoing[2].target==nativeTarget and h.outgoing[2].message=="ack,99,2");
end);
test("Forever queued responses keep transport keys through chunking", function()
	local h=fixture("forever"); h.linked[logicalTarget]=true;
	-- Queue a large reply through the production response scheduler and sender.
	h.api.handlers.probe=function(_,sender,content,responses) table.insert(responses,{detail="reply",msg=string.rep("r",600)}); end;
	h:chat(nativeTarget, "probe,hello"); assert(h.api.responses[nativeTarget]);
	h:step(); h:step(); assert(h.api.sending[nativeTarget] and h.api.responses[nativeTarget][1]==nil);
	acknowledgeAll(h,nativeTarget,nativeTarget,false);
	for _,message in ipairs(h.outgoing) do assert(message.target==nativeTarget); end
end);
test("Forever actual queue UI cancels by transport key", function()
	local h=fixture("forever"); h.linked[logicalTarget]=true;
	h.api.send(logicalTarget,"cancel",string.rep("x",600));
	h:chat(nativeTarget,"chunk`99`1`2`probe,hel");
	local row=h:row(nativeTarget); row.OnUpdate(row); assert(row.progress==1 and row.total==5);
	assert(row.OnClick({ref=row,GetParent=row.GetParent},"RightButton"));
	assert(h.api.sending[nativeTarget]==nil and h.api.receiving[nativeTarget]==nil); assert(h.linked[logicalTarget]);
	h:finish();
end);
for _,name in ipairs({"Solo", "Dash-Name", "Milo River-Song"}) do
	test("Known Forever complete name " .. name .. " is preserved throughout transport", function()
		local h=fixture("forever");
		local character={name=name,realm="Remote Realm",Identifier="unchanged",Spells={[123]=true}};
		h.characters.known=character;
		local logical=h.api.normalize(character.name,character.realm);
		---@cast logical string
		h.linked[logical]=true;
		for _,target in ipairs({logical,name,name.."-"..character.realm}) do
			h.api.send(target,"direct","small");assert(h.outgoing[#h.outgoing].target==name,"Known native complete name was reinterpreted");
		end
		h.api.send(logical,"chunks",string.rep("x",600));local id,data=pending(h,name);assert(h.api.sending[logical]==nil);
		h:step();assert(h.outgoing[#h.outgoing].target==name);
		h:chat(name,"ack,"..id..",1");assert(data.acks[1],"Known native sender was not authorized or ACK key mismatched");
		h:chat(name,"chunk`99`1`2`probe,hel");assert(h.api.receiving[name][99].chunks[1]=="probe,hel");
		assert(h.outgoing[#h.outgoing].target==name and h.outgoing[#h.outgoing].message=="ack,99,1");
		local row=h:row(name);row.OnUpdate(row);assert(row.progress==2 and row.total==5 and row.datalink==name);
		row.OnClick({ref=row,GetParent=row.GetParent},"RightButton");assert(h.api.sending[name]==nil and h.api.receiving[name]==nil);h:finish();
		assert(h.linked[logical] and h.linked[name]==nil,"Known native transport must preserve the logical link key");
		assert(character.name==name and character.realm=="Remote Realm" and character.Identifier=="unchanged" and character.Spells[123],"Transport lookup must not mutate saved identity or collection data");
	end);
end
test("Known hyphenated native names do not authorize a different suffix", function()
	local h=fixture("forever");
	local native="Milo River-Song";
	h.characters.known={name=native,realm="Remote Realm"};
	local logical=assert(h.api.normalize(native,"Remote Realm"));
	h.linked[logical]=true;
	h.api.send(logical,"chunks",string.rep("x",600));
	local id,data=pending(h,native);
	h:chat("Milo River-Stone","ack,"..id..",1");
	assert(data.acks[1]==nil,"Authorization must compare the entire native name, including its hyphenated suffix");
	h:chat("Milo River-Stone","check,Player-0001-99999999,1");
	assert(next(h.api.responses)==nil,"A different hyphenated native name must not receive a check reply");
	acknowledgeAll(h,native,native,false);
end);
test("Disabled logical links do not authorize ACKs", function()
	local h=fixture("forever"); h.linked[logicalTarget]=false;
	h.api.send(logicalTarget,"big",string.rep("x",600));local id,data=pending(h,nativeTarget);
	h:chat(nativeTarget,"ack,"..id..",1");assert(data.acks[1]==nil);
end);
test("Addon channel and prefix filters remain active", function()
	local h=fixture("forever");h.linked[logicalTarget]=true;h.api.send(logicalTarget,"big",string.rep("x",600));local id,data=pending(h,nativeTarget);
	h.api.events.CHAT_MSG_ADDON({},"OTHER","ack,"..id..",1","WHISPER",nativeTarget);
	h.api.events.CHAT_MSG_ADDON({},"ATTSYNC","ack,"..id..",1","PARTY",nativeTarget);
	assert(data.acks[1]==nil);
end);
test("255-byte messages send directly; larger messages queue", function()
	local h=fixture("forever"); h.api.send(logicalTarget,"direct",string.rep("d",255)); assert(#h.outgoing==1 and next(h.api.sending)==nil);
	h.api.send(logicalTarget,"queued",string.rep("q",256));local _,data=pending(h,nativeTarget);assert(#data.chunks==2);
end);
for _,mode in ipairs({"retail","classic"}) do
	test(mode .. " resolves saved realm aliases before sending a sync check", function()
		-- The same account can be online and explicitly linked by a short or unnormalized name.
		for _,key in ipairs({"Petra", "Petra-Moon Guard", "Petra-MoonGuard", "Petra-Moonguard"}) do
			local h = fixture(mode, false, "Moon Guard");
			h.characters.alt = {guid="alt", name="Petra", realm="Moon Guard"};
			h.accounts.alt = 42;
			h.linked[key] = true;
			h.api.loadWindow(true);
			h.api.broadcast();
			assert(#h.battleNet == 1 and h.battleNet[1].target == 42 and #h.outgoing == 0, key);
			h.api.click(key);
			assert(#h.battleNet == 2 and h.battleNet[2].target == 42 and #h.outgoing == 0, key);
			h.accounts.alt = nil;
			h.api.broadcast();
			assert(#h.outgoing == 1 and h.outgoing[1].target == "Petra-MoonGuard", key);
			h.accounts.alt = 42;
			h.api.loadWindow(false);
			h.api.broadcast();
			assert(#h.battleNet == 2 and #h.outgoing == 2 and h.outgoing[2].target == "Petra-MoonGuard", key);
			assert(h.linked[key] == true, "Resolving a link must not rewrite its saved key");
		end
	end);
	test(mode .. " keeps a namesake on another realm separate from a local link", function()
		local h = fixture(mode, false, "Moon Guard");
		h.characters.remote = {guid="remote", name="Petra", realm="Outland"};
		h.characters.near = {guid="near", name="Petra", realm="MoonGuard"};
		h.accounts.remote = 17;
		h.api.loadWindow(true);
		h.api.link("Petra");
		assert(h.outgoing[1].target == "Petra-MoonGuard");
		h.api.broadcast();
		assert(#h.battleNet == 1 and h.battleNet[1].target == 17);
		assert(#h.outgoing == 2 and h.outgoing[2].target == h.api.normalize("Petra", "MoonGuard"));
	end);
	test(mode .. " target and sender realm syntax is unchanged", function()
		local h=fixture(mode);local target="Alice-Remote Realm";h.linked[target]=true;
		h.api.send(target,"direct","small");assert(h.outgoing[1].target==target);
		h.api.send(target,"big",string.rep("x",600));assert(h.api.sending[target]);
		acknowledgeAll(h,target,target,false);
		for _,message in ipairs(h.outgoing) do assert(message.target==target); end
	end);
end
test("Forever Battle.net IDs and ACKs stay numeric", function()
	local h=fixture("forever");h.linked[88]=true;
	h.api.bnet(88,"direct",string.rep("d",4050));assert(h.battleNet[1].target==88 and next(h.api.sending)==nil);
	h.api.bnet(88,"big",string.rep("b",4051));local id,data=pending(h,88);assert(#data.chunks==2 and h.api.sending["88"]==nil);
	local row=h:row(88);assert(row.text=="88" and row.datalink==88);row.OnUpdate(row);assert(row.progress==0 and row.total==2);
	h:step();h:bn(88,"ack,"..id..",1");assert(data.acks[1]);row.OnUpdate(row);assert(row.progress==1 and row.total==2);
	h:step();h:bn(88,"ack,"..id..",2");assert(data.acks[2]);h:step();h:finish();assert(h.api.sending[88]==nil);
	assert(#h.outgoing==0);for _,message in ipairs(h.battleNet) do assert(type(message.target)=="number" and message.target==88);end
end);
test("Battle.net queue cancellation preserves numeric target keys", function()
	local h=fixture("forever");h.linked[88]=true;h.api.bnet(88,"big",string.rep("b",4051));
	local row=h:row(88);row.OnClick({ref=row,GetParent=row.GetParent},"RightButton");assert(h.api.sending[88]==nil and h.linked[88]);h:finish();
end);
print("PASS character whispers: " .. count .. " integration scenarios");
