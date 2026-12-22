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
local _, app = ...;

-- Global locals
local ipairs, CreateFrame, InCombatLockdown, IsModifierKeyDown, UIParent
	= ipairs, CreateFrame, InCombatLockdown, IsModifierKeyDown, UIParent;
local GetItemCount, GetItemSpell = app.WOWAPI.GetItemCount, app.WOWAPI.GetItemSpell;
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
	if InCombat then HideButton(); end
end);
