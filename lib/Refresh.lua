-- Refresh Lib
local _, app = ...;

local OneTimeFixFunctions = {}
if app.IsRetail then

--- @type function,function,function
local select, ipairs, pairs
	= select, ipairs, pairs;
local ATTAccountWideData

local function CacheAccountWideMiscQuests()
	local oneTimeQuests = ATTAccountWideData.OneTimeQuests
	local IsQuestFlaggedCompleted = app.IsQuestFlaggedCompleted

	-- Cache some collection states for misc. once-per-account quests
	for _,questID in ipairs(app.OPAQDB or app.EmptyTable) do
		-- If this Character has the Quest completed and it is not marked as completed for Account or not for specific Character
		if not oneTimeQuests[questID] and IsQuestFlaggedCompleted(questID) then
			-- Mark the character which completed the Quest
			oneTimeQuests[questID] = app.GUID
		end
		-- otherwise indicate the one-time-nature of the quest
		if oneTimeQuests[questID] == nil then
			oneTimeQuests[questID] = false
		end
	end
end
local function FixNonOneTimeQuests(currentCharacter, accountWideData, characterData)
	local oneTimeQuests = accountWideData.OneTimeQuests;

	-- if we ever erroneously add an account-wide quest and find out it isn't put it here so it reverts back to being handled as a normal quest
	for _,questID in ipairs(app.NonOPAQDB or app.EmptyTable) do
		oneTimeQuests[questID] = nil;
	end
	-- quests in AccountWideQuestsDB will automatically be removed from OneTimeQuests
	for questID,_ in pairs(app.AccountWideQuestsDB) do
		oneTimeQuests[questID] = nil;
	end
	-- if someone gets a one-time quest flagged as completed, then later removes that character, we need to make sure we don't continue tracking that quest as completed by the unknown character since the Quests logic expects this situation to remain as a 'collected' quest, but the lack of character cached data will turn it into a non-collected situation, lingering forever for that player
	for questID,charGuid in pairs(oneTimeQuests) do
		if charGuid and not characterData[charGuid] then
			app.print("Cleaned up One-Time Quest marked as completed by an Unknown character UID:",charGuid,app:RawSearchLink("questID",questID,"field"))
			oneTimeQuests[questID] = nil
		-- elseif characterData[charGuid] then
		-- 	app.PrintDebug("Character with completed One-Time Quest still valid",charGuid,app:RawSearchLink("questID",questID,"field"))
		end
	end
end
-- ref. https://github.com/ATTWoWAddon/AllTheThings/commit/d1b02b8021a7f2aa80c03d212a2ea54a443e9117
OneTimeFixFunctions.Spell148972 = function(currentCharacter, accountWideData, characterData)
	local found
	for charGuid,charData in pairs(characterData) do
		if charData.Spells and charData.Spells[148972] then
			charData.Spells[148972] = nil
			found = true
		end
	end
	if found then
		app.print(app.Modules.Color.Colorize("One-Time removal for inaccurate cached data performed!", app.Colors.Account),
					"If any character knows",
					app:Linkify("Spell 148972", app.Colors.ChatLink,"search:spellID:148972"),
					"they will need to log in to properly re-collect in ATT")
	end
end
-- ref. https://github.com/ATTWoWAddon/AllTheThings/commit/d1b02b8021a7f2aa80c03d212a2ea54a443e9117
OneTimeFixFunctions.Spell241857 = function(currentCharacter, accountWideData, characterData)
	local found
	for charGuid,charData in pairs(characterData) do
		if charData.Spells and charData.Spells[241857] then
			charData.Spells[241857] = nil
			found = true
		end
	end
	if found then
		app.print(app.Modules.Color.Colorize("One-Time removal for inaccurate cached data performed!", app.Colors.Account),
					"If any character knows",
					app:Linkify("Spell 241857", app.Colors.ChatLink,"search:spellID:241857"),
					"they will need to log in to properly re-collect in ATT")
	end
end
local function CheckOncePerAccountQuestsForCharacter()
	-- Double check if any once-per-account quests which haven't been detected as being completed are completed by this character
	local oneTimeQuests = ATTAccountWideData.OneTimeQuests
	local IsQuestFlaggedCompleted = app.IsQuestFlaggedCompleted;
	local charGuid = app.GUID;
	for questID,questGuid in pairs(oneTimeQuests) do
		-- If this Character has the Quest completed and it is not marked as completed for Account or not for specific Character
		if IsQuestFlaggedCompleted(questID) then
			-- Throw up a warning to report if this was already completed by another character
			if questGuid and questGuid ~= charGuid then
				app.PrintDebug("One-Time-Quest ID " .. app:Linkify(questID,app.Colors.ChatLink,"search:questID:"..questID) .. " was previously marked as completed, but is also completed on the current character!");
			end
			-- Mark the character which completed the Quest
			oneTimeQuests[questID] = charGuid;
		end
	end
