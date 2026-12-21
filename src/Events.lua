local _, app = ...;

--- @type function,function,function,function,function,function
local debugprofilestop, GetTimePreciseSec = debugprofilestop, GetTimePreciseSec
local pairs, setmetatable, print, type, pcall, tinsert
	= pairs, setmetatable, print, type, pcall, tinsert

-- Declare Custom Event Handlers
local EventHandlers = setmetatable({
	OnReady = {},
	OnRecalculate = {},
	OnRefreshCollections = {},
}, app.MetaTable.AutoTable)
-- Performance Tracking for Caching
if app.__perf then
	app.__perf.AutoCaptureTable(EventHandlers, "Events.EventHandlers");
end
app.AddEventHandler = function(eventName, handler, forceStart)
	if type(handler) ~= "function" then
		app.print("AddEventHandler was provided a non-function",handler)
		return
	end
	local handlers = EventHandlers[eventName]
	-- (where it is registered from, for the names in a Timing report)
	local Timing = app.Timing
	if Timing then Timing.NoteHandlerSource(handler) end
	if forceStart then
		tinsert(handlers, 1, handler)
	else
		handlers[#handlers + 1] = handler;
	end
	-- app.PrintDebug("Added Handler",handler,"@",#handlers,"in Event",eventName)
end
-- Wraps the provided raw handler in wrapper which then removes said handler from the event once it runs
app.AddEventHandlerOnce = function(eventName, handler, forceStart)
	local function wrapper(...)
		handler(...)
		app.RemoveEventHandler(wrapper)
	end
	app.AddEventHandler(eventName, wrapper, forceStart)
end
-- Runs immediately and wipes the set of Handlers assigned for a specific Event
app.RemoveAllEventHandlers = function(eventName)
	EventHandlers[eventName] = nil
end
local RemoveHandlers = {}
local function RemoveHandler(handler)
	if type(handler) ~= "function" then
		app.print("RemoveEventHandler was provided a non-function",handler)
		return
	end
	for eventName,handlers in pairs(EventHandlers) do
		local count = #handlers
		local shift = count
		while shift > 0 do
			if handler == handlers[shift] then
				-- app.PrintDebug("Remove Handler",handler,"@",shift,"/",#handlers,"in Event",eventName)
				break
			end
			shift = shift - 1
		end
		if shift > 0 then
			local next = shift + 1
			while shift < count do
				handlers[shift] = handlers[next]
				shift = shift + 1
				next = next + 1
			end
			handlers[#handlers] = nil;
			-- app.PrintDebug("Handlers",#handlers,"in Event",eventName)
		-- else app.PrintDebug("Handler",handler,"not in Event",eventName)
		end
	end
end
local function ProcessRemoveHandlers()
	for i=1,#RemoveHandlers do
		RemoveHandler(RemoveHandlers[i])
	end
	app.wipearray(RemoveHandlers)
end
app.AddEventHandler("Events.ProcessRemoveHandlers", ProcessRemoveHandlers)
-- Queues proper removal of the provided Handler, from all Events to which it may be assigned
app.RemoveEventHandler = function(handler)
	if type(handler) ~= "function" then
		app.print("RemoveEventHandler was provided a non-function",handler)
		return
	end
	RemoveHandlers[#RemoveHandlers + 1] = handler
	app.HandleEvent("Events.ProcessRemoveHandlers")
end
-- Most of the time, there's no reason for ATT to try handling game events until it's even ready to do anything with it
-- So instead of individually adding a bazillion OnReady event registrations, let's just have one method do that all for us
local OnReadyEventRegistrations = {}
local function CheckDuplicateRootEventRegistration(event)
	if rawget(app.events, event) or (OnReadyEventRegistrations and OnReadyEventRegistrations[event]) then
		app.report("Duplicate Root Event Registration!",event)
	end
end
app.AddEventRegistration = function(event, func, doNotPreRegister)
	if not event or not func then
		app.report("AddEventRegistration invalid call",event,tostring(func))
		return
	end
	CheckDuplicateRootEventRegistration(event)
	if doNotPreRegister then
		app.events[event] = func
	else
		-- app.PrintDebug("Event Func Registered",event,func)
		if OnReadyEventRegistrations[event] then
			app.PrintDebug(app.Modules.Color.Colorize("Replaced Event Registration!",app.Colors.Horde),event)
		end
		OnReadyEventRegistrations[event] = func
	end
end
-- Allows adding an EventRegistry callback handler for Custom Events which are not considered part of the global event system
app.AddEventRegistryCallback = EventRegistry and function(event, func)
	EventRegistry:RegisterCallback(event, func)
end
or function(event) app.print("EventRegistry not available, cannot add callback for",event) end
app.AddEventHandler("OnReady", function()
	local Register = app.RegisterFuncEvent
	for event,func in pairs(OnReadyEventRegistrations) do
		-- app.PrintDebug("RegisterFuncEvent",event,func)
		-- safely attempt to register the event in case it is not available in a game version
		if not pcall(Register, app, event, func) then
			app.report("Invalid Event Registration",event)
		end
	end
	OnReadyEventRegistrations = nil
	-- in case future events are registered, they need to directly be registered
	app.AddEventRegistration = function(event, func)
		if not event or not func then
			app.report("AddEventRegistration invalid call",event,tostring(func))
			return
		end
		CheckDuplicateRootEventRegistration(event)
		-- safely attempt to register the event in case it is not available in a game version
		if not pcall(Register, app, event, func) then
			app.report("Invalid Event Registration",event)
		end
	end
end)

-- Represents Events whose individual handlers should be processed over multiple frames to reduce potential stutter
local RunnerEvents = {
	OnRefreshCollections = true,
	OnRecalculate = true,
	OnUpdateWindows = true,
	["Events.ProcessRemoveHandlers"] = true,
}
app.DesignateRunnerEvent = function(event)
	if not event then
		app.print("DesignateRunnerEvent needs an event",event)
		return
	end

	RunnerEvents[event] = true
end
-- Represents Events which must always be run synchronously in the same frame as when they are triggered. These should be user-based triggers
-- typically where their execution must be handled ASAP, even if other Events are running through the Runner
local ImmediateEvents = {
	RowOnEnter = true,
	RowOnLeave = true,
	RowOnClick = true,
	OnWindowCreated = true,
	OnWindowUpdated = true,
	OnWindowRefreshed = true,
	OnWindowFillComplete = true,
	OnLoad = true,
	OnStartup = true,
	OnStartupDone = true,
	OnInit = true,
	OnReady = true,
	OnRefreshSettings = true,
	OnNewPopoutGroup = true,
	OnUpdateModeFilters = true,
	["OnAddExtraMainCategories"] = true,
	["Fill.OnAddFiller"] = true,
	["Fill.DefinedSettings"] = true,
	["Settings.OnApplyProfile"] = true,
	["Settings.OnSet"] = true,
	["OnSavedVariablesAvailable"] = true,
	["OnAfterSavedVariablesAvailable"] = true,
}

-- Allows non-hardcoded assignment of Events which should ignore Runners and simply process immediately when fired
-- This is helpful when an Event has an Event Sequence defined but also may occur during a Runner, which would lead to the
-- Event Sequence processing multiple times in succession, whereas when running immediately we assign the Event Sequence
-- to fire as CallbackEvents instead of being queued on the Runner
app.DesignateImmediateEvent = function(event)
	if not event then
		app.print("DesignateImmediateEvent needs an event",event)
		return
	end

	ImmediateEvents[event] = true
end

local AwaitedEvents, WaitingEvents
app.DesignateAwaitedEvent = function(event, ...)
	if not event then
		app.print("DesignateAwaitedEvent needs an event",event)
		return
	end
	local count = select("#", ...)
	if count < 1 then
		app.print("DesignateAwaitedEvent needs at least 1 awaited event",event)
		return
	end

	if not AwaitedEvents then AwaitedEvents = {} end
	if not WaitingEvents then WaitingEvents = {} end
	local awaitEvents = {...}
	local awaitedEventTracker, awaitedEvent
	for i=1,count do
		awaitedEvent = awaitEvents[i]
		awaitedEventTracker = AwaitedEvents[awaitedEvent]
		if not awaitedEventTracker then AwaitedEvents[awaitedEvent] = { awaitEvents }
		else awaitedEventTracker[#awaitedEventTracker + 1] = awaitEvents end
	end

	WaitingEvents[awaitEvents] = event
end
-- Represents Events which should always fire upon completion of a prior Event. These cannot be passed arguments currently
local EventSequence = {
	OnLoad = {
		"OnStartup"
	},
	OnStartup = {
		"OnStartupDone"
	},
	OnStartupDone = {
		"OnInit"
	},
	OnInit = {
		"OnReady"
	},
	OnRefreshSettings = {
		"OnSettingsRefreshed"
	},
	-- Refresh and Recalculate:
	-- * OnRefreshCollections: reads what the game knows (collections, completed quests, ...), for a full refresh only
	-- * OnBeforeRecalculate, OnRecalculate, OnRecalculateDone: work out what shows as collected from that and the
	--   settings. A change of settings starts here, at OnRecalculate (see settings.UpdateMode)
	-- * OnRefreshComplete: the last one, once all of it is up to date (windows, tooltips, caches, ...). It follows a
	--   change of settings as well as a full refresh
	OnRefreshCollections = {
		"OnBeforeRecalculate",
	},
	OnBeforeRecalculate = {
		"OnRecalculate",
	},
	OnRecalculate = {
		"OnRecalculateDone",
	},
	OnRecalculateDone = {
		"OnRefreshComplete",
	},
	OnSavesUpdated = {
		"OnRedrawWindows"
	},
	OnSettingsRefreshed = {
		"OnRefreshWindows"
	},
	OnCurrentMapIDChanged = {
		"OnRefreshWindows"
	},
}
-- Superseded Events
-- An Event which is pointless while another Event that leads to the same work, or more, is still to come. Such an
-- Event is dropped then: it is neither queued nor handled. E.g. a change of settings which recalculates refreshes the
-- settings (OnSettingsRefreshed -> OnRefreshWindows) while the recalculate is still running, which ends in an
-- OnUpdateWindows of every window anyway.
-- Only the Events which directly cover an Event are listed here: every Event whose EventSequence chain leads to one of
-- them covers it as well, and is added by BuildSupersedingEvents, so that this can't get out of step with EventSequence.
-- (OnRefreshComplete -> OnUpdateWindows is a handler and not a sequence link, so both are listed)
local SupersededBy = {
	OnRefreshWindows = { "OnRefreshComplete", "OnUpdateWindows" },
	-- (not OnRefreshComplete: the OnUpdateWindows which covers the others is triggered by a handler of it, while it is
	-- still queued. OnRecalculateDone is done by then)
	OnUpdateWindows = { "OnRecalculateDone" },
}
-- [eventName] = { [supersedingEventName] = true, ... }: SupersededBy plus what leads to it. Built when first needed
-- (other files add sequence links while loading, see LinkEventSequence, which clears it)
local SupersedingEvents
-- Allows adding an EventSequence entry, preventing any duplication
app.LinkEventSequence = function(event, followupEvent)
	if not (event and followupEvent) then
		app.print("LinkEventSequence needs both event and followupEvent",event,followupEvent)
		return
	end

	local triggerEventSequence = EventSequence[event]
	if not triggerEventSequence then
		triggerEventSequence = {}
		EventSequence[event] = triggerEventSequence
	end

	for i=1,#triggerEventSequence do
		if triggerEventSequence[i] == followupEvent then
			app.print("LinkEventSequence duplicate followupEvent defined",event,followupEvent)
			return
		end
	end

	triggerEventSequence[#triggerEventSequence + 1] = followupEvent
	-- (the derived superseding events may change with the new link: build them again when next needed)
	SupersedingEvents = nil
end

local Runner = app.CreateRunner("events")
local Run = Runner.Run
local IsRunning = Runner.IsRunning
-- Runner.ToggleDebugFrameTime()
local Callback = app.CallbackHandlers.Callback
local IgnoredDebugEvents = setmetatable({
	RowOnEnter = true,
	RowOnLeave = true,
	RowOnClick = true,
	OnWindowUpdated = true,
	OnWindowRefreshed = true,
	-- OnSearchResultUpdate = true,
}, { __index = function()
	return true
end})
local function DebugEventTriggered(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.Renown),...)
end
local function DebugEventStart(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.AddedWithPatch),...)
end
local function DebugEventDone(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebugPrior(app.Modules.Color.Colorize(eventName,app.Colors.RemovedWithPatch),...)
end
local function DebugRunnerEventStart(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.Time),...)
end
local function DebugRunnerEventDone(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.Horde),...)
end
local function DebugNextSequenceEvent(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.Mount),...)
end
local function DebugQueueSequencedEvents(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.Alliance),...)
end
local function DebugQueuedSequenceEvent(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.Default),...)
end
local function DebugStartRunnerEvent(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.LockedWarning),...)
end
local function DebugStartHandler(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.TooltipLore),...)
end
local function DebugEndHandler(eventName,...)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebugPrior(app.Modules.Color.Colorize(eventName,app.Colors.TimeUnder2Hr),...)
end
local function DebugCallbackEvent(eventName)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.Insane))
end
local function DebugSupersededEvent(eventName)
	if IgnoredDebugEvents[eventName] then return end
	app.PrintDebug(app.Modules.Color.Colorize(eventName,app.Colors.TooltipWarning),"superseded")
