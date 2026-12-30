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
-- Match the three parser inputs below before Lua's empty table crosses into C#.
ObjectDB[125] = { model = 761, text = {} }
ObjectDB[126] = { text = "" }
ObjectDB[127] = { text = { en = "" } }
POST_PROCESSING_FUNCTIONS[1] = function() ObjectDB[101].text.tw = "閘門" end
for _, finish in ipairs(POST_PROCESSING_FUNCTIONS) do finish() end
local objects = GlobalDBs.ObjectDB
assert(objects[116].text.tw == "Dynamic" and objects[118].text.de == "Conditional")
assert(next(objects[125].text) == nil and objects[126].text == "" and objects[127].text.en == "")

-- Missing text stays nil until the author supplies it. Keep the first map by
-- reference so a later edit through the author's variable reaches the export.
ObjectDB[201] = { model = 4321 }
local record = ObjectDB[201]
assert(record.text == nil and rawget(record, "text") == nil)
local labels = { en = "Fallback" }
if not record.text then ObjectDB[201] = { text = labels } end
labels.tw = "Late"
assert(record.text == labels and record.text.tw == "Late" and record.model == 4321)

-- Mixed forms fill missing locales without changing a caller's shorthand,
-- replacing an existing map, or overwriting an explicitly blank English name.
local shorthand = { text = "English", [105] = "Metadata" }
ObjectDB[201] = shorthand
assert(record.text == labels and labels.en == "Fallback" and record[105] == "Metadata")
local translations = { tw = "Kept" }
ObjectDB[202] = { text = translations }
ObjectDB[202] = shorthand
assert(shorthand.text == "English" and objects[202].text.en == "English" and objects[202].text.tw == "Kept")
ObjectDB[126] = { text = { en = "Ignored", tw = "Added" } }
assert(objects[126].text.en == "" and objects[126].text.tw == "Added")
-- The guide's explicit initialization permits a direct override without
-- losing an earlier English string or detaching a previously supplied map.
ObjectDB[202] = { text = {} }
ObjectDB[202].text.tw = "Override"
assert(objects[202].text == translations and translations.en == "English" and translations.tw == "Override")
ObjectDB[204] = { text = "Original" }
ObjectDB[204] = { text = {} }
ObjectDB[204].text.tw = "Direct"
assert(objects[204].text.en == "Original" and objects[204].text.tw == "Direct")
assert(GlobalDBs.ObjectDBError == nil)

-- A fatal proxy write must leave no partial changes in memory. Check the
-- original entry itself, since an aborted CLI build has no files to inspect.
local original = objects[116]
ObjectDB[116] = { text = { tw = 123, de = "Partial" }, model = 4321 }
assert(GlobalDBs.ObjectDBError == "ObjectDB[116].text.tw must be a string.")
assert(original.text.tw == "Dynamic" and original.text.de == nil and original.model == nil)
ObjectDB["0116"].text.tw = "Wrong entry"
assert(objects[116] == original and original.text.tw == "Dynamic" and rawget(objects, "0116") == nil)
assert(GlobalDBs.ObjectDBError == "ObjectDB[116].text.tw must be a string.")

-- Earlier named fields cannot legitimize an array-only update. Rejection
-- must leave neither numeric metadata nor a new entry in the backing table.
ObjectDB[116] = { { text = { tw = "Hidden" } } }
ObjectDB[203] = {}
assert(original[1] == nil and rawget(objects, 203) == nil)

-- Reject malformed locales before promoting a shorthand or merging siblings.
ObjectDB[205] = { text = "Seed" }
ObjectDB[205] = { text = { tw = false }, icon = 777 }
assert(objects[205].text == "Seed" and objects[205].icon == nil)

-- Other containers still accept numeric strings and fill only missing fields.
MountDB["116"] = { text = { tw = "First" } }
MountDB[116] = { text = { tw = "Second", de = "Added" } }
assert(MountDB[116].text.tw == "First" and MountDB[116].text.de == "Added")

