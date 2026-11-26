local opencode_cmd = "opencode --port"
local terminal_opts = {
	win = {
		position = "right",
		width = 0.45,
		enter = false,
	},
}

return {
	"NickvanDyke/opencode.nvim",
	dependencies = {
		{
			"folke/snacks.nvim",
			opts = {
				input = {},
				picker = {},
				terminal = {},
			},
		},
	},

	-- opencode.nvim reads its options while its Lua modules are loading, so set
	-- them in init instead of config.
	init = function()
		vim.g.opencode_opts = {
			server = {
				start = function()
					require("snacks.terminal").open(opencode_cmd, terminal_opts)
				end,
			},
		}
	end,

	config = function()
		local oc = require("opencode")

		vim.keymap.set({ "n", "x" }, "<leader>oi", function()
			oc.ask("@this: ")
		end, { desc = "OpenCode: inline ask" })

		vim.keymap.set({ "n", "t" }, "<leader>op", function()
			require("snacks.terminal").toggle(opencode_cmd, terminal_opts)
		end, { desc = "OpenCode: toggle TUI" })

		vim.keymap.set("n", "<leader>oc", function()
			oc.select()
		end, { desc = "OpenCode: action picker" })

		vim.keymap.set("n", "go", function()
			return oc.operator("@this: ")
		end, { expr = true, desc = "OpenCode: add range" })

		vim.keymap.set("n", "goo", function()
			return oc.operator("@this: ") .. "_"
		end, { expr = true, desc = "OpenCode: add line" })

		-- Bring the TUI forward after an inline prompt is submitted.
		vim.api.nvim_create_autocmd("User", {
			group = vim.api.nvim_create_augroup("opencode_terminal", { clear = true }),
			pattern = "OpencodeEvent:tui.command.execute",
			callback = function(args)
				local event = args.data and args.data.event
				if event and event.properties and event.properties.command == "prompt.submit" then
					local terminal = require("snacks.terminal").get(opencode_cmd, { create = false })
					if terminal then
						terminal:show()
					end
				end
			end,
		})
	end,
}