end

app.AddEventHandler("OnRefreshCollections", CacheAccountWideMiscQuests)
app.AddEventHandler("OnRefreshCollections", CheckOncePerAccountQuestsForCharacter)
app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData)
	ATTAccountWideData = accountWideData
end)
app.AddEventHandler("OnAfterSavedVariablesAvailable", FixNonOneTimeQuests)
end

-- ref. 1 represents account-wide completion, so all old data needs to be wiped initially to allow proper re-caching
OneTimeFixFunctions.PreATT5_0_14AWQuests = function(currentCharacter, accountWideData, characterData)
	local quests = accountWideData.Quests
	if not quests then return end

	if not accountWideData.PriorQuests then accountWideData.PriorQuests = {} end
	local priorQuests = accountWideData.PriorQuests
	for questID,completion in pairs(quests) do
		if completion == 1 then
			quests[questID] = nil
			priorQuests[questID] = 1
		end
	end

	app.print("One-Time cleanup of old-format account-wide quest completion cache performed!")
end
-- ref. convert profile filter data to properly setup Default toggle
OneTimeFixFunctions.ConvertAccountModeFiltersForProfiles = function(currentCharacter, accountWideData)
	app.AddEventHandler("OnAfterSavedVariablesAvailable", function(currentCharacter, accountWideData)

		local profiles = AllTheThingsProfiles.Profiles
		if not profiles then return end

		local profileFilters, filters

		for key,profile in pairs(profiles) do
			filters = profile.Filters
			-- if there's no General section in the Profile then skip
			if profile.General then
				if profile.General.AccountMode then
					profileFilters = {}
					app.CloneDictionary(filters or app.EmptyTable, profileFilters)
					profile.General["Profile:Filters"] = profileFilters
					profile.General["Profile:DefaultFilters"] = true
					-- make sure all Equipment filters are assigned in the Account mode Default profile
					for k in pairs(app.EquipmentFilters) do
						filters[k] = true
					end
				else
					-- User has never assigned any Filter manually, they are in "Default" Filtering
					if not filters or not next(filters) then
						profile.General["Profile:DefaultFilters"] = true
					else
						profile.General["Profile:DefaultFilters"] = false
						profileFilters = {}
						app.CloneDictionary(filters, profileFilters)
						profile.General["Profile:Filters"] = profileFilters
					end
				end
			end
		end
		app.print("One-Time conversion of Profile Filter sets performed!")
	end)
end
--- Saved global-window fields are a dictionary and may include custom persistent values.
---@class ATTWhiteGrayTransmogGlobalWindowSettings
---@field visible boolean? # Whether the window is visible.
---@field ShouldAutomaticallyOpen boolean? # Whether the window opens automatically.
---@field point string? # Saved anchor point on the window.
---@field relativePoint string? # Saved anchor point on the relative frame.
---@field relativeTo string? # Saved global frame name used as the window's anchor.
---@field x number? # Horizontal offset.
---@field y number? # Vertical offset.
---@field width number? # Saved window width.
---@field height number? # Saved window height.
---@field isLocked boolean? # Whether the window is locked.
---@field movable boolean? # Whether the window is movable.
---@field resizable boolean? # Whether the window is resizable.
---@field scale number? # Saved frame scale.
---@field alpha number? # Saved frame opacity.
---@field [string] any # Persisted window fields can contain arbitrary custom data.

--- Profile window settings combine an ordered point list with named layout options.
---@class ATTWhiteGrayTransmogProfilePoint
---@field Point string? # Anchor point on the window, when saved.
---@field PointRef string? # Anchor point on the relative frame, when saved.
---@field X number? # Horizontal offset, when saved.
---@field Y number? # Vertical offset, when saved.

---@class ATTWhiteGrayTransmogProfileWindowSettings
---@field Width number? # Saved profile width.
---@field Height number? # Saved profile height.
---@field Locked boolean? # Whether the window is locked.
---@field visible boolean? # Whether the window is visible.
---@field [number] ATTWhiteGrayTransmogProfilePoint # Ordered points; the last applied point can determine the final position.
---@field [string] any # Named or custom saved options outside the point list can have arbitrary values.

