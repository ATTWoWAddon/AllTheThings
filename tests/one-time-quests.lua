-- Run from the repository root with lua5.1 tests/one-time-quests.lua
-- Check once-per-account quest visibility during updates, chain tooltips and queued waypoints.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Load the actual class rules without starting the WoW UI or its event handlers.
local function section(path, first, after)
	local file = assert(io.open(root .. "/" .. path, "r"))
	local source = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	local start = assert(source:find(first, 1, true), first)
	return source:sub(start, assert(source:find(after, start, true), after) - 1)
end
local quests = "src/Classes/Quests.lua"
local rules = section("src/DataHandling.lua", "local Visibility = {", "local function Visibility_ForceShow")
	.. section("src/Modules/Collection.lua", "local CollectionState = {", "app.CollectionState =")
	.. section(quests, "local function IsQuestChainRow", "local QuestsWhichDeterminedCost")
	.. section(quests, "local function IsNestedQuestCollectible", "local Wrap = app.WrapObject")
	.. [[return IsOneTimeQuestUnavailable, GetQuestVisibilityHandler,
		IsNestedQuestCollectible, OnSetVisibilityForNestedQuest, CollectionState]]

-- The two distinct GUIDs model the player and a known alt. The Warband cache
-- has no completing character even if the player counts its shared credit.
local tracking = { Quests = true, CharacterUnlocks = true }
local settings = { Collectibles = tracking, AccountWide = {} }
local quest = { questID = 52005, CollectibleType = "Quests", __type = "Quest" }
local owners, characters = {}, { alt = {}, scan = { isWarbandCache = true } }
local active, credit
local function IsActive() return active end
local function GetCredit() return credit end
-- Waypoint sources use the database hierarchy, but the click belongs to
-- the displayed row. Use ATT's parent walk to find its window.
local relative = section("src/base.lua", "local function GetRawRelativeField(", "app.GetRelativeRawWithField =")
local app = {
	GUID = "player", Settings = settings,
	TypicalCharacterCollected = GetCredit,
}
local loadParents = assert(loadstring(relative .. "return GetRelativeRawWithField, GetRawRelativeField"))
app.GetRelativeRawWithField, app.GetRawRelativeField = setfenv(loadParents, { app = app, rawget = rawget })()
local loadRules = assert(loadstring(rules, "@one-time quest rules"))
setfenv(loadRules, setmetatable({
	app = app, CACHE = "Quests", OneTimeQuests = owners, ATTCharacterData = characters,
	C_QuestLog_IsOnQuest = IsActive,
}, { __index = _G }))
local unavailable, getVisibilityHandler, counts, showStep, state = loadRules()

-- Only another real character can consume the completion. Current play wins.
owners[quest.questID] = false
credit = state.CollectedByAnyCharacter
assert(not unavailable(quest), "account credit alone does not identify an owner")
for _,owner in ipairs({ "scan", "deleted", "player" }) do
	owners[quest.questID] = owner
	assert(not unavailable(quest), owner)
end
owners[quest.questID] = "alt"
active = true
assert(not unavailable(quest), "the quest is in the log")
active, credit = false, state.Direct
assert(not unavailable(quest), "direct credit takes precedence")
credit = nil

-- The normal list only keeps the path with +Locked. The reason remains available to search.
quest.isOneTimeQuestUnavailable = unavailable(quest)
assert(quest.isOneTimeQuestUnavailable and not getVisibilityHandler(), "hidden by default")
tracking.QuestsLocked = true
local show = assert(getVisibilityHandler(), "+Locked enables the visibility check")
assert(show(quest) == app.Visibility.ShowWithParents, "show the path without credit")

