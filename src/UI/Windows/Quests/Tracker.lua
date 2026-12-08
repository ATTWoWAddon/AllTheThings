-- Quest Tracker
-- The quests the player has in their quest log, each as it is in the database: its objectives, what it rewards and
-- what it leads to, under the header it has in the quest log. Follows the quest log as quests are accepted, abandoned
-- and turned in. It can list only the quests which are tracked in the quest log, and the ones which are nearest to
-- done first.
-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local rawget, pairs, pcall, tconcat = rawget, pairs, pcall, table.concat;
local C_QuestLog = C_QuestLog;
local GetNumQuestLogEntries = (C_QuestLog and C_QuestLog.GetNumQuestLogEntries) or GetNumQuestLogEntries;
local C_QuestLog_GetInfo = C_QuestLog and C_QuestLog.GetInfo;
local C_QuestLog_GetQuestWatchType = C_QuestLog and C_QuestLog.GetQuestWatchType;
local C_QuestLog_GetQuestObjectives = C_QuestLog and C_QuestLog.GetQuestObjectives;
local IsQuestReady = (C_QuestLog and C_QuestLog.IsComplete) or IsQuestComplete;
local GetQuestLogTitle, IsQuestWatched = GetQuestLogTitle, IsQuestWatched;
local IsShiftKeyDown, IsControlKeyDown = IsShiftKeyDown, IsControlKeyDown;

-- App locals
local CloneClassInstance = app.CloneClassInstance;

-- (rawget: not reported as missing until the strings are in the compiled database)
local NAME = rawget(L, "QUEST_TRACKER") or "Quest Tracker";
local DESCRIPTION = rawget(L, "QUEST_TRACKER_TOOLTIP")
	or "The quests in your quest log, with their objectives and everything they reward. It follows your quest log as you accept, abandon and turn in quests.";
local NEXT_NAME = rawget(L, "QUEST_TRACKER_NEXT") or "Next in Chain";
local NEXT_DESCRIPTION = rawget(L, "QUEST_TRACKER_NEXT_TOOLTIP") or "The quests which require this quest to be completed.";
local COLLAPSED_NAME = rawget(L, "QUEST_TRACKER_COLLAPSED") or "Collapsed in your quest log";
local COLLAPSED_DESCRIPTION = rawget(L, "QUEST_TRACKER_COLLAPSED_TOOLTIP")
	or "The game doesn't list the quests under a header which is collapsed in the quest log. Expand it there to see them here.";
-- (the header of quests which have none in the quest log)
local OTHER_HEADER = QUESTS_LABEL or "Quests";

-- Private Variables
local TrackedOnly, ByProgress;

-- How near to done the quest is: 2 when it is ready to be turned in, and otherwise how much of its objectives is
-- done (0 to 1)
local function GetQuestProgress(o)
	local questID = o.questID;
	if not questID then return -1; end
	if IsQuestReady and IsQuestReady(questID) then return 2; end
	local objectives = C_QuestLog_GetQuestObjectives and C_QuestLog_GetQuestObjectives(questID);
	local count = objectives and #objectives or 0;
	if count < 1 then return 0; end
	local done, objective, required = 0, nil, nil;
	for i=1,count do
		objective = objectives[i];
		if objective.finished then
			done = done + 1;
		else
			required = objective.numRequired or 0;
			if required > 0 then
				local fulfilled = (objective.numFulfilled or 0) / required;
				done = done + (fulfilled < 1 and fulfilled or 1);
			end
		end
	end
	return done / count;
end
-- The quests which are nearest to done first
local function SortByProgress(a, b)
	local ap, bp = GetQuestProgress(a), GetQuestProgress(b);
	if ap ~= bp then return ap > bp; end
	return app.SortDefaults.name(a, b);
end
-- Has the quests of the header in the order which is asked for: by name, or by how near to done they are (sorted
-- anew whenever the rows are, since that changes as the player goes)
local function ApplySort(header)
	if ByProgress then
		header.SortType = SortByProgress;
		header.PersistSortType = true;
	else
		header.SortType = "name";
		header.PersistSortType = nil;
	end
end

