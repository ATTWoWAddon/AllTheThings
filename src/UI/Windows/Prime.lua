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
-- Match candidates and repeated removals against the same saved history.
-- A borrowed row cannot prove a root alias for the shortcut being removed.
local function MatchesRemovalHistory(entry, source, savedPath)
	local removed, target = IsRemovedPath(entry, source)
	if not target then return end
	if savedPath and savedPath ~= target then return entry.removedPaths[savedPath] end
	if not removed and app.IsInDatabase(source) then
		local root = app:GetDatabaseRoot()
		local rootHash = app.GenerateSourceHash(root)
		if root.key and root.key ~= rootHash then
			removed = entry.removedPaths[root.key .. target:sub(#rootHash + 1)]
		end
	end
	return removed, target
end
-- Look up either a saved entry or a clicked row. Only a saved path claims
-- possible Main destinations when checking for conflicts with other entries.
local function FindShortcutObject(entry, clicked, claim)
	local key, id
	if entry then
		key, id = entry.key, entry.id
	else
		key = clicked.key
		id = key and clicked[key]
	end
	if not key or not id then return end
	local path = entry and entry.path
	local results = app.SearchForObject(key, id, "key", true)
	if entry and entry.removedPaths then
		-- Check the entire history before reserving any Main destinations.
		-- An exact hidden source can come last, and separate results may
		-- represent the same path. Never modify the shared search results.
		local candidates, seen = {}, {}
		for i=1,#results do
			local ref = results[i]
			local removed, target = MatchesRemovalHistory(entry, ref)
			if not removed and not seen[target] then
				if target == path and not app.IsInDatabase(ref) then return ref, ref end
				seen[target] = true
				candidates[#candidates + 1] = ref
			end
		end
		results = candidates
	end
	local main, hidden, exact, multipleMain, multipleHidden
	for i=1,#results do
		local ref = results[i]
		if entry and (entry.keepHiddenPath or entry.verifyHiddenPath) then
			-- Check the full hidden path before a Main fallback can claim
			-- the location the player just removed. A matching ID is not enough.
			if not app.IsInDatabase(ref) and app.GenerateSourceHash(ref) == path then return ref, ref end
		elseif app.IsInDatabase(ref) then
			-- New popout clicks use the first Main result. A saved entry
			-- needs a unique destination even when it has no path yet.
			if clicked then return ref end
			if path then claim(app.GenerateSourceHash(ref), path) end
			if main and main ~= ref then multipleMain = true end
			main = ref
		else
			-- A cached row identifies itself even among several hidden hits.
			-- Finish the search so a Main result still wins for popouts.
			if ref == clicked or (path and app.GenerateSourceHash(ref) == path) then exact = ref end
			if hidden and hidden ~= ref then multipleHidden = true end
			hidden = ref
		end
	end
	if main and not multipleMain then return main, exact end
	if exact then return exact, exact end
	-- With no saved path, several hidden rows are indistinguishable by ID.
	if not main and not multipleHidden then return hidden end
end
-- Older Main paths can start with the root key instead of its generated
-- hash. Only canonicalize a path whose entire tail resolves in this tree.
local function PrepareShortcut(entry)
	if not app.UpgradeUiMapShortcut(entry) then return false end
	local path = entry.path
	if path then
		if type(path) ~= "string" then return false end
		local root = app:GetDatabaseRoot()
		local key = root.key
		if key and path:sub(1, #key + 1) == key .. ">" and key ~= app.GenerateSourceHash(root) then
			local hashes = { (">"):split(path) }
			local ref = app.SearchForSourcePath(root.g, hashes, 2, #hashes)
			if ref then entry.path = app.GenerateSourceHash(ref) end
		end
	end
	return true
end
-- Join fragments of the same original path before deciding whether it moved.
-- Keep the first record and its settings, filling only compatible missing
-- fields. The source may be unavailable until a later login.
local function MergeShortcut(first, entry)
	if (first.key == nil or entry.key == nil or first.key == entry.key)
		and (first.id == nil or entry.id == nil or first.id == entry.id) then
		if first.key == nil then first.key = entry.key end
		if first.id == nil then first.id = entry.id end
		-- Compatible fragments may remember different removals. Keep
		-- their union on the first record without sharing another table.
		if entry.removedPaths then
			first.removedPaths = first.removedPaths or {}
			for path, removed in pairs(entry.removedPaths) do
				if removed then first.removedPaths[path] = true end
			end
		end
	end
	if entry.keepHiddenPath then first.keepHiddenPath = true end
	if entry.verifyHiddenPath then first.verifyHiddenPath = true end
	if entry.requireExactPath then first.requireExactPath = true end
end
-- Build the ordered list for one rebuild. Entries without a known path
-- stay separate so a later login can retry them without losing their order.
local function PrepareShortcuts(removed)
	local matches, byPath = {}, {}
	for _,entry in ipairs(SavedShortcuts) do
		local readable = PrepareShortcut(entry)
		-- A key-only backup needs a real source before it can join a path.
		if readable and not entry.path then
			-- Exclude the removed occurrence before this lookup can turn
			-- an ambiguous backup into a duplicate of the deleted shortcut.
			if removed and entry.key == removed.key and entry.id == removed.id then
				entry.excludedPaths = entry.excludedPaths or {}
				entry.excludedPaths[removed.path] = true
			end
			local ref = FindShortcutObject(entry)
			if ref then
				local path = app.GenerateSourceHash(ref)
				if not (entry.excludedPaths and entry.excludedPaths[path]) then
					entry.path, entry.excludedPaths = path, nil
				end
			end
		end
		local path = readable and entry.path
		local first = path and byPath[path]
		if first then
			MergeShortcut(first, entry)
		else
			if path then byPath[path] = entry end
			matches[#matches + 1] = { entry = entry, path = path }
		end
	end
	return matches
end
-- Main locations can start with the root key or its generated hash, even
-- when the rest of the path cannot be resolved in this login.
local function IsMainRoot(root, hash)
	return hash == root.key or hash == app.GenerateSourceHash(root)
end
-- The shared reader starts at segment two. Verify the Main root first so a
-- hidden path with an identical tail cannot match a different occurrence.
local function FindShortcutSource(entry, claim)
	local path = entry.path
	if not entry.keepHiddenPath then
		local hashes = { (">"):split(path) }
		local root = app:GetDatabaseRoot()
		if IsMainRoot(root, hashes[1]) then
			local ref = app.SearchForSourcePath(root.g, hashes, 2, #hashes)
			if ref then return ref, ref end
		end
	end
	return FindShortcutObject(entry, nil, claim)
end
-- Reserve upgraded paths before applying any moves, including paths whose
-- copies are already shown. Track conflicts by original path so a restored
-- duplicate cannot bypass a previous conflict.
local function ResolveShortcuts(old, removed)
	local matches, owners, conflicts = PrepareShortcuts(removed), {}, {}
	-- The displayed source can be borrowed. Its saved root tells us
	-- whether the player removed a Main shortcut.
	local root = removed and app:GetDatabaseRoot()
	local removedMain = removed and IsMainRoot(root, removed.path:match("^[^>]+"))
	local function Claim(target, path)
		local owner = owners[target]
		if owner and owner ~= path then
			conflicts[owner], conflicts[path] = true, true
		end
		owners[target] = path
	end
	for _,match in ipairs(matches) do
		local entry, path = match.entry, match.path
		if path then
			-- Check the merged backup before recording this removal. A row
			-- already excluded as a fallback cannot create a new conflict
			-- or pin a previously unmarked hidden shortcut.
			if removedMain and entry.key == removed.key and entry.id == removed.id
				and not MatchesRemovalHistory(entry, removed.source, removed.path) then
				if IsMainRoot(root, path:match("^[^>]+")) then
					entry.requireExactPath = true
				elseif not entry.keepHiddenPath then
					entry.verifyHiddenPath = true
				end
			end
			if removed then RememberRemovedPath(entry, removed) end
			-- A displayed copy may only be borrowing a hidden group. Recheck
			-- its original path on every rebuild until that branch returns.
			local previous = old[entry] and old[entry].__shortcutSource
			if previous and app.GenerateSourceHash(previous) == path then
				match.source, match.exact = previous, previous
			else
				match.source, match.exact = FindShortcutSource(entry, Claim)
				if match.source then match.target = app.GenerateSourceHash(match.source) end
			end
			if entry.requireExactPath then conflicts[path] = true end
			Claim(path, path)
			if match.target then Claim(match.target, path) end
		end
	end
	return matches, conflicts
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
-- Rebuild visible rows on login and after each toggle. Missing sources
-- keep their saved positions until a later lookup finds them.
local function BuildShortcuts(removed)
	if not ShortcutsHeader then return end
	-- (the ones which are already listed stay as they are, e.g. as expanded as they were)
	local old = {}
	local g = ShortcutsHeader.g
	for i=1,#g do
		old[g[i].__shortcut] = g[i]
	end
	g = {}
	if SavedShortcuts then
		-- Apply only unopposed moves, preserving the original order and
		-- retaining unreadable or temporarily unavailable records in place.
		local matches, conflicts = ResolveShortcuts(old, removed)
		for i,match in ipairs(matches) do
			local entry = match.entry
			SavedShortcuts[i] = entry
			if conflicts[match.path] then
				-- Only the exact owner may keep the row. Remember a missing
				-- owner across logins until its own source is available again.
				match.source = match.exact
				entry.requireExactPath = not match.exact or nil
			elseif match.source ~= match.exact and app.IsInDatabase(match.source) then
				entry.path = match.target
			end
			if match.exact and entry.verifyHiddenPath then
				-- A missing neighbour may only become identifiable on a later
				-- login. Never promote a temporarily borrowed source.
				if not app.IsInDatabase(match.exact) then entry.keepHiddenPath = true end
				entry.verifyHiddenPath = nil
			end
			if match.source then
				local copy = old[entry]
				if not copy or copy.__shortcutSource ~= match.source then
					copy = CreateShortcut(match.source, entry)
				end
				g[#g + 1] = copy
			end
		end
		for i=#SavedShortcuts,#matches+1,-1 do SavedShortcuts[i] = nil end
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
	return FindShortcutObject(nil, o)
end
local function RefreshShortcuts()
	if not ShortcutsHeader then return end
	app.DirectGroupUpdate(ShortcutsHeader)
	local window = app:GetWindow("Prime", true)
	if window then app.CallbackHandlers.Callback(window.Update, window) end
end
-- A backup can add duplicates between rebuilds. Remove all readable copies
-- of this path together and leave other occurrences and future formats alone.
local function RemoveShortcut(source, path)
	local removed
	for i=#SavedShortcuts,1,-1 do
		local saved = SavedShortcuts[i]
		if PrepareShortcut(saved) and saved.path == path then
			tremove(SavedShortcuts, i)
			removed = true
		end
	end
	if not removed then return end
	-- Only this rebuild needs the removed location, including for a
	-- path-only record whose key and ID come from the displayed source.
	local key = source.key
	BuildShortcuts({ path = path, key = key, id = source[key], source = source })
	return true
end
-- Ctrl + Right Click on a row (see the click handlers in Window Definitions)
app.ToggleShortcut = function(o)
	if not o or o == ShortcutsHeader or not SavedShortcuts then return end
	local entry = o.__shortcut
	if entry and not PrepareShortcut(entry) then return end
	local source = o.__shortcutSource or GetShortcutSource(o)
	local key = source and source.key
	if not key or source == app:GetDatabaseRoot() then
		app.print(ShortcutText("SHORTCUT_NOT_FOUND", "This can't be added as a Shortcut."))
		return true
	end
	-- A copy may be borrowing a hidden group. Remove its saved location.
	local path = entry and entry.path or app.GenerateSourceHash(source)
	if RemoveShortcut(source, path) then
		RefreshShortcuts()
		app.print(ShortcutText("SHORTCUT_REMOVED", "Removed %s from your Shortcuts."):format(source.text or "?"))
		return true
	end
	if entry then return end
	-- Keep a deliberately added hidden path independent of the Main row.
	-- Unmarked legacy shortcuts can still follow a move into the Main list.
	SavedShortcuts[#SavedShortcuts + 1] = {
		path = path, pathVersion = app.ShortcutPathVersion, key = key, id = source[key],
		keepHiddenPath = not app.IsInDatabase(source) or nil,
	}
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
	-- BuildShortcuts also upgrades backups restored after the initial login.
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
