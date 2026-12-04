-- Regression coverage for CallbackHandlers.CallbackThrottled.
-- Run from the repository root: lua5.1 tests/callback-throttled.lua [repository-root]
--
-- Loads the production lib/Callback.lua with a fake clock and timer queue, then checks when a throttled method runs:
-- repeated calls, a lone call, combat ending inside the throttle, a long fight, and a caller which may run in combat.
local root = (arg and arg[1]) or "."
local now, timers, combat = 0, {}, false
C_Timer = { After = function(d, f) timers[#timers+1] = { at = now + d, f = f } end }
InCombatLockdown = function() return combat end
local app = { RegisterEvent = function() end, UnregisterEvent = function() end, events = {} }
function app:RegisterFuncEvent(e, f) self.events[e] = f end
assert(loadfile(root .. "/lib/Callback.lua"))("ATT", app)
local CB = app.CallbackHandlers
local CallbackThrottled = CB.CallbackThrottled
assert(CallbackThrottled, 'missing from lib')

local function advance(to)
	while true do
		local best
		for i, t in ipairs(timers) do if t.at <= to and (not best or t.at < timers[best].at) then best = i end end
		if not best then break end
		local t = table.remove(timers, best); now = t.at; t.f()
	end
	now = to
end
local function near(a, b) return math.abs(a - b) < 0.001 end
local sweeps = {}
local function Sweep(tag) sweeps[#sweeps+1] = now; sweeps.tag = tag end
local function Trigger(tag) CallbackThrottled(Sweep, 1, 5, false, tag) end
now = 100
for i = 0, 24 do advance(100 + i * 0.5); Trigger("a" .. i) end
advance(130)
assert(#sweeps == 4 and near(sweeps[1], 101) and near(sweeps[2], 106) and near(sweeps[3], 111) and near(sweeps[4], 116))
sweeps = {}; advance(200); Trigger("lone"); advance(210)
assert(#sweeps == 1 and near(sweeps[1], 201) and sweeps.tag == "lone")
sweeps = {}; advance(300); Trigger(); advance(301.5)
combat = true; Trigger(); advance(302); combat = false
app.events.PLAYER_REGEN_ENABLED(); advance(320)
assert(#sweeps == 2 and near(sweeps[1], 301) and near(sweeps[2], 306))
sweeps = {}; advance(400); combat = true; Trigger(); advance(410); Trigger(); advance(430)
combat = false; app.events.PLAYER_REGEN_ENABLED(); advance(430.2); Trigger(); advance(450)
assert(#sweeps == 2 and near(sweeps[2] - sweeps[1], 5))
-- allowInCombat: runs during combat, two methods stay independent
local other = {}
local function Other() other[#other+1] = now end
advance(500); combat = true
CallbackThrottled(Other, 0, 2, true); CallbackThrottled(Other, 0, 2, true); advance(500.5); CallbackThrottled(Other, 0, 2, true); advance(510)
combat = false
assert(#other == 2 and near(other[1], 500) and near(other[2], 502))
print("callback-throttled: 5 cases passed")
