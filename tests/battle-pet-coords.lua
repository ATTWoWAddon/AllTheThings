-- Run from the repository root: lua5.1 tests/battle-pet-coords.lua
-- Builds the Battle Pets list from fake sources and checks the coords (see app.EachCoord) of the pets:
-- those of every source (or its NPC) are merged, shared points are listed once, and the sources don't change.
-- Also checks that a pet with several sources isn't tied to one of them, so hiding that source doesn't hide the pet.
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

-- Two NPCs with coords; a source without coords takes those of its NPC.
-- Points are packed like the Parser writes them (100010000200 is { 1, 2 } on map 10), or { x, y, mapID }
local shared = 100010000200
local npc = { npcID = 1, coords = shared, sourceQuest = 7 }
local others = { { 1, 2, 10 }, { 3, 4, 10 }, { 5, 6, 20 } }
local other = { npcID = 2, coords = others }
local container = {
	[100] = { { speciesID = 100, parent = npc } },
	[200] = { { speciesID = 200, parent = npc }, { speciesID = 200, parent = other } },
	[300] = { { speciesID = 300, coords = 300070000800, parent = npc }, { speciesID = 300, parent = npc } },
	[400] = { { speciesID = 400 } },
}
local lib = {}
assert(loadfile(root .. "/lib/Table.lua"))("ATT", lib)
local function GetRelativeValue(o, field)
	while o do
		if o[field] ~= nil then return o[field] end
		o = o.parent
	end
end
local app = {
	L = {}, asset = tostring, EachCoord = lib.EachCoord, EachID = lib.EachID,
	GetRelativeIDs = function(o, one, many)
		while o do
			if o[one] or o[many] then return o[one], o[many] end
			o = o.parent
		end
	end, SortDefaults = {}, Sort = function() end,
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

local function text(coords)
	local t = {}
	for i,x,y,mapID in lib.EachCoord(coords) do t[i] = mapID .. ":" .. x .. "," .. y end
	return table.concat(t, " ")
end
check(text(pets[100].coords) == "10:1,2", "a pet takes the coords of its NPC")
check(text(pets[200].coords) == "10:1,2 10:3,4 20:5,6", "sources are merged, and a point they share is listed once")
check(text(pets[300].coords) == "30:7,8 10:1,2", "a source with its own coords doesn't replace those of the others")
check(#pets[100].sourceQuests == 1 and pets[100].sourceQuests[1] == 7, "a pet takes the source quest of its NPC")
check(pets[400].coords == nil, "a pet without coords gets none")
check(npc.coords == shared and #others == 3 and pets[200].coords ~= others, "the coords of the sources don't change")

-- The real MergeObject merges sources of the same pet into one, with the parent of the last one as its 'sourceParent'
app.MergeObject = function(g, o)
	if g[1] then g[1].sourceParent = other else g[1] = o end
end
local merged = { g = {} }
Build(merged, true)
for _,pet in ipairs(merged.g) do
	check(rawget(pet, "sourceParent") == nil, "a pet isn't below one of its sources")
	check(pet.parent == merged, "a pet is below the list")
end
print("battle-pet-coords.lua: " .. total .. " assertions passed")
