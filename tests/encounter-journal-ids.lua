-- Run from the repository root with lua5.1 tests/encounter-journal-ids.lua .
-- Check the Parser output before ATT chooses an encounter, NPC or object class.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Supply the same region and season inputs as the instance tests. Keep groups
-- intact so each Zul'Aman boss can be checked under its original parent.
Enum = { FlightPathFaction = { Horde = 2 } }
GetCVar = function() return "US" end
local function identity(t) return t end
local function fields(_, data)
	return type(data) == "table" and data or {}
end

-- Every old raid key is reused in the dungeon. In particular, 191 is Zul'jin
-- in the raid but Daakara in the guide. Only the dungeon can inherit a row.
local function checkZulAman(data, file)
	local found = {}
	local function visit(node)
		local id = node.encounterID
		if id and id >= 186 and id <= 191 then
			local expected
			if not data.rwp then expected = id end
			assert(node.journalEncounterID == expected, file .. " mixed up Zul'Aman boss " .. id)
			found[id] = true
		end
		for _, child in ipairs(node.g or node) do visit(child) end
	end
	visit(data)
	for id = 186, 191 do assert(found[id], file .. " lost Zul'Aman boss " .. id) end
end

-- No expectations means the client has no journal. A false value requires
-- a specific ATT key to survive without an entry in an otherwise valid guide.
local function checkCategory(flavor, category, expected)
	local file = root .. "/db/" .. flavor .. "/Categories/" .. category .. ".lua"
	local seen, tagged, raid, dungeon = {}, 0
	C_Seasons = { GetActiveSeason = function() return flavor == "VanillaSOD" and 2 or 1 end }
	local app = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end },
		ResolveQuestData = identity,
		AddEventHandler = function(_, build) build({}) end,
		CreateInstance = function(id, data)
			if id == 77 and expected and category == "Instances" then
				checkZulAman(data, file)
				if data.rwp then raid = true else dungeon = true end
			end
			return fields(id, data)
		end,
		CreateEncounter = function(id, data)
			data = fields(id, data)
			data.encounterID = id
			local actual = data.journalEncounterID
			local label = file .. " e(" .. id .. ")"
			if not expected or expected[id] == false then
				assert(actual == nil, label .. " has no journal entry")
			elseif expected[id] then
				assert(actual == expected[id], label .. " expected journal entry " .. expected[id])
			elseif actual then
				assert(actual == id, label .. " unexpected journal remap")
			end
			if actual then tagged = tagged + 1 end
			seen[id] = true
			return data
		end,
	}, { __index = function() return fields end })
	assert(loadfile(file))("ATT", app)
	assert(next(seen), file .. " did not load encounters")
	for id in pairs(expected or {}) do assert(seen[id], file .. " lost e(" .. id .. ")") end
	if expected and category == "Instances" then
		assert(raid and dungeon, file .. " must cover both versions of Zul'Aman")
	end
	-- Ordos uses bubbleDownSelf. Count all fields so copied IDs on loot or
	-- achievements are caught even when those constructors discard their data.
	local handle = assert(io.open(file, "r"))
	local _, written = handle:read("*a"):gsub("journalEncounterID%s*=", "")
	handle:close()
	assert(written == tagged, file .. " journal IDs must belong to encounters")
end

for _, flavor in ipairs({ "Vanilla", "VanillaSOD", "TBC", "Wrath", "Camelot" }) do
	checkCategory(flavor, "Instances")
end
-- Cataclysm has Grim Batol. Mists adds the faction-specific Nexus bosses,
-- Ribbly and Charlga, as well as Garalon and outdoor bosses without battle IDs.
checkCategory("Cata", "Instances", {
	[89] = 89, [131] = 131, [132] = 132, [133] = 133, [134] = 134,
	[617] = false, [833] = false, [901] = false, [1519] = false, [9543] = false,
})
checkCategory("Mists", "Instances", {
	[131] = 131, [132] = 132, [133] = 133, [134] = 134, [536] = 536, [542] = 542,
	[617] = 617, [691] = 691, [713] = 713, [833] = 833, [861] = 861,
	[901] = 442, [1519] = false, [9543] = 382,
})
-- Retail attaches four replacement entries to Grim Batol. Repeated versions
-- in Timewalking, world events and expansion features inherit the same fields.
for _, flavor in ipairs({ "Standard", ".ptr", ".beta" }) do
	checkCategory(flavor, "Instances", {
		[131] = 2617, [132] = 2627, [133] = 2618, [134] = 2619, [713] = 713,
		[901] = 901, [1549] = 1549, [1637] = 1637, [2140] = 2140, [2173] = 2173, [9543] = false,
	})
	checkCategory(flavor, "Holidays", {
		[131] = 2617, [132] = 2627, [133] = 2618, [134] = 2619,
		[536] = 536, [617] = 617, [833] = 833, [1637] = 1637,
	})
	checkCategory(flavor, "WorldEvents", { [713] = 713, [861] = 861 })
	checkCategory(flavor, "ExpansionFeatures", { [2212] = 2212 })
end
print("Encounter keys and journal entries passed for all flavors.")
