local app = select(2, ...);
app.GameBuildVersion = select(4, GetBuildInfo());
app.IsForever = app.GameBuildVersion >= 16001 and app.GameBuildVersion < 20000;
app.IsRetail = app.GameBuildVersion >= 110000;
app.IsClassic = not (app.IsRetail or app.IsForever);
-- The TBC client ships without many of the later icons the other clients have; they show as green squares there.
app.IsTBC = app.GameBuildVersion >= 20000 and app.GameBuildVersion < 30000;
-- The server/spawn fields of creature and object GUIDs are obfuscated (Forever since build 70425, retail since 12.1.7),
-- so the spawn time and layer can't be read from them anymore.
app.SpawnGUIDsObfuscated = app.IsForever or app.GameBuildVersion >= 120107;

app.EmptyFunction = function() end;
app.EmptyTable = setmetatable({}, { __newindex = app.EmptyFunction });

-- This file was created because Blizzard likes to give Crieve heart attacks with all their API changes.
-- In the future, ATT will reference all its global APIs provided by Blizzard through our WOWAPI lib.

-- ATT supports Retail, Classic clients and Forever through the same API abstraction.
-- Blizzard often restructures APIs in the Retail flavor of World of Warcraft first, and then introduces these changes to other flavors.
-- These restructuring alters function names, parameters, and adds prefixes, resulting in significant maintenance work for addons across different flavors.
-- This file was created to alleviate the burden of API conversion and to provide a stable abstraction layer.
-- Unless there are significant performance impacts, this API will strive to maintain backward compatibility and incorporate the latest Blizzard APIs.
-- In the event of API changes, it is expected that a transition period of three to six months will be provided to allow developers to transition to the new API.
-- Unless Blizzard disables a specific API during an update, making it impossible to implement in any way, API changes will not take effect immediately.

local lib = setmetatable({}, {
	__index = function(t, key)
		-- Blizzard tries accessing ToDebugString on every table randomly because no one knows why
		if key == "ToDebugString" then
			return
		end
		error("API " .. key .. " not available! Please yell at Runaway or Crieve to add it to the WoW API Wrappers function");
	end
});

-- Local cache
local select,type,rawget
	= select,type,rawget
app.WOWAPI = lib;

-- Priority API assigner.
-- Can be used to one-line assign the most relevant API to the specified WOWAPI wrapper.
---@param name string # Name under which the selected function is stored in `app.WOWAPI`.
---@param ... function|nil # Candidate API functions in priority order; the first available function is selected.
local function AssignAPIWrapper(name, ...)
	for i = 1, select("#", ...) do
		local api = select(i, ...)  -- Get API Function
		if type(api) == "function" then
			if app.print and rawget(lib, name) then
				app.print("Warning: existing ATT.WOWAPI replaced!", name)
			end
			lib[name] = api
			return  -- Return immediately after successful assignment.
		end
	end
	-- Wrappers load before lib/Print.lua. An explicit false marks an optional
	-- binding. Missing required APIs still raise an error on access via __index.
	if app.print and rawget(lib, name) ~= false then
		app.print("No valid function for", name)
	end
end

-- On regional clients UnitName's second return is a surname.
app.HasRegionalUniqueNames = RegionalUniqueNamesEnabled and RegionalUniqueNamesEnabled();

-- System Level APIs
AssignAPIWrapper("issecretvalue", issecretvalue, function() return false; end);

