-- Timing Lib
-- A switchable stopwatch for ATT's main entry points, to see where time goes during play.
-- Costs one boolean check per entry point while it is off.
--   /att timing start			starts (or restarts) a recording
--   /att timing report			prints the largest totals so far (add a number for more rows)
--   /att timing report 15 memory	the same, sorted by memory allocated instead of time
--   /att timing report 30 refresh	only the rows with that text in their name (any other word is such a text)
--   /att timing stop			stops recording; the totals stay for report
--   /att timing reload			reloads the UI and records from the start of loading
-- The same from code: AllTheThings.Timing.Start(), .Report(rows, "memory"), .Stop(), .StartOnNextLoad()
-- Totals overlap: e.g. a Window update which runs from a Callback counts in both.
-- Callbacks and runner steps are named after the file and line which scheduled them.
-- Event handlers are named 'Event #n': the n-th handler registered for that event, in load order.
-- Memory is the growth of the Lua heap while an entry point ran. The collector also runs meanwhile,
-- so it is a lower bound; a run in which the heap shrank counts as 0 kB.
local appName, app = ...;

local debugprofilestop, debugstack, GetTime, pairs, table_sort, math_min, collectgarbage, setmetatable
	= debugprofilestop, debugstack, GetTime, pairs, table.sort, math.min, collectgarbage, setmetatable
local GetBuildInfo, tostring = GetBuildInfo, tostring

local Stats, Counts, StartedAt, StoppedAt = {}, {}, nil, nil
-- What the last Report showed, to tell when a later one has nothing new
local ReportedStartedAt, ReportedRuns
local Timing = { Enabled = false }
app.Timing = Timing

-- Adds one measured run of 'name' which took 'ms' milliseconds
Timing.Add = function(name, ms)
	local stat = Stats[name]
	if not stat then
		stat = { name = name, count = 0, total = 0, max = 0, kb = 0 }
		Stats[name] = stat
	end
	stat.count = stat.count + 1
	stat.total = stat.total + ms
	if ms > stat.max then stat.max = ms end
end
-- Begin/End measure one run of an entry point: time and memory allocated
-- Runs can be nested, and a run which errors never reaches End, so End looks its own start up in the stack
local StackTime, StackMemory, Depth = {}, {}, 0
Timing.Begin = function()
	if Depth >= 50 then Depth = 0 end
	Depth = Depth + 1
	local started = debugprofilestop()
	StackTime[Depth] = started
	StackMemory[Depth] = collectgarbage("count")
	return started
end
Timing.End = function(name, started)
	local ms = debugprofilestop() - started
	local memory = collectgarbage("count")
	Timing.Add(name, ms)
	for i=Depth,1,-1 do
		if StackTime[i] == started then
			Depth = i - 1
			local kb = memory - StackMemory[i]
			if kb > 0 then
				local stat = Stats[name]
				stat.kb = stat.kb + kb
			end
			return
		end
	end
end
-- Counts one occurrence of 'name' (for things which are only worth counting, like what started a chain of updates)
Timing.Count = function(name)
	Counts[name] = (Counts[name] or 0) + 1
end
-- Callback functions have no names, so each is named after the first place seen scheduling it
local CallbackNames = setmetatable({}, { __mode = "k" })
Timing.NameCallback = function(method)
	if CallbackNames[method] then return end
	local stack = debugstack(3, 6, 0)
	-- (the game keeps the stack secret while ATT runs restricted, e.g. in combat: such a Callback is named the next
	-- time it is scheduled)
	if not stack or app.WOWAPI.issecretvalue(stack) then return end
	local name = "unknown"
	for line in stack:gmatch("[^\n]+") do
		local file, lineNumber = line:match("([^/\\%[%]\"]+%.lua)[%]\"]*:(%d+)")
		if file and file ~= "Callback.lua" and file ~= "Timing.lua" and file ~= "Runner.lua" then
			name = file .. ":" .. lineNumber
			break
		end
	end
	CallbackNames[method] = name
end
Timing.GetCallbackName = function(method)
	return CallbackNames[method] or "unknown"
end
-- Gives a function a known name, unless it already has one
Timing.SetCallbackName = function(method, name)
	if not CallbackNames[method] then CallbackNames[method] = name end
end
-- Handlers have no names either. Their number alone (the n-th of the event) says little: it differs between the
-- versions of the game, and changes when a handler is removed. So where each was registered is noted as well.
-- This is done for every handler while the addon loads, recording or not, so it only keeps what debugstack gives
-- and leaves finding the file in it for when a name is asked for.
local HandlerStacks = setmetatable({}, { __mode = "k" })
Timing.NoteHandlerSource = function(handler)
	-- (3: whoever called app.AddEventHandler. A few frames, since some register through a function of their own)
	local stack = debugstack(3, 3, 0)
	if stack and not app.WOWAPI.issecretvalue(stack) then HandlerStacks[handler] = stack end
