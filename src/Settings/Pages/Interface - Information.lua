local _, app = ...;
local L, settings = app.L, app.Settings;

-- Global locals
local pairs, ipairs, tonumber, next, math_ceil, math_floor, math_min, select, type, tostring, tinsert, tremove, RETRIEVING_DATA
	= pairs, ipairs, tonumber, next, math.ceil, math.floor, math.min, select, type, tostring, tinsert, tremove, RETRIEVING_DATA;
local Colorize = app.Modules.Color.Colorize;
local GetCoordString = app.Modules.Color.GetCoordString;
local GetPatchString = app.Modules.Color.GetPatchString;
local IsRetrieving = app.Modules.RetrievingData.IsRetrieving;
local GetRelativeValue = app.GetRelativeValue;
local wipearray = app.wipearray
local GetRealmName = GetRealmName;
local GetNormalizedRealmName = GetNormalizedRealmName;

-- WoW API Cache
local GetItemIcon = app.WOWAPI.GetItemIcon;
local GetItemInfo = app.WOWAPI.GetItemInfo;
local GetItemCount = app.WOWAPI.GetItemCount;
local GetProfessionInfoByRecipeID = app.WOWAPI.GetProfessionInfoByRecipeID;
local GetItemSpecInfo = app.WOWAPI.GetItemSpecInfo;
local GetSpellName = app.WOWAPI.GetSpellName;
local GetSpellIcon = app.WOWAPI.GetSpellIcon;
local GetTradeSkillDisplayName = app.WOWAPI.GetTradeSkillDisplayName;
local IsQuestFlaggedCompletedOnAccount = app.WOWAPI.IsQuestFlaggedCompletedOnAccount;

-- Settings: Interface Page
local child = settings:CreateOptionsPage(L.INFORMATION_PAGE, L.INTERFACE_PAGE)

-- Conversion Methods for specific formats for a given Information Type.
local DefaultConversionMethod = function(value)
	return value;
end
-- Handles checking the 'text' and assigning 'reference.working' if the text is in a 'retrieving' state
local function IsRetrievingConversionMethod(text, reference)
	if IsRetrieving(text, true) then
		reference.working = true
		text = RETRIEVING_DATA
	end
	return text
end
local BindTypes = {
	ITEM_BIND_ON_PICKUP,
	ITEM_BIND_ON_EQUIP,
	ITEM_BIND_ON_USE,
	ITEM_BIND_QUEST,
	[7] = ITEM_BIND_TO_ACCOUNT or ITEM_ACCOUNTBOUND,
	[8] = ITEM_BIND_TO_BNETACCOUNT or ITEM_BNETACCOUNTBOUND,
	[9] = ITEM_BIND_TO_ACCOUNT_UNTIL_EQUIP or ITEM_ACCOUNTBOUND_UNTIL_EQUIP,
}
local ConversionMethods = setmetatable({
	filterID = function(val, reference)
		return L.FILTER_ID_TYPES[val]
	end,
	b = function(val, reference)
		val = tonumber(val);
		if not val or val == 0 then return; end
		local item = app.ActiveRowReference;
		if not (item and item.b) then item = reference; end
		if val == 3 and item.itemID then
			-- ATT also uses 3 for account-bound overrides; native item data disambiguates it.
			local binding = select(14, GetItemInfo(item.rawlink or item.link or item.itemID));
			if binding == nil then return tostring(val); end
			val = binding;
		end
		-- Keep unfamiliar native binding codes visible when the client has no label.
		return BindTypes[val] or (val > 0 and tostring(val) or nil);
	end,
	questID = function(questID, reference)
		-- for questID, also check if there's an otherFactionQuestID (Bfa Warfront Rares)
		local otherFactionQuestID = reference.otherFactionQuestID;
		if otherFactionQuestID then
			return "["..(app.FactionID == Enum.FlightPathFaction.Alliance and FACTION_HORDE or FACTION_ALLIANCE).." "..otherFactionQuestID.."] "..questID
		end
		return questID
	end,
	awp = function(val) return Colorize(GetPatchString(val), app.Colors.AddedWithPatch) end,
	rwp = function(val) return Colorize(GetPatchString(val), app.Colors.RemovedWithPatch) end,
	spellID = function(spellID, reference)
		local name = tostring(spellID);
		if app.Settings:GetTooltipSetting("spellName") then
			name = name .. " (" .. (GetSpellName(spellID) or "??");
			if reference.rank then name = name .. " (" .. RANK .. " " .. reference.rank .. ")"; end
			name = name .. ")";
		end
		return name;
	end,
	spellIDAndIcon = function(spellID, reference)
		local name = tostring(spellID);
		if app.Settings:GetTooltipSetting("spellName") then
			name = name .. " (" .. (GetSpellName(spellID) or "??");
			if reference.rank then name = name .. " (" .. RANK .. " " .. reference.rank .. ")"; end
			name = name .. ")";
		end
		local icon = GetSpellIcon(spellID);
		if icon then
			name = "|T" .. icon .. ":0|t " .. name;
		end
		return name;
	end,
	creatureName = function(creatureID, reference)
		if app.Settings:GetTooltipSetting("creatureID") then
			return IsRetrievingConversionMethod(app.NPCNameFromID[creatureID], reference) .. " (" .. creatureID .. ")";
		else
			return IsRetrievingConversionMethod(app.NPCNameFromID[creatureID], reference)
		end
	end,
	itemName = function(itemID, reference)
		local item = app.SearchForObject("itemID", itemID, "field") or app.CreateItem(itemID)
		local link = item and item.link
		if IsRetrieving(link) then
			reference.working = true
			link = "Item: " .. RETRIEVING_DATA
		end
		if app.Settings:GetTooltipSetting("itemID") then
			return link .. " (" .. itemID .. ")"
		else
			return link
		end
	end,
	itemNameAndIcon = function(itemID, reference)
		local item = app.SearchForObject("itemID", itemID, "field") or app.CreateItem(itemID)
		local link = item and item.link
		if IsRetrieving(link) then
			reference.working = true
			link = "Item: " .. RETRIEVING_DATA
		end
		local icon = item and item.icon
		if icon then
			link = "|T" .. icon .. ":0|t " .. link
		end
		if app.Settings:GetTooltipSetting("itemID") then
			return link .. " (" .. itemID .. ")"
		else
			return link
		end
	end,
	objectName = function(objectID, reference)
		if app.Settings:GetTooltipSetting("objectID") then
			return IsRetrievingConversionMethod(app.ObjectNames[objectID], reference) .. " (" .. objectID .. ")";
		else
			return IsRetrievingConversionMethod(app.ObjectNames[objectID], reference)
		end
	end,
	professionName = function(skillID, reference)
		local skillName = GetTradeSkillDisplayName(skillID)
		if skillName then
			return skillName
		end
		return IsRetrievingConversionMethod(GetSpellName(app.SkillDB.SkillToSpell[skillID] or 0), reference)
	end,
	difficultyID = function(difficultyID, reference)
		if difficultyID and difficultyID > 0 then
			return difficultyID
		end
	end,
}, {
	__index = function(t, key)
		return DefaultConversionMethod;
	end
});
ConversionMethods.provider = function(provider, reference)
	local providerType = provider[1];
	local providerID = provider[2] or 0;
	if providerType == "o" then
		return ConversionMethods.objectName(providerID, reference);
	elseif providerType == "n" then
		return ConversionMethods.creatureName(providerID, reference);
	elseif providerType == "i" then
		return ConversionMethods.itemNameAndIcon(providerID, reference);
	elseif providerType == "s" then
		return ConversionMethods.spellIDAndIcon(providerID, reference);
	end
	return UNKNOWN;
end;
ConversionMethods.qs = ConversionMethods.itemNameAndIcon
settings.InformationTypeConversionMethods = ConversionMethods;

-- Class Template for creating an Information Type instance.
local function GetValueForInformationType(t, reference)
	local rowReference = app.ActiveRowReference
	local informationTypeID = t.informationTypeID
	return rowReference and rowReference[informationTypeID] or reference[informationTypeID]
end
local function GetRecursiveValueForInformationType(t, reference)
	local rowReference = app.ActiveRowReference
	local informationTypeID = t.informationTypeID
	-- prioritize sourceParent for recursive values, and only allow parent when not a sourceIgnored group
	local idealParent = (rowReference and rowReference.sourceParent)
					or reference.sourceParent
					or (not reference.sourceIgnored and reference.parent)
					or (rowReference and not rowReference.sourceIgnored and rowReference.parent)
					or nil
	-- app.PrintDebug("IT-recur",informationTypeID,rowReference,rowReference and rowReference[informationTypeID],
	-- 				reference,reference[informationTypeID],GetRelativeValue(rowReference or reference, informationTypeID),
	-- 				app:SearchLink(app.GetRelativeGroup(idealParent, informationTypeID)))
	return rowReference and rowReference[informationTypeID]
		or reference[informationTypeID]
		or GetRelativeValue(idealParent, informationTypeID)
