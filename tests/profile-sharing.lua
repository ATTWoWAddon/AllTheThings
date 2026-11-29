-- Run from the repository root: lua5.1 tests/profile-sharing.lua [root]
-- Loads the profile export/import code from Settings.lua and checks that a profile
-- survives the round trip, and that texts which aren't exports are refused.
-- These checks do not establish behavior inside a running WoW client.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local assertions = 0
local function check(value, message)
	assert(value, message)
	assertions = assertions + 1
end
local function equal(actual, expected, message)
	check(actual == expected, (message or "value") .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end
local function deepEqual(a, b, path)
	path = path or "value"
	if type(a) ~= "table" or type(b) ~= "table" then
		equal(a, b, path)
		return
	end
	for key, value in pairs(a) do deepEqual(value, b[key], path .. "." .. tostring(key)) end
	for key in pairs(b) do check(a[key] ~= nil, path .. "." .. tostring(key) .. " is extra") end
end
local function read(path)
	local file = assert(io.open(root .. "/" .. path, "r"))
	local source = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return source
end

local settingsSource = read("src/Settings/Settings.lua")
local sharingSource = assert(settingsSource:match("(%-%- Sharing Profiles as text.-)\n%-%- Whether the Next Profile keybind"),
	"the profile sharing code was not found in Settings.lua")

local env
local function loadSharing(profiles)
	env = {
		pairs = pairs, type = type, tonumber = tonumber, table = table, string = string,
		AllTheThingsProfiles = { Profiles = profiles, Assignments = {} },
		L = { PROFILE_IMPORTED_NAME = "Imported" },
		DEFAULT = "Default",
		IsDefaultProfile = function(key) return key == "Default" end,
	}
	env.settings = {
		NewProfile = function(self, key)
			if env.AllTheThingsProfiles.Profiles[key] then return end
			local raw = { General = {}, Tooltips = {}, Seasonal = {}, Unobtainable = {}, Filters = {} }
			env.AllTheThingsProfiles.Profiles[key] = raw
			return raw
		end,
	}
	local chunk = assert(loadstring(sharingSource, "@Settings.lua (profile sharing)"))
	setfenv(chunk, env)
	chunk()
	return env.settings
end

-- A profile with nested tables, number keys and texts which need escaping
local original = {
	General = {
		["Window:BorderColor"] = { r = 0, g = 0.5, b = 1, a = 1 },
		["Profile:Filters"] = { true, false, true },
		["Odd;Key=with{braces}\\"] = "a;value=with{braces}\\ and spaces",
		["AccountMode"] = false,
		["Thing:Mounts"] = true,
	},
	Tooltips = { Enabled = true, Locations = 5, ["Enabled:Mod"] = "Shift", Scale = 0.1 + 0.2 },
	Filters = { [1] = true, [3] = false, [113] = true },
	Unobtainable = {},
	Fillers = { [2] = { [5] = true } },
	-- not a profile section, so it isn't exported
	Bogus = { x = 1 },
}
local settings = loadSharing({ Test = original, Default = { General = {} } })

local text = settings:ExportProfile("Test")
check(type(text) == "string" and text:sub(1, 6) == "!ATT1!", "the export starts with !ATT1!")
equal(settings:ExportProfile("Test"), text, "the same profile gives the same text")
equal(settings:ExportProfile("Missing"), nil, "a missing profile exports nothing")
check(not text:find("Bogus", 1, true), "only profile sections are exported")

-- Importing keeps every setting, and doesn't replace the original
local name = settings:ImportProfile(text, "")
equal(name, "Test (2)", "an import named like an existing profile gets a number")
local imported = env.AllTheThingsProfiles.Profiles[name]
for _, section in ipairs({ "General", "Tooltips", "Filters", "Unobtainable", "Fillers" }) do
	deepEqual(imported[section], original[section], section)
end
equal(imported.Bogus, nil, "other tables aren't imported")
check(env.AllTheThingsProfiles.Profiles.Test == original, "the original profile is untouched")
equal(settings:ImportProfile(text, ""), "Test (3)", "the next copy gets the next number")

-- The New Profile box names it, and line breaks and spaces around the text are fine
local wrapped = "  " .. text:sub(1, 40) .. "\r\n" .. text:sub(41) .. "\n  "
equal(settings:ImportProfile(wrapped, "  Shared  "), "Shared", "the given name is used, trimmed")
deepEqual(env.AllTheThingsProfiles.Profiles.Shared.General, original.General, "General after line breaks")

-- Default can't be replaced or created by an import
equal(settings:ImportProfile(text, "Default"), "Imported", "Default becomes Imported")

-- Texts which aren't exports are refused
local refused = {
	"", "hello", "!ATT1!", "!ATT1!{", "!ATT1!{}",
	"!ATT1!{sname=sX}",
	"!ATT1!{sname=sX;ssettings=n1}",
	"!ATT1!{sname=sX;ssettings={}}trailing",
	"!ATT1!{sname=sX;ssettings={sGeneral={sa=x}}}",
	"!ATT1!{sname=sX;ssettings={sGeneral={sa=nnope}}}",
	"!ATT1!{sname=sX;ssettings={tGeneral={}}}",
	"!ATT2!{sname=sX;ssettings={}}",
	"!ATT1!" .. string.rep("{sa=", 50) .. "t" .. string.rep("}", 50),
	"return os.exit()",
}
for i, bad in ipairs(refused) do
	equal(settings:ImportProfile(bad, ""), nil, "refused text " .. i)
end

-- A text holding code stays a text
local codeProfile = settings:ImportProfile('!ATT1!{sname=sCode;ssettings={sGeneral={sx=s") os.exit(1) --}}}', "")
equal(codeProfile, "Code", "a profile with code in a text imports")
equal(env.AllTheThingsProfiles.Profiles.Code.General.x, '") os.exit(1) --', "the code is only a text")

print(("profile-sharing: %d assertions passed"):format(assertions))
