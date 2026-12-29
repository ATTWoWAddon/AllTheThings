-- Encounters keep their ATT key across clients, even when a boss changes
-- Adventure Guide entries or has no journal entry in this version.
local _,app = ...;

-- Use the same first creature or quest giver for both name fallback and
-- NPC construction on clients without boss lookups.
local function GetEncounterNPC(t)
	return t.npcID or app.FirstID(t.cr, t.crs) or app.FirstID(t.qg, t.qgs);
end

local EJ_GetEncounterInfo = EJ_GetEncounterInfo;
if EJ_GetEncounterInfo and app.GameBuildVersion >= 60000 then
	local MAX_CREATURES_PER_ENCOUNTER = 9;
	local EJ_GetCreatureInfo = EJ_GetCreatureInfo;
	local cache = app.CreateCache("journalEncounterID");
	-- A later reply can fill a missing field without erasing the earlier ones.
	local function CacheInfo(t, field, info)
		local name, lore, _, _, link = EJ_GetEncounterInfo(t.journalEncounterID);
		if name and name ~= "" then info.name = name; end
		if lore and lore ~= "" then info.lore = lore; end
		if link and link ~= "" then info.link = link; end
		return info[field];
	end
	-- Rows need only the first model. Reuse it when a tooltip asks for the
	-- whole encounter, and leave missing models open to retries and NPCs.
	local function CacheModels(t, field, info)
		if not EJ_GetCreatureInfo then return end
		local id = t.journalEncounterID;
		local first = info.displayID or select(4, EJ_GetCreatureInfo(1, id));
		if type(first) ~= "number" or first <= 0 then return end
		info.displayID = first;
		if field == "displayID" then return first; end
		local models = { first };
		for i=2,MAX_CREATURES_PER_ENCOUNTER do
			local creatureID, _, _, displayID = EJ_GetCreatureInfo(i, id);
			if type(displayID) ~= "number" or displayID <= 0 then
				-- A creature without a loaded model is not the end of the list.
				-- Use the first portrait for now and retry the list next time.
				if creatureID then return end
				break;
			end
			models[i] = displayID;
		end
		return models;
	end
	-- Zul'jin shares ATT key 191 with Daakara, but only Daakara has a
	-- journal row. Check the tag before touching even a populated cache.
	local function GetJournalField(t, field, lookup)
		local id = t.journalEncounterID;
		if type(id) == "number" and id > 0 and id % 1 == 0 then
			return cache.GetCachedField(t, field, lookup or CacheInfo);
		end
	end
	app.CreateEncounter = app.CreateClass("Encounter", "encounterID", {
		["name"] = function(t)
			-- Fallback names belong to the source group, never the shared guide entry.
			local name = GetJournalField(t, "name") or (t.providers and app.GetNameFromProviders(t));
			if name then return name; end
			local npcID = GetEncounterNPC(t);
			if npcID then return app.NPCNameFromID[npcID]; end
		end,
		["lore"] = function(t)
			return GetJournalField(t, "lore");
		end,
		["silentLink"] = function(t)
			return GetJournalField(t, "link");
		end,
		["displayID"] = function(t)
			return GetJournalField(t, "displayID", CacheModels);
		end,
		["displayInfo"] = function(t)
			return GetJournalField(t, "displayInfo", CacheModels);
		end,
		["icon"] = app.GetRelativeDifficultyIcon,
	},
	"WithQuest", {
		ImportFrom = "Quest",
		ImportFields = { "saved" },
		trackable = app.ReturnTrue,
	}, (function(t) return t.questID; end));
else
	-- Older clients still build an NPC or object for display and retain
	-- both the ATT key and any journal tag supplied by the database.
	app.CreateEncounter = function(id, t)
		local provider = t.providers and t.providers[1];
		if provider then
			t = (provider[1] == "n" and app.CreateNPC or app.CreateObject)(provider[2], t);
			t.encounterID = id;
			return t;
		else
			local npcID = GetEncounterNPC(t);
			if npcID then
				t = app.CreateNPC(npcID, t);
				t.encounterID = id;
				return t;
			end
		end
		print("@CRIEVE: INVALID ENCOUNTER " .. id);
		return setmetatable({
			encounterID = id,
			text = "@CRIEVE: INVALID ENCOUNTER " .. id,
			collected = false,
			collectible = true
		}, { __index = t });
	end
end
-- A client can resolve a guide link even when it cannot query boss details.
app.AddGenericFieldConverter("journalEncounterID")
app.AddGenericFieldConverter("encounterID")
