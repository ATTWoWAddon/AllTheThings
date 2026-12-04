-- Callback Lib
-- Dependencies: lib/EventRegistration

local _, app = ...;

-- Global locals
local C_Timer_After, InCombatLockdown, math_max, unpack, select
	= C_Timer.After, InCombatLockdown, math.max, unpack, select;

-- Setup the callback tables since they are heavily used
local __callbacks = {};
local CallbackMethodCache = setmetatable({}, { __mode = "kv",
	-- Gets or Creates the actual method which runs as a callback to execute the specified method
	__index = function(t, method)
		-- app.PrintDebug("CB:New",method)
		local callbackMethod = function()
			local args = __callbacks[method];
			__callbacks[method] = nil;
			local Timing = app.Timing
			if Timing and Timing.Enabled then
				local started = debugprofilestop()
				if args ~= true then method(unpack(args)) else method() end
				Timing.Add("callback: " .. Timing.GetCallbackName(method), debugprofilestop() - started)
				return
			end
			-- callback with args/void
			if args ~= true then
				-- app.PrintDebug("CB:Run/args",method,unpack(args))
				method(unpack(args));
			else
				-- app.PrintDebug("CB:Run/void",method)
				method();
			end
			-- app.PrintDebug("CB:Done",method)
		end;
		t[method] = callbackMethod;
		return callbackMethod;
	end
});
-- Triggers a timer callback method to run on the next game frame with the provided params; the method can only be set to run once per frame
-- While a Timing recording runs, a callback is named after the place which schedules it
local function NameForTiming(method)
	local Timing = app.Timing
	if Timing and Timing.Enabled then Timing.NameCallback(method) end
end
local function Callback(method, ...)
	if not __callbacks[method] then
		NameForTiming(method)
		__callbacks[method] = select("#", ...) > 0 and {...} or true;
		C_Timer_After(0, CallbackMethodCache[method]);
	-- else app.PrintDebug("CB:Skip",method)
	end
end
-- Triggers a timer callback method to run after the provided number of seconds with the provided params; the method can only be set to run once per delay
local function DelayedCallback(method, delaySec, ...)
	if not __callbacks[method] then
		NameForTiming(method)
		__callbacks[method] = select("#", ...) > 0 and {...} or true;
		C_Timer_After(math_max(0, delaySec or 0), CallbackMethodCache[method]);
	-- else app.PrintDebug("DCB:Skip",method)
	end
end

-- Callbacks to trigger after combat has ended!
local __combatcallbacks = {};
-- Triggers a timer callback method to run on the next game frame or following combat if in combat currently with the provided params; the method can only be set to run once per frame
local function AfterCombatCallback(method, ...)
	if not InCombatLockdown() then Callback(method, ...); return; end
	if not __callbacks[method] then
		NameForTiming(method)
		__callbacks[method] = select("#", ...) > 0 and {...} or true;
		-- TODO: convert to a CallbackRunner?
		__combatcallbacks[#__combatcallbacks + 1] = CallbackMethodCache[method];
		app:RegisterEvent("PLAYER_REGEN_ENABLED");
	-- else app.PrintDebug("ACCB:Skip",method)
	end
end
-- Triggers a timer callback method to run either when current combat ends, or after the provided delay; the method can only be set to run once until it has been run
local function AfterCombatOrDelayedCallback(method, delaySec, ...)
	if InCombatLockdown() then
		AfterCombatCallback(method, ...);
	else
		DelayedCallback(method, delaySec, ...);
	end
end

-- Throttled callbacks: per method, whether a run was requested (its params, or true) and whether a run is locked out
local __throttled = {};
-- Triggers a timer callback method to run after the provided delay, or when current combat ends unless 'allowInCombat',
-- and then not again until 'throttleSec' seconds after it has run. Calls while it is waiting or locked out are merged
-- into one further run once the throttle ends (with the params and throttle of the first of those calls), so the
-- method always runs after the last call. A repeated call only sets one field and tests another
local function CallbackThrottled(method, delaySec, throttleSec, allowInCombat, ...)
	local state = __throttled[method];
	if not state then
		state = {};
		__throttled[method] = state;
		-- the throttle starts when the method actually runs: a run waiting for combat to end happens late, and a call
		-- right after it would otherwise get its own run a moment later
		state.run = function()
			local args = state.requested;
			state.requested = nil;
			state.locked = true;
			DelayedCallback(state.unlock, state.throttle);
			if args ~= true then
				method(unpack(args));
			else
				method();
			end
		end
		state.unlock = function()
			state.locked = nil;
			if not state.requested then return; end
			if state.inCombat then
				Callback(state.run);
			else
				AfterCombatCallback(state.run);
			end
		end
	end
	if not state.requested then
		state.requested = select("#", ...) > 0 and {...} or true;
		state.throttle, state.inCombat = throttleSec, allowInCombat;
	end
	if state.locked then return; end
	if allowInCombat then
		DelayedCallback(state.run, delaySec);
	else
		AfterCombatOrDelayedCallback(state.run, delaySec);
	end
end
app:RegisterFuncEvent("PLAYER_REGEN_ENABLED", function()
	app:UnregisterEvent("PLAYER_REGEN_ENABLED");
	-- app.PrintDebug("PLAYER_REGEN_ENABLED:Begin")
	local count = #__combatcallbacks;
	if count > 0 then
		local callbacks = __combatcallbacks;
		__combatcallbacks = {};
		for i=1,count do
			-- app.PrintDebug(" callback:",i)
			callbacks[i]();
		end
	end
	-- print("PLAYER_REGEN_ENABLED:End")
end)

-- External API
app.CallbackHandlers = {
	Callback = Callback,
	DelayedCallback = DelayedCallback,
	AfterCombatCallback = AfterCombatCallback,
	AfterCombatOrDelayedCallback = AfterCombatOrDelayedCallback,
	CallbackThrottled = CallbackThrottled
};
