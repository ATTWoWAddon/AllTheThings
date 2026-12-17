-- Run with lua5.1 tests/wow-api-callbacks.lua from the repository root.
assert(_VERSION == "Lua 5.1")
local root = arg[1] or "."
local function read(path)
	local file = assert(io.open(root .. "/" .. path, "r"))
	local source = file:read("*a")
	file:close()
	return source
end
local function compile(source, name, env)
	return setfenv(assert(loadstring(source, "@" .. name)), env)
end
local function client(build, env)
	setmetatable(env, {__index = _G})
	env._G = env
	env.GetBuildInfo = function() return nil, nil, nil, build end
	local app = {}
	local path = "src/WoW API Wrappers.lua"
	compile(read(path), path, env)("AllTheThings", app)
	env._ = app
	return app
end
local function rejectLegacy() error("Unexpected legacy API") end

-- Load the actual generators. The two parser constants are only interpolated
-- into unrelated reputation tooltips, which these tests never execute.
local parser = setmetatable({ExportDB = {OnInitDB = {}}, HONORED = 9000, TBC_PHASE_FOUR = 4}, {__index = _G})
local path = ".contrib/.db/shared/lib/Functions/Function Templates.lua"
compile(read(path), path, parser)()
local templates, exports = parser.FUNCTION_TEMPLATES, parser.ExportDB
local function callback(source, env)
	-- A leading tilde tells the parser that the string contains executable Lua.
	return compile("return " .. source:gsub("^~", ""), "exported callback", env)()
end

do
	local initialized = 0
	local env = {
		SecondsToTime = rejectLegacy,
		SecondsFormatter = {Abbreviation = {Truncate = 2}},
		SecondsFormatterMixin = {
			Init = function(_, threshold, abbreviation)
				assert(threshold == 0 and abbreviation == 2)
				initialized = initialized + 1
			end,
			Format = function(_, seconds) return seconds .. " sec" end,
		},
		CreateFromMixins = function(mixin) return setmetatable({}, {__index = mixin}) end,
		BONUS_OBJECTIVE_TIME_LEFT = "Time left %s",
		Colorize = function(label, color) return label .. color end,
	}
	local app = client(120107, env)
	local format = app.WOWAPI.SecondsToTime
	assert(format(0.8) == "" and format(-1) == "" and format(61.9) == "61 sec")
	local file = "src/Modules/Color.lua"
	local color = read(file)
	app.Colors = {TimeUnder30Min = "!", TimeUnder2Hr = "*", Time = "."}
	local binding = assert(color:match("local SecondsToTime = [^\n]+"))
	local remaining = assert(color:match("app%.GetColoredTimeRemaining = function.+"))
	compile("local app = ...\n" .. binding .. "\n" .. remaining, file, env)(app)
	assert(app.GetColoredTimeRemaining(29.8) == "Time left 29 sec!")
	assert(app.GetColoredTimeRemaining(30) == "Time left 30 sec*")
	assert(app.GetColoredTimeRemaining(120) == "Time left 120 sec.")
	assert(app.GetColoredTimeRemaining(0) == nil and initialized == 1)
	local legacy = client(11509, {SecondsFormatterMixin = {}, SecondsToTime = tostring})
	assert(legacy.WOWAPI.SecondsToTime(5) == "5")
end
print("PASS WoW API callbacks and time formatting")
