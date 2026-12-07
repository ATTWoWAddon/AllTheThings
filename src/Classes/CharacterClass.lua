do
-- App locals
local _,app = ...;
local Colorize = app.Modules.Color.Colorize;

-- Global locals
local C_CreatureInfo = C_CreatureInfo;
local RAID_CLASS_COLORS, GetPlayerInfoByGUID, UnitClass, UnitGUID, UnitIsGroupLeader, UnitRace
	= RAID_CLASS_COLORS, GetPlayerInfoByGUID, UnitClass, UnitGUID, UnitIsGroupLeader, UnitRace;
local NativeUnitName = app.HasRegionalUniqueNames and GetUnitName or UnitName;
local math_floor, rawget, rawset, setmetatable, ipairs
	= math.floor, rawget, rawset, setmetatable, ipairs

local CharacterData

--- Refresh the saved region at login and when Battle.net connects. Keep the last known region if the lookup fails.
---@type fun()
local function UpdatePlayerRegion()
	local currentCharacter = app.CurrentCharacter;
	currentCharacter.region = app.WOWAPI.GetPlayerRegion(app.GUID) or currentCharacter.region;
end

app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData, characterData)
	CharacterData = characterData
	if not app.IsForever then return; end

	UpdatePlayerRegion();
	currentCharacter.ruleset = app.WOWAPI.GetPlayerRuleset() or currentCharacter.ruleset;
	app.AddEventRegistration("BN_CONNECTED", UpdatePlayerRegion);
end);

-- Class Info Helpers
local ClassIcons = {
	[1] = app.asset("ClassIcon_Warrior"),
	[2] = app.asset("ClassIcon_Paladin"),
	[3] = app.asset("ClassIcon_Hunter"),
	[4] = app.asset("ClassIcon_Rogue"),
	[5] = app.asset("ClassIcon_Priest"),
	[6] = app.asset("ClassIcon_DeathKnight"),
	[7] = app.asset("ClassIcon_Shaman"),
	[8] = app.asset("ClassIcon_Mage"),
	[9] = app.asset("ClassIcon_Warlock"),
	[10] = app.asset("ClassIcon_Monk"),
	[11] = app.asset("ClassIcon_Druid"),
	[12] = app.asset("ClassIcon_DemonHunter"),
	[13] = app.asset("ClassIcon_Evoker"),
};
local ClassInfoByID, ClassInfoByClassFile, ClassInfoByClassName = {}, {}, {};
local GetSpecializationInfoByID, SpecInfoMetatable = GetSpecializationInfoByID, nil;
if GetSpecializationInfoByID then
	local tonumber = tonumber
	SpecInfoMetatable = { __index = function(t, key)
		key = tonumber(key)
		-- Blizzard tries accessing ToDebugString on every table randomly because no one knows why
		if not key then return end

		local classID = math_floor(key);
		local specID = math_floor((1000 * (key - classID)) + 0.00001);
		local specID, name, description, icon, role, classFile = GetSpecializationInfoByID(specID);
		if name then
			local specInfo = {
				name = name,
				specID = specID,
				description = description,
				icon = icon,
				role = role
			};
			local classInfo = ClassInfoByClassFile[classFile];
			if classInfo then
				setmetatable(specInfo, { __index = classInfo });
				specInfo.text = Colorize(name, classInfo.colorStr);
			else
				specInfo.text = Colorize(name, app.Colors.SourceIgnored);
			end
			specInfo.icontext = "|T" .. icon .. ":0|t " .. specInfo.text;
			rawset(t, key, specInfo);
			return specInfo;
		end

		local info = {
			icon = ClassIcons[key] or 134400,
			file = "WARRIOR",
			name = UNKNOWN,
			classID = classID,
			colorStr = app.Colors.SourceIgnored,
			text = Colorize(UNKNOWN, app.Colors.SourceIgnored),
			isValid = false,
			c = { classID },
		};
		info.icontext = "|T" .. info.icon .. ":0|t " .. info.text;
		rawset(t, key, info);
		return info;
	end };
