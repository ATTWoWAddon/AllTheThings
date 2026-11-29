-- Run from the repository root: lua5.1 tests/toc-files.lua [root]
-- Checks that every file which AllTheThings.toc loads exists for every game type, including the
-- per-language files in db/<flavour>/Locales, and every file which those XML files load in turn.
-- File names are compared as written, so a wrong upper or lower case fails like on Linux and macOS.
-- These checks do not establish that the client accepts the TOC's load conditions.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local assertions, failures = 0, {}
local function check(value, message)
	assertions = assertions + 1
	if not value then failures[#failures + 1] = message end
end
local function exists(path)
	local file = io.open(root .. "/" .. path, "rb")
	if file then file:close() return true end
	return false
end
local function read(path)
	local file = assert(io.open(root .. "/" .. path, "rb"))
	local source = file:read("*a"):gsub("^\239\187\191", ""):gsub("\r\n", "\n")
	file:close()
	return source
end
-- Resolves "a/b/../c" and backslashes to "a/c"
local function normalize(path)
	local parts = {}
	for part in path:gsub("\\", "/"):gmatch("[^/]+") do
		if part == ".." then
			table.remove(parts)
		elseif part ~= "." then
			parts[#parts + 1] = part
		end
	end
	return table.concat(parts, "/")
end
local function folderOf(path)
	return path:match("^(.*)/[^/]*$") or ""
end

-- The database folders which [Game] stands for. Season of Discovery's folder is loaded by Vanilla's Database.xml.
local GAMES = { "Camelot", "Cata", "Mists", "Standard", "TBC", "Vanilla", "Wrath" }
for _, game in ipairs(GAMES) do
	check(exists("db/" .. game .. "/Database.xml"), "db/" .. game .. " has no Database.xml")
end

local checkedXml = {}
local function checkXml(path, from)
	if checkedXml[path] then return end
	checkedXml[path] = true
	if not exists(path) then
		check(false, path .. " (loaded by " .. from .. ") is missing")
		return
	end
	local folder = folderOf(path)
	for kind, file in read(path):gmatch("<(%a+) file=\"([^\"]+)\"") do
		if kind == "Script" or kind == "Include" then
			local target = normalize((folder ~= "" and folder .. "/" or "") .. file)
			if kind == "Include" then
				checkXml(target, path)
			else
				check(exists(target), target .. " (loaded by " .. path .. ") is missing")
			end
		end
	end
end

local lines = 0
for line in read("AllTheThings.toc"):gmatch("[^\n]+") do
	line = line:match("^%s*(.-)%s*$")
	if line ~= "" and line:sub(1, 1) ~= "#" then
		lines = lines + 1
		-- Load conditions like [AllowLoadTextLocale deDE] follow the file name
		local path = normalize((line:gsub("%s*%[%a*Load%a*[^%]]*%]", "")))
		local paths = {}
		if path:find("[Game]", 1, true) then
			for _, game in ipairs(GAMES) do paths[#paths + 1] = (path:gsub("%[Game%]", game)) end
		else
			paths[1] = path
		end
		for _, target in ipairs(paths) do
			if target:sub(-4):lower() == ".xml" then
				checkXml(target, "AllTheThings.toc")
			else
				check(exists(target), target .. " (loaded by AllTheThings.toc) is missing")
			end
		end
	end
end
check(lines > 0, "AllTheThings.toc lists no files")

-- Every flavour has every language file, since the TOC lists all of them
local LOCALES = { "deDE", "esES", "esMX", "frFR", "itIT", "koKR", "ptBR", "ruRU", "zhCN", "zhTW" }
for _, game in ipairs({ "Camelot", "Cata", "Mists", "Standard", "TBC", "Vanilla", "VanillaSOD", "Wrath" }) do
	check(exists("db/" .. game .. "/NameDB.lua"), "db/" .. game .. "/NameDB.lua is missing")
	for _, locale in ipairs(LOCALES) do
		local path = "db/" .. game .. "/Locales/" .. locale .. ".lua"
		check(exists(path), path .. " is missing")
		if exists(path) then
			-- Clients which ignore the TOC's language condition load every file, so each one checks the language itself
			check(read(path):find("if GetLocale()", 1, true) ~= nil, path .. " doesn't check the client's language")
		end
	end
end

if #failures > 0 then
	error(#failures .. " of " .. assertions .. " checks failed:\n  " .. table.concat(failures, "\n  "), 0)
end
print(("toc-files: %d assertions passed"):format(assertions))
