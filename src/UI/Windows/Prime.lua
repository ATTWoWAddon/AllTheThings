-- App locals
local _, app = ...;
local L = app.L;
local ipairs, pairs, tostring
	= ipairs, pairs, tostring

-- Early Rows
-- The list has no rows to show until its first full Update is done, which takes a while when it is opened right
-- after logging in. Until then it shows its categories as they were the last time (see Early Rows in Window
-- Definitions): by character, since each has totals of its own, and only for the mode they were counted in.
local SavedCategories
local function GetCategoryKey(o)
	local key = o.hash or o.text
	return key and tostring(key) or nil
end
local function GetSavedCategories(data)
	local saved = SavedCategories and app.GUID and SavedCategories[app.GUID]
	if saved and saved.mode == data.modeString then return saved.rows end
end
local function SaveCategories(data)
	local g = data.g
	if not g or not app.GUID then return end
	local rows = {}
	local o, key
	for i=1,#g do
		o = g[i]
		key = GetCategoryKey(o)
		-- (the totals of one which is shown, 'false' for one which isn't)
		if key then rows[key] = o.visible and { o.progress or 0, o.total or 0 } or false end
	end
	if not SavedCategories then SavedCategories = {} end
	SavedCategories[app.GUID] = { mode = data.modeString, rows = rows }
end
local function IgnoreClick() return true end
local function GetEarlyRow(self, o)
	local rows = GetSavedCategories(self.data)
	local key = GetCategoryKey(o)
	local saved = rows and key and rows[key]
	-- (hidden the last time: it would only show up to go away again)
	if saved == false then return false end
	local summary = "..."
	if saved then
		-- as it would say them, without the color: these have yet to be counted again
		summary = app.Modules.Color.GetProgressColorText(saved[1], saved[2])
		summary = summary and ("|cff999999" .. summary:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") .. "|r") or ""
	end
	return app.CreateRawText(o.text or "", {
		icon = o.icon,
		summaryText = summary,
		parent = self.data,
		visible = true,
		OnClick = IgnoreClick,
		OnUpdate = app.AlwaysShowUpdate,
	})
end

-- Shortcuts
-- Groups the player added with Ctrl + Right Click, listed at the top of the list for quick access. They are kept for
-- the whole account by where they are in the database (and by their key and ID, in case that moves), and the list
-- shows copies of them, which are rebuilt from the database whenever it is loaded. The header doesn't count towards
-- the totals of the list, since everything in it is already counted where it really is.
local tinsert, tremove, rawget
	= tinsert, tremove, rawget
local SavedShortcuts
local ShortcutsHeader
local function ShortcutText(key, default)
	return rawget(L, key) or default
end
-- Remember a removal only on surviving shortcuts for the same Thing.
-- Keep the history across moves, but never block a new shortcut the
-- player deliberately adds at a previously removed location.
local function RememberRemovedPath(entry, removed)
	if entry.path and removed.path and entry.path ~= removed.path
		and entry.key and entry.key == removed.key and entry.id and entry.id == removed.id then
		entry.removedPaths = entry.removedPaths or {}
		entry.removedPaths[removed.path] = true
	end
end
-- Compare the full location, including the root of a hidden list. Return
-- the hash as well so a restore can compare candidates without rebuilding it.
local function IsRemovedPath(entry, source)
	if entry and entry.removedPaths then
		local path = app.GenerateSourceHash(source)
		return entry.removedPaths[path], path
	end
end
-- Fresh clicks and shortcuts without removals still take the first Main
-- result, falling back to a hidden group only if no Main group exists.
local function FindShortcutObject(key, id, entry)
	local results = app.SearchForObject(key, id, "key", true)
	if not entry or not entry.removedPaths then
		for i=1,#results do
			if app.IsInDatabase(results[i]) then return results[i] end
		end
		return results[1]
	end
	-- After a removal, prefer the exact saved occurrence even if it is
	-- hidden and appears last. Otherwise require a unique remaining Main
	-- location or, with none, a unique hidden substitute.
	local best, bestPath, bestIsMain, ambiguous
	for i=1,#results do
		local ref = results[i]
		local removed, path = IsRemovedPath(entry, ref)
		if not removed then
			if path == entry.path then return ref end
			local main = app.IsInDatabase(ref)
			if not best or (main and not bestIsMain) then
				best, bestPath, bestIsMain, ambiguous = ref, path, main, false
			elseif main == bestIsMain and path ~= bestPath then
				ambiguous = true
			end
		end
	end
	if not ambiguous then return best end
end
-- The group in the database which the saved shortcut is
local function FindShortcutSource(entry)
	local path = entry.path
	if path then
		local hashes = { (">"):split(path) }
		local ref = app.SearchForSourcePath(app:GetDatabaseRoot().g, hashes, 2, #hashes)
		-- The shared lookup starts at segment two. After a removal a
		-- matching tail under a different root cannot prove an exact hit.
		if ref and (not entry.removedPaths or app.GenerateSourceHash(ref) == path) then return ref end
	end
	local key, id = entry.key, entry.id
	if key and id then
		local ref = FindShortcutObject(key, id, entry)
		-- (it moved, or was saved as a group of a hidden list: save where it is now, so that a click on it finds it)
		if ref and app.IsInDatabase(ref) then entry.path = app.GenerateSourceHash(ref) end
		return ref
	end
end
-- Where the group is in the Main list, e.g. "Zones > Kalimdor > Winterspring"
local function GetShortcutPathText(o)
	local root = app:GetDatabaseRoot()
	local parts = {}
	while o and o ~= root do
		tinsert(parts, 1, o.text or "?")
		o = rawget(o, "parent")
	end
	return table.concat(parts, " > ")
end
local function OnTooltipForShortcut(t, tooltipInfo)
	local source = t.__shortcutSource
	if source then
		tooltipInfo[#tooltipInfo + 1] = {
			left = ShortcutText("SHORTCUT_PATH", "Path"),
			right = GetShortcutPathText(source),
		}
	end
	if app.Settings:GetTooltipSetting("Show:TooltipHelp") then
		tooltipInfo[#tooltipInfo + 1] = {
			left = ShortcutText("SHORTCUTS_HELP", "Ctrl + Right Click a row to add it to your Shortcuts, or a Shortcut to remove it"),
		}
	end
end
-- Whether something is still needed as a cost (e.g. the tokens of a raid) or has an upgrade is only worked out for the
-- groups in the database, and only after the shortcuts are built when logging in. So every group in the copy reads it
-- from the group it is a copy of (see __merge in Classes/base.lua) instead of keeping what it was when it was copied.
local function FollowSource(copy, source)
	copy.__merge = rawget(source, "__merge") or source
	copy.isCost = nil
	copy.isOwnedCost = nil
	copy.isUpgrade = nil
	local g, sourceGroups = copy.g, source.g
	if g and sourceGroups then
		for i=1,#g do FollowSource(g[i], sourceGroups[i]) end
	end
end
-- A copy of the group as it is in the database, which updates along with the list
local function CreateShortcut(source, entry)
	local o = app.CloneClassInstance(source)
	FollowSource(o, source)
	o.parent = ShortcutsHeader
	o.__shortcut = entry
	o.__shortcutSource = source
	local onTooltip = source.OnTooltip
	o.OnTooltip = function(t, tooltipInfo)
		if onTooltip then onTooltip(t, tooltipInfo) end
		OnTooltipForShortcut(t, tooltipInfo)
	end
	return o
end
local function BuildShortcuts()
	if not ShortcutsHeader then return end
	-- (the ones which are already listed stay as they are, e.g. as expanded as they were)
	local old = {}
	local g = ShortcutsHeader.g
	for i=1,#g do
		old[g[i].__shortcut] = g[i]
	end
	g = {}
	if SavedShortcuts then
		local source
		for _,entry in ipairs(SavedShortcuts) do
			if old[entry] then
				g[#g + 1] = old[entry]
			else
				-- (one which can't be found, e.g. content which isn't in this version of the game, is kept for when it is)
				source = FindShortcutSource(entry)
				if source then g[#g + 1] = CreateShortcut(source, entry) end
			end
		end
	end
	ShortcutsHeader.g = g
end
-- The header is as expanded as it was when the player last logged out (it starts expanded). Only a collapsed one is saved.
local function LoadShortcutsExpanded()
	if ShortcutsHeader and SavedShortcuts then
		ShortcutsHeader.expanded = not SavedShortcuts.collapsed
	end
end
local function SaveShortcutsExpanded()
	if ShortcutsHeader and SavedShortcuts then
		SavedShortcuts.collapsed = not app.GetExpandedState(ShortcutsHeader) or nil
	end
end
-- Only shown while there is something in it, and never counted towards the totals of the list
local function OnUpdateForShortcuts(o)
	local g = o.g
	o.progress = 0
	o.total = 0
	o.costTotal = 0
	o.upgradeTotal = 0
	o.visible = g and #g > 0 or false
	return true
end
local function OnClickForShortcuts(row, button)
	-- (the header itself is no shortcut)
	return button == "RightButton" and IsControlKeyDown()
end
local function OnTooltipForShortcuts(t, tooltipInfo)
	if not app.Settings:GetTooltipSetting("Show:TooltipHelp") then return end
	tooltipInfo[#tooltipInfo + 1] = {
		left = ShortcutText("SHORTCUTS_HELP", "Ctrl + Right Click a row to add it to your Shortcuts, or a Shortcut to remove it"),
	}
end
local function AddShortcutsHeader(rootData)
	if ShortcutsHeader then return end
	ShortcutsHeader = app.CreateRawText(ShortcutText("SHORTCUTS", "Shortcuts"), {
		icon = "Interface\\Icons\\INV_Misc_Book_09",
		description = ShortcutText("SHORTCUTS_DESC", "The groups you added as Shortcuts, for quick access. They are shared by all of your characters."),
		parent = rootData,
		expanded = true,
		-- (not part of the database: searches and other windows skip it)
		sourceIgnored = true,
		IgnoreBuildRequests = true,
		_nosearch = true,
		SortPriority = -1000,
		progress = 0,
		total = 0,
		costTotal = 0,
		upgradeTotal = 0,
		OnUpdate = OnUpdateForShortcuts,
		OnClick = OnClickForShortcuts,
		OnTooltip = OnTooltipForShortcuts,
		g = {},
	})
	tinsert(rootData.g, 1, ShortcutsHeader)
	LoadShortcutsExpanded()
	BuildShortcuts()
end
-- The group a row is a copy of, or the row itself when it is the one in the database
local function GetShortcutSource(o)
	local root = app:GetDatabaseRoot()
	local p = o
	while p do
		if p == ShortcutsHeader then break end
		local parent = rawget(p, "parent")
		if not parent then
			if p == root then return o end
			break
		end
		p = parent
	end
	local key = o.key
	local id = key and o[key]
	if id then
		return FindShortcutObject(key, id)
	end
end
local function RefreshShortcuts()
	if not ShortcutsHeader then return end
	app.DirectGroupUpdate(ShortcutsHeader)
	local window = app:GetWindow("Prime", true)
	if window then app.CallbackHandlers.Callback(window.Update, window) end
end
-- Both the original row and its shortcut copy remove the saved path.
-- A displayed copy can be borrowing a hidden group with a different path.
local function RemoveShortcut(index, source)
	local removed = tremove(SavedShortcuts, index)
	for _,entry in ipairs(SavedShortcuts) do
		RememberRemovedPath(entry, removed)
	end
	BuildShortcuts()
	RefreshShortcuts()
	app.print(ShortcutText("SHORTCUT_REMOVED", "Removed %s from your Shortcuts."):format(source.text or "?"))
	return true
end
-- Ctrl + Right Click on a row (see the click handlers in Window Definitions)
app.ToggleShortcut = function(o)
	if not o or o == ShortcutsHeader or not SavedShortcuts then return end
	-- On a shortcut: remove it
	local entry = o.__shortcut
	if entry then
		for i=#SavedShortcuts,1,-1 do
			if SavedShortcuts[i] == entry then return RemoveShortcut(i, o) end
		end
		return
	end
	local source = GetShortcutSource(o)
	local key = source and source.key
	if not key or source == app:GetDatabaseRoot() then
		app.print(ShortcutText("SHORTCUT_NOT_FOUND", "This can't be added as a Shortcut."))
		return true
	end
	local path = app.GenerateSourceHash(source)
	-- On a group which is already a shortcut: remove it as well
	for i=#SavedShortcuts,1,-1 do
		if SavedShortcuts[i].path == path then return RemoveShortcut(i, source) end
	end
	SavedShortcuts[#SavedShortcuts + 1] = { path = path, key = key, id = source[key] }
	BuildShortcuts()
	RefreshShortcuts()
	app.print(ShortcutText("SHORTCUT_ADDED", "Added %s to your Shortcuts."):format(source.text or "?"))
	return true
end
-- The copies in it are updated along with the groups in the database when something is collected
app.GetShortcutsGroup = function()
	return ShortcutsHeader
end
app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData)
	if not accountWideData.Shortcuts then accountWideData.Shortcuts = {} end
	SavedShortcuts = accountWideData.Shortcuts
	-- Refresh migrates saved paths and fallback keys before the first rebuild.
	LoadShortcutsExpanded()
	BuildShortcuts()
end)

-- Implementation
app:CreateWindow("Prime", {
	SettingsGroup = "Main",
	SettingsOrder = 1,
	AllowCompleteSound = true,
	SettingsName = L.MAIN_LIST,
	Preload = true,
	IsTopLevel = true,
	-- The full Update of the whole database is done over many frames
	PausableUpdate = true,
	Defaults = {
		["y"] = 20,
		["x"] = 0,
		["scale"] = 1.2,
		["width"] = 360,
		["height"] = 600,
		["visible"] = false,
		["point"] = "CENTER",
		["relativePoint"] = "CENTER",
	},
	RootCommands = { "main", "mainlist" },
	GetEarlyRow = GetEarlyRow,
	OnLoad = function(self, settings)
		SavedCategories = settings.Categories
	end,
	OnSave = function(self, settings)
		settings.Categories = SavedCategories
		SaveShortcutsExpanded()
	end,
	OnInit = function(self)
		app.ToggleMainList = function()
			self:Toggle();
		end
		self:AddEventHandler("OnDataCached", function(self, categories, rootData)
			AddShortcutsHeader(rootData);
			self:SetData(rootData);
		end);
	end,
	OnUpdate = function(self, ...)
		self:DefaultUpdate(...);

		-- The totals are incomplete while the Update is still being done
		if self.__pausedUpdate then return true end

		-- Write the current character's progress.
		local rootData = self.data;
		if rootData and rootData.total and rootData.total > 0 then
			app.CurrentCharacter.PrimeData = {
				progress = rootData.progress,
				total = rootData.total,
				modeString = rootData.modeString,
			};
			-- (and each category's, for the next time the list has yet to count them: see Early Rows)
			SaveCategories(rootData)
		end
		return true
	end,
	EventHandlers = {
		-- Once the costs are known after logging in, do the first Update while the list is still closed
		OnCostCalcComplete = function(self)
			self:UpdateInBackground()
		end,
		["Settings.OnSet"] = function(self,container,setting,value)
			if container ~= "Tooltips" then return end

			if setting == "MainListScale" then
				self:SetScale(value)
			elseif setting == "InactiveWindowAlpha" then
				self:OnInactiveAlphaChanged(value)
			end
		end,
	}
});
