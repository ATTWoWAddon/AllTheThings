local appName, app = ...;
local L, settings = app.L, app.Settings;

-- Global locals
local ipairs, pairs, table = ipairs, pairs, table;

-- The keybindings in Bindings.xml call these (AllTheThings.Keybindings)
local api = {};
app.Keybindings = api;

-- Window keybindings, which open the windows that the player chose for them (saved for the account)
local SLOT_COUNT = 6;
local function GetSlots(create)
	local saved = AllTheThingsSavedVariables;
	if not saved then return; end
	if create and not saved.KeybindWindows then saved.KeybindWindows = {}; end
	return saved.KeybindWindows;
end
-- Windows which this version of the game doesn't have are never defined
local function IsWindowAvailable(suffix)
	return suffix and (app.Windows[suffix] or app.WindowDefinitions[suffix]) and true or false;
end
local function GetWindowTitle(suffix)
	for _,definition in ipairs(app.ChatCommands.Windows) do
		if definition.Suffix == suffix then
			return definition.Title or definition.SettingsName or suffix;
		end
	end
	return suffix;
end
api.ToggleWindow = function(suffix)
	if IsWindowAvailable(suffix) then
		app:GetWindow(suffix):Toggle();
	else
		app.print(L.KEYBIND_NOT_AVAILABLE);
	end
end
api.RerollRandom = function()
	if not IsWindowAvailable("Random") then
		app.print(L.KEYBIND_NOT_AVAILABLE);
		return;
	end
	local window = app:GetWindow("Random");
	window:SetVisible(true);
	window:Reroll();
end
-- The NPC under the mouse, or else the target
local function GetUnitNPCID()
	for _,unit in ipairs({ "mouseover", "target" }) do
		local guid = UnitGUID(unit);
		if guid and not app.WOWAPI.issecretvalue(guid) then
			local unitType, _, _, _, _, npcID = ("-"):split(guid);
			if (unitType == "Creature" or unitType == "Vehicle") and npcID then return npcID; end
		end
	end
end
-- Shows the target in the Main List, like /att search
api.FindTarget = function()
	local search = app.ChatCommands.search;
	if search then search({}, {}); end
end
api.MiniListForTarget = function()
	local npcID = GetUnitNPCID();
	if npcID then
		app.CreatePopoutForSearch("n:" .. npcID);
	else
		app.print(L.KEYBIND_NO_TARGET);
	end
end
api.ToggleTooltips = function()
	local enabled = not settings:GetTooltipSetting("Enabled");
	settings:SetTooltipSetting("Enabled", enabled);
	app.print(L.KEYBIND_TOOLTIPS .. " " .. (enabled and L.ENABLED or L.DISABLED) .. ".");
end
api.ToggleSlot = function(index)
	local slots = GetSlots();
	local suffix = slots and slots[index];
	if suffix then
		api.ToggleWindow(suffix);
	else
		app.print(L.KEYBIND_WINDOW_EMPTY:format(index));
	end
end

-- The names in the game's keybinding list
-- binding = { window, name }
local FixedWindows = {
	TOGGLE_PROFESSION_LIST = { "Tradeskills", "TOGGLE_PROFESSION_LIST" },
	TOGGLE_RAID_ASSISTANT = { "RaidAssistant", "TOGGLE_RAID_ASSISTANT" },
	TOGGLE_WORLD_QUESTS_LIST = { "WorldQuests", "TOGGLE_WORLD_QUESTS_LIST" },
	TOGGLERANDOM = { "Random", "TOGGLE_RANDOM" },
	REROLL_RANDOM = { "Random", "REROLL_RANDOM" },
};
local function GetSlotName(index)
	local slots = GetSlots();
	local suffix = slots and slots[index];
	local name = L.KEYBIND_WINDOW_SLOT:format(index);
	if suffix then return name .. ": " .. GetWindowTitle(suffix); end
	return name .. " |cff808080(" .. NONE .. ")|r";
