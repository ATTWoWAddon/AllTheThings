-- Spell Class
local _, app = ...
local L = app.L

-- Global locals
local pairs, select, rawget
	= pairs, select, rawget

-- App locals
local IsQuestFlaggedCompleted, SearchForField
	= app.IsQuestFlaggedCompleted, app.SearchForField

-- WoW API Cache
local GetSpellLink = app.WOWAPI.GetSpellLink;

---@diagnostic disable-next-line: deprecated
local GetSpellTabInfo = app.WOWAPI.GetSpellTabInfo

-- WoW API
local GetNumSpellTabs = app.WOWAPI.GetNumSpellTabs;
local IsSpellKnown = app.WOWAPI.IsSpellKnown;
local IsSpellKnownOrOverridesKnown = app.WOWAPI.IsSpellKnownOrOverridesKnown;

local SpellQuestLinks = {
	-- double check added Mount spells in Mount.lua [PerCharacterMountSpells/AccountWideMountSpells]
	[390631] = 66444,	-- Ottuk Taming
	[241857] = 46319,	-- Lunarwing
	[231437] = 46319,	-- Lunarwing
	[148972] = 32325,	-- Green Dreadsteed
	[148970] = 32325,	-- Green Felsteed
	[1255451] = 92638,	-- Feldruid's Scornwing Idol
}
local SpellQuestOverrides = setmetatable({}, { __index = function(t,key)
	local questID = SpellQuestLinks[key]
	if not questID then
		t[key] = false
		return
	end

	local saved = IsQuestFlaggedCompleted(questID)
	if not saved then return end

	t[key] = saved
	return saved
end})
-- Consolidates some spell checking
---@param spellID number # Spell ID to check for knowledge or linked quest completion.
---@return boolean isKnown
local IsSpellKnownHelper
-- In 11.2 some spell checking was consolidated
if app.GameBuildVersion >= 110200 then
	IsSpellKnownHelper = function(spellID)
		if IsSpellKnown(spellID)
			or IsSpellKnown(spellID, 1)
			or IsSpellKnownOrOverridesKnown(spellID, 0, true)
			or IsSpellKnownOrOverridesKnown(spellID, 1, true)
			or SpellQuestOverrides[spellID] then
			return true
		end
	end
else
	local IsPlayerSpell = IsPlayerSpell;
	IsSpellKnownHelper = function(spellID)
		if IsPlayerSpell(spellID)
			or IsSpellKnown(spellID)
			or IsSpellKnown(spellID, 1)
			or IsSpellKnownOrOverridesKnown(spellID, 0, true)
			or IsSpellKnownOrOverridesKnown(spellID, 1, true)
			or SpellQuestOverrides[spellID] then
			return true
		end
	end
end
app.IsSpellKnownHelper = IsSpellKnownHelper;

local SpellIDToSpellName = {};
local SpellNameToSpellID = L.SPELL_NAME_TO_SPELL_ID;
local RankedSpellNames = setmetatable({}, app.MetaTable.AutoTable);

-- WoW API Cache
local _GetSpellName = app.WOWAPI.GetSpellName;
local GetSpellIcon = app.WOWAPI.GetSpellIcon;
local function GetSpellName(spellID)
	local spellName = SpellIDToSpellName[spellID];
	if spellName then return spellName; end
	spellName = _GetSpellName(spellID);
	if spellName and spellName ~= "" then
		SpellIDToSpellName[spellID] = spellName;
		SpellNameToSpellID[spellName] = spellID;
		return spellName;
	end
end
app.SpellNameToSpellID = SpellNameToSpellID;

-- Represents a small lookup of a select set of Profession/Skill-related icons
local SkillIcons = setmetatable({
	[2720] = 2915722,	-- Junkyard Tinkering
	[2891] = 3054888,	-- Ascension Crafting
	[2811] = 2578727,	-- Stygia Crafting
	[2819] = 3747898,	-- Protoform Synthesis
	[2847] = 4638460,	-- Tuskarr Fishing Gear
	[2886] = 1394946,	-- Supply Shipments
	[2984] = 7449434,	-- Dye Crafting
}, { __index = function(t, key)
	if not key then return; end
	local skillSpellID = app.SkillDB.SkillToSpell[key];
	if skillSpellID then
		return GetSpellIcon(skillSpellID);
	end
end
});