if app.IsForever then
	local regionCodes = { "US", "KR", "EU", "TW", "CN" };

	--- Prefer the game account's region. A TW player can connect through the KR portal.
	---@param guid string? # Player GUID for the Battle.net query.
	---@return string? region # Region code, test region ID, or nil when unavailable.
	function lib.GetPlayerRegion(guid)
		local lookup = C_BattleNet and C_BattleNet.GetGameAccountInfoByGUID;
		local account = guid and lookup and lookup(guid);
		local id = account and account.regionID;
		if regionCodes[id] then return regionCodes[id]; end

		local clientID = GetCurrentRegion and GetCurrentRegion();
		-- An unnamed PTR region must not inherit a different portal's code.
		if type(id) == "number" and id > 0 and id ~= clientID then return "ID " .. id; end
		local code = GetCurrentRegionName and GetCurrentRegionName();
		if type(code) == "string" and code ~= "" then return code:upper(); end
		if type(clientID) == "number" and clientID > 0 then
			return regionCodes[clientID] or ("ID " .. clientID);
		end
	end

	--- Read the ruleset without guessing PvE when the client has no PvP information.
	---@return "Hardcore"|"RP-PvP"|"RP-PvE"|"PvP"|"PvE"|nil ruleset
	function lib.GetPlayerRuleset()
		if not C_GameRules then return; end
		---@type { HardcoreRuleset: Enum.GameRule?, PvPRuleset: Enum.GameRule?, RPRuleset: Enum.GameRule? }?
		local rules = Enum and Enum.GameRule;
		local active = C_GameRules.IsGameRuleActive;
		-- Hardcore has its own entry in AvailableSuperDistrict, with no PvE or RP suffix.
		local hardcore = active and rules and rules.HardcoreRuleset and active(rules.HardcoreRuleset);
		if hardcore == nil and C_GameRules.IsHardcoreActive then hardcore = C_GameRules.IsHardcoreActive(); end
		if hardcore then return "Hardcore"; end
		if not active or not rules or not rules.PvPRuleset then return; end

		local pvp = active(rules.PvPRuleset);
		if type(pvp) ~= "boolean" then return; end
		local mode = pvp and "PvP" or "PvE";
		if rules.RPRuleset and active(rules.RPRuleset) then return "RP-" .. mode; end
		return mode;
	end
end

-- Battle.net APIs
local C_BattleNet = C_BattleNet;
lib.SendGameData = false; -- Optional when the client has no game-data transport.
AssignAPIWrapper("SendGameData", C_BattleNet and C_BattleNet.SendGameData, BNSendGameData);

-- ChatInfo APIs
local C_ChatInfo = C_ChatInfo
AssignAPIWrapper("SendChatMessage", C_ChatInfo and C_ChatInfo.SendChatMessage, SendChatMessage);
AssignAPIWrapper("SendAddonMessage", C_ChatInfo and C_ChatInfo.SendAddonMessage, SendAddonMessage);

-- Combat log APIs
-- Retail and Forever only expose the event payload to Blizzard's secure UI.
lib.CombatLogGetCurrentEventInfo = false;
if app.IsClassic then
	AssignAPIWrapper("CombatLogGetCurrentEventInfo", C_CombatLog and C_CombatLog.GetCurrentEventInfo, CombatLogGetCurrentEventInfo);
end

-- Currency APIs
local C_CurrencyInfo = C_CurrencyInfo;
---@diagnostic disable-next-line: deprecated
AssignAPIWrapper("GetCoinTextureString", C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString, GetCoinTextureString);
AssignAPIWrapper("GetCurrencyInfo", C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo, GetCurrencyInfo);
AssignAPIWrapper("GetCurrencyLink", C_CurrencyInfo and C_CurrencyInfo.GetCurrencyLink, GetCurrencyLink);

-- Faction APIs
local C_Reputation = C_Reputation;
local C_GossipInfo = C_GossipInfo;

-- Here’s a small technique being used: (object1 and object2 and function).
-- If object1 exists and object2 exists, then the function is passed.
-- The object can be table, function, or anything as long as they are not nil or false, it will continue to the next evaluation.
---@diagnostic disable: deprecated
AssignAPIWrapper("GetFactionName",
	C_Reputation and C_Reputation.GetFactionDataByID and
	function(factionID)	local factionData = C_Reputation.GetFactionDataByID(factionID)
	return factionData and factionData.name end,
	GetFactionInfoByID);
