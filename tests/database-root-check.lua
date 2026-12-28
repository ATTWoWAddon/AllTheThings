-- Run from the repository root: lua5.1 tests/database-root-check.lua
-- Loads app.IsInDatabase from src/Cache.lua with a fake database and checks that only groups under the main list
-- count: not the ones of a hidden list (Unsorted), copies made for a window, or groups whose parents loop.
-- Windows which show as Dynamic Categories in the main list use it to leave the hidden lists out.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

-- Take the helper out of Cache.lua (the rest of the file needs the whole addon)
local file = assert(io.open(root .. "/src/Cache.lua", "rb"))
local source = file:read("*a")
file:close()
local first = assert(source:find("local InDatabase, InDatabaseRoot", 1, true), "helper not found in Cache.lua")
local last = assert(source:find("app.SearchForField = function", first, true), "end of the helper not found")
local main = { g = {} }
local app = { GetDatabaseRoot = function() return main end }
local chunk = assert(loadstring("local app = ...\n" .. source:sub(first, last - 1), "IsInDatabase"))
chunk(app)
local IsInDatabase = assert(app.IsInDatabase, "app.IsInDatabase is not defined")

-- The main list: root > zone > quest > pet
local zone = { parent = main }
local quest = { parent = zone }
local pet = { parent = quest }
-- Unsorted: a list of its own, not under the main root
local unsorted = {}
local unsortedPet = { parent = { parent = unsorted } }
-- A copy for a window, whose parent is the window's own data
local copy = { parent = { g = {} } }
-- Parents which loop
local a, b = {}, {}
a.parent, b.parent = b, a

check(IsInDatabase(main) == true, "the main root is in the database")
check(IsInDatabase(pet) == true, "a pet in the main list is in the database")
check(IsInDatabase(quest) == true, "its parent is remembered as in the database")
check(IsInDatabase(unsortedPet) == false, "a pet only in Unsorted is not")
check(IsInDatabase(unsorted) == false, "the Unsorted root is not")
check(IsInDatabase(copy) == false, "a copy for a window is not")
check(IsInDatabase(a) == false, "parents which loop are not, and don't hang")

-- A new database root (e.g. after a reload of the data) forgets what was known
main = { g = {} }
check(IsInDatabase(pet) == false, "the old main list is not the database after the root changed")
check(IsInDatabase({ parent = main }) == true, "the new main list is")

print("database-root-check.lua: " .. total .. " assertions passed")
