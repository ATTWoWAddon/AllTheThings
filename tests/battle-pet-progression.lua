-- Run from the repository root: lua5.1 tests/battle-pet-progression.lua
-- Exercises the Max Copies and Max Level & Rare battle pet rules without the game UI, including pets of the other
-- faction (the game doesn't tell their level), corrected copy limits and the count of species which aren't owned.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function read(path)
	local file = assert(io.open(root .. "/" .. path, "r"))
	local source = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return source
end
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local source = read("src/Classes/BattlePet.lua")
local first = assert(source:find("local SpeciesLimitHelper = {}", 1, true))
local last = assert(source:find("PetIDSpeciesIDHelper = setmetatable", 1, true))
local helpers = source:sub(first, last - 1) .. [[
PetIDSpeciesIDHelper = KnownPets
return { IsSpeciesSaved = IsSpeciesSaved, GetProgressionProgress = GetProgressionProgress, ScanMaxedCopies = ScanMaxedCopies,
	OnSetVisibility = OnSetVisibilityForMissingCopies, GetCopyProgress = GetCopyProgress,
	ForgetOwned = function(id) CollectedSpeciesHelper[id] = nil end,	-- like PET_JOURNAL_PET_DELETED
	SetKnown = function(known) KnownMaxedCounts = known end }
]]

-- journal: { [petID] = { species, level, rarity, otherFaction } }; species: { [speciesID] = { owned, limit, canBattle } }
local function fixture(settings, species, journal, listed)
	local env = setmetatable({
		KEY = "speciesID",
		KnownPets = {},
		Enum = { PetJournalError = { None = 0, InvalidFaction = 3 } },
		C_PetJournal = { GetPetSummonInfo = function(petID) local p = journal[petID]; return not p[4], p[4] and 3 or 0 end },
		app = { Settings = { Get = function(_, key) return settings[key] end } },
		C_PetJournal_GetNumCollectedInfo = function(id) local s = species[id]; if s then return s[1], s[2] end return 0, 3 end,
		C_PetJournal_GetPetInfoBySpeciesID = function(id) local s = species[id]; return "Name", 1, 1, nil, nil, "", nil, s and s[3] end,
		C_PetJournal_GetNumPets = function() return #listed end,
		C_PetJournal_GetPetInfoByIndex = function(i) local petID = listed[i]; local p = journal[petID]; return petID, p and p[1], p ~= nil end,
		C_PetJournal_GetPetInfoByPetID = function(petID)
			local p = journal[petID]
			if not p then return end
			return p[1], nil, p[2], nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, species[p[1]][3]
		end,
		C_PetJournal_GetPetStats = function(petID) local p = journal[petID]; return 1, 1, 1, 1, p and p[3] end,
	}, { __index = _G })
	local chunk = assert(loadstring(helpers, "@battle-pet-helpers"))
	setfenv(chunk, env)
	return chunk(), env
end
local COPIES, PROGRESSION = "Track:BattlePetMaxCopies", "Track:BattlePetMaxProgression"
local species = { [1] = { 2, 3, true }, [2] = { 1, 1, false }, [3] = { 3, 3, true } }
local journal = {
	a = { 1, 25, 4 }, b = { 1, 18, 4 },	-- species 1: one maxed copy of two (limit 3)
	c = { 2, 1, 2 },	-- species 2 can't battle
	d = { 3, 25, 4 }, e = { 3, 25, 4 }, f = { 3, 25, 3 },	-- species 3: two maxed, one Uncommon
}
local all = { "a", "b", "c", "d", "e", "f" }

local h = fixture({}, species, journal, all)
check(h.IsSpeciesSaved(1) and h.IsSpeciesSaved(2), "no options: owning a copy is enough")
check(h.GetProgressionProgress(1) == nil, "no progression shown when the option is off")

h = fixture({ [COPIES] = true }, species, journal, all)
check(not h.IsSpeciesSaved(1) and h.IsSpeciesSaved(2) and h.IsSpeciesSaved(3), "Max Copies: owned has to reach the limit")

h = fixture({ [PROGRESSION] = true }, species, journal, all)
check(h.IsSpeciesSaved(1), "Max Level & Rare alone: one level 25 Rare copy is enough")
local maxed, needed = h.GetProgressionProgress(1)
check(maxed == 1 and needed == 1, "progression alone needs one copy")
check(h.IsSpeciesSaved(2) and h.GetProgressionProgress(2) == nil, "pets that can't battle ignore level and quality")
check(h.OnSetVisibility({ speciesID = 1 }) == nil, "saved species aren't forced visible")

h = fixture({ [COPIES] = true, [PROGRESSION] = true }, species, journal, all)
maxed, needed = h.GetProgressionProgress(3)
check(maxed == 2 and needed == 3, "both: every copy up to the limit has to be level 25 Rare")
check(not h.IsSpeciesSaved(3) and not h.IsSpeciesSaved(1), "both: missing level 25 Rare copies keep it unsaved")
check(h.OnSetVisibility({ speciesID = 3 }) == 2, "owned but unsaved species stay visible")
check(h.IsSpeciesSaved(2), "both: pets that can't battle only count copies")

-- a filtered journal list only adds pet IDs, so earlier pets still count
local env
h, env = fixture({ [PROGRESSION] = true, [COPIES] = true }, species, journal, all)
h.ScanMaxedCopies()
env.C_PetJournal_GetNumPets = function() return 1 end
check(h.ScanMaxedCopies() == false, "a filtered list changes nothing")
check((h.GetProgressionProgress(3)) == 2, "pets hidden by journal filters still count")
journal.f[3] = 4
check(h.ScanMaxedCopies() == true and (h.GetProgressionProgress(3)) == 3, "a Battle-Stone upgrade is picked up by pet ID")
check(h.IsSpeciesSaved(3), "all three copies level 25 Rare saves the species")
journal.e = nil
species[3][1] = 2
h.ForgetOwned(3)
check(h.ScanMaxedCopies() == true and (h.GetProgressionProgress(3)) == 2 and env.KnownPets.e == nil, "released pets are forgotten")

-- Pets of the other faction: either the game leaves their level and quality out, or it tells wrong ones
local known = {}
local fanatics = { [10] = { 1, 1, true }, [11] = { 2, 3, true } }
local mine = { g = { 10, 25, 4 }, i = { 11, 25, 4 }, j = { 11, 25, 4 } }
local list = { "g", "i", "j" }
h = fixture({ [PROGRESSION] = true, [COPIES] = true }, fanatics, mine, list)
h.SetKnown(known)
check(h.IsSpeciesSaved(10) and known[10] == 1 and known[11] == 2, "counts are remembered by a character who can read them")
for _,hidden in ipairs({ { nil, nil }, { 0, nil }, { 1, 2 } }) do
	local theirs = { g = { 10, hidden[1], hidden[2], true }, i = { 11, hidden[1], hidden[2], true }, j = { 11, hidden[1], hidden[2], true } }
	h = fixture({ [PROGRESSION] = true }, fanatics, theirs, list)
	h.SetKnown({})
	check(h.GetProgressionProgress(10) == nil and h.IsSpeciesSaved(10), "never read: no wrong 0/1, only the copies count")
	h = fixture({ [PROGRESSION] = true, [COPIES] = true }, fanatics, theirs, list)
	h.SetKnown(known)
	maxed, needed = h.GetProgressionProgress(10)
	check(maxed == 1 and needed == 1 and h.IsSpeciesSaved(10), "the other faction uses the remembered count")
	maxed, needed = h.GetProgressionProgress(11)
	check(maxed == 2 and needed == 3 and not h.IsSpeciesSaved(11), "remembered counts still need every copy")
	check(known[10] == 1 and known[11] == 2, "and don't overwrite it")
end
fanatics[11][1] = 1
h = fixture({ [PROGRESSION] = true }, fanatics, { i = { 11, nil, nil, true } }, { "i" })
h.SetKnown(known)
check((h.GetProgressionProgress(11)) == 1, "no more than the owned copies")
h = fixture({ [PROGRESSION] = true }, fanatics, { i = { 11, 3, 4 } }, { "i" })
h.SetKnown(known)
check((h.GetProgressionProgress(11)) == 0 and known[11] == 0 and not h.IsSpeciesSaved(11), "a low level pet which can be read still counts as such")

-- Copy limits
local limits = { [4684] = { 1, 3, true }, [20] = { 0, 3, true }, [21] = { 0, 1, true }, [22] = { 1, 1, true }, [23] = { 0, nil, true }, [4811] = { 0, 3, true } }
h = fixture({ [COPIES] = true }, limits, {}, {})
local function Copies(id) local o, l = h.GetCopyProgress(id); return o and (o .. "/" .. l) end
check(h.IsSpeciesSaved(4684) and Copies(4684) == nil, "a species with a corrected limit is done with one copy")
check(Copies(20) == "0/3" and Copies(21) == "0/1" and Copies(4811) == "0/1", "species which aren't owned show how many there are to get")
check(Copies(22) == nil and Copies(23) == nil, "nothing for 1/1, or without a known limit")
h = fixture({}, limits, {}, {})
check(Copies(20) == nil, "nothing with Max Copies off")
print("Battle pet progression tests passed: " .. total .. " checks")
