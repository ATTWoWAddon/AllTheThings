do
local ipairs, app = ipairs, select(2, ...);
local rawget, tostring, tinsert, tremove = rawget, tostring, tinsert, tremove;
local IsAltKeyDown, IsShiftKeyDown, IsControlKeyDown = IsAltKeyDown, IsShiftKeyDown, IsControlKeyDown;
-- Gives the category these totals, and the groups it is inside of what that changes for them
-- (only one which counts for those: the recipes of a profession, not the ones at the top level)
local function SetTotals(o, progress, total)
	progress, total = progress or 0, total or 0;
	local progressChange, totalChange = progress - (o.progress or 0), total - (o.total or 0);
	o.progress = progress;
	o.total = total;
	if progressChange ~= 0 or totalChange ~= 0 then
		local parent = rawget(o, "parent");
		if parent and parent.total and parent.costTotal and not o.sourceIgnored then
			app.AdjustParentProgress(o, progressChange, totalChange, 0, 0);
		end
	end
end
-- Makes a lazy Dynamic Category a proper one, for good (until it is turned off in Settings > Features > Windows)
-- One which was listed with the other lazy ones moves to the top level of the list
local function ActivateDynamicCategory(o)
	o.lazy = nil;
	o.back = nil;
	app.SetDynamicCategoryEnabled(o.suffix, true);
	-- (from here on its window says what it is called)
	if not o.ownName then
		o.name = nil;
		o.icon = nil;
	end
	if o.activateToRoot then
		o.activateToRoot = nil;
		local parent, root = rawget(o, "parent"), app:GetDatabaseRoot();
		local g = parent and parent.g;
		if g and root and root.g and parent ~= root then
			for i=#g,1,-1 do
				if g[i] == o then
					tremove(g, i);
					break;
				end
			end
			-- (where it goes back to when it is turned off)
			o.lazyParent = parent;
			o.parent = root;
			o.SortPriority = 100;
			-- It goes where it would be after a reload: behind the regular categories, among the other Dynamic Categories
			-- by name, and ahead of what sorts after those (Total Deaths)
			local rootg, name = root.g, tostring(o.name or ""):lower();
			local index, other, priority = #rootg + 1, nil, nil;
			for i=1,#rootg do
				other = rootg[i];
				priority = other.SortPriority or 0;
				if priority > 100 or (priority == 100 and tostring(other.name or ""):lower() > name) then
					index = i;
					break;
				end
			end
			tinsert(rootg, index, o);
			local window = app.GetRelativeValue(root, "window");
			if window then app.CallbackHandlers.Callback(window.Update, window); end
		end
	end
end
-- Makes a proper Dynamic Category a lazy one again. One at the top level of the list moves back to the other lazy ones
local function DeactivateDynamicCategory(o)
	if o.lazy then return; end
	o.lazy = true;
	o.back = 0.3;
	o.expanded = false;
	o.__clonedG = nil;
	o.__lastTLUG = nil;
	o.__rebuildQueued = nil;
	-- (what it counted for is gone with it)
	SetTotals(o, 0, 0);
	o.visible = true;
	app.SetDynamicCategoryEnabled(o.suffix, false);
	local root = app:GetDatabaseRoot();
	if root and rawget(o, "parent") == root then
		local header = o.lazyParent or (app.GetLazyDynamicCategoryHeader and app.GetLazyDynamicCategoryHeader());
		local g = header and header.g;
		if g then
			local rootg = root.g;
			for i=#rootg,1,-1 do
				if rootg[i] == o then
					tremove(rootg, i);
					break;
				end
			end
			o.parent = header;
			o.SortPriority = nil;
			o.activateToRoot = true;
			-- back to where it was among them: in the order they were made in, or by name where they have none
			local order, name = o.lazyOrder, tostring(o.name or ""):lower();
			local index, other = #g + 1, nil;
			for i=1,#g do
				other = g[i];
				if order and other.lazyOrder then
					if other.lazyOrder > order then
						index = i;
						break;
					end
				elseif not order and tostring(other.name or ""):lower() > name then
					index = i;
					break;
				end
			end
			tinsert(g, index, o);
		end
	end
	local window = root and app.GetRelativeValue(root, "window");
	if window then app.CallbackHandlers.Callback(window.Update, window); end