else
	SpecInfoMetatable = { __index = function(t, key)
		local info;
		local specID = math_floor(key);
		if specID ~= key then
			info = rawget(t, specID);
		end
		if not info then
			info = {
				icon = ClassIcons[key] or 134400,
				file = "WARRIOR",
				name = UNKNOWN,
				classID = specID,
				colorStr = app.Colors.SourceIgnored,
				text = Colorize(UNKNOWN, app.Colors.SourceIgnored),
				isValid = false,
			};
			info.icontext = "|T" .. info.icon .. ":0|t " .. info.text;
		end
		rawset(t, specID, info);
		return info;
	end };
end
local ClassInfoMetatableAfterCache = { __index = function(t, key)
	local info = {
		icon = 134400,
		file = WARRIOR,
		name = UNKNOWN,
		classID = 0,
		colorStr = app.Colors.SourceIgnored,
		text = Colorize(UNKNOWN, app.Colors.SourceIgnored),
		isValid = false,
	};
	info.icontext = "|T" .. info.icon .. ":0|t " .. info.text;
	rawset(t, key, info);
	return info;
end };
local ClassInfoMetatable = { __index = function(t, key)
	for classID,_ in pairs(ClassIcons) do
		local info = C_CreatureInfo.GetClassInfo(classID);
		if info then
			local colors = RAID_CLASS_COLORS[info.classFile];
			local colorStr = (colors and colors.colorStr) or app.Colors.SourceIgnored;
			info = {
				icon = ClassIcons[classID],
				file = info.classFile,
				name = info.className,
				classID = classID,
				colorStr = colorStr,
				text = Colorize(info.className, colorStr),
				isValid = not not colors,
				c = { classID },
			};
			---@diagnostic disable-next-line: inject-field
			info.icontext = "|T" .. info.icon .. ":0|t " .. info.text;

			rawset(ClassInfoByID, classID, info);
			rawset(ClassInfoByClassFile, info.file, info);
			rawset(ClassInfoByClassName, info.name, info);
		end
	end
	setmetatable(ClassInfoByID, SpecInfoMetatable);
	setmetatable(ClassInfoByClassFile, ClassInfoMetatableAfterCache);
	setmetatable(ClassInfoByClassName, ClassInfoMetatableAfterCache);
	return t[key];
end };
setmetatable(ClassInfoByID, ClassInfoMetatable);
setmetatable(ClassInfoByClassFile, ClassInfoMetatable);
setmetatable(ClassInfoByClassName, ClassInfoMetatable);

-- Returns a string containing the class icons, followed by their respective names if desired
local function GetClassesString(c, includeNames, trim)
	local icons = {}
	local info
	local i = 1
	if includeNames then
		for _,cl in ipairs(c) do
			info = ClassInfoByID[cl]
			if info then
				icons[i] = info.icontext
				i = i + 1
			end
		end
	else
		for _,cl in ipairs(c) do
			info = ClassIcons[cl]
			if info then
				icons[i * 3 - 2] = "|T";
				icons[i * 3 - 1] = info
				icons[i * 3] = ":0|t ";
				i = i + 1
			end
		end
	end
	if trim then
		return app.TableConcat(icons):match('^%s*(.*%S)');
	end
	return app.TableConcat(icons);
end
app.GetClassesString = GetClassesString

-- Implementation
app.CreateCharacterClass = app.CreateClassWithInfo("CharacterClass", "classID", ClassInfoByID, {
	["nmc"] = function(t)
		local nmc = math_floor(t.classID) ~= app.ClassIndex
		t.nmc = nmc
		return nmc
	end,
	["ignoreSourceLookup"] = app.ReturnTrue,
});
local function CacheCharacterDataFromATTCache(_t, unit)
	for guid,character in pairs(CharacterData) do
		if guid == unit or character.name == unit then
			_t.guid = character.guid;
			_t.name = character.name
			_t.realm = character.realm
			if character.classID then
				_t.classID = character.classID;
				_t.icon = ClassInfoByID[character.classID].icon
				local classInfo = ClassInfoByID[character.classID];
				if classInfo then
					_t.className = classInfo.name;
					_t.classFile = classInfo.file;
				end
			end
			if character.raceID then
				_t.raceID = character.raceID;
				local raceInfo = C_CreatureInfo.GetRaceInfo(character.raceID);
				if raceInfo then _t.race = raceInfo.raceName; end
			end
			return true
		end
	end
