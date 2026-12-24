-- Run from the repository root: lua5.1 tests/localization-files.lua [root]
-- Loads every flavour's LocalizationDB.lua, NameDB.lua and language files (db/<flavour>/Locales) like the
-- game does, once for each client language, and checks that they run without errors and translate.
-- The game's API and ATT's app table are stand-ins: names which nothing defines stay nil, so a language
-- file which uses a local of another file fails here like it does in the game.
-- These checks do not establish that the client loads only the file for its language.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local assertions = 0
local function check(value, message)
	assert(value, message)
	assertions = assertions + 1
end
local function read(path)
	local file = io.open(root .. "/" .. path, "rb")
	if not file then return end
	local source = file:read("*a"):gsub("^\239\187\191", "")
	file:close()
	return source
end

-- Each flavour, and the season it needs (Classic Era loads Season of Discovery's database too)
local FLAVOURS = {
	{ "Camelot" }, { "Cata" }, { "Mists" }, { "Standard" }, { "TBC" }, { "Vanilla" }, { "VanillaSOD", season = 2 }, { "Wrath" },
}
-- The language files in the order of the TOC; Mexican Spanish and Taiwanese load on top of Spanish and Chinese
local LOCALES = { "deDE", "frFR", "itIT", "ptBR", "ruRU", "koKR", "esES", "esMX", "zhCN", "zhTW" }
local CLIENTS = { "enUS", "deDE", "frFR", "itIT", "ptBR", "ruRU", "koKR", "esES", "esMX", "zhCN", "zhTW" }

-- Anything of ATT which these files call or read while loading
local function newApp()
	local schedules = 0
	local app = {
		L = {},
		FilterConstants = {}, HeaderConstants = {},
		DefaultColors = setmetatable({}, { __index = function() return "ffffffff" end }),
		print = function() end,
		Version = "[Git]",
		asset =function(name) return "Interface/AddOns/AllTheThings/assets/" .. name end,
		-- The names of item classes and spells come from the game
		WOWAPI = setmetatable({}, { __index = function(_, key) return function(...) return key .. "(" .. table.concat({ ... }, ",") .. ")" end end }),
	}
	app.Modules = { Events = {
		CreateSchedule = function(...) schedules = schedules + 1; return { ... } end,
		SetEventInformation = function() end,
	} }
	return app
end
local LUA_GLOBALS = {
	pairs = pairs, ipairs = ipairs, next = next, select = select, type = type, tostring = tostring, tonumber = tonumber,
	setmetatable = setmetatable, getmetatable = getmetatable, rawset = rawset, rawget = rawget, unpack = unpack,
	string = string, table = table, math = math, print = function() end,
}
local function newEnvironment(locale, season)
	return setmetatable({
		GetLocale = function() return locale end,
		C_Seasons = season and { GetActiveSeason = function() return season end } or nil,
	}, { __index = function(_, key)
		local value = LUA_GLOBALS[key]
		if value ~= nil then return value end
		if type(key) ~= "string" then return end
		-- The game's global strings, like DEFAULT or ALT_KEY_TEXT
		if key:match("^[A-Z][A-Z0-9_]*$") then return key end
		-- The game's API, which some names come from: C_Map.GetAreaInfo(...), GetAchievementInfo(...), ...
		-- Several results, since some return the name second (select(2, GetAchievementInfo(id)))
		local function api(name)
			return function(...)
				local text = name .. "(" .. table.concat({ ... }, ",") .. ")"
				return text, text, text, text
			end
		end
		if key:match("^C_%u") and key ~= "C_Seasons" then
			return setmetatable({}, { __index = function(_, method) return api(key .. "." .. method) end })
		end
		if key:match("^Get%u") or key == "UnitName" then return api(key) end
	end })
end
local function run(path, env, app)
	local source = read(path)
	check(source ~= nil, path .. " is missing")
	local chunk, syntaxError = loadstring(source, "@" .. path)
	check(chunk ~= nil, tostring(syntaxError))
	setfenv(chunk, env)
	local ok, runtimeError = pcall(chunk, "AllTheThings", app)
	check(ok, ("%s failed with the client in %s: %s"):format(path, env.GetLocale(), tostring(runtimeError)))
end

local loaded = 0
for _, flavour in ipairs(FLAVOURS) do
	local folder = "db/" .. flavour[1] .. "/"
	for _, client in ipairs(CLIENTS) do
		local app, env = newApp(), newEnvironment(client, flavour.season)
		-- The TOC loads ATT's base tables (L.HEADER_NAMES, ...) before the database
		run("locales/Default Locale.lua", env, app)
		run(folder .. "LocalizationDB.lua", env, app)
		run(folder .. "NameDB.lua", env, app)
		local english = {}
		for key, value in pairs(app.L) do english[key] = value end
		for _, locale in ipairs(LOCALES) do
			run(folder .. "Locales/" .. locale .. ".lua", env, app)
			loaded = loaded + 1
		end
		check(next(app.L) ~= nil, folder .. " has no strings")
		-- The Commands page and the first use of a legacy macro share a
		-- translated format. Both spellings must survive locale fallbacks.
		local old, current = "/att mapID:337", "/att UiMapID:337"
		local warning = app.L.COMMANDS_DEPRECATED:format(old, current)
		check(warning:find(old, 1, true) and warning:find(current, 1, true),
			folder .. " is missing the replacement command in " .. client)
		check(app.L.CHAT_COMMANDS_TEXT:find("UiMapID:1234", 1, true),
			folder .. " must use the current map command in " .. client)
		if client ~= "enUS" then
			-- Something was translated, unless the flavour's file for this language has no translations
			local changed = false
			for key, value in pairs(app.L) do
				if english[key] ~= value then changed = true; break end
			end
			local own = client == "esMX" and "esES" or client == "zhTW" and "zhCN" or client
			local hasTranslations = (read(folder .. "Locales/" .. own .. ".lua") or ""):find("\nL%.") ~= nil
			check(changed or not hasTranslations, folder .. " shows nothing translated with the client in " .. client)
		end
	end
end
print(("localization-files: %d language files loaded, %d assertions passed"):format(loaded, assertions))
