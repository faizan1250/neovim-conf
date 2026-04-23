return {
	{
		"nvim-neotest/neotest",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"antoinemadec/FixCursorHold.nvim",
			"fredrikaverpil/neotest-golang",
			"marilari88/neotest-vitest",
		},
		keys = {
			{ "<leader>tt", function() require("neotest").run.run() end, desc = "Test Nearest" },
			{ "<leader>tT", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Test File" },
			{ "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug Test" },
			{ "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Test Summary" },
			{ "<leader>to", function() require("neotest").output.open({ enter = true, auto_close = true }) end, desc = "Test Output" },
			{ "<leader>tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Test Watch File" },
		},
		config = function()
			require("neotest").setup({
				adapters = {
					require("neotest-golang")({
						go_test_args = { "-v", "-race", "-count=1" },
						dap_go_enabled = true,
					}),
					require("neotest-vitest")({
						filter_dir = function(name)
							return name ~= "node_modules"
						end,
					}),
				},
				quickfix = {
					enabled = false,
				},
				output = {
					open_on_run = true,
				},
				icons = {
					running = "*",
					passed = "+",
					failed = "x",
					skipped = "-",
				},
			})
		end,
	},
}