end
--- Complete native name, separate realm, GUID, display text, and client build for a character.
--- Shared by saved character records, unit caches, and tooltip name formatting.
---@class ATTCharacterIdentity
---@field name? string # Complete native character name, including Forever surnames, without a realm suffix.
---@field realm? string # Actual realm reported by the client, stored separately from the name.
---@field region? string # Last reported game-account or client region for this Forever character.
---@field ruleset? string # Last observed Forever ruleset, stored independently from the realm.
---@field guid? string # Character GUID when available.
---@field text? string # Saved UI display text, normally the complete name and realm with optional class colors.
---@field build? integer # Client build that last populated the saved identity.

--- Character identity plus optional class, race, and icon fields populated by unit or GUID lookups.
--- Supplies cached metadata for unit display names and tooltips.
---@class ATTUnitIdentityCache: ATTCharacterIdentity
---@field className? string # Localized class name.
---@field classFile? string # Class token used by class metadata and colors.
---@field classID? ClassID # Base character class ID.
---@field race? string # Localized race name.
---@field raceID? RaceID # Character race ID.
---@field icon? string|FileID # Class icon path or file ID.

--- Populate cached identity, class, and race data from a GUID or unit token.
--- Resolve native names and realms according to regional naming semantics.
---@param _t ATTUnitIdentityCache # Character cache record to populate.
---@param unit string # GUID or unit token to query.
local function CacheCharacterDataFromAPIs(_t, unit)
	local name, realm, guid, className, classFile, classID, raceName, raceFile, raceID;
	if unit:sub(1, 7) == "Player-" then
		guid = unit;
		className, classFile, raceName, raceFile, raceID, name = GetPlayerInfoByGUID(guid);
		if classFile then classID = ClassInfoByClassFile[classFile].classID; end
	else
		name = NativeUnitName(unit);
		realm = GetRealmName();
		if unit ~= "player" and not app.HasRegionalUniqueNames then
			realm = select(2, UnitFullName(unit)) or realm;
		end
		if name then
			guid = UnitGUID(unit);
			if guid and app.WOWAPI.issecretvalue(guid) then guid = nil; end
			className, classFile, classID = UnitClass(unit);
			raceName, raceFile, raceID = UnitRace(unit);
		else
			_t.name = unit;
		end
	end
	if name then
		_t.name = name;
		_t.realm = realm
		_t.guid = guid;
		if raceID then
			_t.raceID = raceID;
			_t.race = C_CreatureInfo.GetRaceInfo(raceID).raceName;
		end
	end
	if classID then
		_t.className = className;
		_t.classFile = classFile;
		_t.classID = classID;
		_t.icon = ClassInfoByID[classID].icon
	end
end
local cache = app.CreateCache("unit");
local function CacheInfo(t, field)
	local _t, unit = cache.GetCached(t)
	-- no difference in outcome, we just want to prioritize the ATT Cache lookup
	if CacheCharacterDataFromATTCache(_t, unit) or CacheCharacterDataFromAPIs(_t, unit) then end
	if field then return _t[field] end
end
--- Format the saved ruleset for character names and tooltip groups, including the region when enabled.
---@param character ATTCharacterIdentity? # Character record to label.
---@return string? label # Visible fields joined by " / ", or nil if neither can be shown.
function app.GetCharacterPartitionLabel(character)
	if not character then return; end
	local region = app.Settings:GetTooltipSetting("Show:CharacterRegion") and character.region;
	local ruleset = character.ruleset;
	if type(region) ~= "string" or region == "" then region = nil; end
	if type(ruleset) ~= "string" or ruleset == "" then ruleset = nil; end
	if region and ruleset then return region .. " / " .. ruleset; end
	return region or ruleset;
end

