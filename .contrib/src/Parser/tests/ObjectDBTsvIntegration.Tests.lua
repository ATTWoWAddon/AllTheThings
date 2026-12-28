-- Load the C# fixture's release chunks with the same locale order as the addon.
-- Run with Lua 5.1 only, passing the temporary export root and shared .main.lua.
assert(_VERSION == "Lua 5.1", "ObjectDB tests require Lua 5.1")
local root, shared = ...
local db = root .. "/db/Standard/"

-- Exercise the real database proxy. A Dynamic entry fills a gap, the following
-- shard keeps the earlier value, and a direct conditional write takes priority.
dofile(shared)
ObjectDB[116] = { dynamic = true, text = { tw = "Dynamic" } }
ObjectDB[116] = { text = { tw = "Shard" } }
ObjectDB[118] = { text = { de = "Shard" } }
ObjectDB[118].text.de = "Conditional"
ObjectDB[101] = { text = {} }
POST_PROCESSING_FUNCTIONS[1] = function() ObjectDB[101].text.tw = "閘門" end
for _, finish in ipairs(POST_PROCESSING_FUNCTIONS) do finish() end
local objects = GlobalDBs.ObjectDB
assert(objects[116].text.tw == "Dynamic" and objects[118].text.de == "Conditional")

-- Missing unrelated NameDB tables are normal for an objects-only build.
-- Keep the addon's globals separate from the Parser's strict shared globals.
local api = { FilterConstants = {}, HeaderConstants = {}, WOWAPI = {} }
local env = setmetatable({}, { __index = function(_, key) return rawget(_G, key) end })
function api.WOWAPI.GetSpellName(id) assert(id == 7) return "Spell" end
function env.GetItemInfo(id) assert(id == 8) return "Item" end

-- Use a fresh English table for each client, then load its parent and overrides.
local function loadNames(locale, parent)
	env.GetLocale = function() return locale end
	setfenv(assert(loadfile(db .. "NameDB.lua")), env)("ATT", api)
	if parent then setfenv(assert(loadfile(db .. "Locales/" .. parent .. ".lua")), env)("ATT", api) end
	if locale ~= "enUS" then setfenv(assert(loadfile(db .. "Locales/" .. locale .. ".lua")), env)("ATT", api) end
	return api.ObjectNames
end

-- API-like prefixes, quotes, delimiters, literal escapes and controls remain text.
local en = loadNames("enUS")
assert(en[109] == "Spell" and en[110] == "Item")
assert(en[111] == "~literal" and en[112] == "a\"b]]\\t\t\n\r")
assert(en[113] == "C_Test()" and en[114] == "GetItemInfo(4)" and en[115] == "_.test")
assert(en[117] == "~group" and en[119] == "-- TODO")
assert(en[103] == "  空白  " and en[105] == nil and en[108] == nil)
assert(en[121] == "|cff112233~literal|r")
local de = loadNames("deDE")
assert(de[102] == "" and de[103] == "   " and de[106] == "Deutsch")
assert(de[109] == "Spell" and de[110] == "Item")
assert(de[111] == "C_Literal" and de[112] == "Ü\\path" and de[117] == "_.group")
assert(de[118] == objects[118].text.de)
assert(de[121] == "|cff112233GetItemInfo(9)|r")
local tw = loadNames("zhTW", "zhCN")
assert(tw[101] == objects[101].text.tw and tw[102] == "箱" and tw[116] == objects[116].text.tw)
assert(loadNames("esES")[111] == "GetItemName(2)")
local mx = loadNames("esMX", "esES")
assert(mx[101] == "Puerta" and mx[102] == "Chest" and mx[111] == "_.literal")
print("ObjectDB Lua 5.1 round trip passed.")
