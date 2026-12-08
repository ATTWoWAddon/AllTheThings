-- Collection Windows
-- One window for each kind of Thing which has nothing more to it than "list every one of them": the same window
-- as Mounts or Toys (Categorized or Flat, a Dynamic Category of the Main list), made from a few values.
-- App locals
local _, app = ...;
local L = app.L;
local rawget = rawget;

-- Global locals
local rawget = rawget;

-- The ID of the header with this name, if this version of the game has it
-- (asking the constants for one they don't have prints that it is missing)
local function HeaderID(name)
	return rawget(app.HeaderConstants, name);
end

-- Creates the window 'suffix' which lists every Thing with the field info.key, unless this version of the game is
-- older than info.minBuild.
--   header     the name of the HeaderConstant its name and icon come from, or 'text' and 'icon' themselves
--   commands   its slash commands
--   groupBy    for Things which share an ID: returns what one of them is listed by (see the Search API)
local function CreateCollectionWindow(suffix, info)
	if info.minBuild and app.GameBuildVersion < info.minBuild then return; end
	local text, icon = info.text, info.icon;
	local headerID = info.header and HeaderID(info.header);
	if headerID then
		text = text or L.HEADER_NAMES[headerID];
		icon = icon or L.HEADER_ICONS[headerID];
	end
	-- (nothing to call it: not a part of this version of the game)
	if not text then return; end

	local Flat;
	app:CreateWindow(suffix, {
		SettingsName = text,
		SettingsGroup = "Collections",
		AllowCompleteSound = true,
		IsDynamicCategory = true,
		Commands = info.commands,
		Defaults = {
			Flat = false,
		},
		GetFlat = function(self)
			return Flat;
		end,
		SetFlat = function(self, flat)
			flat = flat and true or false;
			if Flat ~= flat then
				Flat = flat;
				self.data.OnUpdate = flat and self.OnUpdateFlat or self.OnUpdateCategorized;
				self.data.g = {};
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
			self.SearchAPI.BuildCategorizedAndFlatSearchFunctionsForField(self, info.key, info.noResults, info.groupBy);
			self:SetData(app.CreateRawText(text, {
				icon = icon,
				description = info.description,
				OnTooltip = info.OnTooltip,
				visible = true,
				back = 1,
				g = {},
			}));
		end,
	});
end

-- Creates the window 'suffix' which lists everything that has the field 'field' set, where it is in the database
-- (the same window as Breadcrumbs or Dailies)
local function CreateFlaggedWindow(suffix, field, info)
	if info.minBuild and app.GameBuildVersion < info.minBuild then return; end
	if not info.text then return; end
	app:CreateWindow(suffix, {
		SettingsName = info.text,
		SettingsGroup = info.group or "Progress",
		AllowCompleteSound = true,
		Commands = info.commands,
		OnInit = function(self, handlers)
			self:SetData(app.CreateRawText(info.text, {
				icon = info.icon,
				description = info.description,
				visible = true,
				expanded = true,
				back = 1,
				indent = 0,
				g = {},
				OnUpdate = function(t)
					local g = app:BuildSearchResponseForField(app:GetDatabaseRoot().g, field);
					if g and #g > 0 then
						t.g = g;
						t.OnUpdate = nil;
						self:AssignChildren();
						self:ExpandData(true);
					end
				end,
			}));
		end,
	});
end

-- Expansion features
CreateCollectionWindow("Artifacts", { key = "artifactID", header = "ARTIFACTS", minBuild = 70000, commands = { "attartifacts" } });
CreateCollectionWindow("Azerite Essences", { key = "azeriteessenceID", header = "AZERITE_ESSENCES", minBuild = 80200, commands = { "attessences" },
	-- (each rank of an Essence is collected by itself)
	groupBy = function(o) return o.azeriteessenceID .. ":" .. (o.rank or 0); end,
});
CreateCollectionWindow("Buildings", { key = "garrisonbuildingID", header = "BUILDINGS", minBuild = 60000, commands = { "attbuildings" } });
CreateCollectionWindow("Campsites", { key = "campsiteID", text = WARBAND_SCENES, icon = app.asset("Category_Campsites"), minBuild = 110100, commands = { "attcampsites" } });
CreateCollectionWindow("Conduits", { key = "conduitID", header = "CONDUITS", minBuild = 90000, commands = { "attconduits" } });
CreateCollectionWindow("Decor", { key = "decorID", text = CATALOG_SHOP_TYPE_DECOR, icon = app.asset("Category_Housing"), minBuild = 110207, commands = { "attdecor" },
	-- Decor Storage: used / max (Decor.lua)
	OnTooltip = function(t, tooltipInfo)
		local OnTooltip = app.OnTooltipForDecorStorage
		if OnTooltip then OnTooltip(t, tooltipInfo) end
	end,
});
CreateCollectionWindow("First Crafts", { key = "firstcraftID", text = rawget(L, "FIRST_CRAFTS_CHECKBOX"), icon = app.asset("Category_Professions"), minBuild = 100000, commands = { "attfirstcrafts" } });
CreateCollectionWindow("Followers", { key = "followerID", header = "FOLLOWERS", minBuild = 60000, commands = { "attfollowers" } });
CreateCollectionWindow("Mount Mods", { key = "mountmodID", header = "MOUNT_MODS", minBuild = 100000, commands = { "attmountmods" } });
CreateCollectionWindow("Profession Nodes", { key = "professionnodeID", text = rawget(L, "PROFESSION_NODES_CHECKBOX"), icon = app.asset("Category_Professions"), minBuild = 100000, commands = { "attprofessionnodes" } });
CreateCollectionWindow("Runeforge Powers", { key = "runeforgepowerID", header = "LEGENDARIES", minBuild = 90000, commands = { "attrunecarving" } });

-- Everything with a flag
CreateFlaggedWindow("Weeklies", "isWeekly", { text = CALENDAR_REPEAT_WEEKLY, icon = app.asset("Interface_Questw"), commands = { "attweeklies" } });
CreateFlaggedWindow("Character Unlocks", "characterUnlock", { text = rawget(L, "CHARACTERUNLOCKS_CHECKBOX"), icon = app.asset("Category_ItemSets"), group = "Collections", minBuild = 60000, commands = { "attunlocks" } });
