-- Contributor module: the position of a vendor is checked when its shop opens (MERCHANT_SHOW).
-- Runs the real Check_coords, GetNPCForCurrentMap and OnMERCHANT_SHOW of src/Modules/Contributor.lua with a stubbed
-- game and database.
-- Expected: a report when the vendor's own coords are missing, on another map or more than 1 away. No report when they
-- fit, for vendors which move or aren't sourced, and inside of instances.
-- Usage: lua5.1 tests/contributor-vendor-coords.lua <repository root>
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local file = assert(io.open((arg[1] or ".") .. "/src/Modules/Contributor.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()

local function Section(first, last)
	local from = assert(source:find(first, 1, true), first)
	return source:sub(from, assert(source:find(last, from, true), last) - 1)
end
local code = "local DebugPrinting\nlocal MapPrecisionOverrides = {}\n"
	.. Section("local function Check_coords(", "-- Returns the sourced Object to check")
	.. Section("local function GetNPCForCurrentMap(", "local function Check_ingame(")
	.. Section("local function OnMERCHANT_SHOW(", "-- PLAYER_SOFT_INTERACT_CHANGED\n")

local MAP, OTHER_MAP = 1413, 1414
local player, npcs, guid, inInstance, reports, onShow
local function Vendor(coords, maps)
	return { __type = "NPC", key = "npcID", keyval = 3658, npcID = 3658, name = "Lizzarik", coords = coords, maps = maps,
		parent = { coords = { { 1, 1, MAP } } } }
end
local env = {
	select = select, type = type, tonumber = tonumber, tostring = tostring, pairs = pairs, ipairs = ipairs,
	UnitGUID = function(unit) return unit == "npc" and guid or nil end,
	IsInInstance = function() return inInstance end,
	C_Map = { GetBestMapForUnit = function() return player[1] end, GetPlayerMapPosition = function() end },
	IgnoredChecksByType = { Creature = { coord = function(id) return id == 32638 end } },
	SearchForObject = function(field, id, require, allowMultiple)
		assert(field == "npcID" and require == "key" and allowMultiple, "asks for every sourced copy")
		return id == 3658 and npcs or {}
	end,
	BuildGenericReportData = function(objRef, id) return { id = id } end,
	AddReportData = function(reportType, id, data) reports[#reports + 1] = data; data.reportType = reportType end,
	api = { AddEventFunc = function(_, event, func) assert(event == "MERCHANT_SHOW"); onShow = func end },
	app = {
		WOWAPI = { issecretvalue = function(value) return value == "secret" end },
		GetPlayerPosition = function() return player[1], player[2], player[3], player[4] end,
		GetRelativeValue = function(group, field)
			while group do
				if group[field] then return group[field] end
				group = group.parent
			end
		end,
		HasCoordOnMap = function(coords, mapID)
			for _, coord in ipairs(coords) do if coord[3] == mapID then return true end end
		end,
		EachCoord = function(coords)
			local i = 0
			return function()
				i = i + 1
				local coord = coords[i]
				if coord then return i, coord[1], coord[2], coord[3] end
			end
		end,
		distance = function(x1, y1, x2, y2) return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2) end,
		round = function(num) return num end,
	},
}
-- the game's string methods: ("-"):split(text)
string.split = function(separator, text)
	local parts = {}
	for part in (text .. separator):gmatch("(.-)%" .. separator) do parts[#parts + 1] = part end
	return unpack(parts)
end
local chunk = assert(loadstring(code, "Contributor.lua"))
setfenv(chunk, env)
chunk()

local total = 0
local function Open(message, expected)
	reports = {}
	onShow()
	assert(#reports == (expected and 1 or 0), message .. ": " .. #reports .. " reports")
	if expected then
		assert(reports[1][expected], message .. ": expected " .. expected)
		assert(reports[1].reportType == "NPC" and reports[1].id == 3658, message .. ": wrong NPC reported")
	end
	total = total + 1
	return reports[1]
end

guid, player = "Creature-0-1-1-1-3658-0000", { MAP, 50, 50 }
npcs = { Vendor({ { 50.5, 50.4, MAP } }) }
Open("close enough")
npcs = { Vendor({ { 55, 50, MAP } }) }
assert(Open("too far away", "VerifyOrAddCoords").VerifyOrAddCoords:find("existing Coordinates are off by: 5.00", 1, true))
npcs = { Vendor({ { 50, 50, OTHER_MAP } }) }
Open("coords on another map only", "MissingMap")

-- Without coords of its own: the coords of what it is listed in don't count
npcs = { Vendor() }
Open("no coords", "MissingCoords")
npcs = { Vendor(nil, { MAP }) }
Open("only maps")
npcs, inInstance = { Vendor() }, true
Open("inside of an instance")
inInstance = false

-- No position from the game (most instances)
player = { MAP, 50, 50, true }
Open("no position, no coords")
npcs = { Vendor({ { 5, 5, MAP } }) }
Open("no position")

-- Sourced several times: the copy next to the player is the one to check
player = { MAP, 50, 50 }
npcs = { Vendor(), Vendor({ { 10, 10, OTHER_MAP } }), Vendor({ { 20, 20, MAP } }), Vendor({ { 50, 50, MAP } }) }
Open("one of the copies is right")
npcs = { Vendor(), Vendor({ { 10, 10, OTHER_MAP } }), Vendor({ { 20, 50, MAP } }), Vendor({ { 53, 50, MAP } }) }
assert(Open("none of the copies is right", "VerifyOrAddCoords").VerifyOrAddCoords:find("3.00", 1, true), "the closest one")

-- Not checked at all
npcs = {}
Open("not sourced")
for _, other in ipairs({ "Creature-0-1-1-1-32638-0000", "GameObject-0-1-1-1-3658-0000", "Vehicle-0-1-1-1-3658-0000", "Player-1-0001", "secret" }) do
	guid, npcs = other, { Vendor() }
	Open(other)
end
guid = nil
Open("no NPC")

assert(source:find("[32638] = true,\t-- Hakmud", 1, true), "a vendor who rides on a mount can be anywhere")
print("contributor-vendor-coords.lua: " .. total .. " assertions passed")
