-- App locals
local _, app = ...;
local L = app.L;
local contains = app.contains

-- Global locals
local ipairs, next, pairs, select, tonumber, tinsert, tremove, rawget
	= ipairs, next, pairs, select, tonumber, tinsert, tremove, rawget;
local GetAchievementCriteriaInfo, GetAchievementNumCriteria, GetAchievementInfo, GetCategoryInfo, GetCategoryList, GetGuildCategoryList, GetCategoryNumAchievements
	= GetAchievementCriteriaInfo, GetAchievementNumCriteria, GetAchievementInfo, GetCategoryInfo, GetCategoryList, GetGuildCategoryList, GetCategoryNumAchievements;

-- App locals
local GetRelativeValue = app.GetRelativeValue;

-- Module locals
local AchievementPriority = setmetatable({
	[92] = -100,		-- General / Character [Retail]
	[96] = -99,			-- Quests
	[97] = -98,			-- Exploration
	[15522] = -97,		-- Delves
	[95] = -96,			-- Player vs. Player
	[168] = -95,		-- Dungeons & Raids
	[169] = -94,		-- Professions
	[201] = -93,		-- Reputations
	[15165] = -92,		-- Scenarios
	[155] = -91,		-- World Events
	[15117] = -90,		-- Pet Battles
	[15246] = -89,		-- Collections
	[15301] = -88,		-- Expansion Features
	[81] = 100000,		-- Feats of Strength
	[15234] = 100001,	-- Legacy
	[15076] = 100002,	-- Guild
}, { __index = function(t, id) return id; end });
local function cacheAchievementData(self, categories, g)
	if g then
		for i,o in ipairs(g) do
			if o.achievementCategoryID then
				categories[o.achievementCategoryID] = o;
				if not o.g then
					o.g = {};
				else
					cacheAchievementData(self, categories, o.g);
				end
			elseif o.achievementID then
				self.achievements[o.achievementID] = o;
			end
		end
	end
