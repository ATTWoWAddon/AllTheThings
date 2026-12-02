-- Checks that command help is localized through the locale table without triggering its fallback.
-- Run from the repository root: lua5.1 tests/command-help.lua [root]
local root = arg[1] or "."
local function read(path)
	local file = assert(io.open(root .. "/" .. path, "rb"))
	local data = file:read("*a"); file:close(); return data
end
local function loadChunk(source, name, env)
	if loadstring and setfenv then
		local chunk, err = loadstring(source, name)
		if chunk and env then setfenv(chunk, env) end
		return chunk, err
	end
	return load(source, name, "t", env or _G)
end

local source = read("src/Commands.lua")
local functionSource = assert(source:match("(app%.ChatCommands%.GetLocalizedHelp = function.-\nend)\n"),
	"Cannot locate GetLocalizedHelp in src/Commands.lua")

-- Like locales/Default Locale.lua, an unknown key reports and returns the client's UNKNOWN string.
local fallbackReads = 0
local UNKNOWN = "UNKNOWN"
local L = setmetatable({
	COMMANDS_USAGE_FORMAT = "用法：%s",
	COMMANDS_CALENDAR_CACHE_HELP = "缓存说明",
	COMMANDS_T_HELP = "目标说明",
	COMMANDS_SEARCH_HELP = "搜索说明",
	COMMANDS___HELP = "搜索说明",
	COMMANDS_TOGGLES = "打开/关闭 %s 窗口。",
}, { __index = function(t, key)
	fallbackReads = fallbackReads + 1
	rawset(t, key, UNKNOWN)
	return UNKNOWN
end })

local app = { L = L, ChatCommands = {} }
local env = setmetatable({ app = app, rawget = rawget }, { __index = _G })
local chunk = assert(loadChunk(functionSource, "GetLocalizedHelp", env))
chunk()

local GetLocalizedHelp = app.ChatCommands.GetLocalizedHelp
local tests = 0
local function equal(actual, expected, reason)
	tests = tests + 1
	assert(actual == expected, (reason or "Values differ") .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end

local usage, description = GetLocalizedHelp("calendar-cache", { Category = "Maintenance", "Usage : /att calendar-cache", "Provides a quick way to reset ATT's cache" })
equal(usage, "用法：/att calendar-cache", "Usage is localized")
equal(description, "缓存说明", "Description is localized")

-- A command without a COMMANDS_<COMMAND>_HELP string keeps its original description.
fallbackReads = 0
usage, description = GetLocalizedHelp("custom-command", { Category = "Usability", "Usage : /att custom-command", "Some registered help" })
equal(description, nil, "Missing description stays nil")
equal(fallbackReads, 0, "Missing description must not read the locale fallback")
equal(usage, "用法：/att custom-command", "Usage is still localized")

-- Usage-only help is enough to localize the usage.
usage, description = GetLocalizedHelp("filter-order", { Category = "Debugging", "Usage : /att filter-order" })
equal(usage, "用法：/att filter-order", "Usage-only help is localized")
equal(description, nil, "Usage-only help has no description")

-- Lines which are not usage lines stay unchanged.
usage, description = GetLocalizedHelp("window", { "Toggles the Window" })
equal(usage, "Toggles the Window", "Non-usage text stays unchanged")
equal(description, nil, "Non-usage help has no description")

-- Window commands use the shared "Toggles the %s window." string.
usage, description = GetLocalizedHelp("awp", { "Usage: /att [ awp ]", "Toggles the Added With Patch Window", SettingsName = "添加于补丁" })
equal(usage, "用法：/att [ awp ]", "Window usage is localized")
equal(description, "打开/关闭 添加于补丁 窗口。", "Window description is localized")

-- Window definitions map their display name, so the generic help has a localized SettingsName.
local definitions = read("src/UI/Window Definitions.lua")
local mappingSource = assert(definitions:match("local LocalizedWindowNames = (%b{})"),
	"Cannot locate LocalizedWindowNames in src/UI/Window Definitions.lua")
local mappings = assert(loadChunk("return " .. mappingSource, "LocalizedWindowNames", {}))()
equal(mappings["Debugger"], "SESSION_HISTORY", "Debugger maps to the Session History window name")

-- Aliases share the same lookup rules.
usage, description = GetLocalizedHelp("t", { Category = "Usability", "Usage : /att [t|target]", "Allows opening a popout window" })
equal(usage, "用法：/att [t|target]", "Alias usage is localized")
equal(description, "目标说明", "Alias description is localized")

-- A punctuation alias maps to its sanitized key.
usage, description = GetLocalizedHelp("?", { Category = "Usability", "Usage : /att [search|?] [link]", "Allows performing a search against ATT data" })
equal(usage, "用法：/att [search|?] [link]", "Punctuation alias usage is localized")
equal(description, "搜索说明", "Punctuation alias resolves its key")

print(("%d command-help checks passed"):format(tests))