local cache = app.CreateCache("_cachekey");
local function default_costCollectibles(t)
	local id = t.spellID
	if id then
		local results = SearchForField("spellIDAsCost", id)
		if #results > 0 then
			-- app.PrintDebug("default_costCollectibles",t.hash,#results)
			return results
		end
	end
	return app.EmptyTable
end
local function CacheInfo(t, field)
	local _t, id = cache.GetCached(t);
	local name, icon = GetSpellName(id), GetSpellIcon(id);
	_t.name = name;
	-- typically, the profession's spell icon will be a better representation of the spell if the spell is tied to a skill
	_t.icon = SkillIcons[t.skillID] or icon;
	local link = GetSpellLink(id);
	_t.link = link;
	-- track number of attempts to cache data for fallback to default values
	if not _t.link and not t.CanRetry then
		_t.name = "Spell #"..t.spellID;
		-- fallback to skill icon if possible
		_t.icon = SkillIcons[t.skillID] or 136243;	-- Trade_engineering
		_t.link = _t.name;
	end
	if field then return _t[field]; end
end

-- Spell Lib
do
	local KEY, CACHE = "spellID", "Spells"
	app.CreateSpell = app.CreateClass("Spell", KEY, {
		CACHE = function() return CACHE end,
		_cachekey = function(t)
			return t[KEY];
		end,
		name = function(t)
			return cache.GetCachedField(t, "name", CacheInfo);
		end,
		link = function(t)
			return cache.GetCachedField(t, "link", CacheInfo);
		end,
		icon = function(t)
			return cache.GetCachedField(t, "icon", CacheInfo) or 136243;	-- Trade_engineering
		end,
		saved = function(t)
			-- character known
			if app.IsCached(CACHE, t[KEY]) then return true; end
		end,
		collectible = app.ReturnFalse,
		collected = function(t)
			return app.TypicalCharacterCollected(CACHE, t[KEY])
		end,
		skillID = function(t)
			return t.requireSkill;
		end,
		costCollectibles = function(t)
			return cache.GetCachedField(t, "costCollectibles", default_costCollectibles);
		end,
	},
	"WithItem", {
		ImportFrom = "Item",
		ImportFields = { "name", "link", "icon", "specs", "tsm", "costCollectibles", "AsyncRefreshFunc" },
	},
	function(t) return t.itemID end)

	-- Spell Rank Handling
	local IsRetrieving = app.Modules.RetrievingData.IsRetrieving;
	-- The rank the database assigns to each ranked spell (e.g. First Aid (Journeyman) is rank 2)
	local SpellRankByID = {};
	local function CacheRankForSpell(spellID, rank)
		if rank then
			SpellRankByID[spellID] = rank;
			local spellName = SpellIDToSpellName[spellID] or _GetSpellName(spellID);
			if not IsRetrieving(spellName) then
				if not SpellNameToSpellID[spellName] then
					SpellNameToSpellID[spellName] = spellID;
					if not SpellIDToSpellName[spellID] then
						SpellIDToSpellName[spellID] = spellName;
					end
				end
				local rankedSpell = RankedSpellNames[spellName];
				rankedSpell[rank] = spellID;
				if (rankedSpell.max or 0) < rank then
					rankedSpell.max = rank;
				end
			end
		else
			GetSpellName(spellID);
		end
	end
	-- Classic flavours and Forever teach professions and other spells in ranks
	local UsesSpellRanks = app.IsClassic or app.IsForever
	-- Ranks which have a name of their own, so they can't be matched by name like the others: [lower rank] = next rank
	-- The game no longer reports the lower rank as known once the next one is trained (SkillLineAbility.SupercedesSpell)
	local ReplacedByRank = app.IsForever and {
		[33388] = 33391,	-- Apprentice Riding -> Journeyman Riding
	}
	-- Asks the game about every spell in the database (tens of thousands of recipes in Retail), so it is done over
	-- as many frames as that takes (see app.CreateSlicedHandler). What comes after the list is one last step.
	local saved, none, IsAccountCached
	app.AddEventHandler("OnRefreshCollections", app.CreateSlicedHandler(function()
		saved, none = {}, {}
		IsAccountCached = app.IsAccountCached
		-- (by the ids alone: asking for the whole table of the field would give every spell a list of its own)
		return app.GetCachedFieldIDList(KEY), true
	end, function(_, id)
		if UsesSpellRanks then
			-- Cache Spell Names
			local g, lone = app.GetRawFieldThings(KEY, id)
			if g then
				for i=1,#g do
					CacheRankForSpell(id, g[i].rank)
				end
			elseif lone then
				CacheRankForSpell(id, lone.rank)
			end
		end

		-- Don't cache other cached spells within Spells, they're handled separately
		if not IsAccountCached("Mounts", id) then
			if IsSpellKnownHelper(id) ~= nil then
				saved[id] = true
			else
				-- for now, don't uncache learned Spells for the character...
				-- Recipes are weird, and can only properly be refreshed via a TradeSkill window (without crashing the game anyway...)
				-- none[id] = true
			end
		else
			-- Remove other Spells
			none[id] = true
		end
	end, function()
		for _,spellID in pairs(app.SkillDB.SkillToSpell) do
			GetSpellName(spellID);
		end
		for specID,spellID in pairs(app.SkillDB.SpecializationSpells) do
			GetSpellName(spellID);
		end
		if app.IsClassic and GetSpellTabInfo then
			local lastSpellName, currentSpellRank, lastSpellRank = "", 1, 1;
			local GetSpellRank = app.WOWAPI.GetSpellRank
			local GetSpellInfo = GetSpellInfo
			for spellTabIndex=1,GetNumSpellTabs() do
				local offset, numSlots = select(3, GetSpellTabInfo(spellTabIndex));
				for spellIndex=offset+1,offset+numSlots do
					local spellName, _, _, _, _, _, spellID = GetSpellInfo(spellIndex, BOOKTYPE_SPELL);
					if spellName then
						saved[spellID] = true
						-- The spellbook only lists the highest known rank of a profession spell, so prefer the database's rank over counting
						currentSpellRank = GetSpellRank(spellID) or SpellRankByID[spellID];
						if not currentSpellRank then
							if lastSpellName == spellName then
								currentSpellRank = lastSpellRank + 1;
							else
								currentSpellRank = 1;
							end
						end
						lastSpellName, lastSpellRank = spellName, currentSpellRank;
						SpellNameToSpellID[spellName] = spellID;
						local rankedSpell = RankedSpellNames[spellName];
						rankedSpell[currentSpellRank] = spellID;
						if (rankedSpell.max or 0) < currentSpellRank then
							rankedSpell.max = currentSpellRank;
						end
					end
				end
			end
		elseif app.IsForever and C_SpellBook and C_SpellBook.GetSpellBookItemInfo and C_SpellBook.GetSpellBookSkillLineInfo then
			-- Forever's spellbook only lists the highest known rank of each spell (e.g. Maul "Rank 7"),
			-- so record that rank so the lower ranks in the database count as known too
			local GetSpellBookItemInfo, GetSpellBookSkillLineInfo = C_SpellBook.GetSpellBookItemInfo, C_SpellBook.GetSpellBookSkillLineInfo
			local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
			for skillLineIndex=1,(C_SpellBook.GetNumSpellBookSkillLines() or 0) do
				local skillLine = GetSpellBookSkillLineInfo(skillLineIndex)
				if skillLine and skillLine.itemIndexOffset and skillLine.numSpellBookItems then
					local offset = skillLine.itemIndexOffset
					for spellIndex=offset+1,offset+skillLine.numSpellBookItems do
						local info = GetSpellBookItemInfo(spellIndex, bank)
						local spellID, spellName = info and info.spellID, info and info.name
						if spellID and spellName and not info.isOffSpec then
							local currentSpellRank = SpellRankByID[spellID] or tonumber(info.subName and info.subName:match("(%d+)"))
							if currentSpellRank then
								saved[spellID] = true
								local rankedSpell = RankedSpellNames[spellName];
								rankedSpell[currentSpellRank] = spellID;
								if (rankedSpell.max or 0) < currentSpellRank then
									rankedSpell.max = currentSpellRank;
								end
							end
						end
					end
				end
			end
		end

		if UsesSpellRanks then
			-- If we know a higher rank of the spell, then flag all lower ranks of the spell as collected.
			-- Spells already cached for the character count too: pet spells are only detected while the pet is out.
			local IsCached = app.IsCached
			for spellName,rankedSpell in pairs(RankedSpellNames) do
				--print("Max Rank", spellName, rankedSpell.max);
				for i=rankedSpell.max or 0,1,-1 do
					local id = rankedSpell[i];
					if id then
						if saved[id] or IsCached(CACHE, id) then
							--print(" ", i, id, true);
							for j=i-1,1,-1 do
								id = rankedSpell[j];
								if id then saved[id] = true end
								--print(" ", j, id, true);
							end
							break;
						end
					end
				end
			end
		end

		if ReplacedByRank then
			-- Knowing the next rank means the replaced one was trained before it
			local IsCached = app.IsCached
			for spellID,nextSpellID in pairs(ReplacedByRank) do
				if saved[nextSpellID] or IsCached(CACHE, nextSpellID) then
					saved[spellID] = true
				end
			end
		end

		-- Character Cache
		app.SetBatchCached(CACHE, saved, 1)
		app.SetBatchCached(CACHE, none)
		saved, none = nil, nil
	end));
	app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData)
		if not currentCharacter[CACHE] then currentCharacter[CACHE] = {} end
		if not accountWideData[CACHE] then accountWideData[CACHE] = {} end
	end);
	-- No known 'on learned' Event