end
local function GetHandlerSource(handler)
	local stack = handler and HandlerStacks[handler]
	if not stack then return end
	for line in stack:gmatch("[^\n]+") do
		local file, lineNumber = line:match("([^/\\%[%]\"]+%.lua)[%]\"]*:(%d+)")
		if file and file ~= "Events.lua" and file ~= "Timing.lua" then
			return file .. ":" .. lineNumber
		end
	end
end
-- The row names are cached, so that a step which runs thousands of times builds its name once
local HandlerNames = setmetatable({}, { __index = function(t, eventName)
	local names = setmetatable({}, { __mode = "k" })
	t[eventName] = names
	return names
end })
Timing.GetHandlerName = function(eventName, i, handler)
	local names = HandlerNames[eventName]
	local key = handler or i
	local name = names[key]
	if not name then
		local source = GetHandlerSource(handler)
		name = "handler: " .. eventName .. " #" .. i .. (source and (" (" .. source .. ")") or "")
		names[key] = name
	end
	return name
end
local StepNames = setmetatable({}, { __index = function(t, runnerName)
	local names = setmetatable({}, { __mode = "k", __index = function(names, method)
		local name = "runner step: " .. runnerName .. " > " .. (CallbackNames[method] or "unknown")
		names[method] = name
		return name
	end })
	t[runnerName] = names
	return names
end })
Timing.GetStepName = function(runnerName, method)
	return StepNames[runnerName][method]
end
local function ApplyEventHook()
	-- lib/EventRegistration picks its OnEvent function from this state
	local toggle = app.events and app.events.__ToggleOnEventFunc
	if toggle then toggle() end
end
Timing.Start = function()
	Stats, Counts, Depth = {}, {}, 0
	StartedAt, StoppedAt = GetTime(), nil
	Timing.Enabled = true
	ApplyEventHook()
	app.print("Timing started. '/att timing report' shows the totals.")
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
Timing.Report = function(rows, sortBy, filter)
	if not StartedAt then
		app.print("Timing has not been started: '/att timing start'")
		return
	end
	local list = {}
	for _,stat in pairs(Stats) do list[#list + 1] = stat end
	if sortBy == "memory" then
		table_sort(list, function(a, b) return a.kb > b.kb end)
	else
		table_sort(list, function(a, b) return a.total > b.total end)
	end
	local now = GetTime()
	local seconds = (StoppedAt or now) - StartedAt
	local runs = 0
	for i=1,#list do runs = runs + list[i].count end
	-- Says which version and game client the numbers are from, so that reports can be compared
	local version, build = GetBuildInfo()
	app.print(("Timing: ATT %s | WoW %s (%s)"):format(tostring(app.Version), tostring(version), tostring(build)))
	if StoppedAt then
		app.print(("This recording was stopped %.0f s ago: nothing was recorded since. '/att timing start' starts a new one."):format(now - StoppedAt))
	elseif ReportedStartedAt == StartedAt and ReportedRuns == runs then
		app.print("Nothing new was recorded since the last report.")
	end
	ReportedStartedAt, ReportedRuns = StartedAt, runs
	-- Only the rows whose name has the given text in it, for what the largest ones leave no room for
	-- (the chat only keeps so many lines)
	if filter and filter ~= "" then
		filter = filter:lower()
		local matching = {}
		for i=1,#list do
			if list[i].name:lower():find(filter, 1, true) then matching[#matching + 1] = list[i] end
		end
		list = matching
		app.print(("Timing over %.0f s, rows with '%s' (total ms | runs | average ms | longest ms | kB allocated):"):format(seconds, filter))
		for i=1,math_min(#list, rows or 15) do
			local stat = list[i]
			app.print(("%8.1f | %5d | %6.2f | %6.2f | %8.1f | %s"):format(stat.total, stat.count, stat.total / stat.count, stat.max, stat.kb, stat.name))
		end
		if #list == 0 then app.print("No rows with that in their name.") end
		return
	end
	app.print(("Timing over %.0f s (total ms | runs | average ms | longest ms | kB allocated):"):format(seconds))
	for i=1,math_min(#list, rows or 15) do
		local stat = list[i]
		app.print(("%8.1f | %5d | %6.2f | %6.2f | %8.1f | %s"):format(stat.total, stat.count, stat.total / stat.count, stat.max, stat.kb, stat.name))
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