end
local function ProcessInformationType(t, reference, tooltipInfo)
	local val = t.GetValue(t, reference);
	if val then
		local text = ConversionMethods[t.informationTypeID](val, reference)
		if text then
			tooltipInfo[#tooltipInfo+1] = { left = t.text, right = text }
		end
	end
end
local CreateInformationType = app.CreateClass("InformationType", "informationTypeID", {
	textLower = function(t)
		if not t.text then
			print("TEXT MISSING FOR INFORMATION TYPE");
			for key,value in pairs(t) do
				print("  ", key, value);
			end
			t.text = "WTF";
		end
		local textLower = t.text:lower();
		t.textLower = textLower;
		return textLower;
	end,
	priority = function(t)
		return 100;
	end,
	GetValue = function()
		return GetValueForInformationType;
	end,
	Process = function()
		return ProcessInformationType;
	end,
	IsStandaloneProperty = app.ReturnTrue,
	ShouldDisplayInExternalTooltips = app.ReturnTrue,
},
"AsRecursive", {
	GetValue = function()
		return GetRecursiveValueForInformationType;
	end,
},
(function(t) return t.isRecursive; end));

-- Known By / Completed By
-- Types which have an ID which can be 'known' or 'completed' but is typically spammy to show when account-wide
local KnownByIgnoredTypes = {
	Achievement = true,
	BattlePet = true,
	BattlePetWithItem = true,
	Illusion = true,
	IllusionWithItem = true,
	Mount = true,
	MountWithItem = true,
}
local knownBy = {};
--- Left and right text, color, and wrapping options for one appended tooltip row.
--- Used by collection information processors and synchronization queue tooltips.
---@class ATTTooltipLine
---@field left? string # Left-column text.
---@field right? string # Right-column text.
---@field color? string # Eight-digit ARGB hexadecimal color.
---@field wrap? boolean # Whether the left text wraps.
---@field r? number # Red color component.
---@field g? number # Green color component.
---@field b? number # Blue color component.
---@field a? number # Alpha color component.

--- Collection type, ID, character cache, and tracking flags supplied to KnownBy.
--- Selects which saved collection records the character-list processor consults.
---@class ATTKnownByReference
---@field knownByID? number # Collection ID overriding the spell ID.
---@field spellID? SpellID # Spell to find in character collection caches.
---@field key? string # Primary field identifying the collection type.
---@field __type? string # ATT object type used for account-wide filtering.
---@field perCharacter? boolean # Whether this thing is tracked per character.
---@field CACHE? string # Saved character cache containing this collection.

--- Identifier, localized label, and display priority for a registered information type.
--- Used by the Interface Information page to configure and order tooltip information.
---@class ATTInformationType
---@field informationTypeID string # Registered information type identifier.
---@field text? string # Localized label for the information type.
---@field priority? number # Display sort order.
---@field SettingsGroup? string # Key of the group on the Information settings page.

--- Saved character identity with faction grouping and account-ignore state.
---@class ATTTooltipCharacter: ATTCharacterIdentity
---@field factionID integer? # Horde or Alliance faction ID used for the localized group label.
---@field ignored boolean? # Excludes the character from tooltip lists.

--- Shortens local or realm-grouped character names while preserving colors and quantities.
---@param character ATTCharacterIdentity? # Saved UI text and actual realm to format; nil yields "???".
---@param realmName string # Exact local realm name returned by GetRealmName.
---@param normalizedRealmName string # Normalized local realm name returned by GetNormalizedRealmName.
---@param stripRealm boolean? # Also remove a remote saved realm when it is already shown by a group heading.
---@return string displayName # Saved UI text with the matching realm suffix omitted, retaining colors and quantities.
local function GetCharacterDisplayName(character, realmName, normalizedRealmName, stripRealm)
	if not character then return "???"; end
	local text = character.text or "???";
	local realm = character.realm;
	if stripRealm and realm ~= realmName and realm ~= normalizedRealmName then
		realmName, normalizedRealmName = realm, realm;
	end
	if not realm then return text; end
	if realm ~= "" and realm ~= realmName and realm ~= normalizedRealmName then return text; end
	local ending = text:match(" %(x%d+%)$") or "";
	local display = text:sub(1, #text - #ending);
	if display:sub(-2) == "|r" then
		display = display:sub(1, -3);
		ending = "|r" .. ending;
	end
	-- Realmless clients (WoW Forever) save names as "Name-"; drop the empty realm suffix.
	if realm == "" then
		if display:sub(-1) == "-" then return display:sub(1, -2) .. ending; end
		return text;
	end
	-- Compare suffixes literally so spaces and realm punctuation retain their meaning.
	local suffix = "-" .. realmName;
	if display:sub(-#suffix) ~= suffix then suffix = "-" .. normalizedRealmName; end
	if suffix ~= "-" and display:sub(-#suffix) == suffix then
		return display:sub(1, -#suffix - 1) .. ending;
	end
	return text;
end
--- Return the localized faction label for a character.
---@param character ATTTooltipCharacter # Character record whose faction is displayed.
---@return string factionName # Localized Horde or Alliance label, or Unknown when no faction is saved.
local function GetCharacterFactionName(character)
	if character.factionID == Enum.FlightPathFaction.Horde then return FACTION_HORDE; end
	if character.factionID == Enum.FlightPathFaction.Alliance then return FACTION_ALLIANCE; end
	return UNKNOWN;
end
--- Return the saved realm label or Unknown.
---@param character ATTTooltipCharacter # Character record whose realm is displayed.
---@return string realmName # Saved realm, or Unknown when it is missing.
local function GetCharacterRealmName(character)
	local realm = character.realm;
	return realm and realm ~= "" and realm or UNKNOWN;
end
--- Compare characters by enabled realm and faction groups, then by plain name.
---@param a ATTTooltipCharacter # First character record.
---@param b ATTTooltipCharacter # Second character record.
---@param groupByRealm boolean # Whether to group characters by realm.
---@param groupByFaction boolean # Whether to group characters by faction.
---@return boolean precedes # Whether the first character sorts before the second.
local function SortCharactersForGrouping(a, b, groupByRealm, groupByFaction)
	if groupByRealm then
		local realmA, realmB = GetCharacterRealmName(a), GetCharacterRealmName(b);
		if realmA ~= realmB then return realmA < realmB; end
	end
	if groupByFaction then
		local factionA, factionB = GetCharacterFactionName(a), GetCharacterFactionName(b);
		if factionA ~= factionB then return factionA < factionB; end
	end
	local nameA = a.name or (a.text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "");
	local nameB = b.name or (b.text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "");
	return nameA < nameB;
end
--- Append the collected characters using the selected grouping settings, then clear the collection.
---@param tooltipInfo ATTTooltipLine[] # Tooltip rows receiving group headings and character names.
---@param kind string? # Localized heading with a single character-list format placeholder.
---@return nil
local function BuildKnownByInfoForKind(tooltipInfo, kind)
	local realmName, normalizedRealmName = GetRealmName(), GetNormalizedRealmName();
	for i = #knownBy, 1, -1 do
		if knownBy[i].ignored then tremove(knownBy, i); end
	end
	if #knownBy > 0 and kind then
		-- Each setting controls its own grouping and sorting dimension.
		local groupByRealm = settings:GetTooltipSetting("GroupByRealm");
		local groupByFaction = settings:GetTooltipSetting("GroupByFaction");
		if groupByRealm or groupByFaction then
			app.Sort(knownBy,
				--- Apply the current grouping settings when sorting character records.
				---@param a ATTTooltipCharacter # First character record.
				---@param b ATTTooltipCharacter # Second character record.
				---@return boolean precedes # Whether the first character sorts before the second.
				function(a, b)
					return SortCharactersForGrouping(a, b, groupByRealm, groupByFaction);
				end);
			local names, realm, faction, titleAdded = {}, nil, nil, nil;
			--- Append the current group header and names, then clear its name buffer.
			---@return nil
			local function FlushGroup()
				if #names > 0 then
					local label = realm and faction and (realm .. ", " .. faction) or realm or faction;
					tooltipInfo[#tooltipInfo+1] = { left = "  " .. label .. " (" .. #names .. ")", r = 0.8, g = 0.8, b = 0.8 }
					tooltipInfo[#tooltipInfo+1] = { left = "    " .. table.concat(names, ", "), wrap = true, color = app.Colors.TooltipDescription }
					wipearray(names);
				end
			end
			for _,character in ipairs(knownBy) do
				-- Account-wide completion notices are messages, rather than character records.
				if not (character.name or character.realm or character.guid or character.factionID) then
					tooltipInfo[#tooltipInfo+1] = { left = kind:format(character.text or "???"), wrap = true, color = app.Colors.TooltipDescription }
				else
					if not titleAdded then
						tooltipInfo[#tooltipInfo+1] = { left = kind:format(""), r = 1, g = 0.82, b = 0 }
						titleAdded = true;
					end
					local characterRealm = groupByRealm and GetCharacterRealmName(character) or nil;
					local characterFaction = groupByFaction and GetCharacterFactionName(character) or nil;
					if characterRealm ~= realm or characterFaction ~= faction then
						FlushGroup();
						realm, faction = characterRealm, characterFaction;
					end
					tinsert(names, GetCharacterDisplayName(character, realmName, normalizedRealmName, groupByRealm));
				end
			end
			FlushGroup();
		else
			app.Sort(knownBy, app.SortDefaults.name);
			local names = {};
			for _,character in ipairs(knownBy) do
				tinsert(names, GetCharacterDisplayName(character, realmName, normalizedRealmName));
			end
			tooltipInfo[#tooltipInfo+1] = { left = kind:format(table.concat(names, ", ")), wrap = true, color = app.Colors.TooltipDescription }
		end
		wipearray(knownBy);
	end
end
local function ProcessForCompletedBy(t, reference, tooltipInfo)
	-- If the item is a recipe, then show which characters know this recipe.
	if reference.objectiveID then return end

	-- Completed By for Quests
	local id =
		-- we now have Recipes which are linked to QuestID, so let's ignore showing questID completion for those since
		-- the Recipe is shown in 'Known by'
		not reference.recipeID
		and reference.questID
	if id and (not KnownByIgnoredTypes[reference.__type] or reference.perCharacter) then
		-- Account-Wide Quests
		if app.AccountWideQuestsDB[id] then
			if IsQuestFlaggedCompletedOnAccount(id) then
				knownBy[#knownBy+1] = {text=ITEM_UPGRADE_DISCOUNT_TOOLTIP_ACCOUNT_WIDE or "Account-Wide"}
			end
		else
			for _,character in pairs(ATTCharacterData) do
				if not character.ignored and ((character.Quests and character.Quests[id])
					-- perhaps expand into a separate information type instead for previously-completed quests
					or (character.PriorQuests and character.PriorQuests[id])) then
					knownBy[#knownBy+1] = character
				end
			end
			if #knownBy == 0 and IsQuestFlaggedCompletedOnAccount(id) then
				knownBy[#knownBy+1] = {text=ACCOUNT_COMPLETED_QUEST_NOTICE or "Previously completed on your Account"}
			end
		end
		BuildKnownByInfoForKind(tooltipInfo, L.COMPLETED_BY);
		return
	end

	-- Completed By for Exploration
	local id = reference.explorationID;
	if id then
		for _,character in pairs(ATTCharacterData) do
			if character.Exploration and character.Exploration[id] then
				knownBy[#knownBy+1] = character
			end
		end
		BuildKnownByInfoForKind(tooltipInfo, L.COMPLETED_BY);
		return
	end

	-- Completed By for FirstCrafts
	local id = reference.firstcraftID;
	if id then
		for _,character in pairs(ATTCharacterData) do
			if character.FirstCrafts and character.FirstCrafts[id] then
				knownBy[#knownBy+1] = character
			end
		end
		BuildKnownByInfoForKind(tooltipInfo, L.COMPLETED_BY);
		return
	end

	-- Completed By for ProfessionNodes
	local id = reference.professionnodeID;
	if id then
		for _,character in pairs(ATTCharacterData) do
			if character.ProfessionNodes and character.ProfessionNodes[id] then
				knownBy[#knownBy+1] = character
			end
		end
		BuildKnownByInfoForKind(tooltipInfo, L.COMPLETED_BY);
		return
	end

	-- Pre-WOD Known By types
	if app.GameBuildVersion >= 60000 then
		return;
	end
	local key = reference.key;
	if not key then return; end
	id = reference[key];
	if not id then return; end

	if key == "achievementID" then
		-- Prior to Cata, Achievements were not tracked account wide
		for guid,character in pairs(ATTCharacterData) do
			if character.Achievements and character.Achievements[id] then
				knownBy[#knownBy+1] = character
			end
		end
		BuildKnownByInfoForKind(tooltipInfo, L.COMPLETED_BY);
	else
		local itemID = reference.itemID;
		if itemID then
			local knownByGUID = {};
			if app.GameBuildVersion < 30000 and not app.IsForever then
				-- Prior to Wrath, mounts, pets, and toys were not tracked account wide
				if key == "mountID" then
					for guid,character in pairs(ATTCharacterData) do
						if character.Mounts and character.Mounts[id] then
							knownByGUID[guid] = character;
						end
					end
				elseif key == "speciesID" then
					for guid,character in pairs(ATTCharacterData) do
						if character.BattlePets and character.BattlePets[id] then
							knownByGUID[guid] = character;
						end
					end
				elseif key == "toyID" then
					for guid,character in pairs(ATTCharacterData) do
						if character.Toys and character.Toys[itemID] then
							knownByGUID[guid] = character;
						end
					end
				end
			end

			-- For the current character, count how many of the thing they own.
			local currentCharacter = knownByGUID[app.GUID];
			if currentCharacter then
				local text = currentCharacter.text or "???";
				local count = GetItemCount(itemID, true);
				if count and count > 1 then
					text = text .. " (x" .. count .. ")";
				end
				knownByGUID[app.GUID] = setmetatable({ text = text }, { __index = currentCharacter });
			end

			-- Convert the GUID dictionary to the knownBy list.
			for guid,character in pairs(knownByGUID) do
				knownBy[#knownBy+1] = character
			end

			-- All of this can be stored together.
			BuildKnownByInfoForKind(tooltipInfo, L.OWNED_BY);
		end
	end
end
--- A Classic profession entry retaining its character, current rank and maximum rank.
---@class ATTTooltipProfessionRank
---@field [1] ATTTooltipCharacter # Character that owns this profession.
---@field [2] number # Current saved profession rank, used for descending sort order.
---@field [3] number # Maximum saved profession rank, displayed beside the current rank.

--- Adds known-character entries and Classic profession ranks to the tooltip.
---@param t ATTInformationType? # Information type descriptor (unused).
---@param reference ATTKnownByReference # Collection, spell, and cache fields used to find known characters.
---@param tooltipInfo ATTTooltipLine[] # Mutable array receiving appended tooltip lines.
local function ProcessForKnownBy(t, reference, tooltipInfo)
	-- This is to show which characters have this profession.
	local id = reference.knownByID or reference.spellID
	if id then
		if reference.key == "professionID" and app.IsClassic then	-- Apparently Retail doesn't use ActiveSkills
			for _,character in pairs(ATTCharacterData) do
				if character.ActiveSkills and not character.ignored then
					local skills = character.ActiveSkills[id];
					if skills then knownBy[#knownBy+1] = { character, skills[1], skills[2] } end
				end
			end
			if #knownBy > 0 then
				app.Sort(knownBy,
					--- Order Classic profession entries by their saved current rank.
					---@param a ATTTooltipProfessionRank # First character, current rank and maximum rank.
					---@param b ATTTooltipProfessionRank # Second character, current rank and maximum rank.
					---@return boolean precedes # Whether the first rank is higher.
					function(a, b)
					return a[2] > b[2];
				end);
				tooltipInfo[#tooltipInfo+1] = {
					left = L.KNOWN_BY:format(""),
					color = app.Colors.TooltipDescription,
				}
				local realmName, normalizedRealmName = GetRealmName(), GetNormalizedRealmName();
				for i,data in ipairs(knownBy) do
					local character = data[1];
					tooltipInfo[#tooltipInfo+1] = {
						---@diagnostic disable-next-line: undefined-field
						left = "  " .. GetCharacterDisplayName(character, realmName, normalizedRealmName),
						right = data[2] .. " / " .. data[3],
					}
				end
				wipearray(knownBy);
				return;
			end
		end

		-- If the Thing is not ignored, then show which characters know this Thing/Spell
		if not KnownByIgnoredTypes[reference.__type] or reference.perCharacter then
			local cacheName = reference.CACHE
			local knownByCache
			for guid,character in pairs(ATTCharacterData) do
				knownByCache = character[cacheName] or character.Spells
				if not character.ignored and knownByCache and knownByCache[id] then
					knownBy[#knownBy+1] = character
				end
			end
			BuildKnownByInfoForKind(tooltipInfo, L.KNOWN_BY);
		end
	end
end

--- Recipe metadata and inherited character restrictions used to check learning eligibility.
---@class ATTRecipeEligibilityReference
---@field recipeID integer? # Recipe spell ID identifying an actual recipe.
---@field knownByID integer? # Alternate recipe ID on a linked object.
---@field spellID integer? # Spell ID used to find the linked recipe.
---@field skillID integer? # Required profession, expansion skill line or specialization ID.
---@field requireSkill integer? # Required skill ID inherited from a parent when absent on the recipe.
---@field learnedAt number? # Minimum skill rank; defaults to one.
---@field r integer? # Required faction ID; zero means unrestricted.
---@field c integer[]? # Permitted class IDs inherited from recipe parents.
---@field races integer[]? # Permitted race IDs inherited from recipe parents.
---@field parent ATTRecipeEligibilityReference? # Display parent providing inherited requirements.
---@field sourceParent ATTRecipeEligibilityReference? # Original source parent taking precedence over display parents.

--- Append characters eligible to learn a recipe using saved ranks and character restrictions.
---@param t ATTInformationType? # Information type descriptor (unused).
---@param reference ATTRecipeEligibilityReference # Recipe or linked object whose requirements are checked.
---@param tooltipInfo ATTTooltipLine[] # Tooltip rows receiving eligible character names.
---@return nil
local function ProcessForUsefulFor(t, reference, tooltipInfo)
	-- Only actual recipes can be useful to a character; arbitrary item/spell IDs are not recipes.
	local recipe, recipeID = reference, reference.recipeID;
	if not recipeID then
		local id = reference.knownByID or reference.spellID;
		if not id then return; end
		recipe = app.SearchForObject("recipeID", id, "key");
		if not recipe then return; end
		recipeID = recipe.recipeID;
	end
	if not recipeID then return; end
	local skillID = reference.skillID or reference.requireSkill or recipe.skillID or GetRelativeValue(recipe, "requireSkill");
	if not skillID then return; end
	local learnedAt = reference.learnedAt or GetRelativeValue(recipe, "learnedAt") or 1;
	local skillDB = app.SkillDB;
	local specializationSpell = skillDB.SpecializationSpells[skillID];
	local baseSkillID = skillDB.SpellToSkill[specializationSpell or 0] or skillDB.Conversion[skillID] or skillID;
	local rankSkillID = skillID;
	if app.IsRetail or app.IsForever then
		-- Retail skill levels belong to a particular expansion, not the base profession.
		local professionInfo = GetProfessionInfoByRecipeID(recipeID);
		if professionInfo and professionInfo.professionID and professionInfo.professionID > 0 then
			rankSkillID = professionInfo.professionID;
		elseif not app.IsForever and (not skillDB.Conversion[skillID] or skillDB.Conversion[skillID] == skillID) then
			-- A base profession rank cannot identify which Retail expansion a recipe belongs to.
			return;
		end
	end
	local professionSpellID = skillDB.SkillToSpell[skillID] or skillDB.SkillToSpell[baseSkillID];
	local faction = GetRelativeValue(recipe, "r");
	local classes = GetRelativeValue(recipe, "c");
	local races = GetRelativeValue(recipe, "races");
	for _,character in pairs(ATTCharacterData) do
		if not character.ignored
			and not (character.Spells and character.Spells[recipeID])
			and (not faction or faction == 0 or character.factionID == faction)
			and (not classes or app.contains(classes, character.classID))
			and (not races or app.contains(races, character.raceID)) then
			local rank;
			if app.IsRetail or app.IsForever then
				local professions = character.Professions;
				if professions and professions[baseSkillID] and (not specializationSpell or professions[skillID]) then
					rank = character.ProfessionRanks and character.ProfessionRanks[rankSkillID];
				end
			else
				local skills = professionSpellID and character.ActiveSkills and character.ActiveSkills[professionSpellID];
				rank = skills and skills[1];
			end
			-- Missing cached rank data must not imply that a character can learn the recipe.
			if type(rank) == "number" and rank > 0 and rank >= learnedAt then
				knownBy[#knownBy+1] = character
			end
		end
	end
	BuildKnownByInfoForKind(tooltipInfo, L.USEFUL_FOR);
end

-- Specialization Requirements
local GetNumSpecializations, GetSpecializationInfoByID
	= GetNumSpecializations, GetSpecializationInfoByID
local GetSpecializationInfo = app.WOWAPI.GetSpecializationInfo;
-- Filters a specs table to only those which the current Character class can choose
local function FilterSpecs(specs)
	if specs and #specs > 0 then
		local name, class, _;
		for i=#specs,1,-1 do
			_, name, _, _, _, class = GetSpecializationInfoByID(specs[i]);
			if class ~= app.Class or not name or name == "" then
				tremove(specs, i);
			end
		end
		app.Sort(specs, app.SortDefaults.Values);
	end
end
local GetFixedItemSpecInfo = GetSpecializationInfo and function(itemID)
	if itemID then
		local specs = GetItemSpecInfo(itemID);
		if not specs or #specs < 1 then
			specs = {};
			-- Starting with Legion items, the API seems to return no spec information when the item is in fact lootable by ANY spec
			local _, _, _, _, _, _, _, _, itemEquipLoc, _, _, itemClassID, _, _, expacID, _, _ = GetItemInfo(itemID);
			-- only Armor items
			if itemClassID and itemClassID == 4 then
				-- unable to distinguish between Trinkets usable by all specs (Font of Power) and Role-Specific trinkets which do not apply to any Role of the current Character
				if expacID >= 6 and (itemEquipLoc == "INVTYPE_NECK" or itemEquipLoc == "INVTYPE_FINGER") then
					local numSpecializations = GetNumSpecializations();
					if numSpecializations and numSpecializations > 0 then
						for i=1,numSpecializations,1 do
							local specID = GetSpecializationInfo(i);
							specs[#specs+1] = specID
						end
					end
				end
			end
			app.Sort(specs, app.SortDefaults.Values);
		else
			FilterSpecs(specs);
		end
		if #specs > 0 then
			return specs;
		end
	end
end or function(itemID)
	if itemID then
		local specs = GetItemSpecInfo(itemID);
		if specs then
			FilterSpecs(specs);
		else
			return;
		end
		if #specs > 0 then
			return specs;
		end
	end
end
app.GetFixedItemSpecInfo = GetFixedItemSpecInfo
-- Returns a string containing the spec icons, followed by their respective names if desired
local function GetSpecsString(specs, includeNames, trim)
	local icons, name, icon, _ = {}, nil, nil, nil;
	if includeNames then
		for i=#specs,1,-1 do
			_, name, _, icon, _, _ = GetSpecializationInfoByID(specs[i]);
			icons[i * 4 - 3] = "  |T";
			icons[i * 4 - 2] = icon;
			icons[i * 4 - 1] = ":0|t ";
			icons[i * 4] = name;
		end
	else
		for i=#specs,1,-1 do
			_, _, _, icon, _, _ = GetSpecializationInfoByID(specs[i]);
			icons[i * 3 - 2] = "|T";
			icons[i * 3 - 1] = icon;
			icons[i * 3] = ":0|t ";
		end
	end
	if trim then
		return app.TableConcat(icons):match('^%s*(.*%S)');
	end
	return app.TableConcat(icons);
end
app.GetSpecsString = GetSpecsString

-- Cost Helper Functions
local function formatNumericWithCommas(amount)
	local k
	while true do
		amount, k = tostring(amount):gsub("^(-?%d+)(%d%d%d)", '%1,%2')
		if k == 0 then
			break
		end
	end
	return amount
end
app.formatNumericWithCommas = formatNumericWithCommas
local function GetMoneyString(amount)
	if amount > 0 then
		local formatted
		local gold, silver, copper = math_floor(amount / 100 / 100), math_floor((amount / 100) % 100),
			math_floor(amount % 100)
		if gold > 0 then
			formatted = formatNumericWithCommas(gold) .. "|T237618:0|t"
		end
		if silver > 0 then
			formatted = (formatted or "") .. silver .. "|T237620:0|t"
		end
		if copper > 0 then
			formatted = (formatted or "") .. copper .. "|T237617:0|t"
		end
		return formatted
	end
	return amount
end
local CostCurrencyCache = setmetatable({}, {
	__index = function(t, id)
		local o = app.CreateCurrencyClass(id);
		t[id] = o;
		return o;
	end
});
local CostItemCache = setmetatable({}, {
	__index = function(t, id)
		local o = app.CreateItem(id);
		t[id] = o;
		return o;
	end
});

-- The post processor uses a dynamic list to append additional entries as needed.
local AppendedInformationTextEntries = {};
local PostProcessor = CreateInformationType("__postprocessor", {
	priority = 99999999,
	Process = function(t, reference, tooltipInfo)
		if #AppendedInformationTextEntries > 0 then
			for i,entry in ipairs(AppendedInformationTextEntries) do
				tooltipInfo[#tooltipInfo+1] = entry
			end
			wipearray(AppendedInformationTextEntries);
		end
	end,
});
local function AppendInformationTextEntry(entry)
	-- You should call this from within the Process function of an information text object.
	AppendedInformationTextEntries[#AppendedInformationTextEntries+1] = entry
end
settings.AppendInformationTextEntry = AppendInformationTextEntry;
local AccountWideIcon = app.GameBuildVersion >= 110005 and "|T6124644:0:0:0:0:64:64:4:60:4:60|t " or "|T413589:0:0:0:0:64:64:4:60:4:60|t "

-- Appends the coordinates to the tooltip, with the ones on the current map listed first.
-- Returns true if any were appended. The icon, if any, is shown in front of every line.
local function AppendCoordinates(tooltipInfo, label, maxcoords, sources, icon, isExploration)
	local here, elsewhere, found = {}, {}, {};
	local currentMapID = app.CurrentMapID;
	local showMapID = app.Settings:GetTooltipSetting("mapID");
	for _,coords in ipairs(sources) do
		for mapID,coordsForMap in pairs(coords) do
			for _,coord in ipairs(coordsForMap) do
				local str = GetCoordString(coord[1], coord[2]);
				local hash = mapID .. ":" .. str;
				if not found[hash] then
					found[hash] = true;
					-- an exploration area doesn't need its own name repeated
					local area = not isExploration and app.GetNearestExplorationName(mapID, coord[1], coord[2]);
					if area then str = str .. " (" .. area .. ")"; end
					if mapID == currentMapID then
						here[#here+1] = str;
					else
						local mapName = app.GetMapName(mapID);
						if showMapID then mapName = mapName .. " (" .. mapID .. ")"; end
						elsewhere[#elsewhere+1] = mapName .. ": " .. str;
					end
				end
			end
		end
	end
	for _,str in ipairs(elsewhere) do
		here[#here+1] = str;
	end

	-- Force white string entries.
	local count = #here;
	for i=1,math_min(maxcoords, count) do
		tooltipInfo[#tooltipInfo+1] = {
			left = i == 1 and label or nil,
			right = icon and ("|T" .. icon .. ":0|t " .. here[i]) or here[i],
			r = 1, g = 1, b = 1
		}
	end
	local remainingCoords = count - maxcoords;
	if remainingCoords > 0 then
		tooltipInfo[#tooltipInfo+1] = {
			right = (L.AND_MORE):format(remainingCoords),
			r = 1, g = 1, b = 1
		}
	end
	return count > 0;
end
-- Returns the closest coordinates on each place the item is sourced (e.g. the object a book is looted from).
-- This matches what plotting waypoints does for quests started by an item.
local function GetItemSourceCoords(itemID, reference)
	local sources = {};
	for _,o in ipairs(app.SearchForObject("itemID", itemID, "field", true)) do
		local source = o;
		while source do
			local coords = source.coords;
			if coords then
				-- ignore the quest's own coordinates
				if coords ~= reference.coords then
					sources[#sources+1] = coords;
				end
				break;
			end
			source = source.sourceParent or source.parent;
		end
	end
	return sources;
end

-- All of the Default Information Types.
local InformationTypes = {
	-- Progress Fields (top most)
	CreateInformationType("Progress", { text = L.SOCIAL_PROGRESS, priority = 1, HideCheckBox = true,
		Process = function(t, reference, tooltipInfo)
			local summaryText = app.GetProgressTextForTooltip(reference);
			if summaryText then
				tooltipInfo[#tooltipInfo+1] = { summaryText = summaryText }
				--[[
				-- I don't remember what the original conditions for showing this were.
				-- For now just disable it.
				if reference.total and reference.total >= 2 then
					-- if collecting this reference type, then show Collection State
					if reference.collectible then
						tooltipInfo[#tooltipInfo+1] = {
							left = L.COLLECTION_PROGRESS,
							right = app.GetCollectionText(reference.collected or reference.saved),
						}
					-- if completion/tracking is available, show Completion State
					elseif reference.trackable then
						tooltipInfo[#tooltipInfo+1] = {
							left = L.TRACKING_PROGRESS,
							right = app.GetCompletionText(reference.saved),
						}
					end
				end
				]]--
			end
		end,
	}),
	CreateInformationType("SocialProgress", { text = L.SOCIAL_PROGRESS, priority = 1, IsStandaloneProperty = false }),

	CreateInformationType("title", {
		text = "Title",
		priority = 1.01,
		HideCheckBox = true,
		ForceActive = true,
		Process = function(t, reference, tooltipInfo)
			local title = reference.title;
			if title then
				local left, right = app.DESCRIPTION_SEPARATOR:split(title);
				if right then
					tooltipInfo[#tooltipInfo + 1] = {
						left = left,
						right = right,
						r = 1, g = 1, b = 1
					};
				else
					tooltipInfo[#tooltipInfo + 1] = {
						left = title,
						r = 1, g = 1, b = 1
					};
				end
			end
		end,
	}),

	-- Contextual fields
	CreateInformationType("parent", { text = L.PARENT, priority = 1.1, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			if not reference.itemID then
				local parent = reference.parent or reference.sourceParent;
				if parent then
					-- Only show this for 2 depth hierarchies and above.
					local grandparent = parent.parent or parent.sourceParent;
					if grandparent then
						local ptext, gptext =
							IsRetrievingConversionMethod(parent.text, reference),
							IsRetrievingConversionMethod(grandparent.text, reference)
						tooltipInfo[#tooltipInfo+1] = {
							left = gptext,
							right = ptext
						}
					end
				end
			end
		end,
	}),
	CreateInformationType("guid", { text = L.GUID, priority = 2 }),
	CreateInformationType("lvl", { text = LEVEL, priority = 2, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local lvl = reference.lvl;-- or GetRelativeValue(reference, "lvl");	-- TODO: Investigate if we want this.
			if lvl then
				local minlvl, maxlvl;
				if type(lvl) == "table" then
					minlvl = lvl[1] or 0;
					maxlvl = lvl[2] or 0;
				else
					minlvl = lvl;
				end
				-- i suppose a maxlvl of 1 might exist?
				if maxlvl and maxlvl > 0 then
					tooltipInfo[#tooltipInfo+1] = {
						left = L.REQUIRES_LEVEL,
						right = tostring(minlvl) .. " to " .. tostring(maxlvl),
					}
				-- no point to show 'requires lvl 1'
				elseif minlvl and minlvl > 1 then
					tooltipInfo[#tooltipInfo+1] = {
						left = L.REQUIRES_LEVEL,
						right = tostring(minlvl),
					}
				end
			end
		end,
	}),
	CreateInformationType("petBattleLvl", { text = LEVEL .. " (" .. L.PET_BATTLES .. ")", priority = 2.01, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local petBattleLvl = reference.petBattleLvl;
			if petBattleLvl then
				tooltipInfo[#tooltipInfo+1] = {
					left = LEVEL .. " (" .. L.PET_BATTLES .. ")",
					right = tostring(petBattleLvl),
				}
			end
		end,
	}),

	-- Quest Fields
	CreateInformationType("qgs", { text = L.QUEST_GIVERS, priority = 2.05, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local label = L.QUEST_GIVER;

			-- Quests started by an item show the item as the giver first; their quest givers are where they get turned in.
			local qss = reference.qss;
			if qss then
				for _,itemID in ipairs(qss) do
					tooltipInfo[#tooltipInfo+1] = {
						left = label,
						right = ConversionMethods.qs(itemID, reference),
					}
					label = nil;
				end
			end

			local qgs = reference.qgs;
			if qgs then
				for _,creatureID in ipairs(qgs) do
					tooltipInfo[#tooltipInfo+1] = {
						left = label,
						right = ConversionMethods.creatureName(creatureID, reference),
					}
					label = nil;
				end
			end
		end,
	}),
	CreateInformationType("qis", { text = L.QUEST_ITEMS, priority = 2.06, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local qis = reference.qis
			if qis then
				for i=1,#qis do
					tooltipInfo[#tooltipInfo+1] = {
						left = (i == 1 and L.QUEST_ITEMS),
						right = ConversionMethods.itemNameAndIcon(qis[i], reference),
					}
				end
			end
		end,
	}),
	CreateInformationType("coords", { text = L.COORDINATES, priority = 2.1, maxcoords = 10, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local label = t.text;

			-- Quests started by an item show where that item is obtained first, marked with the item's icon.
			local qss = reference.qss;
			if qss then
				for _,itemID in ipairs(qss) do
					if AppendCoordinates(tooltipInfo, label, t.maxcoords, GetItemSourceCoords(itemID, reference), GetItemIcon(itemID)) then
						label = nil;
					end
				end
			end

			local coords = reference.coords;
			if coords then
				AppendCoordinates(tooltipInfo, label, t.maxcoords, { coords }, nil, reference.explorationID);
			end
		end,
	}),
	CreateInformationType("playerCoord", { text = L.PLAYER_COORDINATES, priority = 2.1, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local playerCoord = reference.playerCoord;
			if playerCoord then
				tooltipInfo[#tooltipInfo+1] = {
					left = t.text,
					right = GetCoordString(playerCoord[1], playerCoord[2]),
					r = 1, g = 1, b = 1
				}
			end
		end,
	}),

	-- Description fields
	CreateInformationType("lore", { text = L.LORE, priority = 2.4,
		Process = function(t, reference, tooltipInfo)
			local lore = reference.lore;
			if lore then
				tooltipInfo[#tooltipInfo+1] = {
					left = lore,
					color = app.Colors.TooltipLore,
					wrap = true,
				}
			end
		end,
	}),
	CreateInformationType("description", { text = L.DESCRIPTIONS, priority = 2.5,
		Process = function(t, reference, tooltipInfo)
			local description = (app.ActiveRowReference or reference).description
			local sharedDescription = (not app.GetRelativeField(reference, "sourceIgnored", true) and GetRelativeValue(reference, "sharedDescription"))
				-- duplicated search results lose their parent references in order to prevent issues in filtering/tooltips
				-- so also check the active row reference for accuracy if the tooltip is in context of a row
				or (not app.GetRelativeField(app.ActiveRowReference, "sourceIgnored", true) and GetRelativeValue(app.ActiveRowReference, "sharedDescription"))
			if description then
				if sharedDescription then
					tooltipInfo[#tooltipInfo+1] = {
						left = description.."\n"..sharedDescription,
						color = app.Colors.TooltipDescription,
						wrap = true,
					}
				else
					tooltipInfo[#tooltipInfo+1] = {
						left = description,
						color = app.Colors.TooltipDescription,
						wrap = true,
					}
				end
			elseif sharedDescription then
				tooltipInfo[#tooltipInfo+1] = {
					left = sharedDescription,
					color = app.Colors.TooltipDescription,
					wrap = true,
				}
			end
		end,
	}),
	CreateInformationType("maps", {
		text = L.MAPS,
		priority = 2.6,
		ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local maps = reference.maps or reference.maps_disp
			if not maps or #maps == 0 then
				if reference.coords then
					maps = {}
					for mapID,_ in pairs(reference.coords) do
						maps[#maps + 1] = mapID;
					end
				end
			end
			if maps and #maps > 0 then
				local mapNames,uniques,name = {},{},nil;
				local rootMapID = reference.mapID
				local myRealMapID = app.RealMapID
				local onMyMap = myRealMapID and rootMapID == myRealMapID
				if rootMapID then uniques[app.GetMapName(rootMapID) or rootMapID] = true; end
				for i,mapID in ipairs(maps) do
					onMyMap = onMyMap or mapID == myRealMapID
					name = app.GetMapName(mapID);
					if name and not uniques[name] then
						uniques[name] = true;
						mapNames[#mapNames+1] = name
					end
				end
				if #mapNames > 1 or (not onMyMap and #mapNames > 0) then
					-- If there's a description and it is visible, add some visual space.
					local description = reference.description;
					if description and app.Settings:GetTooltipSetting("description") then
						tooltipInfo[#tooltipInfo+1] = {
							left = " ",
							color = app.Colors.TooltipDescription,
							wrap = true,
						}
					end
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text .. ": " .. app.TableConcat(mapNames, nil, nil, ", "),
						color = app.Colors.TooltipDescription,
						wrap = true,
					}
				end
			end
		end,
	}),
	CreateInformationType("pb", {
		priority = 2.7,
		isRecursive = true,
		text = L.PET_BATTLES,
		Process = function(t, reference, tooltipInfo)
			if t.GetValue(t, reference) then
				tooltipInfo[#tooltipInfo+1] = {
					left = L.REQUIRES_PETBATTLES,
					wrap = true,
				}
			end
		end,
	});
	CreateInformationType("pvp", {
		priority = 2.7,
		isRecursive = true,
		text = PVP,
		Process = function(t, reference, tooltipInfo)
			if t.GetValue(t, reference) then
				tooltipInfo[#tooltipInfo+1] = {
					left = L.REQUIRES_PVP,
					wrap = true,
				}
			end
		end,
	});
	CreateInformationType("sr", {
		minBuild = 100000,
		priority = 2.7,
		isRecursive = true,
		text = L.SHOW_SKYRIDING_CHECKBOX,
		Process = function(t, reference, tooltipInfo)
			if t.GetValue(t, reference) then
				tooltipInfo[#tooltipInfo+1] = {
					left = L.REQUIRES_SKYRIDING,
					wrap = true,
				}
			end
		end,
	});
	CreateInformationType("customCollect", {
		text = "Custom Collect Requirements",
		HideCheckBox = true,
		ForceActive = true,
		priority = 2.7,
		Process = function(t, reference, tooltipInfo)
			-- Show info about if this Thing cannot be collected due to a custom collectibility
			-- restriction on the Thing which this character does not meet
			local customCollect = reference.customCollect
			if customCollect then
				local customCollectEx, c
				local requires = L.REQUIRES;
				for i=1,#customCollect do
					c = customCollect[i]
					customCollectEx = L.CUSTOM_COLLECTS_REASONS[c];
					local icon_color_str = customCollectEx.icon.." |c"..customCollectEx.color..(customCollectEx.text or "[MISSING_LOCALE_KEY]");
					if not app.CurrentCharacter.CustomCollects[c] then
						tooltipInfo[#tooltipInfo + 1] = {
							left = Colorize(requires, app.Colors.LockedWarning) .. "  " .. icon_color_str,
							right = customCollectEx.desc or "",
						}
					else
						tooltipInfo[#tooltipInfo + 1] = {
							left = Colorize(requires, app.Colors.Time) .. "  " .. icon_color_str,
							right = customCollectEx.desc or "",
						}
					end
				end
			end
		end,
	}),
	CreateInformationType("u", {
		priority = 2.7,
		isRecursive = true,
		text = L.AVAILABILITY,
		Process = function(t, reference, tooltipInfo)
			local u = t.GetValue(t, reference);
			if u then
				local phase = L.PHASES[u];
				if phase then
					local buildVersion = phase.buildVersion;
					if not buildVersion or app.GameBuildVersion < buildVersion or app.MODE_DEBUG then
						tooltipInfo[#tooltipInfo+1] = {
							left = phase.description,
							wrap = true,
						}
					end
				end
			end
		end,
	});
	CreateInformationType("phase", {
		priority = 2.75,
		isRecursive = true,
		text = L.PHASES_PAGE or "Phases",
		Process = function(t, reference, tooltipInfo)
			local phaseID = t.GetValue(t, reference);
			if phaseID then
				local phase = L.PHASES[phaseID];
				if phase then
					local buildVersion = phase.buildVersion;
					if not buildVersion or app.GameBuildVersion < buildVersion or app.MODE_DEBUG then
						tooltipInfo[#tooltipInfo+1] = {
							left = phase.description,
							wrap = true,
						}
					end
				end
			end
		end,
	});
	CreateInformationType("sym", {
		priority = 2.8,
		text = L.SYMLINK,
		ForceActive = true,
		ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			if reference.skipFill then
				tooltipInfo[#tooltipInfo+1] = {
					left = L.SYM_ROW_SKIP_DESC,
					r = 0.8, g = 0.8, b = 1,
					wrap = true,
				}
			end
			if reference.sym then
				tooltipInfo[#tooltipInfo+1] = {
					left = L.SYM_ROW_INFORMATION,
					r = 0.8, g = 0.8, b = 1,
					wrap = true,
				}
			end
		end,
	});

	-- Regular fields (sorted by priority for clarity of how it will appear in the tooltip)
	CreateInformationType("awp", { text = L.ADDED_WITH_PATCH, isRecursive = true, priority = 3,
		Process = (app.IsRetail or app.IsForever) and ProcessInformationType or function(t, reference, tooltipInfo)
			local awp = t.GetValue(t, reference);
			if awp then
				if awp > app.GameBuildVersion then
					tooltipInfo[#tooltipInfo+1] = { left = Colorize(L.READDED_WITH_PATCH_CLASSIC_FORMAT:format(GetPatchString(awp)), app.Colors.AddedWithPatch)}
				else
					tooltipInfo[#tooltipInfo+1] = { left = t.text, right = Colorize(GetPatchString(awp), app.Colors.AddedWithPatch)}
				end
			end
		end,
	}),
	CreateInformationType("rwp", { text = L.REMOVED_WITH_PATCH, isRecursive = true, priority = 3,
		-- CRIEVE NOTE: Recursive is actually not true, some items get new sources later. The distinction for pre-Cata being non-recursive might be necessary, but since we're overriding the process function it should be fine this way.
		Process = (app.IsRetail or app.IsForever) and ProcessInformationType or function(t, reference, tooltipInfo)
			local rwp = t.GetValue(t, reference);
			if rwp then
				if app.GameBuildVersion < rwp then
					tooltipInfo[#tooltipInfo+1] = { left = Colorize(L.REMOVED_WITH_PATCH_CLASSIC_FORMAT:format(GetPatchString(rwp)), app.Colors.RemovedWithPatch)}
				else
					tooltipInfo[#tooltipInfo+1] = { left = t.text, right = Colorize(GetPatchString(rwp), app.Colors.RemovedWithPatch)}
				end
			end
		end,
	}),
	CreateInformationType("filterID", { text = L.FILTER_ID, priority = 4,
		Process = function(t, reference, tooltipInfo)
			local f = reference.f
			if f then
				local locName = ConversionMethods.filterID(reference.loc, reference)
				if locName then
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text,
						right = ConversionMethods.filterID(f, reference) .. " / " .. locName,
					}
				else
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text,
						right = ConversionMethods.filterID(f, reference),
					}
				end
			end
		end,
	}),
	CreateInformationType("itemString", { text = L.ITEM_STRING, priority = 4 }),
	CreateInformationType("itemID", { text = L.ITEM_ID, priority = 5 }),
	CreateInformationType("sourceID", { text = L.SOURCE_ID, priority = 5 }),
	CreateInformationType("bonusID", { text = L.BONUS_ID, priority = 6 }),
	CreateInformationType("modID", { text = L.MOD_ID, priority = 6 }),
	CreateInformationType("artID", { text = L.ART_ID, priority = 7 }),
	CreateInformationType("campsiteID", { minBuild = 110100, text = L.CAMPSITE_ID, priority = 7 }),
	CreateInformationType("decorID", { minBuild = 110207, text = L.DECOR_ID, priority = 7 }),
	CreateInformationType("professionnodeID", { minBuild = 100000, text = L.PROFESSION_NODE_ID, priority = 7 }),
	CreateInformationType("iconPath", { text = L.ICON_PATH, ShouldDisplayInExternalTooltips = false, priority = 7 }),
	CreateInformationType("visualID", { text = L.VISUAL_ID, priority = 7 }),

	CreateInformationType("achievementID", { text = L.ACHIEVEMENT_ID, priority = 8,
		GetValue = (app.GameBuildVersion >= 30000 or app.IsForever) and GetValueForInformationType or function(t, reference)
			local value = GetValueForInformationType(t, reference);
			if value then
				if reference.sourceQuests then
					AppendInformationTextEntry({
						left = L.ACHIEVEMENT_PRE_WRATH_SOURCE_QUEST_INFO,
						wrap = true,
						r = 0.4,
						g = 0.8,
						b = 1,
					});
				end
				return value;
			end
		end
	}),

	CreateInformationType("questID", { text = L.QUEST_ID, priority = 8,
		Process = function(t, reference, tooltipInfo)
			local questID = reference.questID
			if not questID then return end

			local account = app.AccountWideQuestsDB[questID]
			tooltipInfo[#tooltipInfo+1] = {
				left = L.QUEST_ID,
				right = reference.questID.." "..(account and AccountWideIcon or "")..app.GetCompletionIcon(app.IsQuestFlaggedCompleted(questID)),
			}
		end
	}),
	CreateInformationType("factionID", { text = L.FACTION_ID, priority = 9 }),

	CreateInformationType("achievementCategoryID", { text = L.ACHIEVEMENT_CATEGORY_ID }),
	CreateInformationType("azeriteessenceID", { minBuild = 80200, text = L.AZERITE_ESSENCE_ID }),
	CreateInformationType("conduitID", { minBuild = 90000, text = L.CONDUIT_ID }),
	CreateInformationType("creatureID", { text = L.CREATURE_ID }),
	CreateInformationType("crs", { text = L.CREATURES_LIST, ShouldDisplayInExternalTooltips = false,
		limit = 25,
		Process = function(t, reference, tooltipInfo)
			local crs = reference.crs;
			if crs then
				-- extreme amounts of creatures tagged, then only list a summary of how many...
				if #crs > t.limit then
					tooltipInfo[#tooltipInfo+1] = {
						left = CREATURE,
						right = L.CREATURES_COUNT:format(#crs),
					}
				else
					for i,creatureID in ipairs(crs) do
						tooltipInfo[#tooltipInfo+1] = {
							left = (i == 1 and CREATURE),
							right = ConversionMethods.creatureName(creatureID, reference),
						}
					end
				end
			end
		end,
	}),
	CreateInformationType("providers", { text = L.PROVIDERS, ShouldDisplayInExternalTooltips = false,
		limit = 25,
		Process = function(t, reference, tooltipInfo)
			local providers = t.GetValue(t, reference);
			if providers then
				local limit = t.limit
				for i,provider in ipairs(providers) do
					tooltipInfo[#tooltipInfo+1] = {
						left = (i == 1 and L.PROVIDERS),
						right = ConversionMethods.provider(provider, reference),
					}
					limit = limit - 1
					if limit <= 0 then
						tooltipInfo[#tooltipInfo+1] = {
							right =  LFG_LIST_AND_MORE:format(#providers - limit),
						}
						break
					end
				end
			end
		end,
	}),
	CreateInformationType("attunement", { text = L.ATTUNEMENTS,
		-- attunement = { { "i", itemID }, { "q", questID } }: what grants entry to this group (a key, a quest...)
		-- Unlike 'cost', these are requirements only, so they never count or fill as costs.
		Process = function(t, reference, tooltipInfo)
			local attunements = reference.attunement
			if not attunements then return end
			local a, attType, attID, text, done
			for i=1,#attunements do
				a = attunements[i]
				attType, attID = a[1], a[2] or 0
				if attType == "i" then
					text = ConversionMethods.itemNameAndIcon(attID, reference)
					done = GetItemCount(attID, true) > 0
				elseif attType == "q" then
					local quest = app.SearchForObject("questID", attID, "field") or app.CreateQuest(attID)
					text = IsRetrievingConversionMethod(quest and quest.text, reference)
					if app.Settings:GetTooltipSetting("questID") then
						text = text .. " (" .. attID .. ")"
					end
					done = app.IsQuestFlaggedCompleted(attID)
				else
					text, done = UNKNOWN, nil
				end
				tooltipInfo[#tooltipInfo+1] = {
					left = (i == 1 and L.ATTUNEMENTS),
					right = text .. " " .. app.GetCompletionIcon(done),
				}
			end
		end,
	}),
	CreateInformationType("criteriaID", { text = L.CRITERIA_ID }),
	CreateInformationType("currencyID", { text = L.CURRENCY_ID }),
	CreateInformationType("difficultyID", { text = L.DIFFICULTY_ID }),
	CreateInformationType("displayID", { text = L.DISPLAY_ID }),
	CreateInformationType("encounterID", { text = L.ENCOUNTER_ID }),
	CreateInformationType("expansionID", { minBuild = 20000, text = L.EXPANSION_ID }),
	CreateInformationType("explorationID", { text = L.EXPLORATION_ID }),
	CreateInformationType("e", { text = L.EVENT_ID }),
	CreateInformationType("flightpathID", { text = L.FLIGHT_PATH_ID }),
	CreateInformationType("followerID", { minBuild = 60000, text = L.FOLLOWER_ID }),
	CreateInformationType("headerID", { text = L.HEADER_ID }),
	CreateInformationType("illusionID", { minBuild = 70000, text = L.ILLUSION_ID }),
	CreateInformationType("instanceID", { text = L.INSTANCE_ID }),
	CreateInformationType("mapID", { text = L.MAP_ID }),
	CreateInformationType("objectID", { text = L.OBJECT_ID }),
	CreateInformationType("raceID", { text = L.RACE_ID }),
	CreateInformationType("runeforgepowerID", { minBuild = 90000, text = L.RUNEFORGE_POWER_ID }),
	CreateInformationType("savedInstanceID", { text = L.SAVED_INSTANCE_ID }),
	CreateInformationType("setID", { text = L.SET_ID }),
	CreateInformationType("speciesID", { text = L.SPECIES_ID }),
	CreateInformationType("spellID", { text = L.SPELL_ID }),
	CreateInformationType("spellName", { text = L.SPELL_NAME, IsStandaloneProperty = false }),	-- Included as a parameter for the spellID field.
	CreateInformationType("titleID", { text = L.TITLE_ID }),

	CreateInformationType("c", { text = L.CLASSES, priority = 8000, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local c = reference.c or reference.c_disp
			if c then
				local classes_tbl = {};
				for i,cl in ipairs(c) do
					local info = app.ClassInfoByID[cl];
					if info.isValid then classes_tbl[#classes_tbl + 1] = info.icontext; end
				end
				local str = app.TableConcat(classes_tbl, nil, nil, ", ")
				if #classes_tbl > 4 then
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text .. " " .. str,
						wrap = true,
					}
				else
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text,
						right = str,
					}
				end
			end
		end,
	}),
	CreateInformationType("r", { text = RACES, priority = 8000, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			local r = reference.r or reference.r_disp
			if r and r > 0 then
				local usecolors = app.Settings:GetTooltipSetting("UseMoreColors");
				if r == 2 then
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text,
						right = usecolors and Colorize(ITEM_REQ_ALLIANCE, app.Colors.Alliance) or ITEM_REQ_ALLIANCE
					}
				elseif r == 1 then
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text,
						right = usecolors and Colorize(ITEM_REQ_HORDE, app.Colors.Horde) or ITEM_REQ_HORDE
					}
				else
					tooltipInfo[#tooltipInfo+1] = {
						left = t.text,
						right = UNKNOWN
					}
				end
			else
				r = reference.races or reference.races_disp
				if r then
					local races_tbl = {}
					-- temp ref with .raceID of only a single race so we can simply use TryColorizeName
					local temp_ref, raceName = {}, nil
					local usecolors = app.Settings:GetTooltipSetting("UseMoreColors");
					for i,raceID in ipairs(r) do
						temp_ref.raceID = raceID
						raceName = app.GetRaceName(raceID);
						races_tbl[#races_tbl + 1] = usecolors and app.TryColorizeName(temp_ref, raceName) or raceName
					end
					local str = app.TableConcat(races_tbl, nil, nil, ", ")
					if #races_tbl > 4 then
						tooltipInfo[#tooltipInfo+1] = {
							left = t.text .. " " .. str,
							wrap = true,
						}
					else
						tooltipInfo[#tooltipInfo+1] = {
							left = t.text,
							right = str
						}
					end
				end
			end
		end,
	}),
	CreateInformationType("requireSkill", { text = TRADE_SKILLS, priority = 8000,
		Process = function(t, reference, tooltipInfo)
			local requireSkill, learnedAt = reference.skillID or reference.requireSkill, reference.learnedAt;
			if requireSkill then
				local professionName = ConversionMethods.professionName(requireSkill, reference);
				if learnedAt then professionName = professionName .. " (" .. learnedAt .. ")"; end
				tooltipInfo[#tooltipInfo+1] = {
					left = L.REQUIRES,
					right = professionName,
				}
			elseif learnedAt then
				tooltipInfo[#tooltipInfo+1] = {
					left = L.REQUIRES,
					right = tostring(learnedAt),
				}
			end
		end,
	}),

	-- We want these last, usually.
	CreateInformationType("b", { text = L.BINDING, priority = 9000, ShouldDisplayInExternalTooltips = false, }),
	CreateInformationType("iLvl", { text = L.ITEM_LEVEL, priority = 9000 }),
	CreateInformationType("__type", { text = L.OBJECT_TYPE, priority = 9001, ShouldDisplayInExternalTooltips = false, }),
	CreateInformationType("Cost", { text = L.COST, priority = 9002,
		Process = function(t, reference, tooltipInfo)
			if reference.cost then
				if type(reference.cost) == "table" then
					local _, name, icon
					for k,v in pairs(reference.cost) do
						_ = v[1];
						if _ == "g" then
							tooltipInfo[#tooltipInfo + 1] = {
								left = (k == 1 and t.text),
								right = GetMoneyString(v[2]),
							};
						else
							if _ == "i" then
								local item = CostItemCache[v[2]];
								name = item.text;
								icon = item.icon;
							elseif _ == "c" then
								local currency = CostCurrencyCache[v[2]];
								name = currency.text;
								icon = currency.icon;
							end
							if not name then
								reference.working = true;
								name = RETRIEVING_DATA;
							end
							name = (icon and ("|T" .. icon .. ":0|t") or "") .. name;
							_ = (v[3] or 1);
							if _ > 0 then
								name = _ .. "x  " .. name;
							end
							tooltipInfo[#tooltipInfo + 1] = {
								left = (k == 1 and t.text),
								right = name,
							};
						end
					end
				else
					tooltipInfo[#tooltipInfo + 1] = {
						left = t.text,
						right = GetMoneyString(reference.cost),
					};
				end
			end
		end,
	});

	-- Summary Information Types
	CreateInformationType("Repeatables", { text = L.REPEATABLES_LABEL, priority = 10999, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			if reference.isWorldQuest then tooltipInfo[#tooltipInfo+1] = { left = L.DURING_WQ_ONLY } end
			if reference.isDaily then tooltipInfo[#tooltipInfo+1] = { left = L.COMPLETED_DAILY }
			elseif reference.isWeekly then tooltipInfo[#tooltipInfo+1] = { left = L.COMPLETED_WEEKLY }
			elseif reference.isMonthly then tooltipInfo[#tooltipInfo+1] = { left = L.COMPLETED_MONTHLY }
			elseif reference.isYearly then tooltipInfo[#tooltipInfo+1] = { left = L.COMPLETED_YEARLY }
			elseif reference.repeatable then tooltipInfo[#tooltipInfo+1] = { left = L.COMPLETED_MULTIPLE } end
		end,
	}),
	CreateInformationType("CompletedBy", { text = L.COMPLETED_BY:format(""), priority = 11000, HideCheckBox = true, Process = ProcessForCompletedBy });
	CreateInformationType("KnownBy", { text = L.KNOWN_BY:format(""), priority = 11000, HideCheckBox = true, Process = ProcessForKnownBy });
	CreateInformationType("UsefulFor", { text = L.USEFUL_FOR:format(""), priority = 11000, HideCheckBox = true, Process = ProcessForUsefulFor });
	CreateInformationType("extraInfo", { text = "extraInfo", priority = 2.51, HideCheckBox = true, ForceActive = true,
		Process = function(t, reference, tooltipInfo)
			local itemID = reference.itemID
			if itemID then
				-- an item used for a faction which is repeatable
				if reference.factionID and reference.repeatable then
					local faction = app.LookupFactionData(reference.factionID)
					tooltipInfo[#tooltipInfo+1] = {
						left = L.ITEM_GIVES_REP .. faction.name.."'",
						wrap = true,
						color = app.Colors.TooltipDescription }
				end
				-- Holiday drop description
				if app.GameBuildVersion >= 100500 then	-- Dragonflight 10.0.5
					if itemID == 54537 or		-- Heart-Shaped Box [Love is in the Air]
						itemID == 117393 or		-- Keg-Shaped Treasure Chest [Brewfest]
						itemID == 117394 or		-- Satchel of Chilled Goods [Midsummer Fire Festival]
						-- itemID == 209024 or		-- Loot-Filled Pumpkin [Hallow's End] (Blizz is inconsistent, big mad.)
						itemID == 216874		-- Loot-Filled Basket [Noblegarden]
					then
						tinsert(tooltipInfo, 1, { left = L.HOLIDAY_DROP, wrap = true, color = app.Colors.TooltipDescription });
					end
				end
				-- TODO: maybe access 'SkipPurchases' directly via Module access to check
				-- all items/currencies which exclude filling in tooltips
				-- Mark of Honor
				-- (not when its purchases are in the tooltip after all: a search result built in the background)
				if itemID == 137642 and not reference.builtInBackground and not reference.isLoadingContents then
					if app.Settings:GetTooltipSetting("SummarizeThings") then
						tinsert(tooltipInfo, 1, { left = L.MARKS_OF_HONOR_DESC, color = app.Colors.SourceIgnored });
					end
				end
			end
			local currencyID = reference.currencyID
			if currencyID then
				-- Bronze [MoP Timerunning]
				if currencyID == 2778 and not reference.builtInBackground and not reference.isLoadingContents then
					if app.Settings:GetTooltipSetting("SummarizeThings") then
						tinsert(tooltipInfo, 1, { left = L.MOP_REMIX_BRONZE_DESC, color = app.Colors.SourceIgnored });
					end
				end
			end

			-- Description for Unobtainable Things
			if reference.u and (not reference.crs or reference.itemID or reference.sourceID) then
				-- specifically-tagged NYI groups which are under 'Unsorted' should show a slightly different message
				if reference.u == app.PhaseConstants.NEVER_IMPLEMENTED and app.GetRelativeValue(reference, "_missing") then
					tooltipInfo[#tooltipInfo+1] = { left = L.UNSORTED_DESC, wrap = true, color = app.Colors.ChatLinkError }
				else
					-- removed BoE seen with a non-generic BonusID, potentially a level-scaled drop made re-obtainable
					-- TODO: this is pretty out-dated, and should be revised for verbiage and qualification
					-- currently it shows on BoA items which come from removed sources
					-- if reference.u == app.PhaseConstants.REMOVED_FROM_GAME and not app.Modules.Filter.Filters.Bind(reference) and (reference.bonusID or 3524) ~= 3524 then
					-- 	tooltipInfo[#tooltipInfo+1] = { left = L.RECENTLY_MADE_OBTAINABLE }
					-- end
				end
			end

			-- Limited availability
			if reference.isLimited then
				tinsert(tooltipInfo, 1, { left = L.LIMITED_QUANTITY, wrap = false, color = app.Colors.TooltipDescription });
			end
		end,
	}),
	CreateInformationType("sourceIgnored", { text = "sourceIgnored", priority = 11001, HideCheckBox = true, ForceActive = true, ShouldDisplayInExternalTooltips = false,
		Process = function(t, reference, tooltipInfo)
			if reference.sourceIgnored then
				tooltipInfo[#tooltipInfo+1] = { left = L.DOES_NOT_CONTRIBUTE_TO_PROGRESS, wrap = true }
			end
		end,
	}),

	CreateInformationType("SpecializationRequirements", {
		priority = 9003,
		text = L.SPEC_CHECKBOX,
		Process = app.GameBuildVersion >= 50000 and function(t, reference, tooltipInfo)
			local specs = reference.specs;
			if not specs then
				local itemID = reference.itemID
				if itemID then
					specs = app.GetFixedItemSpecInfo(itemID);
				else
					return;
				end
			end

			-- specs is already filtered/sorted to only current class
			if specs and #specs > 0 then
				tooltipInfo[#tooltipInfo+1] = { right = app.GetSpecsString(specs, true, true) }
			elseif reference.sourceID then
				tooltipInfo[#tooltipInfo+1] = { right = L.NOT_AVAILABLE_IN_PL }
			end
		end or function(t, reference, tooltipInfo)
			local specs = reference.specs;
			if specs and #specs > 0 then
				tooltipInfo[#tooltipInfo+1] = { right = app.GetSpecsString(specs, true, true) }
			end
		end,
	}),

	-- We want this after most of the regular fields.
	CreateInformationType("OnTooltip", {
		priority = 10000,
		text = "OnTooltip",
		ForceActive = true,
		Process = function(t, reference, tooltipInfo)
			local OnTooltip = reference.OnTooltip;
			if OnTooltip then OnTooltip(reference, tooltipInfo); end
		end,
	}),
};
do
	-- Only displayed in NPC Tooltips that are alive and exist in the world.
	-- Forever and retail 12.1.7+ obfuscate the spawn time and layer in NPC GUIDs, so there these are Debug-only
	-- (shown while debugging, to check in game whether Blizzard ever reverts it).
	local obfuscated = app.SpawnGUIDsObfuscated;
	local function SpawnInfoType(key, text, priority)
		return CreateInformationType(key, {
			text = obfuscated and ("DEBUG: " .. text) or text,
			priority = priority,
			IsStandaloneProperty = false,
			SettingsGroup = obfuscated and "Debug" or nil,
			HideCheckBox = obfuscated and not app.Debugging or nil,
		});
	end
	tinsert(InformationTypes, SpawnInfoType("Alive", L.ALIVE, 0));
	tinsert(InformationTypes, SpawnInfoType("Spawned", L.SPAWNED, 0));
	tinsert(InformationTypes, SpawnInfoType("Layer", L.LAYER, 1));
end
if app.GameBuildVersion >= 70000 then
	tinsert(InformationTypes, CreateInformationType("artifactID", { text = L.ARTIFACT_ID }));
end
for i = #InformationTypes, 1, -1 do
	local minBuild = InformationTypes[i].minBuild;
	if minBuild and app.GameBuildVersion < minBuild then
		tremove(InformationTypes, i);
	end
end
settings.InformationTypes = InformationTypes;

--[[
-- CreateInformationType stub for use in external calls
app.Settings.CreateInformationType("UniqueInformationTypeName", {
	text = "VisibleInformationTypeText", -- only used if HideCheck = false / using default Process
	priority = 9999,	-- default 100
	HideCheckBox = true,	-- false default
	ForceActive = true,	-- false default
	ShouldDisplayInExternalTooltips = false, -- true default
	IsStandaloneProperty = false, -- true default
	SettingsGroup = "Details", -- group on the Information page (Locations, Requirements, Availability, Details, IDs, Debug); picked from the ID by default
	Process = function(t, reference, tooltipInfo)
	end,
})
]]

local ActiveInformationTypes, ActiveInformationTypesForExternalTooltips = {}, {};
local SortedInformationTypes, SortedInformationTypesByName, priorityA, priorityB = {}, {}, nil, nil;
local InformationCheckBoxes, InformationTypesInitialized = {}, false;
local function SortInformationTypesByLocalizedName(a,b)
	return a.textLower < b.textLower;
end
local function SortInformationTypesByPriority(a,b)
	priorityA = a.priority;
	priorityB = b.priority;
	if priorityA == priorityB then
		return a.textLower < b.textLower;
	else
		return priorityA < priorityB;
	end
end
local function RefreshActiveInformationTypes()
	wipearray(ActiveInformationTypesForExternalTooltips);
	wipearray(ActiveInformationTypes);

	for _,informationType in ipairs(SortedInformationTypes) do
		if settings:GetTooltipSetting(informationType.informationTypeID) or informationType.ForceActive then
			if informationType.IsStandaloneProperty then
				ActiveInformationTypes[#ActiveInformationTypes + 1] = informationType;
				if informationType.ShouldDisplayInExternalTooltips then
					ActiveInformationTypesForExternalTooltips[#ActiveInformationTypesForExternalTooltips + 1] = informationType;
				end
			end
		end
	end

	-- Insert the Post Processor
	ActiveInformationTypesForExternalTooltips[#ActiveInformationTypesForExternalTooltips + 1] = PostProcessor;
	ActiveInformationTypes[#ActiveInformationTypes + 1] = PostProcessor;
end
-- other settings can control what information is displayed without themselves being an information type
app.AddEventHandler("OnSettingsRefreshed", RefreshActiveInformationTypes)
local function SortInformationTypes()
	wipearray(SortedInformationTypes);
	wipearray(SortedInformationTypesByName);
	for i,informationType in ipairs(InformationTypes) do
		SortedInformationTypes[#SortedInformationTypes + 1] = informationType;
		if not (informationType.ForceActive or informationType.HideCheckBox) then
			SortedInformationTypesByName[#SortedInformationTypesByName + 1] = informationType;
		end
	end
	table.sort(SortedInformationTypes, SortInformationTypesByPriority);
	table.sort(SortedInformationTypesByName, SortInformationTypesByLocalizedName);
end

app.ProcessInformationTypes = function(tooltipInfo, reference)
	for _,informationType in ipairs(ActiveInformationTypes) do
		informationType:Process(reference, tooltipInfo);
	end
end
app.ProcessInformationTypesForExternalTooltips = function(tooltipInfo, reference)
	-- app.PrintDebug("PITFET",#tooltipInfo,app.ActiveRowReference and true)
	-- local workingChanged
	-- (while a recording runs: the Information Types which take long, by name)
	local Timing = app.Timing
	Timing = Timing and Timing.Enabled and Timing
	local started
	for _,informationType in ipairs(app.ActiveRowReference and ActiveInformationTypes or ActiveInformationTypesForExternalTooltips) do
		if Timing then started = debugprofilestop() end
		informationType:Process(reference, tooltipInfo);
		if Timing then
			started = debugprofilestop() - started
			if started > 2 then
				Timing.Add("tooltip info type: " .. tostring(informationType.informationTypeID or informationType.text), started)
			end
		end
		-- if not workingChanged and reference.working then
		-- 	app.PrintDebug("PITFET.working.set",informationType.textLower)
		-- 	workingChanged = true
		-- end
	end
	-- app.PrintDebug("PITFET.Done",#tooltipInfo)
end

--- Applies an All, Default, or None preset to the visible Information options.
--- Refreshes the active tooltip information and settings controls.
---@param value boolean|nil # true enables all; false disables all; nil clears overrides to restore ATT defaults.
local function SetInformationTypes(value)
	for _,informationType in ipairs(SortedInformationTypesByName) do
		-- nil removes the override so the profile uses ATT's default value.
		settings:SetTooltipSetting(informationType.informationTypeID, value)
	end
	RefreshActiveInformationTypes()
	settings:Refresh()
end

local buttonAll = child:CreateButton(
{ text = ALL, },
{
	OnClick = function(self)
		SetInformationTypes(true)
	end,
})

local buttonDefault = child:CreateButton(
{ text = DEFAULT, },
{
	OnClick = function(self)
		SetInformationTypes(nil)
	end,
})

local buttonNone = child:CreateButton(
{ text = NONE, },
{
	OnClick = function(self)
		SetInformationTypes(false)
	end,
})
-- Settings: Information Page layout
-- One scrollable list of every Information Type with a checkbox, in collapsible groups with a search box.
local Groups = {
	{ key = "Locations", title = L.INFORMATION_GROUP_LOCATIONS },
	{ key = "Requirements", title = L.INFORMATION_GROUP_REQUIREMENTS },
	{ key = "Availability", title = L.AVAILABILITY },
	{ key = "Details", title = L.INFORMATION_GROUP_DETAILS },
	{ key = "IDs", title = L.INFORMATION_GROUP_IDS, collapsed = true },
	{ key = "Other", title = OTHER or "Other" },
	{ key = "Debug", title = "Debug" },
};
local KnownGroups = {};
for _,group in ipairs(Groups) do KnownGroups[group.key] = group; end
-- Types without an entry here (or their own SettingsGroup) go to IDs when their key ends with "ID", otherwise to Other.
local GroupByType = {};
for groupKey,types in pairs({
	Locations = { "coords", "crs", "maps", "parent", "playerCoord", "providers", "qgs", "qis" },
	Requirements = { "attunement", "b", "c", "Cost", "lvl", "petBattleLvl", "r", "requireEvent", "requireSkill", "SpecializationRequirements" },
	Availability = { "awp", "locks", "nextEvent", "phase", "Repeatables", "rwp", "u" },
	Details = { "__type", "Alive", "ArtifactRelicCompletion", "description", "iLvl", "Layer", "lore", "Objectives", "Owned Pets", "pb", "pvp", "SocialProgress", "Spawned", "sr" },
	IDs = { "e", "guid", "iconPath", "itemString", "spellName" },
	Debug = { "bonuses", "ExclusionFilters", "ExclusionFiltersRow", "hash", "LinkSourceID", "modItemID", "rawfields", "rawfields-row" },
}) do
	for _,key in ipairs(types) do GroupByType[key] = groupKey; end
end
local function GetGroupKey(informationType)
	local key = informationType.informationTypeID;
	local groupKey = informationType.SettingsGroup or GroupByType[key];
	if groupKey and KnownGroups[groupKey] then return groupKey; end
	return tostring(key):match("ID$") and "IDs" or "Other";
end
-- Explanations for the types whose name doesn't say what they show
local TypeTooltips = {
	bonusID = L.INFORMATION_BONUS_ID_TOOLTIP,
	displayID = L.INFORMATION_DISPLAY_ID_TOOLTIP,
	filterID = L.INFORMATION_FILTER_ID_TOOLTIP,
	guid = L.INFORMATION_GUID_TOOLTIP,
	headerID = L.INFORMATION_HEADER_ID_TOOLTIP,
	itemString = L.INFORMATION_ITEM_STRING_TOOLTIP,
	modID = L.INFORMATION_MOD_ID_TOOLTIP,
	parent = L.INFORMATION_PARENT_TOOLTIP,
	sourceID = L.INFORMATION_SOURCE_ID_TOOLTIP,
	spellName = L.INFORMATION_SPELL_NAME_TOOLTIP,
	visualID = L.INFORMATION_VISUAL_ID_TOOLTIP,
};

local ROW_HEIGHT, HEADER_HEIGHT, SECTION_GAP = 20, 21, 6;
local COLUMNS, COLUMN_X, COLUMN_WIDTH, CONTENT_WIDTH = 3, 20, 190, 596;
local RefreshInformationCheckBoxes;

-- Search box
local SearchText = "";
local searchBox = child:CreateTextbox({ name = "InformationSearch", template = "SearchBoxTemplate", width = 220 });
searchBox:SetTextInsets(16, 20, 0, 0);
-- It only filters this page, unlike the search of the settings window
if searchBox.Instructions then searchBox.Instructions:SetText(FILTER or "Filter"); end
searchBox:SetPoint("TOPLEFT", child.separator, "BOTTOMLEFT", 10, -8);
searchBox:HookScript("OnTextChanged", function(self)
	local text = (self:GetText() or ""):lower():match("^%s*(.-)%s*$");
	if text ~= SearchText then
		SearchText = text;
		RefreshInformationCheckBoxes();
	end
end);

-- Let the settings search find the Information Types
settings.AddOptionProvider(function(add)
	for _,informationType in ipairs(SortedInformationTypesByName) do
		local key = informationType.informationTypeID;
		add({
			page = child,
			text = informationType.text,
			tooltip = TypeTooltips[key],
			IsChanged = function() return settings.IsTooltipSettingChanged(key); end,
			GetChange = function()
				local on = settings:GetTooltipSetting(key) and true or false;
				return on and L.SETTINGS_VALUE_OFF or L.SETTINGS_VALUE_ON, on and L.SETTINGS_VALUE_ON or L.SETTINGS_VALUE_OFF;
			end,
			Open = function() searchBox:SetText(informationType.text); end,
		});
	end
end);

-- All, Default and None
buttonNone:SetPoint("TOPRIGHT", child.separator, "BOTTOMRIGHT", -8, -6)
buttonDefault:SetPoint("RIGHT", buttonNone, "LEFT", -8, 0)
buttonAll:SetPoint("RIGHT", buttonDefault, "LEFT", -8, 0)

-- Scrollable content (the Classic clients need their own scrollbar template, see the Windows page)
local scrollTemplate = app.IsClassic and "UIPanelScrollFrameTemplate" or "ScrollFrameTemplate";
local scrollName = settings:GetName() .. "-InformationScroll";
local scroller = CreateFrame("ScrollFrame", scrollName, child, scrollTemplate);
local content = CreateFrame("Frame", nil, scroller);
content:SetSize(CONTENT_WIDTH, 1);
scroller:SetScrollChild(content);
scroller:SetPoint("TOPLEFT", child.separator, "BOTTOMLEFT", 0, -36);
scroller:SetPoint("BOTTOMRIGHT", child, "BOTTOMRIGHT", -4, 6);
local scrollBar = scroller.ScrollBar or _G[scrollName .. "ScrollBar"];
if scrollBar then
	scrollBar:ClearAllPoints();
	scrollBar:SetPoint("TOPRIGHT", scroller, "TOPRIGHT", -10, -18);
	scrollBar:SetPoint("BOTTOMRIGHT", scroller, "BOTTOMRIGHT", -10, 18);
	settings.HideUnneededScrollBar(scroller, scrollBar);
end
local noMatches = content:CreateFontString(nil, "ARTWORK", "GameFontDisable");
noMatches:SetPoint("TOPLEFT", content, "TOPLEFT", 8, -8);
noMatches:SetText(L.INFORMATION_NO_MATCHES);
noMatches:Hide();

-- Sets the given types all at once
local function SetInformationTypesEnabled(types, enabled)
	for _,informationType in ipairs(types) do
		settings:SetTooltipSetting(informationType.informationTypeID, enabled);
	end
	RefreshActiveInformationTypes();
	settings:Refresh();
	RefreshInformationCheckBoxes();
end

-- Checkboxes
local function OnClickForInformationCheckBox(self)
	settings:SetTooltipSetting(self.informationType.informationTypeID, self:GetChecked() and true or false);
	RefreshActiveInformationTypes();
	settings:Refresh();
	RefreshInformationCheckBoxes();
end
local function OnTooltipForInformationCheckBox(self, tooltipInfo)
	local informationType = self.informationType;
	tooltipInfo[#tooltipInfo+1] = { left = informationType.text };
	local tooltip = TypeTooltips[informationType.informationTypeID];
	if tooltip then
		tooltipInfo[#tooltipInfo+1] = { left = tooltip, wrap = true, r = 1, g = 1, b = 1 };
	end
	if informationType.IsStandaloneProperty and not informationType.ShouldDisplayInExternalTooltips then
		tooltipInfo[#tooltipInfo+1] = { left = L.INFORMATION_ATT_WINDOWS_ONLY, wrap = true, r = 0.6, g = 0.6, b = 0.6 };
	end
end
local function GetCheckBox(informationType)
	local key = informationType.informationTypeID;
	local cb = InformationCheckBoxes[key];
	if not cb then
		cb = CreateFrame("CheckButton", nil, content, settings.UITemplates.Checkbox);
		cb:SetSize(22, 22);
		cb:SetScript("OnClick", OnClickForInformationCheckBox);
		cb.OnTooltip = OnTooltipForInformationCheckBox;
		cb:SetATTTooltip();
		-- Cut the label off with "..." when it doesn't fit (the tooltip shows the full name)
		local label = cb:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall");
		label:SetPoint("LEFT", cb, "RIGHT", 2, 0);
		label:SetWidth(COLUMN_WIDTH - 28);
		label:SetJustifyH("LEFT");
		label:SetWordWrap(false);
		cb:SetHitRectInsets(0, 28 - COLUMN_WIDTH, 0, 0);
		cb.Label = label;
		InformationCheckBoxes[key] = cb;
	end
	cb.informationType = informationType;
	cb.Label:SetText(informationType.text);
	return cb;
end

-- Group headers
local function OnClickForHeader(self)
	-- Searching shows every match, so there's nothing to collapse
	if SearchText ~= "" then return; end
	self.group.collapsed = not self.group.collapsed;
	RefreshInformationCheckBoxes();
end
local function OnClickForHeaderCheckBox(self)
	-- Checks everything listed in the group unless all of it already is
	SetInformationTypesEnabled(self.types, not self.allEnabled);
end
local Headers = {};
local function GetHeader(group)
	local header = Headers[group.key];
	if header then return header; end
	header = CreateFrame("Button", nil, content);
	header.group = group;
	header:SetSize(CONTENT_WIDTH - 56, HEADER_HEIGHT - 4);
	header:SetScript("OnClick", OnClickForHeader);

	local checkbox = CreateFrame("CheckButton", nil, content, settings.UITemplates.Checkbox);
	checkbox:SetSize(22, 22);
	checkbox:SetHitRectInsets(0, 0, 0, 0);
	checkbox:SetScript("OnClick", OnClickForHeaderCheckBox);
	checkbox:SetATTTooltip(L.INFORMATION_GROUP_TOGGLE_TOOLTIP);
	header.CheckBox = checkbox;

	local icon = header:CreateTexture(nil, "ARTWORK");
	icon:SetSize(14, 14);
	icon:SetPoint("LEFT", header, "LEFT", 0, 0);
	header.Icon = icon;

	local title = header:CreateFontString(nil, "ARTWORK", "GameFontNormal");
	title:SetPoint("LEFT", icon, "RIGHT", 4, 0);
	title:SetText(group.title);
	header.Title = title;

	local count = header:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall");
	count:SetPoint("RIGHT", header, "RIGHT", 0, 0);
	header.Count = count;

	local line = header:CreateTexture(nil, "ARTWORK");
	line:SetColorTexture(1, 1, 1, 0.2);
	line:SetHeight(1);
	line:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", -26, -1);
	line:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT", 0, -1);

	Headers[group.key] = header;
	return header;
end

RefreshInformationCheckBoxes = function()
	if not child:IsVisible() then return; end
	for _,cb in pairs(InformationCheckBoxes) do cb:Hide(); end
	for _,header in pairs(Headers) do
		header:Hide();
		header.CheckBox:Hide();
	end

	local grouped, searching = {}, SearchText ~= "";
	for _,informationType in ipairs(SortedInformationTypesByName) do
		if not searching or informationType.textLower:find(SearchText, 1, true) then
			local key = GetGroupKey(informationType);
			local types = grouped[key];
			if not types then
				types = {};
				grouped[key] = types;
			end
			types[#types + 1] = informationType;
		end
	end

	local y = -4;
	for _,group in ipairs(Groups) do
		local types = grouped[group.key];
		if types then
			local expanded = searching or not group.collapsed;
			local enabled = 0;
			for _,informationType in ipairs(types) do
				if settings:GetTooltipSetting(informationType.informationTypeID) then enabled = enabled + 1; end
			end

			local header = GetHeader(group);
			header:ClearAllPoints();
			header:SetPoint("TOPLEFT", content, "TOPLEFT", 30, y);
			header.Icon:SetTexture(expanded and "Interface\\Buttons\\UI-MinusButton-Up" or "Interface\\Buttons\\UI-PlusButton-Up");
			header.Count:SetText(enabled .. " / " .. #types);
			header:Show();

			local checkbox = header.CheckBox;
			checkbox.types = types;
			checkbox.allEnabled = enabled == #types;
			checkbox:ClearAllPoints();
			checkbox:SetPoint("TOPLEFT", content, "TOPLEFT", 4, y + 1);
			checkbox:SetChecked(enabled > 0);
			-- A gray check means only some of the group is enabled
			local checked = checkbox:GetCheckedTexture();
			if checked then checked:SetDesaturated(not checkbox.allEnabled); end
			checkbox:Show();
			y = y - HEADER_HEIGHT;

			if expanded then
				-- Fill each column from top to bottom
				local rows = math_ceil(#types / COLUMNS);
				for i,informationType in ipairs(types) do
					local column = math_floor((i - 1) / rows);
					local cb = GetCheckBox(informationType);
					cb:ClearAllPoints();
					cb:SetPoint("TOPLEFT", content, "TOPLEFT", COLUMN_X + column * COLUMN_WIDTH, y - ((i - 1) % rows) * ROW_HEIGHT);
					cb:SetChecked(settings:GetTooltipSetting(informationType.informationTypeID) and true or false);
					cb:Show();
				end
				y = y - rows * ROW_HEIGHT;
			end
			y = y - SECTION_GAP;
		end
	end
	noMatches:SetShown(next(grouped) == nil);
	content:SetHeight(-y + 4);
end
child.OnRefresh = RefreshInformationCheckBoxes;
child:HookScript("OnShow", RefreshInformationCheckBoxes);

local function SetupInformationTypes()
	if not InformationTypesInitialized then return; end
	SortInformationTypes()
	RefreshActiveInformationTypes()
	RefreshInformationCheckBoxes()
	app.WipeSearchCache();
end
settings.RefreshActiveInformationTypes = function()
	InformationTypesInitialized = true;
	SetupInformationTypes();
end
settings.CreateInformationType = function(key, t)
	local informationType = CreateInformationType(key, t);
	InformationTypes[#InformationTypes+1] = informationType
	app.CallbackHandlers.DelayedCallback(SetupInformationTypes, 2)
	return informationType;
end

-- Debugging Information Types
settings.CreateInformationType("ExclusionFilters", {
	priority = 99999,
	text = "DEBUG: Exclusion Filters",
	HideCheckBox = not app.Debugging,
	Process = function(t, reference, tooltipInfo)
		local excludes = {}
		local Filter = app.Modules.Filter
		for filterName,filterFunc in pairs(Filter.Filters) do
			if not filterFunc(reference) then
				excludes[#excludes + 1] = Colorize(filterName, Filter.Get[filterName]() and app.Colors.ChatLinkError or app.Colors.RemovedWithPatch)
			else
				excludes[#excludes + 1] = Colorize(filterName, Filter.Get[filterName]() and app.Colors.Time or app.Colors.ChatLinkHQT)
			end
		end
		if #excludes > 0 then
			tooltipInfo[#tooltipInfo+1] = {
				left = "Filter Checks",
			}
			tooltipInfo[#tooltipInfo+1] = {
				left = app.TableConcat(excludes, nil, nil, ", "),
				wrap = true
			}
		end
	end
})
settings.CreateInformationType("ExclusionFiltersRow", {
	priority = 99999,
	text = "DEBUG: Exclusion Filters - Row",
	HideCheckBox = not app.Debugging,
	Process = function(t, reference, tooltipInfo)
		local ref = app.ActiveRowReference
		if not ref then return end

		local excludes = {}
		local Filter = app.Modules.Filter
		for filterName,filterFunc in pairs(Filter.Filters) do
			if not filterFunc(ref) then
				excludes[#excludes + 1] = Colorize(filterName, Filter.Get[filterName]() and app.Colors.ChatLinkError or app.Colors.RemovedWithPatch)
			else
				excludes[#excludes + 1] = Colorize(filterName, Filter.Get[filterName]() and app.Colors.Time or app.Colors.ChatLinkHQT)
			end
		end
		if #excludes > 0 then
			tooltipInfo[#tooltipInfo+1] = {
				left = "Row Filter Checks",
			}
			tooltipInfo[#tooltipInfo+1] = {
				left = app.TableConcat(excludes, nil, nil, ", "),
				wrap = true
			}
		end
	end
})
settings.CreateInformationType("LinkSourceID", {
	priority = 99999,
	text = "DEBUG: Link SourceID",
	HideCheckBox = not app.Debugging,
	Process = function(t, data, tooltipInfo)
		local link, source = data.link or data.silentLink or data.rawlink, data.sourceID
		local rowSource = app.ActiveRowReference and app.ActiveRowReference.sourceID
		if not link or not data.itemID then return; end
		local itemName = GetItemInfo(link)
		-- If it doesn't, the source ID will need to be harvested.
		local sourceID, success = app.GetSourceID(link);
		-- app.PrintDebug("SourceIDs",data.modItemID,rowSource,source,sourceID,success,link)
		if sourceID and sourceID > 0 then
			-- only save the source if it is different than what we already have, or being forced
			if not source or source < 1 or source ~= sourceID then
				-- app.print("SourceID Update",link,data.modItemID,source,"=>",sourceID);
				-- print(GetItemInfo(text))
				app.SaveHarvestSource(data);
			end
		end
		local matchingSourceIDs = true
		if rowSource and source and sourceID then
			if rowSource ~= source or source ~= sourceID or rowSource ~= sourceID then
				matchingSourceIDs = false
			end
		end
		tooltipInfo[#tooltipInfo+1] = {
			left = Colorize("Link Source", success and app.Colors.ChatLinkHQT or app.Colors.ChatLinkError).." / "
				..Colorize("Item Info", itemName and app.Colors.ChatLinkHQT or app.Colors.ChatLinkError),
			right = Colorize("RowSource:"..(rowSource or "?").." / Sourced:"..(source or "?").." / Checked:"..(sourceID or "?"),
				matchingSourceIDs and app.Colors.ChatLinkHQT or app.Colors.ChatLinkError)
		}
	end
})
settings.CreateInformationType("modItemID", {
	priority = 99999,
	text = "DEBUG: modItemID",
	HideCheckBox = not app.Debugging,
})
settings.CreateInformationType("hash", {
	priority = 99999,
	text = "DEBUG: hash",
	HideCheckBox = not app.Debugging,
})
settings.CreateInformationType("bonuses", {
	priority = 99999,
	text = "DEBUG: Item Bonuses",
	HideCheckBox = not app.Debugging,
	Process = function(t, data, tooltipInfo)
		local bonuses = data.bonuses
		if not bonuses or #bonuses < 1 then return end
		tooltipInfo[#tooltipInfo+1] = {
			left = "Item Bonuses",
			right = app.TableConcat(bonuses, nil, nil, " | ")
		}
	end
})
settings.CreateInformationType("rawfields", {
	priority = 99999,
	text = "DEBUG: Raw Fields",
	HideCheckBox = not app.Debugging,
	Process = function(t, data, tooltipInfo)
			tooltipInfo[#tooltipInfo+1] = {
				left = "---------- Tooltip Data ----------",
			}
		tooltipInfo[#tooltipInfo+1] = {
			left = "Self:",
			right = tostring(data)
		}
		local link
		for k, v in pairs(data) do
			link = app:SearchLink(v)
			tooltipInfo[#tooltipInfo+1] = {
				left = tostring(k),
				right = link and (link.." "..tostring(v)) or tostring(v)
			}
		end
	end
})
settings.CreateInformationType("rawfields-row", {
	priority = 99999,
	text = "DEBUG: Raw Row Fields",
	HideCheckBox = not app.Debugging,
	Process = function(t, data, tooltipInfo)
		if app.ActiveRowReference then
			tooltipInfo[#tooltipInfo+1] = {
				left = "---------- Row Data ----------",
			}
			tooltipInfo[#tooltipInfo+1] = {
				left = "Row:",
				right = tostring(app.ActiveRowReference)
			}
			local link
			for k, v in pairs(app.ActiveRowReference) do
				link = app:SearchLink(v)
				tooltipInfo[#tooltipInfo+1] = {
					left = tostring(k),
					right = link and (link.." "..tostring(v)) or tostring(v)
				}
			end
		end
	end
})