end
api.UpdateNames = function()
	-- Windows which this version of the game doesn't have are grayed out
	for binding,info in pairs(FixedWindows) do
		if not IsWindowAvailable(info[1]) then
			_G["BINDING_NAME_ALLTHETHINGS_" .. binding] = "|cff808080" .. L[info[2]] .. " (" .. L.KEYBIND_UNAVAILABLE .. ")|r";
		end
	end
	for i=1,SLOT_COUNT do
		_G["BINDING_NAME_ALLTHETHINGS_WINDOW_" .. i] = GetSlotName(i);
	end
end
for i=1,SLOT_COUNT do
	_G["BINDING_NAME_ALLTHETHINGS_WINDOW_" .. i] = L.KEYBIND_WINDOW_SLOT:format(i);
end
app.AddEventHandler("OnLoad", api.UpdateNames);

-- Opens the game's keybindings, which differ between the versions of the game
local function OpenKeybindings()
	if InCombatLockdown() then return; end
	if ATTSettingsWindow then ATTSettingsWindow:Hide(); end
	if Settings and Settings.OpenToCategory and Settings.KEYBINDINGS_CATEGORY_ID then
		-- The second argument scrolls to an element by its name, if the game knows ATT's section by its name
		Settings.OpenToCategory(Settings.KEYBINDINGS_CATEGORY_ID, BINDING_HEADER_ALLTHETHINGS);
	elseif KeyBindingFrame_LoadUI then
		KeyBindingFrame_LoadUI();
		ShowUIPanel(KeyBindingFrame);
	elseif SettingsPanel then
		SettingsPanel:Open();
	end
end

-- The windows which a Window keybinding can open
local function GetWindowChoices()
	local choices = {};
	for _,definition in ipairs(app.ChatCommands.Windows) do
		local suffix = definition.Suffix;
		if IsWindowAvailable(suffix) then
			choices[#choices + 1] = { value = suffix, text = GetWindowTitle(suffix) };
		end
	end
	table.sort(choices, function(a, b) return a.text < b.text; end);
	table.insert(choices, 1, { value = "", text = NONE });
	return choices;
end
local function CreateSlotOption(index)
	local function SetSlot(suffix)
		local slots = GetSlots(true);
		if slots then slots[index] = suffix ~= "" and suffix or nil; end
		api.UpdateNames();
	end
	return { type = "dropdown", key = "KeybindWindow" .. index, text = L.KEYBIND_WINDOW_SLOT:format(index), tooltip = L.KEYBIND_WINDOW_TOOLTIP,
		width = 200, labelWidth = 90, choices = GetWindowChoices,
		get = function()
			local slots = GetSlots();
			return slots and slots[index] or "";
		end,
		set = SetSlot,
		isChanged = function()
			local slots = GetSlots();
			return slots and slots[index] ~= nil or false;
		end,
		reset = function() SetSlot(""); end,
	};
end

-- Settings: Keybindings Page
local child = settings:CreateOptionsPage(L.KEYBINDINGS, L.FEATURES_PAGE);
local slotOptions = {};
for i=1,SLOT_COUNT do slotOptions[i] = CreateSlotOption(i); end
settings.CreateOptionSections(child, {
	{ title = L.KEYBINDINGS, options = {
		{ type = "buttons", buttons = {
			{ text = L.KEYBIND_OPEN, tooltip = L.KEYBIND_OPEN_TOOLTIP, OnClick = OpenKeybindings },
		}, perRow = 2 },
	} },
	{ title = L.KEYBIND_WINDOWS_SECTION, options = slotOptions },
}, { notes = {
	{ title = L.KEYBINDINGS, text = app.Modules.Color.Colorize(L.KEYBINDINGS_TEXT, app.Colors.White) },
	{ title = L.KEYBIND_WINDOWS_SECTION, text = app.Modules.Color.Colorize(L.KEYBIND_WINDOWS_TEXT, app.Colors.White) },
} });
