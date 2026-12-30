-- Run from the repository root: lua5.1 tests/window-completion.lua
-- Exercises the completion report (sound and chat message) of src/UI/Window Definitions.lua: an open window which becomes
-- complete is reported once, and again after it went on to other data, but never when it was complete from the start.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local file = assert(io.open(root .. "/src/UI/Window Definitions.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()

-- Returns the source from the first text up to (not including) the second one after it
local function Section(from, to)
	local first = assert(source:find(from, 1, true), from .. " not found")
	return source:sub(first, assert(source:find(to, first, true), to .. " not found") - 1)
end

local sounds, messages, reporting, onCollected = 0, {}, true, nil
local app = {
	L = {},
	Windows = {},
	Audio = { PlayCompleteSound = function() sounds = sounds + 1 end },
	Settings = { GetTooltipSetting = function(_, key) return key == "Report:CompletedCategories" and reporting end },
	IsComplete = function(o) return (o.total or 0) == 0 or o.total == o.progress end,
	print = function(text) messages[#messages + 1] = text end,
	AddEventHandler = function(event, func) if event == "OnThingCollected" then onCollected = func end end,
	-- the check runs right away instead of 2 seconds later
	CallbackHandlers = { DelayedCallback = function(func) func() end },
}
local Track = assert(loadstring("local app = ...\n"
	.. Section("local function TrackCompletion(", "local function ExpandGroupsRecursively(")
	.. Section("local function CheckOpenWindowsForCompletion()", "local DefaultEventHandlers")
	.. "\nreturn TrackCompletion"))(app)

local shown = true
local window = { Suffix = "MiniList", AllowCompleteSound = true, IsVisible = function() return shown end }
app.Windows.MiniList = window
-- Gives the window data and Updates it; collects something, with the progress it leads to
local function show(data) window.data = data Track(window, data) end
local function collect(progress)
	window.data.progress = progress
	Track(window, window.data)
	onCollected()
end

local onyxia = { text = "Onyxia's Lair", total = 2, progress = 0 }
show(onyxia)
collect(1)
check(sounds == 0, "an incomplete window isn't reported")
collect(2)
check(sounds == 1 and messages[1] == "Onyxia's Lair is now complete!", "the last Thing is reported")
onCollected()
check(sounds == 1, "only once")

show({ text = "Karazhan", total = 5, progress = 5 })
onCollected()
check(sounds == 1, "data which was complete from the start isn't reported")
show({ text = "Durotar", total = 3, progress = 2 })
collect(3)
check(sounds == 2 and messages[2] == "Durotar is now complete!", "the next zone is reported too")
show(onyxia)
onCollected()
check(sounds == 2, "going back to a completed zone isn't reported")

show({ text = "Empty" })
onCollected()
check(sounds == 2, "a window without Things isn't reported")
local filled = window.data
filled.total, filled.progress = 4, 4
Track(window, filled)
onCollected()
check(sounds == 2, "nor when it turns out to be complete once it is filled")
filled.total = 5
collect(4)
collect(5)
check(sounds == 3, "but it is when it was incomplete in between")

reporting = false
show({ text = "Tanaris", total = 1, progress = 0 })
collect(1)
check(sounds == 4 and #messages == 3, "without the setting only the sound is played")
reporting, shown = true, false
show({ text = "Silithus", total = 1, progress = 0 })
collect(1)
check(sounds == 4, "a hidden window isn't reported")

print(("window-completion: %d checks passed"):format(total))
