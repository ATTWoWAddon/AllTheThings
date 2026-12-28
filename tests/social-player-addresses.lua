-- Run with lua5.1 tests/social-player-addresses.lua [repository-root].
-- Exercise the social slash command and inbound addon event with native name APIs.
local root = (...) or "."
--- Stand in for unused chat and group APIs, with no return values.
local function noop() end
--- Model WoW’s literal string split, including empty fields in addon messages.
---@param separator string # Nonempty delimiter.
---@param value string
---@return string ... # One return value for each field.
local function split(separator, value)
	local fields, start = {}, 1
	while true do
		local pos = value:find(separator, start, true)
		if not pos then
			fields[#fields + 1] = value:sub(start)
			return unpack(fields)
		end
		fields[#fields + 1] = value:sub(start, pos - 1)
		start = pos + #separator
	end
end

--- Load the production slash command and addon-message handler for the requested client.
---@param build integer # Interface version returned by GetBuildInfo.
---@return fun(command: string) queryTarget # Run /attu for the simulated target.
---@return fun(message: string, sender: string) receive # Deliver an incoming party message.
---@return fun(message: string, channel: string, target?: string) expect # Consume one expected outgoing message.
---@return string[][] sent # Unconsumed messages with payload, channel and optional whisper recipient.
local function fixture(build)
	local forever = build == 16001
	local events, sent = {}, {}
	local app = {
		Version = "Git", Modules = { Color = {} }, CallbackHandlers = {},
		CurrentCharacter = { Quests = { [1] = true } },
		print = noop, AddEventHandler = noop,
		AddEventRegistration = function(event, handler) events[event] = handler end,
	}
	local env = setmetatable({
		SlashCmdList = {},
		GetBuildInfo = function() return "", "", "", build end,
		RegionalUniqueNamesEnabled = forever and function() return true end or nil,
		GetUnitName = function(unit, showServerName)
			if forever then return unit == "player" and "Asha Brightvale" or "Asha Stoneriver" end
			if unit == "player" then return "Asha" end
			return showServerName and "Asha-Other-Realm" or "Asha (*)"
		end,
		GetRealmName = function() return forever and "" or "Moon Guard" end,
		GetNormalizedRealmName = function() return forever and "" or "MoonGuard" end,
		UnitIsPlayer = function(unit) return unit == "target" end,
		UnitInRaid = noop, IsInRaid = noop,
		UnitInParty = function(player) return player == "Asha-Other-Realm" end,
		LE_PARTY_CATEGORY_INSTANCE = 2, LE_PARTY_CATEGORY_HOME = 1,
		IsInGroup = function(category) return category == 1 end,
		C_ChatInfo = { SendAddonMessage = function(prefix, msg, channel, target)
			assert(prefix == "ATTC")
			sent[#sent + 1] = { msg, channel, target }
		end },
	}, { __index = _G })
	for _, path in ipairs({"src/WoW API Wrappers.lua", "src/Modules/Social.lua"}) do
		setfenv(assert(loadfile(root .. "/" .. path)), env)("AllTheThings", app)
	end
	--- Deliver the payload as a party addon message from the supplied player.
	---@param message string
	---@param sender string
	local function receive(message, sender)
		events.CHAT_MSG_ADDON("ATTC", message, "PARTY", sender)
	end
	--- Require exactly one outgoing message and remove it after checking the route.
	---@param msg string
	---@param channel string
	---@param target? string # Whisper recipient. Party messages omit this field.
	local function expect(msg, channel, target)
		assert(#sent == 1, "Expected one outgoing message, got " .. #sent)
		local result = table.remove(sent)
		assert(result[1] == msg, "Unexpected payload " .. result[1])
		assert(result[2] == channel, "Unexpected channel " .. result[2])
		assert(result[3] == target, "Unexpected target " .. tostring(result[3]))
	end
	return env.SlashCmdList.ALLTHETHINGSYOU, receive, expect, sent
end

local query, response = "?\tq\t1", "!\tq\t1\t1"
-- Social.lua calls (separator):split(message) on string literals.
local previousSplit = string.split
string.split = split
local target, receive, expect, sent = fixture(16001)
target("q:1")
expect(query, "WHISPER", "Asha Stoneriver")
receive("to\tAsha Stoneriver\t" .. query, "Asha Stoneriver")
receive("to\tAsha\t" .. query, "Asha Stoneriver")
assert(#sent == 0, "A shared first name must not receive another player's query")
receive("to\tAsha Brightvale\t" .. query, "Asha Stoneriver")
expect(response, "WHISPER", "Asha Stoneriver")
receive(query, "Asha Stone-River")
expect(response, "WHISPER", "Asha Stone-River")
receive("to\tAsha Brightvale-Stone\t" .. query, "Asha Stone-River")
assert(#sent == 0, "A longer native surname must not match a shorter one")
print("PASS Forever whispers and group replies preserve complete regional names")

for _, build in ipairs({30400, 120000}) do
	target, receive, expect, sent = fixture(build)
	target("q:1")
	expect("to\tAsha-Other-Realm\t" .. query, "PARTY")
	receive("to\tAsha-Other-Realm\t" .. query, "Visitor-Elsewhere")
	assert(#sent == 0, "Another realm must not receive a targeted query")
	receive("to\tAsha-MoonGuard\t" .. query, "Visitor-Elsewhere")
	expect(response, "WHISPER", "Visitor-Elsewhere")
	receive(query, "Visitor-MoonGuard")
	expect(response, "WHISPER", "Visitor")
	print("PASS local and cross-realm routing on build " .. build)
end
string.split = previousSplit