-- Missing unrelated NameDB tables are normal for an objects-only build.
-- Keep the addon's globals separate from the Parser's strict shared globals.
local api = { FilterConstants = {}, HeaderConstants = {}, WOWAPI = {}, DefaultColors = { ATT = "ff123456" } }
local env = setmetatable({}, { __index = function(_, key) return rawget(_G, key) end })
-- Spell 9 is used only by colored names. Count calls separately from the
-- uncolored controls to detect accidental execution of a TSV literal.
local colorCalls = 0
function api.WOWAPI.GetSpellName(id)
	if id == 9 then
		colorCalls = colorCalls + 1
		return "Colored spell"
	end
	assert(id == 7)
	return "Spell"
end
function env.GetItemInfo(id) assert(id == 8) return "Item" end
-- Release icons use lowercase asset keys. The debug source retains the
-- original expression rather than calling this addon-only function.
function api.asset(key) assert(key == "mixedcase") return "Icon" end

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
assert(en[175] == "|cff112233Colored spell|r" and colorCalls == 1)
assert(en[109] == "Spell" and en[110] == "Item")
assert(en[111] == "~literal" and en[112] == "a\"b]]\\t\t\n\r")
assert(en[113] == "C_Test()" and en[114] == "GetItemInfo(4)" and en[115] == "_.test")
assert(en[117] == "~group" and en[119] == "-- TODO")
assert(en[103] == "  空白  " and en[105] == nil and en[108] == nil)
-- Lua 5.1 doubles distinguish adjacent integers up to 2^53 and even
-- integers just above it. The Parser must keep all three names distinct.
assert(en[9007199254740991] == "Before" and en[9007199254740992] == "Boundary")
assert(en[9007199254740994] == "After")
assert(en[121] == "|cff112233~literal|r")
local de = loadNames("deDE")
assert(de[102] == "" and de[103] == "   " and de[106] == "Deutsch")
assert(de[109] == "Spell" and de[110] == "Item")
assert(de[111] == "C_Literal" and de[112] == "Ü\\path" and de[117] == "_.group")
assert(de[118] == objects[118].text.de)
assert(de[121] == "|cff112233GetItemInfo(9)|r")
assert(de[169] == "|cff112233_.WOWAPI.GetSpellName(9)|r")
assert(de[170] == "|cff123456~_.WOWAPI.GetSpellName(9)|r" and colorCalls == 2)
local tw = loadNames("zhTW", "zhCN")
-- Reloading English runs 175 once. The raw and marked Lua translations
-- run once each on 169, 170 and 174. Both long delimiters remain text.
assert(tw[168] == '|cff123456鐵砧 "A"|r')
assert(tw[169] == "|cff112233Colored spell|r" and tw[170] == "|cff123456Colored spell|r")
assert(tw[171] == 'A "B" ]] C' and tw[172] == 'A "B" [[ C')
assert(tw[173] == '|cff123456A "B" \\t ]]|r')
assert(tw[174] == tw[170] and tw[175] == en[175] and colorCalls == 6)
assert(tw[177] == "|cff123456Fallback|r" and de[177] == "|cff123456A\tB\\|r")
assert(en[178] == "Path\\" and api.ObjectIcons[178] == "Icon")
assert(tw[101] == objects[101].text.tw and tw[102] == "箱" and tw[116] == objects[116].text.tw)
assert(loadNames("esES")[111] == "GetItemName(2)")
local mx = loadNames("esMX", "esES")
assert(mx[101] == "Puerta" and mx[102] == "Chest" and mx[111] == "_.literal")

-- Annotated parents keep their clues. Explicit children and ordinary TSV gaps still work.
assert(tw[122] == "|cFFFFFFFF第3步:|r 石子 III" and mx[122] == "|cFFFFFFFFStep 3:|r Piedra III")
assert(tw[123] == "封印 #2" and mx[123] == "Sello propio #2")
assert(tw[124] == "|cff1EFF00Chest" and loadNames("koKR")[124] == en[124])
assert(de[138] == "Sparse School" and mx[138] == "Banco escaso")
assert(tw[139] == "大門" and mx[139] == "Puerta" and de[139] == "Tor")
assert(tw[143] == "入口" and de[143] == "Gate" and de[144] == "Tor" and de[145] == "Tor")

