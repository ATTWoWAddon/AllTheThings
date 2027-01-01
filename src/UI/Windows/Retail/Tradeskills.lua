-- App locals
local _, app = ...;
local L = app.L;
if not (app.IsRetail or app.IsForever) then return; end

-- Global locals
local coroutine, ipairs, pairs, select, wipe
	= coroutine, ipairs, pairs, select, wipe
local C_TradeSkillUI, InCombatLockdown = C_TradeSkillUI, InCombatLockdown;
local C_TradeSkillUI_GetCategories, C_TradeSkillUI_GetCategoryInfo, C_TradeSkillUI_GetRecipeInfo
	= C_TradeSkillUI.GetCategories, C_TradeSkillUI.GetCategoryInfo, C_TradeSkillUI.GetRecipeInfo;
local C_TradeSkillUI_GetRecipeSchematic, C_TradeSkillUI_GetTradeSkillLineForRecipe
	= C_TradeSkillUI.GetRecipeSchematic, C_TradeSkillUI.GetTradeSkillLineForRecipe;

-- Implementation
do -- TradeSkill Functionality
	local GetProfessions, time = GetProfessions, time;
	local GetAllProfessionTradeSkillLines = C_TradeSkillUI.GetAllProfessionTradeSkillLines;
	local GetProfessionInfoBySkillLineID = C_TradeSkillUI.GetProfessionInfoBySkillLineID;
	local IsTradeSkillLinked = app.WOWAPI.IsTradeSkillLinked;
	local IsTradeSkillGuild = C_TradeSkillUI.IsTradeSkillGuild;
	local GetProfessionInfo, C_TradeSkillUI_GetBaseProfessionInfo
		= GetProfessionInfo, C_TradeSkillUI.GetBaseProfessionInfo
	local GetTradeSkillTexture = app.WOWAPI.GetTradeSkillTexture;
	local GetSpellName = app.WOWAPI.GetSpellName;
	local tradeSkillSpecializationMap = app.SkillDB.Specializations
	local specializationTradeSkillMap = app.SkillDB.BaseSkills
	local tradeSkillMap = app.SkillDB.Conversion
	local function GetBaseTradeSkillID(skillID)
		return tradeSkillMap[skillID] or skillID;
	end
	local function GetTradeSkillSpecialization(skillID)
		return tradeSkillSpecializationMap[skillID];
	end
	app.GetTradeSkillLine = function()
		local profInfo = C_TradeSkillUI_GetBaseProfessionInfo();
		return GetBaseTradeSkillID(profInfo.professionID);
	end
	app.GetSpecializationBaseTradeSkill = function(specializationID)
		return specializationTradeSkillMap[specializationID];
	end
	--- Saved profession membership keyed by base profession skill-line IDs or specialization spell IDs.
	--- Learned professions and specializations use true; AlwaysAvailable and Beast Training (261) use 1.
	--- An absent key means no saved membership.
	--- Examples: [171] = true for a base profession and [20219] = true for a specialization.
	---@alias ATTProfessionOwnership { [integer]: true|1 }

	--- Saved current skill ranks, keyed by base or expansion profession skill-line ID.
	--- Examples: [171] = 300 and [2485] = 155 are separate ranks; absent keys have no saved rank.
	---@alias ATTProfessionRanks { [integer]: integer }

	--- Detects added, removed, or changed values in the profession and rank caches.
	---@param previous ATTProfessionOwnership|ATTProfessionRanks # Saved membership flags or ranks before refresh.
	---@param current ATTProfessionOwnership|ATTProfessionRanks # Refreshed values for the same kind of cache as previous.
	---@return true|nil changed # True when a key is added, removed, or changes value; nil otherwise.
	local function HasCacheChanged(previous, current)
		for id,value in pairs(previous) do
			if current[id] ~= value then return true; end
		end
		for id,value in pairs(current) do
			if previous[id] ~= value then return true; end
		end
	end
	--- Refreshes owned professions and personal ranks, excluding linked and guild views from rank updates.
	--- Marks changed cache fields for account sync and invalidates cached tooltip searches.
	---@return nil
	local function RefreshTradeSkillCache()
		---@type ATTProfessionOwnership
		local cache = app.CurrentCharacter.Professions;
		---@type ATTProfessionOwnership
		local previousCache = {};
		for id,value in pairs(cache) do previousCache[id] = value; end
		wipe(cache);
		-- Keep expansion skill lines separate; their ranks are not interchangeable.
		-- Linked and guild profession views must not overwrite this character's ranks.
		---@type ATTProfessionRanks?, ATTProfessionRanks
		local ranks, previousRanks = nil, {};
		if not IsTradeSkillLinked() and not (IsTradeSkillGuild and IsTradeSkillGuild()) then
			ranks = app.CurrentCharacter.ProfessionRanks;
			if ranks then
				for id,value in pairs(ranks) do previousRanks[id] = value; end
				wipe(ranks);
			else
				ranks = {};
				app.CurrentCharacter.ProfessionRanks = ranks;
			end
		end
		-- "Professions" that anyone can "know"
		for _,skillID in ipairs(app.SkillDB.AlwaysAvailable) do
			cache[skillID] = 1
		end
		-- Hunter Only (Beast Training)
		if app.ClassIndex == 3 then cache[261] = 1; end
		-- Skills which aren't professions but are learned as a spell (e.g. Riding and the racial riding skills such as
		-- Undead Horsemanship (554 => 10906)), so that Things requiring them count the skill as known
		local skillToSpell, IsSpellKnownHelper = app.SkillDB.SkillToSpell, app.IsSpellKnownHelper;
		if skillToSpell and IsSpellKnownHelper then
			for skillID,spellID in pairs(skillToSpell) do
				if not cache[skillID] and IsSpellKnownHelper(spellID) then
					cache[skillID] = true;
				end
			end
		end
		-- app.PrintDebug("RefreshTradeSkillCache");
		local prof1, prof2, archaeology, fishing, cooking, firstAid = GetProfessions();
		for i,j in ipairs({prof1 or 0, prof2 or 0, archaeology or 0, fishing or 0, cooking or 0, firstAid or 0}) do
			if j ~= 0 then
				local _, _, skillRank, _, _, _, prof = GetProfessionInfo(j);
				if prof then
					cache[GetBaseTradeSkillID(prof)] = true;
					if ranks and skillRank and skillRank > 0 then ranks[prof] = skillRank; end
					-- app.PrintDebug("KnownProfession",j,GetProfessionInfo(j));
					local specializations = GetTradeSkillSpecialization(prof);
					if specializations ~= nil then
						for _,spellID in pairs(specializations) do
							if spellID and app.IsSpellKnownHelper(spellID) then
								cache[spellID] = true;
							end
						end
					end
				end
			end
		end
		if ranks and GetAllProfessionTradeSkillLines and GetProfessionInfoBySkillLineID then
			for _,skillLineID in ipairs(GetAllProfessionTradeSkillLines()) do
				local info = GetProfessionInfoBySkillLineID(skillLineID);
				if info and info.skillLevel and info.skillLevel > 0 then
					ranks[skillLineID] = info.skillLevel;
				end
			end
		end
		local professionsChanged = HasCacheChanged(previousCache, cache);
		local ranksChanged = ranks and HasCacheChanged(previousRanks, ranks);
		if professionsChanged or ranksChanged then
			local character = app.CurrentCharacter;
			local timestamps = character.TimeStamps;
			if not timestamps then
				timestamps = {};
				character.TimeStamps = timestamps;
			end
			local now = time();
			if professionsChanged then timestamps.Professions = now; end
			if ranksChanged then timestamps.ProfessionRanks = now; end
			character.lastPlayed = now;
			app.WipeSearchCache();
		end
	end
	app.AddEventHandler("OnStartup", RefreshTradeSkillCache)
	--- Schedules a profession-cache refresh after the trade-skill data settles.
	---@return nil
	local function QueueTradeSkillCacheRefresh()
		app.CallbackHandlers.DelayedCallback(RefreshTradeSkillCache, 2);
	end
	app.AddEventRegistration("TRADE_SKILL_SHOW", QueueTradeSkillCacheRefresh)
	app.AddEventRegistration("TRADE_SKILL_LIST_UPDATE", QueueTradeSkillCacheRefresh)
	app.AddEventHandler("OnStartup", function()
		local conversions = app.Settings.InformationTypeConversionMethods;
		conversions.professionName = function(skillID)
			local texture = GetTradeSkillTexture(skillID or 0)
			local name = GetSpellName(app.SkillDB.SkillToSpell[skillID] or 0) or C_TradeSkillUI.GetTradeSkillDisplayName(skillID) or RETRIEVING_DATA
			return texture and "|T"..texture..":0|t "..name or name
		end;
	end);
	app.AddEventRegistration("SKILL_LINES_CHANGED", function()
		-- app.PrintDebug("SKILL_LINES_CHANGED")
		-- seems to be a reliable way to notice a player has changed professions? not sure how else often it actually triggers... hopefully not too excessive...
		app.CallbackHandlers.DelayedCallback(RefreshTradeSkillCache, 2);

		if app.IsForever and app.TradeskillTab then
			local foreverTabs = { "Overview", 1, 2, 3, 4, 5, 6, 7 }
			for _, tab in ipairs(foreverTabs) do
				local frame = ProfessionsFrame["Professions" .. tab .. "Tab"]
				if not frame:IsShown() then
					app.TradeskillTab:ClearAllPoints()
					app.TradeskillTab:SetPoint("TOPLEFT", frame)
					break
				end
			end
		end
	end)