end
-- Has the window of the Dynamic Category list and count what it has now, in one go.
-- Not a window whose own Update is spread over many frames for its size ('PausableUpdate'): for a list that long,
-- one go is a frame of a few hundred milliseconds. The category takes what that window has, and where that is out
-- of date the window Updates its own way and the category follows (see RebuildDynamicCategoryWindow)
local RebuildDynamicCategoryWindow;
local function RebuildWindowNow(o, window)
	if not window.PausableUpdate then
		window:ForceRebuild();
		return;
	end
	local data = window.data;
	if data and (window.HasPendingUpdate or not data.TLUG) and not o.__rebuildQueued then
		o.__rebuildQueued = true;
		app.RunAfterPausedUpdates(app.GetRelativeValue(o, "window"), RebuildDynamicCategoryWindow, o, window);
	end
end
-- Builds the window of a Dynamic Category which is collapsed, and takes its totals
local function LoadDynamicCategory(o)
	local window = o.dynamicWindow;
	if not window or not window.data then return window; end
	-- (one which is open is up to date already)
	if not window:IsShown() then RebuildWindowNow(o, window); end
	SetTotals(o, window.data.progress or 0, window.data.total or 0);
	o.visible = true;
	return window;
end
-- The Dynamic Categories there are of each window (the recipes of a profession: one for each place it is listed)
local Categories = {};
-- Makes the Dynamic Categories of the window what its setting says now (Settings > Features > Windows)
app.ApplyDynamicCategoryState = function(suffix)
	local categories = Categories[suffix];
	if not categories then return; end
	local activated = app.IsDynamicCategoryEnabled(suffix);
	local o
	for i=1,#categories do
		o = categories[i];
		if activated then
			if o.lazy then
				ActivateDynamicCategory(o);
				if not rawget(o, "__clonedG") then LoadDynamicCategory(o); end
			end
		else
			DeactivateDynamicCategory(o);
		end
	end
	local root = app:GetDatabaseRoot();
	local window = root and app.GetRelativeValue(root, "window");
	if window then app.CallbackHandlers.Callback(window.Update, window); end
end
-- For when the window of the Dynamic Categories lists its content in another way now: the activated ones take its
-- totals anew, and show its new content the next time they are expanded
app.RefreshDynamicCategories = function(suffix)
	local categories = Categories[suffix];
	if not categories then return; end
	local o, any, expanded
	for i=1,#categories do
		o = categories[i];
		if not o.lazy then
			o.__clonedG = nil;
			o.__lastTLUG = nil;
			LoadDynamicCategory(o);
			any = true;
			if app.GetExpandedState(o) then expanded = true; end
		end
	end
	if not any then return; end
	local root = app:GetDatabaseRoot();
	local window = root and app.GetRelativeValue(root, "window");
	-- One which is expanded lists copies of what its window does, and new copies have yet to be Updated: that takes
	-- a full Update of the list, as it does when the window refreshes by itself (see dynamicWindow below)
	if window then app.CallbackHandlers.Callback(window.Update, window, expanded); end
end
-- The window whose list the row is a part of
local function GetWindowOfRow(row)
	local container = row.GetParent and row:GetParent();
	return container and container:GetParent();
end
-- Updates the copies 'g' which the group 'o' was just given, so that they show right away: nothing of a group shows
-- before it was Updated, and the list only does that with its next full Update, which can be seconds away.
-- (The totals of 'o' itself stay what they are: it counted these before, by what they are copies of.)
-- Not from inside of an Update of the list, which is about to do it.
local function UpdateNewCopies(o, g)
	if not g or not app.UpdateGroups or app.IsUpdatePausable() then return; end
	local progress, total, cost, upgrade = o.progress, o.total, rawget(o, "costTotal"), rawget(o, "upgradeTotal");
	o.progress, o.total, o.costTotal, o.upgradeTotal = 0, 0, 0, 0;
	app.UpdateGroups(o, g);
	o.progress, o.total, o.costTotal, o.upgradeTotal = progress, total, cost, upgrade;
