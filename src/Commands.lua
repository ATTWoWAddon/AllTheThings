---
--- Contains functionality to handle how slash/chat commands/links are implemented for ATT
--- Dependencies:
---

local _, app = ...
local InsertChatLink = app.WOWAPI.InsertChatLink;
local tonumber, ReloadUI = tonumber, ReloadUI

local ipairs,math_floor,type
	= ipairs,math.floor,type

-- Give a safe way to use HandleModifiedItemClick since Blizzard made it unsafe in 11.1.5
-- HandleModifiedItemClick now throws a Lua error when the link is not perfectly-handled
-- by LinkUtil.ExtractLink, so we need to test if that will break internally
app.HandleModifiedItemClick = function(link)
	if link then
		local _, linkOptions, _ = LinkUtil.ExtractLink(link)
		if linkOptions and HandleModifiedItemClick(link) then
			return true
		end
	end
end

-- Clickable ATT Chat Link Handling
local reports = {};
function app:SetupReportDialog(id, reportMessage, text, replace)
	-- Store some information for use by a report popup by id
	if not reports[id] or replace then
		-- print("Setup Report", id, reportMessage)
		reports[id] = {
			msg = reportMessage,
			-- FYI: Safely-handling secrets through here doesn't matter anyway since the EditBox:SetText method doesn't allow secrets! Cool
			text = (type(text) == "table" and app.TableConcatWithSecrets(text, "\n") or text)
		};
		return true;
	end
end
hooksecurefunc("SetItemRef", function(link, text)
	-- print("Chat Link Click",link,text:gsub("\|", "&"));
	-- if IsShiftKeyDown() then
	-- 	ChatEdit_InsertLink(text);
	-- else
	local type, info, data1, data2, data3 = (":"):split(link);
	-- print(type, info, data1, data2, data3)
	if type == "addon" and info == "ATT" then
		-- local op = link:sub(17)
		-- print("ATT Link",op)
		-- local type, paramA, paramB = (":"):split(data);
		-- print(type,paramA,paramB)
		if data1 == "search" then
			local cmd = data2 .. ":" .. data3;
			app.SetSkipLevel(2);
			local group = app.GetCachedSearchResults(app.SearchForLink, cmd, nil, {IgnoreCache=true})
			app.SetSkipLevel(0);

			if IsShiftKeyDown() then
				-- If this reference has a link, then attempt to preview the appearance or write to the chat window.
				local link = group.link or group.silentLink;
				if app.HandleModifiedItemClick(link) or (InsertChatLink and InsertChatLink(link)) then return true; end
			end

			app:CreateMiniListForGroup(group);
			return true;
		elseif data1 == "abandon" then
			-- Opens the game's abandon confirmation for a quest in the quest log
			local questID = tonumber(data2);
			if questID and app.ShowAbandonQuestPopup then
				app.ShowAbandonQuestPopup(questID);
			end
			return true;
		elseif data1 == "dialog" then
			-- Retrieves stored information for a report dialog and attempts to display the dialog if possible
			local popup = reports[data2];
			if popup then
				app:ShowPopupDialogToReport(popup.msg, popup.text);
				return true;
			end
		end
	end
end);

-- Chat Links
do
local LeftClickAtlas = CreateAtlasMarkup('NPE_LeftClick', 14, 13)
function app:Linkify(text, color, operation)
	-- Turns a bit of text into a colored link which ATT will attempt to understand
	return LeftClickAtlas.."|Haddon:ATT:"..operation.."|h|c"..color.."["..text.."]|r|h";
end
end
function app:SearchLink(group)
	if not group or type(group) ~= "table" then return end
	return app:Linkify(group.text or group.hash or UNKNOWN, app.Colors.ChatLink, "search:"..(group.searchKey or group.key or "?")..":"..(group[group.key] or "?"))
end
function app:RawSearchLink(field,id)
	return app:SearchLink(app.SearchForObject(field, id, "field"))
