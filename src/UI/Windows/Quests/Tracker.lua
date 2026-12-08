-- Quest Tracker
-- The quests the player has in their quest log, each as it is in the database: its objectives, what it rewards and
-- what it leads to. Follows the quest log as quests are accepted, abandoned and turned in.
-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local rawget, pairs, next = rawget, pairs, next;
local C_QuestLog = C_QuestLog;
local GetNumQuestLogEntries = (C_QuestLog and C_QuestLog.GetNumQuestLogEntries) or GetNumQuestLogEntries;
local C_QuestLog_GetInfo = C_QuestLog and C_QuestLog.GetInfo;
local GetQuestLogTitle = GetQuestLogTitle;

-- App locals
local CloneClassInstance = app.CloneClassInstance;

-- (rawget: not reported as missing until the strings are in the compiled database)
local NAME = rawget(L, "QUEST_TRACKER") or "Quest Tracker";
local DESCRIPTION = rawget(L, "QUEST_TRACKER_TOOLTIP")
	or "The quests in your quest log, with their objectives and everything they reward. It follows your quest log as you accept, abandon and turn in quests.";

-- The IDs of the quests which are in the quest log, as the keys of 'ids'
-- (not the hidden ones, such as a World Quest of the area the player is in)
local function CollectQuestIDs(ids)
	local count = GetNumQuestLogEntries and GetNumQuestLogEntries() or 0;
	if C_QuestLog_GetInfo then
		local info, questID;
		for i=1,count do
			info = C_QuestLog_GetInfo(i);
			if info and not info.isHeader and not info.isHidden then
				questID = info.questID;
				if questID and questID > 0 then ids[questID] = true; end
			end
		end
	elseif GetQuestLogTitle then
		-- (the quests under a header which is collapsed in the quest log are not among its entries)
		local _, isHeader, questID;
		for i=1,count do
			_, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(i);
			if not isHeader and questID and questID > 0 then ids[questID] = true; end
		end
	end
	return ids;
end
-- The quest as it is listed here: a copy of the one in the database, or one made from its ID where it isn't in there
local function CreateTrackedQuest(questID, data)
	local source = app.SearchForObject("questID", questID, "key");
	local quest;
	if source then
		quest = CloneClassInstance(source);
		-- (where it is in the database, for its tooltip)
		quest.sourceParent = rawget(source, "parent");
	else
		quest = app.CreateQuest(questID);
	end
	quest.parent = data;
	-- (it is in the quest log: listed whatever the filters make of it)
	if not rawget(quest, "OnUpdate") then quest.OnUpdate = app.ForceShowUpdate; end
	return quest;
end
-- Lists the quests which are in the quest log now. The ones which were listed already stay as they are (expanded or not)
local function BuildTrackedQuests(self, data)
	local ids = CollectQuestIDs({});
	local old, g, count = data.g, {}, 0;
	local quest, questID;
	for i=1,#old do
		quest = old[i];
		questID = quest.questID;
		if questID and ids[questID] then
			ids[questID] = nil;
			count = count + 1;
			g[count] = quest;
		end
	end
	for id in pairs(ids) do
		count = count + 1;
		g[count] = CreateTrackedQuest(id, data);
	end
	data.g = g;
	data.SortType = "name";
	self:AssignChildren();
end
-- Whether the quests which are listed are the ones in the quest log
local function IsUpToDate(data)
	local ids = CollectQuestIDs({});
	local g = data.g;
	local questID;
	for i=1,#g do
		questID = g[i].questID;
		if not (questID and ids[questID]) then return false; end
		ids[questID] = nil;
	end
	return next(ids) == nil;
end
-- The quest log changed: lists it anew if that is about which quests are in it
local function CheckQuestLog(self)
	local data = self.data;
	if not data or data.dirty or IsUpToDate(data) then return; end
	data.dirty = true;
	if self:IsShown() then
		self:Update(true);
	else
		self.HasPendingUpdate = true;
	end
end
local function OnQuestLogChanged(self)
	-- (these come in bursts)
	app.CallbackHandlers.DelayedCallback(CheckQuestLog, 0.25, self);
end

-- Implementation
app:CreateWindow("Tracker", {
	SettingsName = NAME,
	SettingsGroup = "Progress",
	Commands = { "atttracker" },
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
		self:RegisterEvent("QUEST_LOG_UPDATE");
		self:RegisterEvent("QUEST_ACCEPTED");
		self:RegisterEvent("QUEST_REMOVED");
	end,
});
