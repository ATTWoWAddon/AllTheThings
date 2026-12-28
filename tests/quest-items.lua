-- Run from the repository root: lua5.1 tests/quest-items.lua
-- Clicking an Objective in a window uses its quest item, through one secure button on top of the row under the mouse
-- (src/UI/Quest Items.lua). Checks with stubbed frames which item is used, that the button is never touched in combat,
-- that it isn't attached to the row, and that every click but a plain left one still goes to the row.
-- Also checks the button of the keybinding, which uses the item of an Objective of the targeted NPC.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

-- Frames: protected calls on the secure button raise an error during lockdown, like the game blocks them
local lockdown, modifier = false, false
local frames = {}
local PROTECTED = { Show = 1, Hide = 1, SetPoint = 1, ClearAllPoints = 1, SetSize = 1, SetAttribute = 1, SetFrameStrata = 1, SetFrameLevel = 1 }
UIParent = { name = "UIParent" }
function CreateFrame(kind, name, parent, template)
	local frame = { kind = kind, parent = parent, template = template, scripts = {}, attributes = {}, events = {}, shown = true, calls = 0 }
	local methods = {
		Show = function(self) self.shown = true end,
		Hide = function(self) self.shown = false end,
		IsShown = function(self) return self.shown end,
		SetPoint = function(self, ...) self.point = { ... } end,
		SetSize = function(self, w, h) self.size = { w, h } end,
		SetFrameStrata = function(self, v) self.strata = v end,
		SetAttribute = function(self, k, v) self.attributes[k] = v end,
		GetAttribute = function(self, k) return self.attributes[k] end,
		SetScript = function(self, k, v) self.scripts[k] = v end,
		-- A secure snippet: it may change attributes in combat, and only sees 'self', 'button' and 'down'
		WrapScript = function(self, header, script, body)
			assert(header == self and script == "OnClick" and template:find("SecureHandlerBaseTemplate", 1, true))
			local handle = { GetAttribute = function(_, k) return self.attributes[k] end, SetAttribute = function(_, k, v) self.attributes[k] = v end }
			local snippet = assert(loadstring("local self, button, down = ... " .. body))
			setfenv(snippet, {})
			self.snippet = function(button, down) return snippet(handle, button, down) end
		end,
		RegisterEvent = function(self, e) self.events[e] = true end,
		GetEffectiveScale = function() return 0.5 end,
		SetMouseMotionEnabled = function(self, v) self.motion = v end,
		SetPropagateMouseMotion = function(self, v) self.propagate = v end,
	}
	setmetatable(frame, { __index = function(_, key)
		if not key:find("^%u") then return end	-- a field which isn't set, not a method
		return function(self, ...)
			if template and PROTECTED[key] then
				assert(not lockdown, key .. " is blocked in combat")
				self.calls = self.calls + 1
			end
			if methods[key] then return methods[key](self, ...) end
		end
	end })
	frames[#frames + 1] = frame
	return frame
end
function InCombatLockdown() return lockdown end
function IsModifierKeyDown() return modifier end
local onQuest = { [3123] = true }
C_QuestLog = { IsOnQuest = function(id) return onQuest[id] end }
local bags, spells = { [9594] = 5, [9618] = 1, [100] = 1, [101] = 0 }, { [9618] = "Capture Wildkin", [100] = "Use", [101] = "Use" }
local target, secret, npcs, lones, binding = nil, nil, {}, {}, nil
function UnitGUID(unit) return unit == "target" and target or nil end
function GetBindingKey(name) return name == "CLICK AllTheThingsTargetQuestItemButton:LeftButton" and binding or nil end
function GetBindingText(key) return key end
string.split = string.split or function(sep, text)
	local parts = {}
	for part in (text .. sep):gmatch("(.-)%" .. sep) do parts[#parts + 1] = part end
	return unpack(parts)
end
local app = { L = {}, GetRawFieldThings = function(field, id) if field == "creatureID" then return npcs[id], lones[id] end end,
	WOWAPI = { issecretvalue = function(v) return v == secret end, GetItemInfo = function(id) return "Item", "[Item " .. id .. "]" end, GetItemCount = function(id) return bags[id] or 0 end, GetItemSpell = function(id) return spells[id] end } }
assert(loadfile(root .. "/lib/Table.lua"))("ATT", app)
assert(loadfile(root .. "/src/UI/Quest Items.lua"))("ATT", app)
local events = frames[1]
local function Event(name) events.scripts.OnEvent(events, name) end

local clicked
local function Row(ref)
	local row = { ref = ref, visible = true, over = true }
	function row:GetScaledRect() return 10, 20, 100, 8 end
	function row:GetFrameStrata() return "MEDIUM" end
	function row:IsVisible() return self.visible end
	function row:IsMouseOver() return self.over end
	-- Like RowOnLeave in Window Definitions.lua
	function row:Leave()
		if app.IsQuestItemButtonOver(self) then return end
		self.left = (self.left or 0) + 1
		app.HideQuestItemButton()
	end
	function row:GetScript(script)
		if script == "OnLeave" then return self.Leave end
		return function(_, button) clicked = button end
	end
	return row
end
local function Objective(t, quest)
	t.__type, t.questID, t.parent = "Objective", 3123, quest or { questID = 3123 }
	return t
end
local vessel = Objective({ providers = { { "i", 9594 }, { "i", 9618 } } })

-- Which item is used
check(app.UpdateQuestItemButton(Row({ __type = "Quest", questID = 3123, qi = 100 })) == nil and #frames == 2, "nothing for other rows, and no button is made for them")
check(app.UpdateQuestItemButton(Row(nil)) == nil, "nothing for an empty row")
local row = Row(vessel)
check(app.UpdateQuestItemButton(row) == 9618, "the vessel is used, not what it collects")
local button = frames[3]
check(button.shown and button.attributes.type1 == "item" and button.attributes.item1 == "item:9618", "the button uses it")
check(button.parent == UIParent and button.point[2] == UIParent and button.propagate and button.motion ~= false,
	"the button isn't attached to the row, and passes the mouse on without turning its motion off, which was tried before clicks worked")
check(button.point[4] == 20 and button.point[5] == 40 and button.size[1] == 200 and button.size[2] == 16, "it covers the row")
check(button.strata == "HIGH", "it's in the strata above the row, because a raised window is above every frame level in its own")
check(app.UpdateQuestItemButton(Row(Objective({ providers = { { "n", 1 } } }, { questID = 3123, qi = 100 }))) == 100
	and button.attributes.item1 == "item:100", "the provided item of the quest")
check(app.UpdateQuestItemButton(Row(Objective({}, { questID = 3123, qis = { 101, 100 } }))) == 100, "only what is in the bags")
check(app.UpdateQuestItemButton(Row(Objective({ providers = { { "i", 9594 } } }))) == nil and not button.shown, "hidden for an objective without one")
vessel.saved = 1
check(app.UpdateQuestItemButton(row) == nil, "nothing for a finished objective")
vessel.saved = nil
onQuest[3123] = nil
check(app.UpdateQuestItemButton(row) == nil, "nothing when not on the quest")
onQuest[3123] = true

-- Clicks for the row
app.UpdateQuestItemButton(row)
button.scripts.PostClick(button, "LeftButton", true)
button.scripts.PostClick(button, "LeftButton", false)
check(clicked == nil, "a left click is only for the item")
button.scripts.PostClick(button, "RightButton", true)
check(clicked == "RightButton", "a right click is for the row")
clicked = nil
button.scripts.PostClick(button, "RightButton", false)
check(clicked == nil, "the row gets it only once")
button.scripts.PostClick(button, "MiddleButton", true)
check(clicked == nil, "the row doesn't use other mouse buttons")
modifier = true
button.scripts.PostClick(button, "LeftButton", true)
check(clicked == "LeftButton", "a left click with a modifier is for the row")
modifier = false

-- Refreshing the tooltip between pressing and releasing the mouse doesn't touch the button
local before = button.calls
check(app.UpdateQuestItemButton(row) == 9618 and button.calls == before, "it isn't touched while it's in the right place")

-- The button appearing on top of the row makes the row think that the mouse has left
row:Leave()
check(button.shown and not row.left, "the row ignores it while the mouse is still there")
row.over = false
button.scripts.OnLeave(button)
check(not button.shown and row.left == 1, "the row is left once when the mouse has left")
button.scripts.OnUpdate(button)
check(row.left == 1, "and not again")
row.over, row.left = true, nil
app.UpdateQuestItemButton(row)

-- Hiding
button.scripts.OnUpdate(button)
check(button.shown, "it stays while the mouse is over the row")
row.over = false
button.scripts.OnUpdate(button)
check(not button.shown, "it's hidden when the mouse has left")
check(not row.left, "the row had no leave held back, it gets its own")
row.over = true
app.UpdateQuestItemButton(row)
row.ref = Objective({})
button.scripts.OnUpdate(button)
check(not button.shown, "it's hidden when the row shows something else")
row.ref = vessel
app.UpdateQuestItemButton(row)
app.HideQuestItemButton()
check(not button.shown, "it's hidden when the row says so")

-- Combat
app.UpdateQuestItemButton(row)
Event("PLAYER_REGEN_DISABLED")
check(not button.shown, "it's hidden when combat starts")
check(app.UpdateQuestItemButton(row) == nil and not button.shown, "it doesn't come back before the lockdown")
lockdown = true
local calls = button.calls
app.UpdateQuestItemButton(row)
app.HideQuestItemButton()
check(button.calls == calls, "it isn't touched in combat")
lockdown = false
Event("PLAYER_REGEN_ENABLED")
check(app.UpdateQuestItemButton(row) == 9618 and button.shown, "it's back after combat")

local function read(path)
	local file = assert(io.open(root .. path, "rb"))
	local text = file:read("*a")
	file:close()
	return text
end
-- The keybinding for the target
local key = frames[2]
local function Press()
	-- like the game: the script runs before the item on the button is used
	key.scripts.PreClick(key, "LeftButton", true)
	assert(key.snippet("LeftButton", true) ~= false)
	key.scripts.PreClick(key, "LeftButton", false)
	assert(key.snippet("LeftButton", false) ~= false, "the click isn't blocked")
	return key.attributes.item
end
local function GUID(id, kind) return (kind or "Creature") .. "-0-1-2-3-" .. id .. "-0000ABCDEF" end
local bindings = read("/Bindings.xml")
check(key.template:find("SecureActionButtonTemplate", 1, true) and key.attributes.type == "item" and key.attributes.useOnKeyDown == false and not key.shown,
	"a hidden secure button, for a key with or without modifiers")
check(bindings:find('name="CLICK AllTheThingsTargetQuestItemButton:LeftButton"', 1, true), "Bindings.xml presses it")
check(_G["BINDING_NAME_CLICK AllTheThingsTargetQuestItemButton:LeftButton"] == "Use Quest Item on Target", "it has a name")
check(Press() == nil, "nothing without a target")
lones[2927] = vessel
target = GUID(2927)
check(Press() == "item:9618", "the item of the only Objective of the NPC")
target = GUID(5)
check(Press() == nil, "nothing for an NPC without an Objective, the last item is taken off")
npcs[6] = { { __type = "NPC", npcID = 6 }, Objective({ providers = { { "n", 6 } } }), vessel, Objective({ providers = { { "i", 100 } } }), vessel }
target = GUID(6, "Vehicle")
check(Press() == "item:9618" and Press() == "item:100" and Press() == "item:9618", "each press uses the next item, each item once")
target = GUID(6)
check(Press() == "item:100", "the next NPC with the same items goes on where the last one stopped")
vessel.saved = 1
check(Press() == "item:100" and Press() == "item:100", "only the other one when an Objective is finished")
vessel.saved = nil
target = GUID(2927, "Player")
check(Press() == nil, "nothing for a player")
target = GUID(2927)
secret = target
check(Press() == nil, "nothing when the game keeps the target secret")
secret = nil
Event("PLAYER_REGEN_DISABLED")
check(key.attributes.item == "item:9618", "the item is put on when combat starts, without a key press")
lockdown = true
target = GUID(6)
npcs[6] = { Objective({ providers = { { "i", 100 } } }) }
calls = key.calls
check(Press() == "item:9618" and key.calls == calls, "it isn't touched in combat, and keeps its item")
lockdown = false
Event("PLAYER_REGEN_ENABLED")
check(Press() == "item:100", "it's right again after combat")
npcs[7] = { vessel, Objective({ providers = { { "i", 100 } } }) }
target = GUID(7)
Event("PLAYER_REGEN_DISABLED")
lockdown = true
calls = key.calls
check(Press() == "item:9618" and Press() == "item:100" and Press() == "item:9618" and key.calls == calls, "the items take turns in combat too")
lockdown = false
Event("PLAYER_REGEN_ENABLED")

-- The tooltip of the target
local line
local tooltip = { AddLine = function(_, text) line = text end }
local function Tooltip(guid)
	line = nil
	app.AddTargetQuestItemToTooltip(tooltip, guid)
	return line
end
check(Tooltip(target) == nil, "no line without a key")
binding = "F"
check(Tooltip(target) == "Press F to use [Item 100] / [Item 9618]", "the key and its items, the next one first")
target = GUID(6)
check(Tooltip(target) == "Press F to use [Item 100]", "the key and its only item")
check(Tooltip(GUID(2927)) == nil, "not for another unit than the target")
lockdown = true
check(Tooltip(target) == nil, "not in combat")
lockdown = false

-- The wrappers raise an error for a function they don't have, so every one used for this has to exist
local wrappers = read("/src/WoW API Wrappers.lua")
for _,path in ipairs({ "/src/UI/Quest Items.lua", "/src/UI/Window Definitions.lua" }) do
	for name in read(path):gmatch("app%.WOWAPI%.([%w_]+)") do
		check(wrappers:find('"' .. name .. '"', 1, true) or wrappers:find("lib." .. name .. " =", 1, true) or wrappers:find("lib." .. name .. "=", 1, true),
			"app.WOWAPI." .. name .. " exists, used in " .. path)
	end
end
print("quest-items.lua: " .. total .. " assertions passed")
