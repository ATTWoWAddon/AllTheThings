-- Run from the repository root: lua5.1 tests/shortcuts.lua
-- Exercises Main list shortcuts and popouts. See tomtom-paths.lua for external paths.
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

-- Use the addon's path reader and writer so a change to a map's runtime hash cannot
-- silently invalidate saved shortcuts, including ones below more than one map.
local paths = assert(read("src/Cache.lua"):match("%-%- Source Path Generation(.-)%-%- Cache Verification"))

-- WoW's string.split as used by shortcuts.
string.split = function(sep, text)
	local parts = {}
	for part in (text .. sep):gmatch("(.-)" .. sep:gsub("%p", "%%%0")) do parts[#parts + 1] = part end
	return unpack(parts)
end

local function fixture(savedVariables, profiles)
	-- root > Zones > Kalimdor > Winterspring (UiMapID 83), and a quest elsewhere
	local rootData = { text = "ATT", hash = "ROOT", key = "ROOT", g = {} }
	local function add(parent, o)
		o.parent = parent
		o.g = o.g or {}
		parent.g[#parent.g + 1] = o
		return o
	end
	local zones = add(rootData, { text = "Zones", hash = "headerID1", key = "headerID", headerID = 1 })
	local kalimdor = add(zones, { text = "Kalimdor", hash = "UiMapID12", key = "UiMapID", UiMapID = 12 })
	local winterspring = add(kalimdor, { text = "Winterspring", hash = "UiMapID83", key = "UiMapID", UiMapID = 83 })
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
	add(hidden, { text = "Winterspring", hash = "UiMapID83", key = "UiMapID", UiMapID = 83 })
	add(hidden, { text = "Nowhere", hash = "UiMapID99", key = "UiMapID", UiMapID = 99 })
	local printed, events = {}, {}
	local app = {
		L = {},
		print = function(text) printed[#printed + 1] = text end,
		Settings = { GetTooltipSetting = function() return true end },
		-- OnSavedVariablesAvailable runs synchronously, in registration order.
		AddEventHandler = function(name, f)
			local previous = events[name]
			events[name] = function(...)
				if previous then previous(...) end
				f(...)
			end
		end,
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
		AllTheThingsSavedVariables = savedVariables, AllTheThingsProfiles = profiles,
	}, { __index = _G })
	-- Load the real one-time fixes before the cache and Prime, as in the TOC.
	setfenv(assert(loadfile(root .. "/lib/Refresh.lua")), env)("AllTheThings", app)
	setfenv(assert(loadstring(paths, "@Cache.lua")), env)()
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
f.api.Add(f.root)
local header = f.root.g[1]
check(header and header.text == "Shortcuts", "the Shortcuts header is the first group of the list")
check(header.sourceIgnored and header.IgnoreBuildRequests, "the header neither counts nor is searched")
header.OnUpdate(header)
check(header.visible == false, "the header is hidden while there are no shortcuts")

-- Adding the group itself (a row of the Main list)
local oldPath = "ROOT>headerID1>mapID12>mapID83"
local currentPath = "ROOT>headerID1>UiMapID12>UiMapID83"
check(f.app.ToggleShortcut(f.winterspring), "Ctrl + Right Click handles the click")
check(#account.Shortcuts == 1, "the shortcut is saved")
check(account.Shortcuts[1].path == currentPath, "new shortcuts use the same hashes as the UI map class")
check(account.Shortcuts[1].key == "UiMapID" and account.Shortcuts[1].id == 83, "and by its key and ID")
-- The shared reader must match the exact hash. These stand-ins deliberately
-- share an ID so that treating mapID as an alias would open the wrong group.
do
	local ui = { hash = "UiMapID429", parent = f.root }
	local physical = { hash = "mapID429", parent = f.root }
	local groups = { ui, physical }
	for _,group in ipairs(groups) do
		local hashes = { (">"):split(f.app.GenerateSourceHash(group)) }
		check(f.app.SearchForSourcePath(groups, hashes, 2, #hashes) == group, "round-trip the exact hash " .. group.hash)
	end
	local hashes = { (">"):split(oldPath) }
	check(not f.app.SearchForSourcePath(f.root.g, hashes, 2, #hashes), "a raw lookup cannot silently upgrade a path")
end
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
check(#account.Shortcuts == 2 and account.Shortcuts[2].path == currentPath .. ">questID97266",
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
f.app.ToggleShortcut({ text = "Winterspring", hash = "UiMapID83", key = "UiMapID", UiMapID = 83 })
check(#account.Shortcuts == 1 and account.Shortcuts[1].path == currentPath,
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

-- After a reload, the saved shortcuts are rebuilt from the database; unknown ones are kept but not shown
local g = fixture()
local saved = { Shortcuts = {
	{ path = oldPath, key = "mapID", id = 83 },
	{ path = "ROOT>headerID9", key = "headerID", id = 9 },
	{ path = "ROOT>moved>questID97266", key = "questID", id = 97266 },
} }
g.events.OnSavedVariablesAvailable({}, saved)
check(saved.OneTimeFixes.UpgradeUiMapData == 1, "the account records the one-time UI map upgrade")
check(saved.Shortcuts[1].key == "UiMapID", "migrate the fallback key on a saved map shortcut")
check(saved.Shortcuts[1].path == currentPath, "migrate both ancestors before the database is ready")
check(saved.Shortcuts[2].path == "ROOT>headerID9", "a non-map path stays unchanged")
local hashes = { (">"):split(saved.Shortcuts[1].path) }
check(g.app.SearchForSourcePath(g.root.g, hashes, 2, #hashes) == g.winterspring,
	"the upgraded path resolves through both map levels before falling back to ID")
g.api.Add(g.root)
local rebuilt = g.root.g[1]
check(#rebuilt.g == 2, "the shortcuts which can be found are listed")
check(rebuilt.g[1].UiMapID == 83 and rebuilt.g[2].questID == 97266, "in the order they were added, found by path or ID")
check(#saved.Shortcuts == 3, "the one which can't be found is kept")

check(saved.Shortcuts[3].path == currentPath .. ">questID97266", "one which moved is saved with its new path")

-- One which was saved as the group of a hidden list becomes the one in the Main list
local m = fixture()
local wrong = { Shortcuts = {
	{ path = "HIDDEN>mapID83", key = "mapID", id = 83 },
	{ path = "HIDDEN>mapID99", key = "mapID", id = 99 },
} }
m.events.OnSavedVariablesAvailable({}, wrong)
m.api.Add(m.root)
check(m.root.g[1].g[1].__shortcutSource == m.winterspring, "a shortcut saved from a hidden list is repaired")
check(wrong.Shortcuts[1].path == currentPath, "and saved with the path in the Main list")
check(wrong.Shortcuts[2].path == "HIDDEN>UiMapID99", "a hidden-only group keeps its location with the new key")
m.app.ToggleShortcut(m.winterspring)
check(#wrong.Shortcuts == 1, "clicking the repaired one in the Main list removes it")

-- Upgrade every map ancestor in place, even if the leaf is a quest and its
-- content is temporarily unavailable. Keep the player's order and header state.
do
	local quest = { path = oldPath .. ">questID97266", key = "questID", id = 97266 }
	local missing = { path = "mapID-2>mapID12>mapID83.3__17>itemID99", key = "itemID", id = 99 }
	local unusual = { path = "ROOT>strKeymapID83>mapID83text>mapID>itemID88", key = "itemID", id = 88 }
	local entries = { quest, missing, unusual, collapsed = true }
	local data = { Shortcuts = entries }
	local first = fixture()
	first.events.OnSavedVariablesAvailable({}, data)
	check(data.Shortcuts == entries and entries[1] == quest and entries[2] == missing and entries[3] == unusual,
		"the original shortcut list and records keep their positions")
	check(quest.path == currentPath .. ">questID97266" and quest.key == "questID" and quest.id == 97266,
		"the map ancestors change without reassigning the quest")
	check(missing.path == "UiMapID-2>UiMapID12>UiMapID83.3__17>itemID99", "preserve negative IDs, ranks and unique suffixes")
	check(unusual.path == "ROOT>strKeymapID83>mapID83text>mapID>itemID88", "text resembling map keys stays intact")
	-- Put a second occurrence first in the ID search. The saved path must still
	-- open the quest under Winterspring, even when the ID alone is ambiguous.
	table.insert(first.zones.g, 1, { parent = first.zones, key = "questID", questID = 97266, hash = "questID97266" })
	first.api.Add(first.root)
	check(not first.root.g[1].expanded and #entries == 3 and #first.root.g[1].g == 1, "unavailable shortcuts remain saved")
	check(first.root.g[1].g[1].__shortcutSource == first.quest, "the full path selects the original occurrence of the quest")
	local again = fixture()
	again.api.Add(again.root)
	again.events.OnSavedVariablesAvailable({}, data)
	check(again.root.g[1].g[1].__shortcutSource == again.quest, "the migrated path still resolves after another login")
	again.app.ToggleShortcut(again.quest)
	check(#entries == 2 and entries[1] == missing and entries.collapsed, "a main-list click removes the migrated shortcut")
end

-- A shortcut with only a key and ID gets its current path from the Main list
-- once the database has loaded.
do
	local entry = { key = "mapID", id = 83 }
	local login = fixture()
	login.events.OnSavedVariablesAvailable({}, { Shortcuts = { entry } })
	check(entry.key == "UiMapID" and entry.path == nil, "upgrade a map key even when no path was saved")
	login.api.Add(login.root)
	check(entry.path == currentPath and login.root.g[1].g[1].__shortcutSource == login.winterspring,
		"restore the map by its ID and save its current path")
end

-- Popouts share source paths with shortcuts. An open window has global settings,
-- while a closed one can leave only a profile layout or an anchor in another window.
do
	local open = { key = "mapID", id = 83, dynamic = true, visible = true, sourcePath = oldPath, x = 42 }
	local closed = oldPath .. ">questID97266"
	local currentClosed = currentPath .. ">questID97266"
	local windows = {
		[oldPath] = open,
		-- A popout can lose its original path and still be restored by key and ID.
		MissingSource = { dynamic = true, visible = true, key = "mapID", id = 83 },
		Prime = { relativeTo = "ATTWindow" .. oldPath },
		MiniList = { relativeTo = "ATTWindowROOT>mapID-2" },
	}
	local points = { { X = -42 } }
	local profiles = { Profiles = {
		Default = { Windows = { [closed] = points } },
		Alt = { Windows = { [oldPath] = { Width = 400 }, [currentPath] = { Width = 0 } } },
	} }
	local login = fixture({ Windows = windows }, profiles)
	login.events.OnSavedVariablesAvailable({}, {})
	check(windows[oldPath] == nil and windows[currentPath] == open and open.x == 42 and open.visible,
		"move the open popout without losing its position or visibility")
	check(open.key == "UiMapID" and open.id == 83 and open.sourcePath == currentPath, "popout source and suffix agree")
	check(windows.MissingSource.key == "UiMapID" and windows.MissingSource.id == 83, "migrate a popout's fallback key without a path")
	check(windows.Prime.relativeTo == "ATTWindow" .. currentPath, "anchors follow the renamed frame")
	check(profiles.Profiles.Alt.Windows[currentPath].Width == 0, "newer profile settings take precedence")
	local layouts = profiles.Profiles.Default.Windows
	check(layouts[closed] == nil and layouts[currentClosed] == points, "a closed popout keeps its profile layout")
	check(windows.MiniList.relativeTo == "ATTWindowROOT>UiMapID-2", "upgrade an anchor even if its target is closed")
end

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