end
-- Has the list the group is in draw its rows anew
local function RedrawListOf(o)
	local list = app.GetRelativeValue(o, "window");
	if list then list:Update(); end
end
-- Ctrl + Click: expands the category and everything in it.
-- The list's own way of doing that only expands what a group has, and a category which was never expanded has
-- nothing yet, while one of a window with a very long list has copies without their content (see Lazy Copies below).
-- Those are given all of their content and Updated here, as many each frame as there is time for: the first of
-- them show with the next frame, and for a very long list the rest follows over the frames after it.
local FillLazyCopy;
local ExpandRunner;
local function ExpandCopyFully(o, copy)
	if copy.__lazySource then FillLazyCopy(copy, true); end
	app.ExpandGroupsRecursively(copy, true, true);
	UpdateNewCopies(o, { copy });
end
-- Once all of its copies are expanded, the category is as well (see Expand States in Window Definitions): what it lists
-- after its window has been Updated, which are new copies, shows expanded too
local function FinishExpandCategoryFully(o)
	-- (unless it was collapsed in the meantime)
	if o.expanded then o.expanded = app.EXPAND_ALL; end
	RedrawListOf(o);
end
local function ExpandCategoryFully(o)
	-- (expanded only by itself until then: a copy which expands along with it fills itself all at once)
	o.expanded = 1;
	local g = o.g;
	if not g then return; end
	if not ExpandRunner then
		ExpandRunner = app.CreateRunner("dynamic-expand");
		ExpandRunner.SetPerFrameDefault(1000);
		ExpandRunner.SetFrameBudget(25);
	end
	local copy;
	for i=1,#g do
		copy = g[i];
		if copy.__lazySource then
			ExpandRunner.Run(ExpandCopyFully, o, copy);
		else
			app.ExpandGroupsRecursively(copy, true, true);
		end
	end
	ExpandRunner.Run(FinishExpandCategoryFully, o);
	-- (the category itself is expanded right away)
	RedrawListOf(o);
end
local onClickForDynamicCategory = function(row, button)
	local o = row.ref;
	if not o.lazy and button == "LeftButton" and IsControlKeyDown() and not IsShiftKeyDown() and not IsAltKeyDown()
		and app.GetExpandedState(o) ~= app.EXPAND_ALL and o.dynamicWindow and o.dynamicWindow.data then
		-- (collapsing it again is what the list does by itself)
		local window = o.dynamicWindow;
		if window.PausableUpdate and (window.HasPendingUpdate or window.__pausedUpdate or not window.data.TLUG) then
			window:AwaitUpdate();
		end
		ExpandCategoryFully(o);
		return true;
	end
	-- The clicks of a category of its own are on Ctrl + Right Click, which nothing else in the list uses: Shift + Right
	-- Click sorts and Alt + Right Click plots waypoints, as on every other row
	if not o.lazy and button == "RightButton" then
		if IsControlKeyDown() then
			if IsShiftKeyDown() then
				-- Ctrl + Shift + Right Click: turns it off again, as its checkbox in Settings > Features > Windows does
				app.SetDynamicCategoryEnabled(o.suffix, false);
				app.ApplyDynamicCategoryState(o.suffix);
				app.HandleEvent("OnDynamicCategoryActivated", o.suffix, false);
				return true;
			end
			-- Ctrl + Right Click: lists it Flat or Categorized, where its window has that option
			local window = o.dynamicWindow;
			if window and window.SetFlat and app.ToggleWindowFlat and app.ToggleWindowFlat(window) then
				return true;
			end
			-- or the other way around, where its window keeps its list in an order of its own (All Instances)
			if window and window.ToggleSortOrder then
				window:ToggleSortOrder();
			end
			return true;
		elseif IsAltKeyDown() then
			-- Alt + Right Click plots the waypoints of everything in it, as on every other row. A category lists
			-- nothing before it is expanded, so they are taken from its window, which has all of it
			local data = o.dynamicWindow and o.dynamicWindow.data;
			if data and data.g and #data.g > 0 then
				app.AddTomTomWaypoint(data);
				return true;
			end
			return;
		elseif IsShiftKeyDown() then
			-- (sorts, as on every other row)
			return;
		end
	end
	local activated = o.lazy;
	-- (one which is listed with the other lazy ones moves to the top level of the list when it is activated)
	local moved = activated and o.activateToRoot;
	if activated then
		ActivateDynamicCategory(o);
		-- (the Windows page of the Settings shows whether it is)
		app.HandleEvent("OnDynamicCategoryActivated", o.suffix, true);
	end
	local window = o.dynamicWindow;
	if window then
		if button == "RightButton" then
			window:Toggle();
			return true;
		end
		-- Someone is waiting for what this window lists now: its Update goes ahead of the ones of other windows
		-- (see the Awaited Window in Window Definitions)
		local data = window.data;
		if data and window.PausableUpdate and (window.HasPendingUpdate or window.__pausedUpdate or not data.TLUG) then
			window:AwaitUpdate();
		end
		if not o.g or #o.g < 1 then
			if not window:IsShown() then
				RebuildWindowNow(o, window);
				if activated then
					SetTotals(o, window.data.progress or 0, window.data.total or 0);
				else
					o.progress = window.data.progress or 0;
					o.total = window.data.total or 0;
				end
				o.visible = true;
			elseif activated and window.data then
				SetTotals(o, window.data.progress or 0, window.data.total or 0);
			end
		end
	end
	-- The click which activates such a category only moves it: expanded as well, it would push the rest of the
	-- list down and the next lazy one out from under the cursor. (One which is activated where it is expands.)
	if moved then
		-- The row which comes after it takes its place under the cursor, wherever the category went: the next lazy
		-- one can be clicked without moving the mouse
		local list = GetWindowOfRow(row);
		local rowData = list and list.PinRow and list.rowData;
		if rowData then
			for i=2,#rowData do
				if rowData[i] == o then
					if rowData[i + 1] then list:PinRow(rowData[i + 1], o); end
					break;
				end
			end
		end
		return true;
	end
