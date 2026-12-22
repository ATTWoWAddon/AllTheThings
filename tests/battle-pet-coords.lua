-- Run from the repository root: lua5.1 tests/battle-pet-coords.lua
-- Builds the Battle Pets list from fake sources and checks the coords ({ [mapID] = { { x, y }, ... } }) of the pets:
-- those of every source (or its NPC) are merged by map, shared points are listed once, and the sources don't change.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

-- Take the list builder out of the window's file (the rest needs the whole addon)
local file = assert(io.open(root .. "/src/UI/Windows/Battle Pets.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local last = assert(source:find("local function OnUpdateCategorized", 1, true), "end of the list builder not found")

-- Two NPCs with coords; a source without coords takes those of its NPC
local shared = { [10] = { { 1, 2 } } }
local npc = { npcID = 1, coords = shared }
local other = { npcID = 2, coords = { [10] = { { 1, 2 }, { 3, 4 } }, [20] = { { 5, 6 } } } }
local container = {
	[100] = { { speciesID = 100, parent = npc } },
	[200] = { { speciesID = 200, parent = npc }, { speciesID = 200, parent = other } },
	[300] = { { speciesID = 300, coords = { [30] = { { 7, 8 } } }, parent = npc }, { speciesID = 300, parent = npc } },
	[400] = { { speciesID = 400 } },
}
local function GetRelativeValue(o, field)
	while o do
		if o[field] ~= nil then return o[field] end
		o = o.parent
	end
end
local app = {
	L = {}, asset = tostring, SortDefaults = {}, Sort = function() end,
	contains = function() end, GetRelativeValue = GetRelativeValue,
	CloneArray = function(t) return { unpack(t) } end,
	CloneClassInstance = function(o) local c = {} for k,v in pairs(o) do if k ~= "parent" then c[k] = v end end return c end,
	MergeObject = function(g, o) g[#g + 1] = o end,
	CreateSpecies = function(id) return { speciesID = id } end,
	IsInDatabase = function() return true end,
	SearchForFieldContainer = function() return container end,
}
tinsert = table.insert
local Build = assert(loadstring(source:sub(1, last - 1) .. "\nreturn BuildBattlePets", "@Battle Pets.lua"))("ATT", app)
local data = { g = {} }
Build(data, true)
local pets = {}
for _,pet in ipairs(data.g) do pets[pet.speciesID] = pet end

local coords = pets[100].coords
check(coords and coords[10] and coords[10][1][1] == 1 and coords[10][1][2] == 2, "a pet takes the coords of its NPC")
check(coords ~= shared and coords[10] ~= shared[10], "the pet has lists of its own")
coords = pets[200].coords
check(#coords[10] == 2 and coords[10][2][1] == 3, "a point which two sources share is listed once")
check(#coords[20] == 1 and coords[20][1][1] == 5, "maps of the other source are added")
coords = pets[300].coords
check(coords[30] and coords[10], "a source with its own coords doesn't replace those of the others")
check(pets[400].coords == nil, "a pet without coords gets none")
check(#shared[10] == 1, "the coords of the sources don't change")
print("battle-pet-coords.lua: " .. total .. " assertions passed")