AssignAPIWrapper("GetFactionLore",
	C_Reputation and C_Reputation.GetFactionDataByID and
	function(factionID)	local factionData = C_Reputation.GetFactionDataByID(factionID)
	return factionData and factionData.description end,
	GetFactionInfoByID and
	function(factionID) return select(2, GetFactionInfoByID(factionID)) end);
AssignAPIWrapper("GetFactionBonusReputation",
	C_Reputation and C_Reputation.GetFactionDataByID and
	function(factionID)	local factionData = C_Reputation.GetFactionDataByID(factionID)
	return factionData and factionData.hasBonusRepGain end,
	GetFactionInfoByID and
	function(factionID) return select(15, GetFactionInfoByID(factionID)) end);
AssignAPIWrapper("GetFactionCurrentReputation",
	C_Reputation and C_Reputation.GetFactionDataByID and
	function(factionID)	local factionData = C_Reputation.GetFactionDataByID(factionID)
	return factionData and factionData.currentStanding or 0 end,
	GetFactionInfoByID and
	function(factionID) return select(6, GetFactionInfoByID(factionID)) or 0 end);
AssignAPIWrapper("GetFactionReputationCeiling",
	C_Reputation and C_Reputation.GetFactionDataByID and
	function(factionID)	local factionData = C_Reputation.GetFactionDataByID(factionID)
	return factionData and (factionData.nextReactionThreshold - factionData.currentReactionThreshold) end,
	GetFactionInfoByID and
	function(factionID) local _, _, _, m, ma = GetFactionInfoByID(factionID) return ma and m and (ma - m) end);
AssignAPIWrapper("GetFactionReaction",
	C_Reputation and C_Reputation.GetFactionDataByID and
	function(factionID)	local factionData = C_Reputation.GetFactionDataByID(factionID)
	return factionData and factionData.reaction end,
	GetFactionInfoByID and
	function(factionID) return select(3, GetFactionInfoByID(factionID)) end);
AssignAPIWrapper("GetFriendshipReputation", C_GossipInfo and C_GossipInfo.GetFriendshipReputation, app.EmptyFunction);
---@diagnostic enable: deprecated

-- Item APIs
local C_Item = C_Item;
local C_ItemSocketInfo = C_ItemSocketInfo;
---@diagnostic disable: deprecated
AssignAPIWrapper("GetItemCount", C_Item and C_Item.GetItemCount, GetItemCount)
AssignAPIWrapper("GetItemClassInfo", C_Item and C_Item.GetItemClassInfo, GetItemClassInfo)
AssignAPIWrapper("GetItemSubClassInfo", C_Item and C_Item.GetItemSubClassInfo, GetItemSubClassInfo)
AssignAPIWrapper("GetItemIcon", C_Item and C_Item.GetItemIconByID, GetItemIcon)
AssignAPIWrapper("GetItemInfoInstant", C_Item and C_Item.GetItemInfoInstant, GetItemInfoInstant)
AssignAPIWrapper("GetItemID", C_Item and C_Item.GetItemIDForItemInfo, GetItemInfoInstant)
AssignAPIWrapper("GetItemInfo", C_Item and C_Item.GetItemInfo, GetItemInfo)
AssignAPIWrapper("GetItemSpell", C_Item and C_Item.GetItemSpell, GetItemSpell)
AssignAPIWrapper("GetDetailedItemLevelInfo", C_Item and C_Item.GetDetailedItemLevelInfo, GetDetailedItemLevelInfo)
AssignAPIWrapper("GetItemSpecInfo", C_Item and C_Item.GetItemSpecInfo, GetItemSpecInfo)
if app.GameBuildVersion >= 70000 then
	AssignAPIWrapper("IsArtifactRelicItem", C_ItemSocketInfo and C_ItemSocketInfo.IsArtifactRelicItem, IsArtifactRelicItem)
end
if C_Item and C_Item.GetItemLinkByGUID then
	lib.GetItemLinkByGUID = C_Item.GetItemLinkByGUID;
else
	lib.GetItemLinkByGUID = function(item)
		return item;
	end
end
---@diagnostic enable: deprecated