-- Use the real full and incremental update passes. Only incomplete collectibles
-- and rows with their own visibility rule should appear in these lists.
local function LoadQuestUpdates()
	local function Accept() return true end
	local function Ignore() end
	local startFilters
	local function Register(event, callback)
		if event == "OnStartup" then startFilters = callback end
	end
	local data = {
		Settings = { Collectibles = tracking, Get = Ignore },
		Modules = { Filter = { Get = { ItemUnbound = Ignore }, Filters = {} } },
		AddEventHandler = Register, GroupFilter = Accept, ShowTrackableThings = Ignore,
		DefaultGroupFilter = Ignore, DefaultThingFilter = Ignore,
		GroupVisibilityFilter = Ignore, CollectedItemVisibilityFilter = Ignore,
		GetRelativeRawWithField = app.GetRelativeRawWithField, GetRawRelativeField = app.GetRawRelativeField,
		RecursiveDirectGroupRequirementsFilter = Accept,
	}
	local update = section("src/base.lua", "app.ForceShowUpdate =", "app.ReturnTrue =")
		.. section("src/DataHandling.lua", "local DefaultGroupVisibility", "-- Pausable Updates")
	local loadUpdate = assert(loadstring(update, "@quest list updates"))
	setfenv(loadUpdate, setmetatable({ app = data, GetTimePreciseSec = os.clock }, { __index = _G }))()
	startFilters()
	return data
end

local function CheckLockedQuestUpdates(data)
	-- Turning in 333 completes Stormwind's last collectible. The sibling
	-- 65047 still needs the full path, without adding to the denominator.
	local city = {}
	local quests = { parent = city }
	local locked = { questID = 65047, isOneTimeQuestUnavailable = true, OnSetVisibility = show, parent = quests }
	local other = { questID = 333, collectible = true, parent = quests }
	city.g, quests.g = { quests }, { locked, other }
	data.TopLevelUpdateGroup(city)
	assert(locked.visible and city.total == 1 and city.progress == 0, "one collectible left")
	other.collected = true
	data.DirectGroupUpdate(other)
	assert(city.visible and quests.visible and locked.visible, "keep the +Locked path after turning in 333")
	assert(not other.visible and city.progress == 1 and city.total == 1, "only 333 counts")
	locked.isOneTimeQuestUnavailable = nil
	data.DirectGroupUpdate(locked)
	assert(not locked.visible and not quests.visible and not city.visible, "release the last locked path")

	-- The quest tracker lists follow-ups separately from its own progress.
	-- Adding the restriction back should still reopen both parents.
	quests.sourceIgnored = true
	data.TopLevelUpdateGroup(city)
	locked.isOneTimeQuestUnavailable = true
	data.DirectGroupUpdate(locked)
	assert(city.visible and quests.visible and locked.visible, "show the follow-up path again")
	assert(city.total == 0 and city.progress == 0, "follow-ups add no progress to their parent")
end

-- The Tracker sets ForceShowUpdate on active quests and log headers.
-- Here only the cloak counts, so collecting its appearance leaves no progress
-- to keep either row visible after the follow-up section closes.
local function CheckTrackerReward(data)
	local area = { OnUpdate = data.ForceShowUpdate }
	local activeQuest = { questID = 13868, OnUpdate = data.ForceShowUpdate, parent = area }
	local followUps = { sourceIgnored = true, parent = activeQuest }
	local nextQuest = { questID = 13876, parent = followUps }
	local cloak = { itemID = 56623, collectible = true, parent = nextQuest }
	area.g, activeQuest.g = { activeQuest }, { followUps }
	followUps.g, nextQuest.g = { nextQuest }, { cloak }
	data.TopLevelUpdateGroup(area)
	assert(area.visible and activeQuest.visible and followUps.visible and cloak.visible, "reward still available")

	cloak.collected = true
	data.DirectGroupUpdate(cloak)
	assert(area.visible and activeQuest.visible, "keep the active quest and its log header")
	assert(not followUps.visible and not nextQuest.visible and not cloak.visible, "hide completed follow-ups")
	assert(followUps.progress == 1 and followUps.total == 1, "credit the follow-up reward")
	assert(activeQuest.total == 0 and activeQuest.progress == 0, "exclude follow-ups from the active quest")
end

local updates = LoadQuestUpdates()
CheckLockedQuestUpdates(updates)
CheckTrackerReward(updates)
settings.AccountWide.Quests = true
assert(not unavailable(quest), "account-wide quests")
quest.characterUnlock = true
assert(unavailable(quest), "unlock tracking is independent")
quest.characterUnlock = nil

