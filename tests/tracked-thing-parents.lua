-- Run from the repository root: lua5.1 tests/tracked-thing-parents.lua [root]
-- A Thing which belongs to another Thing (Quest Objectives to Quests, Heirloom Upgrades to Heirlooms) only counts
-- as tracked, and as part of the mode, while that other Thing is enabled. Its own setting is kept meanwhile.
-- Runs the real GetTrackingInfo and SetThingTracking of Settings.lua on fixture settings.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local file = assert(io.open(root .. "/src/Settings/Settings.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
-- The part of Settings.lua from the line which starts with 'from' up to the line which starts with 'to'
local function section(from, to)
	local first = assert(source:find("\n" .. from, 1, true), "missing: " .. from)
	return source:sub(first, assert(source:find("\n" .. to, first + 1, true), "missing: " .. to))
end
string.split = function(delimiter, value)
	local at = value:find(delimiter, 1, true)
	if not at then return value end
	return value:sub(1, at - 1), value:sub(at + 1)
end

local values = {}
local settings = {
	Get = function(_, key) return values[key] end,
	NonMode = function() return true end,
	ForceAccountWide = {}, AccountWide = {}, Collectibles = {},
	RequiredForInsaneMode = { Mounts = true }, RequiredForRankedMode = { Mounts = true }, RequiredForCoreMode = { Mounts = true },
}
local app = { EquipmentFilters = {}, Presets = {} }
local env = setmetatable({ settings = settings, app = app, Things = { "Heirlooms", "HeirloomUpgrades", "Quests", "QuestObjectives", "Transmog" } }, { __index = _G })
env.GeneralSettingsBase = { __index = {
	["Thing:Heirlooms"] = true, ["Thing:HeirloomUpgrades"] = true, ["Thing:Mounts"] = true,
	["Thing:Quests"] = true, ["Thing:QuestObjectives"] = true, ["Thing:Transmog"] = true,
} }
local code = section("settings.ThingParents = {", "-- INSANE MODE")
	.. section("local function GetTrackingInfo(self)", "-- The kind of tracking whose card")
	.. "\nsettings.GetTrackingInfo = GetTrackingInfo\n"
	.. section("settings.SetThingTracking = function", "-- Updates various application settings")
local chunk = assert(loadstring(code, "@Settings.lua"))
setfenv(chunk, env)()

local checks = 0
-- Enables only the given Things and compares what is counted for the mode and what is collectible
local function case(name, enabled, counted)
	for key in pairs(values) do values[key] = nil end
	values["Profile:DefaultFilters"] = true
	for _, thing in ipairs(enabled) do values["Thing:" .. thing] = true end
	local _, things = settings:GetTrackingInfo()
	table.sort(things)
	assert(table.concat(things, ",") == counted, name .. ": the mode counts " .. table.concat(things, ","))
	for _, force in ipairs({ "Account", false }) do
		settings:SetThingTracking(force)
		for _, thing in ipairs(env.Things) do
			local expected = ("," .. counted .. ","):find("," .. thing .. ",", 1, true) and true or false
			assert((settings.Collectibles[thing] and true or false) == expected, name .. ": " .. thing .. " collectible")
			checks = checks + 1
		end
	end
	checks = checks + 1
end
case("Quests on", { "Quests", "QuestObjectives" }, "QuestObjectives,Quests")
case("Quests off", { "Transmog", "QuestObjectives" }, "Transmog")
case("Objectives off", { "Quests" }, "Quests")
case("Heirlooms on", { "Heirlooms", "HeirloomUpgrades" }, "HeirloomUpgrades,Heirlooms")
case("Heirlooms off", { "Transmog", "HeirloomUpgrades" }, "Transmog")
settings:SetThingTracking("Debug")
assert(settings.Collectibles.QuestObjectives and settings.Collectibles.HeirloomUpgrades, "Debug Mode tracks everything")
print("tracked-thing-parents: " .. checks + 1 .. " checks passed")
