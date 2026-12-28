-- Run with lua5.1 tests/player-name-consumers.lua [repository-root].
local root = (...) or "."
local characterFile = assert(io.open(root .. "/src/Classes/CharacterClass.lua"))
local partitionLabel = assert(characterFile:read("*a"):match("(function app%.GetCharacterPartitionLabel.-\nend)"))
characterFile:close()
local loadPartitionLabel = assert(loadstring("local app = ...\n" .. partitionLabel))
--- Stand in for WoW services that only register UI callbacks in this fixture.
local function noop() end
--- Exercise title, tooltip preview, master looter and auction-owner handling for the same player.
---@param regional boolean # Use the Forever player’s full name and grouping rules.
---@param realm string # Realm reported by the client, including the empty Forever realm.
---@param faction boolean # Enable faction grouping alongside realm grouping in the preview.
---@param expectedPreview string # Expected tooltip lines after the preview item, joined with "|".
---@param ruleset? string # Saved ruleset of the Forever character.
---@param showRegion? boolean # Include the saved region in the preview heading.
local function check(regional, realm, faction, expectedPreview, ruleset, showRegion)
	local player = regional and "Asha Brightvale" or "Asha"
	local env = setmetatable({
		GetUnitName = function(unit) assert(unit == "player"); return player end,
		UnitName = function() return "Asha", regional and "Brightvale" or nil end,
		GetRealmName = function() return realm end,
		UnitFactionGroup = function() return "Alliance", "Alliance" end,
		IsMacClient = noop, IsInGroup = function() return true end, UNKNOWN = "Unknown",
	}, {__index = _G})
	local app = {
		L = setmetatable({KNOWN_BY = "Known by %s"}, {__index = function(_, k) return k end}),
		IsForever = regional, CurrentCharacter = {region = "TW", ruleset = ruleset}, Modules = { Color = {} }, CallbackHandlers = {},
		CreateClass = function(_, _, fields) return fields end, CreateWindow = noop,
		AddEventHandler = noop, AddEventRegistration = noop,
		AddGenericFieldConverter = noop, AddSimpleCollectibleSwap = noop,
	}
	loadPartitionLabel(app)
	--- Load an addon module with the fixture’s WoW globals and ATT table.
	---@param path string # Module path relative to src/.
	local function loadModule(path)
		setfenv(assert(loadfile(root .. "/src/" .. path)), env)("AllTheThings", app)
	end

	loadModule("Classes/Title.lua")
	assert(app.CreateTitle.name({style = 0, titleName = "Champion "}) == "Champion " .. player)

	local updatePreview
	local enabled = {Enabled = true, KnownBy = true, GroupByRealm = true, GroupByFaction = faction, ["Show:CharacterRegion"] = showRegion}
	app.Settings = {
		CreateOptionsPage = noop, GetTooltipSetting = function(_, key) return enabled[key] end,
		CreateOptionSections = function(_, sections, config)
			local hasRegionCheckbox = false
			for _, section in ipairs(sections) do
				for _, option in pairs(section.options) do
					if option and option.key == "Show:CharacterRegion" then
						assert(option.type == "check")
						hasRegionCheckbox = true
					end
				end
			end
			assert(hasRegionCheckbox == regional, "Only Forever offers the character region checkbox")
			updatePreview = config.Update
		end,
	}
	loadModule("Settings/Pages/Interface - Tooltips.lua")
	local lines = {}
	updatePreview({AddLine = function(_, text) lines[#lines + 1] = text end})
	assert(table.concat(lines, "|") == "PREVIEW_ITEM|" .. expectedPreview, table.concat(lines, "|"))

	local method, recipient
	app.WOWAPI = {GetLootMethod = noop, SetLootMethod = function(id, name) method, recipient = id, name end}
	loadModule("UI/Windows/Raid Assistant.lua")
	local row = {ref = {id = "master", methodID = "master"}, ResetWindow = noop}
	row.GetParent = function() return row end
	app.CreateLootMethod.OnClick()(row)
	assert(method == "master" and recipient == player)

	-- Load the actual classic auction backend up to the point the window takes ownership of it.
	local file = assert(io.open(root .. "/src/UI/Windows/Auctions.lua"))
	local auctionSetup = assert(file:read("*a"):match("^(.-)\nif BuyAllBackend then"))
	file:close()
	env.CreateFrame = function() return {RegisterEvent = noop, SetScript = noop} end
	env.QueryAuctionItems, env.PlaceAuctionBid = noop, noop
	env.GetNumAuctionItems = function() return 2, 2 end
	env.GetAuctionItemInfo = function(_, index)
		local owner = index == 1 and player or (regional and "Asha Stoneriver" or "Other")
		local auction = {[10] = 100 * index, [14] = owner, [16] = 0, [17] = 1}
		return unpack(auction, 1, 17)
	end
	local backend = setfenv(assert(loadstring(auctionSetup .. "\nreturn BuyAllBackend")), env)("AllTheThings", app)
	local job = {itemID = 1, page = 0}
	assert(backend.OnResults(job, 200) == "done")
	assert(job.result and job.result.index == 2, "A character must skip its own cheaper listing")
end

check(true, "", false, "Known by |TW / RP-PvE (1)|Asha Brightvale", "RP", true)
check(true, "", false, "Known by |RP-PvP (1)|Asha Brightvale", "RP-PvP")
check(true, "", false, "Known by |TW / RP-PvP (1)|Asha Brightvale", "RP-PvP", true)
check(true, "", true, "Known by |TW / RP-PvP, Alliance (1)|Asha Brightvale", "RP-PvP", true)
check(true, "", false, "Known by |Unknown (1)|Asha Brightvale")
check(false, "Moon Guard", true, "Known by |Moon Guard, Alliance (1)|Asha", nil, true)
print("PASS title, tooltip preview, loot master, and auction owner use the complete player name")
