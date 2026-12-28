-- App locals
local _, app = ...;
local L = app.L;

if app.GameBuildVersion < 100000 then
	app.CreateMountMod = app.CreateUnimplementedClass("MountMod", "mountmodID");
	app.CreateFirstCraft = app.CreateUnimplementedClass("FirstCraft", "firstcraftID");
	app.CreateProfessionNode = app.CreateUnimplementedClass("ProfessionNode", "professionnodeID");
	return
end

-- Global locals
local ipairs, pairs, table_concat
	= ipairs, pairs, table.concat

local C_TradeSkillUI_GetRecipeInfo = C_TradeSkillUI.GetRecipeInfo
local C_TradeSkillUI_IsRecipeFirstCraft = C_TradeSkillUI.IsRecipeFirstCraft
	or function(recipeID)
		local info = C_TradeSkillUI_GetRecipeInfo(recipeID)
		return info and info.firstCraft
	end

-- Mount Mod Lib
do
	local CACHE = "MountMods"
	local CLASSNAME = "MountMod"
	app.CreateMountMod = app.ExtendClass("Item", CLASSNAME, "mountmodID", {
		RefreshCollectionOnly = true,
		collectible = function(t) return app.Settings.Collectibles[CACHE]; end,
		collected = function(t) return app.IsAccountCached("Quests", t.questID) and 1 end,
		itemID = function(t) return t.mountmodID; end,
	});
	app.AddSimpleCollectibleSwap(CLASSNAME, CACHE)

	app.AddEventHandler("OnLoad", function()
		app.AddDynamicCategoryHeader({ id = "mountmodID", name = L.HEADER_NAMES[app.HeaderConstants.MOUNT_MODS] or "Mount Mods", icon = 975744 });
	end);
end

-- First Craft Lib
do
	local CACHE = "FirstCrafts"
	local CLASSNAME = "FirstCraft"
	local KEY = "firstcraftID"

	local FirstCraftInfoMeta = setmetatable({}, {
		__index = function(t, id)
			if not id then return app.EmptyTable end
			local info = C_TradeSkillUI_GetRecipeInfo(id) or app.EmptyTable
			t[id] = info
			return info
		end
	})

	app.CreateFirstCraft = app.CreateClass(CLASSNAME, KEY, {
		CACHE = function() return CACHE end,
		CACHEDKEY = function() return KEY end,
		name = function(t)
			local info = FirstCraftInfoMeta[t[KEY]]
			return L.FIRST_CRAFTS .. ": " .. info.name
		end,
		icon = function(t)
			local info = FirstCraftInfoMeta[t[KEY]]
			return info.icon
		end,
		collectible = function(t)
			return app.Settings.Collectibles[CACHE]
		end,
		collected = function(t)
			return app.TypicalCharacterCollected(CACHE, t[KEY], "Recipes")
		end,
		saved = function(t)
			return not C_TradeSkillUI_IsRecipeFirstCraft(t[KEY])
		end,
	},
	"WithQuest", {
		ImportFrom = "Quest",
		ImportFields = { "repeatable", "trackable", "saved" },
	},
	function(t) return t.questID end)
	app.AddSimpleCollectibleSwap(CLASSNAME, CACHE)
	app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData)
		if not currentCharacter[CACHE] then currentCharacter[CACHE] = {} end
		if not accountWideData[CACHE] then accountWideData[CACHE] = {} end
	end)
	app.AddGenericFieldConverter(KEY);
	app.AddEventHandler("OnRefreshCollections", function()
		local saved, none = {}, {}
		local o, cache
		-- (by the ids: asking for the whole table of the field would give every one a list of its own)
		for _,id in ipairs(app.GetCachedFieldIDList(KEY)) do
			cache, o = app.GetRawFieldThings(KEY, id)
			if cache then o = cache[1] end
			-- If saved, then the FC is cached
			if o and o.saved then
				saved[id] = true
			else
				none[id] = true
			end
		end

		-- Character Cache
		app.SetBatchCached(CACHE, saved, 1)
		app.SetBatchCached(CACHE, none)
	end)
	app.AddEventHandler("OnLoad", function()
		app.AddDynamicCategoryHeader({ id = "firstcraftID", name = rawget(L, "FIRST_CRAFTS_CHECKBOX") or "First Crafts", icon = app.asset("Category_Professions") });
	end);
