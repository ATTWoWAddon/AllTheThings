--- Generators and literal snippets for parser initialization.
---@class ATTInitTemplates
---@field GenerateShouldExcludeFromTooltipForBuffs fun(first: SpellID, ...: SpellID): ATTLuaExpression # Generates buff-based tooltip exclusion.
---@field GenerateCompareOtherKey fun(itemID: ItemID): ATTLuaExpression # Generates a comparison with another item count.
---@field ClassORRaceRequirements string # Literal initializer treating class and race requirements as alternatives.
---@field CELESTIAL_DUNGEON_DIFFICULTY_BUFFS? string # Initializer for the active celestial dungeon buff.

--- Registry of functions generating references to export snippets.
---@class ATTFunctionTemplates
---@field OnInit ATTInitTemplates # Initializer snippets and generators.
---@field GenerateOnTooltipSpellOnCooldown fun(spellID: SpellID): ATTLuaExpression # Generates a spell cooldown status tooltip.
---@field GenerateOnTooltipSpellCooldownRemaining fun(spellID: SpellID): ATTLuaExpression # Generates a remaining cooldown tooltip.
---@field GenerateOnUpdateIsOnQuestVisibleOverride fun(questID: QuestID): ATTLuaExpression # Generates a quest-based visibility update.
---@field GenerateOnUpdateRemovedWithPhase fun(phaseID: ATTPhaseID, rwp: integer): ATTLuaExpression # Generates a phase-based removal update.
---@field GenerateOnUpdateForRepeatableQuestClassicReputationWithCost fun(repPerTurnIn: number, count?: number): ATTLuaExpression # Generates standard reputation turn-in updates.
---@field GenerateOnUpdateForRepeatableQuestBuddyReputationWithCost fun(repPerTurnIn: number, count?: number): ATTLuaExpression # Generates friendship reputation turn-in updates.

