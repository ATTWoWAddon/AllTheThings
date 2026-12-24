-- Exercise the contributor shortcuts and merge rules with a UI map ID that
-- also occurs as the physical ID of a different dungeon. Run with Lua 5.1.
assert(_VERSION == "Lua 5.1", "Lua 5.1 is required")
local shared = (arg[1] or ".") .. "/.contrib/.db/shared/"
local env = setmetatable({
	-- Shortcuts allocates data group registries at load time. These cases
	-- don't register groups, so the registries never need to create children.
	SelfAutoTable = function() return {} end,
}, { __index = _G })
env._G = env
setfenv(assert(loadfile(shared .. "functions/Shortcuts.lua")), env)()
setfenv(assert(loadfile(shared .. "constants/Parser Setup Data/MERGE_OBJECT_FIELDS.lua")), env)()

-- The Temple of the Jade Serpent uses view 429. Only the singular key changes.
local temple = env.m(429, { maps = { 430 }, maps_disp = { 371 } })
assert(temple.UiMapID == 429 and temple.mapID == nil)
assert(temple.maps[1] == 430 and temple.maps_disp[1] == 371)
for _, fields in ipairs({ env.MERGE_OBJECT_FIELDS, env.MERGE_FROM_OBJECT_FIELDS }) do
	assert(fields.UiMapID[1] == "maps" and fields.mapID == nil)
end

-- Loading the unprocessed file includes the BEFORE WRATH block. It promotes
-- the first view only if the author didn't already choose a primary view.
local direMaul = env.inst(230, { savedInstanceID = 429, maps = { 234, 240 }, g = {} })
assert(direMaul.instanceID == 230 and direMaul.savedInstanceID == 429)
assert(direMaul.UiMapID == 234 and direMaul.mapID == nil)
assert(#direMaul.maps == 1 and direMaul.maps[1] == 240)
local explicit = env.inst(230, { UiMapID = 240, maps = { 234 }, g = {} })
assert(explicit.UiMapID == 240 and explicit.maps[1] == 234)
print("ui-map-fields.lua: passed")
