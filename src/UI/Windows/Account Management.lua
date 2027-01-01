-- App locals
local _, app = ...;
local L = app.L;
local GetProgressColorText = app.Modules.Color.GetProgressColorText;

-- Global locals
local ipairs, pairs, tonumber, time, type, tinsert, tremove, math_floor, tsort
	= ipairs, pairs, tonumber, time, type, tinsert, tremove, math.floor, table.sort;
local BNGetInfo, C_BattleNet, C_ChatInfo, RequestTimePlayed
	= BNGetInfo, C_BattleNet, C_ChatInfo, RequestTimePlayed;
local SendGameData = app.WOWAPI.SendGameData;

-- Suppress the user-visible time played chat print when we request it programmatically.
-- Inspired by Broker_PlayedTime addon
local suppressTimePlayed = false;
if ChatFrameUtil and ChatFrameUtil.DisplayTimePlayed then
	local _orig_DisplayTimePlayed = ChatFrameUtil.DisplayTimePlayed
	function ChatFrameUtil.DisplayTimePlayed(chatFrame, totalTime, levelTime)
		if suppressTimePlayed then
			suppressTimePlayed = false
			return
		end
		return _orig_DisplayTimePlayed(chatFrame, totalTime, levelTime)
	end
else
	local _orig_ChatFrame_DisplayTimePlayed = ChatFrame_DisplayTimePlayed
	ChatFrame_DisplayTimePlayed = function(...)
		if suppressTimePlayed then
			suppressTimePlayed = false
			return
		end
		return _orig_ChatFrame_DisplayTimePlayed(...)
	end
end

-- Temporary cache variables (these get replaced in OnLoad!)
local AccountWideData, CharacterData, CurrentCharacter, LinkedCharacters, OnlineAccounts, SilentlyLinkedCharacters = {}, {}, {}, {}, {}, {}

local DebugOutput
local function OnDebugOutputToggled(row, button, toggleID, saved)
	DebugOutput = saved
end
local function DebugPrint(...)
	if not DebugOutput then return end
	app.print(...)
end

-- Cache some globals SavedVariables!
local cachedTotalTimePlayed;
app:RegisterFuncEvent("TIME_PLAYED_MSG", function(totalTimePlayed)
	if CurrentCharacter then
		CurrentCharacter.totalTimePlayed = totalTimePlayed;
		CurrentCharacter.lastTimePlayedRecorded = time();
	else
		cachedTotalTimePlayed = totalTimePlayed;
	end
end);
app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData, characterData)
	CurrentCharacter = currentCharacter
	AccountWideData = accountWideData
	CharacterData = characterData
	local now = time();
	if cachedTotalTimePlayed then
		currentCharacter.totalTimePlayed = cachedTotalTimePlayed;
		currentCharacter.lastTimePlayedRecorded = now;
	elseif not currentCharacter.totalTimePlayed then
		currentCharacter.lastTimePlayedRecorded = 0;
		currentCharacter.totalTimePlayed = 0;
	end
	if (now - (currentCharacter.lastTimePlayedRecorded or 0)) > 3600 then
		suppressTimePlayed = true;
		RequestTimePlayed();
	end
end)
-- Module locals
local AddonMessagePrefix, MESSAGE_HANDLERS, EnableBattleNet = "ATTSYNC", {}, true;
local uid, pendingReceiveChunksForUser, pendingSendChunksForUser, pendingSendResponsesForUser = 1, {}, {}, {};
local function ProcessSendChunks()
	local any;
	repeat
		repeat
			any = false;
			for key,user in pairs(pendingSendChunksForUser) do
				for uid,pendingChunk in pairs(user) do
					-- Acquire the cooldown and see if we're still on cooldown.
					local cooldown = pendingChunk.cooldown;
					if cooldown > time() then
						-- We're still on cooldown. Don't do anything this cycle.
					else
						-- Off cooldown! do something!
						local acks = pendingChunk.acks;
						local chunks = pendingChunk.chunks;
						local chunkCount = #chunks;
						local finished = true;
						for i=1,chunkCount,1 do
							if not acks[i] then
								-- We found one that hasn't been acknowledged yet.
								pendingChunk.method(pendingChunk.target, "chunk`" .. pendingChunk.uid .. "`" .. i .. "`" .. chunkCount .. "`" .. chunks[i]);
								app:GetWindow("Account Management"):Rebuild();
								finished = false;
								break;
							end
						end
						if finished then
							user[uid] = nil;
							app:GetWindow("Account Management"):Rebuild();
						else
							-- Reset the cooldown
							pendingChunk.cooldown = time() + 10;
						end
					end
					any = true;
					break;
				end
				if any then
					break;
				else
					pendingSendChunksForUser[key] = nil;
				end
			end
			coroutine.yield();
		until(not any);
		for key,user in pairs(pendingSendResponsesForUser) do
			for uid,pendingResponse in pairs(user) do
				local responses = pendingResponse.responses;
				local responseCount = #responses;
				local index = pendingResponse.index;
				local response = responses[index];
				pendingResponse.method(pendingResponse.target, response.detail, response.msg);
				if index == responseCount then
					user[uid] = nil;
				else
					index = index + 1;
					pendingResponse.index = index;
				end
				any = true;
			end
			if any then
				break;
			else
				pendingSendResponsesForUser[key] = nil;
			end
		end
		coroutine.yield();
	until(not any);
	app:GetWindow("Account Management"):Rebuild();
end
local function QueueSendChunks(method, target, detail, chunks)
	local pending = pendingSendChunksForUser[target];
	if not pending then
		pending = {};
		pendingSendChunksForUser[target] = pending;
	end
	local pendingChunk = {
		method = method,
		target = target,
		chunks = chunks,
		detail = detail or UNKNOWN,
		cooldown = 0,
		acks = {},
		uid = uid,
	};
	app.print("Starting sync for " .. pendingChunk.detail .. " with " .. target);
	pending[uid] = pendingChunk;
	uid = uid + 1;
	app:StartATTCoroutine("Sync_ProcessSendChunks", ProcessSendChunks);
end
local function SortByResponseLength(a, b)
	local amsg = a.msg;
	local bmsg = b.msg;
	return amsg and bmsg and #amsg < #bmsg;
end
local function QueueSendResponses(method, target, responses)
	local pending = pendingSendResponsesForUser[target];
	if not pending then
		pending = {};
		pendingSendResponsesForUser[target] = pending;
	end
	local pendingResponse = {
		method = method,
		target = target,
		responses = responses,
		index = 1,
	};
	tsort(responses, SortByResponseLength);
	pending[uid] = pendingResponse;
	uid = uid + 1;
	app:StartATTCoroutine("Sync_ProcessSendChunks", ProcessSendChunks);
end
local function ReceiveChunk(method, sender, uid, chunkIndex, chunkCount, chunk)
	local pending = pendingReceiveChunksForUser[sender];
	if not pending then
		pending = {};
		pendingReceiveChunksForUser[sender] = pending;
	end
	local data = pending[uid];
	if not data then
		data = {};
		data.chunks = {};
		data.count = chunkCount;
		pending[uid] = data;
	end
	local chunks = data.chunks;
	chunks[chunkIndex] = chunk;
	method(sender, "Ack " .. uid, "ack," .. uid .. "," .. chunkIndex);
	if chunkCount > 1 then
		app.print("Syncing Data Chunk [" .. uid .. "] " .. chunkIndex .. " of " .. chunkCount .. "...");
		app:GetWindow("Account Management"):Rebuild();
	end

	-- Check if we're finished
	local count = 0;
	for key,ignored in pairs(chunks) do
		count = count + 1;
	end
	if count >= chunkCount then
		-- Oh hey we have all of the chunks! Build the message!
		local message = chunks[1];
		for i=2,chunkCount,1 do
			message = message .. chunks[i];
		end
		if chunkCount > 1 then
			app.print("Finished Syncing Data Chunk [" .. uid .. "]!");
			app:GetWindow("Account Management"):Rebuild();
		end
		pending[uid] = nil;

		-- Check to see if there are any pending receives remaining
		local any = false;
		for uid,chunks in pairs(pending) do
			if chunks then
				any = true;
				break;
			end
		end
		if not any then pendingReceiveChunksForUser[sender] = nil; end
		app:GetWindow("Account Management"):Rebuild();
		return message;
	end
