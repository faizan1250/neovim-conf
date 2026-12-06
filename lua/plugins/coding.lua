return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		lazy = false,
		priority = 100,
		dependencies = {
			"windwp/nvim-ts-autotag",
		},
		config = function()
			require("nvim-treesitter").setup({
				ensure_installed = {
					"vim",
					"vimdoc",
					"query",
					"go",
					"gomod",
					"gowork",
					"gosum",
					"lua",
					"typescript",
					"tsx",
					"javascript",
					"json",
					"jsonc",
					"html",
					"css",
					"scss",
					"yaml",
					"toml",
					"markdown",
					"markdown_inline",
					"bash",
					"python",
					"rust",
					"ron",
					"c",
					"cpp",
					"cmake",
				},
				auto_install = true,
				highlight = { enable = true },
				indent = { enable = true },
				autotag = {
					enable = true,
					enable_rename = true,
					enable_close = true,
					enable_close_on_slash = true,
					filetypes = {
						"html",
						"xml",
						"javascriptreact",
						"typescriptreact",
						"tsx",
						"jsx",
					},
				},
				incremental_selection = {
					enable = true,
					keymaps = {
						init_selection = "gnn",
						node_incremental = "grn",
						scope_incremental = "grc",
						node_decremental = "grm",
					},
				},
			})

			vim.opt.foldmethod = "expr"
			vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
		end,
	},
	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-nvim-lsp-signature-help",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
			"onsails/lspkind.nvim",
		},
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")
			local lspkind = require("lspkind")

			require("luasnip.loaders.from_vscode").lazy_load()

			local has_words_before = function()
				local line, col = unpack(vim.api.nvim_win_get_cursor(0))
				if col == 0 then
					return false
				end

				local current_line = vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1] or ""
				return current_line:sub(col, col):match("%s") == nil
			end

			local lsp_sources = {
				{ name = "nvim_lsp", priority = 1000 },
				{ name = "nvim_lsp_signature_help", priority = 900 },
			}

			local common_sources = vim.list_extend(vim.deepcopy(lsp_sources), {
				{ name = "luasnip", priority = 300 },
				{ name = "path", priority = 250 },
				{ name = "buffer", priority = 200 },
			})

			cmp.setup({
				preselect = cmp.PreselectMode.None,
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				completion = {
					completeopt = "menu,menuone,noinsert,noselect",
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
					["<C-n>"] = cmp.mapping.select_next_item(),
					["<C-p>"] = cmp.mapping.select_prev_item(),
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-j>"] = cmp.mapping.complete(),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-@>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<CR>"] = cmp.mapping.confirm({ select = false }),
					["<Tab>"] = cmp.mapping(function(fallback)
						if luasnip.expandable() then
							luasnip.expand()
						elseif luasnip.locally_jumpable(1) then
							luasnip.jump(1)
						elseif cmp.visible() then
							cmp.select_next_item()
						elseif has_words_before() then
							cmp.complete()
						else
							fallback()
						end
					end, { "i", "s" }),
					["<S-Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_prev_item()
						elseif luasnip.jumpable(-1) then
							luasnip.jump(-1)
						else
							fallback()
						end
					end, { "i", "s" }),
				}),
				sources = cmp.config.sources(common_sources),
				sorting = {
					priority_weight = 2,
					comparators = {
						cmp.config.compare.exact,
						function(entry1, entry2)
							local ok_cmp, clangd_cmp = pcall(require, "clangd_extensions.cmp_scores")
							if ok_cmp and type(clangd_cmp) == "function" then
								local diff = clangd_cmp(entry1, entry2)
								if diff ~= nil then
									return diff
								end
							end
						end,
						cmp.config.compare.score,
						cmp.config.compare.recently_used,
						cmp.config.compare.locality,
						cmp.config.compare.kind,
						cmp.config.compare.sort_text,
						cmp.config.compare.length,
						cmp.config.compare.order,
					},
				},
				formatting = {
					format = lspkind.cmp_format({
						mode = "symbol_text",
						maxwidth = 50,
						ellipsis_char = "...",
						menu = {
							nvim_lsp = "[LSP]",
							luasnip = "[Snip]",
							path = "[Path]",
							buffer = "[Buf]",
							nvim_lsp_signature_help = "[Sig]",
							crates = "[Crate]",
						},
					}),
				},
				experimental = {
					ghost_text = true,
				},
			})

			cmp.setup.filetype({ "go", "gomod", "gowork", "gosum" }, {
				sources = cmp.config.sources(vim.deepcopy(lsp_sources), {
					{ name = "luasnip", priority = 800 },
					{ name = "path", priority = 250, keyword_length = 3 },
					{ name = "buffer", priority = 150, keyword_length = 4 },
				}),
			})

			cmp.setup.filetype("toml", {
				sources = cmp.config.sources({
					{ name = "crates", priority = 1000 },
					{ name = "nvim_lsp", priority = 900 },
					{ name = "luasnip", priority = 750 },
					{ name = "path", priority = 500 },
					{ name = "buffer", priority = 250 },
				}),
			})
		end,
	},
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_fallback = true })
				end,
				desc = "Format Buffer",
			},
			{
				"<leader>uF",
				function()
					vim.g.disable_autoformat = not vim.g.disable_autoformat
					vim.notify("Autoformat " .. (vim.g.disable_autoformat and "disabled" or "enabled"))
				end,
				desc = "Toggle Autoformat",
			},
		},
		opts = {
			notify_on_error = false,
			formatters_by_ft = {
				go = { "gofumpt", "goimports" },
				lua = { "stylua" },
				rust = { "rustfmt", lsp_fallback = "fallback" },
				c = { "clang-format", lsp_fallback = "fallback" },
				cpp = { "clang-format", lsp_fallback = "fallback" },
				cmake = { "cmake_format", lsp_fallback = "fallback" },
				toml = { "taplo" },
				javascript = { "prettierd", "prettier", stop_after_first = true },
				typescript = { "prettierd", "prettier", stop_after_first = true },
				javascriptreact = { "prettierd", "prettier", stop_after_first = true },
				typescriptreact = { "prettierd", "prettier", stop_after_first = true },
				json = { "prettierd", "prettier", stop_after_first = true },
				jsonc = { "prettierd", "prettier", stop_after_first = true },
				html = { "prettierd", "prettier", stop_after_first = true },
				css = { "prettierd", "prettier", stop_after_first = true },
				scss = { "prettierd", "prettier", stop_after_first = true },
				markdown = { "prettierd", "prettier", stop_after_first = true },
				yaml = { "prettierd", "prettier", stop_after_first = true },
			},
			format_on_save = function(bufnr)
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end

				return {
					timeout_ms = 1500,
					lsp_fallback = true,
				}
			end,
		},
	},
	{ "numToStr/Comment.nvim", opts = {} },
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {
			check_ts = true,
			ts_config = {
				lua = { "string" },
				javascript = { "template_string" },
				typescript = { "template_string" },
			},
		},
	},
	{
		"karb94/neoscroll.nvim",
		opts = {
			mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "zt", "zz", "zb" },
			hide_cursor = true,
			easing_function = "quadratic",
		},
	},
	{
		"norcalli/nvim-colorizer.lua",
		config = function()
			require("colorizer").setup({
				"*",
				css = { rgb_fn = true },
				html = { names = true },
			})
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			indent = { char = "│", tab_char = "│" },
			scope = {
				enabled = true,
				show_start = false,
				show_end = false,
			},
			exclude = {
				filetypes = { "help", "alpha", "dashboard", "neo-tree", "lazy", "Trouble" },
			},
		},
	},
	{ "HiPhish/rainbow-delimiters.nvim", event = { "BufReadPost", "BufNewFile" } },
	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
		keys = {
			{ "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Todo" },
			{ "]t", function() require("todo-comments").jump_next() end, desc = "Next Todo" },
			{ "[t", function() require("todo-comments").jump_prev() end, desc = "Prev Todo" },
		},
	},
}