-- A hidden quest still needs its own tracking option, even with +Locked on.
settings.AccountWide.Quests = false
quest.CollectibleType = "QuestsHidden"
assert(not unavailable(quest), "hidden quest tracking off")
tracking.QuestsHidden = true
assert(unavailable(quest), "hidden quest tracking on")
quest.CollectibleType = "Quests"

-- Hover can run after the chain has restored the player's account settings.
settings.AccountWide.Quests = true
tracking.Quests, tracking.QuestsLocked = false, false
quest.window = { isQuestChain = true }
assert(unavailable(quest), "chain root")
quest.window, quest.__type = nil, "QuestNested"
quest.isOneTimeQuestUnavailable = unavailable(quest)
assert(not counts(quest), "exclude an unavailable step from the total")
assert(showStep(quest) == app.Visibility.ShowWithParents, "keep the chain readable")
local prerequisite = { questID = quest.questID, CollectibleType = "Quests", __type = "Quest" }
assert(not unavailable(prerequisite), "ordinary account tooltip")
assert(unavailable(prerequisite, quest), "the same prerequisite inside a character chain")

-- A hidden prerequisite in a chain has the same status on the root and on
-- the nested step. Outside the chain it still requires hidden quest tracking.
local chainRoot = {
	questID = 61183, sourceQuest = 61191, window = { isQuestChain = true }, CollectibleType = "QuestsHidden",
}
local hidden = { questID = chainRoot.sourceQuest, CollectibleType = "QuestsHidden" }
owners[hidden.questID], owners[chainRoot.questID] = "alt", "alt"
tracking.QuestsHidden = false
assert(not unavailable(chainRoot), "the root's own hidden quest still follows +HQT")
assert(unavailable(hidden, chainRoot), "chain root with +HQT disabled")
assert(unavailable(hidden, quest), "chain step with +HQT disabled")
assert(not unavailable(hidden), "the chain does not change normal tracking")
settings.AccountWide.CharacterUnlocks = true
local unlock = { questID = quest.questID, characterUnlock = true, window = chainRoot.window }
assert(not unavailable(unlock), "a shared unlock keeps its own credit at the root")

-- A link's search result supplies Contains. The hovered row supplies the
-- restriction and prerequisite icons, even after an external tooltip was cached.
local clone = section("src/Classes/base.lua", "local function CloneObject(", "local function ImportClassFunctions")
app.CloneObject = assert(loadstring(clone .. "return CloneObject"))()
local function NoOp() end
local function Incomplete() return "incomplete" end
-- Keep the real progress formatter. No client textures or color codes are
-- needed to check that an unavailable quest with one reward still shows 0/1.
local function FormatCount(progress, total) return progress .. "/" .. total end
local ui = section("src/UI/Window Definitions.lua", "local function GetCatalystIcon(", "app.GetIndicatorIcon =")
app.UI, settings.GetTooltipSetting = {}, NoOp
assert(loadfile(root .. "/lib/Table.lua"))("ATT", app)
local labels = { UNOBTAINABLE_ITEM_TEXTURES = { [0] = 374225 }, QUEST_UNAVAILABLE_ON_CHARACTER = "unavailable" }
local uiEnv = { app = app, L = labels, GetProgressColorText = FormatCount }
setfenv(assert(loadstring(ui)), setmetatable(uiEnv, { __index = _G }))()
app.GetCompletionIcon, app.GetBestMapForGroup = Incomplete, NoOp
local related = section(quests, "local function AddQuestInfoToTooltip(", "local function AddOneTimeQuestInfo(")
local loadRelated = assert(loadstring(related .. "return AddQuestInfoToTooltip"))
local addRelated = setfenv(loadRelated, {
	app = app, IsOneTimeQuestUnavailable = unavailable, IsRetrieving = NoOp,
})()
local function GetOwner(tooltip) return tooltip.owner end
local function NumLines() return 3 end
local function Search(result) return result end
local function Summarize(lines, result)
	lines.contents = result.g
	lines.blocked = result.isOneTimeQuestUnavailable
	lines.summary = app.GetProgressTextForTooltip(result)
	if result.sourceQuest then
		local source = { questID = result.sourceQuest, CollectibleType = "Quests", text = "Quest" }
		addRelated(lines, { source }, result)
	end
