-- Run from the repository root: lua5.1 tests/cost-heirloom-tokens.lua
-- Checks 'CheckCollectible' (src/Modules/Costs.lua) for the upgrade tokens of Heirlooms: a token is only needed when the
-- upgrades are collected, not because a Heirloom inside of it isn't owned. The Heirloom in a token is a wrapper, which
-- uses every field it doesn't have itself of the Heirloom which it wraps, also the unlock which that contains.
-- Runs the real code of CheckCollectible, with made up Things, and a made up Fill which adds what a test gives it.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local file = assert(io.open(root .. "/src/Modules/Costs.lua", "rb"))
local text = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(text:find("local GroupFilledWithMissingCollectibles = {}", 1, true))
local last = assert(text:find("local ItemUnboundSetting, Filters_ItemUnbound", first, true))

local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

-- What the Fill adds to the Thing with this hash
local fills = {}
local app = {}
local CheckCollectible = setfenv(assert(loadstring(text:sub(first, last - 1) .. "\nreturn CheckCollectible")), setmetatable({
	app = app,
	math_min = math.min,
	CostLinkedFillOptions = {},
	IsAvailable = function() return true end,
	GetRecursiveFilterRequirement = function() return 1 end,
	GetRawField = function() end,
	GetItemCount = function() return 0 end,
	-- (like the real one with 'rootOnly': the same fields and metatable, without the content)
	CreateObject = function(t)
		local clone = {}
		for k,v in pairs(t) do clone[k] = v end
		clone.g = nil
		return setmetatable(clone, getmetatable(t))
	end,
	FillGroups = function(clone)
		clone.__FillGroups = true
		for _,o in ipairs(fills[clone.hash] or {}) do
			if not clone.g then clone.g = {} end
			clone.g[#clone.g + 1] = o
		end
	end,
}, { __index = _G }))()

-- A token with one Heirloom, which has one upgrade level
local id = 0
local function createToken(owned, upgradesCollected, level)
	id = id + 1
	local heirloom = { hash = "heirloom" .. id, g = { { hash = "unlock" .. id, collectible = true, collected = owned } } }
	local wrapper = setmetatable({ collectible = false, g = {
		{ hash = "level" .. id, collectible = upgradesCollected, collected = level },
	} }, { __index = heirloom })
	return { hash = "token" .. id, g = { wrapper } }, heirloom
end
check(not CheckCollectible(createToken(false, false, false)), "an unowned Heirloom needs no upgrade token without upgrades")
check(not CheckCollectible(createToken(true, false, false)), "an owned Heirloom needs no upgrade token without upgrades")
check(CheckCollectible(createToken(false, true, false)) == 1, "a missing upgrade needs its token")
check(not CheckCollectible(createToken(true, true, true)), "a finished upgrade needs no token")

-- The Heirloom itself is still collected, and what is filled into a Thing still counts
local _, heirloom = createToken(false, false, false)
check(CheckCollectible(heirloom) == 1, "an unowned Heirloom is collected")
local token, owned = createToken(true, false, false)
fills[owned.hash] = { { hash = "filled", collectible = true } }
check(CheckCollectible(token) == 1, "what is filled into a Heirloom is collected")
check(#owned.g == 1, "a Fill doesn't change the content of the Heirloom which is wrapped")

print(("cost-heirloom-tokens: %d checks passed"):format(total))
