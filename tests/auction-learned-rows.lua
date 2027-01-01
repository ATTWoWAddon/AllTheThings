-- Run from the repository root: lua5.1 tests/auction-learned-rows.lua
-- Checks that the Auctions window updates its list the next time it is shown, after something was collected or removed
-- while it was hidden (e.g. auctions learned at the mailbox): only visible windows are updated at that moment.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local file = assert(io.open(root .. "/src/UI/Windows/Auctions.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("\t\tlocal function UpdateOnNextShow()\n", 1, true))
local last = assert(source:find("\t\t-- Closing the Auction House before the scan data arrives", first, true))

local visible = true
local events = {}
local window = {
	IsVisible = function() return visible end,
	AddEventHandler = function(self, event, handler) events[event] = function(...) handler(self, ...) end end,
}
assert(loadstring("local self = ...\n" .. source:sub(first, last - 1)))(window)

for _,event in ipairs({ "OnThingCollected", "OnThingRemoved" }) do
	visible, window.HasPendingUpdate = true, nil
	events[event]()
	check(window.HasPendingUpdate == nil, event .. ": a visible window is updated directly")
	visible = false
	events[event]()
	check(window.HasPendingUpdate == true, event .. ": a hidden window updates when it is shown")
	-- a later change while visible doesn't drop an update which is still due
	visible = true
	events[event]()
	check(window.HasPendingUpdate == true, event .. ": the pending update is kept")
end
print(("auction-learned-rows: %d checks passed"):format(total))
