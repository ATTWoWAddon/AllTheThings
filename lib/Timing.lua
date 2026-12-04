-- Timing Lib
-- A switchable stopwatch for ATT's main entry points, to see where time goes during play.
-- Costs one boolean check per entry point while it is off.
--   /run AllTheThings.Timing.Start()		starts (or restarts) a recording
--   /run AllTheThings.Timing.Report()		prints the largest totals so far (pass a number for more rows)
--   /run AllTheThings.Timing.Stop()		stops recording; the totals stay for Report
--   /run AllTheThings.Timing.StartOnNextLoad()	records from the next login or /reload on, to see the startup work
-- Totals overlap: e.g. a Window update which runs from a Callback counts in both.
-- Callbacks are named after the file and line which scheduled them.
local appName, app = ...;

local debugprofilestop, debugstack, GetTime, pairs, table_sort, math_min
	= debugprofilestop, debugstack, GetTime, pairs, table.sort, math.min

local Stats, Counts, StartedAt, StoppedAt = {}, {}, nil, nil
local Timing = { Enabled = false }
app.Timing = Timing

-- Adds one measured run of 'name' which took 'ms' milliseconds
Timing.Add = function(name, ms)
	local stat = Stats[name]
	if not stat then
		stat = { name = name, count = 0, total = 0, max = 0 }
		Stats[name] = stat
	end
	stat.count = stat.count + 1
	stat.total = stat.total + ms
	if ms > stat.max then stat.max = ms end
end
-- Counts one occurrence of 'name' (for things which are only worth counting, like what started a chain of updates)
Timing.Count = function(name)
	Counts[name] = (Counts[name] or 0) + 1
end
-- Callback functions have no names, so each is named after the first place seen scheduling it
local CallbackNames = setmetatable({}, { __mode = "k" })
Timing.NameCallback = function(method)
	if CallbackNames[method] then return end
	local name = "unknown"
	for line in (debugstack(3, 6, 0) or ""):gmatch("[^\n]+") do
		local file, lineNumber = line:match("([^/\\%[%]\"]+%.lua)[%]\"]*:(%d+)")
		if file and file ~= "Callback.lua" and file ~= "Timing.lua" then
			name = file .. ":" .. lineNumber
			break
		end
	end
	CallbackNames[method] = name
end
Timing.GetCallbackName = function(method)
	return CallbackNames[method] or "unknown"
end
local function ApplyEventHook()
	-- lib/EventRegistration picks its OnEvent function from this state
	local toggle = app.events and app.events.__ToggleOnEventFunc
	if toggle then toggle() end
end
Timing.Start = function()
	Stats, Counts = {}, {}
	StartedAt, StoppedAt = GetTime(), nil
	Timing.Enabled = true
	ApplyEventHook()
	app.print("Timing started. '/run AllTheThings.Timing.Report()' shows the totals.")
end
Timing.Stop = function()
	if not Timing.Enabled then return end
	Timing.Enabled = false
	StoppedAt = GetTime()
	ApplyEventHook()
	app.print("Timing stopped.")
end
-- Starts a recording as soon as the addon's saved variables are available on the next load (once)
Timing.StartOnNextLoad = function()
	AllTheThingsSavedVariables.TimingOnNextLoad = true
	app.print("Timing will start on the next login or /reload.")
end
local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, addonName)
	if addonName ~= appName then return end
	self:UnregisterEvent("ADDON_LOADED")
	local saved = AllTheThingsSavedVariables
	if saved and saved.TimingOnNextLoad then
		saved.TimingOnNextLoad = nil
		Timing.Start()
	end
end)
Timing.Report = function(rows)
	if not StartedAt then
		app.print("Timing has not been started: '/run AllTheThings.Timing.Start()'")
		return
	end
	local list = {}
	for _,stat in pairs(Stats) do list[#list + 1] = stat end
	table_sort(list, function(a, b) return a.total > b.total end)
	local seconds = (StoppedAt or GetTime()) - StartedAt
	app.print(("Timing over %.0f s (total ms | runs | average ms | longest ms):"):format(seconds))
	for i=1,math_min(#list, rows or 15) do
		local stat = list[i]
		app.print(("%8.1f | %5d | %6.2f | %6.2f | %s"):format(stat.total, stat.count, stat.total / stat.count, stat.max, stat.name))
	end
	if #list == 0 then app.print("Nothing recorded yet.") end
	local counted = {}
	for name,count in pairs(Counts) do counted[#counted + 1] = { name = name, count = count } end
	if #counted > 0 then
		table_sort(counted, function(a, b) return a.count > b.count end)
		app.print("Counts:")
		for i=1,math_min(#counted, rows or 15) do
			app.print(("%8d | %s"):format(counted[i].count, counted[i].name))
		end
	else
		app.print("Counts: none (no cost updates or direct group updates were started)")
	end
end
