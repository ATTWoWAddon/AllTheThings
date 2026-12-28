-- BattlePet Class
local _, app = ...

-- Battle Pets are handled in Mounts & Battle Pets for Classic/TBC
if app.GameBuildVersion < 30000 and not app.IsForever then return; end

-- Globals
local wipe, setmetatable, rawget, select,pairs
	= wipe, setmetatable, rawget, select,pairs

-- WoW API Cache

-- Module

-- App

-- BattlePet Lib / Species Lib
local KEY, CACHE = "speciesID", "BattlePets"
local CLASSNAME = "BattlePet"

--- @type function,function,function,function,function,function
local C_PetJournal_GetNumCollectedInfo,C_PetJournal_GetPetInfoByPetID,C_PetJournal_GetPetInfoBySpeciesID,C_PetJournal_GetPetInfoByIndex,C_PetJournal_GetNumPets,C_PetJournal_GetPetStats
	= C_PetJournal.GetNumCollectedInfo,C_PetJournal.GetPetInfoByPetID,C_PetJournal.GetPetInfoBySpeciesID,C_PetJournal.GetPetInfoByIndex,C_PetJournal.GetNumPets,C_PetJournal.GetPetStats

local cache = app.CreateCache(KEY);
local function CacheInfo(t, field)
	local _t, id = cache.GetCached(t);
	-- speciesName, speciesIcon, petType, companionID, tooltipSource, tooltipDescription, isWild,
	-- canBattle, isTradeable, isUnique, obtainable, creatureDisplayID = C_PetJournal.GetPetInfoBySpeciesID(speciesID)
	local speciesName, speciesIcon, petType, _, _, tooltipDescription, _, _, _, _, _, creatureDisplayID = C_PetJournal_GetPetInfoBySpeciesID(id);
	if speciesName and speciesIcon and petType and tooltipDescription and creatureDisplayID then
		_t.name = speciesName;
		_t.icon = speciesIcon;
		_t.petTypeID = petType;
		_t.lore = tooltipDescription;
		_t.displayID = creatureDisplayID;
		if not t.itemID or not t.link then
			_t.text = "|cff0070dd"..speciesName.."|r";
		end
	else
		_t.name = UNKNOWN;
		if not t.itemID or not t.link then
			_t.text = "|cff0070dd"..UNKNOWN.."|r";
		end
	end
	if field then return _t[field]; end
