-- Run with Lua 5.1 from the repository root: lua tests/wow-api-wrappers.lua
-- These fixtures exercise ATT's actual wrapper module. They verify API
-- selection and data adaptation, not API availability inside a WoW client.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function equal(actual, expected, message)
	assert(actual == expected, (message or "value") .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
	total = total + 1
end
local function initialize(globals, interface, app)
	local env = setmetatable(globals or {}, {__index = _G})
	env._G = env
	env.GetBuildInfo = function() return "fixture", "fixture", "fixture", interface or 120105 end
	app = app or {print = function() end}
	local chunk = assert(loadfile(root .. "/src/WoW API Wrappers.lua"))
	setfenv(chunk, env)
	chunk("AllTheThings", app)
	return app.WOWAPI, env
end
local function rejectLegacy() error("Deprecated fallback was selected despite a modern API") end
local function section(path, first, after)
	local file = assert(io.open(root .. "/" .. path, "r"))
	local source = file:read("*a")
	file:close()
	local start = assert(source:find(first, 1, true), first)
	local stop = assert(source:find(after, start, true), after)
	return source:sub(start, stop - 1)
end
local sentinel = {}
do
	-- The TOC loads the wrappers before ATT's print helper.
	local api = initialize({C_BattleNet = {SendGameData = true}}, 11509, {})
	equal(api.SendGameData, false, "optional APIs require callable candidates")
	local ok, problem = pcall(function() return api.GetAddOnMetadata end)
	equal(ok, false, "missing required API")
	assert(problem:find("API GetAddOnMetadata not available!", 1, true))
	local warnings = {}
	initialize({}, 11509, {print = function(_, key) warnings[key] = true end})
	equal(warnings.SendGameData, nil, "optional bindings stay quiet")
	equal(warnings.GetAddOnMetadata, true, "missing required bindings warn when possible")
end
do
	local modernCalls = {}
	local api = initialize({
		C_AddOns = {GetAddOnMetadata = function(addon, key) modernCalls.metadata = {addon, key}; return "1.2.3" end},
		GetAddOnMetadata = rejectLegacy,
	})
	equal(api.GetAddOnMetadata("ATT", "Version"), "1.2.3")
	equal(modernCalls.metadata[1], "ATT")
	equal(modernCalls.metadata[2], "Version")
end

do
	local modernCalls = {}
	local api = initialize({
		C_BattleNet = {SendGameData = function(account, prefix, message) modernCalls.bnet = {account, prefix, message}; return true end},
		BNSendGameData = rejectLegacy,
	})
	equal(api.SendGameData(42, "ATT", "payload"), true)
	equal(modernCalls.bnet[1], 42)
	equal(modernCalls.bnet[3], "payload")
	equal(initialize({}).SendGameData, false, "missing transport remains unavailable")
end

do
	local modernCalls = {}
	local api = initialize({
		ChatFrameUtil = {InsertLink = function(link) modernCalls.link = link; return true end},
		ChatEdit_InsertLink = rejectLegacy,
	})
	equal(api.InsertChatLink("item:1"), true)
	equal(modernCalls.link, "item:1")
	equal(initialize({}).InsertChatLink, false, "missing chat insertion remains unavailable")
end

do
	local api = initialize({
		C_MerchantFrame = {GetItemInfo = function(index) equal(index, 3); return sentinel end},
		GetMerchantItemInfo = rejectLegacy,
	})
	equal(api.GetMerchantItemInfo(3), sentinel, "modern merchant result identity")
	-- The legacy branch normalizes native Classic merchant tuples.
	local legacy = initialize({
		GetMerchantItemInfo = function(index)
			equal(index, 2)
			return "Item", 10, 250, 5, -1, true, false, true
		end,
	}, 11509)
	local item = legacy.GetMerchantItemInfo(2)
	equal(item.price, 250)
	equal(item.stackCount, 5)
	equal(item.numAvailable, -1)
	equal(item.isUsable, false)
	equal(item.hasExtendedCost, true)
end

do
	local modernInfo = function() return 123 end
	local modern = initialize({C_SpecializationInfo = {GetSpecializationInfo = modernInfo}, GetSpecializationInfo = rejectLegacy})
	equal(modern.GetSpecializationInfo, modernInfo)
	local nativeInfo = function() return 321 end
	equal(initialize({GetSpecializationInfo = nativeInfo}, 50504).GetSpecializationInfo, nativeInfo)
	equal(initialize({}).GetSpecializationInfo, false, "missing specialization data remains unavailable")
end
do
	local path = "src/UI/Windows/Account Management.lua"
	local played = section(path, "local suppressTimePlayed", "-- Module locals")
	for _, mode in ipairs({"modern", "legacy", "missing"}) do
		local globals = {ChatFrameUtil = {}}
		local owner = mode == "modern" and globals.ChatFrameUtil or globals
		local key = mode == "modern" and "DisplayTimePlayed" or "ChatFrame_DisplayTimePlayed"
		if mode ~= "missing" then owner[key] = rejectLegacy end
		if mode == "modern" then globals.ChatFrame_DisplayTimePlayed = rejectLegacy end
		local api, env = initialize(globals)
		local startup, requestCount, displayCount = nil, 0, 0
		local app = {WOWAPI = api, RegisterFuncEvent = function() end}
		function app.AddEventHandler(_, handler) startup = handler end
		function env.time() return 10000 end
		function env.RequestTimePlayed() requestCount = requestCount + 1 end
		-- A second addon can wrap chat between API selection and startup.
		if mode ~= "missing" then
			owner[key] = function(...)
				displayCount = displayCount + 1
				return ...
			end
		end
		setfenv(assert(loadstring("local app = ...\n" .. played, "@" .. path)), env)(app)
		startup({}, {}, {})
		equal(requestCount, 1)
		if mode == "missing" then
			equal(owner[key], nil, "no synthetic chat global")
		else
			owner[key]("frame", 7, 3)
			equal(displayCount, 0, "hide ATT's request")
			local frame, amount, _, last = owner[key]("frame", 12, nil, 4)
			equal(displayCount, 1, "show the next manual request")
			equal(frame, "frame")
			equal(amount, 12)
			equal(last, 4)
		end
	end
end
do
	local path = "src/Settings/Pages/Features - Commands.lua"
	local code = section(path, "local OpenChat =", "local ROW_GAP")
		.. section(path, 'row:SetScript("OnClick"', "row.OnTooltip")
	for _, mode in ipairs({"modern", "legacy", "missing"}) do
		local text, click
		local function open(command) text = command end
		local api = initialize({
			ChatFrameUtil = {OpenChat = mode == "modern" and open or nil},
			ChatFrame_OpenChat = mode == "modern" and rejectLegacy or mode == "legacy" and open or nil,
		})
		local row = {SetScript = function(_, _, handler) click = handler end}
		local env = {row = row, entry = {command = "/att"}, app = {WOWAPI = api}}
		setfenv(assert(loadstring(code, "@" .. path)), env)()
		equal(text, nil, "opening the page does not execute a command")
		click()
		equal(text, mode ~= "missing" and "/att " or nil, mode .. " command prompt")
	end
end
do
	local calls = 0
	local settings = {
		RegisterCanvasLayoutCategory = function(frame, name)
			equal(frame, sentinel)
			equal(name, "AllTheThings")
			return "category", "layout"
		end,
		RegisterAddOnCategory = function(...)
			equal(select("#", ...), 1, "only register the category")
			equal(..., "category")
			calls = calls + 1
		end,
	}
	for _, client in ipairs({settings, {RegisterCanvasLayoutCategory = rejectLegacy}, false}) do
		local api = initialize({Settings = client, InterfaceOptions_AddCategory = rejectLegacy})
		api.RegisterOptionsCategory(sentinel, "AllTheThings")
	end
	equal(calls, 1, "register once when both Settings methods exist")
end
print("WoW API wrapper tests passed: " .. total .. " assertions")