---@class ATTWhiteGrayTransmogSavedProfile
---@field Windows table<string, ATTWhiteGrayTransmogProfileWindowSettings>? # Window settings keyed by window suffix.
---@field [string] any # Other profile fields can contain arbitrary saved data.

---@class ATTWhiteGrayTransmogSavedVariables
---@field Windows table<string, ATTWhiteGrayTransmogGlobalWindowSettings>? # Global window settings keyed by window suffix.

--- Merge global SavedVariables window dictionaries; every non-nil target value wins, including false and zero.
---@param windowSettings table<string, ATTWhiteGrayTransmogGlobalWindowSettings> # Global window settings indexed by suffix.
---@param oldSuffix string # Previously persisted window suffix.
---@param newSuffix string # Canonical window suffix.
local function MergeWindowSettings(windowSettings, oldSuffix, newSuffix)
	local oldSettings = windowSettings[oldSuffix]
	if type(oldSettings) ~= "table" then return end

	local newSettings = windowSettings[newSuffix]
	if newSettings == nil then
		windowSettings[newSuffix] = oldSettings
	elseif type(newSettings) == "table" then
		for key,value in pairs(oldSettings) do
			if newSettings[key] == nil then
				newSettings[key] = value
			end
		end
	else
		return
	end
	windowSettings[oldSuffix] = nil
end
--- Merge profile settings without combining two ordered point lists.
--- If the target already has any numeric point, preserve its whole point list and only fill missing named fields.
---@param windowSettings table<string, ATTWhiteGrayTransmogProfileWindowSettings> # Per-profile window settings indexed by suffix.
---@param oldSuffix string # Previously persisted window suffix.
---@param newSuffix string # Canonical window suffix.
local function MergeProfileWindowSettings(windowSettings, oldSuffix, newSuffix)
	local oldSettings = windowSettings[oldSuffix]
	if type(oldSettings) ~= "table" then return end

	local newSettings = windowSettings[newSuffix]
	if newSettings == nil then
		windowSettings[newSuffix] = oldSettings
	elseif type(newSettings) == "table" then
		-- Profile points are applied in sequence, so mixing old and new points can override the new position.
		local hasNewPoints = false
		for key in pairs(newSettings) do
			if type(key) == "number" then
				hasNewPoints = true
				break
			end
		end
		for key,value in pairs(oldSettings) do
			if type(key) ~= "number" or not hasNewPoints then
				if newSettings[key] == nil then
					newSettings[key] = value
				end
			end
		end
	else
		return
	end
	windowSettings[oldSuffix] = nil
end
--- Move a window's saved global and profile settings (and anchors to its frame) from an old suffix to a new one.
---@param oldSuffix string # Previously persisted window suffix.
---@param newSuffix string # Canonical window suffix.
local function RenameSavedWindow(oldSuffix, newSuffix)
	local oldFrameName = "ATTWindow" .. oldSuffix
	local newFrameName = "ATTWindow" .. newSuffix
	---@type table<string, ATTWhiteGrayTransmogGlobalWindowSettings>?
	local savedWindows = AllTheThingsSavedVariables and AllTheThingsSavedVariables.Windows

	if type(savedWindows) == "table" then
		MergeWindowSettings(savedWindows, oldSuffix, newSuffix)
		for _,settings in pairs(savedWindows) do
			if type(settings) == "table" and settings.relativeTo == oldFrameName then
				settings.relativeTo = newFrameName
			end
		end
	end

	---@type table<string, ATTWhiteGrayTransmogSavedProfile>?
	local profiles = AllTheThingsProfiles and AllTheThingsProfiles.Profiles
	if type(profiles) == "table" then
		for _,profile in pairs(profiles) do
			if type(profile) == "table" and type(profile.Windows) == "table" then
				MergeProfileWindowSettings(profile.Windows, oldSuffix, newSuffix)
			end
		end
	end
end
--- Runs once from the SavedVariables-available handler, before Settings initialization and window OnInit.
--- The runner records its persistent one-time marker before calling this migration.
--- The callback ignores the runner's character and account arguments.
OneTimeFixFunctions.RenameWhiteAndGrayTransmogWindow = function()
	RenameSavedWindow("White Collectible Transmog", "White and Gray Transmog")