-- What is in the quest log:
--   entries     { questID, header } for each quest, in the order of the quest log
--   collapsed   the names of the headers which are collapsed, where the game leaves out their quests for that
--   signature   a text which is the same for as long as this window would list the same
-- Not the hidden quests (such as a World Quest of the area the player is in) and, with 'trackedOnly', only the
-- quests which are tracked in the quest log.
local function ReadQuestLog(trackedOnly)
	local entries, collapsed, parts, count = {}, {}, {}, 0;
	local total = GetNumQuestLogEntries and GetNumQuestLogEntries() or 0;
	local header, questID;
	if C_QuestLog_GetInfo then
		local info;
		for i=1,total do
			info = C_QuestLog_GetInfo(i);
			if info then
				if info.isHeader then
					header = info.title;
				elseif not info.isHidden then
					questID = info.questID;
					if questID and questID > 0
						and (not trackedOnly or (C_QuestLog_GetQuestWatchType and C_QuestLog_GetQuestWatchType(questID) ~= nil)) then
						count = count + 1;
						entries[count] = { questID = questID, header = header };
						parts[#parts + 1] = (header or "") .. ":" .. questID;
					end
				end
			end
		end
	elseif GetQuestLogTitle then
		local title, isHeader, isCollapsed, _;
		for i=1,total do
			title, _, _, isHeader, isCollapsed, _, _, questID = GetQuestLogTitle(i);
			if isHeader then
				header = title;
				if isCollapsed then
					collapsed[#collapsed + 1] = title;
					parts[#parts + 1] = (title or "") .. ":-";
				end
			elseif questID and questID > 0 and (not trackedOnly or (IsQuestWatched and IsQuestWatched(i))) then
				count = count + 1;
				entries[count] = { questID = questID, header = header };
				parts[#parts + 1] = (header or "") .. ":" .. questID;
			end
		end
	end
	return entries, collapsed, tconcat(parts, ";");
end
-- Adds the quests which require this one, under a header of their own at the end of what the quest lists
local function AddNextQuests(quest, questID)
	local results = app.SearchForField("sourceQuestID", questID);
	if not results or #results < 1 then return; end
	local seen, g = {}, nil;
	local o, id, nextQuest;
	for i=1,#results do
		o = results[i];
		id = o.questID;
		if id and id ~= questID and o.key == "questID" and not seen[id] then
			seen[id] = true;
			nextQuest = CloneClassInstance(o);
			nextQuest.sourceParent = rawget(o, "parent");
			if not g then g = {}; end
			g[#g + 1] = nextQuest;
		end
	end
	if not g then return; end
	local header = app.CreateRawText(NEXT_NAME, {
		icon = app.asset("Interface_Quest_header"),
		description = NEXT_DESCRIPTION,
		-- (not a part of what this quest has to collect)
		sourceIgnored = true,
		SortType = "name",
		g = g,
	});
	for i=1,#g do g[i].parent = header; end
	header.parent = quest;
	local questg = rawget(quest, "g");
	if not questg then
		questg = {};
		quest.g = questg;
	end
	questg[#questg + 1] = header;
end
-- The quest as it is listed here: a copy of the one in the database, or one made from its ID where it isn't in there
local function CreateTrackedQuest(questID)
	local source = app.SearchForObject("questID", questID, "key");
	local quest;
	if source then
		quest = CloneClassInstance(source);
		-- (where it is in the database, for its tooltip)
		quest.sourceParent = rawget(source, "parent");
	else
		quest = app.CreateQuest(questID);
	end
	-- (it is in the quest log: listed whatever the filters make of it)
	if not rawget(quest, "OnUpdate") then quest.OnUpdate = app.ForceShowUpdate; end
	AddNextQuests(quest, questID);
	return quest;
end
-- A header of the quest log
local function CreateLogHeader(name, data)
	return app.CreateRawText(name, {
		icon = app.asset("Interface_Quest_header"),
		OnUpdate = app.ForceShowUpdate,
		expanded = true,
		parent = data,
	});
end
-- Lists what is in the quest log now. The quests and headers which were listed already stay the rows they are
-- (expanded or not)
local function BuildTrackedQuests(self, data)
	local entries, collapsed, signature = ReadQuestLog(TrackedOnly);
	data.signature = signature;
	local oldQuests, oldHeaders = data.quests or {}, data.headers or {};
	local quests, headers, g = {}, {}, {};
	local function GetHeader(name)
		name = name or OTHER_HEADER;
		local header = headers[name];
		if not header then
			header = oldHeaders[name] or CreateLogHeader(name, data);
			header.g = {};
			ApplySort(header);
			headers[name] = header;
			g[#g + 1] = header;
		end
		return header;
	end
	local entry, header, quest, questID;
	for i=1,#entries do
		entry = entries[i];
		questID = entry.questID;
		-- (the game can list a quest under two headers: once is enough here)
		if not quests[questID] then
			header = GetHeader(entry.header);
			quest = oldQuests[questID] or CreateTrackedQuest(questID);
			quest.parent = header;
			quests[questID] = quest;
			header.g[#header.g + 1] = quest;
		end
	end
	for i=1,#collapsed do
		header = GetHeader(collapsed[i]);
		if #header.g < 1 then
			header.g[1] = app.CreateRawText(COLLAPSED_NAME, {
				description = COLLAPSED_DESCRIPTION,
				OnUpdate = app.AlwaysShowUpdate,
				parent = header,
			});
		end
	end
	data.g, data.quests, data.headers = g, quests, headers;
	data.SortType = "name";
	self:AssignChildren();
end
-- Lists the quest log anew, now or the next time the window is shown
local function Rebuild(self)
	local data = self.data;
	if not data then return; end
	data.dirty = true;
	if self:IsShown() then
		self:Update(true);
	else
		self.HasPendingUpdate = true;
	end
end
-- The quest log changed: lists it anew if what is listed of it would be something else
local function CheckQuestLog(self)
	local data = self.data;
	if not data or data.dirty then return; end
	local _, _, signature = ReadQuestLog(TrackedOnly);
	if signature ~= data.signature then Rebuild(self); end
end
local function OnQuestLogChanged(self)
	-- (these come in bursts)
	app.CallbackHandlers.DelayedCallback(CheckQuestLog, 0.25, self);
end

-- Implementation
app:CreateWindow("Tracker", {
	SettingsName = NAME,
	SettingsGroup = "Progress",
	Commands = { "atttracker", "attqt" },
	Defaults = {
		TrackedOnly = false,
		ByProgress = false,
	},
	-- Whether only the quests which are tracked in the quest log are listed.
	-- Ctrl + Right Click on the top row of the window switches between that and all of them
	GetTrackedOnly = function(self)
		return TrackedOnly;
	end,
	SetTrackedOnly = function(self, trackedOnly)
		trackedOnly = trackedOnly and true or false;
		if TrackedOnly ~= trackedOnly then
			TrackedOnly = trackedOnly;
			Rebuild(self);
		end
	end,
	ToggleTrackedOnly = function(self)
		self:SetTrackedOnly(not TrackedOnly);
		if self.Settings and self.OnSave then self:OnSave(self.Settings); end
	end,
	-- Whether the quests under each header are listed by how near to done they are: the ones which are ready to be
	-- turned in first, then by how much of their objectives is done. Otherwise by name.
	-- Ctrl + Shift + Right Click on the top row of the window switches between the two
	GetByProgress = function(self)
		return ByProgress;
	end,
	SetByProgress = function(self, byProgress)
		byProgress = byProgress and true or false;
		if ByProgress ~= byProgress then
			ByProgress = byProgress;
			local data = self.data;
			local g = data and data.g;
			if g and #g > 0 then
				for i=1,#g do ApplySort(g[i]); end
				-- (the rows are sorted as they are listed anew)
				if self:IsShown() then self:Update(); end
			end
		end
	end,
	ToggleByProgress = function(self)
		self:SetByProgress(not ByProgress);
		if self.Settings and self.OnSave then self:OnSave(self.Settings); end
	end,
	OnLoad = function(self, settings)
		self:SetTrackedOnly(settings.TrackedOnly);
		self:SetByProgress(settings.ByProgress);
	end,
	OnSave = function(self, settings)
		settings.TrackedOnly = TrackedOnly;
		settings.ByProgress = ByProgress;
	end,
	OnInit = function(self, handlers)
		self:SetData(app.CreateRawText(NAME, {
			icon = app.asset("Interface_Quest_header"),
			description = DESCRIPTION,
			visible = true,
			expanded = true,
			back = 1,
			indent = 0,
			g = {},
			dirty = true,
			OnClick = function(row, button)
				if button == "RightButton" and IsControlKeyDown() then
					if IsShiftKeyDown() then
						self:ToggleByProgress();
					else
						self:ToggleTrackedOnly();
					end
					return true;
				end
			end,
			OnTooltip = function(t, tooltipInfo)
				if not app.Settings:GetTooltipSetting("Show:TooltipHelp") then return; end
				tooltipInfo[#tooltipInfo + 1] = {
					left = TrackedOnly
						and (rawget(L, "QUEST_TRACKER_ALL_HELP") or "Ctrl + Right Click to list every quest in your quest log")
						or (rawget(L, "QUEST_TRACKER_TRACKED_HELP") or "Ctrl + Right Click to list only the quests you are tracking"),
				};
				tooltipInfo[#tooltipInfo + 1] = {
					left = ByProgress
						and (rawget(L, "QUEST_TRACKER_BY_NAME_HELP") or "Ctrl + Shift + Right Click to list the quests by name")
						or (rawget(L, "QUEST_TRACKER_BY_PROGRESS_HELP") or "Ctrl + Shift + Right Click to list the quests nearest to done first"),
				};
			end,
			OnUpdate = function(data)
				if data.dirty then
					data.dirty = nil;
					BuildTrackedQuests(self, data);
				end
			end,
		}));
		handlers.QUEST_LOG_UPDATE = OnQuestLogChanged;
		handlers.QUEST_ACCEPTED = OnQuestLogChanged;
		handlers.QUEST_REMOVED = OnQuestLogChanged;
		handlers.QUEST_WATCH_LIST_CHANGED = OnQuestLogChanged;
		self:RegisterEvent("QUEST_LOG_UPDATE");
		self:RegisterEvent("QUEST_ACCEPTED");
		self:RegisterEvent("QUEST_REMOVED");
		-- (not an event of every version of the game, and registering one it doesn't have is an error)
		pcall(self.RegisterEvent, self, "QUEST_WATCH_LIST_CHANGED");
	end,
});