---@type ATTFunctionTemplates
FUNCTION_TEMPLATES = {
	OnInit = {
		--- Registers a tooltip exclusion initializer for a nonempty dense set of buff IDs.
		---@param ... SpellID # Buff IDs; nil gaps are unsupported.
		---@return ATTLuaExpression reference # Reference to the registered initializer.
		GenerateShouldExcludeFromTooltipForBuffs = function(...)
			local buffs = {...};
			local OnInitName = "ShouldExcludeFromTooltipForBuffs_"..table.concat(buffs, "_")
			ExportDB.OnInitDB[OnInitName] = [[~function(t)
				local buffs={[]] .. table.concat(buffs, "]=1,[") .. [[]=1};
				t.ShouldExcludeFromTooltipHelper = function(t)
					local getBuff = _.WOWAPI.GetBuffDataByIndex;
					if not getBuff then return true; end
					local target = UnitExists("mouseover") and "mouseover" or "target";
					for i=1,10,1 do
						local aura = getBuff(target, i);
						if not _.WOWAPI.issecretvalue(aura) then
							if not aura then break; end
							local id = aura.spellId;
							if not _.WOWAPI.issecretvalue(id) and buffs[id] then return false; end
						end
					end
					return true;
				end
				return t;
			end]];
			return [[_.OnInitDB.]]..OnInitName..[[]]
		end,
		ClassORRaceRequirements = [[function(t)
			if _.indexOf(t.races, _.RaceIndex) then
				t.c_disp = t.c
				t.c = nil;
			elseif _.indexOf(t.c, _.ClassIndex) then
				t.r_disp = t.races
				t.races = nil;
			end
			return t;
		end]],
		--- Registers an initializer comparing the current and another item count.
		---@param itemID ItemID # Other item ID to count.
		---@return ATTLuaExpression reference # Reference to the registered initializer.
		GenerateCompareOtherKey = function(itemID)
			local OnInitName = "GenerateCompareOtherKey_" .. itemID;
			ExportDB.OnInitDB[OnInitName] = [[~function(t)
				t.otherItemID = ]] .. itemID .. [[;
				t.GetItemCount = function(t)
					return ]] .. WOWAPI_GetItemCount("t.itemID") .. [[ + ]] .. WOWAPI_GetItemCount("t.otherItemID") .. [[;
				end
				return t;
			end]];
			return [[_.OnInitDB.]]..OnInitName..[[]]
		end
	},
	-- Generates an OnTooltip function into ExportDB.OnTooltipDB to return the cooldown status of a
	-- custom SpellID
	--- Registers a tooltip showing whether a spell cooldown is available.
	---@param spellID SpellID # Spell whose cooldown is shown.
	---@return ATTLuaExpression reference # Reference to the registered tooltip.
	GenerateOnTooltipSpellOnCooldown = function(spellID)
		local OnTooltipName = "IsSpellOnCooldown_"..spellID
		ExportDB.OnTooltipDB[OnTooltipName] = [[~function(t,tooltipInfo)
			if _.IsSpellKnownHelper(]]..spellID..[[) then
				local n=t.name or RETRIEVING_DATA
				local start = _.WOWAPI.GetSpellCooldown(]]..spellID..[[)
				if _.WOWAPI.issecretvalue(start) or not start then return end
				if start > 0 then
					tooltipInfo[#tooltipInfo+1] = { left = "Your "..n.." cooldown is unavailable." }
				else
					tooltipInfo[#tooltipInfo+1] = { left = "Your "..n.." cooldown is available." }
				end
			end
		end]]
		return [[_.OnTooltipDB.]]..OnTooltipName..[[]]
	end,
	-- Generates an OnTooltip function into ExportDB.OnTooltipDB which shows whether a known SpellID
	-- (including profession recipes) is ready, or how long until its cooldown is over
	--- Registers a tooltip showing a known spell's remaining cooldown.
	---@param spellID SpellID # Spell whose cooldown is shown.
	---@return ATTLuaExpression reference # Reference to the registered tooltip.
	GenerateOnTooltipSpellCooldownRemaining = function(spellID)
		local OnTooltipName = "SpellCooldownRemaining_"..spellID
		ExportDB.OnTooltipDB[OnTooltipName] = [[~function(t,tooltipInfo)
			local s = ]]..spellID..[[
			if not (_.CurrentCharacter.Spells[s] or _.IsSpellKnownHelper(s)) then return end
			local start, duration, enabled = _.WOWAPI.GetSpellCooldown(s)
			if _.WOWAPI.issecretvalue(start) or _.WOWAPI.issecretvalue(duration) then return end
			if enabled == false or enabled == 0 then return end
			local n = _.WOWAPI.GetSpellName(s) or RETRIEVING_DATA
			local remaining = (start and start > 0 and duration) and (start + duration - GetTime()) or 0
			if remaining > 0 then
				tooltipInfo[#tooltipInfo+1] = { left = n, right = _.WOWAPI.SecondsToTime(remaining), r = 1, g = 0.5, b = 0.5 }
			else
				tooltipInfo[#tooltipInfo+1] = { left = n, right = "Ready", r = 0.5, g = 1, b = 0.5 }
			end
		end]]
		return [[_.OnTooltipDB.]]..OnTooltipName..[[]]
	end,
	-- Generates an OnUpdate function into ExportDB.OnUpdateDB to assign the 'visible' field of the group to true based
	-- on whether the player is currently on the related QuestID
	-- Note: This is bad, don't use this! It overrides Filter logic.
	--- Registers an update that hides content when its quest is not active.
	---@param questID QuestID # Quest checked by the update.
	---@return ATTLuaExpression reference # Reference to the registered update.
	GenerateOnUpdateIsOnQuestVisibleOverride = function(questID)
		local OnUpdateName = "IsOnQuestVisibleOverride"..questID
		ExportDB.OnUpdateDB[OnUpdateName] = [[~function(t) if not C_QuestLog.IsOnQuest(]]..questID..[[) then t.visible = false; return true; end end]]
		return [[_.OnUpdateDB.]]..OnUpdateName..[[]]
	end,
	-- Generates an OnUpdate function into ExportDB.OnUpdateDB which marks the group as Removed From Game while the
	-- Unobtainable Filter for the provided phaseID is active, otherwise clears 'u' and assigns the provided 'rwp'
	--- Registers a phase-dependent removal update.
	---@param phaseID ATTPhaseID # Phase controlling the removal filter.
	---@param rwp integer # Removal build.
	---@return ATTLuaExpression reference # Reference to the registered update.
	GenerateOnUpdateRemovedWithPhase = function(phaseID, rwp)
		local OnUpdateName = "RemovedWithPhase"..phaseID.."_"..rwp
		ExportDB.OnUpdateDB[OnUpdateName] = [[~function(t)
			if _.Settings:GetUnobtainableFilter(]] .. phaseID .. [[) then
				t.u = ]] .. REMOVED_FROM_GAME .. [[;
				t.rwp = nil;
			else
				t.u = nil;
				t.rwp = ]] .. rwp .. [[;
			end
		end]];
		return [[_.OnUpdateDB.]]..OnUpdateName..[[]];
	end,
	--- Registers a repeatable quest update for standard reputation costs.
	---@param repPerTurnIn number # Reputation gained per turn-in.
	---@param count? number # Optional multiplier for the first cost entry.
	---@return ATTLuaExpression reference # Reference to the registered update.
	GenerateOnUpdateForRepeatableQuestClassicReputationWithCost = function(repPerTurnIn, count)
		local OnUpdateName = "OnUpdateRRQCR"..repPerTurnIn
		if count then
			OnUpdateName = OnUpdateName.."x"..count
			ExportDB.OnUpdateDB[OnUpdateName] = [[~function(t)
				local cost, maxReputation = t.cost, t.maxReputation;
				if cost and maxReputation then
					t.repPerTurnIn, t.remainingTurnIns, t.totalTurnIns = _.Modules.FactionData.CalculateRemainingTurnIns(_.WOWAPI.GetFactionCurrentReputation(maxReputation[1]), ]] .. repPerTurnIn .. [[, maxReputation[2]);
					cost[1][3] = t.remainingTurnIns * ]] .. count .. [[;
				end
			end]];
		else
			ExportDB.OnUpdateDB[OnUpdateName] = [[~function(t)
				local cost, maxReputation = t.cost, t.maxReputation;
				if cost and maxReputation then
					t.repPerTurnIn, t.remainingTurnIns, t.totalTurnIns = _.Modules.FactionData.CalculateRemainingTurnIns(_.WOWAPI.GetFactionCurrentReputation(maxReputation[1]), ]] .. repPerTurnIn .. [[, maxReputation[2]);
					cost[1][3] = t.remainingTurnIns;
				end
			end]];
		end
		return [[_.OnUpdateDB.]]..OnUpdateName..[[]];
	end,
	--- Registers a repeatable quest update for friendship reputation costs.
	---@param repPerTurnIn number # Reputation gained per turn-in.
	---@param count? number # Optional multiplier for the first cost entry.
	---@return ATTLuaExpression reference # Reference to the registered update.
	GenerateOnUpdateForRepeatableQuestBuddyReputationWithCost = function(repPerTurnIn, count)
		local OnUpdateName = "OnUpdateRRQBR"..repPerTurnIn
		if count then
			OnUpdateName = OnUpdateName.."x"..count
			ExportDB.OnUpdateDB[OnUpdateName] = [[~function(t)
				local cost, maxReputation = t.cost, t.maxReputation;
				if cost and maxReputation then
					local info = _.WOWAPI.GetFriendshipReputation(maxReputation[1]);
					if info then
						t.repPerTurnIn, t.remainingTurnIns, t.totalTurnIns = _.Modules.FactionData.CalculateRemainingTurnIns(info.standing, ]] .. repPerTurnIn .. [[, info.maxRep);
						cost[1][3] = t.remainingTurnIns * ]] .. count .. [[;
					end
				end
			end]];
		else
			ExportDB.OnUpdateDB[OnUpdateName] = [[~function(t)
				local cost, maxReputation = t.cost, t.maxReputation;
				if cost and maxReputation then
					local info = _.WOWAPI.GetFriendshipReputation(maxReputation[1]);
					if info then
						t.repPerTurnIn, t.remainingTurnIns, t.totalTurnIns = _.Modules.FactionData.CalculateRemainingTurnIns(info.standing, ]] .. repPerTurnIn .. [[, info.maxRep);
						cost[1][3] = t.remainingTurnIns;
					end
				end
			end]];
		end
		return [[_.OnUpdateDB.]]..OnUpdateName..[[]];
	end,
};
ExportDB.OnTooltipDB = {
	-- #if BEFORE CATA
	DesolaceCentaurs = [[~function(t, tooltipInfo)
		local reputation = t.reputation;
		if reputation > 0 and reputation < ]] .. HONORED .. [[ then
			_.Modules.FactionData.AddReputationTooltipInfo(tooltipInfo, reputation, "Kill Centaurs to Honored.", 20, ]] .. HONORED .. [[);
		end
	end]],
	-- #endif
	Ravenholdt = [[~function(t, tooltipInfo)
		local reputation = t.reputation;
		if reputation < 42000 then
			-- #if AFTER TBC
			if reputation < 20999 then
				tooltipInfo[#tooltipInfo+1] = { left = " * PROTIP: Do NOT turn in Heavy Lockboxes until max Honored!", r = 1, g = 0.5, b = 0.5 }
				_.Modules.FactionData.AddReputationTooltipInfo(tooltipInfo, reputation, "Kill Arathi Syndicate", 5, 20999);
			else
				tooltipInfo[#tooltipInfo+1] = { left = " * PROTIP: Bring a stack of Repair Bots with you.", r = 0.5, g = 1, b = 0.5 }
				_.Modules.FactionData.AddReputationTooltipInfoWithMultiplier(tooltipInfo, reputation, "Turn in Heavy Junkboxes.", 75, 42000, 5);
			end
			-- #else
			tooltipInfo[#tooltipInfo+1] = { left = " * PROTIP: Bring a stack of Repair Bots with you.", r = 0.5, g = 1, b = 0.5 }
			_.Modules.FactionData.AddReputationTooltipInfoWithMultiplier(tooltipInfo, reputation, "Turn in Heavy Junkboxes.", 50, 42000, 5);
			-- #endif
		end
	end]],
	-- #if BEFORE CATA
	-- Runecloth Turn ins were removed with Cataclysm.
	RuneclothTurnIns = [[~function(t, tooltipInfo)
		local reputation = t.reputation;
		if reputation < 42000 then
			_.Modules.FactionData.AddReputationTooltipInfo(tooltipInfo, reputation, "Runecloth Turn Ins",
		-- #if AFTER TBC
			75,
		-- #else
			50,
		-- #endif
			42000);
		end
	end]],
	-- #endif
	IsSpellOnCooldown = [[~function(t,tooltipInfo)
		local s = t.spellID
		if _.IsSpellKnownHelper(s) then
			local n=t.name or RETRIEVING_DATA
			local start = _.WOWAPI.GetSpellCooldown(s)
			if _.WOWAPI.issecretvalue(start) or not start then return end
			if start > 0 then
				tooltipInfo[#tooltipInfo+1] = { left = "Your "..n.." cooldown is unavailable." }
			else
				tooltipInfo[#tooltipInfo+1] = { left = "Your "..n.." cooldown is available." }
			end
		end
	end]],
	-- TODO: use of this OnTooltip function should be converted into 'sourceAchievements' for proper integration with other logic
	WithRequiredAchievement = [[~function(t, tooltipInfo)
		if t.ach then tooltipInfo[#tooltipInfo+1] = { left = _.L.REQUIRES, right = t.ach.text } end
	end]],
	ShowHonoredKeyComparison = [[~function(t, tooltipInfo)
		local tooltip = _.ShowItemCompareTooltips(t.otherItemID);
		if _.Settings:GetUnobtainableFilter(]] .. TBC_PHASE_FOUR .. [[) then
			tooltip:AddLine("This is now available at Honored reputation.", 0.4, 0.8, 1, 1);
		else
			tooltip:AddLine("This will be available at Honored reputation after TBC Phase 4.", 0.4, 0.8, 1, 1);
		end
		tooltip:Show();
	end]],
}
ExportDB.OnClickDB = {
	-- Turns the normal right-click popout of a Thing into a popout of the 'ach' data instead
	-- NOTE: This is very misleading to the typical user as it's completely unclear as to why the popout
	-- is showing something completely different from what they expected
	-- TODO: I believe with the expected intent for this, it probably isn't necessary to use this function and instead
	-- have the 'Source(s)' group within the popout include this Achievement data as a 'pre-requisite'...
	-- or maybe just use 'sourceAchievements' instead of this manual handler?
	PopoutLinkedAchievement = [[~function(row, button)
		if button == "RightButton" and row.ref.ach then
			_:CreateMiniListForGroup(row.ref.ach);
			return true;
		end
	end]]
}

-- #if ANYCLASSIC
local CELESTIAL_DUNGEON_DIFFICULTY_BUFFS_ID
-- #if BEFORE 5.5.3
CELESTIAL_DUNGEON_DIFFICULTY_BUFFS_ID = 1243929	-- Dominion of the Empress (Season 1)
-- #elseif BEFORE 5.5.5
CELESTIAL_DUNGEON_DIFFICULTY_BUFFS_ID = 1272162	-- Might of the Thunder King (Season 2 - Throne of Thunder)
-- #else
-- CELESTIAL_DUNGEON_DIFFICULTY_BUFFS_ID = TODO	-- TODO (Season 3 -Siege of Orgrimmar)
-- #endif
FUNCTION_TEMPLATES.OnInit.CELESTIAL_DUNGEON_DIFFICULTY_BUFFS
= FUNCTION_TEMPLATES.OnInit.GenerateShouldExcludeFromTooltipForBuffs(CELESTIAL_DUNGEON_DIFFICULTY_BUFFS_ID)
-- #endif