end

-- Recipe Lib
do
	local KEY, CACHE, SETTING = "recipeID", "Spells", "Recipes"
	-- Recipes which are taught through another spell (Hunter Beast Training ranks) are character unlocks rather than
	-- profession recipes, so they follow the Character Unlocks setting (e.g. to hide them in Account Mode)
	local function GetSetting(t)
		return t.teachSpellID and "CharacterUnlocks" or SETTING
	end
	app.CreateRecipe = app.ExtendClass("Spell", "Recipe", KEY, {
		spellID = function(t)
			return t[KEY]
		end,
		collectible = function(t)
			return app.Settings.Collectibles[GetSetting(t)];
			-- TODO: revise? this prevents showing a BoP, wrong-profession Recipe under a BoE used to obtain it, when within a Popout and NOT tracking Account-Wide Recipes
			-- return app.Settings.Collectibles.Recipes and
			-- 	(
			--	-- If tracking Account-Wide, then all Recipes are inherently collectible
			-- 	app.Settings.AccountWide.Recipes or
			--	-- Otherwise must be learnable by the Character specifically
			-- 	app.CurrentCharacter.Professions[t.requireSkill]
			-- 	);
		end,
		collected = function(t)
			return app.TypicalCharacterCollected(CACHE, t[KEY], GetSetting(t))
		end,
		b = function(t)
			-- If not tracking Recipes Account-Wide, then pretend that every Recipe is BoP
			return 1;
		end,
	},
	"WithItem", {
		ImportFrom = "Item",
		ImportFields = { "name", "link", "icon", "specs", "tsm", "costCollectibles", "AsyncRefreshFunc" },
		b = function(t)
			-- If not tracking Recipes Account-Wide, then pretend that every Recipe is BoP
			return app.Settings.AccountWide[SETTING] and 2 or 1;
		end,
	},
	function(t) return t.itemID end);
	-- onrefresh handled by Spell
	-- Recipes the character never knows directly (e.g. Hunter Beast Training ranks) carry the spell which teaches them
	-- Only a few recipes have one (none at all in most flavours), so they are collected once instead of
	-- searching every recipe each time: recipeID -> { teachSpellID, ... }
	local TeachSpellsByRecipe, IsLoaded
	local function GetTeachSpellsByRecipe()
		if TeachSpellsByRecipe then return TeachSpellsByRecipe end
		local recipes = {}
		local function Add(id, group)
			local teachSpellID = group.teachSpellID
			if teachSpellID then
				local teachSpells = recipes[id]
				if teachSpells then
					teachSpells[#teachSpells + 1] = teachSpellID
				else
					recipes[id] = { teachSpellID }
				end
			end
		end
		-- (by the ids: asking for the whole table of the field would give every recipe a list of its own)
		local ids = app.GetCachedFieldIDList(KEY)
		for index=1,#ids do
			local id = ids[index]
			local groups, lone = app.GetRawFieldThings(KEY, id)
			if groups then
				for i=1,#groups do Add(id, groups[i]) end
			elseif lone then
				Add(id, lone)
			end
		end
		-- the list is only complete once all of the data has been cached
		if IsLoaded then TeachSpellsByRecipe = recipes end
		return recipes
	end
	local function GetRecipesKnownByTeachSpell()
		local known = {}
		for id,teachSpells in pairs(GetTeachSpellsByRecipe()) do
			for i=1,#teachSpells do
				if IsSpellKnownHelper(teachSpells[i]) then
					known[id] = true
					break
				end
			end
		end
		return known
	end
	app.AddEventHandler("OnRefreshCollections", function()
		app.SetBatchCached(CACHE, GetRecipesKnownByTeachSpell(), 1)
	end);
	-- The game only reports the spells of a demon while it is summoned, so a Warlock's Grimoires can't all be found by a
	-- refresh. Returns the Warlock recipes taught by an item: { { id, rank }, ... }, empty for other classes and flavours
	-- without ranked spells.
	local function GetGrimoireRecipes()
		local recipes = {}
		if app.ClassIndex ~= 9 or not (app.IsClassic or app.IsForever) then return recipes end
		local function Add(id, group)
			local classes = group.c
			if group.itemID and classes and #classes == 1 and classes[1] == 9 then
				recipes[#recipes + 1] = { id = id, rank = group.rank }
				return true
			end
		end
		local ids = app.GetCachedFieldIDList(KEY)
		for index=1,#ids do
			local id = ids[index]
			local groups, lone = app.GetRawFieldThings(KEY, id)
			if groups then
				for i=1,#groups do
					if Add(id, groups[i]) then break end
				end
			elseif lone then
				Add(id, lone)
			end
		end
		return recipes
	end
	-- Collects a spell which was just found to be known, unless the character already has it
	local function CollectSpell(id)
		if not app.IsCached(CACHE, id) then
			app.SetThingCollected("spellID", id, false, true)
		end
	end
	-- Collects the Grimoires whose spell the summoned demon knows, along with their lower ranks
	local function CollectKnownGrimoires(grimoires)
		for i=1,#grimoires do
			local grimoire = grimoires[i]
			if not app.IsCached(CACHE, grimoire.id) and IsSpellKnownHelper(grimoire.id) then
				CollectSpell(grimoire.id)
				local rank, name = grimoire.rank, GetSpellName(grimoire.id)
				if rank and name then
					for j=1,#grimoires do
						local other = grimoires[j]
						if other.rank and other.rank < rank and GetSpellName(other.id) == name then
							CollectSpell(other.id)
						end
					end
				end
			end
		end
	end
	-- Learning a teaching spell (e.g. taming a beast with a new ability rank) doesn't fire NEW_RECIPE_LEARNED for the recipe,
	-- and neither does a Grimoire. SPELLS_CHANGED also fires when a pet is summoned.
	app.AddEventHandler("OnLoad", function()
		IsLoaded = true
		local hasTeachSpells, grimoires = next(GetTeachSpellsByRecipe()), GetGrimoireRecipes()
		-- nothing to watch for in a flavour without such recipes
		if not hasTeachSpells and #grimoires == 0 then return end
		app.AddEventRegistration("SPELLS_CHANGED", function()
			for id in pairs(GetRecipesKnownByTeachSpell()) do
				CollectSpell(id)
			end
			CollectKnownGrimoires(grimoires)
		end);
	end);
	-- saved vars handled by Spell
	app.AddEventRegistration("NEW_RECIPE_LEARNED", function(spellID, rank, previousSpellID)
		if spellID then
			app.SetThingCollected("spellID", spellID, false, true)
		end
	end);
end

-- Glyph Lib
-- Permanent Glyph Collecting was implemented with Cataclysm and removed with Legion in Patch 7.0.3.
do
	-- WoW API Cache
	if app.GameBuildVersion >= 40000 and app.GameBuildVersion <= 70000 then
		local GlyphDB = app.GlyphDB or {};
		local GetGlyphInfo, GetNumGlyphs
			= GetGlyphInfo, GetNumGlyphs;
		app.AddEventHandler("OnRefreshCollections", function()
			local saved, char, none = {}, {}, {}
			for index=1,GetNumGlyphs(),1 do
				local name, glyphType, isKnown, icon, glyphId, glyphLink = GetGlyphInfo(index)
				if glyphId then
					local spellID = GlyphDB[glyphId];
					if spellID then
						if isKnown then
							char[spellID] = true;
							saved[spellID] = true;
						else
							none[spellID] = true
						end
					else
						print("Missing SpellID for Glyph:", glyphId);
					end
				end
			end

			-- Character Cache
			app.SetBatchCached("Spells", char, 1)
			app.SetBatchCached("Spells", none)
		end);
		app.AddEventRegistration("USE_GLYPH", function()
			-- TODO: Refresh Glyphs somehow.
		end);
	end
end
