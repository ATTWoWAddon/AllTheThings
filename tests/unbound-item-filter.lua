-- Unbound Item filter: the "Ignore BoE/Warbound Item Filters" setting (Filter:BoEs).
-- Runs the real src/Modules/Filter.lua and the update of groups from src/DataHandling.lua on an unbound Item with a
-- quest of the other faction inside of it.
-- Expected: the quest shows with the setting on and not with it off, also when an Update runs between turning it off
-- and the refresh of the cached filters (that used to turn the filter back on until the next change of settings).
-- Usage: lua5.1 tests/unbound-item-filter.lua <repository root>
local root = arg and arg[1] or "."

local function ReadFile(path)
	local file = assert(io.open(root .. "/" .. path, "rb"))
	local text = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return text
end

-- Only what the two files need: anything else of the addon is a function which does nothing
local function Nothing() end
local function Permissive(t) return setmetatable(t, { __index = function() return Nothing end }) end
wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
local handlers = {}
local clock = 0
local BaseClass = { __class = { total = Nothing } }
local app = Permissive({
	Settings = Permissive({ Collectibles = {}, Get = function() end }),
	WOWAPI = Permissive({}), ChatCommands = { Add = Nothing }, Modules = {
		FactionData = { FACTION_RACES = { { 1 }, { 2 } } }, Events = { FilterIsEventActive = function() return true end },
	},
	L = {}, IsRetail = false, IsForever = true, IsClassic = false, BaseClass = BaseClass, EmptyTable = {},
	AddEventHandler = function(event, handler)
		handlers[event] = handlers[event] or {}
		table.insert(handlers[event], handler)
	end,
	GetRelativeValue = function(group, field)
		while group do
			if group[field] then return group[field] end
			group = group.sourceParent or group.parent
		end
	end,
	__perf = false,
})
assert(loadstring(ReadFile("src/Modules/Filter.lua"), "Filter.lua"))("ATT", app)
local Filter = app.Modules.Filter
-- (the filters are set below: what Filter.lua reads from the saved settings at login is not needed)
handlers = {}

local data = ReadFile("src/DataHandling.lua")
local first = assert(data:find("local DefaultGroupVisibility", 1, true), "start of the update not found")
local last = assert(data:find("\n-- Pausable Updates", first, true), "end of the update not found")
local TopLevelUpdateGroup = assert(loadstring([[
local app, GetTimePreciseSec = ...
local pairs,rawget,tinsert,tonumber,tremove,select,setmetatable,getmetatable,type
	= pairs,rawget,table.insert,tonumber,table.remove,select,setmetatable,getmetatable,type
local PausedUpdates, PausedUpdateCount = {}, 0
]] .. data:sub(first, last) .. "\nreturn TopLevelUpdateGroup", "DataHandling.lua"))(app, function() clock = clock + 1 return clock end)

local function Fire(event)
	for _, handler in ipairs(handlers[event] or {}) do handler() end
end

-- What Settings.UpdateMode does for a character without Account Mode
Filter.Set.Group(true)
Filter.Set.Race(true)
Filter.Set.Class(true)
Filter.Set.CompletedThings(true)
Filter.Set.CompletedGroups(true)
Filter.Set.ItemUnbound(true)
Fire("OnStartup")

-- A reagent with an elixir in it (not soulbound), which an Alliance quest asks for. The character is Horde ('nmr')
local function Tooltip()
	local zone = { mapID = 1 }
	local quest = { questID = 1581, nmr = true, collectible = true, sourceParent = zone }
	local elixir = { itemID = 2454, g = { quest } }
	local reagent = { objectID = 1619, g = { elixir } }
	quest.parent, elixir.parent = elixir, reagent
	for _, group in ipairs({ zone, quest, elixir, reagent }) do group.total, group.progress = 0, 0 end
	TopLevelUpdateGroup(reagent, true)
	return quest.visible
end

assert(Tooltip(), "with the setting on, an unbound Item ignores the race of what is inside of it")
assert(Filter.Get.ItemUnbound(), "the setting must still be on after an Update")

-- The player turns the setting off. An Update runs before OnSettingsRefreshed (e.g. a tooltip during the recalculate)
Filter.Set.ItemUnbound()
assert(not Tooltip(), "the setting is off already")
assert(not Filter.Get.ItemUnbound(), "an Update must not turn the setting back on")
Fire("OnSettingsRefreshed")
assert(not Tooltip(), "with the setting off, a quest of the other faction must be hidden")

-- And on again
Filter.Set.ItemUnbound(true)
Fire("OnSettingsRefreshed")
assert(Tooltip(), "the setting works again once it is turned on")

-- A change of the setting while an Update is inside of an unbound Item is what it goes back to
Filter.Set.InsideUnboundItem(true)
Filter.Set.ItemUnbound()
Filter.Set.InsideUnboundItem(true)
Filter.Set.InsideUnboundItem()
assert(not Filter.Get.ItemUnbound(), "leaving an unbound Item must go back to the current setting")

-- What passed inside of an unbound Item is not kept for the same groups outside of it
Filter.Set.ItemUnbound(true)
Filter.WipeCache()
local allianceArea = { nmr = true }
local Recursive = Filter.Filters.CachedRecursiveGroupRequirementsFilter
Filter.Set.InsideUnboundItem(true)
assert(Recursive(allianceArea), "inside of an unbound Item")
Filter.Set.InsideUnboundItem()
assert(not Recursive(allianceArea), "outside of an unbound Item")
print("unbound-item-filter: ok")
