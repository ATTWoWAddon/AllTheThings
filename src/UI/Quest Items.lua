-- Quest Items
-- Left clicking an Objective in a window uses the item its quest gives you for it (e.g. the Wildkin Muisek Vessel).
--
-- Using an item is a protected action: only a click on a secure button can do it, and the rows of the windows can't be
-- secure. A secure button can't be attached to a row either, because that makes its whole window protected, which then
-- can't be moved, resized or hidden in combat. So there is one invisible secure button for all windows, which belongs to
-- UIParent and is put on top of the row under the mouse (see RowOnEnter and RowOnLeave in Window Definitions.lua).
-- It passes the mouse moving over it on to the row, which keeps its tooltip and highlight. (Turning the mouse
-- motion off instead was tried first, and clicks didn't work in Forever.) The row can still get an OnLeave from the button appearing
-- on top of it, so that one is held back until the mouse has really left (see app.IsQuestItemButtonOver).
-- The game doesn't allow to show, move or change it in combat, so it's hidden when combat starts and rows work as usual.
--
-- The keybinding "Use Quest Item on Target" (Bindings.xml) presses a second secure button, which uses the item of an
-- unfinished Objective of the targeted NPC. When the NPC has several (e.g. a Cliff Giant: one item is used on it alive,
-- another once it's dead), each key press uses the next one. In combat it keeps the items for the target which combat
-- started with.
local _, app = ...;

-- Global locals
local ipairs, tonumber, CreateFrame, InCombatLockdown, IsModifierKeyDown, UIParent, UnitGUID
	= ipairs, tonumber, CreateFrame, InCombatLockdown, IsModifierKeyDown, UIParent, UnitGUID;
local GetItemCount, GetItemSpell, issecretvalue = app.WOWAPI.GetItemCount, app.WOWAPI.GetItemSpell, app.WOWAPI.issecretvalue;
local C_QuestLog_IsOnQuest = C_QuestLog.IsOnQuest;

-- Whether the item is in the bags and does something when it's used
local function IsUsable(itemID)
	return (GetItemCount(itemID) or 0) > 0 and GetItemSpell(itemID) and true;
end
-- Returns the itemID which a click on the Objective uses, or nil without any: the first one of its own items (its
-- providers), otherwise of the items its quest gives you (qi). Only for an unfinished Objective of an accepted quest.
local function GetUsableQuestItem(reference)
	if not reference or reference.__type ~= "Objective" then return; end
	local questID = reference.questID;
	if not questID or not C_QuestLog_IsOnQuest(questID) or reference.saved then return; end
	local providers = reference.providers;
	if providers then
		for _,provider in ipairs(providers) do
			if provider[1] == "i" and IsUsable(provider[2]) then return provider[2]; end
		end
	end
	local quest = reference.sourceParent or reference.parent;
	if quest then
		for _,itemID in app.EachID(quest.qi, quest.qis) do
			if IsUsable(itemID) then return itemID; end
		end
	end
end

-- The windows are raised when they're clicked, and frames of a raised window are above any other frame of the same strata.
-- GetFrameLevel doesn't include that, so the button can only be above the row for sure in the next strata.
local STRATA_ABOVE = {
	BACKGROUND = "LOW",
	LOW = "MEDIUM",
	MEDIUM = "HIGH",
	HIGH = "DIALOG",
	DIALOG = "FULLSCREEN",
	FULLSCREEN = "FULLSCREEN_DIALOG",
	FULLSCREEN_DIALOG = "TOOLTIP",
};

local Button, InCombat;
local function HideButton()
	-- (in combat it's hidden already)
	if Button and Button:IsShown() and not InCombatLockdown() then
		Button.row = nil;
		Button.ref = nil;
		Button.leaving = nil;
		Button:Hide();
	end
end
-- Hides the button when the mouse isn't on its row anymore, or when the row was hidden or shows something else without
-- the mouse leaving it (e.g. when the list updates). The row gets the OnLeave which was held back.
local function CheckRow(self)
	local row = self.row;
	if row and row.ref == self.ref and row:IsVisible() and row:IsMouseOver() then return; end
	local leaving = self.leaving;
	HideButton();
	if leaving then row:GetScript("OnLeave")(row); end
end
local function CreateButton()
	Button = CreateFrame("Button", "AllTheThingsQuestItemButton", UIParent, "SecureActionButtonTemplate");
	Button:Hide();
	Button:EnableMouse(true);
	Button:SetPropagateMouseMotion(true);
	-- The template uses the item for only one of the two: releasing the mouse button, or pressing it if the client goes by
	-- the player's setting for action buttons (ActionButtonUseKeyDown) instead of this attribute
	Button:RegisterForClicks("AnyUp", "AnyDown");
	Button:SetAttribute("useOnKeyDown", false);
	-- '1' is the left mouse button, and without a prefix it's only for a click without Shift, Ctrl or Alt
	Button:SetAttribute("type1", "item");
	-- Every other click is one for the row, which reacts to pressing the left or right mouse button
	Button:SetScript("PostClick", function(self, mouseButton, down)
		local row = self.row;
		if row and down and (mouseButton == "RightButton" or (mouseButton == "LeftButton" and IsModifierKeyDown())) then
			row:GetScript("OnClick")(row, mouseButton);
		end
	end);
	Button:SetScript("OnLeave", CheckRow);
	Button:SetScript("OnUpdate", CheckRow);
end

-- Puts the button on top of the row when it shows an Objective with an item to use, otherwise hides it.
-- This is called each time the tooltip of the row updates. Returns the itemID which a click uses now, if any.
app.UpdateQuestItemButton = function(row)
	if InCombat or InCombatLockdown() then return; end
	local reference = row.ref;
	local itemID = GetUsableQuestItem(reference);
	if not itemID then
		HideButton();
		return;
	end
	if not Button then CreateButton(); end
	if Button.itemID ~= itemID then
		Button.itemID = itemID;
		Button:SetAttribute("item1", "item:" .. itemID);
	end
	-- The row can have another scale than UIParent, and can't be used as an anchor (see above)
	local left, bottom, width, height = row:GetScaledRect();
	if not left then return; end
	local scale = Button:GetEffectiveScale();
	left, bottom, width, height = left / scale, bottom / scale, width / scale, height / scale;
	-- Leave it alone while it's in the right place, so that nothing happens to it between pressing and releasing the mouse
	if Button.row ~= row or Button.left ~= left or Button.bottom ~= bottom or Button.width ~= width or Button.height ~= height then
		Button.row, Button.left, Button.bottom, Button.width, Button.height = row, left, bottom, width, height;
		Button.leaving = nil;
		Button:ClearAllPoints();
		Button:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left, bottom);
		Button:SetSize(width, height);
		Button:SetFrameStrata(STRATA_ABOVE[row:GetFrameStrata()] or "TOOLTIP");
	end
	Button.ref = reference;
	if not Button:IsShown() then Button:Show(); end
	return itemID;
end
app.HideQuestItemButton = HideButton;

-- Whether the OnLeave of the row is only from the button on top of it, while the mouse is still there. The row should
-- ignore that one: it's called again once the mouse has left.
app.IsQuestItemButtonOver = function(row)
	if Button and Button.row == row and Button:IsShown() and row:IsVisible() and row:IsMouseOver() then
		Button.leaving = true;
		return true;
	end
end

-- PLAYER_REGEN_DISABLED is the last moment to hide it. The tooltip can still update between that and the lockdown.
-- (this needs its own frame: app keeps one function per event, and lib/Callback.lua uses PLAYER_REGEN_ENABLED)
local events = CreateFrame("Frame");
events:RegisterEvent("PLAYER_REGEN_DISABLED");
events:RegisterEvent("PLAYER_REGEN_ENABLED");
events:SetScript("OnEvent", function(self, event)
	InCombat = event == "PLAYER_REGEN_DISABLED";
	if InCombat then
		HideButton();
		app.UpdateTargetQuestItem();
	end
end);

-- The button of the keybinding. It's never shown, and has to exist before its key is pressed for the first time.
local TARGET_BUTTON = "AllTheThingsTargetQuestItemButton";
local TARGET_BINDING = "CLICK " .. TARGET_BUTTON .. ":LeftButton";
_G["BINDING_NAME_" .. TARGET_BINDING] = rawget(app.L, "KEYBIND_TARGET_QUEST_ITEM") or "Use Quest Item on Target";

-- Returns the itemIDs to use on the unit, each one once: those of all unfinished Objectives which list the NPC (as a
-- provider or a creature) and have an item to use. The game can keep secret which NPC a unit is, then there are none.
local function GetQuestItemsForUnit(unit)
	local itemIDs = {};
	local guid = UnitGUID(unit);
	if not guid or issecretvalue(guid) then return itemIDs; end
	local unitType, _, _, _, _, npcID = ("-"):split(guid);
	npcID = (unitType == "Creature" or unitType == "Vehicle") and tonumber(npcID);
	if not npcID then return itemIDs; end
	local things, lone = app.GetRawFieldThings("creatureID", npcID);
	if lone then
		itemIDs[1] = GetUsableQuestItem(lone);
	elseif things then
		local added = {};
		for _,thing in ipairs(things) do
			local itemID = GetUsableQuestItem(thing);
			if itemID and not added[itemID] then
				added[itemID] = true;
				itemIDs[#itemIDs + 1] = itemID;
			end
		end
	end
	return itemIDs;
end

local TargetButton = CreateFrame("Button", TARGET_BUTTON, UIParent, "SecureActionButtonTemplate, SecureHandlerBaseTemplate");
TargetButton:Hide();
-- Used once per key press, when the key is released (see CreateButton)
TargetButton:RegisterForClicks("AnyUp", "AnyDown");
TargetButton:SetAttribute("useOnKeyDown", false);
-- Without a number these also count for a key with Shift, Ctrl or Alt
TargetButton:SetAttribute("type", "item");
-- Moves on to the next item right before one is used. This is a secure snippet, so it also works in combat.
TargetButton:WrapScript(TargetButton, "OnClick", [[
	if down then return end
	local count = self:GetAttribute("questitemcount") or 0
	if count > 1 then
		local index = (self:GetAttribute("questitemindex") or 0) % count + 1
		self:SetAttribute("questitemindex", index)
		self:SetAttribute("item", self:GetAttribute("questitem" .. index))
	end
]]);
-- Puts the items for the target on the button. Without any the key does nothing.
app.UpdateTargetQuestItem = function()
	if InCombatLockdown() then return; end
	local itemIDs = GetQuestItemsForUnit("target");
	-- The same items again keep their turn, e.g. for the next NPC of the same kind
	local key = table.concat(itemIDs, ",");
	if TargetButton.key == key then return; end
	TargetButton.key = key;
	for i,itemID in ipairs(itemIDs) do
		TargetButton:SetAttribute("questitem" .. i, "item:" .. itemID);
	end
	TargetButton:SetAttribute("questitemcount", #itemIDs);
	TargetButton:SetAttribute("questitemindex", 0);
	TargetButton:SetAttribute("item", itemIDs[1] and ("item:" .. itemIDs[1]) or nil);
end
-- Runs before the item is used. Outside of combat that's all it takes, so nothing is done each time the target changes.
TargetButton:SetScript("PreClick", app.UpdateTargetQuestItem);

-- Adds which items the key uses to the tooltip of the target, the next one first. Not in combat, where the button can
-- hold the items of another target.
app.AddTargetQuestItemToTooltip = function(tooltip, guid)
	if InCombatLockdown() then return; end
	local key = GetBindingKey(TARGET_BINDING);
	if not key then return; end
	local targetGUID = UnitGUID("target");
	if not targetGUID or issecretvalue(targetGUID) or targetGUID ~= guid then return; end
	app.UpdateTargetQuestItem();
	local itemIDs = GetQuestItemsForUnit("target");
	local count = #itemIDs;
	if count == 0 then return; end
	local used = TargetButton:GetAttribute("questitemindex") or 0;
	local links = {};
	for i=1,count do
		local itemID = itemIDs[(used + i - 1) % count + 1];
		links[i] = select(2, app.WOWAPI.GetItemInfo(itemID)) or ("item:" .. itemID);
	end
	tooltip:AddLine((rawget(app.L, "TARGET_QUEST_ITEM_TOOLTIP") or "Press %s to use %s"):format(GetBindingText(key), table.concat(links, " / ")));
end