end
local function SendMessageChunks(method, target, detail, msg, chunksize)
	-- Convert the message table to a string if necessary
	if type(msg) == "table" then
		if #msg < 1 then return false; end
		local str = msg[1];
		for i,cmd in ipairs(msg) do
			str = str .. "," .. cmd;
		end
		msg = str;
	end
	local encodedLength = msg:len();
	if encodedLength > chunksize then
		-- When the message exceeds the length, we have to cut it into sections and deliver it as a set of chunks.
		--print("Encoded Message exceeded maximum (" .. chunksize .. "): ", encodedLength);
		local chunks = {};
		chunksize = chunksize - 32;	-- extra chunk information in each chunk message takes some space
		for i=1,encodedLength,chunksize do
			local chunk;
			local j = i + chunksize - 1;
			if j >= encodedLength then
				chunk = msg:sub(i, encodedLength);
			else
				chunk = msg:sub(i, j);
			end
			chunks[#chunks+1] = chunk
		end
		QueueSendChunks(method, target, detail, chunks);
		-- app.PrintDebug("Generated " .. #chunks .. " chunks for encoded string!");
	else
		method(target, msg);
	end
end
--- Logical character identifier, native whisper name, or Battle.net game-account ID.
---@alias ATTAccountTransportKey string|number
--- Confirmed regional names keep their exact spelling when the lookup key is insufficient.
---@alias ATTLinkedCharacters table<ATTAccountTransportKey, boolean|string>

local GetCharacterWhisperTarget;
local function _SendAddonMessage(target, msg)
	DebugPrint("SEND.MSG",target,msg:len(),msg:sub(1, 500))
	C_ChatInfo.SendAddonMessage(AddonMessagePrefix, msg, "WHISPER", target);
end
--- Use the exact sender or a resolved name as the key for both the whisper and its acknowledgements.
---@param target string # Native whisper address.
---@param detail string? # Queue label.
---@param msg string|string[] # Message or commands to send.
local function SendWhisper(target, detail, msg)
	SendMessageChunks(_SendAddonMessage, target, detail, msg, 255);
end
--- Sends an account-sync whisper, queuing chunks when the message exceeds the payload limit.
--- Regionally unique names use native full names before the queue key is chosen.
---@param target string # Character name or ATT name-realm identifier.
---@param detail string|nil # Label shown for queued messages.
---@param msg string|string[] # Message text or commands to encode.
local function SendAddonMessage(target, detail, msg)
	SendWhisper(GetCharacterWhisperTarget(target), detail, msg);
end
local function _SendBattleNetMessage(target, msg)
	DebugPrint("SEND.NET",target,msg:len(),msg:sub(1, 500))
	SendGameData(target, AddonMessagePrefix, msg);
end
local function SendBattleNetMessage(target, detail, msg)
	SendMessageChunks(_SendBattleNetMessage, target, detail, msg, 4050);	-- wiki reports 4078 is max
end
local function SplitString(separator, text)
	local sep, res = separator or '%s', {}
	text:gsub('[^'..sep..']+', function(x) res[#res+1] = x end);
	return res;
end
-- Like SplitString, but keeps empty fields so positional data (e.g. a blank realm) stays aligned.
-- The separator must be a single non-magic character.
local function SplitStringKeepEmpty(separator, text)
	local res = {};
	for x in (text .. separator):gmatch("(.-)" .. separator) do res[#res+1] = x end
	return res;
end
local function TrimString(str)
	return str and str:gsub("^%s*(.-)%s*$", "%1");
end
local function CamelCaseName(str)
	if not str or str == "" then return str; end
	str = TrimString(str):lower();
	-- Pass only the name to callers. The replacement count from gsub is not part of a link.
	str = str:gsub("(%a)([%w]*)", function(first, rest)
		return first:upper() .. rest;
	end);
	return str;
end
--- Saved character record containing identity, a derived Identifier, and account-sync metadata.
--- Read and updated by Summary serialization and linked-character lookups.
---@class ATTAccountCharacter: ATTCharacterIdentity
---@field Identifier? string # Normalized lookup key. A regional name needs no realm suffix.
---@field battleTag? string # Battle tag of the character's account.
---@field gameAccountID? integer # Session-local Battle.net address, cleared when offline.
---@field factionID? FactionID # Character faction ID.
---@field lvl? number # Character level.
---@field classID? ClassID # Character class ID.
---@field class? string # Class token used by class metadata and colors.
---@field raceID? RaceID # Character race ID.
---@field lastPlayed? number # Timestamp of the character's last login or update.
---@field Deaths? number # Recorded character death count.

--- A regional name is the entire address only when the client hides realms.
---@return boolean? enabled
local function UsesNativeNames()
	return app.HasRegionalUniqueNames and CurrentCharacter and CurrentCharacter.realm == "";
end

--- Build a lookup key while preserving spaces within complete names.
--- An explicit realm argument keeps the entire name. Missing realms default to the current realm.
---@param identifier string|number|nil # Complete name or combined identifier; non-strings are rejected.
---@param ... string|nil # Optional explicit realm, including nil for the current realm.
---@return string? identifier # Normalized name with a realm only when applicable.
---@return string? name # Complete name, retaining the native spelling on realm-less clients.
local function NormalizeLinkedCharacterIdentifier(identifier, ...)
	if type(identifier) ~= "string" or identifier == "" then return; end
	local name, realm = identifier, ...;
	if UsesNativeNames() and (realm == nil or (type(realm) == "string" and not realm:find("%S"))) then
		-- A hyphen in a native surname is not a realm separator.
		name = TrimString(name);
		if name ~= "" then return CamelCaseName(name), name; end
		return;
	end
	if select("#", ...) == 0 then
		identifier = TrimString(identifier);
		name = identifier;
		local separator = identifier:find("-", 1, true);
		if separator then
			name, realm = identifier:sub(1, separator - 1), identifier:sub(separator + 1);
		end
	end
	name = CamelCaseName(name);
	if not name or name == "" then return; end
	if realm ~= nil then
		if type(realm) ~= "string" then return; end
		realm = TrimString(realm);
	end
	if not realm or realm == "" then
		realm = CurrentCharacter and CurrentCharacter.realm;
	end
	if type(realm) ~= "string" then return; end
	realm = CamelCaseName(realm);
	if realm == "" then
		-- Forever reports no realm name, so its characters are identified by their complete name alone.
		if app.IsForever then return name, name; end
		return;
	end
	return name .. "-" .. realm:gsub("%s+", ""), name;
end
--- Derive the current lookup key without mistaking an old first-name/surname pair for a full name.
---@param character ATTAccountCharacter # GUID-keyed character record.
---@return string? key
local function GetSavedCharacterIdentifier(character)
	if not UsesNativeNames() then return (NormalizeLinkedCharacterIdentifier(character.name, character.realm)); end
	local name = character.name;
	if type(name) ~= "string" then return; end
	if character.realm and character.realm ~= "" and not name:find("%S%s+%S") then return; end
	return (NormalizeLinkedCharacterIdentifier(name));
end

--- Keep the exact spelling when a boolean link would lose it or resemble an old name-realm key.
---@param links ATTLinkedCharacters
---@param key string # Normalized lookup key.
---@param name string # Complete name supplied by the user or the saved character.
local function SaveNativeLink(links, key, name)
	links[key] = (name ~= key or name:find("-", 1, true)) and name or true;
end

--- Get a previous address from the same GUID, before the window rebuilds its identifier.
---@param character ATTAccountCharacter
---@return string? key # Previous name-realm or first-name/surname key.
local function GetLegacyCharacterKey(character)
	local realm = character.realm;
	-- Summary sends the literal REALM when a peer has no realm information.
	if realm == "REALM" then return; end
	if type(realm) == "string" and realm:find("%S") then
		return (NormalizeLinkedCharacterIdentifier(character.name, realm));
	end
	local cached, name = character.Identifier, character.name;
	if type(cached) == "string" and type(name) == "string" and cached:find("-", 1, true)
		and cached:lower() ~= name:lower() then return cached; end
end

--- Verify the two legacy formats against a complete name reported for this GUID.
---@param key string # Native full name normalized for lookup.
---@param old string # Previous address in lowercase.
---@return boolean matches
local function MatchesLegacyCharacterKey(key, old)
	local first, surname = key:match("^(%S+)%s+(.+)$");
	if not first then return false; end
	local prefix = key:lower() .. "-";
	if #old > #prefix and old:sub(1, #prefix) == prefix then return true; end
	-- A surname once treated as a realm lost its internal spaces during normalization.
	local split = NormalizeLinkedCharacterIdentifier(first, surname);
	return split ~= nil and split:lower() == old;
end

--- Move only unambiguous enabled links. Character records and their GUID keys stay untouched.
---@param characters table<string, ATTAccountCharacter> # Saved records from the account fix runner or sync.
---@param links ATTLinkedCharacters # Saved explicit links, before implicit Battle.net lookups.
---@param updated? ATTAccountCharacter # On a late Summary only this record can gain a link.
---@param previous? string # Its old key before the Summary replaced the cached identity.
function app.MigrateForeverCharacterLinks(characters, links, updated, previous)
	local aliases = {};
	for key,enabled in pairs(links) do
		if type(key) == "string" then
			-- Case variants, disabled entries and confirmed native names block a move.
			local id = key:lower();
			aliases[id] = enabled == true and aliases[id] == nil and key or false;
		end
	end
	if not next(aliases) or (previous and not aliases[previous:lower()]) then return; end

	-- Count all owners before editing links. An old address can itself be a native hyphenated name.
	local owners, moves = {}, {};
	for _,character in pairs(characters) do
		local name = character.name;
		if type(name) == "string" and name:find("%S") then
			local key = CamelCaseName(name);
			local id = key:lower();
			owners[id] = (owners[id] or 0) + 1;
			local old = character == updated and previous or GetLegacyCharacterKey(character);
			if old then
				old = old:lower();
				owners[old] = (owners[old] or 0) + 1;
				if aliases[old] and (not updated or updated == character) and MatchesLegacyCharacterKey(key, old) then
					moves[old] = name;
				end
			end
		end
	end
	for old,name in pairs(moves) do
		local key = CamelCaseName(name);
		local id = key:lower();
		-- Respect existing destinations, including disabled links and user-confirmed spellings.
		if owners[old] == 1 and owners[id] == 1 and aliases[id] == nil then
			SaveNativeLink(links, key, name);
			links[aliases[old]] = nil;
		end
	end
end

--- Maps logical identifiers to regionally unique native full names, preserving native spelling.
--- Numeric IDs and traditional name-realm identifiers pass through unchanged.
---@overload fun(identifier: string): string
---@overload fun(identifier: number): number
---@param identifier ATTAccountTransportKey # Native full name, ATT name-realm identifier, or Battle.net game-account ID.
---@return ATTAccountTransportKey target # Whisper recipient with original native spelling; numeric IDs pass through.
GetCharacterWhisperTarget = function(identifier)
	if not app.HasRegionalUniqueNames or type(identifier) ~= "string" then return identifier; end
	identifier = TrimString(identifier);
	if UsesNativeNames() then return identifier; end
	local normalizedIdentifier = NormalizeLinkedCharacterIdentifier(identifier);
	local knownName;
	for _,character in pairs(CharacterData) do
		if type(character.name) == "string" and character.name ~= "" then
			-- Native full names take precedence over interpreting name punctuation.
			if identifier == character.name then return character.name; end
			local qualified = NormalizeLinkedCharacterIdentifier(character.name, character.realm);
			if qualified and (identifier == qualified or normalizedIdentifier == qualified) then
				knownName = character.name;
			end
		end
	end
	-- Preserve native spelling before a saved character record is available.
	local name = TrimString(identifier:match("^[^-]+"));
	return knownName or name or identifier;
end
--- Index names once per broadcast or list rebuild. A reconnect can change the local region.
---@param target? string # When checking a single sender only track that name.
---@return table<string, ATTAccountCharacter|false> matches # False blocks a known foreign or ambiguous name.
local function IndexLinkedCharacters(target)
	local matches = {};
	local regional = UsesNativeNames();
	for _,character in pairs(CharacterData) do
		-- A Summary invalidates this key when a character changes name or realm.
		if not character.Identifier then character.Identifier = GetSavedCharacterIdentifier(character); end
		local key = character.Identifier;
		if key and (not target or key == target) then
			if regional then
				matches[key] = app.SelectRegionalCharacter(matches[key], character);
			else
				-- "Moon Guard" and "MoonGuard" can produce different casing for the same realm.
				matches[key:lower()] = character;
			end
		end
	end
	return matches;
end

--- Resolve a link for the list, manual checks, and automatic sync.
---@param key ATTAccountTransportKey # Numeric Battle.net IDs use a separate transport.
---@param matches? table<string, ATTAccountCharacter|false> # Shared lookup for a batch.
---@return string? address # Nil for disabled, ambiguous, or foreign-region links.
---@return ATTAccountCharacter? character # A saved match can supply a Battle.net address.
local function ResolveCharacterLink(key, matches)
	local value = LinkedCharacters[key];
	if not value or type(key) ~= "string" then return; end
	local address = key;
	local character;
	if UsesNativeNames() then
		if type(value) == "string" then
			if CamelCaseName(value) ~= key then return; end
			address = value;
		elseif key:find("-", 1, true) then
			-- A boolean entry could still be Name-Realm. Wait for evidence or an explicit relink.
			return;
		end
		character = (matches or IndexLinkedCharacters(key))[key];
	else
		-- A short or spaced link can refer to a character already contacted via Battle.net.
		local byName = matches or IndexLinkedCharacters();
		character = byName[key:lower()];
		if not character then
			local full = NormalizeLinkedCharacterIdentifier(key);
			character = full and byName[full:lower()];
		end
	end
	if character == false then return; end
	return address, character or CharacterData[key];
end

--- Checks whether a sender is allowed by the explicit or implicit linked-character entries.
--- Regionally unique senders match allowed native names using the logical links' normalization.
---@param identifier ATTAccountTransportKey # Character sender name or Battle.net game-account ID.
---@return boolean linked
local function IsLinkedCharacter(identifier)
	if type(identifier) == "string" and UsesNativeNames() then
		return ResolveCharacterLink(CamelCaseName(identifier)) ~= nil;
	end
	if LinkedCharacters[identifier] then return true end
	local fullIdentifier, shortIdentifier = NormalizeLinkedCharacterIdentifier(identifier);
	if (fullIdentifier and LinkedCharacters[fullIdentifier]) or (shortIdentifier and LinkedCharacters[shortIdentifier]) then return true; end
	if app.HasRegionalUniqueNames and type(identifier) == "string" then
		local nativeName = CamelCaseName(identifier);
		for linked,allowed in pairs(LinkedCharacters) do
			if allowed and type(linked) == "string" and CamelCaseName(GetCharacterWhisperTarget(linked)) == nativeName then return true; end
		end
	end
	return false;
end
local function UpdateBattleTags()
	-- Attempt to cache each character's battleTag if it is missing.
	if C_BattleNet and C_BattleNet.GetAccountInfoByGUID then
		for guid,character in pairs(CharacterData) do
			if character.battleTag == "TAG" then
				character.battleTag = nil
			end
			if not character.battleTag then
				-- We haven't updated this character since the patch, look it up!
				local accountInfo = C_BattleNet.GetAccountInfoByGUID(guid);
				if accountInfo then character.battleTag = accountInfo.battleTag; end
			end
		end
	end
end
--- Refresh session-only game account IDs without changing any explicit links.
---@return nil
local function UpdateOnlineAccounts()
	wipe(OnlineAccounts);
	-- Remove stale implicit IDs, keeping the player's BattleTag and the saved link table intact.
	for id in pairs(SilentlyLinkedCharacters) do
		if type(id) == "number" then SilentlyLinkedCharacters[id] = nil; end
	end
	local lookup = C_BattleNet and C_BattleNet.GetGameAccountInfoByGUID;
	for guid,character in pairs(CharacterData) do
		-- the Warband Cache has no real GUID to ask Battle.net about
		local account = lookup and not character.isWarbandCache and lookup(guid);
		local id = account and account.gameAccountID;
		character.gameAccountID = id;
		if id then
			SilentlyLinkedCharacters[id] = true;
			if character ~= CurrentCharacter and guid ~= app.GUID then OnlineAccounts[id] = character; end
		end
	end
end

--- Use the online account when possible. Character whispers cannot cross regions.
---@param character ATTAccountCharacter # Saved identity and current session transport.
---@param detail string? # Queue label.
---@param msg string|string[] # Message or commands to send.
---@param matches? table<string, ATTAccountCharacter|false> # Names resolved for this broadcast.
local function SendCharacterMessage(character, detail, msg, matches)
	if SendGameData and character.gameAccountID and EnableBattleNet then
		SendBattleNetMessage(character.gameAccountID, detail, msg);
		return;
	end
	local native = UsesNativeNames();
	local key = character.Identifier or GetSavedCharacterIdentifier(character);
	if not key then return; end
	if native and (matches or IndexLinkedCharacters(key))[key] ~= character then return; end
	SendAddonMessage(native and character.name or key, detail, msg);
end
local function GetSyncIdentityToken()
	local battleTag = CurrentCharacter and CurrentCharacter.battleTag;
	if battleTag and battleTag ~= "" then return battleTag; end
	return CurrentCharacter and CurrentCharacter.guid or UNKNOWN;
end
local function BroadcastMessage(detail, msg)
	-- Update the last played timestamp. This ensures the sync process does NOT destroy unsaved progress on this character.
	CurrentCharacter.lastPlayed = time();

	-- Cache some things related to BattleNet.
	UpdateBattleTags();
	UpdateOnlineAccounts();

	-- Deduplicate by saved record. Names alone can also identify a character in another region.
	local matches, sent = IndexLinkedCharacters(), {};
	for _,character in pairs(OnlineAccounts) do
		SendCharacterMessage(character, detail, msg, matches);
		sent[character] = true;
	end

	for key in pairs(LinkedCharacters) do
		local address, character = ResolveCharacterLink(key, matches);
		if address and not sent[character] then
			if character then
				SendCharacterMessage(character, detail, msg, matches);
				sent[character] = true;
			else
				SendAddonMessage(address, detail, msg);
			end
		end
	end
end

local IgnoredUnlinkedCharacters = {}
-- Only linked Senders are allowed to have processed incoming Messages
local function VerifyLinkedSender(sender)
	if not IsLinkedCharacter(sender) then
		if IgnoredUnlinkedCharacters[sender] then return end
		IgnoredUnlinkedCharacters[sender] = true
		app.print("Incoming Message from",sender,"was ignored because this Character was not Linked in this Account. Add this Character as a Linked Character in order to perform Sync functionality.")
		return
	end
	return true
end
local function ProcessAddonMessageText(self, sender, text, responses)
	for i,message in ipairs(SplitString("~", text)) do
		local content = SplitString(",", message);
		local handler = MESSAGE_HANDLERS[content[1]];
		if handler then
			DebugPrint("HANDLER." .. content[1],sender);
			-- app.PrintTable(content)
			handler(self, sender, content, responses);
		else
			app.print("Undefined handler", message);
		end
	end
end
local function ProcessAddonMessageMethod(self, method, sender, text)
	DebugPrint("RECEIVE",sender,text:sub(1, 500))
	if not VerifyLinkedSender(sender) then return end

	-- Check for chunks, which are gigantic sets of data.
	if text:sub(1, 6) == "chunk`" then
		local content = SplitString("`", text);
		local uid, chunkIndex, chunkCount, chunk =
			tonumber(content[2]), tonumber(content[3]), tonumber(content[4]), content[5];

		-- If we have finished receiving chunks for this UID, then return a text!
		text = ReceiveChunk(method, sender, uid, chunkIndex, chunkCount, chunk);
		if not text then return; end
	end

	-- Process the addon message and send back a response. (or several)
	local responses = {};
	ProcessAddonMessageText(self, sender, text, responses);
	if #responses > 0 then QueueSendResponses(method, sender, responses); end
end

-- Account Wide Data handlers
local function DefaultAccountWideDataHandler(data, key)
	if type(data) == "table" then
		wipe(data);
		for guid,character in pairs(CharacterData) do
			local characterData = character[key];
			if characterData then
				for index,_ in pairs(characterData) do
					data[index] = 2;
				end
			end
		end
	end
end
-- Some cached data is stored directly in AccountWideData... we have no reason to 'sync' those tables via the Recalculate function
local whiteListedFields = {
	Artifacts = true,
	AzeriteEssenceRanks = true,
	BattlePets = true,
	Conduits = true,
	Exploration = true,
	Factions = true,
	FirstCrafts = true,
	FlightPaths = true,
	Followers = true,
	GarrisonBuildings = true,
	ProfessionNodes = true,
	PVPRanks = true,
	Quests = true,
	Spells = true,
	Titles = true
}
-- Used for data which can be directly-cached as Account-learned or Character-learned
local function PartialSyncCharacterData(data, key)
	local characterData
	-- wipe account data saved based on character data
	for id,completion in pairs(data) do
		if completion == 2 then
			data[id] = nil
		end
	end
	for guid,character in pairs(CharacterData) do
		-- the Warband Cache only counts when the player chose to count it
		characterData = not (character.isWarbandCache and character.ignored) and character[key];
		if characterData then
			for id,_ in pairs(characterData) do
				-- character-based completion in account data saved as 2 for these types, if not already saved
				if not data[id] then
					data[id] = 2
				end
			end
		end
	end
end
-- Used for data which has Rank-based collection where a higher rank supercedes/implies collection of any lower ranks
local function RankSyncCharacterData(data, key)
	local characterData
	wipe(data);
	local oldRank;
	for guid,character in pairs(CharacterData) do
		characterData = character[key];
		if characterData then
			for index,rank in pairs(characterData) do
				oldRank = data[index];
				if not oldRank or oldRank < rank then
					data[index] = rank;
				end
			end
		end
	end
end
-- Account-Wide data storage:
-- 1 = This Thing is Account-Wide collected by Blizzard directly
-- 2 = This Thing is Account-Wide collected since 1+ Character has directly collected it
-- 3 = This Thing is Account-Wide collected since it is part of a situation where there's Faction-based differences (2 IDs) but completion of 1 ID is enough for Blizzard to "claim" Account-Wide collection (i.e. dual-Faction Achievements)
local AccountWideDataHandlers = setmetatable({
	Deaths = function(data)
		local deaths = 0;
		for guid,character in pairs(CharacterData) do
			if character.Deaths then
				deaths = deaths + character.Deaths;
			end
		end
		AccountWideData.Deaths = deaths;
	end,
	IGNORE_QUEST_PRINT = app.EmptyFunction,
	AzeriteEssenceRanks = RankSyncCharacterData,
	Quests = PartialSyncCharacterData,
	Toys = PartialSyncCharacterData,	-- CRIEVE NOTE: Prior to Legion, many items are stored as "ToyEventually".
}, {
	__index = function(t, key)
		return whiteListedFields[key] and DefaultAccountWideDataHandler or app.EmptyFunction;
	end,
});
if app.GameBuildVersion > 30000 or app.IsForever then
	AccountWideDataHandlers.Achievements = PartialSyncCharacterData;
	AccountWideDataHandlers.BattlePets = PartialSyncCharacterData;
	AccountWideDataHandlers.Mounts = PartialSyncCharacterData;
else
	whiteListedFields.Achievements = true;
	whiteListedFields.BattlePets = true;
	whiteListedFields.Mounts = true;
end
local function RecalculateAccountWideData(doPrints)
	if doPrints then app.print("Recalculating Account Data..."); end
	for key,data in pairs(AccountWideData) do
		AccountWideDataHandlers[key](data, key);
	end
	if doPrints then app.print("Account Data Recalculated successfully."); end
end
-- this step is EXTREMELY necessary for updating proper collection status of Account-Wide collectibles!
app.AddEventHandler("OnRecalculateDone", RecalculateAccountWideData)
local function DeserializeSequentialKeys(str)
	local values = SplitString(":", str);
	local keys = {};
	for i=1,#values,1 do
		local a,b = (">"):split(values[i]);
		if b then
			a = tonumber(a);
			b = tonumber(b);
			if (b - a) > 100000 then
				app:ShowPopupDialogWithMultiLineEditBox(L.ACCOUNT_MANAGEMENT_PARSE_ERROR_POPUP:format(str), nil, L.ACCOUNT_MANAGEMENT_PARSE_ERROR_TITLE);
				break;
			end
			for j=a,b,1 do
				keys[#keys + 1] = j;
			end
		else
			keys[#keys + 1] = tonumber(a);
		end
	end
	return keys;
end
local function SerializeSequentialKeys(keys)
	table.sort(keys);
	local rangeStart = keys[1];
	local nextValue = rangeStart;
	local str = "" .. rangeStart;
	for i,value in ipairs(keys) do
		if value ~= nextValue then
			nextValue = nextValue - 1;
			if value ~= nextValue then
				if rangeStart ~= nextValue then
					str = str .. ">" .. nextValue;
				end
				str = str .. ":" .. value;
				rangeStart = value;
			end
		end
		nextValue = value + 1;
	end
	if nextValue > rangeStart then
		nextValue = nextValue - 1;
		if rangeStart ~= nextValue then
			str = str .. ">" .. nextValue;
		end
	end
	--[[
	print(str);
	-- /dump ATTC.SerializeSequentialKeys({1,2,3,4,5,6,7,8,0,10,11,12,13,14,-9999,123,-12313,-1235,-56,-99,-1,98935,2342,111,123})
	local newkeys = DeserializeSequentialKeys(str);
	local dict = {};
	for i,o in ipairs(newkeys) do
		dict[o] = true;
	end
	local fails;
	for i,o in ipairs(keys) do
		if not dict[o] then
			fails = (fails and (fails .. ", ") or "FAILED: ") .. o;
		end
	end
	if fails then
		print("SERIALIZATION CHECK", fails);
	end
	]]--
	return str;
end
local function ShowSerializationDebugger()
	app:ShowPopupDialogWithMultiLineEditBox(L.ACCOUNT_MANAGEMENT_SERIALIZATION_DEBUGGER_TITLE, function(text)
		text = text:gsub("    ", "\t");	-- The WoW UI converts tab characters into 4 spaces in the English Client.
		DevTools_Dump(DeserializeSequentialKeys(text));
	end);
end
app.RecalculateAccountWideData = RecalculateAccountWideData;
app.DeserializeSequentialKeys = DeserializeSequentialKeys;
app.SerializeSequentialKeys = SerializeSequentialKeys;
app.ShowSerializationDebugger = ShowSerializationDebugger;

-- Data Handling
local maxTimeStamp = 9999999999999;
local ignoreField = app.EmptyFunction;
local typeList = { "number", "table", "string", "boolean" };
local typeListIDForType = {};
for i,t in ipairs(typeList) do
	typeListIDForType[t] = i;
end
-- Serialization
local ser, dser = {}, {}
do
local bit = bit32 or bit  -- WoW compatibility
local function idiv(a, b)
	return math.floor(a / b)
end

local ROW_BITS  = 128
local ROW_BYTES = idiv(ROW_BITS , 8)
local b64chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
local rowIdSep = "="
local rowEnd = "/"

local b64index = {}
for i = 1, #b64chars do
	b64index[b64chars:sub(i,i)] = i - 1
end
local function b64encode(bytes)
	local t = {}
	local n = #bytes
	local i = 1

	while i <= n do
		local b1 = bytes[i];     i = i + 1
		local b2 = bytes[i];     i = i + 1
		local b3 = bytes[i];     i = i + 1

		-- Compute 6-bit groups
		local n1 = bit.rshift(b1, 2)
		local n2 = bit.bor(bit.lshift(bit.band(b1, 3), 4), bit.rshift(b2 or 0, 4))
		local n3 = bit.bor(bit.lshift(bit.band(b2 or 0, 15), 2), bit.rshift(b3 or 0, 6))
		local n4 = bit.band(b3 or 0, 63)

		-- Always emit 4 chars, but replace with '=' when needed
		t[#t+1] = b64chars:sub(n1+1, n1+1)
		t[#t+1] = b64chars:sub(n2+1, n2+1)

		if b2 == nil then
			-- Only 1 byte input → 2 chars + '=='
			t[#t+1] = "="
			t[#t+1] = "="
		elseif b3 == nil then
			-- Only 2 bytes input → 3 chars + '='
			t[#t+1] = b64chars:sub(n3+1, n3+1)
			t[#t+1] = "="
		else
			-- Full 3 bytes → 4 chars
			t[#t+1] = b64chars:sub(n3+1, n3+1)
			t[#t+1] = b64chars:sub(n4+1, n4+1)
		end
	end

	return table.concat(t)
end
local function b64decode(str)
	local bytes = {}
	local n = #str
	local i = 1

	while i <= n do
		local c1 = b64index[str:sub(i,i)]; i = i + 1
		local c2 = b64index[str:sub(i,i)]; i = i + 1

		local c3char = str:sub(i,i)
		local c4char = str:sub(i+1,i+1)

		local c3 = b64index[c3char]
		local c4 = b64index[c4char]

		i = i + 2

		-- byte 1 (always present)
		local b1 = bit.bor(bit.lshift(c1, 2), bit.rshift(c2, 4))
		bytes[#bytes+1] = bit.band(b1, 0xFF)

		-- byte 2 (only if c3 is not padding)
		if c3char ~= "=" then
			local b2 = bit.bor(bit.lshift(bit.band(c2, 15), 4), bit.rshift(c3, 2))
			bytes[#bytes+1] = bit.band(b2, 0xFF)
		else
			-- c3 is padding → stop decoding this quartet
			break
		end

		-- byte 3 (only if c4 is not padding)
		if c4char ~= "=" then
			local b3 = bit.bor(bit.lshift(bit.band(c3, 3), 6), c4)
			bytes[#bytes+1] = bit.band(b3, 0xFF)
		else
			-- c4 is padding → stop decoding this quartet
			break
		end
	end

	return bytes
end

local function rleEncodeBytes(bytes)
	local out = {}
	local n = #bytes
	local i = 1

	while i <= n do
		local b = bytes[i]

		if b == 0 then
			-- compress zero run
			local run = 1
			while i + run <= n and bytes[i + run] == 0 and run < 255 do
				run = run + 1
			end
			out[#out+1] = 0      -- marker: zero-run
			out[#out+1] = run    -- run length
			i = i + run
		else
			-- emit raw byte
			out[#out+1] = b
			i = i + 1
		end
	end

	return out
end

local function rleDecodeBytes(bytes)
	local out = {}
	local n = #bytes
	local i = 1

	while i <= n do
		local b = bytes[i]

		if b == 0 then
			-- zero-run marker
			local run = bytes[i+1]
			for _ = 1, run do
				out[#out+1] = 0
			end
			i = i + 2
		else
			out[#out+1] = b
			i = i + 1
		end
	end

	return out
end

local function serializeSet(tbl)
	local rows = {}

	for value in pairs(tbl) do
		value = tonumber(value) or 0
		if value >= 1 and value <= 9999999 then
			local row = idiv(value - 1, ROW_BITS)
			local offset = (value - 1) % ROW_BITS

			local byteIndex = idiv(offset, 8) + 1
			local bitMask = bit.lshift(1, offset % 8)

			local rowData = rows[row]
			if not rowData then
				rowData = {}
				for i = 1, ROW_BYTES do rowData[i] = 0 end
				rows[row] = rowData
			end

			rowData[byteIndex] = bit.bor(rowData[byteIndex], bitMask)
		end
	end

	local parts = {}

	for rowIndex, rowData in pairs(rows) do
		-- RLE compress the byte array BEFORE Base64
		local rle = rleEncodeBytes(rowData)
		local encoded = b64encode(rle)

		parts[#parts+1] = rowIndex .. rowIdSep .. encoded
	end

	return table.concat(parts, rowEnd)
end
ser.bitarray = serializeSet

local function deserializeSet(str, result)
	result = result or {}
	local rowmatch = "([^"..rowEnd.."]+)"
	local b64match = "^(%d+)"..rowIdSep.."(.+)$"

	for chunk in string.gmatch(str, rowmatch) do
		local rowIndex, b64 = chunk:match(b64match)
		rowIndex = tonumber(rowIndex)

		local rle = b64decode(b64)
		local bytes = rleDecodeBytes(rle)

		for byteIndex = 1, #bytes do
			local byte = bytes[byteIndex]
			if byte ~= 0 then
				for bitpos = 0, 7 do
					local mask = bit.lshift(1, bitpos)
					if bit.band(byte, mask) ~= 0 then
						local offset = (byteIndex - 1) * 8 + bitpos
						local value = rowIndex * ROW_BITS + offset + 1
						result[value] = 1
					end
				end
			end
		end
	end

	return result
end
dser.bitarray = deserializeSet

-- Trie-based nested serialization
local function trieInsert(root, value)
	local s = tostring(value)
	local node = root

	for i = 1, #s do
		local digit = s:sub(i,i)
		node[digit] = node[digit] or {}
		node = node[digit]
	end

	node.leaf = true
end

local function compressLeafChildren(children)
	-- children are strings like "4", "5", "6"
	table.sort(children)

	local out = {}
	local i = 1

	while i <= #children do
		local start = tonumber(children[i])
		local finish = start
		local j = i + 1

		while j <= #children do
			local nextVal = tonumber(children[j])
			if nextVal == finish + 1 then
				finish = nextVal
				j = j + 1
			else
				break
			end
		end

		if finish > start then
			out[#out+1] = start .. "-" .. finish
		else
			out[#out+1] = tostring(start)
		end

		i = j
	end

	return out
end

local function serializeNode(node)
	local leafChildren = {}
	local branchChildren = {}

	for digit, child in pairs(node) do
		if digit ~= "leaf" then
			local sub = serializeNode(child)
			if sub == "" then
				-- leaf child
				leafChildren[#leafChildren+1] = digit
			else
				-- branch child
				branchChildren[#branchChildren+1] = digit .. sub
			end
		end
	end

	table.sort(branchChildren)

	-- Only compress if ALL children are leaf nodes
	local children
	if #branchChildren == 0 and #leafChildren > 0 then
		children = compressLeafChildren(leafChildren)
	else
		-- mix of leaf + branch → no compression
		for _, d in ipairs(leafChildren) do
			branchChildren[#branchChildren+1] = d
		end
		table.sort(branchChildren)
		children = branchChildren
	end

	local childStr = table.concat(children, ",")

	if node.leaf then
		if #children == 0 then
			return ""
		else
			return ".(" .. childStr .. ")"
		end
	else
		if #children == 0 then
			return "()"
		else
			return "(" .. childStr .. ")"
		end
	end
end

local function serializeTrieSet(tbl)
	local root = {}

	for value in pairs(tbl) do
		trieInsert(root, value)
	end

	local parts = {}
	for digit, child in pairs(root) do
		parts[#parts+1] = digit .. serializeNode(child)
	end

	table.sort(parts)
	return table.concat(parts, ",")
end
ser.trie = serializeTrieSet

local function parseChildToken(str, i)
	-- token can be:
	--   digit
	--   digit-digit
	--   digit(...)
	--   digit.(...)
	--
	-- First read the digit
	local digit = str:sub(i,i)
	i = i + 1

	-- Check for range: digit-digit
	if str:sub(i,i) == "-" then
		i = i + 1
		local endDigit = str:sub(i,i)
		i = i + 1
		return { range = { tonumber(digit), tonumber(endDigit) } }, i
	end

	-- Check for leaf marker
	local leaf = false
	if str:sub(i,i) == "." then
		leaf = true
		i = i + 1
	end

	-- Check for children
	if str:sub(i,i) == "(" then
		i = i + 1
		local children = {}

		while true do
			local c = str:sub(i,i)

			if c >= "0" and c <= "9" then
				local child
				child, i = parseChildToken(str, i)
				children[#children+1] = child

			elseif c == ")" then
				i = i + 1
				break

			elseif c == "," then
				i = i + 1

			else
				error("Unexpected char: " .. c)
			end
		end

		return { digit = digit, leaf = leaf, children = children }, i
	end

	-- Simple leaf
	return { digit = digit, leaf = true, children = {} }, i
end

local function parseNode(str, i)
	return parseChildToken(str, i)
end

local function parseForest(str)
	local i = 1
	local nodes = {}

	while i <= #str do
		local node
		node, i = parseNode(str, i)
		nodes[#nodes+1] = node

		if str:sub(i,i) == "," then
			i = i + 1
		else
			break
		end
	end

	return nodes
end

local function expandTrie(node, prefix, out)
	if node.range then
		for d = node.range[1], node.range[2] do
			out[tonumber(prefix .. d)] = 1
		end
		return
	end

	local newPrefix = prefix .. node.digit

	if node.leaf then
		out[tonumber(newPrefix)] = 1
	end

	for _, child in ipairs(node.children) do
		expandTrie(child, newPrefix, out)
	end
end

local function deserializeTrieSet(str)
	local forest = parseForest(str)
	local result = {}

	for _, node in ipairs(forest) do
		expandTrie(node, "", result)
	end

	return result
end
dser.trie = deserializeTrieSet

local function serializeKV(tbl)
	local parts = {}

	for k, v in pairs(tbl) do
		parts[#parts+1] = tostring(k) .. rowIdSep .. tostring(v)
	end

	table.sort(parts) -- optional but makes output deterministic
	return table.concat(parts, rowEnd)
end
ser.numnumtbl = serializeKV

local function deserializeKV(str)
	local tbl = {}

	for pair in string.gmatch(str, "([^"..rowEnd.."]+)") do
		local k, v = pair:match("([^:]+)"..rowIdSep.."([^:]+)")
		if k and v then
			tbl[tonumber(k)] = tonumber(v)
		end
	end

	return tbl
end
dser.numnumtbl = deserializeKV


-- Debugging

-- function ATTSerialize(tbl)
-- 	local serialized = ser.bitarray(tbl)
-- 	app:ShowPopupDialogWithMultiLineEditBox(serialized, function(text)
-- 		local ok, deserialized = pcall(dser.bitarray, text)
-- 		DevTools_Dump(deserialized)
-- 	end)
-- end

--[[
/run ATTSerialize_trie({[100]=1,[98239]=1,[9222]=1,[922]=1,[19992]=1})
1(0(0),9(9(9(2)))),9(2(2(.,2)),8(2(3(9))))

/run ATTSerialize_trie({[1]=1,[12]=1,[123]=1,[1234]=1,[1235]=1,[1236]=1})
1.(2.(3.(4,5,6)))

--]]

-- function ATTSerialize_trie(tbl)
-- 	local serialized = ser.trie(tbl)
-- 	app:ShowPopupDialogWithMultiLineEditBox(serialized, function(text)
-- 		local deserialized = dser.trie(text)
-- 		DevTools_Dump(deserialized)
-- 	end)
-- end


--[[

/run ATTSerialize_comp({[1]=1,[12]=1,[123]=1,[1234]=1,[1235]=1,[1236]=1})
1:12:123:1234>1236

]]


-- function ATTSerialize_comp(tbl)
-- 	local keys = {};
-- 	for index,v in pairs(tbl) do
-- 		if v and index then keys[#keys+1] = tonumber(index) end
-- 	end
-- 	local serialized = SerializeSequentialKeys(keys)
-- 	app:ShowPopupDialogWithMultiLineEditBox(serialized, function(text)
-- 		local deserialized = DeserializeSequentialKeys(text)
-- 		DevTools_Dump(deserialized)
-- 	end)
-- end

--[[

/run ATTSerialize_numnumtbl({[1]=5,[12]=12,[123]=-23,[1234]=45,[1235]=92103,[1236]=0})
1234:45;1235:92103;1236:0;123:-23;12:12;1:5

]]

-- function ATTSerialize_numnumtbl(tbl)
-- 	local serialized = ser.numnumtbl(tbl)
-- 	app:ShowPopupDialogWithMultiLineEditBox(serialized, function(text)
-- 		local ok, deserialized = pcall(dser.numnumtbl, text)
-- 		DevTools_Dump(deserialized)
-- 	end)
-- end

end
local defaultDeserializer = function(field, currentValue, data)
	if #data > 1 then
		print("DEFAULT DESERIALIZER ENCOUNTERED MORE THAN ONE DATUM FOR FIELD");
		print("  ", field, #data);
		for i=1,#data,1 do
			print("   ", data[i]);
		end
		return;
	end
	-- app.PrintDebug("PARSE: ", field .. " (DEFAULT)", data[1]);
	local values = SplitString(":", data[1]);
	local t = typeList[tonumber(values[1])];
	if not t then
		print("DEFAULT DESERIALIZER ENCOUNTERED UNHANDLED DATA TYPE");
		print("  ", field, values[1], t);
		return;
	end
	--print("PARSE: ", field .. " (DEFAULT) [" .. t .. "]", select(2, unpack(values)));
	if t == "number" then
		return tonumber(values[2]);
	elseif t == "boolean" then
		return values[2] == "1";
	elseif t == "string" then
		return values[2];
	elseif t == "table" then
		-- local totalValues = #values;
		if currentValue then
			wipe(currentValue);
		else
			currentValue = {};
		end
		-- if an empty table is transferred
		if not values[2] or values[2] == "" then
			return currentValue
		end
		dser.bitarray(values[2], currentValue)
		return currentValue;
	else
		print("DEFAULT DESERIALIZER ENCOUNTERED UNHANDLED DATA TYPE");
		print("  ", field, values[1], t);
	end
end
local defaultSerializer = function(field, value, timeStamp, lastUpdated)
	local t = type(value);
	if not field then
		print("defaultSerializer NIL FIELD?!", field, value, timeStamp, lastUpdated);
		return;
	end
	if type(field) == "function" then
		print("defaultSerializer FIELD IS A FUNCTION?!", field, value, timeStamp, lastUpdated);
		return;
	end
	local typeListID = typeListIDForType[t];
	if typeListID then
		if t == "table" then
			-- If the data isn't new, don't bother resending it.
			if timeStamp and lastUpdated >= timeStamp then
				return;
			end

			if next(value) then
				return field .. ";" .. typeListID .. ":" .. ser.bitarray(value);
			end
		elseif t == "boolean" then
			if value then
				return field .. ";" .. typeListID .. ":1";
			else
				-- We don't write falses
				return;
			end
		elseif value == nil then
			print(field, "was nil?!");
		else
			return field .. ";" .. typeListID .. ":" .. value;
		end
	end
end
-- Raw serialize/deserialize methods expect table/string inputs respectively. These wrappers help to convert from the message-based
-- serializer transfer
local wrappers = {
	ser = {
		numnumtbl = function(field, value, timeStamp, lastUpdated)
			if timeStamp and lastUpdated >= timeStamp then return end

			return field .. ";" .. typeListIDForType.table .. ":" .. ser.numnumtbl(value)
		end,
	},
	dser = {
		numnumtbl = function(field, currentValue, data)
			local _,tblstr = (":"):split(data[1])
			return dser.numnumtbl(tblstr)
		end,
	}
}
--- Numeric rank payload received for one character's ProfessionRanks field.
---@class ATTSerializedProfessionRanks
---@field [1] string? # Payload such as "2:171=300/2485=155"; "2:" or a missing value clears saved ranks.

--- Fixed twelve-string array used to encode and decode account-sync Summary messages.
--- Positions retain the wire order below; numeric values stay strings until deserialized.
---@class ATTCharacterSummaryFields
---@field [1] string # Battle tag.
---@field [2] string # Character display text, including class colors.
---@field [3] string # Complete native character name.
---@field [4] string # Realm name.
---@field [5] string # Faction ID encoded as a number.
---@field [6] string # Character level encoded as a number.
---@field [7] string # Class ID encoded as a number.
---@field [8] string # Class token.
---@field [9] string # Race ID encoded as a number.
---@field [10] string # Last-played timestamp encoded as a number.
---@field [11] string # Death count encoded as a number.
---@field [12] string # Client build encoded as a number.

local deserializers = setmetatable({
	ActiveSkills = function(field, currentValue, data)
		if currentValue then
			wipe(currentValue);
		else
			currentValue = {};
		end
		local count = #data;
		for i=1,count,1 do
			local skillString = data[i];
			local spellID,value,total = (":"):split(skillString);
			currentValue[tonumber(spellID)] = { tonumber(value), tonumber(total) };
		end
		return currentValue;
	end,
	__perf = ignoreField,			-- If performance data got captured to saved vars, ignore it
	__perfscope = ignoreField,		-- If performance data got captured to saved vars, ignore it
	Identifier = ignoreField,
	CustomCollects = ignoreField,	-- Related to settings not collection
	ArtifactRelicItemLevels = ignoreField,
	gameAccountID = ignoreField,	-- This is a per-account setting, based on session context.
	guid = ignoreField,				-- This is a no-brainer, already have it.
	ignored = ignoreField,			-- This is a per-account setting
	Lockouts = function(field, currentValue, data)
		if currentValue then
			wipe(currentValue);
		else
			currentValue = {};
		end
		local count = #data;
		for i=1,count,1 do
			-- Build the instance container.
			local instance, instanceData = {}, SplitString("@", data[i]);
			local savedInstanceID = instanceData[1]:gsub("%%3A", ":"):gsub("%%2C", ",");
			local id = tonumber(savedInstanceID);
			if tostring(id) == savedInstanceID then
				savedInstanceID = id;
			end
			currentValue[savedInstanceID] = instance;

			-- Now iterate over the different difficulties
			local dataCount = #instanceData;
			for j=2,dataCount,1 do
				-- Parse the difficulty.
				local difficulty, difficultyData = {}, SplitString(":", instanceData[j]);
				local difficultyID = difficultyData[1];
				if difficultyID ~= "shared" then difficultyID = tonumber(difficultyID); end
				instance[difficultyID] = difficulty;

				-- Assign the simple data.
				difficulty.id = tonumber(difficultyData[2]);
				difficulty.reset = tonumber(difficultyData[3]);

				-- Iterate over the encounters (name/number pairs)
				local encounters = {};
				difficulty.encounters = encounters;
				local encounterCount = #difficultyData;
				for k=4,encounterCount,2 do
					local encounterName = difficultyData[k]:gsub("%%3A", ":"):gsub("%%2C", ",");
					encounters[#encounters+1] = {
						name = encounterName,
						isKilled = difficultyData[k + 1] == "1" and true or false
					}
				end
			end
		end
		return currentValue;
	end,
	PrimeData = function(field, currentValue, data)
		if currentValue then
			wipe(currentValue);
		else
			currentValue = {};
		end
		local progress,total,modeString = (":"):split(data[1]);
		currentValue.progress = tonumber(progress);
		currentValue.total = tonumber(total);
		currentValue.modeString = modeString;
		return currentValue;
	end,
	--- Applies the received twelve-field summary to saved character identity and metadata.
	--- Clears the derived Identifier only when the received name or realm changes.
	---@param field string # Serialized field name (unused).
	---@param currentValue any # Value supplied by the generic deserializer (unused).
	---@param data ATTCharacterSummaryFields # Summary fields in wire order.
	---@param character ATTAccountCharacter # Saved character record to update.
	Summary = function(field, currentValue, data, character)
		if character.name ~= data[3] or character.realm ~= data[4] then
			character.Identifier = nil;
		end
		character.battleTag = data[1];
		character.text = data[2];
		character.name = data[3];
		character.realm = data[4];
		character.factionID = tonumber(data[5]);
		character.lvl = tonumber(data[6]);
		character.classID = tonumber(data[7]);
		character.class = data[8];
		character.raceID = tonumber(data[9]);
		character.lastPlayed = tonumber(data[10]);
		character.Deaths = tonumber(data[11]);
		character.build = tonumber(data[12]);
	end,
	TimeStamps = function(field, currentValue, data)
		if not currentValue then
			currentValue = {};
		end
		for i=1,#data,1 do
			local tableName,lastUpdated = (":"):split(data[i]);
			currentValue[tableName] = tonumber(lastUpdated);
		end
		return currentValue;
	end,
	AzeriteEssenceRanks = wrappers.dser.numnumtbl,
	ProfessionRanks = wrappers.dser.numnumtbl,
}, {
	__index = function(t)
		return defaultDeserializer;
	end,
});
local serializers = setmetatable({
	ActiveSkills = function(field, value, timeStamp, lastUpdated)
		local any, str = false, field;
		for skillID,skill in pairs(value) do
			str = str .. ";" .. skillID .. ":" .. skill[1] .. ":" .. skill[2];
			any = true;
		end
		if any then return str; end
	end,
	__perf = ignoreField,			-- If performance data got captured to saved vars, ignore it
	__perfscope = ignoreField,		-- If performance data got captured to saved vars, ignore it
	CustomCollects = ignoreField,	-- Related to settings not collection
	ArtifactRelicItemLevels = ignoreField,
	gameAccountID = ignoreField,
	guid = ignoreField,
	Lockouts = function(field, value, timeStamp, lastUpdated)
		local any, str = false, field;
		for savedInstanceID,difficulties in pairs(value) do
			-- Escape commas and colons from instance names.
			str = str .. ";" .. tostring(savedInstanceID):gsub(":", "%%3A"):gsub(",", "%%2C");
			any = true;
			for difficultyID,difficulty in pairs(difficulties) do
				str = str ..
					"@" .. difficultyID ..
					":" .. (difficulty.id or 0) ..
					":" .. (difficulty.reset or 0);
				local encounters = difficulty.encounters;
				if encounters then
					for i,encounter in ipairs(encounters) do
						-- Escape commas and colons from encounter names.
						str = str ..
							":" .. encounter.name:gsub(":", "%%3A"):gsub(",", "%%2C") ..
							":" .. (encounter.isKilled and 1 or 0);
					end
				end
			end
		end

		-- Encounter names might have commas or colons in them, use URL escaping to prevent it.
		if any then return str; end
	end,
	PrimeData = function(field, value)
		return field .. ";" .. value.progress .. ":" .. value.total .. ":" .. value.modeString;
	end,
	TimeStamps = function(field, value, timeStamp, lastUpdated)
		local any, str = false, field;
		if not lastUpdated or lastUpdated == 0 then
			for tableName,ts in pairs(value) do
				str = str .. ";" .. tableName .. ":" .. ts;
				any = true;
			end
		else
			for tableName,ts in pairs(value) do
				if timeStamp >= ts then
					str = str .. ";" .. tableName .. ":" .. ts;
					any = true;
				end
			end
		end
		if any then return str; end
	end,
	AzeriteEssenceRanks = wrappers.ser.numnumtbl,
	ProfessionRanks = wrappers.ser.numnumtbl,

	-- The main data package containing the simple stuff.
	Summary = function(character, value)
		if value ~= nil then return; end	-- We don't want this to try to encode an invalid set of data.
		local battleTag = character.battleTag;
		if not battleTag or battleTag == "" then battleTag = "TAG"; end
		return "Summary;" .. battleTag .. ";" .. (character.text or character.name or character.guid)
			.. ";" .. (character.name or character.guid) .. ";" .. (character.realm or "REALM")
			.. ";" .. (character.factionID or "1").. ";" .. (character.lvl or "1")
			.. ";" .. (character.classID or "1") .. ";" .. (character.class or "CLASS")
			.. ";" .. (character.raceID or "1") .. ";" .. (character.lastPlayed or "0")
			.. ";" .. (character.Deaths or "0") .. ";" .. (character.build or "0");
	end,

	-- These are now included inside of "Summary" to compress the data package more.
	battleTag = ignoreField,
	build = ignoreField,
	text = ignoreField,
	name = ignoreField,
	realm = ignoreField,
	factionID = ignoreField,
	lvl = ignoreField,
	classID = ignoreField,
	raceID = ignoreField,
	class = ignoreField,
	race = ignoreField,
	lastPlayed = ignoreField,
	Deaths = ignoreField,
}, {
	__index = function(t)
		return defaultSerializer;
	end,
});
local function ReceiveCharacterSummary(self, sender, responses, guid, lastPlayed, shouldPrint)
	-- app.PrintDebug("ReceiveCharacterSummary", guid, lastPlayed, shouldPrint);
	if guid == app.GUID then return false; end
	local character = CharacterData[guid];
	if character then
		-- Check against the last played timestamp on the character
		local lastPlayedForCharacter = character.lastPlayed;
		if not lastPlayedForCharacter then
			-- No timestamp? This character might be corrupted.
			responses[#responses+1] = { detail = "Request " .. guid, msg = "request," .. guid }	-- Request Full Character Copy
			app.print("Requesting full character copy for " .. character.text .. " since no timestamp was found.");
		elseif lastPlayedForCharacter < lastPlayed then
			-- The timestamp is newer than the copy we have. Send anything that is new.
			responses[#responses+1] = { detail = "Update " .. character.text, msg = "request," .. guid .. "," .. lastPlayedForCharacter }	-- Request Diff
			app.print("Requesting character update for " .. character.text .. " since we have an older version than them.");
		elseif shouldPrint then
			-- Inform them that we have a newer version of the character than they do.
			responses[#responses+1] = { detail = "Up to Date " .. guid, msg = "uptodate," .. guid }
		end
	else
		-- We don't have the character in our character data table.
		responses[#responses+1] = { detail = "Request " .. guid, msg = "request," .. guid }	-- Request Full Character Copy
		app.print("Requesting full character copy for " .. guid .. " since we don't have any data on them.");
	end
end

-- Versioning
if C_TransmogCollection and (app.GameBuildVersion >= 40000 or app.IsForever) then
	deserializers.Sources = ignoreField;
	serializers.Sources = ignoreField;
end

-- Message Handlers
MESSAGE_HANDLERS.ack = function(self, sender, content, responses)
	local pending = pendingSendChunksForUser[sender];
	if not pending then return false; end
	local uid, chunkIndex = tonumber(content[2]), tonumber(content[3]);
	local pendingChunk = pending[uid];
	if not pendingChunk then return false; end
	pendingChunk.acks[chunkIndex] = true;
	pendingChunk.cooldown = 0;
end
MESSAGE_HANDLERS.check = function(self, sender, content, responses)
	local isResponding = content[3];

	-- Clear out any pending chunks for the sender. (so it doesn't get malformed)
	pendingReceiveChunksForUser[sender] = nil;
	pendingSendChunksForUser[sender] = nil;

	-- If this wasn't sent as a response to a check request, send our own check request!
	if not isResponding then
		responses[#responses+1] = { detail = "Checking", msg = "check," .. GetSyncIdentityToken() .. ",1" }
	end

	-- Generate the sync string
	local response, chars = "chars," .. CurrentCharacter.guid .. ":" .. CurrentCharacter.lastPlayed, { [CurrentCharacter.guid] = true };
	for guid,character in pairs(CharacterData) do
		-- the Warband Cache belongs to this account only, so it is never synced
		if character.lastPlayed and not character.ignored and not character.isWarbandCache and not chars[guid] then
			response = response .. "," .. guid .. ":" .. character.lastPlayed;
			chars[guid] = true;
		end
	end
	responses[#responses+1] = { detail = "Character List", msg = response }
	return true;
end
MESSAGE_HANDLERS.char = function(self, sender, content, responses)
	local guid, lastPlayed = (":"):split(content[2]);
	ReceiveCharacterSummary(self, sender, responses, guid, tonumber(lastPlayed) or 0, true);
end
MESSAGE_HANDLERS.chars = function(self, sender, content, responses)
	for i=2,#content,1 do
		local guid, lastPlayed = (":"):split(content[i]);
		ReceiveCharacterSummary(self, sender, responses, guid, tonumber(lastPlayed) or 0, false);
	end
end
MESSAGE_HANDLERS.link = function(self, sender, content, responses)
	-- Generate the linked string, which gets the character ready on the other end and connects the bnet account
	responses[#responses+1] = { detail = CurrentCharacter.text, msg = "linked," .. CurrentCharacter.guid .. "," .. CurrentCharacter.text .. "," .. CurrentCharacter.lastPlayed }
	return true;
end
MESSAGE_HANDLERS.linked = function(self, sender, content, responses)
	-- Parse the linked string.
	local guid = content[2];
	local text = content[3];

	-- Check for a Character
	local character = CharacterData[guid];
	if not character then
		character = { text = text, guid = guid, lastPlayed = 0 };
		CharacterData[guid] = character;

		-- Update Battle.net stuff.
		UpdateBattleTags();
		UpdateOnlineAccounts();
		-- A first link has no saved whisper address yet. Reply on the sender's existing transport.
		responses[#responses+1] = { detail = text, msg = "check," .. GetSyncIdentityToken() };
	else
		app.print("Already linked with " .. (character.text or guid) .. ".");
	end
	return true;
end
MESSAGE_HANDLERS.rawchar = function(self, sender, content, responses)
	local guid = content[2];
	if not guid then return false; end
	tremove(content, 1);
	tremove(content, 1);

	-- Parse the content
	local fieldCount = #content;
	if fieldCount < 1 then
		return false;
	end

	-- Now cache the character and update!
	local character = CharacterData[guid];
	local previous;
	if not character then
		character = {};
		character.guid = guid;
	end

	-- Parse each of the fields.
	for i=1,fieldCount,1 do
		local fieldDataString = content[i];
		local fieldName = fieldDataString:match("^[^;]*");
		-- Summary is positional, so keep its empty fields (e.g. WoW Forever's blank realm);
		-- dropping one shifted every later field and put the build in Deaths.
		local fieldData = fieldName == "Summary" and SplitStringKeepEmpty(";", fieldDataString) or SplitString(";", fieldDataString);
		tremove(fieldData, 1);
		if fieldName == "Summary" and UsesNativeNames() then
			-- A truncated identity cannot replace a saved name or authorize a link.
			if #fieldData ~= 12 or not fieldData[3]:find("%S") then return false; end
			if fieldData[4] == "" then
				previous = GetLegacyCharacterKey(character);
			elseif fieldData[4] ~= "REALM" then
				previous = NormalizeLinkedCharacterIdentifier(fieldData[3], fieldData[4]);
			end
		end
		-- app.PrintDebug("deserialize",fieldName,"@",fieldDataString:len())
		-- app.PrintTable(fieldData)
		local ok, data = pcall(deserializers[fieldName], fieldName, character[fieldName], fieldData, character);
		if ok and data then
			character[fieldName] = data;
			-- app.PrintDebug("deserialized",fieldName,"@",fieldDataString:len(),"into",app.CountTable(data),"keys")
		elseif not ok then
			if fieldName == "Summary" then previous = nil; end
			app.report("Failed to deserialize",fieldName,fieldDataString,data)
		end
	end

	-- Notify the player.
	CharacterData[guid] = character;
	-- A complete Summary can identify one pending link after the account-wide fix ran.
	if previous then app.MigrateForeverCharacterLinks(CharacterData, LinkedCharacters, character, previous); end

	-- Cache some things related to BattleNet.
	UpdateBattleTags();
	UpdateOnlineAccounts();
	local accountCharacter = sender and OnlineAccounts[sender];
	app.print("Updated " .. (character.text or "??") .. " from " .. (accountCharacter and accountCharacter.text or sender) .. "!");

	-- Update the Sync Window!
	RecalculateAccountWideData(true);
	self:Update(true);
	self:Rebuild();
end
MESSAGE_HANDLERS.request = function(self, sender, content, responses)
	local guid, lastUpdated = content[2], content[3];
	if lastUpdated then
		lastUpdated = tonumber(lastUpdated);
	else
		lastUpdated = 0;
	end
	if not guid then return false; end
	--print("request", guid, lastUpdated);

	-- Cache the character
	local character = CharacterData[guid];
	if not character or character.isWarbandCache then return false; end

	-- Ensure the TimeStamps field exists.
	local timeStamps = character.TimeStamps;
	if not timeStamps then
		timeStamps = {};
		character.TimeStamps = timeStamps;
	end

	-- Iterate through the fields for the character.
	local rawData = "rawchar," .. guid;
	local str = serializers.Summary(character);
	if str then rawData = rawData .. "," .. str; end
	for field,value in pairs(character) do
		local ok, str = pcall(serializers[field], field, value, timeStamps[field] or maxTimeStamp, lastUpdated);
		if ok and str then
			rawData = rawData .. "," .. str;
			-- app.PrintDebug("serializing",field,"@",str:len(),"from",app.CountTable(value),"keys")
		elseif not ok then
			app.report("Failed to serialize",field,value)
			app.print(str)
			app.PrintTable(value)
		end
	end
	responses[#responses+1] = { detail = character.text, msg = rawData }
end
MESSAGE_HANDLERS.uptodate = function(self, sender, content, responses)
	local guid = content[2];
	if guid then
		local character = CharacterData[guid];
		if character then app.print(character.text .. " is already up-to-date."); end
	end
end


-- Merging
local BlacklistedTooltipFields = {
	ProfessionRanks = true,
	ActiveSkills = true,
	Lockouts = true,
	PrimeData = true,
	TimeStamps = true,
};
local eligibleFields = { "Buildings","GarrisonBuildings","Factions","FlightPaths","Exploration","Spells" };
local function SortByCharacterLevel(a,b)
	return (a.lvl or 0) > (b.lvl or 0);
end

local function GetCharacterRaceText(character)
	local raceID = character.raceID

	if raceID and C_CreatureInfo and C_CreatureInfo.GetRaceInfo then
		local raceInfo = C_CreatureInfo.GetRaceInfo(raceID)

		if raceInfo and raceInfo.raceName then
			return raceInfo.raceName
		end
	end

	return character.race
end

local function GetMergeCandidateText(character)
	local text = character.text or character.name or RETRIEVING_DATA

	if character.lvl then
		text = text .. ", " .. LEVEL .. " " .. character.lvl
	end

	local race = GetCharacterRaceText(character)

	if race then
		text = text .. " " .. race
	end

	if character.lastPlayed then
		text = text .. " |cffaaaaaa(" .. date("%Y-%m-%d", character.lastPlayed) .. ")|r"
	end

	return text
end

local function MergeCharacterData(character, row)
	local message = L.ACCOUNT_MANAGEMENT_MERGE_HEADER:format(character.text or character.name or RETRIEVING_DATA);
	if character.lvl then message = message .. " " .. LEVEL .. " " .. character.lvl; end
	local race = GetCharacterRaceText(character);
	if race then message = message .. " " .. race; end
	message = message .. L.ACCOUNT_MANAGEMENT_MERGE_FIELDS_HEADER;
	local fields = {};
	for i,field in ipairs(eligibleFields) do
		local cv = CurrentCharacter[field] or {};
		local values = character[field];
		if values then
			local subtotal = 0;
			for key,value in pairs(values) do
				if value and cv[key] ~= value then
					subtotal = subtotal + 1;
				end
			end
			if subtotal > 0 then
				local t = character.TimeStamps[field];
				message = message .. "\n " .. field .. " |cffaaaaaa(" .. (t and date("%Y-%m-%d %H:%M:%S", t) or "??" ) .. ")|r: " .. subtotal;
				fields[#fields+1] = field
			end
		end
	end
	local deaths = character.Deaths or 0;
	if deaths > 0 then message = message .. L.ACCOUNT_MANAGEMENT_MERGE_DEATHS:format(deaths); end
	app:ShowPopupDialog(message .. L.ACCOUNT_MANAGEMENT_MERGE_CONFIRM,
	function()
		for _,tableName in ipairs(fields) do
			local copyTable = character[tableName];
			if copyTable then
				local currentTable = CurrentCharacter[tableName];
				if not currentTable then
					-- old/restored character missing copied data
					currentTable = {}
					CurrentCharacter[tableName] = currentTable
				end
				for ID,complete in pairs(copyTable) do
					if complete and not currentTable[ID] then
						currentTable[ID] = complete;
					end
				end
			end
		end
		if deaths > 0 then
			CurrentCharacter.Deaths = CurrentCharacter.Deaths + deaths;
		end
		character.ignored = true;
		RecalculateAccountWideData(true);
		row:GetParent():GetParent():Rebuild();
		app.print("Merged " .. character.text .. " into " .. CurrentCharacter.text);
		C_Timer.After(0.01, function()
			app:ShowPopupDialog(L.ACCOUNT_MANAGEMENT_DELETE_OLD_DATA_CONFIRM:format(character.text),
			function()
				CharacterData[character.guid] = nil;
				RecalculateAccountWideData(true);
				row:GetParent():GetParent():Rebuild();
				app.print(character.text .. " data deleted.");
			end);
		end);
	end);
end
local function MergeTransferredCharacterData(row)
	local eligibleCharacters = {};
	for guid,character in pairs(CharacterData) do
		if guid ~= CurrentCharacter.guid and not character.ignored then
			if character.class == CurrentCharacter.class
				and character.lastPlayed < CurrentCharacter.lastPlayed
				and character.lvl and character.lvl <= CurrentCharacter.lvl then
				if (character.Deaths or 0) > 0 then
					-- Any deaths means they're eligible
					eligibleCharacters[#eligibleCharacters+1] = character
				else
					local anyFields = false;
					for i,field in ipairs(eligibleFields) do
						local cv = CurrentCharacter[field] or {};
						local values = character[field];
						if values then
							for key,value in pairs(values) do
								if value and cv[key] ~= value then
									anyFields = true;
									break;
								end
							end
							if anyFields then
								break;
							end
						end
					end
					if anyFields then eligibleCharacters[#eligibleCharacters+1] = character end
				end
			end
		end
	end
	if #eligibleCharacters < 1 then
		app.print("Unable to find eligible character data. Only non-ignored characters with new entries for " .. CurrentCharacter.text .. " are eligible.");
		return;
	end
	if #eligibleCharacters > 1 then
		tsort(eligibleCharacters, SortByCharacterLevel);
		if MenuUtil and MenuUtil.CreateContextMenu then
			-- Scrollable menu of all eligible characters; picking one opens the existing merge confirmation
			MenuUtil.CreateContextMenu(row, function(owner, rootDescription)
				rootDescription:CreateTitle(L.ACCOUNT_MANAGEMENT_MERGE_CHARACTER);
				if rootDescription.SetScrollMode then
					rootDescription:SetScrollMode(400);
				end
				for _,character in ipairs(eligibleCharacters) do
					rootDescription:CreateButton(GetMergeCandidateText(character), function()
						C_Timer.After(0.01, function()
							MergeCharacterData(character, row);
						end);
					end);
				end
			end);
			return;
		end
		local message = L.ACCOUNT_MANAGEMENT_MERGE_INDEX_POPUP;
		for i,character in ipairs(eligibleCharacters) do
			message = message .. "\n" .. i .. ": " .. GetMergeCandidateText(character);
		end
		app:ShowPopupDialogWithEditBox(message, "1", function(input)
			local index = input and input ~= "" and tonumber(input);
			if not index or not input or input == "" then
				app.print("CANCELLED: Merge Transferred Character Data");
			elseif not eligibleCharacters[index] then
				app.print("ERROR: Invalid index. Please try again.");
			else
				C_Timer.After(0.01, function()
					MergeCharacterData(eligibleCharacters[index], row);
				end);
			end
		end);
	else
		MergeCharacterData(eligibleCharacters[1], row);
	end
end

-- Helper Functions
local DefaultZeroMeta = {
	__index = function() return 0; end,
};
local function GetTimePlayedString(totalTimePlayed)
	if totalTimePlayed then
		local m = totalTimePlayed / 60;
		local h = math_floor(m / 60);
		local d = math_floor(h / 24)
		local y = math_floor(d / 365)
		if y > 0 then
			return ("%dy %dd %dh"):format(y, d % 365, h % 24);
		elseif d > 0 then
			return ("%dd %dh %dm"):format(d, h % 24, m % 60);
		elseif h > 0 then
			return ("%dh %dm"):format(h, m % 60)
		elseif m > 0 then
			return ("%dm %ds"):format(m, totalTimePlayed % 60)
		else
			return ("%ds"):format(totalTimePlayed)
		end
	end
end
local function OpenCharacterUniqueDataWindow(guid)
	local character = CharacterData[guid]
	if not character then return end

	local window = app:GetWindow("Character Unique Data")
	window.data.character = character
	window.data.guid = guid

	window.data._built = nil

	window:Rebuild()
	window:Show()
end
local function OnClickForCharacter(row, button)
	local guid = row.ref.guid;
	if not guid then return true; end
	local character = CharacterData[guid];
	if not character then return true; end
	if button == "RightButton" then
		if IsAltKeyDown() then
			character.ignored = not character.ignored;
			row:GetParent():GetParent():Rebuild();
		else
			app:ShowPopupDialog(L.ACCOUNT_MANAGEMENT_DELETE_CHARACTER_POPUP:format(character.text or RETRIEVING_DATA),
			function()
				CharacterData[guid] = nil;
				RecalculateAccountWideData(true);
				row:GetParent():GetParent():Rebuild();
			end);
		end
	elseif button == "LeftButton" then
		if IsShiftKeyDown() then
			OpenCharacterUniqueDataWindow(guid);
		else
			BroadcastMessage(character.text, "char," .. character.guid .. "," .. character.lastPlayed);
		end
	end
	return true;
end
local function OnClickForLinkedAccount(row, button)
	local identifier = row.ref.datalink;
	if not identifier then
		app.print("This linked character is missing a datalink. Please delete and re-create properly!", row.ref.name)
		return true
	end

	if button == "RightButton" then
		app:ShowPopupDialog(L.ACCOUNT_MANAGEMENT_DELETE_LINKED_POPUP:format(row.ref.text or RETRIEVING_DATA),
		function()
			LinkedCharacters[identifier] = nil;
			row:GetParent():GetParent():Rebuild();
		end);
	else
		local address, character = ResolveCharacterLink(identifier);
		if not address then
			app.print(identifier, L.ACCOUNT_MANAGEMENT_ADD_LINKED, L.ACCOUNT_MANAGEMENT_LINK_CHARACTER_POPUP);
			return true;
		end

		-- Update the last played timestamp. This ensures the sync process does NOT destroy unsaved progress on this character.
		CurrentCharacter.lastPlayed = time();

		-- Now send to any explicitly linked accounts.
		if character then
			SendCharacterMessage(character, character.text, "check," .. GetSyncIdentityToken());
		else
			SendAddonMessage(address, "Check " .. identifier, "check," .. GetSyncIdentityToken());
		end
		row:GetParent():GetParent():Rebuild();
	end
	return true;
end
--- Pending synchronization item containing a transport key, display label, and chunk progress.
--- Shared by queue display, progress tooltips, and cancellation callbacks.
---@class ATTSyncQueueItem
---@field datalink? ATTAccountTransportKey # Key used by the pending send and receive queues.
---@field text? string # Display name used in the cancellation prompt.
---@field progress? number # Number of received or acknowledged chunks.
---@field total? number # Total number of send and receive chunks.
---@field visible? boolean # Whether the queue item is displayed.

--- ATT window row whose ref points to the synchronization item being displayed.
--- Click handling uses that item's transport key to cancel pending synchronization.
---@class ATTSyncQueueRow: ATTRowClass
---@field ref ATTSyncQueueItem # Queue data associated with the row.

--- Cancels pending send and receive chunks after a right-click confirmation.
---@param row ATTSyncQueueRow # Window row containing the transport key and display name.
---@param button string # Clicked mouse button.
---@return true handled
local function OnClickForSyncQueue(row, button)
	local identifier = row.ref.datalink;
	if not identifier then return true; end

	if button == "RightButton" then
		app:ShowPopupDialog(L.ACCOUNT_MANAGEMENT_DELETE_SYNC_QUEUE_POPUP:format(row.ref.text or RETRIEVING_DATA),
		function()
			pendingReceiveChunksForUser[identifier] = nil;
			pendingSendChunksForUser[identifier] = nil;
			row:GetParent():GetParent():Rebuild();
		end);
	end
	return true;
end
local function OnTooltipForCharacter(t, tooltipInfo)
	local character = CharacterData[t.unit];
	if character then
		local totalTimePlayed = character.totalTimePlayed;
		if totalTimePlayed then
			if character == CurrentCharacter then
				local now = time();
				if (now - (character.lastTimePlayedRecorded or 0)) > 3600 then
					suppressTimePlayed = true;
					RequestTimePlayed();
				end
			end
			tooltipInfo[#tooltipInfo+1] = {
				left = TIME_PLAYED_MSG,
				right = GetTimePlayedString(totalTimePlayed)
			}
		end
		local battleTag = character.battleTag;
		if battleTag then
			tooltipInfo[#tooltipInfo+1] = {
				left = BATTLETAG,
				right = battleTag
			}
		end
		local primeData = character.PrimeData;
		if primeData then
			local buildString;
			if character.build then
				if type(character.build) == "number" then
					local expansion = app.CreateExpansion(character.build * 0.0001);
					if expansion then
						if expansion.icon then
							buildString = "|T" .. expansion.icon .. ":0|t " .. expansion.text;
						else
							buildString = expansion.text;
						end
					end
				else
					character.build = nil;
				end
			end
			tooltipInfo[#tooltipInfo+1] = {
				left = primeData.modeString,
				right = buildString,
				r = 1, g = 1, b = 1
			}
			tooltipInfo[#tooltipInfo+1] = {
				summaryText = GetProgressColorText(primeData.progress, primeData.total),
			}
		end

		local total = 0;
		local timestamps = character.TimeStamps;
		if not timestamps then
			timestamps = {};
			character.TimeStamps = timestamps;
		end
		local sortedFields = {};
		for field,d in pairs(character) do
			if not BlacklistedTooltipFields[field] and type(d) == "table" then
				sortedFields[#sortedFields+1] = field
			end
		end
		tsort(sortedFields);
		for i,field in ipairs(sortedFields) do
			local values = character[field];
			if values then
				local subtotal = 0;
				for key,value in pairs(values) do
					if value then
						subtotal = subtotal + 1;
					end
				end
				total = total + subtotal;
				local t = timestamps[field];
				tooltipInfo[#tooltipInfo+1] = {
					left = field .. " |cffaaaaaa(" .. (t and date("%Y-%m-%d %H:%M:%S", t) or "??" ) .. ")|r",
					right = tostring(subtotal),
					r = 1, g = 1, b = 1
				}
			end
		end
		tooltipInfo[#tooltipInfo+1] = { left = " " }
		tooltipInfo[#tooltipInfo+1] = {
			left = TOTAL,
			right = tostring(total),
			r = 1, g = 0.8, b = 0.8
		}
		tooltipInfo[#tooltipInfo+1] = {
			left = L.ACCOUNT_MANAGEMENT_SYNC_CHARACTER_HINT,
			r = 0.8, g = 1, b = 0.8
		}
		tooltipInfo[#tooltipInfo+1] = {
			left = L.DELETE_CHARACTER,
			r = 1, g = 0.8, b = 0.8
		}
		tooltipInfo[#tooltipInfo+1] = {
			left = L.ACCOUNT_MANAGEMENT_UNIQUE_DATA_HINT,
			r = 1, g = 0.8, b = 0.8
		}
		if character.ignored then
			tooltipInfo[#tooltipInfo+1] = {
				left = L.ACCOUNT_MANAGEMENT_UNIGNORE_CHARACTER_HINT,
				r = 1, g = 0.8, b = 0.8
			}
			tooltipInfo[#tooltipInfo+1] = { left = " " }
			tooltipInfo[#tooltipInfo+1] = {
				left = L.ACCOUNT_MANAGEMENT_IGNORED_DESC,
				r = 1, g = 1, b = 1, wrap = true
			}
		else
			tooltipInfo[#tooltipInfo+1] = {
				left = L.ACCOUNT_MANAGEMENT_IGNORE_CHARACTER_HINT,
				r = 1, g = 0.8, b = 0.8
			}
		end
	end
end
local function OnTooltipForCharacterHeader(t, tooltipInfo)
	local AccountTotalTimePlayed = 0;
	local ByClass = setmetatable({}, DefaultZeroMeta);
	local ByRace = setmetatable({}, DefaultZeroMeta);
	for guid,characterData in pairs(CharacterData) do
		if characterData then
			local totalTimePlayed = characterData.totalTimePlayed;
			if totalTimePlayed then
				AccountTotalTimePlayed = AccountTotalTimePlayed + totalTimePlayed;
				local c = characterData.classID;
				if c then ByClass[c] = ByClass[c] + totalTimePlayed; end
				local r = characterData.raceID;
				if r then ByRace[r] = ByRace[r] + totalTimePlayed; end
			end
		end
	end
	tooltipInfo[#tooltipInfo+1] = { left = " " }
	tooltipInfo[#tooltipInfo+1] = {
		left = L.ACCOUNT_MANAGEMENT_TOTAL_TIME_PLAYED,
		right = GetTimePlayedString(AccountTotalTimePlayed)
	}
	tooltipInfo[#tooltipInfo+1] = { left = L.ACCOUNT_MANAGEMENT_BY_CLASS }
	for class,total in pairs(ByClass) do
		tooltipInfo[#tooltipInfo+1] = {
			left = "  " .. app.CreateCharacterClass(class).text,
			right = GetTimePlayedString(total)
		}
	end
	tooltipInfo[#tooltipInfo+1] = { left = L.ACCOUNT_MANAGEMENT_BY_RACE }
	for race,total in pairs(ByRace) do
		tooltipInfo[#tooltipInfo+1] = {
			left = "  " .. app.CreateRace(race).text,
			right = GetTimePlayedString(total)
		}
	end
end
local function OnTooltipForLinkedAccount(t, tooltipInfo)
	if t.unit then
		tooltipInfo[#tooltipInfo+1] = {
			left = L.ACCOUNT_MANAGEMENT_LINKED_AS,
			right = t.datalink,
		}
		tooltipInfo[#tooltipInfo+1] = {
			left = L.LINKED_ACCOUNT_TOOLTIP,
			r = 0.8, g = 0.8, b = 1, wrap = true
		}
		tooltipInfo[#tooltipInfo+1] = {
			left = L.DELETE_LINKED_CHARACTER,
			r = 1, g = 0.8, b = 0.8
		}
	else
		tooltipInfo[#tooltipInfo+1] = {
			left = L.DELETE_LINKED_ACCOUNT,
			r = 1, g = 0.8, b = 0.8
		}
	end
end
--- Appends send/receive chunk progress and the cancellation hint for this transport key.
---@param t ATTSyncQueueItem # Queue item containing the transport key.
---@param tooltipInfo ATTTooltipLine[] # Tooltip lines to append to.
local function OnTooltipForSyncQueue(t, tooltipInfo)
	local identifier = t.datalink;
	if not identifier then return; end

	-- Show the Receive Queue
	local receiving = pendingReceiveChunksForUser[identifier];
	if receiving then
		tooltipInfo[#tooltipInfo+1] = { left = " " }
		tooltipInfo[#tooltipInfo+1] = {
			left = L.ACCOUNT_MANAGEMENT_RECEIVING,
			r = 0.8, g = 0.8, b = 1
		}
		for uid,data in pairs(receiving) do
			local count = 0;
			for key,ignored in pairs(data.chunks) do
				count = count + 1;
			end
			tooltipInfo[#tooltipInfo+1] = {
				left = "  " .. uid,
				right = L.ACCOUNT_MANAGEMENT_CHUNK_PROGRESS:format(count, data.count),
				r = 0.8, g = 0.8, b = 0.8
			}
		end
	end

	-- Show the Send Queue
	local sending = pendingSendChunksForUser[identifier];
	if sending then
		tooltipInfo[#tooltipInfo+1] = { left = " " }
		tooltipInfo[#tooltipInfo+1] = {
			left = L.ACCOUNT_MANAGEMENT_SENDING,
			r = 0.8, g = 0.8, b = 1
		}
		for uid,data in pairs(sending) do
			local count = 0;
			for key,ignored in pairs(data.acks) do
				count = count + 1;
			end
			tooltipInfo[#tooltipInfo+1] = {
				left = "  " .. uid .. ": " .. data.detail,
				right = L.ACCOUNT_MANAGEMENT_CHUNK_PROGRESS:format(count, #data.chunks),
				r = 0.8, g = 0.8, b = 0.8
			}
		end
	end

	tooltipInfo[#tooltipInfo+1] = {
		left = L.ACCOUNT_MANAGEMENT_DELETE_SYNC_TARGET_HINT,
		r = 1, g = 0.8, b = 0.8
	}
end
--- Updates combined send/receive progress and makes the queue item visible.
---@param t ATTSyncQueueItem # Queue item containing the transport key.
---@return true|nil updated # Nil when the item has no transport key.
local function OnUpdateForSyncQueue(t)
	local identifier = t.datalink;
	if not identifier then return; end

	local progress, total = 0, 0;
	local receiving = pendingReceiveChunksForUser[identifier];
	if receiving then
		for uid,data in pairs(receiving) do
			total = total + data.count;
			for key,ignored in pairs(data.chunks) do
				progress = progress + 1;
			end
		end
	end

	local sending = pendingSendChunksForUser[identifier];
	if sending then
		for uid,data in pairs(sending) do
			total = total + #data.chunks;
			for key,ignored in pairs(data.acks) do
				progress = progress + 1;
			end
		end
	end
	t.progress = progress;
	t.total = total;
	t.visible = true;
	return true;
end

-- Implementation
app:CreateWindow("Account Management", {
	SettingsGroup = "Tools",
	Commands = { "attsync", "attaccount" },
	RootCommands = { "sync", "account" },
	IgnoreQuestUpdates = true,
	Defaults = {
		AutoSync = true,
		EnableBattleNet = not not BNGetInfo,
		LinkedCharacters = LinkedCharacters,
	},
	OnInit = function(self, handlers)
		-- Register for Battle.net addon messaging
		handlers.BN_CHAT_MSG_ADDON = function(self, prefix, datastring, channel, sender)
			if prefix ~= AddonMessagePrefix or not datastring or channel ~= "WHISPER" then return; end
			ProcessAddonMessageMethod(self, SendBattleNetMessage, sender, datastring);
		end
		handlers.CHAT_MSG_ADDON = function(self, prefix, datastring, channel, sender)
			if prefix ~= AddonMessagePrefix or not datastring or channel ~= "WHISPER" then return; end
			ProcessAddonMessageMethod(self, SendWhisper, sender, datastring);
		end

		local options = {
			app.CreateToggle("debugOutput", {
				name = L.ACCOUNT_MANAGEMENT_DEBUG_OUTPUT,
				icon = app.IsTBC and 135865 or 236206,
				description = L.ACCOUNT_MANAGEMENT_DEBUG_OUTPUT_DESC,
				OnUpdate = app.AlwaysShowUpdate,
				OnClickHandler = OnDebugOutputToggled,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_ADD_LINKED, {
				icon = app.asset("Button_Add"),
				description = L.ACCOUNT_MANAGEMENT_ADD_LINKED_DESC,
				OnUpdate = app.AlwaysShowUpdate,
				OnClick = function(row, button)
					app:ShowPopupDialogWithEditBox(L.ACCOUNT_MANAGEMENT_LINK_CHARACTER_POPUP, "", function(cmd)
						if cmd and cmd ~= "" then
							local key, name = NormalizeLinkedCharacterIdentifier(cmd);
							if key and name then
								local address = key;
								if UsesNativeNames() then
									-- A second link differing only in case should retain the original spelling.
									local saved = LinkedCharacters[key];
									address = type(saved) == "string" and CamelCaseName(saved) == key and saved or name;
									SaveNativeLink(LinkedCharacters, key, address);
								else
									LinkedCharacters[key] = true;
								end
								SendAddonMessage(address, "Link " .. key, "link," .. GetSyncIdentityToken());
							end
							self:Rebuild();
						end
					end);
					return true;
				end,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_MERGE_CHARACTER, {
				icon = 132996,
				description = L.ACCOUNT_MANAGEMENT_MERGE_CHARACTER_DESC,
				OnUpdate = app.AlwaysShowUpdate,
				OnClick = function(row, button)
					MergeTransferredCharacterData(row);
					return true;
				end,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_RECALCULATE, {
				icon = 132996,
				description = L.ACCOUNT_MANAGEMENT_RECALCULATE_DESC,
				OnUpdate = app.AlwaysShowUpdate,
				OnClick = function(row, button)
					RecalculateAccountWideData(true);
					return true;
				end,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_SYNC_ALL, {
				icon = app.asset("Button_Sync"),
				description = L.ACCOUNT_MANAGEMENT_SYNC_ALL_DESC,
				OnUpdate = function(t)
					t.saved = self.Settings.AutoSync;
					return app.AlwaysShowUpdate(t);
				end,
				OnClick = function(row, button)
					if IsAltKeyDown() then
						self.Settings.AutoSync = not self.Settings.AutoSync;
						row.ref.saved = self.Settings.AutoSync;
						self:Redraw();
					else
						BroadcastMessage(row.ref.text, "check," .. GetSyncIdentityToken());
					end
					return true;
				end,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_BATTLE_NET, {
				icon = 526421,
				description = L.ACCOUNT_MANAGEMENT_BATTLE_NET_DESC,
				OnUpdate = BNGetInfo and function(t)
					t.saved = EnableBattleNet;
					return app.AlwaysShowUpdate(t);
				end or nil,
				OnClick = function(row, button)
					EnableBattleNet = not EnableBattleNet;
					row.ref.saved = EnableBattleNet;
					self:Redraw();
					return true;
				end,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_CHARACTERS, {
				icon = 526421,
				description = L.SYNC_CHARACTERS_TOOLTIP,
				expanded = true,
				characters = {},
				g = {},
				OnTooltip = OnTooltipForCharacterHeader,
				OnUpdate = function(data)
					local g, characters = data.g, data.characters;
					wipe(g);
					for guid,characterData in pairs(CharacterData) do
						if characterData then
							local character = characters[guid];
							if not character then
								character = app.CreateUnit(guid, {
									OnClick = OnClickForCharacter,
									OnTooltip = OnTooltipForCharacter,
									OnUpdate = app.AlwaysShowUpdate,
									name = characterData.name,
									trackable = true,
									visible = true,
									parent = data,
								});
								characters[guid] = character;
							end
							character.totalTimePlayed = characterData.totalTimePlayed;
							character.saved = not characterData.ignored and 1;
							character.lvl = characterData.lvl;
							g[#g+1] = character
						end
					end

					if #g < 1 then
						tinsert(g, app.CreateRawText(L.NO_CHARACTERS_FOUND, {
							OnUpdate = app.AlwaysShowUpdate,
							icon = 526421,
							parent = data,
						}));
					else
						data.SortType = "textAndLvl";
					end
					return app.AlwaysShowUpdate(data);
				end,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_LINKED_CHARACTERS, {	-- Linked Characters
				icon = 526421,
				description = L.ACCOUNT_MANAGEMENT_LINKED_CHARACTERS_DESC,
				expanded = true,
				g = {},
				OnUpdate = function(data)
					local g = data.g;
					wipe(g);
					local matches = IndexLinkedCharacters();
					for identifier,allowed in pairs(LinkedCharacters) do
						if allowed then
							local address, character = ResolveCharacterLink(identifier, matches);
							if character then
								tinsert(g, app.CreateUnit(character.guid, {
									datalink = identifier,
									OnClick = OnClickForLinkedAccount,
									OnTooltip = OnTooltipForLinkedAccount,
									OnUpdate = app.AlwaysShowUpdate,
									parent = data,
								}));
							else
								tinsert(g, app.CreateRawText(address or identifier, {
									text = address or identifier,
									datalink = identifier,
									OnClick = OnClickForLinkedAccount,
									OnTooltip = OnTooltipForLinkedAccount,
									OnUpdate = app.AlwaysShowUpdate,
									icon = 526421,
									parent = data,
								}));
							end
						end
					end

					if #g < 1 then
						tinsert(g, app.CreateRawText(L.NO_LINKED_ACCOUNTS, {
							OnUpdate = app.AlwaysShowUpdate,
							icon = 526421,
							parent = data,
						}));
					end
					return app.AlwaysShowUpdate(data);
				end,
			}),
			app.CreateRawText(L.ACCOUNT_MANAGEMENT_SYNC_QUEUE, {	-- Pending Sync Queue
				icon = app.IsTBC and 133471 or 236681,
				description = L.ACCOUNT_MANAGEMENT_SYNC_QUEUE_DESC,
				expanded = true,
				g = {},
				OnUpdate = function(data)
					local g = data.g;
					wipe(g);
					local senders = {};
					for sender,_ in pairs(pendingReceiveChunksForUser) do
						senders[sender] = 1;
					end
					for sender,_ in pairs(pendingSendChunksForUser) do
						senders[sender] = 1;
					end
					for sender,_ in pairs(senders) do
						tinsert(g, app.CreateRawText(tostring(sender), {
							datalink = sender,
							OnClick = OnClickForSyncQueue,
							OnTooltip = OnTooltipForSyncQueue,
							OnUpdate = OnUpdateForSyncQueue,
							icon = 526421,
							parent = data,
						}));
					end

					data.visible = #g > 0;
					return true;
				end,
			}),
		};
		self:SetData(app.CreateRawText(L.ACCOUNT_MANAGEMENT, {
			icon = app.asset("WindowIcon_AccountManagement"),
			description = L.ACCOUNT_MANAGEMENT_WINDOW_TOOLTIP,
			visible = true,
			expanded = true,
			indent = 0,
			back = 1,
			g = {},
			OnUpdate = function(data)
				local g = data.g;
				if #g < 1 then
					for i,option in ipairs(options) do
						option.parent = data;
						g[#g+1] = option
					end
				end
			end,
		}));
	end,
	OnLoad = function(self, settings)
		CurrentCharacter = app.CurrentCharacter;
		EnableBattleNet = settings.EnableBattleNet;

		-- Rebuild lookup keys before AutoSync. UpdateOnlineAccounts refreshes all session IDs.
		for guid,character in pairs(CharacterData) do
			character.Identifier = GetSavedCharacterIdentifier(character);
			character.bnetAccountID = nil;
		end

		-- Setup the saved variable for Linked Characters
		local linked = settings.LinkedCharacters;
		if not linked then
			linked = LinkedCharacters;
		else
			LinkedCharacters = linked;
		end
		settings.LinkedCharacters = linked;
		setmetatable(linked, { __index = SilentlyLinkedCharacters });

		-- Cache the current character's BattleTag.
		if BNGetInfo then
			local battleTag = select(2, BNGetInfo());
			if battleTag and battleTag ~= "" then
				SilentlyLinkedCharacters[battleTag] = true;
				CurrentCharacter.battleTag = battleTag;
			end
		end

		-- Register for Addon Messaging
		C_ChatInfo.RegisterAddonMessagePrefix(AddonMessagePrefix);
		pcall(self.RegisterEvent, self, "BN_CHAT_MSG_ADDON");
		self:RegisterEvent("CHAT_MSG_ADDON");
		if settings.AutoSync then
			BroadcastMessage("AutoSync", "check," .. GetSyncIdentityToken());
		else
			-- Cache some things related to BattleNet. (this happens in the BroadcastMessage function already)
			UpdateBattleTags();
			UpdateOnlineAccounts();
		end
	end,
	OnSave = function(self, settings)
		settings.EnableBattleNet = EnableBattleNet;
	end,
});

app:CreateWindow("Character Unique Data", {
	SettingsGroup = "Tools",
	OnInit = function(self)
		local SearchForObject = app.SearchForObject

		-- Map CurrentCharacter table names to object names
		local FieldToTypeKey = {
			Achievements = "achievementID",
			AzeriteEssenceRanks = "azeriteessenceID",
			BattlePets = "speciesID",
			Conduits = "conduitID",
			Exploration = "explorationID",
			Factions = "factionID",
			FirstCrafts = "firstcraftID",
			FlightPaths = "flightpathID",
			Followers = "followerID",
			GarrisonBuildings = "garrisonbuildingID",
			Mounts = "spellID",
			Professions = "professionID",
			ProfessionNodes = "professionnodeID",
			Quests = "questID",
			Spells = "spellID",
			Titles = "titleID",
		}

		local InvalidFlags = {
			repeatable = true,
			isWorldQuest = true,
			isDaily = true,
			isWeekly = true,
			isMonthly = true,
			isYearly = true,
		}

		local ManualFilters = {
			-- Battle Pets and Appearances have spellID sometimes, we should not care about that
			spellID = {
				BattlePetWithItem = true,
				ItemWithAppearance = true,
			},
			-- HQTs on Mounts would be probably way to confusing for users
			questID = {
				MountWithItem = true,
			},
			-- Show only Garrison Buildings as GarrisonBuildingWithItem
			garrisonbuildingID = {
				GarrisonBuilding = true,
			},
		}

		local function IsInvalidObject(obj)
			if not obj then return false end
			if obj.collectible == false or obj.u == 5 then return true end

			for flag in pairs(InvalidFlags) do
				if obj[flag] then
					return true
				end
			end
		end

		local function IsManuallyFiltered(typeKey, obj)
			if not obj then return false end
			local rules = ManualFilters[typeKey]
			return rules and rules[obj.__type] or false
		end

		local function ExistsOnAnotherCharacter(field, id, currentGuid)
			for guid, character in pairs(CharacterData) do
				if guid ~= currentGuid then
					local t = character[field]
					if t and t[id] then
						return true
					end
				end
			end
		end

		local function SearchTypeObject(typeKey, id)
			local o = setmetatable({ OnUpdate = app.ForceShowUpdate, g = app.EmptyTable }, {
					__index = id and (SearchForObject(typeKey, id, "key")
									or SearchForObject(typeKey, id, "field")
									or app.__CreateObject({[typeKey]=id}))
								or setmetatable({name=EMPTY}, app.BaseClass)
				})
			-- app.PrintDebug("Created", typeKey, id, "->", o.name or "???")
			-- app.PrintTable(o)
			return o
		end

		local function IsUniqueToCharacter(field, id, currentGuid)
			local typeKey = FieldToTypeKey[field]
			if not typeKey then return false end

			-- Get the actual object
			local obj = SearchTypeObject(typeKey, id)

			-- Filter repeatable / non-collectible stuff
			if IsInvalidObject(obj) then
				return false
			end

			-- Manual corrections layer
			if IsManuallyFiltered(typeKey, obj) then
				return false
			end

			-- Check whether any other character already has this ID
			if ExistsOnAnotherCharacter(field, id, currentGuid) then
				return false
			end

			return true
		end

		local function BuildCharacterData(character, guid)
			local g = {}

			for field, values in pairs(character) do
				local typeKey = FieldToTypeKey[field]
				if typeKey and type(values) == "table" then
					for id, collected in pairs(values) do
						if collected and IsUniqueToCharacter(field, id, guid) then
							g[#g + 1] = SearchTypeObject(typeKey, id)
						end
					end
				end
			end

			return g
		end

		-- Initialize the window data object
		self:SetData(app.CreateRawText(L.CHARACTER_UNIQUE_DATA, {
			icon = 134400,
			description = L.CHARACTER_UNIQUE_DATA_TOOLTIP,
			visible = true,
			back = 1,
			g = {},
			OnUpdate = function(data)
				if data.character and not data._built then
					local results = BuildCharacterData(data.character, data.guid)

					-- Create the character unit
					local unit = app.CreateUnit(data.guid, {
						name = data.character.name,
						trackable = true,
						visible = true,
						expanded = true,
						OnUpdate = app.AlwaysShowUpdate,
						parent = data,
						g = {},
					})

					-- Show only dynamic categories
					if #results > 0 then
						local summary = self.SearchAPI.BuildDynamicCategorySummaryForSearchResults(results)
						if summary then
							summary.expanded = true
							summary.OnSetVisibility = app.ReturnTrue
							summary.parent = unit
							summary.sourceParent = unit
							unit.g[#unit.g+1] = summary
						end
					end

					wipe(data.g)
					data.g[#data.g+1] = unit
					self:AssignChildren();

					data._built = true
				end
			end,
		}))
	end,
});
