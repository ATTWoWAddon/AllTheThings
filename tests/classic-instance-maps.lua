-- Exercises instance names and Mini List locations with stubbed WoW APIs.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local function noop() end
local function autovivify(childMetatable)
	return { __index = function(t, key)
		local child = setmetatable({}, childMetatable)
		t[key] = child
		return child
	end }
end
local function createClass(_, key, fields, _, variant, useVariant)
	return function(id, group)
		group[key] = id
		local overrides = variant and useVariant(group) and variant
		return setmetatable(group, { __index = function(t, field)
			if field == "key" then return key end
			local getter = overrides and overrides[field] or fields[field]
			if getter then return getter(t) end
		end })
	end
end

local function fixture(isClassic, build, nativeNames)
	local handlers, nativeCalls, location = {}, {}, {}
	local areas = { [2557] = "Dire Maul area", [2577] = "Eldreth Row", [16236] = "Scarlet Enclave" }
	local parentMaps = { [234] = 1444, [240] = 1444, [1444] = 1414 }
	local env = setmetatable({
		C_Map = {
			GetAreaInfo = function(id) return areas[id] end,
			GetMapInfo = function(id)
				local parentMapID = parentMaps[id]
				if parentMapID then return { parentMapID = parentMapID } end
			end,
			GetBestMapForUnit = function() return location.mapID end,
			GetMapArtID = noop,
		},
		C_MapExplorationInfo = {},
		CreateFrame = function() return { SetPoint = noop, SetSize = noop, Hide = noop } end,
		TOOLTIP_UNIT_LEVEL = "Level %s",
		TOOLTIP_UNIT_LEVEL_TYPE = "Level %s %s",
		ELITE = "Elite",
		GetInstanceInfo = function()
			return location.name, location.instanceType, nil, nil, nil, nil, nil, location.savedID
		end,
		GetZoneText = function() return location.zoneText end,
		GetSubZoneText = noop,
		IsInInstance = function() return location.instanceType ~= nil end,
		GetTimePreciseSec = function() return 0 end,
		tremove = table.remove,
		wipe = function(t)
			for key in pairs(t) do t[key] = nil end
		end,
	}, { __index = _G })
	if nativeNames then
		env.GetRealZoneText = function(id)
			if not id then return end
			nativeCalls[#nativeCalls + 1] = id
			return nativeNames[id]
		end
	end
	local app = {
		IsClassic = isClassic,
		IsRetail = not isClassic,
		GameBuildVersion = build,
		EmptyTable = {},
		ReturnTrue = function() return true end,
		ReturnFalse = function() return false end,
		L = {
			MAP_ID_TO_ZONE_TEXT = {},
			HEADER_NAMES = { [-613] = "ATT Nightmare Grove" },
			HEADER_EVENTS = {},
			HEADER_DESCRIPTIONS = { [-613] = "Nightmare Grove description" },
		},
		MetaTable = { AutoTableOfTables = autovivify(autovivify()) },
		WOWAPI = {},
		CallbackHandlers = { Callback = function(func) func() end },
		ChatCommands = { Add = noop },
		AddEventHandler = function(event, handler) handlers[event] = handler end,
		AddEventRegistration = noop,
		HandleEvent = function(event)
			local handler = handlers[event]
			if handler then handler() end
		end,
		CreateClass = createClass,
		CreateWindow = noop,
		HeaderConstants = { RARES = -1 },
		HeaderData = {},
		Modules = { RetrievingData = {}, Events = { Fields = {} } },
		GlobalVariants = { AndLockCriteria = {} },
		CreateCache = function() return { DefaultFunctions = {} } end,
		CloneDictionary = function(source) return source end,
		CloneClassInstance = function(group) return group end,
		__CreateObject = function(group) return group end,
		AssignChildren = noop,
		contains = function(array, value)
			for _, entry in ipairs(array) do
				if entry == value then return true end
			end
		end,
		wipearray = function(array)
			for i = #array, 1, -1 do array[i] = nil end
		end,
		MergeProperties = function(target, source)
			for key, value in pairs(source) do
				if key ~= "g" and target[key] == nil then target[key] = value end
			end
		end,
		NestObjects = function(target, groups)
			for _, group in ipairs(groups or {}) do target.g[#target.g + 1] = group end
		end,
		GetRelativeValue = function(group, field)
			while group do
				if group[field] then return group[field] end
				group = group.parent
			end
		end,
	}
	for _, path in ipairs({ "src/Cache.lua", "src/Classes/Maps.lua", "src/Classes/NPC.lua", "src/UI/Windows/Mini List.lua" }) do
		setfenv(assert(loadfile(root .. "/" .. path)), env)("AllTheThings", app)
	end
	return app, nativeCalls, function(mapID, zoneText, instanceName, savedID)
		location.mapID, location.zoneText = mapID, zoneText
		location.name, location.savedID = instanceName, savedID
		location.instanceType = savedID and "party"
		handlers.OnReady()
		return app.CurrentMapID
	end
end

-- Instance titles must work before CacheFields runs and without area remapping data.
do
	local app, calls = fixture(true, 11507, {
		[429] = "Native Dire Maul",
		[230] = "Native Blackrock Depths",
		[2832] = "Native Nightmare Grove",
		[2856] = "Native Scarlet Enclave",
	})
	app.L.MAP_ID_TO_ZONE_TEXT[234] = "Localized Dire Maul UiMap"
	local direMaul = app.CreateInstance(230, { savedInstanceID = 429, maps = { 234 } })
	assert(direMaul.name == "Native Dire Maul", "Instance name uses its saved ID before map caching")
	local blackrockDepths = app.CreateInstance(228, { savedInstanceID = 230 })
	assert(blackrockDepths.name == "Native Blackrock Depths", "Instance name can resolve without a UiMap")
	assert(blackrockDepths.maps == nil, "reading the Instance name does not create a synthetic map")
	assert(calls[1] == 429 and calls[2] == 230, "each Instance uses its saved ID even when it overlaps another journal ID")
	local sharedUiMap = app.CreateInstance(228, { savedInstanceID = 230, mapID = 234 })
	assert(sharedUiMap.name == "Native Blackrock Depths", "instances sharing a UiMap can have distinct names")
	assert(direMaul.name == "Native Dire Maul" and #calls == 2, "successful names are cached by saved ID")
	local explicitName = app.CreateInstance(228, { savedInstanceID = 230, name = "Manual Blackrock Depths label" })
	assert(explicitName.name == "Manual Blackrock Depths label", "an explicit Instance name still wins")
	local grove = app.CreateInstance(2832, { savedInstanceID = 2832, headerID = -613 })
	assert(grove.name == "Native Nightmare Grove", "Instance WithHeader can use the native name")
	assert(grove.description == "Nightmare Grove description", "Instance WithHeader keeps the header description")
	assert(app.L.HEADER_NAMES[-613] == "ATT Nightmare Grove", "Instance WithHeader preserves global localization")
	local groveHeader = app.CreateCustomHeader(-613, { instanceID = 2832, savedInstanceID = 2832 })
	assert(groveHeader.name == "Native Nightmare Grove", "a generated dungeon header resolves before map caching")
	assert(#calls == 3 and calls[3] == 2832, "the instance and header share one successful name lookup")
	local ordinaryHeader = app.CreateCustomHeader(-613, { savedInstanceID = 2832 })
	assert(ordinaryHeader.name == "ATT Nightmare Grove", "ordinary custom headers retain their localized names")
	local scarlet = app.CreateInstance(2856, { savedInstanceID = 2856 })
	assert(scarlet.name == "Native Scarlet Enclave", "Scarlet Enclave uses its native name before map caching")
end

do
	local nativeNames = {}
	local app, calls = fixture(true, 11507, nativeNames)
	local grove = app.CreateCustomHeader(-613, { instanceID = 2832, savedInstanceID = 2832 })
	assert(grove.name == "ATT Nightmare Grove", "a nil native name falls back to the header")
	nativeNames[2832] = ""
	assert(grove.name == "ATT Nightmare Grove", "an empty native name falls back to the header")
	nativeNames[2832] = "Native Nightmare Grove"
	assert(grove.name == "Native Nightmare Grove", "missing names can be resolved on later reads")
	assert(grove.name == "Native Nightmare Grove" and #calls == 3, "a successful retry is cached")
end

local app, calls, move = fixture(true, 11507, { [429] = "Native Dire Maul", [230] = "Native Blackrock Depths" })
local direMaul = app.CreateInstance(230, { savedInstanceID = 429, maps = { 234, 240 }, zoneTextAreaIDs = { 2557, 2577 } })
app.CacheFields(direMaul)
assert(#calls == 0, "area remapping does not look up an instance name")
assert(app.GetMapName(234) == "Dire Maul area", "the existing UiMap keeps its area name")
assert(#direMaul.maps == 2 and direMaul.maps[1] == 234 and direMaul.maps[2] == 240, "the original UiMaps stay intact")
assert(app.GetRawField("instanceID", 230)[1] == direMaul, "the journal ID is still cached")
for _, mapID in ipairs({ 234, 240, 1444 }) do
	local areaIDs = app.MapRemapping[mapID].areaIDs
	assert(areaIDs[2557] == 234 and areaIDs[2577] == 234, "all area IDs route to the existing UiMap")
end
assert(move(1444, "Eldreth Row") == 234, "an existing area alias still opens the correct map")
assert(app.GetCachedDataForMapID(234).name == "Native Dire Maul", "the Mini List displays the native name")
assert(#calls == 1 and calls[1] == 429, "the Mini List uses the saved instance ID")

local app, calls, move = fixture(true, 11507, {
	[429] = "Native Dire Maul", [2856] = "Native Scarlet Enclave",
})
local noUiMap = app.CreateInstance(230, {
	savedInstanceID = 429, zoneTextAreaIDs = { 2557, 2577 }, parent = { mapID = 1444 },
})
local scarlet = app.CreateInstance(2856, {
	savedInstanceID = 2856, zoneTextAreaID = 16236, parent = { mapID = 1444 },
})
app.CacheFields({ g = { noUiMap, scarlet } })
local direMaulMap, scarletMap = noUiMap.mapID, scarlet.mapID
assert(direMaulMap == -2 and scarletMap == -3, "multi-area and single-area groups each keep one synthetic map")
assert(app.MapRemapping[1414].areaIDs[2557] == direMaulMap, "area remapping still reaches the parent map")
assert(app.MapRemapping[1444].areaIDs[2577] == direMaulMap, "all area IDs share the synthetic map")
assert(app.MapRemapping[1444].areaIDs[16236] == scarletMap, "Scarlet Enclave keeps its area remapping")
assert(move(1444, "Scarlet Enclave") == scarletMap, "Scarlet Enclave can still be found by area")
assert(app.GetMapName(direMaulMap) == "Dire Maul area", "the synthetic map keeps its area name")
assert(app.GetCachedDataForMapID(direMaulMap).name == "Native Dire Maul", "synthetic Mini List displays the native name")
assert(app.GetMapName(scarletMap) == "Scarlet Enclave", "Scarlet Enclave keeps its synthetic map area name")
assert(app.GetCachedDataForMapID(scarletMap).name == "Native Scarlet Enclave", "Scarlet Enclave Mini List displays the native name")
assert(#calls == 2 and calls[1] == 429 and calls[2] == 2856, "both Mini Lists use their saved IDs")

for _, case in ipairs({
	{ label = "nil native name", api = {}, calls = 1 },
	{ label = "empty native name", api = { [429] = "" }, calls = 1 },
	{ label = "unavailable API", calls = 0 },
	{ label = "no saved ID", api = { [429] = "Unexpected" }, noSavedID = true, calls = 0 },
	{ label = "zero saved ID", api = { [0] = "Unexpected" }, savedID = 0, calls = 0 },
	{ label = "negative saved ID", api = { [-1] = "Unexpected" }, savedID = -1, calls = 0 },
	{ label = "Classic expansion", api = { [429] = "Unexpected" }, build = 20505, calls = 0 },
	{ label = "Forever", api = { [429] = "Unexpected" }, isClassic = false, build = 16001, calls = 0 },
	{ label = "Retail", api = { [429] = "Unexpected" }, isClassic = false, build = 120000, calls = 0 },
	{ label = "non-instance area", api = { [429] = "Unexpected" }, nonInstance = true, calls = 0 },
}) do
	local app, calls = fixture(case.isClassic ~= false, case.build or 11507, case.api)
	local savedID = case.savedID or 429
	if case.noSavedID then savedID = nil end
	local group = { savedInstanceID = savedID, mapID = 234, zoneTextAreaID = 2557 }
	if not case.nonInstance then
		group = app.CreateInstance(230, group)
		app.L.MAP_ID_TO_ZONE_TEXT[234] = "Localized Dire Maul UiMap"
		assert(group.name == "Localized Dire Maul UiMap", case.label .. " keeps the mapped instance name")
		assert(#calls == case.calls, case.label .. " uses the expected API path")
		local unmapped = app.CreateInstance(230, { savedInstanceID = savedID })
		assert(unmapped.name == "Map ID #???", case.label .. " keeps the unmapped instance fallback")
		local withHeader = app.CreateInstance(230, { savedInstanceID = savedID, headerID = -613, mapID = 234 })
		assert(withHeader.name == "ATT Nightmare Grove", case.label .. " keeps the header ahead of the map name")
		app.wipearray(calls)
	end
	app.CacheFields(group)
	assert(#calls == 0, case.label .. " keeps area remapping independent of the instance API")
	assert(app.GetMapName(234) == "Dire Maul area", case.label .. " retains the area name")
end

local entrances = { 1444, 1425, 1431, 1440 }
local function nightmareGrove(nativeNames, explicitName)
	local app, calls, move = fixture(true, 11507, nativeNames)
	local grove = app.CreateCustomHeader(-613, { instanceID = 2832, savedInstanceID = 2832, coords = {}, name = explicitName })
	for _, mapID in ipairs(entrances) do grove.coords[mapID] = {} end
	app.CacheFields(grove)
	local nativeName = nativeNames[2832]
	if nativeName == "" then nativeName = nil end
	local mapID, expectedName = grove.maps[1], explicitName or nativeName or "ATT Nightmare Grove"
	assert(#calls == 1 and calls[1] == 2832, "Nightmare Grove uses its saved instance ID")
	assert(grove.key == "headerID" and grove.mapID == nil, "Nightmare Grove is stored as a custom header")
	assert(mapID == -2 and #grove.maps == 1, "Nightmare Grove gets one synthetic map")
	assert(app.GetRawField("mapID", mapID)[1] == grove, "the synthetic map cache points to the original header")
	assert(grove.name == expectedName, "Nightmare Grove keeps a localized fallback and explicit name priority")
	assert(rawget(grove, "name") == explicitName, "caching does not replace the Header's computed name")
	assert(app.L.HEADER_NAMES[-613] == "ATT Nightmare Grove", "the header localization remains available")
	assert(grove.description == "Nightmare Grove description", "the localized header description still resolves")
	for _, entrance in ipairs(entrances) do
		assert(move(entrance, "ATT Nightmare Grove") == mapID, "the old name still resolves at all entrances")
		assert(move(entrance, nativeName or "ATT Nightmare Grove") == mapID, "the native name resolves at all entrances")
	end
	local miniList = app.GetCachedDataForMapID(mapID)
	assert(miniList.name == expectedName and miniList.headerID == -613, "Mini List preserves the Nightmare Grove header and name")
	app.HandleEvent("OnSettingsNeedsRefresh")
	local rebuilt = app.GetCachedDataForMapID(mapID)
	assert(rebuilt ~= miniList and rebuilt.name == expectedName and rebuilt.headerID == -613, "Mini List rebuild preserves the header and name")
end
nightmareGrove({ [2832] = "Native Nightmare Grove" })
nightmareGrove({})
nightmareGrove({ [2832] = "" })
nightmareGrove({ [2832] = "Native Nightmare Grove" }, "Explicit Nightmare Grove")

local function instanceMapFixture(isClassic, build, otherMap)
	local app, _, move = fixture(isClassic, build, {})
	local direMaul = app.CreateInstance(230, { savedInstanceID = 429, mapID = 234, name = "Dire Maul" })
	local firstWing = app.CreateInstance(228, { savedInstanceID = 230, mapID = 242, name = "Blackrock Depths" })
	local groups = { direMaul, firstWing }
	if otherMap then
		groups[3] = app.CreateInstance(228, { savedInstanceID = 230, mapID = otherMap, name = "Blackrock Depths wing" })
	end
	app.CacheFields({ g = groups })
	return move
end
local move = instanceMapFixture(true, 11507)
assert(move(nil, nil, "Unmatched Blackrock Depths", 230) == 242, "no UiMap uses the saved ID before the journal ID")
assert(move(nil, nil, nil, 230) == 242, "the saved ID also works when the instance has no name")
local move = instanceMapFixture(true, 11507, 243)
assert(move(nil, nil, "Blackrock Depths wing", 230) == 243, "an exact name beats an earlier group with the same saved ID")
assert(move(nil, nil, "Unmatched Blackrock Depths", 230) == 234, "different maps sharing a saved ID leave the legacy fallback intact")
local move = instanceMapFixture(true, 11507, 242)
assert(move(nil, nil, "Unmatched Blackrock Depths", 230) == 242, "a shared saved ID can identify the same map")
local move = instanceMapFixture(false, 16001)
assert(move(nil, nil, "Unmatched Blackrock Depths", 230) == 234, "non-Era clients keep the legacy fallback")
assert(move(nil, nil, "Blackrock Depths", 230) == 242, "non-Era clients still prefer an exact name")

print("classic-instance-maps: passed")