local UnitFields = {
	["text"] = function(t)
		return t.classText;
	end,
	["title"] = function(t)
		if IsInGroup() then
			if rawget(t, "isML") then return MASTER_LOOTER; end
			if UnitIsGroupLeader(t.unit) then return RAID_LEADER; end
		end
	end,
	["lvl"] = function(t)
		return UnitLevel(t.unit);
	end,
	["classText"] = function(t)
		local classFile = t.classFile;
		local fullName = t.name or UNKNOWN;
		local realm = t.realm;
		if app.IsForever and (not realm or realm == "") then
			local character = t.unit == "player" and app.CurrentCharacter or (CharacterData and CharacterData[t.unit]);
			realm = app.GetCharacterPartitionLabel(character);
		end
		if realm and realm ~= "" then
			fullName = fullName .. " - " .. realm;
		elseif not app.HasRegionalUniqueNames then
			fullName = fullName .. " - " .. UNKNOWN;
		end
		if classFile then return "|c" .. RAID_CLASS_COLORS[classFile].colorStr .. fullName .. "|r"; end
		return fullName
	end,
	["tooltipText"] = function(t)
		local text = t.text;
		local icon = t.icon;
		if icon then text = "|T" .. icon .. ":0|t " .. text; end
		return text;
	end,
	["ignoreSourceLookup"] = app.ReturnTrue,
	isHeader = app.ReturnTrue,
	isMinilistHeader = app.ReturnTrue,
}
-- Assign Cache-Info Fields
for _,field in ipairs({ "name", "realm", "icon", "guid", "race", "raceID", "className", "classFile", "classID" }) do
	UnitFields[field] =	function(t)
		return cache.GetCachedField(t, field, CacheInfo)
	end
end
app.CreateUnit = app.CreateClass("Unit", "unit", UnitFields)

-- Track Yourself in the Main List, but only in Debug Mode!
app.AddEventHandler("OnBuildDataCache", function(categories)
	categories.Yourself = app.CreateUnit("player", {
		description = app.L.DEBUG_LOGIN,
		races = { app.RaceIndex },
		c = { app.ClassIndex },
		r = app.FactionID,
		collected = 1,
		nmr = false,
		SortPriority = 200,
		OnUpdate = function(self)
			self.lvl = app.Level;
			if app.MODE_DEBUG then
				self.collectible = true;
			else
				self.collectible = false;
			end
		end
	});
end);

--- Shortens local or realm-grouped character names while preserving colors and quantities.
---@param character ATTCharacterIdentity? # Saved UI text and actual realm to format; nil yields "???".
---@param realmName string # Exact local realm name returned by GetRealmName.
---@param normalizedRealmName string # Normalized local realm name returned by GetNormalizedRealmName.
---@param stripRealm boolean? # Also remove a remote saved realm when it is already shown by a group heading.
---@return string displayName # Saved UI text with the matching realm suffix omitted, retaining colors and quantities.
function app.GetCharacterDisplayName(character, realmName, normalizedRealmName, stripRealm)
	if not character then return "???"; end
	local text = character.text or "???";
	local realm = character.realm;
	if not realm then return text; end
	if stripRealm and realm ~= realmName and realm ~= normalizedRealmName then
		realmName, normalizedRealmName = realm, realm;
	end
	if realm ~= "" and realm ~= realmName and realm ~= normalizedRealmName then return text; end
	local ending = text:match(" %(x%d+%)$") or "";
	local display = text:sub(1, #text - #ending);
	if display:sub(-2) == "|r" then
		display = display:sub(1, -3);
		ending = "|r" .. ending;
	end
	-- Older realmless records may still have a trailing realm separator.
	if realm == "" then
		if display:sub(-1) == "-" then return display:sub(1, -2) .. ending; end
		return text;
	end
	-- Compare suffixes literally so spaces and realm punctuation retain their meaning.
	local suffix = "-" .. realmName;
	if display:sub(-#suffix) ~= suffix then suffix = "-" .. normalizedRealmName; end
	if suffix ~= "-" and display:sub(-#suffix) == suffix then
		return display:sub(1, -#suffix - 1) .. ending;
	end
	return text;
end

-- External API
app.ClassInfoByClassFile = ClassInfoByClassFile;
app.ClassInfoByClassName = ClassInfoByClassName;
app.ClassInfoByID = ClassInfoByID;
end