end
local function Attach(tooltip, lines) tooltip.lines = lines end
app.SetSkipLevel, app.GetCachedSearchResultsForTooltip = NoOp, Search
app.ProcessInformationTypesForExternalTooltips = Summarize
local module = "src/Modules/Tooltip.lua"
local attach = section(module, "local TooltipInfoCache = setmetatable", "local function WipeTooltipInfoCache")
	.. section(module, "local function AttachTooltipSearchResults(", "local AttachTypicalSearchResults")
local loadAttachment = assert(loadstring(attach .. "return AttachTooltipSearchResults"))
local env = { app = app, AttachTooltipInformation = Attach }
local attachTooltip = setfenv(loadAttachment, setmetatable(env, { __index = _G }))()
local function Hover(row, result)
	local tooltip = { GetOwner = GetOwner, NumLines = NumLines, owner = { ref = row } }
	attachTooltip(tooltip, result)
	assert(tooltip.ATT_AttachComplete and tooltip.lines, "attach the link's search result")
	return tooltip.lines
end
local accountLines = Hover(nil, prerequisite)
app.ActiveRowReference = quest
assert(Hover(quest, prerequisite).blocked, "the chain overrides the cached account status")
assert(not prerequisite.isOneTimeQuestUnavailable, "leave the shared search result unchanged")
assert(Hover(nil, prerequisite) == accountLines and not accountLines.blocked, "preserve comparison tooltips")
assert(app.ActiveRowReference == quest, "restore the hovered row")

-- The account search counts 71209, but the character can only collect its
-- mount. The chain keeps that reward without borrowing the alt's progress.
local mount = { mountID = 374247 }
local account = { questID = 71209, g = { mount }, progress = 1, total = 2 }
local chain = {
	questID = 71209, window = chainRoot.window, isOneTimeQuestUnavailable = true, progress = 0, total = 1,
}
app.ActiveRowReference = chain
local mountLines = Hover(chain, account)
assert(mountLines.contents[1] == mount and mountLines.blocked, "keep the mount and the restriction")
assert(mountLines.summary == "unavailable 0/1", "count only the uncollected mount")
assert(app.GetProgressTextForTooltip(chain) == mountLines.summary, "Objectives on and off agree")
assert(account.progress == 1 and account.total == 2, "leave the account search totals alone")
-- Outside the chain a list row may not have been updated yet. Its link
-- still supplies the progress for any independently collectible reward.
local ordinary = { questID = 71209, isOneTimeQuestUnavailable = true }
app.ActiveRowReference = ordinary
assert(Hover(ordinary, { progress = 0, total = 1 }).summary == "unavailable 0/1", "ordinary link progress")

-- With Objectives off, a link for an available quest must still show its
-- unavailable prerequisite in the character's chain, even in account mode.
local linked = { questID = 71197, sourceQuest = 71196, window = chainRoot.window }
owners[linked.sourceQuest] = "alt"
local result = { questID = linked.questID, sourceQuest = linked.sourceQuest }
app.ActiveRowReference = linked
assert(Hover(nil, result)[1].left == "incomplete [71196] Quest", "account tooltip before the chain")
local blockedIcon = app.UI.UnavailableOnCharacterIcon
assert(Hover(linked, result)[1].left == blockedIcon .. " [71196] Quest", "character prerequisite")
assert(Hover(nil, result)[1].left == "incomplete [71196] Quest", "no character status in the account cache")
-- A placeholder cannot provide the prerequisite, so RowOnEnter must still run.
local missing = { GetOwner = GetOwner, NumLines = NumLines, owner = { ref = linked } }
attachTooltip(missing, { questID = linked.questID, missing = true })
assert(missing.ATT_AttachComplete == nil and not missing.lines, "let the row supply missing details")