end
-- The most copies of a given speciesID which can be owned at once (filled together with CollectedSpeciesHelper)
local SpeciesLimitHelper = {}
-- Returns how many of a given speciesID are currently collected
local CollectedSpeciesHelper = setmetatable({}, {
	__index = function(t, key)
		if key and key > 0 then
			local num, limit = C_PetJournal_GetNumCollectedInfo(key)
			-- app.PrintDebug("SPECIES->NUM",key,num,limit)
			if not num then
				-- app.PrintDebug("SpeciesID " .. key .. " was not found.")
				num = 0
			end
			t[key] = num
			SpeciesLimitHelper[key] = limit
			return num
		end
		return 0
	end
});
-- Species whose copy limit reported by the game is wrong: [speciesID] = the real limit
-- These are learned once per account and can't be caged, but the game reports a limit of 3.
-- Remove a species once Blizzard corrects its limit.
local MaxCopyExceptions = {
	[4684] = 1,	-- Timbered Sky Snakelet (In-Game Shop)
	[4811] = 1,	-- Hopeflutter (Midnight Collector's Edition)
	[4812] = 1,	-- Doomfeathers (Midnight Collector's Edition)
}
-- Optional (Track:BattlePetMaxCopies): a species is only 'saved' once the most copies the game allows are owned.
-- It still counts as one collected Thing as soon as one copy is owned.
local MAX_COPIES_SETTING = "Track:BattlePetMaxCopies"
-- (Forever has no pet battles, so neither option applies there)
local function IsTrackingMaxCopies()
	return not app.IsForever and app.Settings:Get(MAX_COPIES_SETTING)
end
-- Returns the owned count and the copy limit of the species
local function GetOwnedAndLimit(speciesID)
	local owned = CollectedSpeciesHelper[speciesID]
	return owned, MaxCopyExceptions[speciesID] or SpeciesLimitHelper[speciesID] or 1
end
-- Optional (Track:BattlePetMaxProgression): an owned copy of a species which can battle only counts once it is
-- level 25 and Rare. Alone, one such copy saves the species; with Max Copies, every copy up to the limit must be.
-- Species which can't battle have no level or quality, so they keep the copy count rule.
local MAX_PROGRESSION_SETTING = "Track:BattlePetMaxProgression"
local MAX_PET_LEVEL, RARE_QUALITY = 25, 4
local function IsTrackingMaxProgression()
	return not app.IsForever and C_PetJournal_GetPetStats and app.Settings:Get(MAX_PROGRESSION_SETTING)
end
local function IsTrackingCopiesOrProgression()
	return IsTrackingMaxCopies() or IsTrackingMaxProgression()
end
-- [speciesID] = whether the species can battle
local CanBattleHelper = setmetatable({}, {
	__index = function(t, key)
		local canBattle = select(8, C_PetJournal_GetPetInfoBySpeciesID(key)) and true or false
		t[key] = canBattle
		return canBattle
	end
});
-- [petID] = speciesID of every owned pet seen so far (defined below)
local PetIDSpeciesIDHelper
-- [speciesID] = how many owned copies are level 25 and Rare (filled by ScanMaxedCopies)
local MaxedSpeciesHelper, MaxedSpeciesScanned = {}, nil
-- [speciesID] = how many owned copies the game told level and quality of (filled by ScanMaxedCopies)
local ReadableSpeciesHelper = {}
-- [speciesID] = the level and quality of each of those copies, for the rows (filled by ScanMaxedCopies). Packed into
-- one number instead of a table per species: 3 digits a copy, level * 10 + quality, highest first
local CopyLevelsHelper = {}
-- (a number holds 5 copies exactly; more than that aren't listed)
local MAX_LISTED_COPIES = 5
local function AddCopyLevel(packed, level, quality)
	local code = level * 10 + quality
	if not packed then return code end
	-- keep them sorted, so the same copies always give the same number
	local result, scale = 0, 1
	while packed > 0 do
		local other = packed % 1000
		if code and code <= other then
			result, scale, code = result + code * scale, scale * 1000, nil
		end
		result, scale = result + other * scale, scale * 1000
		packed = (packed - other) / 1000
	end
	if code then result = result + code * scale end
	return result
end
-- [speciesID] = the level 25 Rare count from the last time every owned copy could be read, on any character.
-- The game doesn't tell the level of pets which are locked to the other faction (e.g. Horde Fanatic for the Alliance),
-- so their count comes from here. Kept account-wide, see OnSavedVariablesAvailable.
local KnownMaxedCounts = {}
-- Whether the pet is locked to the other faction
local function IsPetOfOtherFaction(petID)
	local GetPetSummonInfo, PetJournalError = C_PetJournal.GetPetSummonInfo, Enum and Enum.PetJournalError
	if not GetPetSummonInfo or not PetJournalError then return false end
	local _, reason = GetPetSummonInfo(petID)
	return reason ~= nil and reason == PetJournalError.InvalidFaction
end
-- Counts the level 25 Rare copies of every species; returns whether any count changed since the last scan,
-- and whether the level or quality of any copy did.
-- The journal list only shows pets which pass its filters, so it only adds pet IDs; levels and quality are read by pet ID.
local function ScanMaxedCopies()
	local numPets = C_PetJournal_GetNumPets() or 0
	for i=1,numPets do
		local petID, speciesID, owned = C_PetJournal_GetPetInfoByIndex(i)
		if owned and petID and speciesID then
			PetIDSpeciesIDHelper[petID] = speciesID
		end
	end
	local maxed, readable, levels, released = {}, {}, {}, nil
	for petID in pairs(PetIDSpeciesIDHelper) do
		local speciesID, _, level, _, _, _, _, _, _, _, _, _, _, _, canBattle = C_PetJournal_GetPetInfoByPetID(petID)
		if not speciesID then
			-- released or caged since it was seen
			released = released or {}
			released[#released + 1] = petID
		elseif canBattle and level and level > 0 then
			local rarity = select(5, C_PetJournal_GetPetStats(petID))
			local isMaxed = level >= MAX_PET_LEVEL and rarity and rarity >= RARE_QUALITY
			if isMaxed then
				maxed[speciesID] = (maxed[speciesID] or 0) + 1
			end
			if isMaxed or (rarity and not IsPetOfOtherFaction(petID)) then
				local count = (readable[speciesID] or 0) + 1
				readable[speciesID] = count
				if count <= MAX_LISTED_COPIES then
					levels[speciesID] = AddCopyLevel(levels[speciesID], level, rarity)
				end
			end
		end
	end
	if released then
		for _,petID in ipairs(released) do PetIDSpeciesIDHelper[petID] = nil end
	end
	-- Remember the count of every species whose copies could all be read, for characters who can't read them
	for speciesID,count in pairs(readable) do
		if count >= CollectedSpeciesHelper[speciesID] then
			KnownMaxedCounts[speciesID] = maxed[speciesID] or 0
		end
	end
	local changed = not MaxedSpeciesScanned
	if not changed then
		for speciesID,count in pairs(maxed) do
			if MaxedSpeciesHelper[speciesID] ~= count then changed = true; break; end
		end
		if not changed then
			for speciesID in pairs(MaxedSpeciesHelper) do
				if not maxed[speciesID] then changed = true; break; end
			end
		end
	end
	local levelsChanged = changed
	if not levelsChanged then
		-- (a copy which is gone changes the owned count, which refreshes the windows by itself)
		for speciesID,packed in pairs(levels) do
			if CopyLevelsHelper[speciesID] ~= packed then levelsChanged = true; break; end
		end
	end
	MaxedSpeciesHelper, ReadableSpeciesHelper, CopyLevelsHelper, MaxedSpeciesScanned = maxed, readable, levels, true
	return changed, levelsChanged
end
-- Returns the level 25 Rare count, or nil when copies can't be read here and no character has read them yet
local function GetMaxedCount(speciesID)
	if not MaxedSpeciesScanned then ScanMaxedCopies() end
	local count = MaxedSpeciesHelper[speciesID] or 0
	local owned = CollectedSpeciesHelper[speciesID]
	if (ReadableSpeciesHelper[speciesID] or 0) >= owned then return count end
	local known = KnownMaxedCounts[speciesID]
	-- (copies can be gone since they were read)
	if known then return math.max(count, math.min(known, owned)) end
	if count > 0 then return count end
end
-- Returns the level 25 Rare count and how many are needed, when level and quality are tracked for this species.
-- Nothing is returned when the count isn't known, then only the copies count.
local function GetProgressionProgress(speciesID)
	if not speciesID or not IsTrackingMaxProgression() or not CanBattleHelper[speciesID] then return end
	local maxed = GetMaxedCount(speciesID)
	if not maxed then return end
	local _, limit = GetOwnedAndLimit(speciesID)
	return maxed, IsTrackingMaxCopies() and limit or 1
end
-- Returns the owned count and limit only when max copies are tracked and the species allows more than one copy,
-- or more copies are owned than the limit allows (a lowered limit or an old character can leave e.g. 3/1),
-- or none is owned yet (0/1 or 0/3 tells how many to get). A species the game doesn't know the limit of has none.
local function GetCopyProgress(speciesID)
	if not speciesID or not IsTrackingMaxCopies() then return end
	local owned, limit = GetOwnedAndLimit(speciesID)
	if limit > 1 or owned > limit or (owned < 1 and (MaxCopyExceptions[speciesID] or SpeciesLimitHelper[speciesID])) then
		return owned, limit
	end
end
local function GetCopyProgressText(owned, limit)
	local Color = app.Modules.Color
	return Color.Colorize(owned .. "/" .. limit, Color.GetProgressColor(math.min(1, owned / limit)))
end
-- e.g. "1/3 25 Rare"
local function GetProgressionText(maxed, needed)
	return GetCopyProgressText(maxed, needed) .. " " .. MAX_PET_LEVEL .. " " .. (_G["BATTLE_PET_BREED_QUALITY" .. RARE_QUALITY] or "Rare")
end
-- Returns the level of each owned copy in the color of its quality, highest first (e.g. "25, 15").
-- Nothing is returned when the level of a copy isn't known, or there are too many copies to list
local function GetCopyLevelsText(speciesID)
	local packed, count = CopyLevelsHelper[speciesID], ReadableSpeciesHelper[speciesID]
	if not packed or count > MAX_LISTED_COPIES or count < CollectedSpeciesHelper[speciesID] then return end
	local text
	while packed > 0 do
		local code = packed % 1000
		local quality = code % 10
		-- (pet qualities start at 1, item qualities at 0)
		local color = ITEM_QUALITY_COLORS[quality - 1]
		local level = (code - quality) / 10
		level = color and (color.hex .. level .. "|r") or level
		text = text and (level .. ", " .. text) or level
		packed = (packed - code) / 1000
	end
	return text
end
-- Returns the progress shown behind the name of a species, if any.
-- Max Copies: how many copies are owned (e.g. 2/3)
-- Max Level & Rare: how many copies are level 25 and Rare, and until that is enough the level of each owned copy in the
-- color of its quality (e.g. 0/1 25 Rare: 18). With both options on this replaces the owned count (e.g. 1/3 25 Rare: 25, 15)
local function GetSpeciesProgressText(speciesID)
	if CollectedSpeciesHelper[speciesID] > 0 then
		local maxed, needed = GetProgressionProgress(speciesID)
		if maxed then
			local text = GetProgressionText(maxed, needed)
			local levels = maxed < needed and GetCopyLevelsText(speciesID)
			return levels and (text .. ": " .. levels) or text
		end
	end
	local owned, limit = GetCopyProgress(speciesID)
	if owned then return GetCopyProgressText(owned, limit) end
end
-- Whether an owned species counts as 'saved' under the Max Copies and Max Level & Rare options
local function IsSpeciesSaved(speciesID)
	local owned, limit = GetOwnedAndLimit(speciesID)
	if owned < 1 then return false end
	local maxed, needed = GetProgressionProgress(speciesID)
	if maxed then return maxed >= needed end
	if IsTrackingMaxCopies() then return owned >= limit end
	return true
end
-- With Max Copies on, any copy count change updates the windows fully: a direct update of the species only
-- re-checks its headers by their progress, so it would leave a header behind once the last copy is owned,
-- or hide the header (and with it the species) when its first copy is learned
local function RefreshCopyCounts()
	app.WipeSearchCache()
	app.HandleEvent("OnUpdateWindows", true)
end
-- Keeps species which are owned, but not saved yet (copies, level or quality missing), visible while Collected Things are hidden
local function OnSetVisibilityForMissingCopies(t)
	local id = t[KEY]
	if CollectedSpeciesHelper[id] > 0 and not IsSpeciesSaved(id) then
		return 2
	end
end
PetIDSpeciesIDHelper = setmetatable({}, {
	-- this metafunction seems to never be utilized... but guess it can stay for now
	__index = function(t, key)
		-- PetID are strings
		local speciesID = C_PetJournal_GetPetInfoByPetID(key);
		if speciesID then
			-- app.PrintDebug("PET->SPECIES",key,speciesID)
			t[key] = speciesID;
		end
		return speciesID;
	end
});

local PerCharacterSpecies = {
	[280] = true,	-- Guild Page [A]
	[281] = true,	-- Guild Page [H]
	[282] = true,	-- Guild Herald [A]
	[283] = true,	-- Guild Herald [H]
	-- ...etc
}
app.CreateSpecies = app.CreateClass(CLASSNAME, KEY, {
	CACHE = function() return CACHE end,
	collectible = function(t) return app.Settings.Collectibles[CACHE]; end,
	collected = function(t)
		-- certain Battle Pets are per Character, so we can implicitly check for them as Account-Wide since Battle Pets have no toggle for that
		-- account-wide collected
		return app.TypicalAccountCollected(CACHE, t[KEY])
	end,
	saved = function(t)
		local id = t[KEY]
		local saved
		if IsTrackingCopiesOrProgression() then
			saved = IsSpeciesSaved(id)
		else
			saved = CollectedSpeciesHelper[id] > 0
		end
		-- weird bug where ATT fails to scan battle pets,
		-- can manually make it collected when checking the saved state (i.e. displayed in a row)
		-- character collected
		if saved then
			-- hopefully no longer needed...
			-- if not t.collected then
			-- 	app.SetThingCollected(KEY, id, not PerCharacterSpecies[id], true)
			-- end
			return 1
		end
	end,
	text = function(t)
		local text = t.link or cache.GetCachedField(t, "text", CacheInfo);
		if not text then return text end
		local progress = GetSpeciesProgressText(t[KEY])
		return progress and (text .. " (" .. progress .. ")") or text
	end,
	OnSetVisibility = function(t)
		if IsTrackingCopiesOrProgression() then
			return OnSetVisibilityForMissingCopies
		end
	end,
	icon = function(t)
		return cache.GetCachedField(t, "icon", CacheInfo);
	end,
	lore = function(t)
		return cache.GetCachedField(t, "lore", CacheInfo);
	end,
	displayID = function(t)
		return cache.GetCachedField(t, "displayID", CacheInfo);
	end,
	petTypeID = function(t)
		return cache.GetCachedField(t, "petTypeID", CacheInfo);
	end,
	name = function(t)
		return cache.GetCachedField(t, "name", CacheInfo);
	end,
	b = function(t)
		return cache.GetCachedField(t, "b");
	end,
	tsm = function(t)
		return ("p:%d:1:3"):format(t.speciesID);
	end,
	knownByID = function(t)
		return t.speciesID
	end,
	perCharacter = function(t)
		return PerCharacterSpecies[t.speciesID]
	end,
},
"WithItem", {
	ImportFrom = "Item",
	ImportFields = { "name", "link", "tsm", "costCollectibles", "AsyncRefreshFunc" }
},
function(t) return t.itemID end);

app.AddEventHandler("OnRefreshCollections", function()
	wipe(CollectedSpeciesHelper)
	wipe(SpeciesLimitHelper)
	MaxedSpeciesScanned = nil
	local acct, char, none = {}, {}, {}
	local num

	-- app.PrintDebug("RCBP.Cache")
	for speciesID in app.CachedFieldIDs("speciesID") do
		-- app.PrintDebug("RCBP",speciesID,CollectedSpeciesHelper[speciesID])
		num = CollectedSpeciesHelper[speciesID]
		if num > 0 then
			if PerCharacterSpecies[speciesID] then
				char[speciesID] = true
			else
				acct[speciesID] = true
			end
		else
			none[speciesID] = true
		end
	end
	-- app.PrintDebug("RCBP.Cache.Done")
	-- Remove unknown
	app.SetBatchCached(CACHE, none)
	app.SetBatchAccountCached(CACHE, none)
	-- Cache all ids which are known
	app.SetBatchCached(CACHE, char, 1)
	app.SetBatchAccountCached(CACHE, acct, 1)
	-- app.PrintDebug("RCBP-Done")
end)
app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData)
	if not currentCharacter[CACHE] then currentCharacter[CACHE] = {} end
	if not accountWideData[CACHE] then accountWideData[CACHE] = {} end
	if not accountWideData.BattlePetMaxedCounts then accountWideData.BattlePetMaxedCounts = {} end
	KnownMaxedCounts = accountWideData.BattlePetMaxedCounts
end)
do
local function SyncPetIDSpeciesIDHelper()
	-- app.PrintDebug("RCBP.SyncPetIDs")
	local i = 1
	local petID, speciesID = C_PetJournal_GetPetInfoByIndex(i)
	while petID do
		-- app.PrintDebug("RCBP",i,petID,speciesID,speciesID and CollectedSpeciesHelper[speciesID])
		-- apparently some users can have a nil speciesID here...
		if speciesID then
			PetIDSpeciesIDHelper[petID] = speciesID
		end
		i = i + 1
		petID, speciesID = C_PetJournal_GetPetInfoByIndex(i)
	end
	-- app.PrintDebug("RCBP.SyncPetIDs.Done",i-1)
end
-- (the game's pet list, read once with the first refresh of the collections)
app.AddEventHandlerOnce("OnRefreshCollections", SyncPetIDSpeciesIDHelper)
end
-- at some point speciesID began to be included in the Event payload, huzzah!
app.AddEventRegistration("NEW_PET_ADDED", function(petID, speciesID)
	local speciesID = speciesID or PetIDSpeciesIDHelper[petID]
	PetIDSpeciesIDHelper[petID] = speciesID
	-- app.PrintDebug("NEW_PET_ADDED", petID, speciesID)

	if speciesID then
		CollectedSpeciesHelper[speciesID] = nil
		-- if the CollectedSpeciesHelper is exactly 1, then this is newly collected
		if CollectedSpeciesHelper[speciesID] == 1 then
			app.SetThingCollected(KEY, speciesID, not PerCharacterSpecies[speciesID], true)
		end
		MaxedSpeciesScanned = nil
		if IsTrackingCopiesOrProgression() then
			app.CallbackHandlers.Callback(RefreshCopyCounts)
		end
	end
end)
-- at some point speciesID began to be included in the Event payload, huzzah!
app.AddEventRegistration("PET_JOURNAL_PET_DELETED", function(petID, speciesID)
	local speciesID = speciesID or PetIDSpeciesIDHelper[petID];
	-- app.PrintDebug("PET_JOURNAL_PET_DELETED",petID,speciesID);

	if speciesID then
		CollectedSpeciesHelper[speciesID] = nil
		-- if the CollectedSpeciesHelper is exactly 0, then this is now removed
		if CollectedSpeciesHelper[speciesID] == 0 then
			-- app.PrintDebug("Pet Missing",speciesID);
			app.SetThingCollected(KEY, speciesID, not PerCharacterSpecies[speciesID])
		end
		MaxedSpeciesScanned = nil
		if IsTrackingCopiesOrProgression() then
			app.CallbackHandlers.Callback(RefreshCopyCounts)
		end
	end
end)
-- Levels and quality change through battles, Battle-Stones and level-up items, which all update the journal.
-- With level and quality tracked, re-scan shortly after and refresh the windows only when a level 25 Rare count changed.
-- When only a level or quality did, the rows are just drawn again.
if C_PetJournal_GetPetStats then
	local function RescanMaxedCopies()
		if not IsTrackingMaxProgression() or not MaxedSpeciesScanned then return end
		local countsChanged, levelsChanged = ScanMaxedCopies()
		if countsChanged then
			RefreshCopyCounts()
		elseif levelsChanged then
			app.CallbackEvent("OnRedrawWindows")
		end
	end
	app.AddEventRegistration("PET_JOURNAL_LIST_UPDATE", function()
		if IsTrackingMaxProgression() then
			app.CallbackHandlers.DelayedCallback(RescanMaxedCopies, 1)
		end
	end)
end
app.AddSimpleCollectibleSwap(CLASSNAME, CACHE)
if C_PetJournal_GetPetStats then
	app.AddEventHandler("OnLoad", function()
		app.Settings.CreateInformationType("Owned Pets", {
			priority = 11000,
			text = app.L.OWNED_PETS,
			Process = function(t, data, tooltipInfo)
				local speciesID = data.speciesID;
				if speciesID then
					local totalPets = C_PetJournal_GetNumPets() or 0;
					if totalPets > 0 then
						local index = 0;
						for i=1,totalPets do
							local petID, s, owned, customName, level, _, _, name, _, _, _, _, _, _, canBattle = C_PetJournal_GetPetInfoByIndex(i);
							if owned and speciesID == s then
								index = index + 1;
								if index == 1 then
									tooltipInfo[#tooltipInfo+1] = { left = " " }
									-- with max copies tracked, show how many of the limit are owned (e.g. 2/3)
									local owned, limit = GetCopyProgress(speciesID)
									tooltipInfo[#tooltipInfo+1] = {
										left = app.L.OWNED_PETS,
										right = owned and GetCopyProgressText(owned, limit),
									}
								end
								local health, maxHealth, power, speed, rarity;
								if petID and canBattle ~= false then
									health, maxHealth, power, speed, rarity = C_PetJournal_GetPetStats(petID);
								end
								local left = customName;
								if not left or left == "" then left = name; end
								if not left or left == "" then left = data.name; end
								if not left or left == "" then left = UNKNOWN; end
								local quality = rarity and _G["BATTLE_PET_BREED_QUALITY" .. rarity];
								if level and quality then
									left = LEVEL .. " " .. level .. " (" .. quality .. ")";
								end
								local right;
								if health and maxHealth then
									right = health .. " / " .. maxHealth;
								end
								if power and speed then
									local stats = "[" .. power .. " | " .. speed .. "]";
									right = right and (right .. " " .. stats) or stats;
								end
								tooltipInfo[#tooltipInfo+1] = {
									left = left,
									right = right,
								}
							end
						end
					end
				end
			end
		});
	end);
end