end
local function DebugEventSlice(slice)
	app.PrintDebugPrior(app.Modules.Color.Colorize(slice,app.Colors.Unavailable))
end

-- Event Handling Logic

local CallbackEvent
local SequenceEventsStack = {}
local function OnEndSequenceEvents()
	local sequenceEventCount = #SequenceEventsStack
	if sequenceEventCount > 0 then
		-- DebugNextSequenceEvent(SequenceEventsStack[sequenceEventCount],sequenceEventCount)
		-- callback the top event in the SequenceEventsStack (Runner is reset after OnEnd in the same frame)
		local nextSequenceEvent = SequenceEventsStack[sequenceEventCount]
		SequenceEventsStack[sequenceEventCount] = nil
		CallbackEvent(nextSequenceEvent)
		if ImmediateEvents[nextSequenceEvent] then
			-- if the next sequence event is immediate, then make sure to continue the sequence events next frame
			Callback(OnEndSequenceEvents)
		end
	end
end
-- Whenever the Event Runner is Reset, make sure to queue up any Sequence Events that need to be processed
Runner.DefaultOnReset(OnEndSequenceEvents)
-- Once an Event has been called or Queued (on a Runner), we will block it until it completes
local QueuedEvents = {}
-- Events which are waiting for their Callback (CallbackEvent) to be handled next frame: in that frame they are neither
-- Queued nor in the SequenceEventsStack, but still to come
local PendingCallbackEvents = {}
-- Walks the EventSequence once: an Event whose chain of following Events reaches an Event which supersedes another,
-- supersedes that one as well
local function BuildSupersedingEvents()
	SupersedingEvents = {}
	-- whether the sequence chain from 'event' reaches any of 'targets' ('seen' guards against loops in the sequence)
	local function Reaches(event, targets, seen)
		if seen[event] then return end
		seen[event] = true
		local followups = EventSequence[event]
		if not followups then return end
		for i=1,#followups do
			if targets[followups[i]] or Reaches(followups[i], targets, seen) then return true end
		end
	end
	for eventName,direct in pairs(SupersededBy) do
		local by = {}
		for i=1,#direct do by[direct[i]] = true end
		for event in pairs(EventSequence) do
			if not by[event] and event ~= eventName and Reaches(event, by, {}) then by[event] = true end
		end
		SupersedingEvents[eventName] = by
		-- app.PrintDebug("SupersedingEvents",eventName) for e in pairs(by) do app.PrintDebug(" -",e) end
	end