-- In the Nested layout 72743 loses its achievement and becomes a child
-- of 72746. The links should list the original rewards for each quest.
local first = { __type = "QuestNested", questID = 72743 }
local nextStep = { __type = "QuestNested", questID = 72746, g = { first } }
local contents = { { achievementID = 16789 } }
app.ActiveRowReference = first
assert(Hover(first, { questID = 72743, g = contents }).contents == contents, "keep the achievement")
app.ActiveRowReference = nextStep
local nextLines = Hover(nextStep, { questID = 72746, sourceQuest = 72743 })
assert(not nextLines.contents and nextLines[1].left == "incomplete [72743] Quest", "prerequisite only")
app.ActiveRowReference = nil

owners[quest.questID] = nil
quest.isOneTimeQuestUnavailable = unavailable(quest)
assert(counts(quest), "an ordinary step still counts")

-- Record targets instead of creating map pins. Only the presence of coordinates
-- matters here. Count them so alternate lookups run only when no pin was added.
local plotted, searches, sources = {}, {}, {}
local map
local function Plot(row)
	if not row.coords then return end
	plotted[row] = true
	map.__TomTomWaypointCount = map.__TomTomWaypointCount + 1
end
local function FindSource(_, id)
	searches[id] = true
	return sources[id] or {}
end
-- Run queued lookups immediately. No TomTom instance or frame updates are needed.
local function RunNow(method, ...) method(...) end
local waypoints = section("src/UI/Waypoints.lua",
	"local waypointRequest", "local function ResolveSourcePaths")
local loadWaypoints = assert(loadstring(waypoints, "@one-time quest waypoints"))
app.ThingKeys, app.EmptyTable = { questID = true, npcID = true, missionID = true, itemID = true }, {}
map = setmetatable({
	app = app, WaypointRunner = { Run = RunNow, OnEnd = NoOp }, SearchForObject = FindSource,
	ResolveSymbolicLink = NoOp, TryAddGroupWaypoints = Plot, wipe = NoOp,
}, { __index = _G })
setfenv(loadWaypoints, map)()
local blocked = {
	key = "questID", questID = 65047, visible = true, isOneTimeQuestUnavailable = true,
	coords = 840576002480, providers = { { "n", 44395 } },
}
local group = { visible = true, g = { blocked } }
app.AddTomTomWaypoint(group)
assert(not plotted[blocked], "group navigation skips an unavailable quest")
assert(not searches[blocked.questID], "alternate locations cannot restore the unavailable quest")
assert(not searches[44395], "the quest giver is skipped on group clicks")
local reward = { visible = true, coords = 840623006790 }
blocked.g = { reward }
app.AddTomTomWaypoint(group)
assert(plotted[reward] and not plotted[blocked], "an independent reward remains reachable")
app.AddTomTomWaypoint(blocked)
assert(plotted[blocked], "a direct click still plots the quest")
blocked.coords, blocked.g = nil, nil
app.AddTomTomWaypoint(blocked)
assert(searches[44395] and searches[blocked.questID], "a direct click can look up alternate locations")

-- Mission 2090 has no coordinates. Searching its visible unlock must not
-- reintroduce the spent quest through the unlock's parent or source parent.
local mission = { key = "missionID", missionID = 2090, visible = true }
local outpost = {
	key = "questID", questID = 53006, visible = true, isOneTimeQuestUnavailable = true,
	coords = 11610705002720, parent = mission,
}
local collected = { key = "questID", questID = 53751, visible = true, saved = true, parent = outpost }
mission.g, outpost.g = { outpost }, { collected }
sources[collected.questID] = { collected }
app.AddTomTomWaypoint(mission)
assert(searches[collected.questID] and not plotted[outpost], "skip the unlock's unavailable parent")

-- The item starting another quest may also point back to an unavailable source.
sources[162975] = { { sourceParent = outpost } }
app.AddTomTomWaypoint({ visible = true, qs = 162975 })
assert(searches[162975] and not plotted[outpost], "skip an unavailable starter source")
app.AddTomTomWaypoint(outpost)
assert(plotted[outpost], "the outpost quest is still a direct target")