-- Merchant APIs
local C_MerchantFrame = C_MerchantFrame;
---@diagnostic disable: deprecated
AssignAPIWrapper("GetMerchantNumItems", C_MerchantFrame and C_MerchantFrame.GetNumItems, GetMerchantNumItems)
AssignAPIWrapper("GetMerchantItemLink", C_MerchantFrame and C_MerchantFrame.GetItemLink, GetMerchantItemLink)
---@diagnostic enable: deprecated

-- Party APIs
local C_PartyInfo = C_PartyInfo;
---@diagnostic disable: deprecated
AssignAPIWrapper("GetLootMethod", C_PartyInfo and C_PartyInfo.GetLootMethod, GetLootMethod)
AssignAPIWrapper("SetLootMethod", C_PartyInfo and C_PartyInfo.SetLootMethod, SetLootMethod)
AssignAPIWrapper("ConvertToRaid", C_PartyInfo and C_PartyInfo.ConvertToRaid, ConvertToRaid)
AssignAPIWrapper("InviteUnit", C_PartyInfo and C_PartyInfo.InviteUnit, InviteUnit)
AssignAPIWrapper("LeaveParty", C_PartyInfo and C_PartyInfo.LeaveParty, LeaveParty)
---@diagnostic enable: deprecated

-- Quest APIs
local C_QuestLog = C_QuestLog;
AssignAPIWrapper("IsQuestFlaggedCompletedOnAccount",
	C_QuestLog and C_QuestLog.IsQuestFlaggedCompletedOnAccount,
	function(questID) return app.IsAccountCached("Quests",questID) end)
AssignAPIWrapper("GetQuestRewardCurrencies", C_QuestLog and C_QuestLog.GetQuestRewardCurrencies, app.EmptyFunction)

-- Time APIs
local timeFormatter;
if CreateFromMixins and SecondsFormatterMixin and SecondsFormatterMixin.Init
	and SecondsFormatterMixin.Format and SecondsFormatter and SecondsFormatter.Abbreviation then
	timeFormatter = CreateFromMixins(SecondsFormatterMixin);
	timeFormatter:Init(0, SecondsFormatter.Abbreviation.Truncate);
end
AssignAPIWrapper("SecondsToTime",
	timeFormatter and function(seconds)
		-- The mixin rounds up and formats zero. ATT's two abbreviated
		-- time labels truncate fractions and leave sub-second values blank.
		seconds = math.floor(seconds);
		if seconds <= 0 then return ""; end
		return timeFormatter:Format(seconds);
	end,
	SecondsToTime);

-- C_TradeSkillUI
local C_TradeSkillUI = C_TradeSkillUI;

-- Warning: Blizzard introduced C_TradeSkillUI.GetTradeSkillTexture in Patch 4.0.1, and I have not found any information on when GetTradeSkillTexture was deprecated or removed, as well as its parameters or return values.
-- Therefore, lib.GetTradeSkillTexture will always use the implementation of C_TradeSkillUI.GetTradeSkillTexture in all cases.
-- As a result, the fallback to GetTradeSkillTexture has not been tested and is not guaranteed to work.
---@diagnostic disable-next-line: deprecated, undefined-global
AssignAPIWrapper("GetTradeSkillTexture", C_TradeSkillUI and C_TradeSkillUI.GetTradeSkillTexture, GetTradeSkillTexture);
AssignAPIWrapper("GetTradeSkillDisplayName", C_TradeSkillUI and C_TradeSkillUI.GetTradeSkillDisplayName, app.EmptyFunction);
local GetTradeSkillLineForRecipe = C_TradeSkillUI and C_TradeSkillUI.GetTradeSkillLineForRecipe;
AssignAPIWrapper("GetProfessionInfoByRecipeID", C_TradeSkillUI and C_TradeSkillUI.GetProfessionInfoByRecipeID,
	GetTradeSkillLineForRecipe and
	--- Adapts the legacy recipe skill-line result to the modern profession-info table shape.
	---@param recipeID number # Recipe spell ID.
	---@return {professionID: number}|nil professionInfo # Nil when the recipe has no skill line.
	function(recipeID)
		local professionID = GetTradeSkillLineForRecipe(recipeID);
		if professionID then return { professionID = professionID }; end
	end or app.EmptyFunction);
