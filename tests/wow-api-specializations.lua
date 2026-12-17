-- Run with lua5.1 tests/wow-api-specializations.lua from the repository root.
assert(_VERSION == "Lua 5.1")
local root = arg[1] or "."
local function section(path, first, after)
	local file = assert(io.open(root .. "/src/" .. path, "r"))
	local source = file:read("*a")
	file:close()
	local start = assert(source:find(first, 1, true))
	local stop = assert(source:find(after, start, true))
	return source:sub(start, stop - 1)
end
local function unexpected() error("Unexpected specialization API") end
local function noop() end
local function client(build, globals)
	local env = setmetatable(globals, {__index = _G})
	env._G = env
	env.GetBuildInfo = function() return nil, nil, nil, build end
	env.app = {GUID = "fixture"}
	setfenv(assert(loadfile(root .. "/src/WoW API Wrappers.lua")), env)("AllTheThings", env.app)
	return env
end

local automatic = section("Settings/Settings.lua", "local function GetInstanceSituation()", "do\n\tlocal frame = CreateFrame")
for _, mode in ipairs({"modern", "legacy", "missing"}) do
	local instance, spec, reads, current, announce = nil, 2, 0, "Default", false
	local function active() reads = reads + 1 return spec end
	local settings = {
		GetProfile = function() return current end,
		SetProfile = function(_, key) current = key end,
		ApplyProfile = noop,
		UpdateMode = noop,
		Get = function() return announce end,
		Set = function(_, _, value) announce = value end,
	}
	local env = client(mode == "modern" and 120107 or 50504, {
		settings = settings,
		IsInInstance = function() return instance ~= nil, instance end,
		GetActiveTalentGroup = unexpected,
		C_SpecializationInfo = {GetSpecialization = mode == "modern" and active or nil},
		GetSpecialization = mode == "modern" and unexpected or mode == "legacy" and active or nil,
		AllTheThingsProfiles = {
			Profiles = {Default = {}, Spec = {}, Raid = {}, Manual = {}},
			Auto = {raid = "Raid"},
			AutoSpec = {fixture = {spec2 = "Spec", spec0 = "Raid"}, other = {spec2 = "Manual"}},
		},
	})
	env.GetSpecialization = unexpected
	setfenv(assert(loadstring(automatic, "@automatic profiles")), env)()
	instance = "raid"
	settings:UpdateAutomaticProfile()
	assert(current == "Raid" and reads == 0 and not announce)
	instance = "party"
	settings:UpdateAutomaticProfile()
	if mode == "missing" then
		assert(current == "Default" and reads == 0 and env.app.WOWAPI.GetSpecialization == false)
	else
		assert(current == "Spec" and reads == 1)
		current = "Manual"
		settings:UpdateAutomaticProfile()
		assert(current == "Manual")
		spec = nil
		settings:UpdateAutomaticProfile()
		assert(current == "Manual", "preserve a manually selected profile")
		spec = 0
		settings:UpdateAutomaticProfile()
		assert(current == "Manual", "no profile for spec zero")
		spec = 2
		settings:UpdateAutomaticProfile()
		assert(current == "Spec")
		spec = nil
		settings:UpdateAutomaticProfile()
		assert(current == "Manual" and not announce, "restore the previous profile")
	end
end
local choices = section("Settings/Pages/Profiles.lua", "local AutomaticSituations =", "local function GetAutomaticChoices")
for _, mode in ipairs({"modern", "legacy", "missing", "no spec", "no class", "no label", "no rows"}) do
	local function count(id)
		assert(id == 9)
		if mode ~= "no rows" then return 3 end
	end
	local env = client(120107, {
		L = {},
		C_SpecializationInfo = {
			GetSpecialization = mode ~= "no spec" and noop or nil,
			GetNumSpecializationsForClassID = mode ~= "legacy" and mode ~= "missing" and count or nil,
		},
		GetNumSpecializationsForClassID = mode == "legacy" and count or nil,
		UnitClass = function()
			if mode ~= "no class" then return "Warlock", "WARLOCK", 9 end
		end,
		GetSpecializationInfoForClassID = function(id, index)
			assert(id == 9)
			if index ~= 2 then return 100 + index, "Spec " .. index end
		end,
	})
	if mode == "no label" then env.GetSpecializationInfoForClassID = nil end
	env.GetNumSpecializationsForClassID = unexpected
	local list = setfenv(assert(loadstring(choices .. "return AutomaticSituations", "@profile choices")), env)()
	assert(list[1][1] == "dungeon" and list[2][1] == "raid" and list[3][1] == "pvp")
	if mode == "modern" or mode == "legacy" then
		assert(#list == 5 and list[4][1] == "spec1" and list[4][2] == "Spec 1")
		assert(list[5][1] == "spec3" and list[5][2] == "Spec 3")
	else
		assert(#list == 3)
	end
end
print("PASS automatic specialization profiles and class choices")
