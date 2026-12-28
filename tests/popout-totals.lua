-- Popout totals: the "Show Total Cost & Reagents" setting (Popout:Totals).
-- Runs the helpers from src/Modules/Costs.lua on a header, and checks that both headers use them.
-- Expected: with the setting on the header is updated normally; with it off the header is hidden and nothing is scanned.
-- Usage: lua5.1 tests/popout-totals.lua <repository root>
local root = arg and arg[1] or "."

local function ReadFile(path)
	local file = assert(io.open(root .. "/" .. path, "rb"))
	local text = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return text
end
local costs, reagents = ReadFile("src/Modules/Costs.lua"), ReadFile("src/Modules/Reagent.lua")

-- Load only the two helpers, with a settings stub
local first = assert(costs:find("local function ShowPopoutTotals", 1, true), "ShowPopoutTotals not found")
local last = assert(costs:find("\nlocal RefreshCollectorHooked", first, true), "end of the helpers not found")
local enabled = true
local app = { Settings = { GetTooltipSetting = function(_, key)
	assert(key == "Popout:Totals", "unexpected setting " .. tostring(key))
	return enabled
end } }
local api = {}
assert(loadstring("local app, api = ...\n" .. costs:sub(first, last)))(app, api)

-- On: not handled here, so the header keeps the visibility rules of any other group
local header = { visible = true }
assert(not api.UpdateTotalsHeader(header), "the header must be updated normally while the setting is on")
assert(header.visible == true, "the setting must not hide the header while it is on")

-- Off: hidden, and handled (nothing else may show it again)
enabled = false
assert(api.UpdateTotalsHeader(header) == true, "a hidden header must be handled")
assert(header.visible == false, "the header must be hidden while the setting is off")
assert(not api.ShowPopoutTotals(), "nothing may be scanned while the setting is off")

-- Both headers follow the setting, and both scans check it
assert(costs:find("OnUpdate = api.UpdateTotalsHeader", 1, true), "Total Cost must follow the setting")
assert(reagents:find("OnUpdate = app.Modules.Costs.UpdateTotalsHeader", 1, true), "Total Reagents must follow the setting")
assert(costs:find("window.__RefreshCostCollector and ShowPopoutTotals()", 1, true), "the cost scan must check the setting")
assert(reagents:find("window.__RefreshReagentCollector and app.Modules.Costs.ShowPopoutTotals()", 1, true), "the reagent scan must check the setting")

-- Shown unless a player turns it off
assert(ReadFile("src/Settings/Settings.lua"):find('["Popout:Totals"] = true', 1, true), "the setting must be on by default")
print("popout-totals: ok")