AssignAPIWrapper("IsTradeSkillLinked", C_TradeSkillUI and C_TradeSkillUI.IsTradeSkillLinked, IsTradeSkillLinked);

-- Settings APIs
-- Blizzard_Menu provides this template on both Classic and Mainline.
AssignAPIWrapper("CreateDropdown", function(name, parent, width)
	local dropdown = CreateFrame("DropdownButton", name, parent, "WowStyle1DropdownTemplate");
	dropdown:SetWidth(width);
	return dropdown;
end);

local Settings = Settings;
-- The old InterfaceOptions_AddCategory shim no longer registers a category.
AssignAPIWrapper("RegisterOptionsCategory",
	Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory and
	function(frame, name)
		local category = Settings.RegisterCanvasLayoutCategory(frame, name);
		Settings.RegisterAddOnCategory(category);
	end,
	app.EmptyFunction);

-- Specialization APIs
local C_SpecializationInfo = C_SpecializationInfo
-- Talent groups are loadout slots, not specialization indices.
lib.GetSpecialization = false;
AssignAPIWrapper("GetSpecialization", C_SpecializationInfo and C_SpecializationInfo.GetSpecialization, GetSpecialization);
lib.GetNumSpecializationsForClassID = false;
AssignAPIWrapper("GetNumSpecializationsForClassID",
	C_SpecializationInfo and C_SpecializationInfo.GetNumSpecializationsForClassID,
	GetNumSpecializationsForClassID);
lib.GetSpecializationInfo = false; -- Optional on clients without specialization data.
AssignAPIWrapper("GetSpecializationInfo", C_SpecializationInfo and C_SpecializationInfo.GetSpecializationInfo, GetSpecializationInfo);

-- Spell APIs
local C_Spell = C_Spell;

-- Warning: The API Wrapper for GetSpellLink is not completely equivalent.
-- GetSpellLink accepts two types of parameters: one is a single parameter "SpellIdentifier", and the other is two parameters "index" and "bookType".
-- Currently, only the first type is implemented.
-- The traditional GetSpellLink returns two values: SpellLink and SpellID, but all of usages only utilize SpellLink.
-- The C_Spell.GetSpellLink only returns SpellLink.
-- For performance reasons, lib.GetSpellLink only returns SpellLink.
---@diagnostic disable: deprecated
AssignAPIWrapper("GetSpellLink", C_Spell and C_Spell.GetSpellLink, GetSpellLink);

-- Warning: The API Wrapper for GetSpellIcon is not completely equivalent.
-- GetSpellTexture accepts two types of parameters: one is a single parameter "SpellIdentifier", and the other is two parameters "index" and "bookType".
-- Currently, only the first type is implemented.
-- The C_Spell.GetSpellTexture returns two values: iconID and originalIconID, but all of usages only utilize iconID.
-- The traditional GetSpellTexture only returns iconID.
-- For performance reasons, lib.GetSpellIcon only returns iconID.
AssignAPIWrapper("GetSpellIcon",
	C_Spell and C_Spell.GetSpellTexture,
	GetSpellTexture);

AssignAPIWrapper("GetSpellCooldown",
	C_Spell and C_Spell.GetSpellCooldown and function(spellIdentifier)
		local info = C_Spell.GetSpellCooldown(spellIdentifier);
		-- Forward restricted values untouched. Even "startTime or 0" would
		-- test a secret before the tooltip can decide to skip the line.
		if lib.issecretvalue(info) then return info; end
		if not info then return 0; end
		local start = info.startTime;
		if not lib.issecretvalue(start) and not start then start = 0; end
		return start, info.duration, info.isEnabled;
	end,
	GetSpellCooldown);

