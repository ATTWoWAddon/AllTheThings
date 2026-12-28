-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local ipairs, pairs, floor, tinsert, tonumber, setmetatable
	= ipairs, pairs, floor, tinsert, tonumber, setmetatable

-- App locals
local GetRelativeValue, GetDeepestRelativeFunc = app.GetRelativeValue, app.GetDeepestRelativeFunc;
local CloneClassInstance, PauseUpdateIfDue = app.CloneClassInstance, app.PauseUpdateIfDue;

-- Implementation
-- Every recipe of any profession in the database (shared between all profession windows), once it has been collected
local AnyProfessionRecipeGroups;
local WhiteListedClassTypeForSpells = setmetatable({
	Recipe = true,
	RecipeWithItem = true,
	Spell = true,
}, {
	__index = function(t, __type)
		if __type then t[__type] = false; end
		return false;
	end,
});
local function AnyProfessionRecipeFilter(group)
	if group.requireSkill and group.spellID and not group.g and WhiteListedClassTypeForSpells[group.__type] then
		return true;
	end
end
-- app:BuildFlatSearchFilteredResponse, which pauses along with an Update that is spread over many frames (see
-- app.PauseUpdateIfDue): that is the whole database for the first profession window. 'state' counts the groups since
-- the last time it asked. Returns true when that Update was cancelled meanwhile
local function CollectGroupsPausing(groups, filter, t, state)
	local group, g
	for i=1,#groups do
		group = groups[i];
		if group and not group.IgnoreBuildRequests then
			if filter(group) then
				t[#t+1] = CloneClassInstance(group);
			else
				g = group.g;
				if g and CollectGroupsPausing(g, filter, t, state) then return true; end
			end
		end
		state.count = state.count + 1;
		if state.count >= 256 then
			state.count = 0;
			if PauseUpdateIfDue() then return true; end
		end
	end
end
function app:CreateDynamicProfessionCategory(name, commands, professionID, specializationProfessionIDs)
	app:CreateWindow("Recipes: " .. name, {
		SettingsGroup = "Professions",
		AllowCompleteSound = true,
		IsDynamicCategory = true,
		DynamicCategoryHeader = app.HeaderConstants.PROFESSIONS,
		DynamicProfessionID = professionID,
		Commands = commands,
		OnInit = function(self, handlers)
			local function ProfessionFilter(group)
				local v = group.requireSkill;
				if v and (v == professionID or app.SkillDB.SpellToSkill[app.SkillDB.SpecializationSpells[v] or 0] == professionID) and group.spellID and not group.g and WhiteListedClassTypeForSpells[group.__type] then
					return true;
				end
			end
			self:SetData(app.CreateProfession(professionID, {
				description = L.PROFESSIONS_TOOLTIP,
				requireSkill = professionID,
				visible = true,
				expanded = true,
				back = 1,
				g = {},
				OnUpdate = function(data)
					-- Inside of an Update which is spread over many frames this pauses along with it. What it lists is
					-- only given to the data once all of it is there: one which is cancelled while it is paused leaves
					-- nothing behind, and the next Update builds it anew
					local g = data.g;
					if #g < 1 then
						local state = { count = 0 };
						local all = AnyProfessionRecipeGroups;
						if not all then
							-- Build the base lookup table matching most of the filter requirements. (This is shared between all profession windows)
							all = {};
							if CollectGroupsPausing(app:GetDatabaseRoot().g, AnyProfessionRecipeFilter, all, state) then return; end
							AnyProfessionRecipeGroups = all;
						end
						local results = {};
						if CollectGroupsPausing(all, ProfessionFilter, results, state) then return; end
						if #results > 0 then
							-- Find all associated spellIDs
							local associatedSpellIDs, spellIDs, spellCount = {}, {}, 0;
							for i,result in ipairs(results) do
								local spellID = result.spellID;
								if spellID and not associatedSpellIDs[spellID] then
									associatedSpellIDs[spellID] = true;
									spellCount = spellCount + 1;
									spellIDs[spellCount] = spellID;
								end
							end

							-- Build specialization headers
							local built = {};
							local specializations = {};
							if specializationProfessionIDs then
								for i,spellID in ipairs(specializationProfessionIDs) do
									local specialization = app.CreateProfession(spellID);
									specialization.SortType = "name";
									specialization.parent = data;
									specialization.g = {};
									built[#built+1] = specialization
									specializations[spellID] = specialization;
								end
							end

							local expansions = setmetatable({}, {
								__index = function(t, expansionID)
									local expansion = app.CreateExpansion(expansionID);
									t[expansionID] = expansion;
									expansion.SortType = "name";
									expansion.parent = data;
									expansion.g = {};
									return expansion;
								end,
							});
							local events = {};
							local recipes = {};
							-- (by the recipes which were found, not by every spell there is)
							local container = app.GetFieldContainer("spellID");
							local sincePause = 0;
							for index=1,spellCount do
								local spellID = spellIDs[index];
								-- (only the sources in the main list: the cache holds those of Unsorted and the other
								-- hidden lists as well, which shouldn't be the source a recipe is listed by)
								local sources = container[spellID];
								if sources then
									local inDatabase = {};
									for i=1,#sources do
										if app.IsInDatabase(sources[i]) then inDatabase[#inDatabase + 1] = sources[i]; end
									end
									sources = inDatabase;
								end
								sincePause = sincePause + 1;
								if sincePause >= 16 then
									sincePause = 0;
									if PauseUpdateIfDue() then return; end
								end
								if sources and not recipes[spellID] then
									local count = #sources;
									if count > 0 then
										if count > 1 then
											-- Find the most accessible version of the thing.
											app.Sort(sources, app.SortDefaults.Accessibility);
										end
										local mostAccessibleSource = sources[1];
										if not mostAccessibleSource.u or mostAccessibleSource.u ~= 1 then
											local recipe = app.CreateRecipe(tonumber(spellID));
											recipe.sourceParent = mostAccessibleSource;
											local u = GetRelativeValue(mostAccessibleSource, "u");
											if u then recipe.u = u; end
											local phase = GetRelativeValue(mostAccessibleSource, "phase");
											if phase then recipe.phase = phase; end
											local e = GetRelativeValue(mostAccessibleSource, "e");
											if e then recipe.e = e; end
											local awp = GetRelativeValue(mostAccessibleSource, "awp");
											if awp then recipe.awp = awp; end
											local rwp = GetRelativeValue(mostAccessibleSource, "rwp");
											if rwp then recipe.rwp = rwp; end
											local r = GetRelativeValue(mostAccessibleSource, "r");
											if r then recipe.r = r; end
											local c = GetRelativeValue(mostAccessibleSource, "c");
											if c then recipe.c = c; end
											for key,value in pairs(mostAccessibleSource) do
												recipe[key] = value;
											end
											recipe.parent = data;
											recipe.progress = nil;
											recipe.total = nil;
											recipe.itemID = nil;
											recipe.cost = nil;
											recipe.g = nil;
											local specialization = recipe.requireSkill or professionID;
											recipe.requireSkill = specialization;
											if specialization ~= professionID then
												recipe.parent = specializations[specialization] or data;
											else
												if not awp then awp = 10000 end;
												for i=2,#sources,1 do
													local sourceAWP = GetRelativeValue(sources[i], "awp") or 10000;
													if sourceAWP < awp then
														awp = sourceAWP;
													end
												end
												recipe.parent = expansions[floor(awp / 10000)] or data;

												if e then
													local headerID = GetDeepestRelativeFunc(mostAccessibleSource.parent, function(group)
														if group.e == e and group.headerID then
															return group.headerID;
														end
													end);
													if headerID then
														local event = events[e];
														if not event then
															event = app.CreateCustomHeader(headerID);
															events[e] = event;
															event.SortType = "name";
															event.parent = data;
															event.e = e;
															event.g = {};
															built[#built+1] = event
														end
														recipe.parent = event;
													end
												end
											end
											recipe.parent.g[#recipe.parent.g+1] = recipe
											recipes[spellID] = recipe;
										end
									end
								end
							end

							for expansionID,expansion in pairs(expansions) do
								if #expansion.g > 0 then
									built[#built+1] = expansion
								end
							end
							for i=1,#built do g[#g+1] = built[i]; end

							data.OnUpdate = nil;
							self:AssignChildren();
						end
					end
				end
			}));
		end,
	});
end

app:CreateDynamicProfessionCategory("Alchemy", { "attalch" }, 171);
app:CreateDynamicProfessionCategory("Blacksmithing", { "attbs" }, 164, { 9788, 9787, 17039, 17040, 17041 });
app:CreateDynamicProfessionCategory("Cooking", { "attcook" }, 185);
app:CreateDynamicProfessionCategory("Enchanting", { "attench" }, 333);
app:CreateDynamicProfessionCategory("Engineering", { "atteng" }, 202, { 20222, 20219 });
app:CreateDynamicProfessionCategory("First Aid", { "attaid" }, 129);
app:CreateDynamicProfessionCategory("Fishing", { "attfish" }, 356);
app:CreateDynamicProfessionCategory("Herbalism", { "attherb" }, 182);
if app.GameBuildVersion > 30000 then
	-- Inscription came out with Wrath
	app:CreateDynamicProfessionCategory("Inscription", { "attscribe" }, 773);
end
if app.GameBuildVersion > 20000 then
	-- Jewelcrafting came out with TBC
	app:CreateDynamicProfessionCategory("Jewelcrafting", { "attjc" }, 755);
end
app:CreateDynamicProfessionCategory("Leatherworking", { "attlw" }, 165, { 10656, 10658, 10660 });
app:CreateDynamicProfessionCategory("Mining", { "attmining" }, 186);
app:CreateDynamicProfessionCategory("Skinning", { "attskinning" }, 393);
app:CreateDynamicProfessionCategory("Tailoring", { "atttailoring" }, 197, app.GameBuildVersion > 20000 and { 26798, 26801, 26797 } or nil);