-- In the 53007 chain, the starter's sourceParent points outside the window.
-- Both that path and a fresh search must follow the clicked row's settings.
local source = {
	key = "questID", questID = 53006, CACHE = "Quests", CollectibleType = "Quests",
	coords = outpost.coords, visible = true,
}
tracking.Quests = true
owners[source.questID] = "alt"
local followUp = { questID = 53007, window = chainRoot.window }
local step = { __type = "QuestNested", questID = 53006, parent = followUp, isOneTimeQuestUnavailable = true }
local starter = {
	key = "questID", questID = 53751, itemID = 162975, characterUnlock = true,
	visible = true, parent = step, sourceParent = source,
}
sources[53751] = { { parent = source } }
assert(not unavailable(source), "the database quest uses account settings")
app.AddTomTomWaypoint(starter)
assert(not plotted[source], "skip the unavailable source in a character chain")
sources[162975] = { starter }
app.AddTomTomWaypoint({ visible = true, qs = 162975, parent = followUp })
assert(not plotted[source], "the quest starter lookup also keeps the chain's settings")
app.AddTomTomWaypoint({ visible = true, sourceParent = source })
assert(plotted[source], "an ordinary account lookup still uses the same source")
plotted[source] = nil
app.AddTomTomWaypoint(source)
assert(plotted[source], "a direct click can still mark 53006")

-- In the Vesper chain the mallet's database parent is a hidden quest on
-- an NPC. Its chain step remains unavailable even when +HQT is disabled.
local smith = {
	key = "npcID", npcID = 171732, questID = 61229, CACHE = "Quests", CollectibleType = "QuestsHidden",
	coords = 15330593003140,
}
owners[smith.questID] = "alt"
sources[180858] = { { parent = smith } }
local mallet = { key = "itemID", itemID = 180858, parent = chainRoot, visible = true }
app.AddTomTomWaypoint(mallet)
assert(searches[180858] and not plotted[smith], "do not route the mallet back to the unavailable NPC")
-- A provider lookup opens its result at depth zero, but only a click on
-- the NPC itself should allow its unavailable coordinates.
sources[171732] = { smith }
app.AddTomTomWaypoint({ visible = true, parent = chainRoot, providers = { { "n", 171732 } } })
assert(searches[171732] and not plotted[smith], "a provider is not a direct selection")
mallet.parent = nil
app.AddTomTomWaypoint(mallet)
assert(plotted[smith], "the next click outside the chain uses the account setting")

-- Keep two clicks in the same frame. A pending starter lookup must not
-- inherit the next window's account tracking or add pins to its result.
local pending = {}
local function Enqueue(method, ...)
	pending[#pending + 1] = { method, ... }
end
local function RunNext()
	local job = table.remove(pending, 1)
	job[1](unpack(job, 2))
end
local function Drain()
	while #pending > 0 do RunNext() end
end
map.WaypointRunner.Run = Enqueue
local ordinaryQuest = { key = "questID", questID = 53007, visible = true, coords = 11610694002700 }
plotted[source] = nil
app.AddTomTomWaypoint(starter)
app.AddTomTomWaypoint(ordinaryQuest)
Drain()
assert(plotted[ordinaryQuest] and not plotted[source], "only the second click should mark 53007")
plotted[ordinaryQuest] = nil
app.AddTomTomWaypoint(ordinaryQuest)
app.AddTomTomWaypoint(starter)
Drain()
assert(not plotted[ordinaryQuest] and not plotted[source], "a chain click replaces the pending account route")

-- A lookup queued by the first frame must also expire before it can
-- use the second click's account settings to plot the hidden NPC.
plotted[smith], searches[171732] = nil, nil
app.AddTomTomWaypoint({ visible = true, parent = chainRoot, providers = { { "n", 171732 } } })
RunNext()
app.AddTomTomWaypoint(ordinaryQuest)
Drain()
assert(plotted[ordinaryQuest] and not searches[171732] and not plotted[smith], "discard a pending provider")
print("One-time quest tests passed")
