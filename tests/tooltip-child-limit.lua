-- Run from the repository root with lua5.1 tests/tooltip-child-limit.lua .
-- Exercise the actual Contains traversal and settings lookup without the game UI.
assert(_VERSION == "Lua 5.1")
local file = assert(io.open((arg[1] or ".") .. "/AllTheThings.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local function section(first, last)
	local start = assert(source:find(first, 1, true))
	return source:sub(start, assert(source:find(last, start, true)) - 1)
end

-- Stub only the settings and decoration functions used by the traversal.
local app = { AddEventHandler = function() end, GetIndicatorIcon = function() end }
local options = {}
app.Settings = { GetTooltipSetting = function(_, key) return options[key] end }
local build = assert(loadstring("local app = ...\n" ..
	section("local ContainsLimit,", "-- Fields on groups") ..
	"ContainsTypesIndicators = {}\nGetProgressTextForRow = function() end\n" ..
	"return function(group) local entries = {}\n" ..
	section('ContainsLimit = app.Settings:GetTooltipSetting("ContainsCount")', "wipe(MergedObjectives)") ..
	"return entries, ContainsExceeded end"))(app)

local function row(name, children)
	return { visible = true, name = name, g = children }
end
local function check(limit, total, rows, expected, omitted)
	options.ContainsChildLimit, options.ContainsCount = limit, total
	local entries, more = build({ g = rows })
	local names = {}
	for i, entry in ipairs(entries) do names[i] = entry.group.name end
	assert(table.concat(names) == expected, "Unexpected rows for " .. expected)
	assert(more == omitted, "Unexpected hidden count for " .. expected)
end

-- Invisible and ignored rows take no slots. A skipped subtree counts toward
-- the footer, while other top-level drops remain visible.
local children = {
	row("a"), { visible = false }, { visible = true, skipContains = true },
	{ visible = true, sourceIgnored = true }, row("b"), row("c"), row("d", { row("x") }),
}
check(3, 10, { row("O", { row("B", children) }), row("G"), row("S"), row("T") }, "OBabcGST", 2)
local parents = { row("A", children), row("B", children) }
check(3, 10, parents, "AabcBabc", 4)
check(3, 5, parents, "AabcB", 7)
check(1, 10, parents, "AaBa", 8)
check(0, 12, parents, "AabcdxBabcdx", 0)
check(nil, 5, parents, "Aabcd", 7)

-- Flattened headers and merged objectives share the surrounding budget.
local parent = row("A", { row("1"), { visible = true, headerID = 42, g = children }, row("2") })
parent.itemID = 42
check(3, 10, { parent, row("B") }, "A1abB", 4)
local objective = row("Q", { row("a"), row("b") })
app.TooltipMergedObjectives[objective] = true
check(2, 10, { row("A", { objective, row("c") }), row("B") }, "AabB", 1)
print("Tooltip child limit checks passed")
