local helpers = require("config.helpers")

return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"j-hui/fidget.nvim",
			"folke/neodev.nvim",
		},
		config = function()
			require("neodev").setup()

			require("mason").setup({
				ui = {
					border = "rounded",
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})

			require("mason-lspconfig").setup({
				ensure_installed = {
					"clangd",
					"gopls",
					"lua_ls",
					"ts_ls",
					"html",
					"cssls",
					"jsonls",
					"tailwindcss",
					"emmet_ls",
					"taplo",
				},
			})

			require("fidget").setup({
				notification = {
					window = {
						border = "rounded",
						winblend = 0,
					},
				},
			})

			local lspconfig = require("lspconfig")
			local util = require("lspconfig.util")
			local telescope_builtin = require("telescope.builtin")

			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			capabilities.textDocument.foldingRange = {
				dynamicRegistration = false,
				lineFoldingOnly = true,
			}

			local augroup = vim.api.nvim_create_augroup("nvim-lsp", { clear = true })

			local on_attach = function(client, bufnr)
				local map = function(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
				end

				map("n", "gd", vim.lsp.buf.definition, "Definition")
				map("n", "gr", telescope_builtin.lsp_references, "References")
				map("n", "gI", vim.lsp.buf.implementation, "Implementation")
				map("n", "gD", vim.lsp.buf.declaration, "Declaration")
				map("n", "<leader>D", vim.lsp.buf.type_definition, "Type Definition")
				map("n", "K", vim.lsp.buf.hover, "Hover")
				map("n", "gK", vim.lsp.buf.signature_help, "Signature Help")
				map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature Help")
				map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
				map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
				map("n", "<leader>cl", vim.lsp.codelens.run, "Run CodeLens")
				map("n", "<leader>cL", vim.lsp.codelens.refresh, "Refresh CodeLens")
				map("n", "<leader>ci", helpers.organize_imports, "Organize Imports")
				map("n", "<leader>cf", function()
					require("conform").format({ async = true, lsp_fallback = true })
				end, "Format Buffer")
				map("n", "<leader>ch", helpers.toggle_inlay_hints, "Toggle Inlay Hints")
				map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, "Workspace Add")
				map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "Workspace Remove")
				map("n", "<leader>wl", function()
					vim.notify(vim.inspect(vim.lsp.buf.list_workspace_folders()))
				end, "Workspace List")

				if client.server_capabilities.documentHighlightProvider then
					vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
						group = augroup,
						buffer = bufnr,
						callback = vim.lsp.buf.document_highlight,
					})
					vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
						group = augroup,
						buffer = bufnr,
						callback = vim.lsp.buf.clear_references,
					})
				end

				if client.server_capabilities.codeLensProvider then
					vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
						group = augroup,
						buffer = bufnr,
						callback = vim.lsp.codelens.refresh,
					})
				end

				if vim.lsp.inlay_hint and client.server_capabilities.inlayHintProvider then
					vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
				end
			end

			local servers = {
				gopls = {
					root_markers = { "go.work", "go.mod", ".git" },
					single_file_support = true,
					settings = {
						gopls = {
							gofumpt = true,
							staticcheck = true,
							completeUnimported = true,
							usePlaceholders = true,
							codelenses = {
								gc_details = false,
								generate = true,
								regenerate_cgo = true,
								run_govulncheck = true,
								test = true,
								tidy = true,
								upgrade_dependency = true,
								vendor = true,
							},
							hints = {
								assignVariableTypes = true,
								compositeLiteralFields = true,
								compositeLiteralTypes = true,
								constantValues = true,
								functionTypeParameters = true,
								parameterNames = true,
								rangeVariableTypes = true,
							},
							analyses = {
								nilness = true,
								shadow = true,
								unusedparams = true,
								unusedwrite = true,
								useany = true,
							},
						},
					},
				},
				lua_ls = {
					settings = {
						Lua = {
							runtime = { version = "LuaJIT" },
							completion = { callSnippet = "Replace" },
							diagnostics = { globals = { "vim" } },
							workspace = {
								checkThirdParty = false,
								library = vim.api.nvim_get_runtime_file("", true),
							},
							telemetry = { enable = false },
							hint = { enable = true },
						},
					},
				},
				ts_ls = {
					root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
					single_file_support = false,
					init_options = {
						hostInfo = "neovim",
						preferences = {
							includeCompletionsForModuleExports = true,
							includeCompletionsForImportStatements = true,
							includeCompletionsWithInsertText = true,
						},
					},
					settings = {
						typescript = {
							updateImportsOnFileMove = { enabled = "always" },
							suggest = { completeFunctionCalls = true },
							inlayHints = {
								includeInlayParameterNameHints = "all",
								includeInlayParameterNameHintsWhenArgumentMatchesName = false,
								includeInlayFunctionParameterTypeHints = true,
								includeInlayVariableTypeHints = true,
								includeInlayPropertyDeclarationTypeHints = true,
								includeInlayFunctionLikeReturnTypeHints = true,
								includeInlayEnumMemberValueHints = true,
							},
						},
						javascript = {
							updateImportsOnFileMove = { enabled = "always" },
							suggest = { completeFunctionCalls = true },
							inlayHints = {
								includeInlayParameterNameHints = "all",
								includeInlayParameterNameHintsWhenArgumentMatchesName = false,
								includeInlayFunctionParameterTypeHints = true,
								includeInlayVariableTypeHints = true,
								includeInlayPropertyDeclarationTypeHints = true,
								includeInlayFunctionLikeReturnTypeHints = true,
								includeInlayEnumMemberValueHints = true,
							},
						},
					},
				},
				html = {
					filetypes = { "html", "htm" },
					init_options = {
						configurationSection = { "html", "css", "javascript" },
						embeddedLanguages = { css = true, javascript = true },
						provideFormatter = true,
					},
				},
				emmet_ls = {
					filetypes = {
						"html",
						"css",
						"scss",
						"sass",
						"less",
						"javascriptreact",
						"typescriptreact",
					},
					init_options = {
						html = {
							options = {
								["bem.enabled"] = true,
							},
						},
					},
				},
				cssls = {},
				jsonls = {},
				tailwindcss = {
					root_markers = {
						"tailwind.config.js",
						"tailwind.config.cjs",
						"tailwind.config.ts",
						"postcss.config.js",
						"package.json",
						".git",
					},
				},
				taplo = {
					filetypes = { "toml" },
				},
				clangd = {
					root_markers = {
						"compile_commands.json",
						"compile_flags.txt",
						"CMakeLists.txt",
						".git",
					},
					cmd = {
						"clangd",
						"--background-index",
						"--clang-tidy",
						"--header-insertion=iwyu",
						"--completion-style=detailed",
						"--function-arg-placeholders",
						"--fallback-style=llvm",
					},
					init_options = {
						usePlaceholders = true,
						completeUnimported = true,
						clangdFileStatus = true,
					},
					capabilities = {
						offsetEncoding = { "utf-16" },
					},
					on_attach = function(client, bufnr)
						local map = function(mode, lhs, rhs, desc)
							vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
						end

						map("n", "<A-o>", helpers.switch_source_header, "Switch Source/Header")
						map("n", "gs", helpers.switch_source_header, "Switch Source/Header")
						map("n", "<leader>Cs", helpers.switch_source_header, "Switch Source/Header")
						map("n", "<leader>Ct", "<cmd>ClangdTypeHierarchy<cr>", "Type Hierarchy")
						map("n", "<leader>Ca", "<cmd>ClangdAST<cr>", "AST Viewer")
						map("n", "<leader>Cm", "<cmd>ClangdMemoryUsage<cr>", "Memory Usage")
						map("n", "<leader>Ci", "<cmd>ClangdSymbolInfo<cr>", "Symbol Info")
					end,
				},
			}

			local function setup_server(server, config)
				local server_capabilities = vim.tbl_deep_extend("force", capabilities, config.capabilities or {})
				local server_on_attach = config.on_attach

				config.capabilities = server_capabilities
				config.on_attach = function(client, bufnr)
					on_attach(client, bufnr)
					if server_on_attach then
						server_on_attach(client, bufnr)
					end
				end

				if vim.lsp.config and vim.lsp.enable then
					vim.lsp.config(server, config)
					vim.lsp.enable(server)
				else
					lspconfig[server].setup(config)
				end
			end

			for server, config in pairs(servers) do
				setup_server(server, config)
			end

			vim.diagnostic.config({
				virtual_text = {
					spacing = 2,
					source = "if_many",
					prefix = "●",
				},
				signs = true,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				float = {
					border = "rounded",
					source = "always",
					header = "",
					prefix = "",
				},
			})

			local signs = {
				Error = "E",
				Warn = "W",
				Hint = "H",
				Info = "I",
			}

			for type, icon in pairs(signs) do
				local hl = "DiagnosticSign" .. type
				vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
			end
		end,
	},
}
