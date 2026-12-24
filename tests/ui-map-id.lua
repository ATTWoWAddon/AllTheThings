-- Run from the repository root with lua5.1 tests/ui-map-id.lua.
-- Exercise the ATT map class, location index and link parser together. Blizzard's
-- player map and an instance's physical map can share a number but have different uses.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Only dependencies outside the tested paths are stubs. The cache needs two levels of empty tables.
local function noop() end
local function identity(x) return x end
local function autoTable(t, key)
	local value = {}
	t[key] = value
	return value
end

-- Register the class fields without loading unrelated classes or the game UI.
local function createClass(_, key, fields)
	return function(id, t)
		t = t or {}
		t[key], t.key = id, key
		return setmetatable(t, { __index = function(obj, field)
			if fields[field] then return fields[field](obj) end
		end })
	end
end

-- Capture WoW's location events and slash commands without changing the player's settings.
local events = {}
local app = {
	L = { MAP_ID_TO_ZONE_TEXT = {} },
	Memory = { AddRoot = noop },
	Modules = { Item = { CleanLink = identity }, Filter = { Filters = {} } },
	WOWAPI = {},
	CallbackHandlers = { Callback = function(f) f() end },
	AddEventHandler = function(event, f) events[event] = f end,
	AddEventRegistration = noop, CreateClass = createClass,
	CreateCache = function() return { DefaultFunctions = {} } end,
	GetGroupItemIDWithModID = noop, GetItemIDAndModID = noop,
	NestObject = noop, __CreateObject = noop, CreateVisualHeaderWithGroups = noop,
	ReturnTrue = function() return true end, ReturnFalse = function() return false end,
	EmptyTable = {}, GameBuildVersion = 50504, HandleEvent = noop,
	GetRelativeValue = function(o, key) return o and o[key] end,
	CurrentCharacter = { Lockouts = { [429] = {} } },
	MetaTable = { AutoTableOfTables = { __index = function(t, key)
		local value = setmetatable({}, { __index = autoTable })
		t[key] = value
		return value
	end } },
	wipearray = function(t) for i=#t,1,-1 do t[i] = nil end end,
}
local view, zone
local env = setmetatable({
	SlashCmdList = {}, hooksecurefunc = noop, CreateAtlasMarkup = noop,
	wipe = app.wipearray, tremove = table.remove,
	GetZoneText = function() return zone end,
	GetRealZoneText = noop, GetSubZoneText = noop, GetInstanceInfo = noop,
	C_Map = {
		GetMapInfo = function(id) return { mapID = id, name = "View "..id } end,
		GetBestMapForUnit = function() return view end,
		GetMapArtID = noop,
		GetMapChildrenInfo = function(id)
			if id == 13 then return { { mapID = 37, name = "Elwynn Forest" } } end
		end,
	},
	C_MapExplorationInfo = {},
}, { __index = _G })
env._G = env
for _,file in ipairs({ "src/Commands.lua", "src/Cache.lua", "src/Classes/Maps.lua", "src/Modules/Search.lua" }) do
	setfenv(assert(loadfile(root .. "/" .. file)), env)("AllTheThings", app)
end
events.OnLoad()

-- UiMap 429 is the Temple of the Jade Serpent. Physical map 429 is Dire Maul.
-- The flight point and named subzone are synthetic children to exercise the indices.
local flight = { flightpathID = 1 }
local temple = app.CreateMap(429, { maps = {430}, maps_disp = {371}, g = {flight} })
local direMaul = app.CreateInstance(230, { savedInstanceID = 429, maps = {234, 240} })
local subzone = { parent = temple, zoneTextNames = {"Subzone"} }
app.CacheFields({ g = {temple, direMaul, subzone} })
assert(temple.key == "UiMapID" and temple.UiMapID == 429 and temple.mapID == nil)
assert(temple.name == "View 429" and app.GetRawField("UiMapID", 429)[1] == temple)
assert(not app.HasCachedField("mapID") and not app.GetRawField("UiMapID", 371))
assert(app.GetRawField("UiMapID", 430)[1] == temple and app.GetRawField("flightPathsByUiMapID", 430)[1] == flight)
assert(direMaul.key == "instanceID" and direMaul.UiMapID == 234 and direMaul.locks == app.CurrentCharacter.Lockouts[429])
assert(app.GetRawField("UiMapID", 240)[1] == direMaul and app.GetRawField("instanceID", 230)[1] == direMaul)
assert(app.CreateInstance(230, { UiMapID = 240, maps = {234} }).UiMapID == 240)

