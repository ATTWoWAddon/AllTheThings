-- Run from the repository root with lua5.1 tests/ui-map-tool-migration.lua.
-- Replay the saved-variable event before the tools load, then exercise the
-- real window settings handlers and the Debugger's runtime class selection.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- A fresh addon environment per login keeps the saved tables and their fix
-- markers, while Refresh registers a new set of one-time fixes.
local function login(account, saved, history, profiles)
	local events = {}
	local app = {
		AddEventHandler = function(name, callback) events[name] = callback end,
	}
	local env = setmetatable({
		app = app, tinsert = table.insert,
		AllTheThingsSavedVariables = saved, AllTheThingsDebugData = history, AllTheThingsProfiles = profiles,
	}, { __index = _G })
	setfenv(assert(loadfile(root .. "/lib/Refresh.lua")), env)("AllTheThings", app)
	events.OnSavedVariablesAvailable({}, account, {})
	return env
end

-- Capture the tools without creating frames. Each root in these fixtures is
-- distinct, so appending its clone stands in for merging into the history.
local function restore(env, rawText)
	local function noop() end
	local windows = {}
	local app = env.app
	local services = {
		L = { SESSION_HISTORY_IMPORT_RAW = "Import" }, asset = noop,
		CallbackHandlers = {}, AddEventHandler = noop, RegisterDataStyleExporter = noop,
		WOWAPI = {}, Modules = { Item = {}, RetrievingData = {} }, GetRelativeValue = noop,
		LocalizeGlobal = function(name) return env[name] end,
		CreateWindow = function(_, name, definition) windows[name] = definition end,
		MergeObject = table.insert,
		CloneDictionary = function(src, dst)
			for k,v in pairs(src) do if dst[k] == nil then dst[k] = v end end
			return dst
		end,
	}
	for name,service in pairs(services) do app[name] = service end
	env.C_Map, env.C_QuestLog, env.C_TaxiMap = {}, {}, {}
	setfenv(assert(loadfile(root .. "/src/Classes/base.lua")), env)("AllTheThings", app)
	app.CreateClass("Map", "UiMapID", {})
	app.CreateClass("Quest", "questID", {})
	for _,name in ipairs({ "List", "Item Filter", "Debugger" }) do
		setfenv(assert(loadfile(root .. "/src/UI/Windows/" .. name .. ".lua")), env)("AllTheThings", app)
	end
	-- Fresh output tables expose any fields the load or save handlers drop.
	local output = {}
	for _,name in ipairs({ "List", "Item Filter" }) do
		windows[name]:OnLoad(env.AllTheThingsSavedVariables.Windows[name])
		output[name] = {}
		windows[name]:OnSave(output[name])
	end
	local debugger = windows.Debugger
	-- Drive the actual Raw Import option, including the paste callback. The
	-- window places its actions before the restored groups in the live list.
	-- Plain action labels avoid the frame renderer's text formatting.
	app.CreateRawText = function(text, row) row.text = text return row end
	debugger.AssignChildren, debugger.RegisterEvent, debugger.Update = noop, noop, noop
	debugger.SetData = function(self, data) self.data = data end
	debugger:OnInit({})
	debugger:OnLoad({})
	local options = debugger.data.options
	if rawText then
		app.ShowPopupDialogWithMultiLineEditBox = function(_, _, paste) paste(rawText) end
		for _,option in ipairs(options) do
			if option.text == app.L.SESSION_HISTORY_IMPORT_RAW then
				assert(option.OnClick())
				break
			end
		end
	end
	return debugger.data.g[#options + 1], output
end

-- A single login upgrades the same saved map in a shortcut, a popout, the
-- two field selectors and Debugger history before any window reads them.
local oldPath, newPath = "ROOT>mapID12>mapID429", "ROOT>UiMapID12>UiMapID429"
local shortcut = { key = "mapID", id = 429, path = oldPath }
local popout = { key = "mapID", id = 429, sourcePath = oldPath, dynamic = true }
local layouts = { [oldPath] = { Width = 400 } }
local profiles = { Profiles = { Default = { Windows = layouts } } }
local account = { Shortcuts = { shortcut } }
local list = { DataType = "mapID", BuildFromCache = true, OnlyMissing = true, MinimumID = 0, MaximumID = 500 }
local setup = { field = "mapID", value = 429, criteria = { field = "mapID" } }
local other = { DataType = "mapID", SearchSetup = { field = "mapID" } }
local saved = { Windows = {
	Prime = { relativeTo = "ATTWindow" .. oldPath },
	[oldPath] = popout, List = list, ["Item Filter"] = { SearchSetup = setup }, Other = other,
} }
local child = { mapID = 429, key = "mapID", g = { { questID = 72 } } }
local parent = {
	mapID = 12, g = { child }, coords = { { 10, 20, 429 } },
	mapInfo = { mapID = 12 }, metadata = { g = { { mapID = 429 } } },
}
local history = { parent }
local env = login(account, saved, history, profiles)
assert(account.OneTimeFixes.UpgradeUiMapData == 1)
assert(shortcut.key == "UiMapID" and shortcut.path == newPath and shortcut.id == 429)
assert(saved.Windows[oldPath] == nil and saved.Windows[newPath] == popout)
assert(popout.key == "UiMapID" and popout.sourcePath == newPath and popout.id == 429)
assert(saved.Windows.Prime.relativeTo == "ATTWindow" .. newPath and layouts[newPath].Width == 400)
assert(list.DataType == "UiMapID" and list.BuildFromCache and list.MinimumID == 0 and list.MaximumID == 500)
assert(setup.field == "UiMapID" and setup.value == 429 and setup.criteria.field == "mapID")
assert(other.DataType == "mapID" and other.SearchSetup.field == "mapID")
assert(parent.UiMapID == 12 and parent.mapID == nil and parent.key == nil)
assert(child.UiMapID == 429 and child.mapID == nil and child.key == "UiMapID")
assert(parent.coords[1][3] == 429 and parent.mapInfo.mapID == 12 and parent.metadata.g[1].mapID == 429)
local node, output = restore(env)
assert(output.List.DataType == "UiMapID" and output.List.BuildFromCache and output.List.OnlyMissing)
assert(output.List.MinimumID == 0 and output.List.MaximumID == 500)
local filter = output["Item Filter"].SearchSetup
assert(filter.field == "UiMapID" and filter.value == 429 and filter.criteria.field == "mapID")
assert(node.__type == "Map" and node.UiMapID == 12)
assert(node.g[1].__type == "Map" and node.g[1].UiMapID == 429)
assert(node.g[1].g[1].__type == "Quest" and node.g[1].g[1].parent == node.g[1])

-- Restore the old spellings as probes. Already converted data alone would
-- look the same even if the migration ran again on the second login.
shortcut.key, shortcut.path = "mapID", oldPath
popout.key, popout.sourcePath = "mapID", oldPath
saved.Windows[oldPath], saved.Windows[newPath] = popout, nil
saved.Windows.Prime.relativeTo = "ATTWindow" .. oldPath
layouts[oldPath], layouts[newPath] = layouts[newPath], nil
list.DataType, setup.field = "mapID", "mapID"
local later = { mapID = 37 }
login(account, saved, { later }, profiles)
assert(shortcut.key == "mapID" and shortcut.path == oldPath)
assert(saved.Windows[oldPath] == popout and popout.key == "mapID" and popout.sourcePath == oldPath)
assert(saved.Windows.Prime.relativeTo == "ATTWindow" .. oldPath and layouts[oldPath].Width == 400)
assert(list.DataType == "mapID" and setup.field == "mapID" and later.mapID == 37)

-- Only exact legacy selectors qualify. Missing or malformed records must
-- not prevent the rest of the saved data from being migrated.
list.DataType, setup.field = "mapID_extra", "MapID"
login({}, saved)
assert(list.DataType == "mapID_extra" and setup.field == "MapID")
local empty = login({})
assert(empty.AllTheThingsSavedVariables == nil and empty.AllTheThingsDebugData == nil)
login({}, { Windows = {} }, {})
list.DataType = "mapID"
local malformed = { Windows = { List = list, ["Item Filter"] = { SearchSetup = 1 } } }
login({ Shortcuts = { false } }, malformed, "invalid")
assert(list.DataType == "UiMapID")

-- A duplicate ID is safe to collapse. Preserve disagreements, unrelated
-- classes, API records and invalid fields, but still visit valid children.
local conflict = { key = "mapID", mapID = 83, UiMapID = 429, g = { later } }
local duplicate = { key = "UiMapID", mapID = 37, UiMapID = 37 }
local unrelated = { key = "questID", questID = 72, mapID = 429 }
local api = { mapID = 429, mapType = 3, parentMapID = 0 }
local invalid = { key = "mapID", mapID = "429", g = false }
login({}, nil, { false, conflict, duplicate, unrelated, api, invalid })
assert(conflict.key == "mapID" and conflict.mapID == 83 and conflict.UiMapID == 429)
assert(later.UiMapID == 37 and later.mapID == nil)
assert(duplicate.UiMapID == 37 and duplicate.mapID == nil and duplicate.key == "UiMapID")
assert(unrelated.key == "questID" and unrelated.mapID == 429 and api.mapID == 429)
assert(invalid.key == "mapID" and invalid.mapID == "429" and invalid.UiMapID == nil)

-- Cleaned map groups can retain zero or an internal negative list key.
-- A fractional value is not an ID and must stay untouched.
local unknown, internal, fractional = { mapID = 0 }, { mapID = -2 }, { mapID = 1.5 }
login({}, nil, { unknown, internal, fractional })
assert(unknown.UiMapID == 0 and unknown.mapID == nil)
assert(internal.UiMapID == -2 and internal.mapID == nil)
assert(fractional.UiMapID == nil and fractional.mapID == 1.5)

-- Pastes arrive after the account fix. Upgrade both raw history and the live
-- tree before class selection, leaving the metadata on a single root alone.
local imported = {}
local after = login(account, saved, imported)
local direct = restore(after, "{mapID=429,g={{questID=72}},mapInfo={mapID=429}}")
assert(direct and direct.__type == "Map" and direct.UiMapID == 429)
assert(direct.g[1].__type == "Quest" and direct.g[1].parent == direct)
assert(imported[1].mapID == nil and imported[1].UiMapID == 429 and imported[1].mapInfo.mapID == 429)

-- An export can wrap several roots. Recurse through old nested maps and
-- leave the adjacent current-format root usable on the next login.
local wrapped = {}
local group = restore(login(account, saved, wrapped),
	'{g={{key="mapID",mapID=12,g={{mapID=429}}},{UiMapID=37}}}')
assert(group.__type == "Map" and group.UiMapID == 12 and group.g[1].__type == "Map")
assert(#wrapped == 2 and wrapped[1].key == "UiMapID" and wrapped[1].g[1].mapID == nil)
assert(wrapped[1].g[1].UiMapID == 429 and wrapped[2].UiMapID == 37)
local reloaded = restore(login(account, saved, wrapped))
assert(reloaded.__type == "Map" and reloaded.g[1].UiMapID == 429)
print("ui-map-tool-migration: passed")