end
-- The clicks an activated one has of its own
local function OnTooltipForDynamicCategory(t, tooltipInfo)
	local window = t.dynamicWindow;
	local OnTooltip = t.dynamicWindowData.OnTooltip;
	if OnTooltip then OnTooltip(t, tooltipInfo); end
	if not app.Settings:GetTooltipSetting("Show:TooltipHelp") then return; end
	local L = app.L;
	if window and window.SetFlat and app.ToggleWindowFlat then
		tooltipInfo[#tooltipInfo + 1] = {
			left = rawget(L, "DYNAMIC_CATEGORY_TOGGLE_FLAT_HELP") or "Ctrl + Right Click to switch between Flat and Categorized",
		};
	elseif window and window.ToggleSortOrder then
		tooltipInfo[#tooltipInfo + 1] = {
			left = rawget(L, "DYNAMIC_CATEGORY_TOGGLE_SORT_HELP") or "Ctrl + Right Click to reverse the order",
		};
	end
	tooltipInfo[#tooltipInfo + 1] = {
		left = rawget(L, "DYNAMIC_CATEGORY_DEACTIVATE_HELP") or "Ctrl + Shift + Right Click to deactivate this Dynamic Category",
	};
end
-- Rebuilds the window of a Dynamic Category whose totals were taken as they were (see below),
-- then applies what changed to the category and the groups it is inside of
RebuildDynamicCategoryWindow = function(o, window)
	o.__rebuildQueued = nil;
	-- (deactivated while this waited: a lazy one shows nothing of its window)
	if o.lazy then return; end
	local data = window.data;
	if not data then return; end
	local progress, total = o.progress or 0, o.total or 0;
	if window.HasPendingUpdate or not data.TLUG then
		if not window.PausableUpdate then
			window:ForceRebuild();
		else
			-- That window spreads its Update over many frames: have it do so, and come back when it is done.
			-- One which is in progress is waited for, however often that is: it was started over while this waited
			-- (everything refreshes a few times after login), and taking its totals before it is done leaves the
			-- category with the zeroes of a list which has only begun, i.e. hidden.
			-- One which has to be started is started a few times at most: then what it has will do until the
			-- list asks the next time.
			local inProgress = window.__pausedUpdate;
			local started = o.__rebuildSliced or 0;
			if inProgress or started < 3 then
				o.__rebuildSliced = inProgress and started or started + 1;
				o.__rebuildQueued = true;
				-- (without assigning its children anew: for a list of that size, that is a long frame by itself)
				if not inProgress then
					if window:IsShown() then window:Update(true); else window:UpdateInBackground(); end
				end
				app.RunAfterPausedUpdates(app.GetRelativeValue(o, "window"), RebuildDynamicCategoryWindow, o, window);
				return;
			end
		end
	end
	o.__rebuildSliced = nil;
	o.progress = data.progress or 0;
	o.total = data.total or 0;
	o.visible = true;
	progress, total = o.progress - progress, o.total - total;
	if progress ~= 0 or total ~= 0 then
		app.AdjustParentProgress(o, progress, total, 0, 0);
	end
	local w = app.GetRelativeValue(o, "window");
	if w then app.CallbackHandlers.DelayedCallback(w.Update, 0.1, w); end