end
--- The Battle Pets window came from the ATT-Window-Battle-Pets extension, which saved it under its X-Suffix.
OneTimeFixFunctions.MoveBattlePetsExtensionWindow = function()
	RenameSavedWindow("/attbattlepets", "Battle Pets")
end

-- Upgrade only complete map hashes. Keep CreateHash's optional rank and
-- nomerge suffixes and leave labels containing "mapID" untouched.
local function UpgradeMapHash(hash)
	if hash:sub(1, 5) == "mapID" then
		local base = hash:gsub("__%d+$", ""):gsub("%.%d+$", "")
		if base:match("^mapID%-?%d+$") then
			return "UiMapID" .. hash:sub(6)
		end
	end
	return hash
end
-- ATT owns its shortcuts and popouts. TomTom stores its own copies, so its
-- reader also needs this conversion after the account fix has run.
function app.UpgradeUiMapSourcePath(path)
	if type(path) ~= "string" or not path:find("mapID", 1, true) then return path end
	return (path:gsub("[^>]+", UpgradeMapHash))
end

-- Shortcuts can be restored separately from the account's one-time fixes.
-- Only unversioned entries use mapID for UI maps. Version 2 stores literal
-- hashes, and an unknown version must remain saved for a compatible reader.
app.ShortcutPathVersion = 2
function app.UpgradeUiMapShortcut(entry)
	if type(entry) ~= "table" then return false end
	if entry.pathVersion == nil then
		if entry.key == "mapID" then entry.key = "UiMapID" end
		entry.path = app.UpgradeUiMapSourcePath(entry.path)
		-- Removed locations are keys in a set. Rebuild it separately so
		-- converting one path cannot skip another during traversal.
		if type(entry.removedPaths) == "table" then
			local removed = {}
			for path, value in pairs(entry.removedPaths) do
				removed[app.UpgradeUiMapSourcePath(path)] = value
			end
			entry.removedPaths = removed
		end
		entry.pathVersion = app.ShortcutPathVersion
	end
	return entry.pathVersion == app.ShortcutPathVersion
end

-- Cleaned Debugger groups can lose their runtime key. Visit only history
-- roots and their child lists, leaving coordinates and metadata intact.
local function UpgradeDebugMapGroups(groups)
	if type(groups) ~= "table" then return end
	for _,group in ipairs(groups) do
		if type(group) == "table" then
			local id, key = group.mapID, group.key
			-- Keep conflicting IDs for review. A cleaned ATT map may have no key,
			-- but a Blizzard map info record carries mapType or parentMapID.
			if type(id) == "number" and id % 1 == 0
				and (key == nil or key == "mapID" or key == "UiMapID")
				and group.mapType == nil and group.parentMapID == nil
				and (group.UiMapID == nil or group.UiMapID == id) then
				group.UiMapID, group.mapID = id, nil
				if key == "mapID" then group.key = "UiMapID" end
			end
			UpgradeDebugMapGroups(group.g)
		end
	end
end
-- Manual imports can bring back old exports after the account fix has run.
app.UpgradeDebugMapGroups = UpgradeDebugMapGroups

-- Upgrade ATT's saved map references before Prime and the tools read them.
-- Keep the full path even for unavailable content. An ID alone can point
-- to a different occurrence of the same quest, item or map.
OneTimeFixFunctions.UpgradeUiMapData = function(_, accountWideData)
	local upgrade = app.UpgradeUiMapSourcePath
	local shortcuts = accountWideData.Shortcuts
	if type(shortcuts) == "table" then
		for _,entry in ipairs(shortcuts) do
			app.UpgradeUiMapShortcut(entry)
		end
	end

	-- A popout uses its path as its window suffix. Collect old names first
	-- so RenameSavedWindow can move layouts without adding keys during iteration.
	local moves = {}
	local function QueueWindow(suffix)
		local current = upgrade(suffix)
		if current ~= suffix then moves[suffix] = current end
	end
	local saved = AllTheThingsSavedVariables
	local windows = type(saved) == "table" and saved.Windows
	if type(windows) == "table" then
		-- List and Item Filter persist literal field names for their searches.
		local list = windows.List
		if type(list) == "table" and list.DataType == "mapID" then list.DataType = "UiMapID" end
		local filter = windows["Item Filter"]
		local setup = type(filter) == "table" and filter.SearchSetup
		if type(setup) == "table" and setup.field == "mapID" then setup.field = "UiMapID" end

		for suffix,settings in pairs(windows) do
			if type(settings) == "table" then
				if settings.dynamic then
					if settings.key == "mapID" then settings.key = "UiMapID" end
					settings.sourcePath = upgrade(settings.sourcePath)
					QueueWindow(suffix)
				end
				if type(settings.relativeTo) == "string" then
					QueueWindow(settings.relativeTo:match("^ATTWindow(.+)$"))
				end
			end
		end
	end
	-- Closing a popout clears its global entry. A profile can still remember
	-- its position, even when no open window refers to it.
	local profiles = AllTheThingsProfiles and AllTheThingsProfiles.Profiles
	if type(profiles) == "table" then
		for _,profile in pairs(profiles) do
			if type(profile) == "table" and type(profile.Windows) == "table" then
				for suffix in pairs(profile.Windows) do QueueWindow(suffix) end
			end
		end
	end
	for oldSuffix,newSuffix in pairs(moves) do
		RenameSavedWindow(oldSuffix, newSuffix)
	end
	UpgradeDebugMapGroups(AllTheThingsDebugData)