-- The client location and ATT's selected list remain distinct on a zone-name remap.
view, zone = 429, "Subzone"
events.OnReady()
assert(app.RealMapID == 429 and app.CurrentMapID < 0)
assert(app.GetRawField("UiMapID", app.CurrentMapID)[1] == subzone)

-- Blizzard still names the child view mapID. A zone match can select it under a continent.
app.CacheFields(app.CreateMap(13, { isContinent = true }))
-- A missing flag on an auto-table creates a truthy table. Set false explicitly
-- to exercise the branch that reads child views from the client.
app.MapRemapping[13].compiledList = false
view, zone = 13, "Elwynn Forest"
events.OnReady()
assert(app.RealMapID == 13 and app.CurrentMapID == 37)

-- WoW supplies string.split. Map search kinds are case-insensitive, including old links.
function string.split(separator, text)
	local parts = {}
	for part in text:gmatch("[^"..separator.."]+") do parts[#parts + 1] = part end
	return unpack(parts)
end
for _,kind in ipairs({"map", "mapID", "uimap", "UiMapID"}) do
	assert(app.Modules.Search.GetKeyField(kind) == "UiMapID")
	assert(app.Modules.Search.GetSearchKeyField(kind) == "UiMapID")
	local results, field, id = app.SearchForLink(kind..":429")
	assert(field == "UiMapID" and id == 429 and results[1] == temple)
end
assert(app.Modules.Search.GetKeyField("m") == "spellID", "the mount alias is independent of m() in the database")

-- The deprecated command still opens the same view, but a macro should only
-- print its replacement once per UI session. Search links never trigger it.
local opened, messages = nil, {}
app.L.COMMANDS_DEPRECATED = "%s is deprecated. Use %s instead."
app.print = function(message) messages[#messages + 1] = message end
app.ToggleMiniListForCurrentZone = function(id) opened = id end
app.SearchForLink("mapID:337")
env.SlashCmdList.ATTATT("mapID:")
assert(#messages == 0, "links and missing IDs must not consume the first valid warning")
env.SlashCmdList.ATTATT("UiMapID:429")
assert(opened == 429 and #messages == 0)
env.SlashCmdList.ATTATT("mapID:337")
assert(opened == 337 and #messages == 1)
assert(messages[1] == "/att mapID:337 is deprecated. Use /att UiMapID:337 instead.")
env.SlashCmdList.ATTATT("mapID:-2")
assert(opened == -2 and #messages == 1)
env.SlashCmdList.ATTATT("UIMAPID:337")
assert(opened == 337 and #messages == 1)

-- The Local List can restore an older saved view before the first location update.
-- After that, the live map takes precedence and the next save retires the old key.
local window
function app:CreateWindow(name, definition)
	assert(name == "Local List")
	window = definition
end
app.asset, app.CreateRawText = noop, noop
setfenv(assert(loadfile(root .. "/src/UI/Windows/Local List.lua")), env)("AllTheThings", app)
window.SetData, window.Rebuild = noop, noop
window:OnInit()
local settings = { mapID = 429 }
app.CurrentMapID = nil
window:OnLoad(settings)
assert(window.UiMapID == 429 and window.mapID == nil)
app.CurrentMapID = 37
events.OnCurrentMapIDChanged()
window:OnSave(settings)
assert(settings.UiMapID == 37 and settings.mapID == nil)
app.CurrentMapID = nil
window.UiMapID = nil
window:OnLoad(settings)
assert(window.UiMapID == 37)
print("ui-map-id: passed")
