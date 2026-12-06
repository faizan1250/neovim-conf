local helpers = require("config.helpers")

return {
	{
		"ray-x/go.nvim",
		dependencies = { "ray-x/guihua.lua" },
		ft = { "go", "gomod" },
		build = ':lua require("go.install").update_all_sync()',
		config = function()
			require("go").setup({
				lsp_cfg = false,
				lsp_keymaps = false,
				dap_debug = false,
				icons = false,
				trouble = true,
			})
		end,
	},
	{
		"mrcjkb/rustaceanvim",
		version = "^5",
		lazy = false,
		init = function()
			vim.g.rustaceanvim = function()
				local adapter = nil
				local ok_mr, mr = pcall(require, "mason-registry")
				if ok_mr and mr.is_installed("codelldb") then
					local codelldb = mr.get_package("codelldb")
					local extension_path = codelldb:get_install_path() .. "/extension/"
					local codelldb_path = extension_path .. "adapter/codelldb"
					local liblldb_path = extension_path .. "lldb/lib/liblldb.so"
					local cfg = require("rustaceanvim.config")
					adapter = cfg.get_codelldb_adapter(codelldb_path, liblldb_path)
				end

				return {
					tools = {
						float_win_config = {
							border = "rounded",
						},
						hover_actions = {
							auto_focus = true,
						},
						code_actions = {
							group_icon = " ",
						},
					},
					server = {
						on_attach = function(client, bufnr)
							local map = function(mode, lhs, rhs, desc)
								vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
							end

							local telescope_builtin = require("telescope.builtin")

							-- Premium Rust actions
							map("n", "<leader>rr", function()
								vim.cmd.RustLsp("runnables")
							end, "Rust Runnables")
							map("n", "<leader>rd", function()
								vim.cmd.RustLsp("debuggables")
							end, "Rust Debuggables")
							map("n", "<leader>rt", function()
								vim.cmd.RustLsp("testables")
							end, "Rust Testables")
							map("n", "<leader>re", function()
								vim.cmd.RustLsp("explainError")
							end, "Rust Explain Error")
							map("n", "<leader>rm", function()
								vim.cmd.RustLsp("expandMacro")
							end, "Rust Expand Macro")
							map("n", "<leader>rc", function()
								vim.cmd.RustLsp("openCargo")
							end, "Rust Open Cargo.toml")
							map("n", "<leader>ro", function()
								vim.cmd.RustLsp("openDocs")
							end, "Rust Open Docs.rs")
							map("n", "<leader>rp", function()
								vim.cmd.RustLsp("parentModule")
							end, "Rust Parent Module")
							map("n", "<leader>rh", function()
								vim.cmd.RustLsp({ "hover", "actions" })
							end, "Rust Hover Actions")
							map({ "n", "v" }, "<leader>ra", function()
								vim.cmd.RustLsp("codeAction")
							end, "Rust Code Action")
							map("n", "<leader>rf", function()
								vim.cmd.RustLsp({ "flyCheck", "run" })
							end, "Rust FlyCheck")
							map("n", "<leader>rF", function()
								vim.cmd.RustLsp({ "flyCheck", "clear" })
							end, "Rust Clear FlyCheck")
							map("n", "<leader>rR", function()
								vim.cmd.RustLsp("reloadWorkspace")
							end, "Rust Reload Workspace")
							map("n", "<leader>rj", function()
								vim.cmd.RustLsp("joinLines")
							end, "Rust Join Lines")
							map("n", "<leader>rs", function()
								vim.cmd.RustLsp("syntaxTree")
							end, "Rust Syntax Tree")

							-- Standard LSP mappings
							map("n", "gd", vim.lsp.buf.definition, "Definition")
							map("n", "gr", telescope_builtin.lsp_references, "References")
							map("n", "gI", vim.lsp.buf.implementation, "Implementation")
							map("n", "gD", vim.lsp.buf.declaration, "Declaration")
							map("n", "<leader>D", vim.lsp.buf.type_definition, "Type Definition")
							map("n", "K", function()
								vim.cmd.RustLsp({ "hover", "actions" })
							end, "Hover Actions")
							map("n", "gK", vim.lsp.buf.signature_help, "Signature Help")
							map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature Help")
							map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
							map({ "n", "v" }, "<leader>ca", function()
								vim.cmd.RustLsp("codeAction")
							end, "Code Action")
							map("n", "<leader>cl", vim.lsp.codelens.run, "Run CodeLens")
							map("n", "<leader>cL", vim.lsp.codelens.refresh, "Refresh CodeLens")
							map("n", "<leader>cf", function()
								require("conform").format({ async = true, lsp_fallback = true })
							end, "Format Buffer")
							map("n", "<leader>ch", helpers.toggle_inlay_hints, "Toggle Inlay Hints")

							-- Enable inlay hints by default
							if vim.lsp.inlay_hint and client.server_capabilities.inlayHintProvider then
								vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
							end
						end,
						default_settings = {
							["rust-analyzer"] = {
								cargo = {
									allFeatures = true,
									loadOutDirsFromCheck = true,
									buildScripts = {
										enable = true,
									},
								},
								checkOnSave = true,
								check = {
									command = "clippy",
									extraArgs = { "--no-deps" },
								},
								procMacro = {
									enable = true,
									ignored = {
										["async-trait"] = { "async_trait" },
										["napi-derive"] = { "napi" },
										["async-recursion"] = { "async_recursion" },
									},
								},
								diagnostics = {
									enable = true,
									experimental = {
										enable = true,
									},
								},
								inlayHints = {
									bindingModeHints = { enable = false },
									chainingHints = { enable = true },
									closingBraceHints = { enable = true, minLines = 25 },
									closureReturnTypeHints = { enable = "always" },
									lifetimeElisionHints = { enable = "always", useParameterNames = true },
									parameterHints = { enable = true },
									reborrowHints = { enable = "always" },
									typeHints = {
										enable = true,
										hideClosureInitialization = false,
										hideNamedConstructor = false,
									},
								},
							},
						},
					},
					dap = {
						adapter = adapter,
					},
				}
			end
		end,
	},
	{
		"saecki/crates.nvim",
		event = { "BufRead Cargo.toml" },
		opts = {
			lsp = {
				enabled = true,
				on_attach = function(client, bufnr)
					local map = function(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
					end

					local crates = require("crates")
					map("n", "<leader>ct", crates.toggle, "Toggle Crates Info")
					map("n", "<leader>cr", crates.reload, "Reload Crates")
					map("n", "<leader>cv", crates.show_versions_popup, "Show Crate Versions")
					map("n", "<leader>cf", crates.show_features_popup, "Show Crate Features")
					map("n", "<leader>cd", crates.show_dependencies_popup, "Show Crate Dependencies")
					map("n", "<leader>cu", crates.update_crate, "Update Crate")
					map("v", "<leader>cu", crates.update_crates, "Update Selected Crates")
					map("n", "<leader>ca", crates.update_all_crates, "Update All Crates")
					map("n", "<leader>cU", crates.upgrade_crate, "Upgrade Crate")
					map("v", "<leader>cU", crates.upgrade_crates, "Upgrade Selected Crates")
					map("n", "<leader>cA", crates.upgrade_all_crates, "Upgrade All Crates")
					map("n", "<leader>ch", crates.open_homepage, "Open Crate Homepage")
					map("n", "<leader>co", crates.open_documentation, "Open Docs.rs")
					map("n", "<leader>cC", crates.open_crates_io, "Open Crates.io")
				end,
				actions = true,
				completion = true,
				hover = true,
			},
			completion = {
				cmp = {
					enabled = true,
				},
			},
		},
	},
	{
		"p00f/clangd_extensions.nvim",
		ft = { "c", "cpp", "objc", "objcpp", "cuda" },
		opts = {
			inlay_hints = {
				inline = false,
				only_current_line = false,
				show_parameter_hints = true,
				parameter_hints_prefix = "<- ",
				other_hints_prefix = "=> ",
				max_len_align = false,
				max_len_align_padding = 1,
				right_align = false,
				right_align_padding = 7,
				highlight = "Comment",
				priority = 100,
			},
			ast = {
				role_icons = {
					type = "🪪",
					declaration = "󰙠",
					expression = "󰟵",
					specifier = "󰦪",
					statement = "󰅩",
					["template argument"] = "󰗊",
				},
				kind_icons = {
					Compound = "󰅩",
					Recovery = "󰆔",
					TranslationUnit = "󰅩",
					PackExpansion = "󰅩",
					TemplateTypeParm = "󰅩",
					TemplateTemplateParm = "󰅩",
					TemplateParamObject = "󰅩",
				},
			},
			memory_usage = {
				border = "rounded",
			},
			symbol_info = {
				border = "rounded",
			},
		},
	},
	{
		"Civitasv/cmake-tools.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		ft = { "c", "cpp", "objc", "objcpp", "cuda", "cmake" },
		keys = {
			{ "<leader>Cb", helpers.cpp_build, desc = "Build (CMake/Single File)" },
			{ "<leader>Cr", helpers.cpp_run, desc = "Run (CMake/Single File)" },
			{ "<leader>Cd", helpers.cpp_debug, desc = "Debug (CMake/Single File)" },
			{ "<leader>Cs", helpers.switch_source_header, desc = "Switch Source/Header" },
			{ "<leader>Ct", "<cmd>ClangdTypeHierarchy<cr>", desc = "Type Hierarchy" },
			{ "<leader>Ca", "<cmd>ClangdAST<cr>", desc = "AST Viewer" },
			{ "<leader>Cm", "<cmd>ClangdMemoryUsage<cr>", desc = "Memory Usage" },
			{ "<leader>Ci", "<cmd>ClangdSymbolInfo<cr>", desc = "Symbol Info" },
			{ "<leader>CT", "<cmd>CMakeSelectLaunchTarget<cr>", desc = "Select Launch Target" },
			{ "<leader>CB", "<cmd>CMakeSelectBuildType<cr>", desc = "Select Build Type" },
			{ "<leader>Cc", "<cmd>CMakeGenerate<cr>", desc = "Configure / Generate" },
			{ "<leader>CC", "<cmd>CMakeClean<cr>", desc = "Clean" },
			{ "<leader>Cq", "<cmd>CMakeStopRunner<cr>", desc = "Stop Runner" },
		},
		opts = {
			cmake_command = "cmake",
			ctest_command = "ctest",
			cmake_regenerate_on_save = true,
			cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
			cmake_build_options = {},
			cmake_build_directory = function()
				local osys = require("cmake-tools.osys")
				if osys.iswin32 then
					return "out\\${variant:buildType}"
				end
				return "out/${variant:buildType}"
			end,
			cmake_compile_commands_options = {
				action = "soft_link",
			},
			cmake_dap_configuration = {
				name = "cpp",
				type = "codelldb",
				request = "launch",
				stopOnEntry = false,
				runInTerminal = true,
				console = "integratedTerminal",
			},
			cmake_executor = {
				name = "terminal",
				opts = {},
				default_opts = {
					quickfix = {
						show = "always",
						position = "belowright",
						size = 10,
						encoding = "utf-8",
						auto_close_when_success = true,
					},
					toggleterm = {
						direction = "horizontal",
						close_on_exit = false,
						auto_scroll = true,
						singleton = true,
					},
					overseer = {},
					terminal = {
						name = "CMake Terminal",
						prefix_name = "[CMakeTools]: ",
						split_direction = "horizontal",
						split_size = 11,
						single_terminal_per_instance = true,
						single_terminal_per_tab = true,
						keep_terminal_static_location = true,
						auto_scroll = true,
						focus = false,
						start_insert = false,
					},
				},
			},
			cmake_runner = {
				name = "terminal",
				opts = {},
				default_opts = {
					quickfix = {
						show = "always",
						position = "belowright",
						size = 10,
						encoding = "utf-8",
						auto_close_when_success = true,
					},
					toggleterm = {
						direction = "horizontal",
						close_on_exit = false,
						auto_scroll = true,
						singleton = true,
					},
					overseer = {},
					terminal = {
						name = "CMake Terminal",
						prefix_name = "[CMakeTools]: ",
						split_direction = "horizontal",
						split_size = 11,
						single_terminal_per_instance = true,
						single_terminal_per_tab = true,
						keep_terminal_static_location = true,
						auto_scroll = true,
						focus = false,
						start_insert = false,
					},
				},
			},
		},
	},
}