end -- TradeSkill Functionality

-- The window is created before ATT has finished loading (Preload), and the searches which build its list need the
-- loaded database. A profession opened before then is refreshed once ATT is ready
local IsATTReady, RefreshWhenReady
app.AddEventHandler("OnReady", function()
	IsATTReady = true
	if RefreshWhenReady then
		local window = RefreshWhenReady
		RefreshWhenReady = nil
		if C_TradeSkillUI.IsTradeSkillReady and not C_TradeSkillUI.IsTradeSkillReady() then return end
		window:RefreshRecipes(true)
	end
end)

app:CreateWindow("Tradeskills", {
	SettingsGroup = "Professions",
	Commands = { "attskills" },
	AllowCompleteSound = true,
	HideFromSettings = true,
	Preload = true,
	Defaults = {
		movable = false,
	},
	OnInit = function(self, handlers)
		local C_TradeSkillUI_IsTradeSkillLinked, C_TradeSkillUI_IsTradeSkillGuild
			= C_TradeSkillUI.IsTradeSkillLinked, C_TradeSkillUI.IsTradeSkillGuild
		self.SkillsInit = {};
		self.force = true;
		self:SetMovable(false);
		self:SetClampedToScreen(false);
		self:SetData(app.CreateRawText(L.PROFESSION_LIST, {
			icon = 134940,
			description = L.PROFESSION_LIST_DESC,
			visible = true,
			indent = 0,
			back = 1,
			g = { },
		}))

		local MissingRecipes = {}
		-- The harvested ReagentsDB in the Saved Variables, to replace the content of ReagentsDB.Retail.lua. It uses the readable
		-- format of that file, [reagentItemID][recipeID] = { craftedItemID, reagentCount }, and starts with everything already known.
		-- nil until a profession is opened while debugging. ReagentsDB.py writes that file, this is a way to compare it with the game
		local HarvestedReagents
		local function StartReagentHarvest()
			if HarvestedReagents then return end
			HarvestedReagents = {}
			for reagentItemID,recipes in pairs(app.ReagentsDB) do
				local harvested = {}
				for recipeID,info in pairs(recipes) do
					harvested[recipeID] = { app.UnpackReagent(info) }
				end
				HarvestedReagents[reagentItemID] = harvested
			end
			app.LocalizeGlobal("AllTheThingsHarvestItems", true).ReagentsDB = HarvestedReagents
		end
		-- Adds the pertinent information about a given recipeID to the reagentcache
		local function CacheRecipeSchematic(recipeID)
			local schematic = C_TradeSkillUI_GetRecipeSchematic(recipeID, false);
			local craftedItemID = schematic.outputItemID;
			if not craftedItemID then return end
			local cachedRecipe = app.SearchForObject("recipeID",recipeID,"key")
			local recipeInfo = C_TradeSkillUI_GetRecipeInfo(recipeID)
			if not cachedRecipe then
				local tradeSkillID, skillLineName, parentTradeSkillID = C_TradeSkillUI_GetTradeSkillLineForRecipe(recipeID)
				local missing = app.TableConcat({recipeID,skillLineName,tradeSkillID,"=>",parentTradeSkillID}, nil, nil, " ")
				-- app.PrintDebug(missing)
				MissingRecipes[#MissingRecipes + 1] = missing
			elseif cachedRecipe.u == app.PhaseConstants.NEVER_IMPLEMENTED then
				-- learned NYI recipe?
				if recipeInfo and recipeInfo.learned then
					-- known NYI recipes
					app.PrintDebug("Learned NYI Recipe",app:SearchLink(cachedRecipe))
				else
					-- don't cache reagents for unknown NYI recipes
					-- app.PrintDebug("Skip NYI Recipe",app:SearchLink(cachedRecipe))
					return
				end
			end

			local reagentCache = app.ReagentsDB
			local itemRecipes, reagentCount, reagentItemID;

			-- handle other types of recipes maybe
			if recipeInfo then
				if recipeInfo.craftable then
					-- Salvage Recipe harvest
					if recipeInfo.isSalvageRecipe then
						-- craftedItemID from salvage...
						-- in some cases this is the 'actual' output of the salvage (TWW Cooking)
						-- but in many other cases this is a 'fake item' representing 'multiple possible item outputs'
						-- theoretically we could list this 'fake item' under Profession > Crafted > with all possible outputs
						-- to allow driving crafting chains

						-- Not really a great way to utilize this output currently, since typically the input drives the output through
						-- the same Recipe, and it can be variable depending on skill or reagent qualities
						-- local salvageItems = C_TradeSkillUI_GetSalvagableItemIDs(recipeID)
						-- for _,salvageItemID in ipairs(salvageItems) do
						-- 	reagentItemID = salvageItemID
						-- 	-- only requirement is Reagent -> Recipe -> Crafted | Reagent Count
						-- 	-- Minimum Structure
						-- 	-- reagentCache[reagentItemID][<recipeID>] = app.PackReagent(craftedItemID, reagentCount)
						-- 	if reagentItemID then
						-- 		itemRecipes = reagentCache[reagentItemID];
						-- 		if not itemRecipes then
						-- 			itemRecipes = { };
						-- 			reagentCache[reagentItemID] = itemRecipes;
						-- 		end
						-- 		-- app.PrintDebug("Reagent",reagentItemID,"x 5 =>",craftedItemID,"via",app:SearchLink(cachedRecipe))
						-- 		-- Salvage recipes are always '5' per
						-- 		itemRecipes[recipeID] = app.PackReagent(craftedItemID, 5);
						-- 	end
						-- end
						return
					end
				end
			end
			-- app.PrintDebug("Recipe",recipeID,"==>",craftedItemID)
			-- Recipes now have Slots for available Regeants...
			if #schematic.reagentSlotSchematics == 0 and schematic.hasCraftingOperationInfo then
				-- Milling Recipes...
				app.PrintDebug("EMPTY SCHEMATICS",app:SearchLink(cachedRecipe or app.__CreateObject({recipeID=recipeID})))
				return;
			end

			-- Typical Recipe harvest
			for _,reagentSlot in ipairs(schematic.reagentSlotSchematics) do
				-- reagentType: 0 = sparks?, 1 = required, 2 = optional
				if reagentSlot.required then
					reagentCount = reagentSlot.quantityRequired;
					-- Each available Reagent for the Slot can be associated to the Recipe/Output Item
					for _,reagentSlotSchematic in ipairs(reagentSlot.reagents) do
						reagentItemID = reagentSlotSchematic.itemID;
						-- only requirement is Reagent -> Recipe -> Crafted | Reagent Count
						-- Minimum Structure
						-- reagentCache[reagentItemID][<recipeID>] = app.PackReagent(craftedItemID, reagentCount)
						if reagentItemID then
							itemRecipes = reagentCache[reagentItemID];
							if not itemRecipes then
								itemRecipes = { };
								reagentCache[reagentItemID] = itemRecipes;
							end
							-- app.PrintDebug("Reagent",reagentItemID,"x",reagentCount,"=>",craftedItemID,"via",recipeID)
							itemRecipes[recipeID] = app.PackReagent(craftedItemID, reagentCount);
							if HarvestedReagents then
								itemRecipes = HarvestedReagents[reagentItemID];
								if not itemRecipes then
									itemRecipes = { };
									HarvestedReagents[reagentItemID] = itemRecipes;
								end
								itemRecipes[recipeID] = { craftedItemID, reagentCount };
							end
						end
					end
				end
			end
		end
		local function UpdateLocalizedCategories(self, updates)
			if not updates.Categories then
				-- app.PrintDebug("UpdateLocalizedCategories",self.lastTradeSkillID)
				local categories = AllTheThingsAD.LocalizedCategoryNames;
				updates.Categories = true;
				local currentCategoryID;
				local categoryData = {};
				local categoryIDs = { C_TradeSkillUI_GetCategories() };
				for i = 1,#categoryIDs do
					currentCategoryID = categoryIDs[i];
					if not categories[currentCategoryID] then
						C_TradeSkillUI_GetCategoryInfo(currentCategoryID, categoryData);
						if categoryData.name then
							categories[currentCategoryID] = categoryData.name;
						end
					end
				end
			end
		end
		local function UpdateLearnedRecipes(self, updates)
			-- Cache learned recipes
			if not updates.Recipes then
				-- app.PrintDebug("UpdateLearnedRecipes",self.lastTradeSkillID)
				if app.Debugging then
					StartReagentHarvest()
				end
				updates.Recipes = true;
				wipe(MissingRecipes)
				local categoryData = {};
				local learned, recipeID = {}, nil;
				local recipeIDs = C_TradeSkillUI.GetAllRecipeIDs();
				local acctSpells, charSpells = ATTAccountWideData.Spells, app.CurrentCharacter.Spells;
				local spellRecipeInfo, currentCategoryID, isNextRank;
				local categories = AllTheThingsAD.LocalizedCategoryNames;
				local IsSpellKnownHelper = app.IsSpellKnownHelper;
				-- app.PrintDebug("Scanning recipes",#recipeIDs)
				for i = 1,#recipeIDs do
					spellRecipeInfo = C_TradeSkillUI_GetRecipeInfo(recipeIDs[i]);
					-- app.PrintDebug("Recipe",recipeIDs[i])
					if spellRecipeInfo then
						recipeID = spellRecipeInfo.recipeID;
						currentCategoryID = spellRecipeInfo.categoryID;
						if not categories[currentCategoryID] then
							C_TradeSkillUI_GetCategoryInfo(currentCategoryID, categoryData);
							if categoryData.name then
								categories[currentCategoryID] = categoryData.name;
							end
						end
						-- recipe is learned, so cache that it's learned regardless of being craftable
						isNextRank = nil;
						if spellRecipeInfo.learned then
							-- Shadowlands recipes are weird...
							local rank = spellRecipeInfo.unlockedRecipeLevel or 0;
							if rank > 0 then
								-- when the recipeID specifically is available, it will show as available for ALL possible ranks
								-- so we can check if the next known rank is also considered available for this recipeID
								spellRecipeInfo = C_TradeSkillUI_GetRecipeInfo(recipeID, rank + 1);
								isNextRank = true;
								-- app.PrintDebug("NextRankCheck",recipeID,rank + 1, spellRecipeInfo.learned)
							end
						end
						-- recipe is learned, so cache that it's learned regardless of being craftable
						if spellRecipeInfo and spellRecipeInfo.learned then
							-- only disabled & enable-type recipes should be un-cached when considered learned
							local cachedRecipe = spellRecipeInfo.disabled and app.SearchForObject("recipeID",recipeID,"key")
							if cachedRecipe and cachedRecipe.isEnableTypeRecipe then
								-- disabled learned enable-type recipes shouldn't be marked as known by the character (they require an 'unlock' typically to become usable)
								if charSpells[recipeID] then
									charSpells[recipeID] = nil;
									-- local link = app:Linkify(recipeID, app.Colors.ChatLink, "search:recipeID:"..recipeID);
									-- app.PrintDebug("Unlearned Disabled Recipe", link);
								end
							else
								charSpells[recipeID] = 1;
								if not acctSpells[recipeID] then
									acctSpells[recipeID] = 1;
									learned[#learned+1] = recipeID
								end
							end
						else
							if spellRecipeInfo.disabled then
								-- disabled & unlearned recipes shouldn't be marked as known by the character
								if charSpells[recipeID] then
									charSpells[recipeID] = nil;
									-- local link = app:Linkify(recipeID, app.Colors.ChatLink, "search:spellID:"..recipeID);
									-- app.PrintDebug("Unlearned Disabled Recipe", link);
								end
							else
								-- only a recipe the character has recorded can be removed here, so only that one needs the search
								local cachedRecipe = charSpells[recipeID] and app.SearchForObject("recipeID",recipeID,"key")
								-- ignore removal of enable-type recipes when considered unlearned and not disabled
								if cachedRecipe and cachedRecipe.isEnableTypeRecipe then
									-- local link = app:Linkify(recipeID, app.Colors.ChatLink, "search:recipeID:"..recipeID);
									-- app.PrintDebug("Unlearned Enable-Type Recipe", link);
								else
									-- non-disabled, unlearned recipes shouldn't be marked as known by the character
									-- unless the game says the character knows the spell: the old First Aid bandages are listed as
									-- unlearned under Tailoring for characters who learned them before 8.0, and trainers won't teach them again
									-- (a recipe with ranks is checked for its next rank here, which knowing the spell says nothing about)
									if charSpells[recipeID] and (isNextRank or not IsSpellKnownHelper(recipeID)) then
										charSpells[recipeID] = nil;
										-- local link = app:Linkify(recipeID, app.Colors.ChatLink, "search:spellID:"..recipeID);
										-- app.PrintDebug("Unlearned Recipe", link);
									end
								end
							end
						end

						-- moved to stand-alone on-demand function across all known professions, or called if DEBUG_PRINT is enabled to harvest un-sourced recipes
						if app.Debugging then
							CacheRecipeSchematic(recipeID);
						end
					end
				end
				-- If something new was "learned", then refresh the data.
				-- app.PrintDebug("Done. learned",#learned)
				app.UpdateRawIDs("spellID", learned);
				if #learned > 0 then
					app.HandleEvent("OnThingCollected", "Recipes")
					self.force = true;
				end
				-- In Debugging, pop a dialog of all found missing recipes
				if app.Debugging then
					if #MissingRecipes > 0 then
						app:ShowPopupDialogWithMultiLineEditBox(app.TableConcat(MissingRecipes, nil, nil, "\n"), nil, L.TRADESKILLS_MISSING_RECIPES_TITLE)
					else
						app.PrintDebug("No Missing Recipes!")
					end
				end
			end
		end
		-- Custom SearchValueCriteria for requireSkill searches
		local criteria = {
			-- recipes which the character can't use aren't listed
			IgnoreUnavailableRecipes = true,
			SearchValueCriteria = {
				-- Include if the field of the group matches the desired value (or via translated requireSkill value matches)
				-- and is not a Quest Objective and if it filters for the current character
				function(o, field, value)
					local v = o[field]
					return o.__type ~= "Objective" and v and (v == value or app.SkillDB.SpellToSkill[app.SkillDB.SpecializationSpells[v] or 0] == value)
						and app.CurrentCharacterFilters(o)
				end
			}
		}
		-- Builds the list of the Profession, once per session. This goes through the whole database, which can take
		-- longer than the game allows in a single frame, so it is spread over many frames (see Runner.RunPausable)
		local function BuildData(pause, tradeSkillID, updates)
			if not updates.Data then
				-- app.PrintDebug("BuildData",tradeSkillID)
				local data = app.CreateProfession(tradeSkillID);
				app.NestObjects(data, app:BuildSearchResponseRetailStyle("requireSkill", data.requireSkill, nil, criteria, pause));
				-- (this one doesn't pause: it has few results and they are known without going through the database)
				app.BuildSearchResponse_IgnoreUnavailableRecipes = true;
				-- Profession headers use 'professionID' and don't actually convey a requirement on knowing the skill
				-- but in a Profession window for that skill it's nice to see what that skill can craft...
				app.NestObjects(data, app:BuildSearchResponseRetailStyle("professionID", data.requireSkill));
				app.BuildSearchResponse_IgnoreUnavailableRecipes = nil;
				data.indent = 0;
				data.visible = true;
				app.AssignChildren(data);
				updates.Data = data;
				updates.NewData = true;
			end
		end
		-- Shows the list of the Profession. Does nothing when it couldn't be built
		local function UpdateData(self, updates)
			local data = updates.Data;
			if not data then return; end
			if updates.NewData then
				-- only expand the list if this is the first time it is being generated
				updates.NewData = nil;
				self.ExpandInfo = { Expand = true };
				self.force = true;
			end
			self:SetData(data);
			self:Update(self.force);
		end
		-- Can trigger multiple times quickly, but will only run once per profession in a row
		self.RefreshRecipes = function(self, doUpdate)
			-- If it's not yours, don't take credit for it.
			if C_TradeSkillUI_IsTradeSkillLinked() or C_TradeSkillUI_IsTradeSkillGuild() then return; end
			if not IsATTReady then
				RefreshWhenReady = self
				return
			end

			if app.Settings.Collectibles.Recipes then
				-- app.PrintDebug("RefreshRecipes")
				-- Cache Learned Spells
				local skillCache = app.GetRawFieldContainer("spellID");
				if not skillCache then return; end

				local tradeSkillID = app.GetTradeSkillLine();
				self.lastTradeSkillID = tradeSkillID;
				local updates = self.SkillsInit[tradeSkillID] or {};
				self.SkillsInit[tradeSkillID] = updates;

				if doUpdate then
					-- allow re-scanning learned Recipes
					-- app.PrintDebug("Allow Rescan of Recipes")
					updates.Recipes = nil;
				end

				local Runner = self:GetRunner()
				Runner.Run(UpdateLocalizedCategories, self, updates);
				Runner.Run(UpdateLearnedRecipes, self, updates);
				Runner.RunPausable(BuildData, 10, tradeSkillID, updates);
				Runner.Run(UpdateData, self, updates);
			end
		end

		self.TSMCraftingVisible = nil;
		self.SetTSMCraftingVisible = function(self, visible)
			visible = not not visible;
			if visible == self.TSMCraftingVisible then
				return;
			end
			self.TSMCraftingVisible = visible;
			self:SetMovable(true);
			self:ClearAllPoints();
			-- TSM compatibility
			if visible and self.cachedTSMFrame then
				---@diagnostic disable-next-line: undefined-field
				local queue = self.cachedTSMFrame.queue;
				if queue and queue:IsShown() then
					self:SetPoint("TOPLEFT", queue, "TOPRIGHT", 0, 0);
					self:SetPoint("BOTTOMLEFT", queue, "BOTTOMRIGHT", 0, 0);
				else
					self:SetPoint("TOPLEFT", self.cachedTSMFrame, "TOPRIGHT", 0, 0);
					self:SetPoint("BOTTOMLEFT", self.cachedTSMFrame, "BOTTOMRIGHT", 0, 0);
				end
				self:SetMovable(false);
			-- Skillet compatibility
			elseif SkilletFrame then
				self:SetPoint("TOPLEFT", SkilletFrame, "TOPRIGHT", 0, 0);
				self:SetPoint("BOTTOMLEFT", SkilletFrame, "BOTTOMRIGHT", 0, 0);
				self:SetMovable(true);
			elseif TradeSkillFrame then
				-- Default Alignment on the WoW UI.
				self:SetPoint("TOPLEFT", TradeSkillFrame, "TOPRIGHT", 0, 0);
				self:SetPoint("BOTTOMLEFT", TradeSkillFrame, "BOTTOMRIGHT", 0, 0);
				self:SetMovable(false);
			elseif ProfessionsFrame then
				-- Default Alignment on the 10.0 WoW UI
				self:SetPoint("TOPLEFT", ProfessionsFrame, "TOPRIGHT", 0, 0);
				self:SetPoint("BOTTOMLEFT", ProfessionsFrame, "BOTTOMRIGHT", 0, 0);
				self:SetMovable(false);

				app.Settings:SetTooltipSetting("Auto:ProfessionList", false)
				self:SetResizable(false)
				self:SetWidth(350)
				self.CloseButton:Disable()	-- Hiding would be better, but it reasserts itself too often for that
				self:Hide()

				-- The tab can be turned off when it covers other addons' tabs (it also moves Blizzard's tabs on Forever)
				if app.Settings:GetTooltipSetting("Show:ProfessionTab") then
					if not ProfessionsFrameTabSideBar then	-- This runs in other addons as well, to create the shared parent frame
						ProfessionsFrameTabSideBar = CreateFrame("Frame", nil, ProfessionsFrame, "")
						ProfessionsFrameTabSideBar:SetWidth(1)
						ProfessionsFrameTabSideBar:SetPoint("TOPLEFT", ProfessionsFrame, "TOPRIGHT")
						ProfessionsFrameTabSideBar:SetPoint("BOTTOMLEFT", ProfessionsFrame, "BOTTOMRIGHT")
						ProfessionsFrameTabSideBar.Tabs = {}
						ProfessionsFrameTabSideBar.selTab = 0
					end

					if not app.TradeskillTab then
						app.TradeskillTab = CreateFrame("Frame", nil, ProfessionsFrameTabSideBar, "AllTheThings_Tab")

						if app.IsForever then
							local foreverTabs = { "Overview", 1, 2, 3, 4, 5, 6, 7 }
							for _, tab in ipairs(foreverTabs) do
								local frame = ProfessionsFrame["Professions" .. tab .. "Tab"]
								local frameLeft, frameTop = frame:GetLeft(), frame:GetTop()
								local sidebarLeft, sidebarTop = ProfessionsFrameTabSideBar:GetLeft(), ProfessionsFrameTabSideBar:GetTop()
								local x = frameLeft - sidebarLeft
								local y = frameTop - sidebarTop

								frame:ClearAllPoints()
								frame:SetPoint("TOPLEFT", ProfessionsFrameTabSideBar, x, y)
								frame:SetParent(ProfessionsFrameTabSideBar)
							end

							for _, tab in ipairs(foreverTabs) do
								local frame = ProfessionsFrame["Professions" .. tab .. "Tab"]
								if not frame:IsShown() then
									app.TradeskillTab:ClearAllPoints()
									app.TradeskillTab:SetPoint("TOPLEFT", frame)
									break
								end
							end
						else
							app.TradeskillTab:SetPoint("TOPLEFT", ProfessionsFrameTabSideBar, "TOPRIGHT", -2, -52)
						end
						ProfessionsFrameTabSideBar.Tabs[1] = app.TradeskillTab
					end

					local function toggleProfTab()
						local newState = not self:IsShown()
						app.TradeskillTab:SetChecked(newState)
						app.TradeskillTab.Icon:SetTexture("Interface\\Addons\\AllTheThings\\assets\\logo_32x32")
						app.TradeskillTab.Icon:SetSize(24, 24)

						ProfessionsFrameTabSideBar:ClearAllPoints()
						if newState then
							for i = 1, #ProfessionsFrameTabSideBar.Tabs do
								if ProfessionsFrameTabSideBar.selTab == i and i ~= 1 then
									ProfessionsFrameTabSideBar.Tabs[i]:GetScript("OnMouseUp")(ProfessionsFrameTabSideBar.Tabs[i])
								end
							end
							ProfessionsFrameTabSideBar.selTab = 1
							self:SetVisible(true)

							ProfessionsFrameTabSideBar:SetPoint("TOPLEFT", self, "TOPRIGHT")
							ProfessionsFrameTabSideBar:SetPoint("BOTTOMLEFT", self, "BOTTOMRIGHT")
						else
							ProfessionsFrameTabSideBar.selTab = 0
							self:SetVisible(false)

							ProfessionsFrameTabSideBar:SetPoint("TOPLEFT", ProfessionsFrame, "TOPRIGHT")
							ProfessionsFrameTabSideBar:SetPoint("BOTTOMLEFT", ProfessionsFrame, "BOTTOMRIGHT")
						end
					end
					app.TradeskillTab:SetCustomOnMouseUpHandler(toggleProfTab)
					app.TradeskillTab:SetChecked(false)
					app.TradeskillTab.Icon:SetTexture("Interface\\Addons\\AllTheThings\\assets\\logo_32x32")
					app.TradeskillTab.Icon:SetSize(24, 24)
				end

				if not app.CreatedTabTradeskill then
					local function hide(self)
						-- Without the tab (see Show:ProfessionTab) there's no tab or sidebar to reset
						if app.TradeskillTab then
							ProfessionsFrameTabSideBar.selTab = 0
							app.TradeskillTab:SetChecked(false)
							app.TradeskillTab.Icon:SetTexture("Interface\\Addons\\AllTheThings\\assets\\logo_32x32")
							app.TradeskillTab.Icon:SetSize(24, 24)

							-- Restore the sidebar to the default Professions frame position
							ProfessionsFrameTabSideBar:ClearAllPoints()
							ProfessionsFrameTabSideBar:SetPoint("TOPLEFT", ProfessionsFrame, "TOPRIGHT")
							ProfessionsFrameTabSideBar:SetPoint("BOTTOMLEFT", ProfessionsFrame, "BOTTOMRIGHT")
						end

						self:Hide()
					end

					ProfessionsFrame:HookScript("OnHide", function()
						hide(self)
					end)

					if C_AddOns.IsAddOnLoaded("TradeSkillMaster") then
						self:RegisterEvent("TRADE_SKILL_CLOSE")
						handlers.TRADE_SKILL_CLOSE = function(self)
							hide(self)
						end
					end

					app.CreatedTabTradeskill = true
				end
			else
				self:SetMovable(false);
				app.StartCoroutine("TSMWHY", function()
					while InCombatLockdown() or not TradeSkillFrame do coroutine.yield(); end
					app.StartCoroutine("TSMWHYPT2", function()
						local thing = self.TSMCraftingVisible;
						self.TSMCraftingVisible = nil;
						self:SetTSMCraftingVisible(thing);
					end);
				end);
				return;
			end
			app.CallbackHandlers.AfterCombatCallback(self.Update, self);
		end

		-- Setup Event Handlers and register for events
		self:RegisterEvent("TRADE_SKILL_SHOW");
		self:RegisterEvent("TRADE_SKILL_LIST_UPDATE");
		self:RegisterEvent("TRADE_SKILL_CLOSE");
		self:RegisterEvent("GARRISON_TRADESKILL_NPC_CLOSED");
		handlers.TRADE_SKILL_SHOW = function(self)
			-- If it's not yours, don't take credit for it.
			if C_TradeSkillUI_IsTradeSkillLinked() or C_TradeSkillUI_IsTradeSkillGuild() then
				self:SetVisible(false)
				return false
			end

			-- Check to see if ATT has information about this profession.
			local tradeSkillID = app.GetTradeSkillLine()
			if not tradeSkillID then
				self:SetVisible(false)
				return false
			end

			if self.TSMCraftingVisible == nil then
				self:SetTSMCraftingVisible(false)
			end
			if app.Settings:GetTooltipSetting("Auto:ProfessionList") and app.IsClassic then
				self:SetVisible(true)
			elseif ProfessionsFrameTabSideBar and not ATTWindowTradeskills:IsShown() then
				ProfessionsFrameTabSideBar:ClearAllPoints()
				ProfessionsFrameTabSideBar:SetPoint("TOPLEFT", ProfessionsFrame, "TOPRIGHT")
				ProfessionsFrameTabSideBar:SetPoint("BOTTOMLEFT", ProfessionsFrame, "BOTTOMRIGHT")
			end
			self:RefreshRecipes(true)
		end
		handlers.TRADE_SKILL_CLOSE = function(self)
			RefreshWhenReady = nil
			self:SetVisible(false)
		end
		handlers.GARRISON_TRADESKILL_NPC_CLOSED = handlers.TRADE_SKILL_CLOSE
	end,
	OnUpdate = function(self, force)
		if TSM_API and TSMAPI_FOUR then
			if not self.cachedTSMFrame then
				for i,child in ipairs({UIParent:GetChildren()}) do
					--- Enumerated UI frame inspected to locate and hook the TradeSkillMaster crafting window.
					---@class ATTChildFrameTemplate: Frame
					---@field headerBgCenter any # Header background element used to identify the TradeSkillMaster crafting frame.
					local f = child;
					if f.headerBgCenter then
						self.cachedTSMFrame = f;
						local oldSetVisible = f.SetVisible;
						local oldShow = f.Show;
						local oldHide = f.Hide;
						f.SetVisible = function(frame, visible)
							oldSetVisible(frame, visible);
							self:SetTSMCraftingVisible(visible);
						end
						f.Hide = function(frame)
							oldHide(frame);
							self:SetTSMCraftingVisible(false);
						end
						f.Show = function(frame)
							oldShow(frame);
							self:SetTSMCraftingVisible(true);
						end
						if self.gettinMadAtDumbNamingConventions then
							TSMAPI_FOUR.UI.NewElement = self.OldNewElement;
							self.gettinMadAtDumbNamingConventions = nil;
							self.OldNewElement = nil;
						end
						self:SetTSMCraftingVisible(f:IsShown());
						return;
					end
				end
				if not self.gettinMadAtDumbNamingConventions then
					self.gettinMadAtDumbNamingConventions = true;
					self.OldNewElement = TSMAPI_FOUR.UI.NewElement;
					---@diagnostic disable-next-line: duplicate-set-field
					TSMAPI_FOUR.UI.NewElement = function(...)
						app.CallbackHandlers.AfterCombatCallback(self.Update, self);
						return self.OldNewElement(...);
					end
				end
			end
		elseif TSMCraftingTradeSkillFrame then
			-- print("TSMCraftingTradeSkillFrame")
			if not self.cachedTSMFrame then
				local f = TSMCraftingTradeSkillFrame;
				self.cachedTSMFrame = f;
				local oldSetVisible = f.SetVisible;
				local oldShow = f.Show;
				local oldHide = f.Hide;
				f.SetVisible = function(frame, visible)
					oldSetVisible(frame, visible);
					self:SetTSMCraftingVisible(visible);
				end
				f.Hide = function(frame)
					oldHide(frame);
					self:SetTSMCraftingVisible(false);
				end
				f.Show = function(frame)
					oldShow(frame);
					self:SetTSMCraftingVisible(true);
				end
				if f.queueBtn then
					local setScript = f.queueBtn.SetScript;
					f.queueBtn.SetScript = function(frame, e, callback)
						if e == "OnClick" then
							setScript(frame, e, function(...)
								if callback then callback(...); end

								local thing = self.TSMCraftingVisible;
								self.TSMCraftingVisible = nil;
								self:SetTSMCraftingVisible(thing);
							end);
						else
							setScript(frame, e, callback);
						end
					end
					f.queueBtn:SetScript("OnClick", f.queueBtn:GetScript("OnClick"));
				end
				self:SetTSMCraftingVisible(f:IsShown());
				return;
			end
		end

		-- Update the window and all of its row data
		self:DefaultUpdate(force or self.force);
		self.force = nil;
		return true
	end,
});