local NativeGetSpellInfo = GetSpellInfo;
AssignAPIWrapper("GetSpellName", C_Spell and C_Spell.GetSpellName, NativeGetSpellInfo);

-- Header names retry nil while ranks load. An empty string means a cached
-- spell has no rank and its bare name can be displayed.
AssignAPIWrapper("GetSpellSubtext",
	C_Spell and C_Spell.GetSpellSubtext and function(spell)
		local text = C_Spell.GetSpellSubtext(spell);
		if text == "" and C_Spell.IsSpellDataCached and not C_Spell.IsSpellDataCached(spell) then return end
		return text;
	end,
	GetSpellSubtext,
	NativeGetSpellInfo and function(spell)
		local name, rank = NativeGetSpellInfo(spell);
		if name then return rank or ""; end
	end,
	function() return ""; end); -- Clients with no rank API can still display the spell name.

-- A localized name can resolve to an override or a different rank. Only
-- return an exact match so ATT can try its explicit ranked aliases otherwise.
local ResolveSpellID = C_Spell and C_Spell.GetSpellIDForSpellIdentifier;
AssignAPIWrapper("GetSpellIDForNameAndRank",
	(ResolveSpellID or NativeGetSpellInfo) and function(name, rank)
		if not name or name == "" or not rank or rank == "" then return end
		if ResolveSpellID then
			local id = ResolveSpellID(name .. "(" .. rank .. ")");
			if id and lib.GetSpellName(id) == name and lib.GetSpellSubtext(id) == rank then return id; end
		end
		if NativeGetSpellInfo then
			-- Classic also accepts a separate rank and returns the ID in position seven.
			local found, subtext, _, _, _, _, id = NativeGetSpellInfo(name, rank);
			if found == name and subtext == rank then return id; end
		end
	end,
	app.EmptyFunction);

-- GetSpellRank was removed in 11.0
AssignAPIWrapper("GetSpellRank", GetSpellRank, app.EmptyFunction)

-- SpellBook APIs
local C_SpellBook = C_SpellBook
local SpellBank = Enum and Enum.SpellBookSpellBank;
-- ATT uses a boolean pet flag. Older callers also pass Blizzard's bank
-- numbers (Player = 0, Pet = 1), and Lua treats 0 as true.
local PetBank = SpellBank and SpellBank.Pet or 1;
local function IsPetBank(bank) return bank == true or bank == PetBank; end
local function LegacySpellPredicate(predicate)
	if not predicate then return end
	return function(id, bank) return predicate(id, IsPetBank(bank)); end
end
local function UnknownSpell() return false; end
local IsKnown = C_SpellBook and C_SpellBook.IsSpellKnown;
AssignAPIWrapper("IsSpellKnown",
	IsKnown and SpellBank and function(id, bank)
		return IsKnown(id, IsPetBank(bank) and SpellBank.Pet or SpellBank.Player);
	end,
	LegacySpellPredicate(IsSpellKnown), UnknownSpell);
AssignAPIWrapper("IsPlayerSpell",
	IsKnown and SpellBank and lib.IsSpellKnown,
	IsPlayerSpell, UnknownSpell);
local InBook = C_SpellBook and C_SpellBook.IsSpellInSpellBook;
AssignAPIWrapper("IsSpellKnownOrOverridesKnown",
	InBook and SpellBank and function(id, bank)
		return InBook(id, IsPetBank(bank) and SpellBank.Pet or SpellBank.Player, true);
	end,
	LegacySpellPredicate(IsSpellKnownOrOverridesKnown), UnknownSpell);
-- A line's offsets are only valid for slots from the same spellbook.
local ModernBook = C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines
	and C_SpellBook.GetSpellBookSkillLineInfo and C_SpellBook.GetSpellBookItemInfo and SpellBank and C_SpellBook;
