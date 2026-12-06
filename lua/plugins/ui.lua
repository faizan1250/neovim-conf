local helpers = require("config.helpers")
local theme = require("config.theme")

return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				flavour = "mocha",
				term_colors = true,
				transparent_background = true,
				show_end_of_buffer = false,
				color_overrides = {
					mocha = {
						base = "#0b0b14",
						mantle = "#070914",
						crust = "#050712",
						surface0 = "#10142e",
						surface1 = "#1a224a",
						surface2 = "#2e3a75",
						text = "#f1f5f9",
						subtext0 = "#cbd5e1",
						subtext1 = "#e2e8f0",
						blue = "#00f0ff",     -- Neon Sandevistan Cyan
						sapphire = "#0284c7",
						sky = "#7dd3fc",
						teal = "#3dffb0",     -- Neon Mint
						lavender = "#c4b5fd", -- Lucy Hair Lilac
						red = "#ff3355",      -- Collar Crimson Danger
						peach = "#fb923c",
						yellow = "#f5e642",   -- Electric Yellow
						green = "#3dffb0",
						pink = "#ff2e97",     -- Lucy Razor Hot Magenta
						mauve = "#c4b5fd",
					},
				},
				dim_inactive = {
					enabled = true,
					shade = "dark",
					percentage = 0.18,
				},
				styles = {
					comments = { "italic" },
					conditionals = { "italic" },
					keywords = { "italic" },
					functions = { "bold" },
					types = { "bold" },
				},
				integrations = {
					alpha = true,
					bufferline = true,
					cmp = true,
					fidget = true,
					gitsigns = true,
					indent_blankline = { enabled = true, scope_color = "lavender" },
					lsp_trouble = true,
					mason = true,
					neo_tree = true,
					noice = true,
					notify = true,
					telescope = true,
					treesitter = true,
					which_key = true,
				},
				custom_highlights = function(colors)
					return {
						NormalFloat = { fg = "#f1f5f9", bg = "#0c1024" },
						FloatBorder = { fg = "#00f0ff", bg = "#0c1024" },
						FloatTitle = { fg = "#ff2e97", bg = "#0c1024", style = { "bold" } },
						WinSeparator = { fg = "#ff2e97" },
						CursorLineNr = { fg = "#00f0ff", style = { "bold" } },
						LineNr = { fg = "#6a79b0" },
						Visual = { bg = "#25356e" },
						Search = { fg = "#070914", bg = "#00f0ff", style = { "bold" } },
						IncSearch = { fg = "#070914", bg = "#f5e642", style = { "bold" } },
						Pmenu = { fg = "#f1f5f9", bg = "#0f142e" },
						PmenuSel = { fg = "#070914", bg = "#00f0ff", style = { "bold" } },
						CmpBorder = { fg = "#00f0ff", bg = "#0f142e" },
						TelescopeSelection = { fg = "#ffffff", bg = "#25356e", style = { "bold" } },
						TelescopePromptPrefix = { fg = "#00f0ff" },
						NeoTreeTitleBar = { fg = "#070914", bg = "#00f0ff", style = { "bold" } },
						DiagnosticVirtualTextError = { fg = "#ff3355", bg = "#291018", style = { "italic" } },
						DiagnosticVirtualTextWarn = { fg = "#f5e642", bg = "#292410", style = { "italic" } },
						DiagnosticVirtualTextInfo = { fg = "#00f0ff", bg = "#0c1b2e", style = { "italic" } },
						DiagnosticVirtualTextHint = { fg = "#3dffb0", bg = "#0c261e", style = { "italic" } },
					}
				end,
			})

			vim.cmd.colorscheme("catppuccin-mocha")
			theme.apply_space_highlights()
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				theme = theme.lualine_space_theme(),
				globalstatus = true,
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			},
			sections = {
				lualine_a = { { "mode", separator = { left = "" }, right_padding = 2 } },
				lualine_b = { { "branch", icon = "" }, "diff" },
				lualine_c = {
					{
						"filename",
						path = 1,
						symbols = {
							modified = " *",
							readonly = " ",
							unnamed = "[No Name]",
						},
					},
				},
				lualine_x = {
					{ "diagnostics", sources = { "nvim_diagnostic" } },
					{
						function()
							local reg = vim.fn.reg_recording()
							if reg == "" then
								return ""
							end
							return "REC @" .. reg
						end,
					},
					{
						function()
							local clients = vim.lsp.get_clients({ bufnr = 0 })
							if #clients == 0 then
								return ""
							end
							return clients[1].name
						end,
						color = { fg = "#89dceb" },
					},
					"encoding",
					"fileformat",
					"filetype",
				},
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			extensions = { "neo-tree", "lazy", "toggleterm", "quickfix", "trouble" },
		},
	},
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = {
			options = {
				mode = "buffers",
				separator_style = "slant",
				always_show_bufferline = true,
				show_buffer_close_icons = true,
				show_close_icon = false,
				color_icons = true,
				diagnostics = "nvim_lsp",
				numbers = "ordinal",
				offsets = {
					{
						filetype = "neo-tree",
						text = "Explorer",
						text_align = "center",
						separator = true,
					},
				},
				hover = {
					enabled = true,
					delay = 180,
					reveal = { "close" },
				},
			},
			highlights = {
				fill = { bg = "#060814" },
				background = { fg = "#6371a3", bg = "#090d20" },
				buffer_selected = { fg = "#00f0ff", bg = "#181236", bold = true, italic = false },
				separator = { fg = "#060814", bg = "#060814" },
				separator_selected = { fg = "#060814", bg = "#181236" },
				tab_selected = { fg = "#00f0ff", bg = "#181236", bold = true },
				diagnostic_selected = { fg = "#f5e642", bg = "#181236", bold = true },
				modified_selected = { fg = "#f5e642", bg = "#181236" },
				close_button_selected = { fg = "#ff2e97", bg = "#181236" },
			},
		},
	},
	{
		"nvim-tree/nvim-web-devicons",
		opts = {
			default = true,
			color_icons = true,
		},
	},
	{
		"rcarriga/nvim-notify",
		config = function()
			local notify = require("notify")
			notify.setup({
				timeout = 2200,
				background_colour = "#11111b",
				render = "compact",
				stages = "fade_in_slide_out",
				max_width = 80,
				max_height = 10,
			})
			vim.notify = notify
		end,
	},
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		opts = {
			lsp = {
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
					["cmp.entry.get_documentation"] = true,
				},
			},
			presets = {
				bottom_search = true,
				command_palette = true,
				long_message_to_split = true,
				lsp_doc_border = true,
			},
			cmdline = {
				view = "cmdline_popup",
				format = {
					cmdline = { icon = "  " },
					search_down = { icon = "   " },
					search_up = { icon = "   " },
					filter = { icon = " 󰈲 " },
					lua = { icon = "  " },
					help = { icon = " 󰋖 " },
				},
			},
		},
	},
	{
		"stevearc/dressing.nvim",
		event = "VeryLazy",
		opts = {
			input = { border = "rounded" },
			select = { backend = { "telescope", "builtin" } },
		},
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		config = function()
			local wk = require("which-key")
			wk.setup({
				preset = "modern",
				win = { border = "rounded" },
			})
			wk.add({
				{ "<leader>b", group = "Buffer" },
				{ "<leader>c", group = "Code" },
				{ "<leader>C", group = "C/C++" },
				{ "<leader>d", group = "Debug" },
				{ "<leader>f", group = "Find" },
				{ "<leader>g", group = "Git" },
				{ "<leader>r", group = "Rust" },
				{ "<leader>s", group = "Split" },
				{ "<leader>t", group = "Terminal/Test" },
				{ "<leader>u", group = "UI/Toggle" },
				{ "<leader>w", group = "Workspace" },
				{ "<leader>x", group = "Diagnostics" },
			})
		end,
	},
	{
		"b0o/incline.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			local devicons = require("nvim-web-devicons")
			require("incline").setup({
				window = {
					margin = { horizontal = 1, vertical = 1 },
					padding = 0,
				},
				hide = {
					cursorline = false,
					focused_win = false,
					only_win = false,
				},
				render = function(props)
					local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
					if filename == "" then
						filename = "[No Name]"
					end

					local icon, color = devicons.get_icon_color(filename)
					local modified = vim.bo[props.buf].modified and " ●" or ""

					return {
						{ "", guifg = "#151c3d" },
						{ icon and (" " .. icon .. " ") or " 󰈔 ", guifg = color or "#38bdf8", guibg = "#151c3d" },
						{ filename .. modified, gui = vim.bo[props.buf].modified and "bold" or "none", guifg = "#eef2ff", guibg = "#151c3d" },
						{ "", guifg = "#151c3d" },
					}
				end,
			})
		end,
	},
	{
		"folke/zen-mode.nvim",
		cmd = "ZenMode",
		keys = {
			{ "<leader>uz", "<cmd>ZenMode<cr>", desc = "Zen Mode" },
		},
		opts = {
			window = {
				backdrop = 0.92,
				width = 110,
				options = {
					number = false,
					relativenumber = false,
					signcolumn = "no",
				},
			},
			plugins = {
				options = {
					enabled = true,
					ruler = false,
					showcmd = false,
				},
				twilight = { enabled = false },
				gitsigns = { enabled = false },
			},
		},
	},
	{
		"goolord/alpha-nvim",
		event = "VimEnter",
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			dashboard.section.header.val = {
				"                                                                     ",
				"  ███████╗██████╗  ██████╗ ███████╗██████╗ ██╗   ██╗███╗   ██╗███╗   ██╗",
				"  ██╔════╝██╔══██╗██╔════╝ ██╔════╝██╔══██╗██║   ██║████╗  ██║████╗  ██║",
				"  █████╗  ██║  ██║██║  ███╗█████╗  ██████╔╝██║   ██║██╔██╗ ██║██╔██╗ ██║",
				"  ██╔══╝  ██║  ██║██║   ██║██╔══╝  ██╔══██╗██║   ██║██║╚██╗██║██║╚██╗██║",
				"  ███████╗██████╔╝╚██████╔╝███████╗██║  ██║╚██████╔╝██║ ╚████║██║ ╚████║",
				"  ╚══════╝╚═════╝  ╚═════╝ ╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝  ╚═══╝",
				"                                                                     ",
				"                 ⚡ E D G E R U N N E R S ⚡                          ",
				"                   🌙 LUCY // NETRUNNER                              ",
				"                                                                     ",
			}

			dashboard.section.buttons.val = {
				dashboard.button("f", "    Find file", ":Telescope find_files<CR>"),
				dashboard.button("r", "  󰄉  Recent files", ":Telescope oldfiles<CR>"),
				dashboard.button("g", "    Live grep", ":Telescope live_grep<CR>"),
				dashboard.button("e", "  󰙅  File Explorer", ":Neotree toggle filesystem reveal left<CR>"),
				dashboard.button("c", "    Edit Config", ":e $MYVIMRC<CR>"),
				dashboard.button("m", "  󱌣  Mason Tools", ":Mason<CR>"),
				dashboard.button("q", "    Quit Neovim", ":qa<CR>"),
			}

			dashboard.section.header.opts.hl = "AlphaHeader"
			dashboard.section.buttons.opts.hl = "AlphaButtons"
			dashboard.section.footer.opts.hl = "AlphaFooter"

			local tool_summary = {
				helpers.has("rust-analyzer") and "rust-analyzer" or "no rust-analyzer",
				helpers.has("gopls") and "gopls" or "no gopls",
				helpers.has("typescript-language-server") and "tsls" or "no tsls",
				helpers.has("prettier") and "prettier" or "no prettier",
			}

			dashboard.section.footer.val = {
				"Night City Grid: " .. table.concat(tool_summary, " | "),
			}

			alpha.setup(dashboard.opts)
		end,
	},
}