-- An empty table keeps the original English name. Explicit blanks clear it alone.
assert(en[125] == "Open" and en[126] == "" and en[127] == "")
assert(de[125] == "Offen" and de[126] == "Offen" and de[127] == "Offen")

-- The API and the literal have the same source bytes but different runtime values.
assert(tw[134] == "~GetItemInfo(8)" and tw[135] == "Item")
assert(mx[136] == "GetItemInfo(8)" and mx[137] == "Item")
assert(en[140] == "GetItemInfo(8)" and de[140] == "Item")

-- A missing group translation leaves each ID's previous locale intact.
assert(de[128] == "Eins" and de[129] == "Group")
assert(de[130] == "Eins" and de[131] == "Zwei" and mx[130] == "Igual" and mx[131] == "Igual")
assert(de[132] == "Group" and de[133] == "Zwei")
assert(en[141] == "First" and en[142] == "Second")
assert(de[141] == "Beide" and de[142] == "Beide")
assert(tw[146] == "門" and tw[147] == "门" and tw[148] == "一樣")

-- Equal source text can produce different Lua bytes. Only the TSV side is
-- literal, including a backslash followed by t and brackets around quotes.
local cn = loadNames("zhCN")
assert(cn[177] == '|cff123456\\"A"\nB|r')
local es = loadNames("esES")
assert(cn[149] == "A\tB" and tw[149] == string.char(65, 92, 116, 66))
assert(cn[150] == "A\\tB" and tw[150] == string.char(65, 9, 66))
assert(es[151] == 'A "B"' and mx[151] == 'A "B"]')
assert(es[152] == '[A "B"' and mx[152] == 'A "B"')
assert(en[153] == "A\tB" and de[153] == "A\\tB" and de[154] == "A\\tB")

-- Adjacent labels retain the complete name. Word fragments still allow TSV
-- fills, and a nested readable label never replaces the actual translation.
assert(tw[155] == "封印#2" and mx[155] == "Sello#2")
assert(tw[156] == "第3步:門" and mx[156] == "Paso 3:Puerta")
assert(de[157] == "Siegel" and de[158] == "Tor")
assert(en[159] == "Title" and tw[159] == "標題" and de[159] == "Titel" and en[160] == "Only Lua")

-- Split batches must preserve parent labels and restore literal TSV names
-- when a later flag or correction permits them. Lua blanks and APIs still win.
assert(tw[161] == "小門" and mx[161] == "Puerta pequeña" and de[161] == "Small Gate")
assert(de[162] == "Small Gate" and de[163] == "Step 3:Gate.")
assert(en[164] == "~Gate" and de[164] == "C_Tor()")
assert(de[165] == "" and mx[165] == "Puerta local" and tw[165] == "門" and de[166] == "Tor")
assert(en[167] == "Spell" and de[167] == "Spell")

-- Read both source-like debug files through fresh proxies. Strip the UTF-8
-- BOM as the Parser does. No addon APIs should be needed to recover names.
dofile(shared)
for _, file in ipairs({ "ObjectDB.lua", "ObjectDB (Dynamic).lua" }) do
	local input = assert(io.open(root .. "/.contrib/Debugging/" .. file, "rb"))
	local source = input:read("*a"):gsub("^\239\187\191", "")
	input:close()
	assert(loadstring(source, "@" .. file))()
end
local replay = GlobalDBs.ObjectDB
assert(GlobalDBs.ObjectDBError == nil and rawget(replay, 164) == nil and rawget(replay, 176) == nil)
assert(replay[143].ignoretsv and replay[143].text.en == "Gate" and replay[116].text.tw == "Dynamic")
assert(replay[168].text.color == "~_.DefaultColors.ATT" and replay[168].text.tw == '鐵砧 "A"')
assert(replay[169].text.tw == WOWAPI_GetSpellName(9) and replay[169].text.de == nil)
assert(replay[171].text.tw == 'A "B" ]] C' and replay[174].text.tw == "~" .. WOWAPI_GetSpellName(9))
assert(replay[161].ignorewowhead and replay[175].text.tw == "Ignored")
assert(replay[178].icon == '~_.asset("MixedCase")')
print("ObjectDB Lua 5.1 round trip passed.")
