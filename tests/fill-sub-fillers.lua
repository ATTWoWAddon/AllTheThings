-- Run with Lua 5.1 from the repository root: lua tests/fill-sub-fillers.lua
-- Verifies Sub-Fillers in src/Modules/Fill.lua: they are listed right after their parent Filler, and they only fill in
-- a scope where both they and their parent Filler are enabled.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Anything the file touches that the test doesn't care about resolves to a callable no-op
local stub
stub = setmetatable({}, { __index = function() return stub end, __call = function() end })
setmetatable(_G, { __index = function() return stub end })
tinsert, tremove = table.insert, table.remove
function string:split(text)
	local a, b = text:match("^([^" .. self .. "]*)" .. self .. "(.*)$")
	return a, b
end

local handlers, active = {}, {}
local values = {}
local app = setmetatable({
	Modules = {},
	AddEventHandler = function(event, func)
		handlers[event] = handlers[event] or {}
		table.insert(handlers[event], func)
	end,
	HandleEvent = function(event, scope, name)
		if event == "Fill.OnActivateFiller" then active[scope .. ":" .. name] = true
		elseif event == "Fill.OnDeactivateFiller" then active[scope .. ":" .. name] = false end
	end,
	ArrayAppend = function(t, ...)
		for _,a in ipairs({...}) do for i=1,#a do t[#t + 1] = a[i] end end
		return t
	end,
	wipearray = function(t) for i=#t,1,-1 do t[i] = nil end end,
	Settings = {
		GetValue = function(self, container, key)
			local value = values[key]
			if value == nil then return true end
			return value
		end,
	},
}, { __index = function() return stub end })

local chunk = assert(loadfile(root .. "/src/Modules/Fill.lua"))
chunk("AllTheThings", app)
local Fill = app.Modules.Fill
local function noop() end
Fill.AddFiller("SYMLINK", noop)
Fill.AddFiller("GATHERING_NODES", noop, { SettingsParent = "SYMLINK" })
Fill.AddFiller("NPC", noop)
for _,func in ipairs(handlers.OnStartup) do func() end

local count = 0
local function check(condition, message)
	assert(condition, message)
	count = count + 1
end
local row, position = Fill.Settings.Row, {}
for i=1,#row do position[row[i]] = i end
check(position.GATHERING_NODES == position.SYMLINK + 1, "a Sub-Filler is listed right after its parent Filler")
check(#row == 5, "every Filler has one row, plus the header row")
check(active["LIST:GATHERING_NODES"], "a Sub-Filler is active when it and its parent are enabled")

local function set(key, value)
	values[key] = value
	for _,func in ipairs(handlers["Settings.OnSet"]) do func("Fillers", key, value) end
end
set("LIST:SYMLINK", false)
check(active["LIST:GATHERING_NODES"] == false, "turning the parent Filler off turns its Sub-Filler off")
check(active["TOOLTIP:GATHERING_NODES"], "other scopes are not affected")
set("LIST:GATHERING_NODES", true)
check(active["LIST:GATHERING_NODES"] == false, "a Sub-Filler stays off while its parent Filler is off")
set("LIST:SYMLINK", true)
check(active["LIST:GATHERING_NODES"], "turning the parent Filler back on restores its Sub-Filler")
set("TOOLTIP:GATHERING_NODES", false)
check(active["TOOLTIP:GATHERING_NODES"] == false and active["TOOLTIP:SYMLINK"], "a Sub-Filler can be turned off alone")
print("fill-sub-fillers: " .. count .. " assertions passed")