end

--- Run on every login after saved settings load; prebuild the lazy target before dependent windows apply anchors.
--- GetWindow constructs the frame without showing it; this also covers logins after the one-time migration marker is set.
app.AddEventHandler("OnAfterSavedVariablesAvailable", function()
	---@type table<string, ATTWhiteGrayTransmogGlobalWindowSettings>?
	local savedWindows = AllTheThingsSavedVariables and AllTheThingsSavedVariables.Windows
	if type(savedWindows) ~= "table" then return end
	local suffix = "White and Gray Transmog"
	local frameName = "ATTWindow" .. suffix
	for _,settings in pairs(savedWindows) do
		if type(settings) == "table" and settings.relativeTo == frameName then
			app:GetWindow(suffix)
			return
		end
	end
end)
-- ref. the Celebrate, Warn:Removed and PlayDeathSound settings were replaced by the per-type sound settings
-- ('Audio:<TYPE>', Features > Audio). For a few days those types were toggled account-wide (MutedSoundTypes).
-- Copies both onto each Profile's 'Audio:<TYPE>' settings which have no value yet (a type played only when both
-- allowed it), then removes the old settings.
local OldSoundSettings = {
	COMPLETE = "Celebrate",
	FANFARE = "Celebrate",
	MOUNTFANFARE = "Celebrate",
	REMOVE = "Warn:Removed",
	DEATH = "PlayDeathSound",
	RAREFIND = false,
	REPORT = false,
}
local function ConvertSoundSettings(raw, muted)
	if type(raw) ~= "table" then return end
	local tooltips = type(raw.Tooltips) == "table" and raw.Tooltips or {}
	local general = raw.General
	local key, old, isMuted, enabled
	for soundType,oldKey in pairs(OldSoundSettings) do
		key = "Audio:" .. soundType
		if not general or general[key] == nil then
			old = nil
			if oldKey then old = tooltips[oldKey] end
			isMuted = muted[soundType]
			if soundType == "DEATH" then
				-- the death sound was off unless turned on, which is still its default
				enabled = (old == true or isMuted == false) and isMuted ~= true
				if enabled then
					if not general then general = {}; raw.General = general end
					general[key] = true
				end
			elseif old == false or isMuted == true then
				if not general then general = {}; raw.General = general end
				general[key] = false
			end
		end
	end
	tooltips.Celebrate = nil
	tooltips["Warn:Removed"] = nil
	tooltips.PlayDeathSound = nil
end
OneTimeFixFunctions.ConvertSoundSettingsToProfiles = function()
	local savedVariables = AllTheThingsSavedVariables
	local muted = type(savedVariables) == "table" and type(savedVariables.MutedSoundTypes) == "table"
		and savedVariables.MutedSoundTypes or {}
	ConvertSoundSettings(AllTheThingsSettings, muted)
	local profiles = AllTheThingsProfiles and AllTheThingsProfiles.Profiles
	if type(profiles) == "table" then
		for _,profile in pairs(profiles) do
			ConvertSoundSettings(profile, muted)
		end
	end
	if type(savedVariables) == "table" then savedVariables.MutedSoundTypes = nil end