end
-- A 'lazy' Dynamic Category is one which hasn't been activated: it doesn't create or build its window,
-- and only says that clicking it activates it (see ActivateDynamicCategory)
local function IsUnloaded(o)
	return o.lazy;
end
local onUpdateForDynamicCategory = function(o)
	if IsUnloaded(o) then
		o.progress = 0;
		o.total = 0;
		o.visible = true;
		return true;
	end
	local window = o.dynamicWindow;
	o.progress = nil;
	o.total = nil;
	if window then
		local data = window.data;
		if data then
			if o.g then
				-- (expanded: it counts the copies it lists. Those show what its window has, so a window which spreads
				-- its Update over many frames and has yet to do so is asked to here as well, see below)
				if window.PausableUpdate and (window.HasPendingUpdate or not data.TLUG) and not o.__rebuildQueued then
					o.__rebuildQueued = true;
					app.RunAfterPausedUpdates(app.GetRelativeValue(o, "window"), RebuildDynamicCategoryWindow, o, window);
				end
				return false;
			else
				if not app.IsUpdatePausable() and not window.PausableUpdate then
					window:ForceRebuild();
				elseif (window.HasPendingUpdate or not data.TLUG) and not o.__rebuildQueued then
					-- A window's Rebuild can't pause, so one inside of an Update which is spread over many frames
					-- would make its frame too long: use what the window has for now, and Rebuild it afterwards
					o.__rebuildQueued = true;
					app.RunAfterPausedUpdates(app.GetRelativeValue(o, "window"), RebuildDynamicCategoryWindow, o, window);
				end
				o.progress = data.progress or 0;
				o.total = data.total or 0;

				-- Increment the parent group's totals if the group is not ignored for sources
				if not o.sourceIgnored then
					local parent = o.parent;
					if parent then
						parent.total = parent.total + o.total
						parent.progress = parent.progress + o.progress
					end
				end
				o.visible = true;
				return true;
			end
		end
	end
	o.visible = false;
	return true;
end
-- Lazy Copies
-- An expanded Dynamic Category lists copies of what its window lists. For a window with a very long list (the ones
-- which spread their own Update over many frames, 'PausableUpdate') copying all of it at once is a frame of most of
-- a second, and it is copied anew whenever that window has been Updated. Such a window is copied one group at a
-- time: a group which hasn't been expanded is a copy without its content which shows the totals of the original,
-- and gets its own copies of the content when it is expanded (or popped out).
local LazyCopyOnUpdate, LazyCopyOnClick;
local function LazyCopy(source, parent)
	local g = rawget(source, "g");
	local o;
	if g and #g > 0 and not rawget(source, "OnUpdate") and not rawget(source, "OnClick") then
		o = app.CloneClassInstance(source, true);
		o.expanded = nil;
		o.__lazySource = source;
		o.__copyOf = source;
		o.OnUpdate = LazyCopyOnUpdate;
		o.OnClick = LazyCopyOnClick;
	else
		o = app.CloneClassInstance(source);
	end
	o.parent = parent;
	return o;
