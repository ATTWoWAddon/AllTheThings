-- Run from the repository root with lua5.1 tests/tomtom-paths.lua.
-- Exercise ATT's actual TomTom hooks using an in-memory waypoint store.
-- The ATT account migration does not own or rewrite this external data.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local function noop() end
local function run(f, ...) f(...) end
local function wipe(t) for k in pairs(t) do t[k] = nil end end

-- WoW splits a list on ";" and each path on ">".
function string.split(separator, text)
	local parts = {}
	for part in (text .. separator):gmatch("(.-)" .. separator) do parts[#parts + 1] = part end
	return unpack(parts)
end

-- Only the class registry is needed. Register maps and NPCs as the client
-- does, leaving mapID and unknown keys without a constructor.
local classes = {
	CallbackHandlers = {}, AddEventHandler = noop, TryColorizeName = noop,
	CloneDictionary = function(src, dst)
		for k,v in pairs(src) do if dst[k] == nil then dst[k] = v end end
		return dst
	end,
}
assert(loadfile(root .. "/src/Classes/base.lua"))("AllTheThings", classes)
local createMap = classes.CreateClass("Map", "UiMapID", {})
classes.CreateClass("NPC", "npcID", {})
assert(classes.GetClassConstructor("Map", "UiMapID") == createMap)
assert(classes.GetClassConstructor("Missing", "UiMapID") == nil)
assert(classes.GetClassConstructor(nil, "UiMapID") == createMap)
assert(classes.GetClassConstructor(nil, "mapID") == nil)

-- Both branches deliberately have the same number and different completion.
-- Stand-ins let us test exact lookup without adding a physical map class.
local database = { hash = "ROOT" }
local ui = createMap(429, { parent = database, text = "Temple", collectible = true, collected = true })
local physical = { parent = database, hash = "mapID429", text = "Dire Maul", collectible = true }
database.g = { ui, physical }
local function quest(id)
	return { parent = ui, key = "questID", keyval = id, questID = id, hash = "questID" .. id,
		visible = true, text = "Quest " .. id, coords = {{ 10, 20, 429 }}, trackable = true }
end
ui.g = { quest(1), quest(2) }

-- Run the plot queue and removal timer immediately. The real plotter groups
-- the two quests on one pin, keyed by UI map and its two coordinates.
local function nested(depth)
	return { __index = function(t,k)
		local child = depth == 1 and {} or setmetatable({}, nested(depth - 1))
		t[k] = child
		return child
	end }
end
local events = {}
local app = {
	EmptyTable = {}, GetClassConstructor = classes.GetClassConstructor, GetDatabaseRoot = function() return database end,
	AddEventHandler = function(event, f) events[event] = f end,
	CreateRunner = function() return { SetPerFrameDefault = noop, Run = run, OnEnd = run } end,
	MetaTable = { AutoTableOfTablesOfTables = nested(3) },
	Modules = { Tooltip = {}, RetrievingData = { IsRetrieving = function(title) return not title end } },
	Settings = { GetTooltipSetting = function(_, key) return key == "Waypoints:AutoRemove" end },
	WOWAPI = { issecretvalue = noop },
	EachID = function() return noop end, FirstID = noop,
	EachCoord = function(coords)
		local i = 0
		return function()
			i = i + 1
			if coords[i] then return i, unpack(coords[i]) end
		end
	end,
	GetRelativeGroup = noop, ResolveSymbolicLink = noop, GetDisplayID = noop,
}
local env = setmetatable({
	app = app, C_QuestLog = {}, C_Timer = { After = function(_, f) f() end }, wipe = wipe,
}, { __index = _G })
setfenv(assert(loadfile(root .. "/lib/Refresh.lua")), env)("AllTheThings", app)
local cache = assert(io.open(root .. "/src/Cache.lua", "r"))
local paths = assert(cache:read("*a"):match("%-%- Source Path Generation(.-)%-%- Cache Verification"))
cache:close()
setfenv(assert(loadstring(paths, "@Cache.lua")), env)()

-- Count actual legacy conversions to distinguish a cached result from a
-- repeated search. A v2 list must never go through the legacy converter.
local upgrade, conversions = app.UpgradeUiMapSourcePath, 0
app.UpgradeUiMapSourcePath = function(path)
	conversions = conversions + 1
	return upgrade(path)
end
local function loadWaypoints()
	setfenv(assert(loadfile(root .. "/src/UI/Waypoints.lua")), env)("AllTheThings", app)
	events.OnReady()
end
loadWaypoints()
assert(not events.OnThingCollected, "without TomTom there is no removal hook")

-- Replay persisted pins through the installed AddWaypoint hook, just as a
-- reload would. Record the exact options and the groups supplied to TomTom.
local pins, added, removed = {}, {}, {}
local tom = { waypoints = { [429] = pins } }
function tom:AddWaypoint(map, x, y, opts, groups, ...)
	added[opts] = { groups = groups, extra = ... }
	pins[opts] = opts
	return opts
end
function tom:ReloadWaypoints()
	for _,pin in pairs(pins) do self:AddWaypoint(429, 0.1, 0.2, pin) end
end
function tom:RemoveWaypoint(pin)
	removed[pin], pins[pin] = true, nil
end
local function pin(source, things)
	local opts = { from = "ATT", sourcePath = source, thingPaths = things }
	pins[opts] = opts
	return opts
end
local old = "ROOT>mapID429"
local v2 = "ATTv2:ROOT>mapID429"
local legacy = pin(old, old)
local current = pin(v2, v2)
local noThings = pin(old)
local multi = pin(old .. ";" .. old .. ">questID1", old .. ">questID1;" .. old .. ">questID2")
local future = "ATTv3:ROOT>mapID429"
local unknownSource, unknownThings = pin(future, old), pin(old, future)
local unknownMinor = pin("ATTv4.1:" .. old, old)
env.TomTom = tom
loadWaypoints()
assert(added[legacy].groups[1] == ui and added[current].groups[1] == physical)
assert(added[noThings].groups[1] == ui and noThings.thingPaths == nil)
assert(added[multi].groups[1] == ui and added[multi].groups[2] == ui.g[1])
assert(conversions == 4, "read each unversioned source path once")
assert(legacy.sourcePath == old and legacy.thingPaths == old, "do not rewrite TomTom saves")
for _,opts in ipairs({ unknownSource, unknownThings, unknownMinor }) do
	assert(added[opts] and not added[opts].groups and not opts.title, "leave both fields of a future waypoint to TomTom")
	assert(tom:AddWaypoint(429, 0, 0, opts, nil, "extra") == opts and added[opts].extra == "extra")
end

-- A click on the parent plots both children. Each field has one prefix for
-- the whole list. Source traversal order is independent of table iteration.
app.AddTomTomWaypoint(ui)
local plotted
for opts in pairs(pins) do if opts.persistent then plotted = opts end end
assert(plotted and plotted.from == "ATT")
local first, second = "ROOT>UiMapID429>questID1", "ROOT>UiMapID429>questID2"
for _,paths in ipairs({ plotted.sourcePath, plotted.thingPaths }) do
	assert(paths == "ATTv2:" .. first .. ";" .. second or paths == "ATTv2:" .. second .. ";" .. first)
end
tom:AddWaypoint(429, 0.1, 0.2, plotted)
local groups = added[plotted].groups
assert(#groups == 2 and groups[1].parent == ui and groups[2].parent == ui and conversions == 4)

-- Older maps can be standalone or detached. Unrecognized v2 classes cannot
-- borrow a registered constructor even when the numeric ID is identical.
local detached = pin("mapID83;UiMapID83;mapID12>mapID83;UiMapID12>UiMapID83;creatureID1>creatureID2")
tom:AddWaypoint(429, 0, 0, detached)
groups = added[detached].groups
assert(#groups == 5 and groups[5].npcID == 2)
for i=1,4 do assert(groups[i].UiMapID == 83) end
local standalone = pin("ATTv2:UiMapID83")
tom:AddWaypoint(429, 0, 0, standalone)
assert(added[standalone].groups[1].UiMapID == 83 and conversions == 9)
for _,hash in ipairs({"mapID429", "mapID12>mapID83", "missingID1>missingID2", "UiMapID12>mapID83"}) do
	local missing = pin("ATTv2:" .. hash)
	assert(tom:AddWaypoint(429, 0, 0, missing) == missing and not added[missing].groups)
end

-- Missing v2 references must not turn the successfully decoded subset into a
-- completed pin. Try a source that later becomes available in the database.
local available = "ATTv2:ROOT>UiMapID429"
local partial = available .. ";mapID429"
local pending = pin(available .. ";ROOT>questID3", available)
local incomplete = pin(available, partial)
tom:AddWaypoint(429, 0, 0, pending)
tom:AddWaypoint(429, 0, 0, incomplete)
assert(added[pending] and not added[pending].groups)

-- Matching text with different versions must have separate cache entries.
-- A missing thingPaths or an unknown version on either field protects the pin.
ui.g[1].saved = true
events.OnThingCollected()
assert(removed[legacy] and not removed[current] and not removed[noThings])
assert(not removed[multi] and not removed[plotted])
assert(not removed[unknownSource] and not removed[unknownThings] and not removed[unknownMinor])
assert(pins[incomplete] and pins[pending])
assert(conversions == 12, "only the three legacy Thing paths needed conversion")
database.g[3] = { hash = "questID3", text = "Late quest" }
tom:AddWaypoint(429, 0, 0, pending)
assert(added[pending].groups[2] == database.g[3])
ui.g[2].saved, physical.collected = true, true
events.OnRefreshComplete()
assert(removed[multi] and removed[plotted] and removed[current])
assert(removed[pending] and pins[incomplete])
assert(pins[noThings] and pins[unknownSource] and pins[unknownThings] and pins[unknownMinor])
assert(conversions == 12 and multi.thingPaths == old .. ">questID1;" .. old .. ">questID2")
print("tomtom-paths: passed")