lib.GetNumSpellTabs = false;
AssignAPIWrapper("GetNumSpellTabs", ModernBook and ModernBook.GetNumSpellBookSkillLines, GetNumSpellTabs);
lib.GetSpellTabInfo = false;
AssignAPIWrapper("GetSpellTabInfo",
	ModernBook and function(index)
		local line = ModernBook.GetSpellBookSkillLineInfo(index);
		if not line then return end
		-- Classic readers use the third and fourth returns as offset and count.
		return line.name, line.iconID, line.itemIndexOffset, line.numSpellBookItems,
			line.isGuild, line.offSpecID, line.shouldHide, line.specID;
	end,
	GetSpellTabInfo);

lib.GetSpellBookItemName = false;
AssignAPIWrapper("GetSpellBookItemName",
	ModernBook and function(index, bookType)
		local bank = bookType == "pet" and SpellBank.Pet or SpellBank.Player;
		local item = ModernBook.GetSpellBookItemInfo(index, bank);
		if not item or not item.spellID or item.isOffSpec then return end
		local types = Enum.SpellBookItemType;
		if types and (item.itemType == types.FutureSpell or item.itemType == types.Flyout) then return end
		return item.name, item.subName, item.spellID;
	end,
	GetSpellBookItemName);

-- Aura APIs
local C_UnitAuras = C_UnitAuras;
-- A missing lookup must not be mistaken for a confirmed missing aura.
lib.GetPlayerAuraBySpellID = false;
AssignAPIWrapper("GetPlayerAuraBySpellID", C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID, GetPlayerAuraBySpellID);
local UnitBuff = UnitBuff;
lib.GetBuffDataByIndex = false;
AssignAPIWrapper("GetBuffDataByIndex",
	C_UnitAuras and C_UnitAuras.GetBuffDataByIndex,
	UnitBuff and function(unit, index, filter)
		local name, _, _, _, _, _, _, _, _, spellID = UnitBuff(unit, index, filter);
		if not lib.issecretvalue(name) and not name then return end
		return { name = name, spellId = spellID };
	end);

---@diagnostic enable: deprecated

---@diagnostic disable: deprecated
-- AddOn metadata APIs
local C_AddOns = C_AddOns;
AssignAPIWrapper("GetAddOnMetadata", C_AddOns and C_AddOns.GetAddOnMetadata, GetAddOnMetadata);

-- Chat UI APIs
local ChatFrameUtil = ChatFrameUtil;
lib.InsertChatLink = false; -- Optional when the client has no chat insertion API.
AssignAPIWrapper("InsertChatLink", ChatFrameUtil and ChatFrameUtil.InsertLink, ChatEdit_InsertLink);
lib.OpenChat = false; -- Command help is still useful when chat is unavailable.
AssignAPIWrapper("OpenChat", ChatFrameUtil and ChatFrameUtil.OpenChat, ChatFrame_OpenChat);

-- TIME_PLAYED_MSG calls Blizzard's display function directly. Wrap the
-- current handler when Account Management loads so earlier hooks survive.
local function TimePlayedHook(owner, key)
	if not (owner and owner[key]) then return end
	return function(handler)
		local display = owner[key];
		owner[key] = function(...)
			return handler(display, ...);
		end
	end
end
AssignAPIWrapper("WrapDisplayTimePlayed",
	TimePlayedHook(ChatFrameUtil, "DisplayTimePlayed"),
	TimePlayedHook(_G, "ChatFrame_DisplayTimePlayed"),
	app.EmptyFunction);

-- Merchant information uses the modern table contract on every client.
AssignAPIWrapper("GetMerchantItemInfo",
	C_MerchantFrame and C_MerchantFrame.GetItemInfo,
	GetMerchantItemInfo and function(index)
		local name, texture, price, stackCount, numAvailable, isPurchasable, isUsable, hasExtendedCost = GetMerchantItemInfo(index);
		return {
			name = name, texture = texture, price = price, stackCount = stackCount,
			numAvailable = numAvailable, isPurchasable = isPurchasable,
			isUsable = isUsable, hasExtendedCost = hasExtendedCost,
		};
	end);

---@diagnostic enable: deprecated