end
-- The copies 'new' take the place of the copies 'old' whenever the window they are copies of has been Updated: each
-- one which takes the place of another (the same Thing) is as expanded as that one was, and so on inside of it.
-- Without that, a group expanded in the list snaps back to what its window has as soon as that window is Updated.
-- (Not the lazy copies: LazyCopies takes care of those, and of what they were given.)
local function KeepExpanded(old, new)
	if not old or not new or #old < 1 or #new < 1 then return; end
	local was = {};
	local o, hash;
	for i=1,#old do
		o = old[i];
		hash = rawget(o, "hash");
		if hash then was[hash] = o; end
	end
	for i=1,#new do
		o = new[i];
		if not rawget(o, "__copyOf") then
			hash = rawget(o, "hash");
			local before = hash and was[hash];
			if before then
				o.expanded = rawget(before, "expanded");
				KeepExpanded(rawget(before, "g"), rawget(o, "g"));
			end
		end
	end
end
-- The lazy copies of the groups 'g', as expanded as the copies 'old' they take the place of were
local function LazyCopies(g, parent, old)
	local copies = {};
	local o, was;
	-- (by what they are a copy of: each list is sorted by itself, so not by their place)
	local expanded;
	if old then
		for i=1,#old do
			was = old[i];
			if rawget(was, "expanded") and rawget(was, "g") and was.__copyOf then
				if not expanded then expanded = {}; end
				expanded[was.__copyOf] = was;
			end
		end
	end
	local count = 0;
	for i=1,#g do
		-- (not what only makes sense in the window itself)
		if not rawget(g[i], "windowOnly") then
			o = LazyCopy(g[i], parent);
			was = expanded and expanded[g[i]];
			if was and o.__lazySource then
				FillLazyCopy(o, nil, was.g);
				o.expanded = rawget(was, "expanded");
			end
			count = count + 1;
			copies[count] = o;
		end
	end
	-- (the ones which are copied whole)
	KeepExpanded(old, copies);
	return copies;
end
-- Says what each of the copies 'copies' (all of their content too) is a copy of, as the lazy copies do: when the
-- window is Updated and the category copies it anew, the new copies are as expanded as these were (see LazyCopies).
-- A copy whose content isn't the one of its source (no longer the same shape) is left as it is.
local function MarkCopiesOf(copies, sources)
	if not copies or not sources or #copies ~= #sources then return; end
	local copy;
	for i=1,#copies do
		copy = copies[i];
		copy.__copyOf = sources[i];
		MarkCopiesOf(rawget(copy, "g"), rawget(sources[i], "g"));
	end
end
-- Gives the copy its content: lazy copies again, or ('deep', for a popout) all of it
FillLazyCopy = function(o, deep, old)
	local source = o.__lazySource;
	if not source then return; end
	o.__lazySource = nil;
	o.OnUpdate = nil;
	o.OnClick = nil;
	local g;
	if deep then
		g = app.CloneClassInstance(source.g);
		for i=1,#g do g[i].parent = o; end
		MarkCopiesOf(g, source.g);
	else
		g = LazyCopies(source.g, o, old);
	end
	o.g = g;
end
LazyCopyOnUpdate = function(o, parent)
	local source = o.__lazySource;
	if not source then return false; end
	if app.GetExpandedState(o) then
		-- (expanded without a click, e.g. along with everything else, or below a group which expands all of it)
		FillLazyCopy(o);
		return false;
	end
	o.progress = source.progress or 0;
	o.total = source.total or 0;
	if parent and not o.sourceIgnored then
		parent.total = (parent.total or 0) + o.total;
		parent.progress = (parent.progress or 0) + o.progress;
	end
	o.visible = app.GroupVisibilityFilter(source);
	return true;
end
-- Gives the copies in 'o' which have exactly 'remaining' left to collect their content, and so on inside of them:
-- the ones a click on 'o' expands along with it (see HandleExpandSelfAndMatchingSubGroups in Window Definitions)
local function FillMatchingCopies(o, remaining)
	local g = rawget(o, "g");
	if not g then return; end
	local copy;
	for i=1,#g do
		copy = g[i];
		if copy.__lazySource and ((copy.total or 0) - (copy.progress or 0)) == remaining then
			FillLazyCopy(copy);
			UpdateNewCopies(copy, rawget(copy, "g"));
			FillMatchingCopies(copy, remaining);
		end
	end
