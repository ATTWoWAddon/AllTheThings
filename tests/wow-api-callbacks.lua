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
do
	local secret = setmetatable({}, {__index = function() error("secret record") end})
	templates.GenerateOnTooltipSpellOnCooldown(55208)
	templates.GenerateOnTooltipSpellCooldownRemaining(18560)
	for _, modern in ipairs({true, false}) do
		local info, known, lastSpell
		local function cooldown(spell)
			lastSpell = spell
			if modern then return info end
			if info then return info.startTime, info.duration, info.isEnabled, 1 end
		end
		local env = {
			C_Spell = {GetSpellCooldown = modern and cooldown or nil, GetSpellName = function() return "Mooncloth" end},
			GetSpellCooldown = modern and rejectLegacy or cooldown,
			issecretvalue = function(value) return value == secret end,
			GetTime = function() return 100 end,
			SecondsToTime = function(seconds) return seconds .. "s" end,
		}
		local app = client(modern and 120107 or 11509, env)
		app.CurrentCharacter = {Spells = {}}
		app.IsSpellKnownHelper = function() return known end
		-- Only the selected wrappers may read WoW APIs from exported code.
		env.GetSpellCooldown, env.SecondsToTime = rejectLegacy, rejectLegacy
		env.C_Spell = {GetSpellCooldown = rejectLegacy}
		local function tooltip(key, id)
			local lines = {}
			lastSpell = nil
			callback(exports.OnTooltipDB[key], env)({name = "Titansteel", spellID = id}, lines)
			assert(lastSpell == (known and id or nil))
			return lines[1]
		end
		local function remaining() return tooltip("SpellCooldownRemaining_18560", 18560) end
		assert(not remaining())
		known = true
		assert(remaining().right == "Ready")
		if modern then
			info = {duration = 0}
			assert(app.WOWAPI.GetSpellCooldown(18560) == 0)
		end
		info = {startTime = 0, duration = 0}
		assert(remaining().right == "Ready")
		info = {startTime = 90, duration = 75}
		assert(remaining().right == "65s")
		if not modern then assert(select(4, app.WOWAPI.GetSpellCooldown(18560)) == 1) end
		info.duration = 5
		assert(remaining().right == "Ready")
		info.duration = secret
		assert(not remaining())
		for _, key in ipairs({"IsSpellOnCooldown_55208", "IsSpellOnCooldown"}) do
			info = {startTime = 0, duration = 0}
			assert(tooltip(key, 55208).left:find("is available", 1, true))
			info = {startTime = 100, duration = 5, isEnabled = 0}
			if modern then info.isEnabled = false end
			assert(tooltip(key, 55208).left:find("is unavailable", 1, true))
			assert(not remaining(), "on-hold cooldown has no countdown")
			info = {startTime = secret, duration = 10}
			assert(not tooltip(key, 55208) and not remaining())
			if modern then
				info = secret
				assert(not tooltip(key, 55208) and not remaining())
			end
		end
	end
end
print("PASS WoW API callbacks, time formatting and cooldowns")
