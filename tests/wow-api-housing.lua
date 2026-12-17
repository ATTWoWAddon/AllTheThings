-- Exercise the actual Decor class and its catalog event handlers with Lua 5.1.
assert(_VERSION == "Lua 5.1")
local root = arg[1] or "."
local function noop() end
local function loadDecor(build, catalog)
	local state = {events = {}, cached = {}, searches = {}, attachments = {}}
	local function register(name, callback) state.events[name] = callback end
	local env = setmetatable({
		Enum = {HousingCatalogEntryType = {Decor = 1}, TooltipDataLineType = {None = 0}},
		C_HousingCatalog = catalog,
		C_HouseEditor = {IsHouseEditorActive = function() return state.editing end},
		C_TooltipInfo = {GetOwnedItemByID = function(itemID)
			assert(itemID == 42)
			return {lines = {{type = 0, leftText = "Owned 3"}}}
		end},
		HOUSING_DECOR_OWNED_COUNT_FORMAT = "Owned %d",
		IsAltKeyDown = function() return state.alt end,
	}, {__index = _G})
	local app = {
		GameBuildVersion = build,
		ExtendClass = function(base, name, key, members)
			assert(base == "Item" and name == "Decor" and key == "decorID")
			return members
		end,
		AddEventHandler = register,
		AddEventRegistryCallback = register,
		AddEventRegistration = register,
		AddSimpleCollectibleSwap = noop,
		AddGenericFieldConverter = noop,
		IsAccountCached = function(cache, id)
			assert(cache == "Decor")
			return state.cached[id]
		end,
		SetBatchAccountCached = function(cache, saved, value)
			assert(cache == "Decor" and value == 1)
			state.batch = saved
			for id in pairs(saved) do state.cached[id] = true end
		end,
		SetThingCollected = function(key, id, owned, refresh)
			assert(key == "decorID" and owned and refresh)
			state.cached[id] = true
		end,
		SearchAndOpen = function(query) table.insert(state.searches, query) end,
		ForceAttachTooltip = function(tooltip, ref)
			assert(tooltip == "tooltip" and ref.type == "decor")
			table.insert(state.attachments, ref.id)
		end,
	}
	setfenv(assert(loadfile(root .. "/src/Classes/Decor.lua")), env)("AllTheThings", app)
	state.class = app.CreateDecor
	return state
end
for _, build in ipairs({11509, 20506, 38002, 50504, 16001, 16002}) do
	local state = loadDecor(build, {})
	assert(not next(state.class) and not next(state.events), "catalog declarations alone do not enable housing")
end
assert(not next(loadDecor(120107, nil).events))
for _, build in ipairs({120107, 120200}) do
	local state = loadDecor(build, {})
	local click = state.events["HousingCatalogEntry.OnInteract"]
	local show = state.events["HousingCatalogEntry.TooltipCreated"]
	assert(not state.events.OnRefreshCollections)
	local frame = {entryInfo = {entryType = 1, recordID = 100, totalNumPlaced = 1}}
	click(nil, frame, "LeftButton")
	state.alt = true
	click(nil, frame, "RightButton")
	click(nil, frame, "LeftButton")
	assert(#state.searches == 1 and state.searches[1] == "decor:100")
	state.editing = true
	show(nil, frame, "tooltip")
	assert(not next(state.cached) and not next(state.attachments))
	state.editing = false
	for i, field in ipairs({"totalNumPlaced", "totalNumStored", "remainingRedeemable", "itemID"}) do
		local entry = {entryType = 1, recordID = i, [field] = field == "itemID" and 42 or 1}
		show(nil, {entryInfo = entry}, "tooltip")
		assert(state.cached[i] and state.attachments[i] == i and entry.entryID == nil)
	end
	for _, entry in ipairs({{}, {entryType = 2, recordID = 7}, {entryType = 1}}) do
		show(nil, {entryInfo = entry}, "tooltip")
		click(nil, {entryInfo = entry}, "LeftButton")
	end
	assert(#state.attachments == 4 and #state.searches == 1)
	for _, count in ipairs({0, 4294967295}) do
		show(nil, {entryInfo = {entryType = 1, recordID = 5, totalNumStored = count}}, "tooltip")
		assert(not state.cached[5])
	end
end
do
	local catalog = {GetCatalogEntryInfo = noop}
	assert(not loadDecor(120107, catalog).events.OnRefreshCollections)
	assert(not loadDecor(120107, {CreateCatalogSearcher = noop}).events.OnRefreshCollections)
	local searcher, attempts, runs = {}, 0, 0
	function catalog.CreateCatalogSearcher()
		attempts = attempts + 1
		if attempts > 1 then return searcher end
	end
	function searcher:SetAutoUpdateOnParamChanges(auto) assert(auto == false) end
	function searcher:SetResultsUpdatedCallback(callback)
		assert(not self.callback)
		self.callback = callback
	end
	function searcher:RunSearch() assert(self.callback) runs = runs + 1 end
	local refresh = loadDecor(120107, catalog).events.OnRefreshCollections
	refresh()
	assert(runs == 0)
	refresh()
	refresh()
	assert(attempts == 2 and runs == 2)
end
for _, build in ipairs({120107, 120200}) do
	local variants, results, lookups = {}, nil, 0
	for i, id in ipairs({1, 1, 2, 3, 4, 5, 6, 7}) do
		variants[i] = {entryType = id == 6 and 2 or 1, recordID = id, variantIdentifier = i}
	end
	local searcher = {SetAutoUpdateOnParamChanges = noop, RunSearch = noop}
	function searcher:SetResultsUpdatedCallback(callback) self.callback = callback end
	function searcher:GetCatalogSearchResults() return results end
	local state = loadDecor(build, {
		CreateCatalogSearcher = function() return searcher end,
		GetCatalogEntryInfo = function(variant)
			assert(variants[variant.variantIdentifier] == variant, "pass the original variant to Blizzard")
			lookups = lookups + 1
			local id = variant.recordID
			if id == 4 then return end
			if id == 5 then return {recordID = 5, entryType = 2, totalNumPlaced = 1} end
			local totals = {[1] = 2, [2] = 0, [3] = 4294967295}
			return {recordID = id, entryType = 1, totalNumStored = assert(totals[id])}
		end,
	})
	state.cached[7] = true
	state.events.OnRefreshCollections()
	searcher.callback()
	assert(not state.batch and state.cached[7])
	results = variants
	searcher.callback()
	assert(lookups == 5 and state.class.collected({decorID = 1}) == 1)
	assert(state.batch[1] and not state.batch[7] and state.cached[7])
	for id = 2, 6 do assert(not state.cached[id]) end
	results = {}
	searcher.callback()
	assert(not next(state.batch) and state.cached[1])
end
print("PASS housing catalog entries, searcher lifetime and variant results")
