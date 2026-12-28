-- Battle Pets: every battle pet species in the ATT database, listed under its pet family.
-- (Formerly the ATT-Window-Battle-Pets extension addon.)

-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local ipairs, pairs, rawget, tinsert, tonumber
	= ipairs, pairs, rawget, tinsert, tonumber;

-- ATT locals
local contains = app.contains;
local CloneArray = app.CloneArray;
local EachCoord = app.EachCoord;
local GetRelativeValue = app.GetRelativeValue;

-- Note: rawget avoids the Localization table's MISSING LOCALE fallback until the strings are exported
local function Text(key, fallback)
	return rawget(L, key) or fallback;
end

-- Pet families in the order of the Pet Journal's filter
local PetTypeOrder = { 9, 8, 5, 2, 7, 3, 1, 6, 10, 4 };
local BattlePetTypeNameByID = setmetatable({}, {
	__index = function(t, id)
		local name = _G["BATTLE_PET_NAME_" .. id];
		t[id] = name;
		return name;
	end,
});
local BattlePetTypeIconByID = setmetatable({}, {
	__index = function(t, id)
		local icon = app.asset("Icon_PetFamily_" .. PET_TYPE_SUFFIX[id]);
		t[id] = icon;
		return icon;
	end,
});
-- The old ATT-Window-Battle-Pets extension defines this same class when it loads (after ATT),
-- so only define it once the window is built, and reuse the extension's class if it exists.
local CreatePetType;
local function GetPetTypeConstructor()
	if not CreatePetType then
		CreatePetType = app.GetClassConstructor("PetType", "petTypeID")
			or app.CreateClass("PetType", "petTypeID", {
				["name"] = function(t)
					return BattlePetTypeNameByID[t.petTypeID];
				end,
				["icon"] = function(t)
					return BattlePetTypeIconByID[t.petTypeID];
				end,
			});
	end
	return CreatePetType;
end
local function MergeClone(g, o)
	local clone = app.CloneClassInstance(o);
	local u = GetRelativeValue(o, "u");
	if u then clone.u = u; end
	local e = GetRelativeValue(o, "e");
	if e then clone.e = e; end
	local lvl = GetRelativeValue(o, "lvl");
	if lvl then clone.lvl = lvl; end
	if not o.itemID or o.b == 1 then
		local races = o.races;
		if races then
			clone.races = CloneArray(races);
		else
			local r = GetRelativeValue(o, "r");
			if r then
				clone.r = r;
				clone.races = nil;
			else
				races = GetRelativeValue(o, "races");
				if races then clone.races = CloneArray(races); end
			end
		end
		local c = GetRelativeValue(o, "c");
		if c then clone.c = CloneArray(c); end
	end
	return app.MergeObject(g, clone);
end
local function AddSourceQuest(battlepet, questID)
	local sourceQuests = battlepet.sourceQuests;
	if not sourceQuests then
		battlepet.sourceQuests = { questID };
	elseif not contains(sourceQuests, questID) then
		tinsert(sourceQuests, questID);
	end
end
-- Adds the points of a source's coords (see app.EachCoord) to those of a battle pet.
-- Sources often share the same NPC, so a point which is already listed is skipped.
-- The list is always a new table, so the coords of the source itself never change.
local function MergeCoords(merged, coords)
	for _,x,y,mapID in EachCoord(coords) do
		local found;
		for _,mergedX,mergedY,mergedMapID in EachCoord(merged) do
			if mergedX == x and mergedY == y and mergedMapID == mapID then
				found = true;
				break;
			end
		end
		if not found then tinsert(merged, { x, y, mapID }); end
	end
end
-- ('flat': every species right under the data, instead of under its pet family)
local function BuildBattlePets(data, flat)
	local g = data.g;
	local petTypes = {};
	if not flat then
		local CreatePetType = GetPetTypeConstructor();
		for _,petTypeID in ipairs(PetTypeOrder) do
			local petType = CreatePetType(petTypeID, { g = {} });
			petTypes[petTypeID] = petType;
			petType.SortType = "name";
			petType.parent = data;
			tinsert(g, petType);
		end
	end
	local IsInDatabase = app.IsInDatabase;
	for speciesID,cachedObjects in pairs(app.SearchForFieldContainer("speciesID")) do
		-- Only the sources in the main list: the cache holds those of Unsorted and the other hidden lists as well.
		-- A species which is only in those isn't listed at all
		local sourceObjects = {};
		for _,o in ipairs(cachedObjects) do
			if IsInDatabase(o) then sourceObjects[#sourceObjects + 1] = o; end
		end
		if #sourceObjects > 0 then
			local battlepet = app.CreateSpecies(tonumber(speciesID));
			local sources = {};
			for _,o in ipairs(sourceObjects) do
				MergeClone(sources, o);
				local coords = GetRelativeValue(o, "coords");
				if coords then
					if not battlepet.coords then battlepet.coords = {}; end
					MergeCoords(battlepet.coords, coords);
				end
				if o.parent and not o.sourceQuest and not o.sourceQuests then
					local questID = GetRelativeValue(o, "questID");
					if questID then
						AddSourceQuest(battlepet, questID);
					else
						for _,sourceQuestID in app.EachID(app.GetRelativeIDs(o, "sourceQuest", "sourceQuests")) do
							AddSourceQuest(battlepet, sourceQuestID);
						end
					end
				end
			end
			if #sources > 1 then
				-- Find the most accessible version of the thing.
				app.Sort(sources, app.SortDefaults.Accessibility);
			end
			if sources[1] then
				-- (its own source quest replaces those of the other sources, like a list of them does)
				if sources[1].sourceQuest then battlepet.sourceQuests = nil; end
				for key,value in pairs(sources[1]) do
					-- the coords of every source are already merged. Merging also leaves the parent of the last source as the
					-- 'sourceParent', which the filters go up from: hiding that source would hide the pet with every other source
					if key ~= "coords" and key ~= "sourceParent" then
						battlepet[key] = value;
					end
				end
			end
			battlepet.progress = nil;
			battlepet.total = nil;
			battlepet.g = nil;
			battlepet.parent = battlepet.petTypeID and petTypes[battlepet.petTypeID] or data;
			if not battlepet.u or battlepet.u ~= 1 then
				tinsert(battlepet.parent.g, battlepet);
			end
		end
	end
	data.SortType = "name";
end

local function OnUpdateCategorized(data)
	if #data.g < 1 then
		BuildBattlePets(data);
	end
end
local function OnUpdateFlat(data)
	if #data.g < 1 then
		BuildBattlePets(data, true);
	end
end

-- Private Variables
local Flat;

-- Implementation
app:CreateWindow("Battle Pets", {
	SettingsName = AUCTION_CATEGORY_BATTLE_PETS,
	SettingsGroup = "Collections",
	AllowCompleteSound = true,
	IsDynamicCategory = true,
	Commands = { "attbattlepets", "attpets" },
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
			self.data.OnUpdate = flat and OnUpdateFlat or OnUpdateCategorized;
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
		self:SetData(app.CreateRawText(AUCTION_CATEGORY_BATTLE_PETS, {
			icon = app.asset("Category_PetJournal"),
			description = Text("BATTLE_PETS_TOOLTIP", "This list shows you all of the battle pets that you can collect, listed by type."),
			visible = true,
			expanded = true,
			back = 1,
			g = {},
			OnUpdate = OnUpdateCategorized,
		}));
	end,
});
