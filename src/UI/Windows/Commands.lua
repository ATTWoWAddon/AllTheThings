-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local ipairs
	= ipairs

-- Implementation
app:CreateWindow("Commands", {
	SettingsGroup = "Tools",
	Commands = { "attcommands", "atthelp" },
	RootCommands = { "commands", "help" },
	OnInit = function(self)

		local function GetCommandDescription(command)
			local help = app.ChatCommands.Help[command]

			if not help then
				return "|cffff8080" .. L.COMMANDS_NO_HELP .. "|r"
			end

			local usage, description = app.ChatCommands.GetLocalizedHelp(command, help)
			if description then
				return usage .. "\n" .. description
			end

			local lines = {}
			for i,line in ipairs(help) do
				lines[i] = (i == 1 and usage) or line
			end
			return table.concat(lines, "\n")
		end

		local function BuildCommandList()
			local rows = {}

			local allCommands = {}
			for _, command in ipairs(app.ChatCommands.List) do
				allCommands[#allCommands + 1] = command
			end
			table.sort(allCommands)

			for _, command in ipairs(allCommands) do
				rows[#rows + 1] = app.CreateRawText("/att " .. command, {
					visible = true,
					description = GetCommandDescription(command:lower()),
					OnUpdate = app.AlwaysShowUpdate,
					OnClick = function(row)
						local cmd = command:lower()
						local handler = app.ChatCommands[cmd]
						if handler then
							handler({}, {})	-- Empty args and params
						end
						return true
					end,
				})
			end

			return rows
		end

		self:SetData(app.CreateRawText(L.COMMANDS, {
			icon = app.asset("logo_32x32"),
			description = L.COMMANDS_TOOLTIP,
			visible = true,
			back = 1,
			g = BuildCommandList(),
		}))
	end,
});