end
function app:WaypointLink(mapID, x, y, text)
	return "|cffffff00|Hworldmap:" .. mapID .. ":" .. math_floor(x * 10000) .. ":" .. math_floor(y * 10000)
		.. "|h[|A:Waypoint-MapPin-ChatIcon:13:13:0:0|a" .. (text or "") .. "]|h|r";
end
-- Add a simple way for other addons to pull a standalone ATT group derived from a link
app.GetLinkReference = function(link)
	-- don't try searching for an invalid link
	if app.Modules.RetrievingData.IsRetrieving(link) then
		return
	end
	-- Search for the Link in the database
	app.SetSkipLevel(2)
	local group = app.GetCachedSearchResults(app.SearchForLink, link, nil, {ShortCache=true})
	app.SetSkipLevel(0)
	return group
end

-- Define Chat Commands handling
app.ChatCommands = { Help = {}, List = {}, Slash = {}, Windows = {} }
local function ChatCommand_Add(cmd, func, help)
	cmd = cmd and cmd:lower()
	if not cmd then return end

	if app.ChatCommands[cmd] then
		app.print("Duplicate Command",cmd)
		return
	end
	app.ChatCommands[cmd] = func
	local list = app.ChatCommands.List
	list[#list + 1] = cmd
	if help then
		if type(help) ~= "table" then
			app.print("Attempted to add a non-table Help for a Chat Command:",cmd)
		else
			app.ChatCommands.Help[cmd] = help
		end
	end
end
-- Adds a handled chat command for ATT
-- cmd : The lowercase string to trigger the command handler
-- func : The function which is run with provided 'args' from chat input when 'cmd' is used
-- info : (optional, WIP) An Info table which defines helpful information about using the command
--	info.Category : The group it's listed in on the Commands settings page: "Usability", "Maintenance" or "Debugging".
--		Only "Usability" is shown without Advanced Options. Defaults to "Maintenance"
app.ChatCommands.Add = function(cmd, func, help)
	if not cmd or cmd == "" then error("Must supply an Add Chat Command name") end
	if type(func) ~= "function" then error("Attempted to add a non-function handler for a Chat Command: "..cmd) end
	if type(cmd) == "table" then
		for _,alias in ipairs(cmd) do
			ChatCommand_Add(alias, func, help)
		end
	else
		ChatCommand_Add(cmd, func, help)
	end
end
-- Removes a handled chat command for ATT
-- cmd : The lowercase string command whose handler will be removed
app.ChatCommands.Remove = function(cmd)
	if not cmd or cmd == "" then error("Must supply a Remove Chat Command name") end
	app.ChatCommands[cmd:lower()] = nil
	app.ChatCommands.Help[cmd:lower()] = nil
end
-- Commands are registered before the localized strings are loaded, so their Help is resolved when shown.
-- The description is localized through a COMMANDS_<COMMAND>_HELP string, when one exists.
app.ChatCommands.GetLocalizedHelp = function(cmd, help)
	if not help then return end
	local L = app.L
	local usage = help[1]
	if usage then
		local args = usage:match("^Usage ?: (.*)$")
		local usageFormat = rawget(L, "COMMANDS_USAGE_FORMAT")
		if args and usageFormat then
			usage = usageFormat:format(args)
		end
	end
	local key = "COMMANDS_" .. cmd:gsub("[^%w]", "_"):upper() .. "_HELP"
	local description = rawget(L, key)
	-- Window commands share the generic "Toggles the %s window." string.
	if not description and help.SettingsName then
		local toggles = rawget(L, "COMMANDS_TOGGLES")
		if toggles then description = toggles:format(help.SettingsName) end
	end
	return usage, description
end
-- Prints the Help information for a given command
-- cmd : The command's Help to print
app.ChatCommands.PrintHelp = function(cmd)
	cmd = cmd and cmd:lower()
	if cmd then
		if not app.ChatCommands[cmd] then
			app.print("Unknown Command:",cmd)
			return true
		end
		local allHelp = app.ChatCommands.Help;
		local help = allHelp[cmd]
		if help then
			local usage, description = app.ChatCommands.GetLocalizedHelp(cmd, help)
			if description then
				app.print(usage)
				for line in description:gmatch("[^\n]+") do
					app.print(line)
				end
			else
				for i,helpLine in ipairs(help) do
					app.print(i == 1 and usage or helpLine)
				end
			end
		else
			app.print("No Help provided for Command:",cmd)
		end
		return true
	end

	-- TODO: revise this to actually combine commands which are identical in the chat output & move base /att help here
	-- local allCommands = app.ChatCommands.List
	-- table.sort(allCommands);
	-- local allSlash = app.ChatCommands.Slash
	-- table.sort(allSlash);
	-- app.print("Full Command List:");
	-- for _,slash in ipairs(allSlash) do
	-- 	print(slash);
	-- end
	-- for _,command in ipairs(allCommands) do
	-- 	print("/att " .. command);
	-- end
	return true
end

-- Allows a user to use /att report-reset
-- to clear all generated Report dialog IDs so that they may be re-generated within the same game session
app.ChatCommands.Add("report-reset", function(args)
	wipe(reports)
	app.HandleEvent("OnReportReset")
	return true
end, {
	Category = "Maintenance",
	"Usage : /att report-reset",
	"Allows resetting the tracking of displayed Dialog reports such that duplicate reports can be repeated in the same game session.",
})
-- Allows a user to use /att debug-print
-- to enable Debug Printing of any PrintDebug messages
app.ChatCommands.Add("debug-print", function(args)
	app.Debugging = not app.Debugging
	app.print("Debug Printing:",app.Debugging and "ACTIVE" or "OFF")
	return true
end, {
	Category = "Debugging",
	"Usage : /att debug-print",
	"Allows toggling debug printing within ATT",
})
-- Allows a user to use /att debug-events
-- to enable Debug Printing of Event messages
app.ChatCommands.Add("debug-events", function(args)
	app.HandleEvent("OnToggle-DebugEvents")
	app.print("Debug Events:",app.DebuggingEvents and "ACTIVE" or "OFF")
	-- debug prints may/not be toggled due to this, so print status anyway
	app.print("Debug Printing:",app.Debugging and "ACTIVE" or "OFF")
	return true
end, {
	Category = "Debugging",
	"Usage : /att debug-events",
	"Allows toggling the debug printing and monitoring of all game events that ATT handles.",
})
-- Allows a user to use /att timing [start|stop|report|reload]
-- to record where ATT spends its time (see lib/Timing.lua)
app.ChatCommands.Add("timing", function(args)
	local Timing = app.Timing
	local action = args[1] and args[1]:lower()
	if action == "start" then
		Timing.Start()
	elseif action == "stop" then
		Timing.Stop()
	elseif action == "report" then
		-- A number is how many rows to show, and 'memory' sorts by memory allocated instead of time.
		-- Anything else is text the name of a row must have in it to be shown
		local rows, sortBy, filter
		for i=2,#args do
			local arg = args[i]:lower()
			if arg == "memory" then
				sortBy = arg
			elseif tonumber(arg) then
				rows = tonumber(arg)
			else
				filter = filter and (filter .. " " .. arg) or arg
			end
		end
		Timing.Report(rows, sortBy, filter)
	elseif action == "reload" then
		Timing.StartOnNextLoad()
		ReloadUI()
	else
		return app.ChatCommands.PrintHelp("timing")
	end
	return true
end, {
	Category = "Debugging",
	"Usage : /att timing [start|stop|report [rows] [memory] [text]|reload]",
	"Records where ATT spends its time, to help find what makes the game stutter.",
	"start: starts (or restarts) a recording. stop: stops it.",
	"report: prints the largest totals. Add a number for more rows, 'memory' to sort by memory allocated, and any other text to only see the rows with it in their name.",
	"reload: reloads the UI and records from the start of loading.",
})
-- Allows a user to use /att memory [rows]
-- to see an estimate of where ATT's memory sits (see lib/Memory.lua)
app.ChatCommands.Add("memory", function(args)
	if args[1] and args[1]:lower() == "reads" then
		app.Memory.TrackReadsOnNextLoad()
		ReloadUI()
		return true
	end
	if args[1] and (args[1]:lower() == "holders" or args[1]:lower() == "leaked") then
		app.Memory.Holders(args[1]:lower() == "leaked")
		return true
	end
	app.Memory.Report(tonumber(args[1]))
	return true
end, {
	Category = "Debugging",
	"Usage : /att memory [rows|reads|holders|leaked]",
	"Estimates where ATT's memory sits and shows it in a box to copy from. The game may stutter for a few seconds.",
	"Add a number for more rows in each section.",
	"reads: reloads the UI and records which search cache lists get asked for, which the next report then shows.",
	"holders: shows what still refers to the Mini Lists kept for maps which are no longer shown.",
	"leaked: the same, and takes apart the Mini Lists which were released but are still in memory, to show which of their Things something holds. Reload the UI afterwards.",
})
-- Add a Command that lets players toggle how ATT loads to potentially facilitate script timeout restrictions
app.ChatCommands.Add("use-progressive-loading", function(args)
	-- Progressive is the default, so anything other than Instant (0) switches to Instant
	local newLoadStyle = AllTheThingsSavedVariables.LoadStyle == 0 and 1 or 0
	AllTheThingsSavedVariables.LoadStyle = newLoadStyle
	-- ATT Loading Style : [Progressive/Instant]
	app.print(newLoadStyle == 1 and (UNIT_NAMEPLATES_THREAT_DISPLAY_PROGRESSIVE or "Progressive") or (SPELL_CAST_TIME_INSTANT_NO_MANA or "Instant"),(LFG_LIST_LOADING or "Loading..."))
	app.print("/rl ->",RELOADUI)
	return true
end, {
	Category = "Maintenance",
	"Usage : /att use-progressive-loading",
	"Allows changing some load behavior of ATT to spread out the load sequence across many more game frames, potentially allowing successful loading in some game environments or locations where tighter addon restrictions may temporarily exist.",
})
local ForceDebugPrint
app.AddEventHandler("OnToggle-DebugEvents", function()
	app.DebuggingEvents = not app.DebuggingEvents
	app.events.__ToggleOnEventFunc()
	-- enable/disable Debugging for prints if not already enabled
	if app.DebuggingEvents then
		if not app.Debugging then
			ForceDebugPrint = true
			app.Debugging = true
		end
	else
		if ForceDebugPrint and app.Debugging then
			ForceDebugPrint = nil
			app.Debugging = nil
		end
	end
end, true)

-- Allows a user to open a popout window for their target via /att [t|target]
app.ChatCommands.Add({"t", "target"}, function(args)
	local guid = UnitGUID("target");
	if guid and not app.WOWAPI.issecretvalue(guid) then
		local npcID = select(6, ("-"):split(guid))
		if npcID then
			app.CreatePopoutForSearch("n:" .. npcID)
		end
	end

	return true
end, {
	Category = "Usability",
	"Usage : /att [t|target]",
	"Allows opening a popout window for your targeted NPC",
})

-- Allows adding a direct slash command(s) to the game
-- NOTE: This is not super desirable to add so many slash commands.
-- Please use app.ChatCommands.Add if possible to add a typical /att [command] [params] structured command with common handling
local function AddSlashCommands(commands, func)
	if not commands or type(commands) ~= "table" or not commands[1] then
		error("Cannot add Slash Command -- Invalid command alias array provided")
	end
	local commandRoot = "ATT"..commands[1]:upper()
	if not func or type(func) ~= "function" then
		error(("Cannot add Slash Command for root %s -- Invalid call function provided"):format(tostring(commandRoot)))
	end
	-- Assign the function to the cmd list root
	SlashCmdList[commandRoot] = func
	-- Then assign the aliases
	local cmd
	local slash = app.ChatCommands.Slash
	for i=1,#commands do
		cmd = commands[i]:lower()
		commands[i] = cmd
		_G["SLASH_"..commandRoot..i] = "/"..cmd
		slash[#slash + 1] = "/"..cmd
	end
end
app.AddSlashCommands = AddSlashCommands

do
	local __ItemLinkCache = {}
	local function StoreLinks(link)
		__ItemLinkCache[#__ItemLinkCache + 1] = link
		return "\x1F" .. #__ItemLinkCache
	end
	app.ParseCommandArgsAndParams = function(msg)
		wipe(__ItemLinkCache);

		-- Step 0: Plain-text quest links ("[[90] Quest Name (12345)]", used for quests outside the quest log) become "quest:12345"
		msg = msg:gsub("%[%[%d+%] .-%((%d+)%)%]", "quest:%1")

		-- Step 1: Replace links with tokens
		msg = msg:gsub("|c[%xnIQ:]+|H[a-z]+:%d+:.-|h%[.-%]|h|r", StoreLinks)
		-- app.PrintDebug("tokenized",msg)
		-- Step 2: Split by spaces
		local args = { (" "):split(msg) }

		-- Step 3: Replace tokens with original item links
		local customArg, customValue;
		local tonumber = tonumber
		for i, v in ipairs(args) do
			customArg = tonumber(v:match("\x1F(%d+)"))
			if customArg then
				args[i] = __ItemLinkCache[customArg];
			end
		end

		-- Step 4: Parse the Params
		-- The first arg is always the command
		local params = {};
		for i=1,#args do
			customArg, customValue = ("="):split(args[i]);
			params[customArg] = customValue or true;
		end
		return args, params;
	end
end

-- Keep macros using /att mapID working. Warn once per UI session so a
-- frequently used macro doesn't repeat the deprecation message in chat.
local warnedAboutMapID
AddSlashCommands({"att","allthethings","attc"}, function(cmd)
	-- app.PrintDebug("root command:",cmd)
	if cmd == "" then
		app:GetWindow("Prime"):Toggle();
		return true
	end

	local args,params = app.ParseCommandArgsAndParams(cmd)
	-- app.PrintTable(args)
	-- app.PrintTable(params)

	local cmd = args[1]:lower()
	-- Remove the first arg from args, within this context, it is the command and does not need to be passed to the Command itself
	tremove(args, 1)
	local commandFunc = app.ChatCommands[cmd]
	if commandFunc then
		local help = args[1] == "help"
		if help then return app.ChatCommands.PrintHelp(cmd) end
		return commandFunc(args, params)
	elseif cmd == "help" then
		return app.ChatCommands.PrintHelp(args[1])
	elseif cmd then
		-- Only the legacy slash command is deprecated. Search links have
		-- their own aliases and must never print a warning when opened.
		local legacyID = cmd:match("^mapid:(.*)$")
		local view = legacyID or cmd:match("^uimapid:(.*)$")
		if view then
			local id = tonumber(view)
			if legacyID and id and not warnedAboutMapID then
				warnedAboutMapID = true
				app.print(app.L.COMMANDS_DEPRECATED:format("/att mapID:" .. id, "/att UiMapID:" .. id))
			end
			app.ToggleMiniListForCurrentZone(id)
			return true
		end
		-- Search for the Link in the database
		if app.CreatePopoutForSearch(cmd) then
			return true
		end
		app.print("Unknown Command: ", cmd, app.TableConcat(args, nil, "", " "));
		return
	end
end, {	-- TODO: currently this help is inaccessible. move it into the base help functionality eventually
	"Usage : /att [<CMD>] [help] [PARAM=VAL|...]",
	"Root slash command for ATT. Opens the Main list if no Command is provided",
})