end
LazyCopyOnClick = function(row, button)
	local o = row.ref;
	if o then
		local wasLazy = o.__lazySource;
		FillLazyCopy(o, button == "RightButton");
		-- (so that what it was just given shows with this click, and not with the next full Update of the list)
		UpdateNewCopies(o, rawget(o, "g"));
		if wasLazy and button ~= "RightButton" then
			-- A click on its parent may have marked it as expanded along with that one (the list does that for a
			-- group which has all of what its parent is missing) while it had nothing to list: this click is the
			-- one which expands it then, and would otherwise collapse what never showed
			o.expanded = false;
			-- and the groups in it which the list is about to expand along with it get their content now
			local remaining = (o.total or 0) - (o.progress or 0);
			if remaining > 0 then FillMatchingCopies(o, remaining); end
		end
	end
	-- (and then whatever a click on a row does)
end
app.CreateDynamicCategory = app.CreateClass("DynamicCategory", "suffix", {
	dynamicWindow = function(t)
		local window = app:GetWindow(t.suffix);
		if window then
			window:RegisterRefreshCallback(function(TLUG)
				-- (a lazy one shows nothing of its window)
				if t.lazy then return; end
				if t.__lastTLUG ~= TLUG then
					local w = app.GetRelativeValue(t, "window");
					t.progress = window.data.progress; t.total = window.data.total;
					t.visible = true;
					app.CallbackHandlers.DelayedCallback(app.GetExpandedState(t) and w.Update or w.Redraw, 0.1, w, true);
				end
			end);
			t.dynamicWindow = window;
			return window;
		end
		return app.EmptyTable;
	end,
	dynamicWindowData = function(t)
		return t.dynamicWindow.data or app.EmptyTable;
	end,
	IgnoreBuildRequests = app.ReturnTrue,
	-- (its tooltip says which clicks it has: not the ones of every other row, some of which it doesn't do)
	HideRowInstructions = app.ReturnTrue,
	-- One which has been activated is always listed, also once it is complete while completed groups are hidden:
	-- it doesn't disappear right after it was activated, and stays there to be deactivated again
	OnSetVisibility = function(t)
		if not IsUnloaded(t) then return app.ReturnTrue; end
	end,
	-- A window which keeps its list in an order of its own (All Instances: by how complete they are) has the copies
	-- an expanded category lists kept in that order too. That window only sorts its own list while it is shown
	SortType = function(t)
		if IsUnloaded(t) then return; end
		local data = t.dynamicWindowData;
		return rawget(data, "PersistSortType") and rawget(data, "SortType") or nil;
	end,
	PersistSortType = app.ReturnTrue,
	-- Expanding everything in the list (Ctrl + Click on its header) leaves it as it is: expanded, it copies all of what
	-- its window lists, which is a lot for some. Ctrl + Click on the category itself does that (see ExpandCategoryFully)
	collapsedByDefault = app.ReturnTrue,
	-- Until a lazy one is clicked, say that clicking it is what fills it
	title = function(t)
		if IsUnloaded(t) then
			return app.L.CLICK_TO_CREATE_FORMAT:format((t.name or UNKNOWN) .. " " .. app.L.DYNAMIC_CATEGORY_LABEL);
		end
	end,
	name = function(t)
		return t.dynamicWindowData.text or ("Dynamic Category: " .. t.suffix);
	end,
	icon = function(t)
		return t.dynamicWindowData.icon or 134064;
	end,
	description = function(t)
		-- (looking at a lazy one doesn't create its window)
		if IsUnloaded(t) then return; end
		return t.dynamicWindowData.description;
	end,
	-- (the extra tooltip lines of its window's data, such as the Decor Storage)
	OnTooltip = function(t)
		if IsUnloaded(t) then return; end
		return OnTooltipForDynamicCategory;
	end,
	g = function(t)
		-- (nor does expanding everything)
		if IsUnloaded(t) then return; end
		if app.GetExpandedState(t) then
			local g = t.dynamicWindowData.g;
			if g and t.__lastTLUG ~= t.dynamicWindowData.TLUG then
				t.__lastTLUG = t.dynamicWindowData.TLUG
				local newG;
				if t.dynamicWindow.PausableUpdate then
					newG = LazyCopies(g, t, t.__clonedG);
				else
					local shared = g;
					for i=1,#g do
						if rawget(g[i], "windowOnly") then
							shared = {};
							for j=1,#g do
								if not rawget(g[j], "windowOnly") then shared[#shared + 1] = g[j]; end
							end
							break;
						end
					end
					newG = app.CloneClassInstance(shared);
					KeepExpanded(t.__clonedG, newG);
				end
				if newG and #newG > 0 then
					for i,o in ipairs(newG) do
						o.parent = t;
					end
					t.__clonedG = newG;
					-- These copies have yet to be Updated, without which nothing of them shows. An Update of the
					-- list which is asking for them is about to do that; anything else (the rows being drawn after
					-- the category was expanded, or its window lists something else now) is not
					if app.UpdateGroups and not app.IsUpdatePausable() then
						local progress, total, cost, upgrade = t.progress, t.total, rawget(t, "costTotal"), rawget(t, "upgradeTotal");
						t.progress, t.total, t.costTotal, t.upgradeTotal = 0, 0, 0, 0;
						app.UpdateGroups(t, newG);
						t.progress, t.total, t.costTotal, t.upgradeTotal = progress, total, cost, upgrade;
					end
				end
				return newG;
			end
		end
		return t.__clonedG;
	end,
	OnClick = function(t)
		return onClickForDynamicCategory;
	end,
	OnUpdate = function(t)
		return onUpdateForDynamicCategory;
	end,
});
-- (keeps track of them by window, see ApplyDynamicCategoryState)
local CreateDynamicCategory = app.CreateDynamicCategory;
app.CreateDynamicCategory = function(suffix, t)
	local o = CreateDynamicCategory(suffix, t);
	local categories = Categories[suffix];
	if not categories then
		categories = {};
		Categories[suffix] = categories;
	end
	categories[#categories + 1] = o;
	return o;
end
-- A window which is hidden doesn't Refresh, so its categories aren't told when its Update is done (see dynamicWindow
-- above). Whenever a window has been Updated, the categories of it which show something else take its totals:
-- whatever the order in which the list and that window were Updated, they end up the same. (An expanded one gets
-- new copies of what the window lists the next time its rows are drawn, see 'g' above.)
-- The categories of a window which someone is waiting for take what it has with the next frame: the usual way
-- (below) has them wait their turn behind the Updates of every other window
local AwaitedCategories = {};
local function RebuildAwaitedCategories()
	local pending = AwaitedCategories;
	AwaitedCategories = {};
	for i=1,#pending,2 do
		RebuildDynamicCategoryWindow(pending[i], pending[i + 1]);
	end
end
app.AddEventHandler("OnWindowUpdated", function(window, suffix, didUpdate)
	if not didUpdate then return; end
	local categories = Categories[suffix];
	local data = categories and window.data;
	if not data or not window.PausableUpdate or window.HasPendingUpdate or window.__pausedUpdate then return; end
	if window:IsAwaited() then
		local o
		for i=1,#categories do
			o = categories[i];
			if not o.lazy and rawget(o, "dynamicWindow") == window then
				AwaitedCategories[#AwaitedCategories + 1] = o;
				AwaitedCategories[#AwaitedCategories + 1] = window;
			end
		end
		if #AwaitedCategories > 0 then app.CallbackHandlers.Callback(RebuildAwaitedCategories); end
		return;
	end
	local progress, total = data.progress or 0, data.total or 0;
	local visible = true;
	local o
	for i=1,#categories do
		o = categories[i];
		if not o.lazy and not o.__rebuildQueued and rawget(o, "dynamicWindow") == window
			and ((o.progress or 0) ~= progress or (o.total or 0) ~= total or (o.visible and true or false) ~= visible) then
			-- (not right now: this can be in the middle of an Update of the list the category is in)
			o.__rebuildQueued = true;
			app.RunAfterPausedUpdates(app.GetRelativeValue(o, "window"), RebuildDynamicCategoryWindow, o, window);
		end
	end
end);
end