end
-- Whether the Event is pointless right now, since an Event which supersedes it is still to come
local function IsSuperseded(eventName)
	if not SupersededBy[eventName] then return end
	if not SupersedingEvents then BuildSupersedingEvents() end
	local by = SupersedingEvents[eventName]
	for event in pairs(by) do
		if QueuedEvents[event] or PendingCallbackEvents[event] then return true end
	end
	for i=1,#SequenceEventsStack do
		if by[SequenceEventsStack[i]] then return true end
	end
end
local function QueueSequenceEvents(eventName, useRunner)
	local sequenceEvents = EventSequence[eventName]
	if sequenceEvents then
		-- DebugQueueSequencedEvents(eventName,#SequenceEventsStack,"+",#sequenceEvents)
		if useRunner then
			-- add sequence events to the SequenceEventsStack if there's a Runner running
			for i=#sequenceEvents,1,-1 do
				-- (one which is superseded by then isn't added: it would only run after what supersedes it)
				if IsSuperseded(sequenceEvents[i]) then
					-- DebugSupersededEvent(sequenceEvents[i])
				else
					-- DebugQueuedSequenceEvent(sequenceEvents[i],i)
					SequenceEventsStack[#SequenceEventsStack + 1] = sequenceEvents[i]
				end
			end
		else
			-- run the sequence events on the next frame when not in a Runner
			-- NOTE: Multiple Callbacks in the same frame are not guaranteed to process in the same order in which they
			-- were registered. This might just be a nuance of how C_Timer.After() handles the set of functions registered
			-- for the same delay...
			for i=1,#sequenceEvents do
				if IsSuperseded(sequenceEvents[i]) then
					-- DebugSupersededEvent(sequenceEvents[i])
				else
					CallbackEvent(sequenceEvents[i])
				end
			end
		end
	end
end
local function CheckAwaitedEvents(eventName)
	local waiters = AwaitedEvents and AwaitedEvents[eventName]
	if not waiters then return end

	local tremove = tremove
	local waiter
	for i=#waiters,1,-1 do
		waiter = waiters[i]
		for j=#waiter,1,-1 do
			if waiter[j] == eventName then
				tremove(waiter, j)
				break
			end
		end
		if #waiter == 0 then
			app.CallbackEvent(WaitingEvents[waiter])
			WaitingEvents[waiter] = nil
			tremove(waiters, i)
		end
	end
	if #waiters == 0 then
		AwaitedEvents[eventName] = nil
	end
	if not next(AwaitedEvents) then
		AwaitedEvents = nil
	end
end
local function RunnerEventCompleted(eventName)
	QueuedEvents[eventName] = nil
	-- DebugRunnerEventDone(eventName)
	if AwaitedEvents then
		CheckAwaitedEvents(eventName)
	end
end
-- Performs the logic needed to integrate the Handlers of a given Event into the current Event flow such that they
-- are processed in the proper sequence and timing in conjunction with other events
local function HandleEvent(eventName, ...)
	-- getting to the point where there's noticeable stutter again during refresh due to the amount of handlers added
	-- to the refresh event. would rather spread that out over multiple frames so it remains unnoticeable
	-- additionally, since some events can process on a Runner, then following Events need to also be pushed onto
	-- the Event Runner so that they execute in the expected sequence
	if IsSuperseded(eventName) then
		-- DebugSupersededEvent(eventName)
		return
	end
	local handlers = EventHandlers[eventName]
	local handlerCount = #handlers
	local useRunner = not ImmediateEvents[eventName] and (#SequenceEventsStack > 0 or RunnerEvents[eventName] or IsRunning())
	if useRunner then
		if QueuedEvents[eventName] then return end
		QueuedEvents[eventName] = true
		-- DebugStartRunnerEvent(eventName,...)
		-- Run(DebugRunnerEventStart, eventName, handlerCount, ...)
		local Timing = app.Timing
		if Timing and Timing.Enabled then
			-- name the handlers for the recording, since they are all queued from here
			for i=1,handlerCount do
				Timing.SetCallbackName(handlers[i], Timing.GetHandlerName(eventName, i, handlers[i]))
			end
		end
		for i=1,handlerCount do
			-- Debug ONLY
			-- Run(function(...) DebugStartHandler(eventName,"Handler",i) handlers[i](...) DebugEndHandler(eventName,"Handler",i,"Done") end, ...)
			-- Live
			Run(handlers[i], ...)
		end
		Run(RunnerEventCompleted, eventName)
	else
		-- DebugEventTriggered(eventName, ...)
		-- DebugEventStart(eventName, handlerCount, ...)
		local Timing = app.Timing
		local started = Timing and Timing.Enabled and Timing.Begin()
		if started then
			-- while recording, each handler is timed as well
			for i=1,handlerCount do
				local handlerStarted = Timing.Begin()
				handlers[i](...)
				Timing.End(Timing.GetHandlerName(eventName, i, handlers[i]), handlerStarted)
			end
		else
			for i=1,handlerCount do
				-- DebugStartHandler("Handler",i)
				handlers[i](...)
				-- DebugEndHandler("Handler",i,"Done")
			end
		end
		-- DebugEventDone(eventName)
		if started then Timing.End("ATT event: " .. eventName, started) end
		if AwaitedEvents then
			CheckAwaitedEvents(eventName)
		end
	end
	QueueSequenceEvents(eventName, useRunner)
end
app.HandleEvent = HandleEvent
-- Sliced Handlers
-- For the handler of a Runner Event (OnRefreshCollections, OnRecalculate: each of their handlers is a step of the
-- Event Runner) which asks the game about every entry of a long list. Such a handler takes as long as the game takes
-- to answer, which for some accounts is a second and more in one frame. This returns a handler which does the same
-- over as many frames as it needs, a few milliseconds each, before the handlers queued behind it:
--   start()            returns what to go through, or nothing when there is nothing to do:
--                        a table: each of its entries (the ones it has by then: their keys are noted first)
--                        a table and true: an array, by index (it must not get shorter meanwhile)
--                        a number N: 1 to N
--   step(key, value)   is called for each entry (for a number: with that number twice)
--   finish()           is called once all of them are done, in a frame of its own unless there is time left
-- The clock is read every so many steps, not before each one: a step which only asks the game about one SourceID takes
-- less time than reading the clock does. How many steps go between two readings adjusts to the slowest steps seen
-- lately (about STRIDE_TARGET_MS of them between two readings), up to MAX_STRIDE: a few SourceIDs, or one Artifact.
-- (MAX_STRIDE stays small: the steps of one handler can take very different times, e.g. an Artifact which is known
-- already against one which asks the game, and that many slow steps in a row can go past the budget once)
-- A handler whose steps all take about as long (e.g. one SourceID each) passes 'batch' instead: the clock is then read
-- every 'batch' steps, and nothing adjusts.
local SLICED_HANDLER_BUDGET_MS = 10
local STRIDE_TARGET_MS, MAX_STRIDE, SLOWEST_DECAY = 1, 16, 0.9
local math_floor = math.floor
app.CreateSlicedHandler = function(start, step, finish, budgetMs, batch)
	budgetMs = budgetMs or SLICED_HANDLER_BUDGET_MS
	-- 'keys': the noted keys of a table, false for an array or a number. 'source': the table or array, if any
	local keys, source, index, count, touched
	-- (kept from one call to the next: the steps of a handler take about as long each time)
	local stride, slowest = batch or 1, 0
	return function()
		local now = GetTimePreciseSec()
		-- (one which was left unfinished long ago, e.g. by a Reset of the Runner, starts over)
		if count and now - touched > 5 then count = nil end
		touched = now
		-- (what 'start' takes counts as well: it may have a lot to prepare)
		local started = debugprofilestop()
		if not count then
			local list, isArray = start()
			if not list then return end
			if type(list) == "number" then
				keys, source, count = false, nil, list
			elseif isArray then
				keys, source, count = false, list, #list
			else
				keys, source, count = {}, list, 0
				for key in pairs(list) do
					count = count + 1
					keys[count] = key
				end
			end
			index = 1
		end
		local key, value
		local checkAt, checked, checkedIndex = index, started, index
		local stopAt = started + budgetMs
		local clock, perStep
		while index <= count do
			if index >= checkAt then
				clock = debugprofilestop()
				-- (the first reading of a frame has no steps behind it to go by)
				if not batch and index > checkedIndex then
					perStep = (clock - checked) / (index - checkedIndex)
					slowest = slowest * SLOWEST_DECAY
					if perStep > slowest then slowest = perStep end
					stride = slowest > 0 and math_floor(STRIDE_TARGET_MS / slowest) or MAX_STRIDE
					if stride > MAX_STRIDE then stride = MAX_STRIDE elseif stride < 1 then stride = 1 end
				end
				if clock >= stopAt then break end
				checked, checkedIndex = clock, index
				checkAt = index + stride
			end
			if keys then
				key = keys[index]
				value = source[key]
				-- (one which is gone by now is left out)
				if value ~= nil then step(key, value) end
			elseif source then
				step(index, source[index])
			else
				step(index, index)
			end
			index = index + 1
		end
		if index <= count then
			Runner.RepeatNextFrame()
			return
		end
		-- (what comes after the list can take a while as well: not on top of a frame which is used up already)
		if finish and debugprofilestop() - started >= budgetMs * 0.5 then
			Runner.RepeatNextFrame()
			return
		end
		keys, source, count = nil, nil, nil
		if finish then finish() end
	end
end
-- Provides a unique function per EventName which can be used in a Callback without interfering with other Callback Events
local CallbackEventFunctions = setmetatable({}, { __index = function(t, eventName)
	local callback = function(eventName)
		PendingCallbackEvents[eventName] = nil
		HandleEvent(eventName)
	end
	t[eventName] = callback
	return callback
end})
-- Allows performing an Event on the next frame instead of immediately.
-- Also enforces that a single handle of that Event is performed that frame, thus for clarity, parameters are NOT supported
CallbackEvent = function(eventName)
	-- DebugCallbackEvent(eventName)
	PendingCallbackEvents[eventName] = true
	Callback(CallbackEventFunctions[eventName], eventName)
end
app.CallbackEvent = CallbackEvent
