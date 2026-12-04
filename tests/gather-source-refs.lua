-- Run with Lua 5.1 from the repository root: lua tests/gather-source-refs.lua
-- Verifies the reverse lookups in src/Cache.lua behind sym Source Locations: a lone 'select' is cached under
-- '<field>Ref', a 'gather' command under '<field>GatherRef', and 'symselectorRef' for any sym.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Anything the file touches that the test doesn't care about resolves to a callable no-op
local stub
stub = setmetatable({}, { __index = function() return stub end, __call = function() end })
setmetatable(_G, { __index = function() return stub end })

local function AutoTableMetaFunc(t, key)
	local value = {}
	t[key] = value
	return value
end
local app = setmetatable({
	MetaTable = {
		AutoTableOfTables = { __index = function(t, key)
			local value = setmetatable({}, { __index = AutoTableMetaFunc })
			t[key] = value
			return value
		end },
	},
	wipearray = function(t) for i=#t,1,-1 do t[i] = nil end end,
}, { __index = function() return stub end })

local chunk = assert(loadfile(root .. "/src/Cache.lua"))
chunk("AllTheThings", app)

local node = { sym = { { "gather", "itemID", 101, 102 } } }
local vendor = { sym = { { "select", "itemID", 101 } } }
local selector = { sym = { { "select", "symselector", 7 }, { "pop" } } }
local chained = { sym = { { "select", "itemID", 103 }, { "pop" } } }
app.CacheFields({ g = { node, vendor, selector, chained } })

local count = 0
local function check(condition, message)
	assert(condition, message)
	count = count + 1
end
local refs = app.GetRawField("itemIDGatherRef", 101)
check(refs and #refs == 1 and refs[1] == node, "a gathering node is cached as a Source of each item it gathers")
refs = app.GetRawField("itemIDGatherRef", 102)
check(refs and #refs == 1 and refs[1] == node, "every gathered ID is cached")
refs = app.GetRawField("itemIDRef", 101)
check(refs and #refs == 1 and refs[1] == vendor, "a lone 'select' is cached as a Source of what it selects, apart from gathering nodes")
refs = app.GetRawField("itemIDRef", 102)
check(not refs or #refs == 0, "gathering nodes aren't cached as lone 'select' Sources")
refs = app.GetRawField("itemIDRef", 103)
check(not refs or #refs == 0, "a 'select' followed by other commands isn't cached")
refs = app.GetRawField("symselectorRef", 7)
check(refs and #refs == 1 and refs[1] == selector, "symselector references are cached for any sym")
refs = app.GetRawField("symselectorRef", 101)
check(not refs or #refs == 0, "gathered items aren't cached as symselectors")
print("gather-source-refs: " .. count .. " assertions passed")