end

-- Profession Nodes Lib
do
	local CACHE = "ProfessionNodes"
	local CLASSNAME = "ProfessionNode"
	local KEY = "professionnodeID"

	local C_ProfSpecs_GetChildrenForPath = C_ProfSpecs.GetChildrenForPath
	local C_ProfSpecs_GetConfigIDForSkillLine = C_ProfSpecs.GetConfigIDForSkillLine
	local C_ProfSpecs_GetDescriptionForPerk = C_ProfSpecs.GetDescriptionForPerk
	local C_ProfSpecs_GetPerksForPath = C_ProfSpecs.GetPerksForPath
	local C_ProfSpecs_GetRootPathForTab = C_ProfSpecs.GetRootPathForTab
	local C_ProfSpecs_GetSpecTabIDsForSkillLine = C_ProfSpecs.GetSpecTabIDsForSkillLine
	local C_ProfSpecs_GetStateForPath = C_ProfSpecs.GetStateForPath
	local C_TradeSkillUI_GetAllProfessionTradeSkillLines = C_TradeSkillUI.GetAllProfessionTradeSkillLines
	local C_Traits_GetDefinitionInfo = C_Traits.GetDefinitionInfo
	local C_Traits_GetEntryInfo = C_Traits.GetEntryInfo
	local C_Traits_GetNodeInfo = C_Traits.GetNodeInfo

	local TRACKED_SKILLLINES = {
		[2823] = true,	-- Dragon Isles Alchemy
		[2822] = true,	-- Dragon Isles Blacksmithing
		[2825] = true,	-- Dragon Isles Enchanting
		[2827] = true,	-- Dragon Isles Engineering
		[2832] = true,	-- Dragon Isles Herbalism
		[2828] = true,	-- Dragon Isles Inscription
		[2829] = true,	-- Dragon Isles Jewelcrafting
		[2830] = true,	-- Dragon Isles Leatherworking
		[2833] = true,	-- Dragon Isles Mining
		[2834] = true,	-- Dragon Isles Skinning
		[2831] = true,	-- Dragon Isles Tailoring
		[2871] = true,	-- Khaz Algar Alchemy
		[2872] = true,	-- Khaz Algar Blacksmithing
		[2874] = true,	-- Khaz Algar Enchanting
		[2875] = true,	-- Khaz Algar Engineering
		[2877] = true,	-- Khaz Algar Herbalism
		[2878] = true,	-- Khaz Algar Inscription
		[2879] = true,	-- Khaz Algar Jewelcrafting
		[2880] = true,	-- Khaz Algar Leatherworking
		[2881] = true,	-- Khaz Algar Mining
		[2882] = true,	-- Khaz Algar Skinning
		[2883] = true,	-- Khaz Algar Tailoring
		[2906] = true,	-- Midnight Alchemy
		[2907] = true,	-- Midnight Blacksmithing
		[2909] = true,	-- Midnight Enchanting
		[2910] = true,	-- Midnight Engineering
		[2912] = true,	-- Midnight Herbalism
		[2913] = true,	-- Midnight Inscription
		[2914] = true,	-- Midnight Jewelcrafting
		[2915] = true,	-- Midnight Leatherworking
		[2916] = true,	-- Midnight Mining
		[2917] = true,	-- Midnight Skinning
		[2918] = true,	-- Midnight Tailoring
	}

	-- Recursive helper
	local function CollectChildPaths(t, pathID)
		t[pathID] = true
		for _, childID in ipairs(C_ProfSpecs_GetChildrenForPath(pathID)) do
			CollectChildPaths(t, childID)
		end
	end

	local ProfessionNodeInfoMeta = setmetatable({}, app.MetaTable.AutoTable);

	app.CreateProfessionNode = app.CreateClass(CLASSNAME, KEY, {
		CACHE = function() return CACHE end,
		name = function(t)
			local info = app.ProfessionNodeDB and app.ProfessionNodeDB[t[KEY]]
			return info and info.name or UNKNOWN
		end,
		icon = function(t)
			local info = app.ProfessionNodeDB and app.ProfessionNodeDB[t[KEY]]
			return info and info.icon or QUESTION_MARK_ICON
		end,
		description = function(t)
			local info = ProfessionNodeInfoMeta[t[KEY]]
			return info and info.description or ""
		end,
		collectible = function(t)
			return app.Settings.Collectibles[CACHE]
		end,
		collected = function(t)
			return app.TypicalCharacterCollected(CACHE, t[KEY])
		end,
		saved = function(t)
			-- character saved
			if app.IsCached(CACHE, t[KEY]) then return 1 end
		end,
	})
	app.AddSimpleCollectibleSwap(CLASSNAME, CACHE)
	app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData)
		if not currentCharacter[CACHE] then currentCharacter[CACHE] = {} end
		if not accountWideData[CACHE] then accountWideData[CACHE] = {} end
	end)
	app.AddGenericFieldConverter(KEY);
	app.AddEventHandler("OnRefreshCollections", function()
		local saved, none = {}, {}
		for _, skillLineID in ipairs(C_TradeSkillUI_GetAllProfessionTradeSkillLines()) do
			if TRACKED_SKILLLINES[skillLineID] then
				local configID = C_ProfSpecs_GetConfigIDForSkillLine(skillLineID)
				if configID and configID ~= 0 then
					for _, tabID in ipairs(C_ProfSpecs_GetSpecTabIDsForSkillLine(skillLineID) or {}) do
						local rootPath = C_ProfSpecs_GetRootPathForTab(tabID)
						if rootPath then
							local pathIDs = {}
							CollectChildPaths(pathIDs, rootPath)

							for pathID in pairs(pathIDs) do
								local info = ProfessionNodeInfoMeta[pathID]

								-- API C_Traits_GetDefinitionInfo does not return info
								-- if you don't have the profession on the current character
								-- We could store localized names in the user's cache
								-- so when they load a profession it will have proper language values
								-- Something similar to Flight Paths
								-- local nodeInfo = C_Traits_GetNodeInfo(configID, pathID)
								-- local chosenEntryID = nodeInfo
								-- 	and (nodeInfo.entryIDsWithCommittedRanks and nodeInfo.entryIDsWithCommittedRanks[1]
								-- 	or nodeInfo.entryIDs and nodeInfo.entryIDs[1]
								-- 	or nodeInfo.activeEntry and nodeInfo.activeEntry.entryID)

								-- local name, icon
								-- if chosenEntryID then
								-- 	local entryInfo = C_Traits_GetEntryInfo(configID, chosenEntryID)
								-- 	local def = entryInfo and entryInfo.definitionID and C_Traits_GetDefinitionInfo(entryInfo.definitionID)

								-- 	if def then
								-- 		if def.overrideName and def.overrideName ~= "" then
								-- 			name = def.overrideName
								-- 		end
								-- 		if def.overrideIcon and def.overrideIcon ~= 0 then
								-- 			icon = def.overrideIcon
								-- 		end
								-- 	end
								-- end

								-- info.name = name
								-- info.icon = icon

								local perks = C_ProfSpecs_GetPerksForPath(pathID) or {}
								local desc = {}
								for _, perk in ipairs(perks) do
									local d = C_ProfSpecs_GetDescriptionForPerk(perk.perkID)
									if d and d ~= "" then
										desc[#desc+1] = d
									end
								end
								info.description = table_concat(desc, "\n\n")

								local state = C_ProfSpecs_GetStateForPath(pathID, configID)
								if state == 2 then
									saved[pathID] = true
								else
									none[pathID] = true
								end
							end
						end
					end
				end
			end
		end

		-- Character Cache
		app.SetBatchCached(CACHE, saved, 1)
		app.SetBatchCached(CACHE, none)
	end)
	app.AddEventHandler("OnLoad", function()
		app.AddDynamicCategoryHeader({ id = "professionnodeID", name = rawget(L, "PROFESSION_NODES_CHECKBOX") or "Profession Nodes", icon = app.asset("Category_Professions") });
	end);

	-- Debug code to get new Profession Nodes for ProfessionNodeDB
	local DB = {}
	local SKILLLINE_NAMES = {}

	local function BuildTrackedSkillLineNames()
		for skillLineID in pairs(TRACKED_SKILLLINES) do
			local name = C_TradeSkillUI.GetTradeSkillDisplayName(skillLineID)
			if name then
				SKILLLINE_NAMES[skillLineID] = name
			else
				SKILLLINE_NAMES[skillLineID] = UNKNOWN .. skillLineID
			end
		end
	end

	local function PrintProfessionNodeSummary()
		local nodes = {}

		for nodeID, data in pairs(DB) do
			nodes[#nodes + 1] = { id = nodeID, data = data }
		end

		if #nodes == 0 then return end

		app.Sort(nodes, function(a, b)
			local function getSkillLineID(d)
				return d.skillLineID or math.huge
			end

			local aMin = getSkillLineID(a.data)
			local bMin = getSkillLineID(b.data)

			if aMin ~= bMin then
				return aMin < bMin
			end

			return (a.data.name or "") < (b.data.name or "")
		end)

		local info = {
			"### Profession Node Harvest",
		}

		for _, entry in ipairs(nodes) do
			local id = entry.id
			local d = entry.data

			if d.name and d.icon then
				local name = '"' .. d.name:gsub('"', '\\"') .. '"'
				local icon = d.icon

				local skillLineID = d.skillLineID
				local professionName = SKILLLINE_NAMES[skillLineID]

				local line = "AssignProfessionNode(" .. id .. ", " .. name .. ", " .. icon .. ") -- " .. professionName

				info[#info+1] = line
			end
		end

		local popupID, text = "profession-node-harvest", "Profession Nodes DB"
		app:SetupReportDialog(popupID, text, info)

		app.print("Profession Nodes:",
			app:Linkify(text, app.Colors.ChatLinkError, "dialog:" .. popupID)
		)
	end
	local function DebugHarvestProfessionNodes()
		for _, skillLineID in ipairs(C_TradeSkillUI_GetAllProfessionTradeSkillLines()) do
			if TRACKED_SKILLLINES[skillLineID] then
				local configID = C_ProfSpecs_GetConfigIDForSkillLine(skillLineID)
				if configID and configID ~= 0 then
					for _, tabID in ipairs(C_ProfSpecs_GetSpecTabIDsForSkillLine(skillLineID) or {}) do
						local rootPath = C_ProfSpecs_GetRootPathForTab(tabID)
						if rootPath then
							local pathIDs = {}
							CollectChildPaths(pathIDs, rootPath)

							for pathID in pairs(pathIDs) do
								local nodeInfo = C_Traits_GetNodeInfo(configID, pathID)
								local chosenEntryID = nodeInfo
									and (nodeInfo.entryIDsWithCommittedRanks and nodeInfo.entryIDsWithCommittedRanks[1]
									or nodeInfo.entryIDs and nodeInfo.entryIDs[1]
									or nodeInfo.activeEntry and nodeInfo.activeEntry.entryID)

								local name, icon
								if chosenEntryID then
									local entryInfo = C_Traits_GetEntryInfo(configID, chosenEntryID)
									local def = entryInfo and entryInfo.definitionID and C_Traits_GetDefinitionInfo(entryInfo.definitionID)

									if def then
										if def.overrideName and def.overrideName ~= "" then
											name = def.overrideName
										end
										if def.overrideIcon and def.overrideIcon ~= 0 then
											icon = def.overrideIcon
										end
									end
								end

								-- Only store valid data
								if name and icon then
									if not DB[pathID] then
										DB[pathID] = {
											name = name,
											icon = icon,
											skillLineID = skillLineID,
										}
									end
								end
							end
						end
					end
				end
			end
		end

		local total = 0
		for _ in pairs(DB) do total = total + 1 end

		app.print("ProfessionNodes Harvest Complete:",
			"Total:", total
		)

		PrintProfessionNodeSummary()
	end
	--BuildTrackedSkillLineNames()
	--DebugHarvestProfessionNodes()
end