end
-- ref. the enabled Sound Packs were saved account-wide (EnabledSoundPacks, or CurrentSoundPack before several could be
-- combined) and are now the Profile setting 'Audio:EnabledSoundPacks' (a list of names, default { "Default" }).
-- Copies them onto each Profile which has no value yet, then removes the account-wide ones.
OneTimeFixFunctions.MoveSoundPacksToProfiles = function()
	local savedVariables = AllTheThingsSavedVariables
	if type(savedVariables) ~= "table" then return end
	local list = {}
	if type(savedVariables.EnabledSoundPacks) == "table" then
		for name,enabled in pairs(savedVariables.EnabledSoundPacks) do
			if enabled and type(name) == "string" then list[#list + 1] = name end
		end
	elseif type(savedVariables.CurrentSoundPack) == "string" then
		list[1] = savedVariables.CurrentSoundPack
	end
	table.sort(list)
	savedVariables.EnabledSoundPacks = nil
	savedVariables.CurrentSoundPack = nil
	-- the default needs no value
	if #list == 0 or (#list == 1 and list[1] == "Default") then return end

	local function CopySoundPacks(raw)
		if type(raw) ~= "table" then return end
		local general = raw.General
		if type(general) ~= "table" then
			general = {}
			raw.General = general
		end
		if general["Audio:EnabledSoundPacks"] == nil then
			-- each Profile gets its own list
			local copy = {}
			for i,name in ipairs(list) do copy[i] = name end
			general["Audio:EnabledSoundPacks"] = copy
		end
	end
	CopySoundPacks(AllTheThingsSettings)
	local profiles = AllTheThingsProfiles and AllTheThingsProfiles.Profiles
	if type(profiles) == "table" then
		for _,profile in pairs(profiles) do
			CopySoundPacks(profile)
		end
	end
end
--- Read the saved links before Account Management builds its window and replaces old identifiers.
---@param currentCharacter ATTAccountCharacter # Current player, already refreshed by GUID.
---@param accountWideData table # Account data containing the fix markers.
---@param characterData table<string, ATTAccountCharacter> # Saved characters by GUID.
local function MigrateForeverCharacterLinks(currentCharacter, accountWideData, characterData)
	local windows = AllTheThingsSavedVariables and AllTheThingsSavedVariables.Windows
	local settings = windows and windows["Account Management"]
	local links = settings and settings.LinkedCharacters
	if type(links) == "table" then app.MigrateForeverCharacterLinks(characterData, links) end
end

local function OneTimeFixes(currentCharacter, accountWideData, characterData)
	-- Registration marks a fix as applied, so wait for the first login with hidden realms.
	if app.IsForever and app.HasRegionalUniqueNames and currentCharacter.realm == "" then
		OneTimeFixFunctions.MigrateForeverCharacterLinks = MigrateForeverCharacterLinks
	end
	if not accountWideData.OneTimeFixes then accountWideData.OneTimeFixes = {} end
	local appliedFixes = accountWideData.OneTimeFixes

	for fix,func in pairs(OneTimeFixFunctions) do
		if not appliedFixes[fix] then
			appliedFixes[fix] = 1
			func(currentCharacter, accountWideData, characterData)
		end
	end

	OneTimeFixFunctions = nil
end
app.AddEventHandler("OnSavedVariablesAvailable", OneTimeFixes)

-- for the first auto-refresh, don't actually print to chat since some users don't like that auto-chat on login
---@type function
local InCombatLockdown = InCombatLockdown;
---@type function
local print = app.EmptyFunction;
app.__FirstRefresh = true;
local IsRefreshing

-- OnRefreshComplete ends every Recalculate, a change of settings included: only one which follows a refresh of the
-- collections (app.RefreshCollections) reports it
app.AddEventHandler("OnRefreshComplete", function()
	if not IsRefreshing then return end
	-- Report success once refresh is done
	print(app.L.DONE_REFRESHING);
	if app.__FirstRefresh then
		app.__FirstRefresh = nil;
		-- app.PrintDebug("First Refresh Complete")
		print = app.print;
	end
	IsRefreshing = nil
end)
local function RefreshCollections()
	-- Execute the OnRefreshCollections handlers.
	app.HandleEvent("OnRefreshCollections")
end
app.RefreshCollections = function()
	if IsRefreshing then return end
	IsRefreshing = true
	if InCombatLockdown() then
		print(app.L.REFRESHING_COLLECTION,"(",COMBAT,")");
	else
		print(app.L.REFRESHING_COLLECTION);
	end

	app.CallbackHandlers.AfterCombatCallback(RefreshCollections)
end

app.AddEventHandler("OnReady", app.RefreshCollections)