end
local function getAchievementCategory(categories, achievementCategoryID)
	local c = categories[achievementCategoryID];
	if not c then
		c = app.CreateAchievementCategory(achievementCategoryID);
		categories[achievementCategoryID] = c;
		c.g = {};

		local p = getAchievementCategory(categories, c.parentCategoryID);
		if not p.g then p.g = {}; end
		p.g[#p.g+1] = c
		c.parent = p;
	end
	return c;
end
local function achievementSort(a, b)
	if a.achievementCategoryID then
		if b.achievementCategoryID then
			return AchievementPriority[a.achievementCategoryID] < AchievementPriority[b.achievementCategoryID];
		end
		return true;
	elseif b.achievementCategoryID then
		return false;
	end
	if a.rank then
		if b.rank then
			if a.type then
				if b.type then
					if a.type == b.type then
						return a.rank < b.rank;
					else
						return a.type < b.type;
					end
				end
				return true;
			elseif b.type then
				return false;
			end
			return a.rank < b.rank;
		end
		return true;
	elseif b.rank then
		return false;
	end
	return app.SortDefaults.name(a, b);
end;
local function UpdateMissingAchievements(self)
	if GetCategoryList and GetCategoryNumAchievements then
		for _,categoryID in ipairs(GetCategoryList()) do
			local numAchievements = GetCategoryNumAchievements(categoryID);
			if numAchievements and numAchievements > 0 then
				for i=1,numAchievements,1 do
					local achievementID, _, _, _, _, _, _, _, _, _, _, isGuildAch, _, _, isStatistic = GetAchievementInfo(categoryID, i);
					if achievementID and not isStatistic and not self.data.achievements[achievementID] then
						local achievement = (isGuildAch and app.CreateGuildAchievement or app.CreateAchievement)(achievementID);
						self.data.achievements[i] = achievement;
						achievement.parent = getAchievementCategory(self.data.categories, -1);-- achievement.parentCategoryID);
						achievement.description = L.ACHIEVEMENTS_NO_SOURCE;
						if not achievement.u or achievement.u ~= 1 then
							achievement.parent.g[#achievement.parent.g+1] = achievement
						end
						local numCriteria = GetAchievementNumCriteria(achievementID);
						if numCriteria > 0 then
							local g = {};
							for j=1,numCriteria,1 do
								local criteriaUID = select(10, GetAchievementCriteriaInfo(achievementID, j));
								local criteriaObject = app.CreateAchievementCriteria(criteriaUID);
								criteriaObject.parent = achievement;
								g[#g+1] = criteriaObject
							end
							achievement.g = g;
						end
						app.CacheFields(achievement, true);

						-- Put a copy in Unsorted.
						app:GetWindow("Unsorted"):AddUnsortedAchievement(achievement);
					end
				end
			end
		end
	end
	app.Sort(self.data.g, achievementSort, true);
	self:Update(true);
end

-- app.Sort(g, achievementSort, true) which pauses between the groups it sorts when this is inside of an Update that
-- is spread over many frames (see app.PauseUpdateIfDue). Returns true when that Update was cancelled meanwhile
local function SortAchievementsPausing(g)
	if not g then return; end
	app.Sort(g, achievementSort);
	if app.PauseUpdateIfDue() then return true; end
	for i=#g,1,-1 do
		local o = g[i];
		if o and SortAchievementsPausing(rawget(o, "g")) then return true; end
	end
end
-- Lists every achievement in the database: under its category of the game, or ('flat') right under the data.
-- Inside of an Update which is spread over many frames this pauses along with it. One which is cancelled while it
-- is paused leaves what it has listed so far, and the next Update goes on from there
local function BuildAchievements(data, flat)
	local categories = data.categories;
	categories[-1] = data;
	if not flat then
		if GetCategoryList then
			for _,categoryID in ipairs(GetCategoryList()) do
				getAchievementCategory(categories, categoryID);
			end
		end
		if GetGuildCategoryList then
			for _,categoryID in ipairs(GetGuildCategoryList()) do
				getAchievementCategory(categories, categoryID);
			end
		end
	end
	cacheAchievementData(data, categories, data.g);
	-- (by a list of its own: the container may be given more while this is paused)
	local container = app.GetFieldContainer("achievementID");
	local ids, count = {}, 0;
	for i in next,container do
		count = count + 1;
		ids[count] = i;
	end
	local PauseIfDue = app.PauseUpdateIfDue;
	local sincePause = 0;
	for index=1,count do
		local i = ids[index];
		local matches = container[i];
		if matches and not data.achievements[i] then
			-- (only for the ones which are still to do: after a build which was cancelled, the ones it had done
			-- are gone through in no time)
			sincePause = sincePause + 1;
			if sincePause >= 16 then
				sincePause = 0;
				if PauseIfDue() then return; end
			end
			-- (only the sources in the main list: the cache holds those of Unsorted and the other hidden lists as well.
			-- An achievement which is only in those is skipped like a statistic: not listed, nor as one without a source)
			local mostAccessibleSource, hidden;
			for j,o in ipairs(matches) do
				if o.key == "achievementID" or o.key == "guildAchievementID" then
					if not app.IsInDatabase(o) then
						hidden = true;
					else
						if GetRelativeValue(o, "_hqt") or GetRelativeValue(o, "u") == 1 or o.isStatistic then
							data.achievements[i] = true;
						else
							mostAccessibleSource = o;
						end
						hidden = nil;
						break;
					end
				end
			end
			if hidden then data.achievements[i] = true; end
			if mostAccessibleSource then
				local achievement = (mostAccessibleSource.isGuild and app.CreateGuildAchievement or app.CreateAchievement)(tonumber(i));
				for key,value in pairs(mostAccessibleSource) do
					achievement[key] = value;
				end
				if mostAccessibleSource.parent then
					achievement.sourceParent = mostAccessibleSource.parent;
					if not mostAccessibleSource.sourceQuests then
						local questID = GetRelativeValue(mostAccessibleSource, "questID");
						if questID then
							if not achievement.sourceQuests then
								achievement.sourceQuests = {};
							end
							if not contains(achievement.sourceQuests, questID) then
								achievement.sourceQuests[#achievement.sourceQuests+1] = questID
							end
						else
							local sourceQuests = GetRelativeValue(mostAccessibleSource, "sourceQuests");
							if sourceQuests then
								if not achievement.sourceQuests then
									achievement.sourceQuests = {};
									for k,questID in ipairs(sourceQuests) do
										achievement.sourceQuests[#achievement.sourceQuests+1] = questID
									end
								else
									for k,questID in ipairs(sourceQuests) do
										if not contains(achievement.sourceQuests, questID) then
											achievement.sourceQuests[#achievement.sourceQuests+1] = questID
										end
									end
								end
							end
						end
					end
				end
				achievement.progress = nil;
				achievement.total = nil;
				achievement.g = nil;
				achievement.parent = flat and data or getAchievementCategory(categories, achievement.parentCategoryID);
				achievement.parent.g[#achievement.parent.g+1] = achievement
				data.achievements[i] = achievement;
			end
		end
	end
	-- (the button goes back to the top once everything is sorted: it may be there from a build which was cancelled)
	local button = data.CheckForMissingButton;
	for index=#data.g,1,-1 do
		if data.g[index] == button then tremove(data.g, index); end
	end
	if SortAchievementsPausing(data.g) then return; end
	tinsert(data.g, 1, button);
	button.parent = data;
	data.OnUpdate = nil;
end
local function OnUpdateCategorized(data)
	BuildAchievements(data);
end
local function OnUpdateFlat(data)
	BuildAchievements(data, true);
end

-- Private Variables
local Flat;

-- Implementation
app:CreateWindow("Achievements", {
	SettingsGroup = "Collections",
	AllowCompleteSound = true,
	IsDynamicCategory = true,
	Commands = { "attachievements", "attach" },
	Defaults = {
		Flat = false,
	},
	-- (the same Flat option as the other collection windows have, see Mounts)
	OnUpdateCategorized = OnUpdateCategorized,
	OnUpdateFlat = OnUpdateFlat,
	GetFlat = function(self)
		return Flat;
	end,
	SetFlat = function(self, flat)
		flat = flat and true or false;
		if Flat ~= flat then
			Flat = flat;
			local data = self.data;
			data.OnUpdate = flat and OnUpdateFlat or OnUpdateCategorized;
			-- (it is listed anew, so what it remembers of having listed goes too)
			data.g = {};
			data.achievements = {};
			data.categories = {};
			self:Rebuild();
			if self.IsDynamicCategory and self:IsShown() then
				app:GetWindow("Prime"):Update();
			end
		end
	end,
	ToggleFlat = function(self)
		self:SetFlat(not self:GetFlat());
	end,
	OnLoad = function(self, settings)
		self:SetFlat(settings.Flat);
	end,
	OnSave = function(self, settings)
		settings.Flat = Flat;
	end,
	OnInit = function(self, handlers)
		self:SetData(app.CreateCustomHeader(app.HeaderConstants.ACHIEVEMENTS, {
			description = L.ACHIEVEMENTS_TOOLTIP,
			IgnoreBuildRequests = true,
			visible = true,
			expanded = true,
			back = 1,
			g = {},
			achievements = {},
			categories = {},
			CheckForMissingButton = app.CreateRawText(L.ACHIEVEMENTS_CHECK_MISSING, {
				description = L.ACHIEVEMENTS_MISSING_DESC,
				icon = 132089,
				-- (not listed by the Dynamic Category of this window in the Main list)
				windowOnly = true,
				OnClick = function(row, button)
					-- Only run this once per session.
					local uma = UpdateMissingAchievements;
					if uma then
						UpdateMissingAchievements = nil;
						uma(self);
					end
					local window = app.GetRelativeValue(row.ref, "window");
					if window ~= self then window:Update(true); end
					return true;
				end,
				OnUpdate = function(data)
					data.visible = not not UpdateMissingAchievements;
					return true;
				end,
			}),
			OnUpdate = OnUpdateCategorized,
		}));
		if not (GetCategoryInfo and GetCategoryInfo(92) ~= "") then
			self.data.description = L.ACHIEVEMENTS_WRATH_SECTION_DESC;
		end
	end,
});
