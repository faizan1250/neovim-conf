local helpers = require("config.helpers")

return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"theHamsta/nvim-dap-virtual-text",
			"leoluz/nvim-dap-go",
			"mxsdev/nvim-dap-vscode-js",
			{
				"microsoft/vscode-js-debug",
				build = "npm install --ignore-scripts --legacy-peer-deps",
			},
		},
		keys = {
			{ "<F5>", function() require("dap").continue() end, desc = "Debug Continue" },
			{ "<F10>", function() require("dap").step_over() end, desc = "Debug Step Over" },
			{ "<F11>", function() require("dap").step_into() end, desc = "Debug Step Into" },
			{ "<F12>", function() require("dap").step_out() end, desc = "Debug Step Out" },
			{ "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Debug Breakpoint" },
			{ "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, desc = "Debug Conditional Breakpoint" },
			{ "<leader>dc", function() require("dap").continue() end, desc = "Debug Continue" },
			{ "<leader>dr", function() require("dap").repl.toggle() end, desc = "Debug REPL" },
			{ "<leader>du", function() require("dapui").toggle() end, desc = "Debug UI" },
			{ "<leader>dt", function() require("dap-go").debug_test() end, desc = "Debug Go Test" },
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			require("nvim-dap-virtual-text").setup({})

			dapui.setup({
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 0.40 },
							{ id = "breakpoints", size = 0.20 },
							{ id = "stacks", size = 0.20 },
							{ id = "watches", size = 0.20 },
						},
						size = 44,
						position = "left",
					},
					{
						elements = {
							{ id = "repl", size = 0.5 },
							{ id = "console", size = 0.5 },
						},
						size = 0.25,
						position = "bottom",
					},
				},
			})

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			require("dap-go").setup({
				delve = {
					path = helpers.has("dlv") and vim.fn.exepath("dlv") or "dlv",
				},
			})

			local js_debug_path = vim.fn.stdpath("data") .. "/lazy/vscode-js-debug"
			if vim.loop.fs_stat(js_debug_path .. "/out/src/vsDebugServer.js") then
				require("dap-vscode-js").setup({
					debugger_path = js_debug_path,
					adapters = { "pwa-node", "pwa-chrome", "pwa-msedge", "node-terminal" },
				})

				for _, language in ipairs({ "typescript", "javascript", "typescriptreact", "javascriptreact" }) do
					dap.configurations[language] = {
						{
							type = "pwa-node",
							request = "launch",
							name = "Launch current file",
							program = "${file}",
							cwd = "${workspaceFolder}",
							sourceMaps = true,
							protocol = "inspector",
							console = "integratedTerminal",
						},
						{
							type = "pwa-node",
							request = "attach",
							name = "Attach to process",
							processId = require("dap.utils").pick_process,
							cwd = "${workspaceFolder}",
							sourceMaps = true,
						},
						{
							type = "pwa-chrome",
							request = "launch",
							name = "Launch Chrome against localhost:3000",
							url = "http://localhost:3000",
							webRoot = "${workspaceFolder}",
							sourceMaps = true,
							userDataDir = false,
						},
					}
				end
			end

			local codelldb_path = "codelldb"
			local ok_mr, mr = pcall(require, "mason-registry")
			if ok_mr and mr.is_installed("codelldb") then
				local codelldb_pkg = mr.get_package("codelldb")
				codelldb_path = codelldb_pkg:get_install_path() .. "/extension/adapter/codelldb"
			elseif helpers.has("codelldb") then
				codelldb_path = vim.fn.exepath("codelldb")
			end

			dap.adapters.codelldb = {
				type = "server",
				port = "${port}",
				executable = {
					command = codelldb_path,
					args = { "--port", "${port}" },
				},
			}

			local cpp_dap_config = {
				{
					name = "Launch file (codelldb)",
					type = "codelldb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = function()
						local input = vim.fn.input("Arguments: ")
						if input == "" then
							return {}
						end
						return vim.split(input, " ")
					end,
					runInTerminal = false,
				},
				{
					name = "Attach to process (codelldb)",
					type = "codelldb",
					request = "attach",
					pid = require("dap.utils").pick_process,
					cwd = "${workspaceFolder}",
				},
			}

			dap.configurations.cpp = cpp_dap_config
			dap.configurations.c = cpp_dap_config
		end,
	},
}
