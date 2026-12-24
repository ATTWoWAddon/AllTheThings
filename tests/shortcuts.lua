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
		hidden = hidden, printed = printed, events = events,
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

-- Restoring just the Shortcuts array keeps the account's login marker.
-- A legacy shortcut must still appear and toggle off with one click.
do
	local restored = fixture()
	local entry = { path = oldPath, key = "mapID", id = 83 }
	local data = { OneTimeFixes = { UpgradeUiMapData = 1 }, Shortcuts = { entry } }
	restored.events.OnSavedVariablesAvailable({}, data)
	restored.api.Add(restored.root)
	local links = restored.root.g[1].g
	check(#links == 1 and links[1].__shortcutSource == restored.winterspring, "a restored map shortcut is visible")
	check(entry.path == currentPath and entry.key == "UiMapID" and entry.pathVersion == 2,
		"an unversioned backup is upgraded after the account migration")
	restored.app.ToggleShortcut(restored.winterspring)
	check(#data.Shortcuts == 0, "clicking the map removes the restored shortcut instead of adding a duplicate")
	restored.app.ToggleShortcut(restored.winterspring)
	check(data.Shortcuts[1].pathVersion == 2, "the writer marks new shortcuts with the current path format")
end

-- Mixed backups can include a new shortcut, its old spelling and a key-only
-- fallback. Deduplicate resolved paths in place, keeping both occurrences of
-- the same quest, unseen content, the original order and the header state.
do
	local mixed = fixture()
	local other = { parent = mixed.zones, key = "questID", questID = 97266, hash = "questID97266" }
	table.insert(mixed.zones.g, 1, other)
	local first = { path = oldPath .. ">questID97266", key = "questID", id = 97266 }
	local missing = { path = "ROOT>mapID83.3__17>itemID99", key = "itemID", id = 99 }
	local second = { path = "ROOT>headerID1>questID97266", key = "questID", id = 97266, pathVersion = 2 }
	local map = { key = "mapID", id = 83 }
	local entries = {
		first, missing, { path = currentPath .. ">questID97266", key = "questID", id = 97266, pathVersion = 2 },
		second, map, { path = oldPath, key = "mapID", id = 83 }, collapsed = true,
	}
	local data = { OneTimeFixes = { UpgradeUiMapData = 1 }, Shortcuts = entries }
	mixed.api.Add(mixed.root)
	mixed.events.OnSavedVariablesAvailable({}, data)
	local header = mixed.root.g[1]
	check(entries == data.Shortcuts and #entries == 4 and entries[1] == first and entries[2] == missing
		and entries[3] == second and entries[4] == map, "keep the first record for each complete path")
	check(entries.collapsed and not header.expanded and missing.path == "ROOT>UiMapID83.3__17>itemID99",
		"retain unavailable content and the collapsed header")
	check(#header.g == 3 and header.g[1].__shortcutSource == mixed.quest and header.g[2].__shortcutSource == other,
		"two paths to the same quest stay distinct")
	check(map.path == currentPath and map.key == "UiMapID", "key-only backups resolve before deduplication")
end

-- A future physical map can have the same numeric ID. Interpret mapID as a
-- UI map only in unversioned records, and leave unknown formats untouched.
do
	local login = fixture()
	local physical = { parent = login.root, key = "mapID", mapID = 83, hash = "mapID83" }
	table.insert(login.root.g, physical)
	local exact = { path = "ROOT>mapID83", key = "mapID", id = 83, pathVersion = 2 }
	local future = { path = oldPath, key = "mapID", id = 83, pathVersion = 3 }
	local data = { Shortcuts = { exact, future } }
	login.events.OnSavedVariablesAvailable({}, data)
	login.api.Add(login.root)
	local links = login.root.g[1].g
	check(#links == 1 and links[1].__shortcutSource == physical and exact.path == "ROOT>mapID83",
		"a current mapID hash keeps its exact meaning through the account fix")
	check(future.key == "mapID" and future.path == oldPath and future.pathVersion == 3,
		"unrecognized shortcut versions survive unchanged")
end

-- A partial database can expose a different occurrence of the same quest.
-- Preserve both saved branches in either order, even when the first ID hit
-- is a third occurrence. Keep just one copy of the upgraded backup path.
for _,reverse in ipairs({ false, true }) do
	local winter = { path = oldPath .. ">questID97266", key = "questID", id = 97266 }
	local zones = { path = "ROOT>headerID1>questID97266", key = "questID", id = 97266, pathVersion = 2 }
	local duplicate = { path = currentPath .. ">questID97266", key = "questID", id = 97266, pathVersion = 2 }
	local first, second = reverse and zones or winter, reverse and winter or zones
	local data = { OneTimeFixes = { UpgradeUiMapData = 1 }, Shortcuts = { first, second, duplicate, collapsed = true } }
	local function login(hasWinter, hasZones, hasExtra)
		local f = fixture()
		if not hasWinter then table.remove(f.winterspring.g) end
		local function addQuest(parent)
			local other = { parent = parent, key = "questID", questID = 97266, hash = "questID97266" }
			table.insert(parent.g, other)
			return other
		end
		-- Kalimdor is searched before the quest attached directly to Zones.
		if hasExtra then addQuest(f.winterspring.parent) end
		local other = hasZones and addQuest(f.zones)
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)
		local header = f.root.g[1]
		check(#data.Shortcuts == 2 and data.Shortcuts[1] == first and data.Shortcuts[2] == second,
			"retain the first copy of each saved path in order")
		check(data.Shortcuts.collapsed and not header.expanded and winter.pathVersion == 2 and zones.pathVersion == 2,
			"the header and both path versions survive a partial restore")
		check(winter.path == currentPath .. ">questID97266" and zones.path == "ROOT>headerID1>questID97266",
			"an ID fallback cannot overwrite either saved occurrence")
		return f, header, other
	end
	local partial, header, other = login(false, true, false)
	local copy = header.g[1]
	check(#header.g == 1 and copy.__shortcutSource == other and copy.__shortcut == zones,
		"only the available occurrence appears")
	partial.api.Build()
	check(#data.Shortcuts == 2 and #header.g == 1 and header.g[1] == copy,
		"an existing copy still protects its own path on rebuild")
	local _, extra = login(false, true, true)
	check(#extra.g == 1 and extra.g[1].__shortcut == zones, "skip an earlier ID match on an unsaved branch")
	local _, neither = login(false, false, true)
	check(#neither.g == 0, "two missing paths cannot both move to the same third occurrence")
	local restored, both, direct = login(true, true, false)
	check(#both.g == 2 and both.g[1].__shortcutSource == (reverse and direct or restored.quest)
		and both.g[2].__shortcutSource == (reverse and restored.quest or direct),
		"both original occurrences return in order")
end

-- A path-only record has no fallback key with which to signal a shared ID.
do
	local f = fixture()
	local moved = { path = "ROOT>other>questID97266", key = "questID", id = 97266 }
	local exact = { path = oldPath .. ">questID97266" }
	local data = { Shortcuts = { moved, exact } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	check(#data.Shortcuts == 2 and moved.path == "ROOT>other>questID97266"
		and #f.root.g[1].g == 1 and f.root.g[1].g[1].__shortcut == exact,
		"an exact path without a key and ID still takes precedence over a fallback")
end

-- Repeated copies of a single moved path agree on their replacement.
do
	local f = fixture()
	local moved = { path = "ROOT>mapID12>questID97266", key = "questID", id = 97266 }
	local duplicate = { path = "ROOT>UiMapID12>questID97266", key = "questID", id = 97266, pathVersion = 2 }
	local data = { Shortcuts = { moved, duplicate } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == moved and moved.path == currentPath .. ">questID97266"
		and f.root.g[1].g[1].__shortcutSource == f.quest, "repair a duplicated move once")
end

-- Removing the only visible occurrence must not make its missing neighbour
-- move into the vacant slot on a rebuild or on the next login. A third
-- candidate may disappear between logins, and a backup may add a duplicate.
for _,extra in ipairs({ false, true }) do
	local absent = { path = oldPath .. ">questID97266", key = "questID", id = 97266, note = "Keep me" }
	local visible = { path = "ROOT>headerID1>questID97266", key = "questID", id = 97266 }
	local data = { Shortcuts = { absent, visible } }
	local function login(missing, addCandidate)
		local f = fixture()
		if missing then table.remove(f.winterspring.g) end
		if addCandidate then
			local parent = f.winterspring.parent
			table.insert(parent.g, { parent = parent, key = "questID", questID = 97266, hash = "questID97266" })
		end
		table.insert(f.zones.g, { parent = f.zones, key = "questID", questID = 97266, hash = "questID97266" })
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)
		return f, f.root.g[1]
	end
	local first, header = login(true, extra)
	first.app.ToggleShortcut(header.g[1])
	check(#header.g == 0 and #data.Shortcuts == 1 and data.Shortcuts[1] == absent,
		"removing a shortcut leaves its absent neighbour hidden")
	check(not absent.excludedPaths and not absent.verifyHiddenPath,
		"a saved Main location needs neither ID-only exclusions nor hidden verification")
	table.insert(data.Shortcuts, { path = oldPath .. ">questID97266", key = "questID", id = 97266 })
	local _, again = login(true)
	check(#again.g == 0 and #data.Shortcuts == 1 and absent.requireExactPath and absent.path == currentPath .. ">questID97266",
		"the conflict survives a reload after the other shortcut was removed")
	local back, restored = login(false)
	check(#restored.g == 1 and restored.g[1].__shortcutSource == back.quest and absent.requireExactPath == nil,
		"clear the conflict when the saved path returns")
	check(absent.key == "questID" and absent.id == 97266 and absent.pathVersion == 2 and absent.note == "Keep me",
		"keep the reference and unrelated saved metadata")
end

-- Two distinct map shortcuts must never share the same hidden substitute.
do
	local f = fixture()
	table.remove(f.winterspring.parent.g)
	local a = { path = oldPath, key = "mapID", id = 83 }
	local b = { path = "ROOT>UiMapID83", key = "UiMapID", id = 83, pathVersion = 2 }
	local data = { Shortcuts = { a, b } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	check(#f.root.g[1].g == 0 and #data.Shortcuts == 2 and a.path == currentPath and b.path == "ROOT>UiMapID83",
		"retain both original map paths while only a hidden group exists")
end

-- Several search hits alone are not a conflict between saved shortcuts.
do
	local f = fixture()
	table.insert(f.zones.g, { parent = f.zones, key = "questID", questID = 97266, hash = "questID97266" })
	local moved = { path = "ROOT>other>questID97266", key = "questID", id = 97266 }
	f.events.OnSavedVariablesAvailable({}, { Shortcuts = { moved } })
	f.api.Add(f.root)
	check(#f.root.g[1].g == 0 and moved.requireExactPath == nil, "wait for a unique destination")
	table.remove(f.zones.g)
	f.api.Build()
	check(moved.path == currentPath .. ">questID97266" and #f.root.g[1].g == 1,
		"an unopposed move can still be repaired later")
end

-- A hidden substitute can be saved from a popout while the Main list lacks
-- the map. Only the shortcut with that exact path should use the hidden row.
do
	local data = {}
	local function login(main, missingHidden)
		local f = fixture()
		if not main then table.remove(f.winterspring.parent.g) end
		if missingHidden then table.remove(f.hidden.g, 1) end
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)
		return f, f.root.g[1]
	end
	local first, header = login(true)
	first.app.ToggleShortcut(first.winterspring)
	check(#header.g == 1 and #data.Shortcuts == 1, "save the original map")
	local absent, partial = login(false)
	check(#partial.g == 1 and partial.g[1].__shortcutSource == absent.hidden.g[1]
		and data.Shortcuts[1].path == currentPath, "borrow the hidden map without rewriting the shortcut")
	absent.app.ToggleShortcut({ text = "Winterspring", hash = "UiMapID83", key = "UiMapID", UiMapID = 83 })
	local main, hidden = data.Shortcuts[1], data.Shortcuts[2]
	check(#data.Shortcuts == 2 and #partial.g == 1 and partial.g[1].__shortcut == hidden
		and hidden.path == "HIDDEN>UiMapID83" and main.requireExactPath, "the exact shortcut displaces a borrowed copy")
	hidden.requireExactPath = true  -- An earlier build could mark both records during the conflict.
	local again, reloaded = login(false)
	local copy = reloaded.g[1]
	check(#reloaded.g == 1 and #data.Shortcuts == 2 and copy.__shortcutSource == again.hidden.g[1]
		and copy.__shortcut == hidden and not hidden.requireExactPath, "restore the exact hidden path and clear its flag")
	copy.expanded = true
	again.api.Build()
	check(reloaded.g[1] == copy and copy.expanded, "an unchanged hidden row retains its expansion state")
	local back, both = login(true)
	check(#both.g == 2 and both.g[1].__shortcutSource == back.winterspring and both.g[2].__shortcutSource == back.hidden.g[1]
		and not main.requireExactPath, "restore the distinct Main and hidden paths in order")
	back.app.ToggleShortcut(both.g[1])
	check(#both.g == 1 and #data.Shortcuts == 1 and data.Shortcuts[1] == hidden
		and both.g[1].__shortcutSource == back.hidden.g[1], "removing the Main shortcut leaves its hidden neighbour")
	local last, only = login(false)
	check(#only.g == 1 and only.g[1].__shortcutSource == last.hidden.g[1] and #data.Shortcuts == 1,
		"the remaining hidden shortcut still appears after login")
	local returned, single = login(true)
	check(#single.g == 1 and single.g[1].__shortcutSource == returned.hidden.g[1]
		and hidden.path == "HIDDEN>UiMapID83", "the removed Main shortcut cannot displace a manually saved hidden path")
	returned.app.ToggleShortcut(returned.winterspring)
	check(#single.g == 2 and #data.Shortcuts == 2 and single.g[2].__shortcutSource == returned.winterspring,
		"the original Main row adds an independent shortcut again")
	returned.app.ToggleShortcut(returned.winterspring)
	-- An older backup can precede the manual record. Keep its metadata and
	-- the user's explicit choice even if the hidden tree is temporarily absent.
	local fragment = { path = "HIDDEN>mapID83", note = "first" }
	table.insert(data.Shortcuts, 1, fragment)
	local away, empty = login(true, true)
	check(#empty.g == 0 and #data.Shortcuts == 1 and data.Shortcuts[1] == fragment and fragment.note == "first"
		and fragment.path == hidden.path and fragment.keepHiddenPath and fragment.key == "UiMapID" and fragment.id == 83,
		"a missing hidden row retains its lookup fields and has no Main substitute")
	away.app.ToggleShortcut(away.winterspring)
	check(#empty.g == 1 and empty.g[1].__shortcutSource == away.winterspring and #data.Shortcuts == 2,
		"the unavailable hidden shortcut makes no claim on the Main row")
	local final, restored = login(true)
	check(#restored.g == 2 and restored.g[1].__shortcutSource == final.hidden.g[1]
		and restored.g[2].__shortcutSource == final.winterspring, "the hidden choice survives backup deduplication")
end

-- The root is part of the path. Both spellings of the Main root are valid,
-- and a later hidden result can have the same leaf hash as a top-level map.
do
	local f = fixture()
	f.root.hash = "ROOTNOKEY"
	local map = table.remove(f.winterspring.parent.g)
	map.parent = f.root
	table.insert(f.root.g, map)
	local exact = f.hidden.g[1]
	local alternate = { parent = f.hidden, hash = "headerID2" }
	alternate.g = { { parent = alternate, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" } }
	table.insert(f.hidden.g, 1, alternate)
	local hidden = { path = "HIDDEN>UiMapID83", key = "UiMapID", id = 83, requireExactPath = true }
	local main = { path = "ROOT>UiMapID83" }
	local other = { path = "UNKNOWN>UiMapID83", key = "UiMapID", id = 83, requireExactPath = true }
	local data = { Shortcuts = { hidden, main, other } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local links = f.root.g[1].g
	check(#links == 2 and links[1].__shortcutSource == exact and links[2].__shortcutSource == map,
		"check every candidate against the complete saved path")
	check(not hidden.requireExactPath and other.requireExactPath, "only exact roots release protected paths")
	-- A new backup with no match cannot choose between two hidden rows by order.
	table.remove(f.root.g)
	local missing = { path = currentPath, key = "UiMapID", id = 83 }
	data.Shortcuts[1], data.Shortcuts[2], data.Shortcuts[3] = missing, nil, nil
	f.api.Build()
	check(#f.root.g[1].g == 0 and not missing.requireExactPath, "skip an ambiguous hidden substitute without locking it")
	local keyOnly = { key = "UiMapID", id = 83 }
	data.Shortcuts[1] = keyOnly
	f.api.Build()
	check(#f.root.g[1].g == 0 and not keyOnly.path, "a restored key alone cannot choose between hidden occurrences")
end

-- A key-only backup can resolve to the same hidden path as a saved shortcut.
-- A missing Main List entry may borrow that row only until its owner returns.
for _,keyFirst in ipairs({ true, false }) do
	local f = fixture()
	table.remove(f.winterspring.parent.g)
	local keyOnly = { key = "mapID", id = 83 }
	local hidden = { key = "UiMapID", id = 83, path = "HIDDEN>UiMapID83", pathVersion = 2 }
	local main = { key = "UiMapID", id = 83, path = currentPath, pathVersion = 2 }
	local first, second = keyFirst and keyOnly or hidden, keyFirst and hidden or keyOnly
	local data = { Shortcuts = { main, first, second } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local links = f.root.g[1].g
	check(#data.Shortcuts == 2 and data.Shortcuts[1] == main and data.Shortcuts[2] == first
		and first.path == hidden.path, "deduplicate the recovered hidden path in the original order")
	check(#links == 1 and links[1].__shortcut == first and links[1].__shortcutSource == f.hidden.g[1]
		and main.path == currentPath, "one hidden row belongs to the matching shortcut")
end

-- A substitute must give way when the original branch appears on a later rebuild.
do
	local f = fixture()
	local map = table.remove(f.winterspring.parent.g)
	f.events.OnSavedVariablesAvailable({}, { Shortcuts = { { path = currentPath, key = "UiMapID", id = 83 } } })
	f.api.Add(f.root)
	table.insert(map.parent.g, map)
	f.api.Build()
	check(f.root.g[1].g[1].__shortcutSource == map, "switch a borrowed copy back to its original source")
end

-- Complementary backups must retain the first entry and its position, even
-- when only the later record can resolve the hidden source during this login.
for _,keyFirst in ipairs({ false, true }) do
	for _,legacy in ipairs({ false, true }) do
		for _,part in ipairs({ "path", "key", "id" }) do
			local key = legacy and "mapID" or "UiMapID"
			local path = { path = "HIDDEN>" .. key .. "83", note = "path", requireExactPath = true }
			if part == "key" then path.key = key elseif part == "id" then path.id = 83 end
			local keyed = { key = "UiMapID", id = 83, pathVersion = 2, note = "keyed" }
			if not legacy then path.pathVersion = 2 end
			local first, second = keyFirst and keyed or path, keyFirst and path or keyed
			local other = { path = "ROOT>headerID1", key = "headerID", id = 1 }
			local data = { Shortcuts = { first, other, second, collapsed = true }, OneTimeFixes = { UpgradeUiMapData = 1 } }
			for login=1,2 do
				local f = fixture()
				table.remove(f.winterspring.parent.g)
				f.events.OnSavedVariablesAvailable({}, data)
				f.api.Add(f.root)
				local header = f.root.g[1]
				check(#data.Shortcuts == 2 and data.Shortcuts[1] == first and data.Shortcuts[2] == other
					and first.note == (keyFirst and "keyed" or "path") and not header.expanded,
					"preserve the first fragment, metadata, header and order")
				check(first.path == "HIDDEN>UiMapID83" and first.key == "UiMapID" and first.id == 83
					and not first.requireExactPath and #header.g == 2 and header.g[1].__shortcutSource == f.hidden.g[1],
					"the combined record is immediately visible and survives a reload")
			end
		end
	end
end

-- Two unmarked copies of one legacy path must follow the same move, even
-- when only the second copy has the lookup fields and both trees are loaded.
do
	local f = fixture()
	local partial = { path = "HIDDEN>mapID83", id = 83 }
	local complete = { path = "HIDDEN>UiMapID83", key = "UiMapID", id = 83, pathVersion = 2 }
	local data = { Shortcuts = { partial, complete } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local links = f.root.g[1].g
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == partial and partial.path == currentPath
		and partial.key == "UiMapID" and #links == 1 and links[1].__shortcutSource == f.winterspring,
		"combine the original hidden path before choosing a single Main destination")
end

-- Only an exact Main path can promote its root key to the generated hash.
-- Try both event orders, an alias added after load, and unrelated roots.
for _,early in ipairs({ false, true }) do
	local f = fixture()
	f.root.hash = "ROOTNOKEY"
	local current = "ROOTNOKEY>headerID1>UiMapID12>UiMapID83"
	local alias = { path = oldPath, key = "mapID", id = 83 }
	local literal = { path = current, key = "UiMapID", id = 83, pathVersion = 2 }
	local other = { path = "OTHER>headerID1>UiMapID12>UiMapID83" }
	local missing = { path = "ROOT>missing" }
	local future = { path = oldPath, key = "mapID", id = 83, pathVersion = 3 }
	local data = { Shortcuts = { alias, literal, other, missing, future } }
	if early then f.api.Add(f.root) end
	f.events.OnSavedVariablesAvailable({}, data)
	if not early then f.api.Add(f.root) end
	local header = f.root.g[1]
	check(#header.g == 1 and #data.Shortcuts == 4 and data.Shortcuts[1] == alias and alias.path == current,
		"deduplicate confirmed aliases under the Main hash")
	check(other.path == "OTHER>headerID1>UiMapID12>UiMapID83" and missing.path == "ROOT>missing"
		and future.path == oldPath and future.pathVersion == 3, "leave other roots, unknown paths and versions alone")
	alias.path = currentPath
	f.app.ToggleShortcut(f.winterspring)
	check(#data.Shortcuts == 3 and #header.g == 0 and data.Shortcuts[3] == future,
		"toggling the Main row also removes an alias restored after load")
end

-- An ID-only backup has no way to distinguish these two Main occurrences.
-- Search order must not decide whether it is merged into the saved quest.
for _,otherFirst in ipairs({ false, true }) do
	local f = fixture()
	local other = { parent = f.zones, key = "questID", questID = 97266, hash = "questID97266" }
	local index = otherFirst and 1 or 2
	table.insert(f.zones.g, index, other)
	local exact = { path = currentPath .. ">questID97266", key = "questID", id = 97266 }
	local pending = { key = "questID", id = 97266 }
	local data = { Shortcuts = { exact, pending } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local header = f.root.g[1]
	check(#data.Shortcuts == 2 and data.Shortcuts[2] == pending and not pending.path
		and #header.g == 1 and header.g[1].__shortcut == exact, "wait for an unambiguous Main source")
	table.remove(f.zones.g, index)
	f.api.Build()
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == exact and #header.g == 1,
		"merge the backup when only one Main occurrence remains")
end

-- A cached hidden row identifies its own occurrence. A detached popout
-- cannot choose between two hidden rows, and still prefers Main if present.
for _,reverse in ipairs({ false, true }) do
	local f, data = fixture(), {}
	local main = table.remove(f.winterspring.parent.g)
	local first = f.hidden.g[1]
	local branch = { parent = f.hidden, hash = "headerID5" }
	local second = { parent = branch, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" }
	branch.g = { second }
	table.insert(f.hidden.g, reverse and 1 or 2, branch)
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local detached = { key = "UiMapID", UiMapID = 83, hash = "UiMapID83" }
	f.app.ToggleShortcut(detached)
	check(#data.Shortcuts == 0, "do not guess which hidden occurrence a popout means")
	f.app.ToggleShortcut(second)
	f.app.ToggleShortcut(first)
	local header = f.root.g[1]
	check(#data.Shortcuts == 2 and #header.g == 2 and header.g[1].__shortcutSource == second
		and header.g[2].__shortcutSource == first, "add each clicked hidden row in either search order")
	f.app.ToggleShortcut(second)
	check(#data.Shortcuts == 1 and header.g[1].__shortcutSource == first, "remove only the selected occurrence")
	f.app.ToggleShortcut(first)
	table.insert(main.parent.g, main)
	f.app.ToggleShortcut(detached)
	check(#data.Shortcuts == 1 and header.g[1].__shortcutSource == main, "a popout still prefers Main")
end

-- Master saved both paths without a marker. Removing Main identifies the
-- hidden choice, even if it cannot be confirmed until a later login.
for _,absent in ipairs({ false, true }) do
	local main = { key = "mapID", id = 83, path = oldPath }
	local hidden = { key = "mapID", id = 83, path = "HIDDEN>mapID83" }
	local data = { Shortcuts = { main, hidden } }
	local function login(missing)
		local f = fixture()
		if missing then table.remove(f.hidden.g, 1) end
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)
		return f, f.root.g[1]
	end
	local f, header = login(absent)
	check(not hidden.keepHiddenPath and not hidden.verifyHiddenPath,
		"loading two legacy paths alone preserves the old format")
	f.app.ToggleShortcut(absent and f.winterspring or header.g[1])
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == hidden and (not absent or not hidden.keepHiddenPath),
		"wait for a missing hidden source before identifying its path")
	check(not hidden.excludedPaths and (not absent or hidden.verifyHiddenPath == true),
		"a complete hidden path needs only a flag while its source is missing")
	for i=1,2 do
		f, header = login()
		check(#header.g == 1 and header.g[1].__shortcutSource == f.hidden.g[1] and hidden.keepHiddenPath
			and not hidden.verifyHiddenPath and not hidden.excludedPaths,
			"the legacy hidden shortcut survives removal of its Main neighbour")
	end
	f.app.ToggleShortcut(f.winterspring)
	check(#header.g == 2 and #data.Shortcuts == 2, "Main can be added again independently")
end

-- The copy of an absent Main shortcut only borrows its hidden source.
-- Removing that copy must use the saved location, including late backups.
do
	local main = { key = "mapID", id = 83, path = oldPath }
	local f, data = fixture(), { Shortcuts = { main } }
	table.remove(f.winterspring.parent.g)
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local header = f.root.g[1]
	check(header.g[1].__shortcutSource == f.hidden.g[1] and not main.keepHiddenPath,
		"borrowing a hidden row does not save a hidden choice")
	table.insert(data.Shortcuts, { path = oldPath, key = "mapID", id = 83 })
	f.app.ToggleShortcut(header.g[1])
	check(#header.g == 0 and #data.Shortcuts == 0, "remove the saved path behind a borrowed row")
end

-- Backups can add duplicates after the last rebuild. Both ways of
-- removing the row must also remove aliases, but leave future data alone.
for _,copy in ipairs({ false, true }) do
	local f, data = fixture(), {}
	f.root.hash = "ROOTNOKEY"
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	f.app.ToggleShortcut(f.winterspring)
	local path = data.Shortcuts[1].path
	local future = { path = path, key = "UiMapID", id = 83, pathVersion = 3 }
	table.insert(data.Shortcuts, { path = oldPath, key = "mapID", id = 83 })
	table.insert(data.Shortcuts, { path = path, pathVersion = 2 })
	table.insert(data.Shortcuts, future)
	f.app.ToggleShortcut(copy and f.root.g[1].g[1] or f.winterspring)
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == future and #f.root.g[1].g == 0,
		"one click removes all readable copies of the same path")
end

-- A pending backup should not recreate either of two explicitly removed
-- shortcuts. A third occurrence remains eligible if it later becomes unique.
for _,reverse in ipairs({ false, true }) do
	local winter = { key = "questID", id = 97266, path = oldPath .. ">questID97266" }
	local zones = { key = "questID", id = 97266, path = "ROOT>headerID1>questID97266" }
	local pending = { key = "questID", id = 97266 }
	local future = { key = "questID", id = 97266, pathVersion = 3 }
	local other = { key = "questID", id = 97267 }
	local data = { Shortcuts = { winter, pending, zones, future, other } }
	local function login(showWinter, showZones, showThird)
		local f = fixture()
		if not showWinter then table.remove(f.winterspring.g) end
		local function addQuest(parent)
			table.insert(parent.g, { parent = parent, key = "questID", questID = 97266, hash = "questID97266" })
		end
		if showZones then addQuest(f.zones) end
		if showThird then addQuest(f.root) end
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)
		return f, f.root.g[1]
	end
	local f, header = login(true, true)
	f.app.ToggleShortcut(header.g[reverse and 2 or 1])
	check(#header.g == 1 and not pending.path, "the ambiguous backup remains pending after one removal")
	f.app.ToggleShortcut(header.g[1])
	check(#header.g == 0 and #data.Shortcuts == 3 and data.Shortcuts[1] == pending
		and not future.excludedPaths and not other.excludedPaths, "leave other IDs and versions untouched")
	for _,winterOnly in ipairs({ false, true }) do
		local _, restored = login(winterOnly, not winterOnly)
		check(#restored.g == 0 and not pending.path, "a removed occurrence cannot return through an ID-only backup")
	end
	local _, third = login(false, false, true)
	check(#third.g == 1 and pending.path == "ROOT>questID97266" and not pending.excludedPaths,
		"release the exclusions when a different occurrence resolves the backup")
end

-- A restored hidden backup can arrive after the last rebuild. Deleting
-- Main must keep that exact path, even when an earlier duplicate replaces
-- the displayed record or another hidden map appears first in the cache.
for _,scenario in ipairs({ "late", "duplicate first", "missing" }) do
	for _,copy in ipairs({ false, true }) do
		local data = { Shortcuts = { { key = "mapID", id = 83, path = oldPath } } }
		if scenario == "duplicate first" then
			table.insert(data.Shortcuts, { key = "mapID", id = 83, path = "HIDDEN>mapID83" })
		end
		local function login(missing)
			local f = fixture()
			local exact = f.hidden.g[1]
			if missing then table.remove(f.hidden.g, 1) end
			local branch = { parent = f.hidden, hash = "headerID5" }
			branch.g = { { parent = branch, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" } }
			table.insert(f.hidden.g, 1, branch)
			f.events.OnSavedVariablesAvailable({}, data)
			f.api.Add(f.root)
			return f, f.root.g[1], exact
		end
		local f, header, exact = login(scenario == "missing")
		local backup = { key = "mapID", id = 83, path = "HIDDEN>mapID83" }
		table.insert(data.Shortcuts, scenario == "duplicate first" and 1 or 2, backup)
		f.app.ToggleShortcut(copy and header.g[1] or f.winterspring)
		check(#data.Shortcuts == 1 and data.Shortcuts[1] == backup and backup.path == "HIDDEN>UiMapID83",
			"never rewrite a late hidden path to the Main shortcut being removed")
		if scenario == "missing" then
			check(#header.g == 0 and backup.verifyHiddenPath and not backup.keepHiddenPath,
				"another hidden occurrence cannot confirm this path")
		else
			check(#header.g == 1 and header.g[1].__shortcutSource == exact and backup.keepHiddenPath,
				"immediately display the matching hidden occurrence")
		end
		for i=1,2 do
			f, header, exact = login()
			check(#header.g == 1 and header.g[1].__shortcutSource == exact and backup.keepHiddenPath
				and not backup.verifyHiddenPath and backup.path == "HIDDEN>UiMapID83",
				"confirm the original hidden path and keep it across logins")
		end
	end
end

-- A late Main backup may itself be unavailable, and a newer format may use
-- the same ID. Neither should be reclassified as a hidden shortcut.
do
	local f, data = fixture(), {}
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	f.app.ToggleShortcut(f.winterspring)
	local other = { key = "mapID", id = 83, path = "ROOT>mapID83" }
	local future = { key = "UiMapID", id = 83, path = "OTHER>UiMapID83", pathVersion = 3 }
	table.insert(data.Shortcuts, other)
	table.insert(data.Shortcuts, future)
	f.app.ToggleShortcut(f.winterspring)
	check(#f.root.g[1].g == 0 and other.path == "ROOT>UiMapID83" and not other.verifyHiddenPath
		and not other.keepHiddenPath, "do not redirect a missing Main occurrence to the removed path")
	check(future.pathVersion == 3 and future.path == "OTHER>UiMapID83" and not future.verifyHiddenPath
		and not future.keepHiddenPath and not future.requireExactPath, "skip unknown formats")
	local map = { parent = f.root, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" }
	table.insert(f.root.g, map)
	f.api.Build()
	check(#f.root.g[1].g == 1 and f.root.g[1].g[1].__shortcutSource == map and not other.requireExactPath,
		"the other Main occurrence returns at its own location")
end

-- A missing Main row can borrow the only hidden occurrence before a
-- backup arrives. Removing the copy must respect the saved Main path,
-- whether the backup names that borrowed row or a different hidden one.
-- A key-only backup can also identify the sole hidden row at this point.
for _,mode in ipairs({ "borrowed", "other", "key only" }) do
	local other = mode == "other"
	local f = fixture()
	f.root.hash = "ROOTNOKEY"
	table.remove(f.winterspring.parent.g)
	local mainPath = other and oldPath or oldPath:gsub("^ROOT", f.root.hash)
	local data = { Shortcuts = { { key = "mapID", id = 83, path = mainPath } } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local header = f.root.g[1]
	check(header.g[1].__shortcutSource == f.hidden.g[1], "the Main shortcut temporarily borrows the hidden row")
	local path = other and "HIDDEN>headerID5>mapID83" or "HIDDEN>mapID83"
	local backup = { key = "mapID", id = 83 }
	if mode ~= "key only" then backup.path = path end
	table.insert(data.Shortcuts, backup)
	f.app.ToggleShortcut(header.g[1])
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == backup and backup.path == path:gsub("mapID", "UiMapID")
		and not backup.excludedPaths,
		"remove the Main path without replacing the late hidden backup")
	if other then
		check(#header.g == 0 and backup.verifyHiddenPath and not backup.keepHiddenPath,
			"a different hidden path must wait for its own source")
	else
		check(#header.g == 1 and header.g[1].__shortcut == backup and backup.keepHiddenPath,
			"the borrowed source now belongs to its own shortcut")
	end
	local back = fixture()
	local branch = { parent = back.hidden, hash = "headerID5" }
	branch.g = { { parent = branch, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" } }
	table.insert(back.hidden.g, branch)
	back.events.OnSavedVariablesAvailable({}, data)
	back.api.Add(back.root)
	local rows = back.root.g[1].g
	check(#rows == 1 and rows[1].__shortcutSource == (other and branch.g[1] or back.hidden.g[1])
		and backup.keepHiddenPath and not backup.verifyHiddenPath, "Main cannot displace the hidden backup on login")
end

-- A late backup can split the key and ID across two copies of the same
-- path. Protect the combined entry before a fallback can replace its path
-- with the Main row being removed. Vary the fragment order and click target.
for _,location in ipairs({ "hidden", "absent hidden", "absent Main" }) do
	for _,idFirst in ipairs({ false, true }) do
		local f = fixture()
		f.root.hash = "ROOTNOKEY"
		if location == "absent hidden" then table.remove(f.hidden.g, 1) end
		local data = { Shortcuts = { { key = "mapID", id = 83, path = oldPath }, collapsed = true } }
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)

		local main = location == "absent Main"
		local prefix = main and (idFirst and "ROOT" or f.root.hash) or "HIDDEN"
		local path = prefix .. ">UiMapID83"
		local keyed = { path = prefix .. ">mapID83", key = "mapID", note = "key" }
		local numbered = { path = path, id = 83, pathVersion = 2, note = "id" }
		local first, last = idFirst and numbered or keyed, idFirst and keyed or numbered
		local other = { path = "HIDDEN>UiMapID99", key = "UiMapID", id = 99 }
		local future = { path = path, key = "UiMapID", id = 83, pathVersion = 3 }
		local pending = { key = "mapID", id = 83 }
		for _,entry in ipairs({ first, other, last, future, pending }) do table.insert(data.Shortcuts, entry) end
		local header = f.root.g[1]
		f.app.ToggleShortcut(idFirst and header.g[1] or f.winterspring)
		check(first.path == path and first.key == "UiMapID" and first.id == 83 and first.pathVersion == 2,
			"protect the restored " .. location .. " path after combining its fields")
		check(#data.Shortcuts == 4 and data.Shortcuts[1] == first and data.Shortcuts[2] == other
			and first.note == (idFirst and "id" or "key") and not header.expanded,
			"retain the first fragment's position, settings and the collapsed header")
		check(data.Shortcuts[3] == future and not future.verifyHiddenPath and not future.requireExactPath
			and not other.keepHiddenPath and not pending.path and pending.excludedPaths[f.app.GenerateSourceHash(f.winterspring)],
			"exclude the removed path only for a matching key-only backup, leaving other IDs and versions alone")
		check(first.removedPaths[f.app.GenerateSourceHash(f.winterspring)] and not other.removedPaths
			and not future.removedPaths and not pending.removedPaths,
			"record the removal on the matching complete shortcut after merging its fields")
		if location == "hidden" then
			check(#header.g == 2 and header.g[1].__shortcutSource == f.hidden.g[1] and first.keepHiddenPath,
				"display the exact hidden source immediately")
		else
			check(#header.g == 1 and header.g[1].__shortcut == other
				and ((main and first.requireExactPath) or (not main and first.verifyHiddenPath)),
				"wait for the missing occurrence instead of reusing the removed Main row")
		end
		local back = fixture()
		back.root.hash = "ROOTNOKEY"
		local target = back.hidden.g[1]
		if main then
			target = { parent = back.root, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" }
			table.insert(back.root.g, target)
		end
		back.events.OnSavedVariablesAvailable({}, data)
		back.api.Add(back.root)
		local rows = back.root.g[1].g
		check(#rows == 2 and rows[1].__shortcutSource == target and first.path == back.app.GenerateSourceHash(target)
			and not first.requireExactPath and not first.verifyHiddenPath, "recover the exact restored location on login")
	end
end

-- Only unversioned backups used mapID for UI maps. Combine histories for
-- the same location, keeping literal hashes in current and future formats.
for _,reverse in ipairs({ false, true }) do
	local f = fixture()
	table.remove(f.hidden.g, 1)
	local path = "ROOT>headerID2>UiMapID83"
	local legacy = { key = "mapID", id = 83, path = "ROOT>headerID2>mapID83", removedPaths = { [oldPath] = true } }
	local current = { key = "UiMapID", id = 83, path = path, pathVersion = 2, removedPaths = { [oldPath] = true } }
	local other = { key = "questID", id = 83, path = path, removedPaths = { unrelated = true } }
	local future = { key = "mapID", id = 83, path = path, pathVersion = 3, removedPaths = { [oldPath] = true } }
	local first, last = reverse and current or legacy, reverse and legacy or current
	local data = { Shortcuts = { first, last, other, future }, OneTimeFixes = { UpgradeUiMapData = 1 } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	check(#data.Shortcuts == 2 and data.Shortcuts[1] == first and first.path == path and #f.root.g[1].g == 0,
		"a late master backup excludes the removed UI location in either merge order")
	check(first.removedPaths[currentPath] and first.removedPaths[oldPath] and not first.removedPaths.unrelated,
		"merge compatible histories without converting a literal version 2 mapID")
	check(data.Shortcuts[2] == future and future.key == "mapID" and future.removedPaths[oldPath]
		and not future.removedPaths[currentPath], "leave future history keys untouched")
end

-- The player has manually added a removed location again. Its path must
-- not compete with its former neighbour's one remaining destination.
do
	local f = fixture()
	local nextMap = { parent = f.root, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" }
	table.insert(f.root.g, nextMap)
	local restored = { path = oldPath, key = "mapID", id = 83 }
	local moved = { path = "ROOT>headerID2>mapID83", key = "mapID", id = 83, removedPaths = { [oldPath] = true } }
	local data = { Shortcuts = { restored, moved } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	local rows = f.root.g[1].g
	check(#rows == 2 and rows[1].__shortcutSource == f.winterspring and rows[2].__shortcutSource == nextMap
		and moved.path == "ROOT>UiMapID83" and not moved.requireExactPath,
		"an excluded path cannot claim the re-added shortcut or make a move ambiguous")
end

-- Removing an older Main shortcut through its copy could save ROOT in
-- the history. The removed row may be absent when that history upgrades.
do
	local original = "ROOTNOKEY>headerID2>UiMapID83"
	local kept = { key = "mapID", id = 83, path = "ROOTNOKEY>headerID2>mapID83", removedPaths = { [oldPath] = true } }
	local future = { key = "mapID", id = 83, path = oldPath, pathVersion = 3, removedPaths = { [oldPath] = true } }
	local data = { Shortcuts = { kept, future } }
	local function login(showRemoved, showNew)
		local f = fixture()
		f.root.hash = "ROOTNOKEY"
		if not showRemoved then table.remove(f.winterspring.parent.g) end
		table.remove(f.hidden.g, 1)
		local new = { parent = f.zones, key = "UiMapID", UiMapID = 83, hash = "UiMapID83" }
		if showNew then table.insert(f.zones.g, new) end
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)
		return f.root.g[1].g, new
	end
	local rows = login(false, false)
	check(#rows == 0 and kept.path == original and kept.removedPaths[currentPath],
		"upgrade map hashes without guessing the root of a missing occurrence")
	rows = login(true, false)
	check(#rows == 0 and kept.path == original, "the confirmed Main alias is still a removed location")
	local moved, target = login(true, true)
	check(#moved == 1 and moved[1].__shortcutSource == target and kept.path == "ROOTNOKEY>headerID1>UiMapID83",
		"the alias excludes only its full tail, leaving a different Main location eligible")
	check(future.path == oldPath and future.removedPaths[oldPath] and not future.removedPaths[currentPath],
		"future versions retain their original root and map hashes")
end

-- A hidden row with the same tail as a removed Main alias can still be
-- borrowed. It cannot establish that the stored Main location exists.
do
	local f = fixture()
	f.root.hash = "ROOTNOKEY"
	table.remove(f.winterspring.parent.g)
	local kept = { key = "mapID", id = 83, path = oldPath, removedPaths = { ["ROOT>mapID83"] = true } }
	f.events.OnSavedVariablesAvailable({}, { Shortcuts = { kept } })
	f.api.Add(f.root)
	local rows = f.root.g[1].g
	check(#rows == 1 and rows[1].__shortcutSource == f.hidden.g[1] and kept.path == currentPath,
		"do not compare a hidden source under the Main root key")
end

-- Save two locations, remove the first, then deliberately add it back.
-- If the second goes missing, removing the first again must not take away
-- a borrowed row or prevent a later move to a unique third location.
for _,borrow in ipairs({ false, true }) do
	local data = {}
	local app, rows, header = loginWithQuest(data, { 2, 3 })
	for _,id in ipairs({ 2, 3, 2, 2 }) do app.ToggleShortcut(rows[id]) end
	local kept = data.Shortcuts[1]
	local original = kept.path
	app, rows, header = loginWithQuest(data, { 2 }, borrow)
	app.ToggleShortcut(borrow and header.g[2] or rows[2])
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == kept and not kept.requireExactPath
		and kept.path == original, "removing an already excluded location creates no new conflict")
	if borrow then
		check(#header.g == 1 and header.g[1].__shortcutSource == rows.hidden, "keep the borrowed row visible")
		app, rows, header = loginWithQuest(data, { 2 }, true)
		check(#header.g == 1 and header.g[1].__shortcutSource == rows.hidden and kept.path == original,
			"the same hidden source remains available after login")
	end
	app, rows, header = loginWithQuest(data, { 2, 4 })
	check(#header.g == 1 and header.g[1].__shortcutSource == rows[4] and kept.path == app.GenerateSourceHash(rows[4]),
		"a different Main location can still replace the missing one")
end

-- A master backup may have recorded the root key before the player added
-- the same Main location again using its generated hash.
do
	local f = fixture()
	f.root.hash = "ROOTNOKEY"
	local kept = { key = "mapID", id = 83, path = "ROOT>headerID2>mapID83", removedPaths = { [oldPath] = true } }
	local data = { Shortcuts = { kept } }
	f.events.OnSavedVariablesAvailable({}, data)
	f.api.Add(f.root)
	f.app.ToggleShortcut(f.winterspring)
	f.app.ToggleShortcut(f.winterspring)
	local rows = f.root.g[1].g
	check(#rows == 1 and rows[1].__shortcutSource == f.hidden.g[1] and not kept.requireExactPath,
		"the same Main alias is excluded during lookup and repeated removal")
end

-- A late neighbour may have excluded the borrowed source, but never
-- the Main path behind it. This is still the first removal of that path.
do
	local data = {}
	local app, rows, header = loginWithQuest(data, { 2 })
	app.ToggleShortcut(rows[2])
	app, rows, header = loginWithQuest(data, {}, true)
	local kept = { key = "questID", id = 42, path = "ROOT>headerID3>questID42",
		removedPaths = { [app.GenerateSourceHash(rows.hidden)] = true } }
	table.insert(data.Shortcuts, kept)
	app.ToggleShortcut(header.g[1])
	check(kept.requireExactPath and #header.g == 0, "a borrowed row cannot stand in for the removed Main path")
end

-- An earlier conflict may still be active, or another backup may claim
-- the substitute during this rebuild. Neither lock can be bypassed.
for _,locked in ipairs({ false, true }) do
	local path = "ROOT>headerID2>questID42"
	local kept = { key = "questID", id = 42, path = "ROOT>headerID3>questID42",
		removedPaths = { [path] = true }, requireExactPath = locked or nil }
	local data = { Shortcuts = { kept, { key = "questID", id = 42, path = path } } }
	local app, rows, header = loginWithQuest(data, { 2 }, true)
	if not locked then
		table.insert(data.Shortcuts, { key = "questID", id = 42, path = app.GenerateSourceHash(rows.hidden) })
	end
	app.ToggleShortcut(rows[2])
	check(kept.requireExactPath and (locked and #header.g == 0 or not locked and #header.g == 1
		and header.g[1].__shortcut ~= kept), "retain existing and independently detected conflicts")
end

-- An older save can exclude a Main location without pinning the surviving
-- hidden shortcut. Its source may disappear before or after the player
-- removes that Main location again. Both timings must allow the same moves.
for _,present in ipairs({ false, true }) do
	local kept = { key = "mapID", id = 83, path = "HIDDEN>mapID83", removedPaths = { [oldPath] = true } }
	local data = { Shortcuts = { kept } }
	local function login(location)
		local f = fixture()
		f.root.hash = "ROOTNOKEY" -- The old removal used the Main root key.
		local map = f.hidden.g[1]
		if location == "borrow" then
			f.hidden.hash = "OTHER" -- A different hidden list contains the only substitute.
		elseif location == "move" then
			table.remove(f.hidden.g, 1)
			map.parent = f.root
			table.insert(f.root.g, map)
		end
		f.events.OnSavedVariablesAvailable({}, data)
		f.api.Add(f.root)
		return f, f.root.g[1], map
	end
	local f, header, source = login(present and "original" or "borrow")
	f.app.ToggleShortcut(f.winterspring)
	check(#data.Shortcuts == 2 and data.Shortcuts[1] == kept and #header.g == 2
		and header.g[1].__shortcut == kept and header.g[2].__shortcut == data.Shortcuts[2]
		and header.g[2].__shortcutSource == f.winterspring, "add the Main shortcut back alongside the hidden one")
	f.app.ToggleShortcut(present and header.g[2] or f.winterspring)
	check(#data.Shortcuts == 1 and data.Shortcuts[1] == kept and kept.removedPaths[currentPath],
		"remove only the Main shortcut and retain its earlier root-key history")
	check(#header.g == 1 and header.g[1].__shortcutSource == source and not kept.verifyHiddenPath
		and not kept.keepHiddenPath, "repeating a removal must not pin a legacy hidden shortcut")
	local _, borrowed, hidden = login("borrow")
	check(#borrowed.g == 1 and borrowed.g[1].__shortcutSource == hidden and kept.path == "HIDDEN>UiMapID83",
		"continue borrowing the unique hidden substitute without rewriting the original path")
	local back, moved, target = login("move")
	check(#moved.g == 1 and moved.g[1].__shortcutSource == target and kept.path == back.app.GenerateSourceHash(target),
		"accept a unique new Main location after the hidden source disappears")
end

print(("shortcuts: %d assertions passed"):format(total))
