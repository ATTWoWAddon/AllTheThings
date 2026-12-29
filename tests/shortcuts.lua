-- Run from the repository root: lua5.1 tests/shortcuts.lua
-- Exercises adding, removing, upgrading and rebuilding Main list shortcuts without the game UI.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function read(path)
	local file = assert(io.open(root .. "/" .. path, "r"))
	local source = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return source
end
local function check(value, message)
	assert(value, message)
	total = total + 1
end

local source = read("src/UI/Windows/Prime.lua")
local first = assert(source:find("-- Shortcuts\n", 1, true))
local last = assert(source:find("-- Implementation\n", 1, true))
local chunk = source:sub(first, last - 1) .. "\nreturn { Add = AddShortcutsHeader, Build = BuildShortcuts, Save = SaveShortcutsExpanded }\n"

-- WoW's string.split (only what Prime.lua uses)
string.split = function(sep, text)
	local parts = {}
	for part in (text .. sep):gmatch("(.-)" .. sep:gsub("%p", "%%%0")) do parts[#parts + 1] = part end
	return unpack(parts)
end

local function fixture()
	-- root > Zones > Kalimdor > Winterspring (mapID 83), and a quest elsewhere
	local rootData = { text = "ATT", hash = "ROOT", key = "ROOT", g = {} }
	local function add(parent, o)
		o.parent = parent
		o.g = o.g or {}
		parent.g[#parent.g + 1] = o
		return o
	end
	local zones = add(rootData, { text = "Zones", hash = "headerID1", key = "headerID", headerID = 1 })
	local kalimdor = add(zones, { text = "Kalimdor", hash = "mapID12", key = "mapID", mapID = 12 })
	local winterspring = add(kalimdor, { text = "Winterspring", hash = "mapID83", key = "mapID", mapID = 83 })
	-- (like the classes of the game, a group reads whether it is a cost from the group it is a copy of)
	local token = setmetatable(add(winterspring, { text = "Token", hash = "itemID5", key = "itemID", itemID = 5 }), {
		__index = function(t, key)
			local merge = (key == "isCost" or key == "isOwnedCost" or key == "isUpgrade") and rawget(t, "__merge")
			return merge and merge[key] or nil
		end,
	})
	local quest = add(winterspring, { text = "First One's Free", hash = "questID97266", key = "questID", questID = 97266 })
	-- a hidden list (e.g. the Hidden Quest Triggers) has a Winterspring of its own, and a map which is nowhere else
	local hidden = { text = "Hidden", hash = "HIDDEN", key = "HIDDEN", g = {} }
	add(hidden, { text = "Winterspring", hash = "mapID83", key = "mapID", mapID = 83 })
	add(hidden, { text = "Nowhere", hash = "mapID99", key = "mapID", mapID = 99 })
	local printed, events = {}, {}
	local app = {
		L = {},
		print = function(text) printed[#printed + 1] = text end,
		Settings = { GetTooltipSetting = function() return true end },
		AddEventHandler = function(name, f) events[name] = f end,
		GetDatabaseRoot = function() return rootData end,
		CreateRawText = function(text, t) t.text = text; t.key = "strKey"; t.hash = "strKey" .. text; return t end,
		CloneClassInstance = function(o)
			local function clone(src)
				local c = {}
				for k, v in pairs(src) do c[k] = v end
				setmetatable(c, getmetatable(src))
				if src.g then
					c.g = {}
					for i = 1, #src.g do
						local child = clone(src.g[i])
						child.parent = c
						c.g[i] = child
					end
				end
				return c
			end
			return clone(o)
		end,
		GenerateSourceHash = function(o)
			local function gen(g)
				if g.parent then return gen(g.parent) .. ">" .. g.hash end
				return g.hash
			end
			return gen(o)
		end,
		SearchForSourcePath = function(g, hashes, level, count)
			local function search(list, lvl)
				if not list then return end
				for i = 1, #list do
					if list[i].hash == hashes[lvl] then
						if lvl == count then return list[i] end
						return search(list[i].g, lvl + 1)
					end
				end
			end
			return search(g, level)
		end,
		IsInDatabase = function(o)
			while o.parent do o = o.parent end
			return o == rootData
		end,
		SearchForObject = function(key, id, _, allowMultiple)
			local found = {}
			local function walk(o)
				-- (the real search uses the cache of the database, which has no copies)
				if o.IgnoreBuildRequests then return end
				if o.key == key and o[key] == id then found[#found + 1] = o end
				for i = 1, #(o.g or {}) do walk(o.g[i]) end
			end
			-- (the hidden list first: the order of the results is not to be relied on)
			walk(hidden)
			walk(rootData)
			return allowMultiple and found or found[1]
		end,
		DirectGroupUpdate = function() end,
		GetExpandedState = function(o) return o.expanded or nil end,
		GetWindow = function() end,
		CallbackHandlers = { Callback = function() end },
	}
	local env = setmetatable({
		app = app, L = app.L, IsControlKeyDown = function() return true end,
		tinsert = table.insert, tremove = table.remove,
	}, { __index = _G })
	local api = setfenv(assert(loadstring(chunk)), env)()
	return {
		app = app, api = api, root = rootData, zones = zones, winterspring = winterspring, quest = quest, token = token,
		printed = printed, events = events,
	}
end

-- Saved variables arrive before the database is cached: nothing is built yet, and nothing breaks
local f = fixture()
local account = {}
f.events.OnSavedVariablesAvailable({}, account)
check(type(account.Shortcuts) == "table" and #account.Shortcuts == 0, "an empty Shortcuts list is created for the account")
check(account.Shortcuts.encounterPathVersion == 1, "mark the list before an early click can save a new boss")
f.api.Add(f.root)
local header = f.root.g[1]
check(header and header.text == "Shortcuts", "the Shortcuts header is the first group of the list")
check(header.sourceIgnored and header.IgnoreBuildRequests, "the header neither counts nor is searched")
header.OnUpdate(header)
check(header.visible == false, "the header is hidden while there are no shortcuts")

-- Adding the group itself (a row of the Main list)
check(f.app.ToggleShortcut(f.winterspring), "Ctrl + Right Click handles the click")
check(#account.Shortcuts == 1, "the shortcut is saved")
check(account.Shortcuts[1].path == "ROOT>headerID1>mapID12>mapID83", "the shortcut is saved by its path")
check(account.Shortcuts[1].key == "mapID" and account.Shortcuts[1].id == 83, "and by its key and ID")
check(#header.g == 1 and header.g[1] ~= f.winterspring, "the header lists a copy of the group")
check(header.g[1].parent == header and header.g[1].g[1].parent == header.g[1], "the copy is parented to the header")
check(f.printed[#f.printed]:find("Added Winterspring", 1, true), "a chat line says it was added")
header.OnUpdate(header)
check(header.visible == true and header.total == 0, "the header shows, and starts from no totals of its own")

-- A copy of a token follows the one in the database, whose costs are only known later and change
local tokenCopy = header.g[1].g[1]
check(tokenCopy.itemID == 5 and tokenCopy ~= f.token and not tokenCopy.isCost, "the token in it is a copy, not needed yet")
f.token.isCost = true
check(tokenCopy.isCost == true, "it is needed once the one in the database is")
f.token.isCost = nil
check(not tokenCopy.isCost, "and no longer needed when that one isn't")

-- Its tooltip shows where it is in the Main list
local info = {}
header.g[1].OnTooltip(header.g[1], info)
check(info[1].right == "Zones > Kalimdor > Winterspring", "the tooltip shows the path of the shortcut")

-- Adding a copy (e.g. a row of a popout) adds the group in the database instead
local popoutCopy = { text = "First One's Free", hash = "questID97266", key = "questID", questID = 97266 }
f.app.ToggleShortcut(popoutCopy)
check(#account.Shortcuts == 2 and account.Shortcuts[2].path == "ROOT>headerID1>mapID12>mapID83>questID97266",
	"a copy outside the database is added as the group it is a copy of")
local kept = header.g[1]
check(header.g[1] == kept and #header.g == 2, "existing shortcuts are kept when another is added")

-- Ctrl + Right Click on the same group again removes it
f.app.ToggleShortcut(f.quest)
check(#account.Shortcuts == 1 and #header.g == 1, "the group which is already a shortcut is removed")
check(f.printed[#f.printed]:find("Removed First One's Free", 1, true), "a chat line says it was removed")

-- Ctrl + Right Click on a shortcut removes it
f.app.ToggleShortcut(header.g[1])
check(#account.Shortcuts == 0 and #header.g == 0, "a shortcut is removed by clicking it")

-- A copy of a group which a hidden list has as well adds the one in the Main list, which can show
f.app.ToggleShortcut({ text = "Winterspring", hash = "mapID83", key = "mapID", mapID = 83 })
check(#account.Shortcuts == 1 and account.Shortcuts[1].path == "ROOT>headerID1>mapID12>mapID83",
	"the group in the Main list is added, not the one in a hidden list")
check(header.g[1].__shortcutSource == f.winterspring, "and it is the one listed")
f.app.ToggleShortcut(f.winterspring)
check(#account.Shortcuts == 0, "clicking it in the Main list removes it")

-- A token which was needed when it was copied stops being needed along with the one in the database
f.token.isCost = true
f.app.ToggleShortcut(f.winterspring)
check(header.g[1].g[1].isCost == true, "a needed token is needed in a new shortcut")
f.token.isCost = nil
check(not header.g[1].g[1].isCost, "until the one in the database no longer is")
f.app.ToggleShortcut(f.winterspring)

-- Simulate logins with different branches of the same quest available.
-- These IDs are local to the fixture. Branch 1 is already used by Zones.
local function loginWithQuest(data, branches, hidden)
	local f, rows = fixture(), {}
	local function add(parent, key, id)
		local row = { parent = parent, g = {}, key = key, [key] = id, hash = key .. id }
		table.insert(parent.g, row)
		return row
	end
	for _,branch in ipairs(branches) do
		rows[branch] = add(add(f.root, "headerID", branch), "questID", 42)
	end
	if hidden then
		-- Nowhere (99) is the fixture's hidden-only map.
		local parent = f.app.SearchForObject(f.winterspring.key, 99, "key")
		rows.hidden = add(parent, "questID", 42)
		if hidden == "last" then
			-- Give Main an identical path below its root and put the exact
			-- hidden row after the competing candidates in the search results.
			add(add(f.root, parent.key, 99), "questID", 42)
			local search = f.app.SearchForObject
			f.app.SearchForObject = function(key, id, require, multiple)
				local hits = search(key, id, require, multiple)
				if multiple and hits[1] == rows.hidden then table.insert(hits, table.remove(hits, 1)) end
				return hits
			end
		end
	end
	rows.other = add(f.root, "questID", 43)
	rows.item = add(f.root, "itemID", 42)
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	return f.app, rows, f.root.g[1]
end

-- Removing a quest occurrence while its neighbour is still visible must
-- survive a later login without that neighbour. Both removal gestures count.
for _,copy in ipairs({ false, true }) do
	local data = { Shortcuts = { collapsed = true } }
	local app, rows, header = loginWithQuest(data, { 2, 3, 4 })
	app.ToggleShortcut(rows[2])
	app.ToggleShortcut(rows[3])
	app.ToggleShortcut(rows[4])
	local kept = data.Shortcuts[2]
	local original = kept.path
	app.ToggleShortcut(copy and header.g[1] or rows[2])
	app.ToggleShortcut(copy and rows[4] or header.g[2])
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == kept and header.g[1].__shortcutSource == rows[3],
		"both removals leave the surviving occurrence in place")
	app, rows, header = loginWithQuest(data, { 2, 4 })
	check(#header.g == 0 and kept.path == original and not header.expanded,
		"removed locations cannot replace a missing occurrence after login")
	app, rows, header = loginWithQuest(data, { 4, 5, 2, 6 })
	check(#header.g == 0 and kept.path == original, "do not guess between two new locations")
	app, rows, header = loginWithQuest(data, { 5, 2, 3, 4 })
	check(header.g[1].__shortcutSource == rows[3], "the saved path still wins over a possible move")
	app, rows, header = loginWithQuest(data, { 4, 2 }, true)
	check(header.g[1].__shortcutSource == rows.hidden and kept.path == original,
		"a hidden substitute does not change the saved path")
	app, rows, header = loginWithQuest(data, { 2, 5, 4 })
	local moved = app.GenerateSourceHash(rows[5])
	check(header.g[1].__shortcutSource == rows[5] and kept.path == moved, "accept one genuinely new location")
	app, rows, header = loginWithQuest(data, { 2 })
	check(#header.g == 0 and kept.path == moved, "the sole remaining hit is still excluded after a move")
	app.ToggleShortcut(rows[2])
	check(#header.g == 1 and header.g[1].__shortcutSource == rows[2] and #data.Shortcuts == 2,
		"the player can still add a removed location as a separate shortcut")
	app, rows, header = loginWithQuest(data, { 2, 5 })
	check(#header.g == 2 and header.g[1].__shortcutSource == rows[5] and header.g[2].__shortcutSource == rows[2],
		"both shortcuts return in saved order")
end

-- Removing a borrowed copy concerns its saved Main path. A separate hidden
-- shortcut, even one restored after login, must still be able to use that row.
do
	local data = {}
	local app, rows, header = loginWithQuest(data, { 2 })
	app.ToggleShortcut(rows[2])
	app, rows, header = loginWithQuest(data, {}, true)
	check(header.g[1].__shortcutSource == rows.hidden, "borrow the hidden row while Main is absent")
	local path = app.GenerateSourceHash(rows.hidden)
	table.insert(data.Shortcuts, { key = "questID", id = 42, path = path })
	app.ToggleShortcut(header.g[1])
	app, rows, header = loginWithQuest(data, { 2 }, true)
	check(#header.g == 1 and header.g[1].__shortcutSource == rows.hidden and data.Shortcuts[1].path == path,
		"remember the removed Main path instead of the borrowed hidden source")
	app, rows, header = loginWithQuest(data, { 2, 3, 4 }, "last")
	check(#header.g == 1 and header.g[1].__shortcutSource == rows.hidden and data.Shortcuts[1].path == path,
		"check the full hidden path before choosing among new Main locations")
end

-- The same number on a different class or a different quest must not
-- acquire removal history. Deleting the last matching entry ends its scope.
do
	local data = {}
	local app, rows = loginWithQuest(data, { 2 })
	app.ToggleShortcut(rows.other)
	app.ToggleShortcut(rows.item)
	app.ToggleShortcut(rows[2])
	app.ToggleShortcut(rows[2])
	check(not data.Shortcuts[1].removedPaths and not data.Shortcuts[2].removedPaths,
		"leave unrelated keys and IDs alone")
	app.ToggleShortcut(rows[2])
	check(not data.Shortcuts[3].removedPaths, "a new shortcut starts without exclusions")
end

-- The header itself is no shortcut
check(not f.app.ToggleShortcut(header), "the header can't be added")
check(#account.Shortcuts == 0, "nothing is saved for the header")

-- The saved paths predate the corrected boss NPCs. Recreate the new tree
-- with the same parents, including the distinct event and difficulty rows.
local hyjal = "ROOT>headerID-75>instanceID2981>"
local heroic = "ROOT>headerID-75>expansionID2>instanceID250>difficultyID2-250>"
local timewalking = "ROOT>headerID-36>headerID-70>expansionID2>instanceID250>"
local remix = "ROOT>headerID-734>headerID-105>headerID-77>instanceID369>"
local function loginWithBosses(data, setup, late)
	local f, rows = fixture(), {}
	-- Use real saved hashes for the ancestors so two occurrences of the
	-- same ATT key can compete for the shortcut during a restore.
	local function add(path, key, id, encounterID)
		local row, prefix = f.root, "ROOT"
		for hash in path:gmatch(">([^>]+)") do
			prefix = prefix .. ">" .. hash
			if not rows[prefix] then
				local child = { parent = row, g = {}, hash = hash }
				table.insert(row.g, child)
				rows[prefix] = child
			end
			row = rows[prefix]
		end
		row.key, row[key] = key, id
		row.encounterID = encounterID
		return row
	end
	-- Progressive loading can deliver the account before any bosses exist.
	-- Also exercise the reverse order with an already cached tree.
	if not late then f.events.OnSavedVariablesAvailable({}, data) end
	setup(add)
	f.api.Add(f.root)
	if late then f.events.OnSavedVariablesAvailable({}, data) end
	return f.app, rows, f.root.g[1].g, f.printed
end

-- Before the correction 250080 meant Council. It is now an exact path
-- to Battalion. A second login must never apply that translation again.
local function addHyjal(add)
	add(hyjal .. "npcID250080", "npcID", 250080, 3339)
	add(hyjal .. "npcID250082", "npcID", 250082, 3347)
	add(hyjal .. "npcID250080>itemID278498", "itemID", 278498)
	add(hyjal .. "npcID250082>itemID278460", "itemID", 278460)
	add(hyjal .. "npcID250082>itemID278506", "itemID", 278506)
end
for _,ids in ipairs({ { 250080 }, { 250081 }, { 250080, 250081 }, { 250081, 250080 } }) do
	local data = { Shortcuts = { collapsed = true } }
	for i,id in ipairs(ids) do
		data.Shortcuts[i] = { path = hyjal .. "npcID" .. id, key = "npcID", id = id }
	end
	for _,late in ipairs({ false, true }) do
		local _, rows, copies, printed = loginWithBosses(data, addHyjal, late)
		check(#copies == #ids and data.Shortcuts.collapsed, "keep each Hyjal shortcut and the collapsed state")
		local ambiguous = not late and #ids == 1 and ids[1] == 250080
		check(ambiguous and #printed == 1 and printed[1]:find("Council of Thorns", 1, true)
			or not ambiguous and #printed == 0, "explain a lone unversioned Council once")
		for i,id in ipairs(ids) do
			local target = id == 250080 and 250082 or 250080
			local path = hyjal .. "npcID" .. target
			local entry = data.Shortcuts[i]
			check(copies[i].__shortcutSource == rows[path] and copies[i].__shortcut == entry,
				"restore the original fight in saved order")
			check(entry.key == "npcID" and entry.id == target and entry.path == path,
				"update the NPC key together with its path")
		end
	end
end

-- A boss and a drop may come from different encounters. Restore both
-- saved orders, then log in again with the opposite cache loading order.
local function checkHyjalDrop(savedParent, itemID, expectedBoss, expectedParent)
	local suffix = ">itemID" .. itemID
	local bossPath = hyjal .. "npcID" .. expectedBoss
	local itemPath = hyjal .. "npcID" .. expectedParent .. suffix
	for _,itemFirst in ipairs({ false, true }) do
		local boss = { path = hyjal .. "npcID250080", key = "npcID", id = 250080 }
		local item = { path = hyjal .. "npcID" .. savedParent .. suffix, key = "itemID", id = itemID }
		local data = { Shortcuts = itemFirst and { item, boss } or { boss, item } }
		for _,late in ipairs({ itemFirst, not itemFirst }) do
			local _, rows, copies, printed = loginWithBosses(data, addHyjal, late)
			check(#printed == 0 and data.Shortcuts.encounterPathVersion == 1, "the drop resolves the Hyjal layout")
			check(boss.id == expectedBoss and boss.path == bossPath and item.id == itemID and item.path == itemPath,
				"preserve the boss and drop keys and locations for item " .. itemID)
			check(#copies == 2 and copies[1].__shortcutSource == rows[data.Shortcuts[1].path]
				and copies[2].__shortcutSource == rows[data.Shortcuts[2].path], "show both Hyjal sources in saved order")
		end
	end
end
-- A Council child proves that 250080 already means Battalion.
checkHyjalDrop(250082, 278460, 250080, 250082)
checkHyjalDrop(250082, 278506, 250080, 250082)
-- When both paths use 250080, only the exclusive drop distinguishes them.
checkHyjalDrop(250080, 278498, 250080, 250080)
checkHyjalDrop(250080, 278460, 250082, 250082)
checkHyjalDrop(250081, 278498, 250082, 250080)

-- A longer NPC number, a missing drop and a drop shared between both
-- bosses cannot identify the layout. The two item IDs are fixture-only.
do
	local data = { Shortcuts = {
		{ path = hyjal .. "npcID250080", key = "npcID", id = 250080 },
		{ path = hyjal .. "npcID2500820", key = "npcID", id = 2500820 },
		{ path = hyjal .. "npcID250080>itemID41", key = "itemID", id = 41 },
		{ path = hyjal .. "npcID250080>itemID42", key = "itemID", id = 42 },
	} }
	local _, rows, copies, printed = loginWithBosses(data, function(add)
		addHyjal(add)
		add(hyjal .. "npcID250080>itemID42", "itemID", 42)
		add(hyjal .. "npcID250082>itemID42", "itemID", 42)
	end)
	check(#printed == 1 and copies[1].__shortcutSource == rows[hyjal .. "npcID250082"],
		"retain the Council fallback when the other shortcuts are inconclusive")
end

-- An early click must compare against the migrated list. Otherwise the
-- new Battalion shortcut would coexist with the old copy of the same boss.
do
	local f = fixture()
	local data = { Shortcuts = { { path = hyjal .. "npcID250081", key = "npcID", id = 250081 } } }
	f.events.OnSavedVariablesAvailable({}, data)
	local instance = { hash = "instanceID2981", parent = { hash = "headerID-75", parent = f.root } }
	local boss = { parent = instance, hash = "npcID250080", key = "npcID", npcID = 250080, text = "Battalion" }
	check(f.app.ToggleShortcut(boss) and #data.Shortcuts == 0 and data.Shortcuts.encounterPathVersion == 1,
		"remove the old Battalion shortcut before the Main list header exists")
end

do
	local data = {}
	local app, rows = loginWithBosses(data, addHyjal)
	app.ToggleShortcut(rows[hyjal .. "npcID250080"])
	local copies, printed
	app, rows, copies, printed = loginWithBosses(data, addHyjal)
	check(#copies == 1 and copies[1].__shortcutSource.encounterID == 3339,
		"a fresh Battalion shortcut never becomes Council")
	check(#printed == 0 and app.ToggleShortcut(rows[hyjal .. "npcID250080"]) and #data.Shortcuts == 0,
		"a fresh shortcut stays removable from the original row without a migration notice")
	-- Before versioning, a list already holding the corrected pair identifies
	-- 250080 unambiguously because the Council is saved as 250082.
	data = { Shortcuts = {
		{ path = hyjal .. "npcID250080", key = "npcID", id = 250080 },
		{ path = hyjal .. "npcID250082", key = "npcID", id = 250082 },
	} }
	app, rows, copies, printed = loginWithBosses(data, addHyjal)
	check(#printed == 0 and copies[1].__shortcutSource.encounterID == 3339
		and copies[2].__shortcutSource.encounterID == 3347, "preserve both corrected Hyjal paths")

	-- Both ends of the NPC move can appear in the same removal history.
	-- Keep their exclusions distinct and leave lookalike prefixes intact.
	local old = hyjal .. "npcID250081>itemID278498"
	local outside = "ROOT>headerID-75>instanceID29810>npcID250080"
	local kept = { path = old, key = "itemID", id = 278498, removedPaths = {
		[outside] = true, [hyjal .. "npcID2500800"] = true, [hyjal .. "npcID250080"] = true,
		[hyjal .. "npcID250081"] = true,
	} }
	data = { Shortcuts = { kept, { path = outside, key = "npcID", id = 250080 } } }
	app, rows, copies = loginWithBosses(data, function(add)
		addHyjal(add)
		add(outside, "npcID", 250080)
	end)
	check(kept.path == hyjal .. "npcID250080>itemID278498" and kept.key == "itemID" and kept.id == 278498,
		"a child keeps its own identity under the corrected boss")
	check(kept.removedPaths[outside] and copies[2].__shortcutSource == rows[outside],
		"never replace the same NPC in another instance")
	check(kept.removedPaths[hyjal .. "npcID2500800"] and kept.removedPaths[hyjal .. "npcID250080"]
		and kept.removedPaths[hyjal .. "npcID250082"] and not kept.removedPaths[hyjal .. "npcID250081"],
		"move both exclusions exactly once without changing a longer NPC ID")
end

-- Both versions of Yor and all four Remix modes have same-key alternatives.
-- A previously removed occurrence must remain excluded after the NPC changes.
do
	local oldHeroic, newHeroic = heroic .. "encounterID536:22927-2", heroic .. "encounterID536:22930-2"
	local oldTW, newTW = timewalking .. "encounterID536:22927-24", timewalking .. "encounterID536:22930-24"
	local data = { Shortcuts = {
		{ path = oldTW, key = "encounterID", id = 536 },
		{ path = oldHeroic, key = "encounterID", id = 536 },
	} }
	local expected = { newTW, newHeroic }
	for _,diff in ipairs({ 14, 15, 16, 17 }) do
		local parent = remix .. "difficultyID" .. diff .. "-369>" .. (diff == 17 and "autoHeaderID8459>" or "")
		local hash = parent .. "encounterID856-" .. diff
		table.insert(data.Shortcuts, { path = hash .. "7146671858", key = "encounterID", id = 856 })
		table.insert(expected, hash .. "7185871859")
	end
	local function addRetail(add)
		add(newHeroic, "encounterID", 536, 536)
		add("ROOT>headerID-75>expansionID5>instanceID369>difficultyID112-369>encounterID856:71859-112", "encounterID", 856, 856)
		add(newTW, "encounterID", 536, 536)
		for i=3,#expected do add(expected[i], "encounterID", 856, 856) end
	end
	for _,late in ipairs({ true, false }) do
		local _, rows, copies = loginWithBosses(data, addRetail, late)
		check(#copies == #expected, "each saved boss is still listed")
		for i,path in ipairs(expected) do
			check(copies[i].__shortcutSource == rows[path] and data.Shortcuts[i].path == path,
				"preserve the event, ancestors and difficulty of " .. path)
		end
	end
	local kept = { path = oldTW, key = "encounterID", id = 536, removedPaths = { [oldHeroic] = true } }
	data = { Shortcuts = { kept } }
	local _, _, copies = loginWithBosses(data, addRetail)
	check(copies[1].__shortcutSource.hash == "encounterID536:22930-24" and kept.removedPaths[newHeroic]
		and not kept.removedPaths[oldHeroic], "upgrade the removed Heroic path alongside Timewalking")
	_, _, copies = loginWithBosses(data, function(add) add(newHeroic, "encounterID", 536, 536) end)
	check(#copies == 0 and kept.path == newTW, "a removed Heroic shortcut cannot replace Timewalking")

	-- A missing event can't be recovered by picking the first accessible
	-- boss. Only one candidate under the same parent can repair a stale hash.
	kept = { path = oldTW, key = "encounterID", id = 536 }
	data = { Shortcuts = { kept } }
	_, _, copies = loginWithBosses(data, function(add) add(newHeroic, "encounterID", 536, 536) end)
	check(#copies == 0 and kept.path == newTW, "keep Timewalking pending when only Heroic is available")
	-- Some parents, such as a Timewalking instance, carry the difficulty
	-- as a field rather than a separate path segment.
	_, _, copies = loginWithBosses(data, function(add)
		add(timewalking .. "encounterID536:22930-2", "encounterID", 536, 536)
	end)
	check(#copies == 0 and kept.path == newTW, "a matching parent alone cannot override the saved difficulty")
	local changed = timewalking .. "encounterID536:1-24"
	_, _, copies = loginWithBosses(data, function(add)
		add(newHeroic, "encounterID", 536, 536)
		add(changed, "encounterID", 536, 536)
		add(timewalking .. "encounterID536:2-24", "encounterID", 536, 536)
	end)
	check(#copies == 0 and kept.path == newTW, "a tie in the correct branch leaves the saved location intact")
	_, _, copies = loginWithBosses(data, function(add)
		add(newHeroic, "encounterID", 536, 536)
		add(changed, "encounterID", 536, 536)
	end)
	check(#copies == 1 and kept.path == changed, "a unique boss under the original parent can repair the path")
	local moved = "ROOT>headerID-36>instanceID250>encounterID536:1-24"
	_, _, copies = loginWithBosses(data, function(add) add(moved, "encounterID", 536, 536) end)
	check(#copies == 1 and kept.path == moved, "one unchanged boss hash can follow a moved category")
end

-- After a reload, the saved shortcuts are rebuilt from the database; unknown ones are kept but not shown
local g = fixture()
local saved = { Shortcuts = {
	{ path = "ROOT>headerID1>mapID12>mapID83", key = "mapID", id = 83 },
	{ path = "ROOT>headerID9", key = "headerID", id = 9 },
	{ path = "ROOT>moved>questID97266", key = "questID", id = 97266 },
} }
g.events.OnSavedVariablesAvailable({}, saved)
g.api.Add(g.root)
local rebuilt = g.root.g[1]
check(#rebuilt.g == 2, "the shortcuts which can be found are listed")
check(rebuilt.g[1].mapID == 83 and rebuilt.g[2].questID == 97266, "in the order they were added, found by path or ID")
check(#saved.Shortcuts == 3, "the one which can't be found is kept")

check(saved.Shortcuts[3].path == "ROOT>headerID1>mapID12>mapID83>questID97266", "one which moved is saved with its new path")

-- One which was saved as the group of a hidden list becomes the one in the Main list
local m = fixture()
local wrong = { Shortcuts = {
	{ path = "HIDDEN>mapID83", key = "mapID", id = 83 },
	{ path = "HIDDEN>mapID99", key = "mapID", id = 99 },
} }
m.events.OnSavedVariablesAvailable({}, wrong)
m.api.Add(m.root)
check(m.root.g[1].g[1].__shortcutSource == m.winterspring, "a shortcut saved from a hidden list is repaired")
check(wrong.Shortcuts[1].path == "ROOT>headerID1>mapID12>mapID83", "and saved with the path in the Main list")
check(wrong.Shortcuts[2].path == "HIDDEN>mapID99", "one which only a hidden list has is left as it is")
m.app.ToggleShortcut(m.winterspring)
check(#wrong.Shortcuts == 1, "clicking the repaired one in the Main list removes it")

-- The header starts expanded, and is as expanded after a reload as it was before it
check(rebuilt.expanded == true, "the header starts expanded")
g.api.Save()
check(saved.Shortcuts.collapsed == nil, "nothing is saved for an expanded header")
rebuilt.expanded = false
g.api.Save()
check(saved.Shortcuts.collapsed == true, "a collapsed header is saved")
check(#saved.Shortcuts == 3, "which leaves the saved shortcuts as they are")
local h = fixture()
h.api.Save()
h.events.OnSavedVariablesAvailable({}, saved)
h.api.Save()
check(saved.Shortcuts.collapsed == true, "saving before the list is loaded keeps the saved state")
h.api.Add(h.root)
check(h.root.g[1].expanded == false, "the header is still collapsed after a reload")
check(#h.root.g[1].g == 2, "with its shortcuts in it")
h.root.g[1].expanded = 1
h.api.Save()
check(saved.Shortcuts.collapsed == nil, "expanding it again is saved as well")
-- (the list may be there before the saved variables are)
saved.Shortcuts.collapsed = true
local late = fixture()
late.api.Add(late.root)
late.events.OnSavedVariablesAvailable({}, saved)
check(late.root.g[1].expanded == false, "the saved state is used when it arrives after the list")

print(("shortcuts: %d assertions passed"):format(total))
