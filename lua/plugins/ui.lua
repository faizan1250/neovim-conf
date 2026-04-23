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
				transparent_background = false,
				show_end_of_buffer = false,
				color_overrides = {
					mocha = {
						base = "#11111b",
						mantle = "#0d1018",
						crust = "#080b12",
						surface0 = "#1b2133",
						surface1 = "#2b3046",
						surface2 = "#454b68",
						blue = "#7aa2f7",
						sapphire = "#74c7ec",
						sky = "#89dceb",
						teal = "#94e2d5",
						lavender = "#b4befe",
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
						NormalFloat = { fg = "#dce4ff", bg = "#181c2b" },
						FloatBorder = { fg = colors.blue, bg = "#181c2b" },
						FloatTitle = { fg = colors.sky, bg = "#181c2b", style = { "bold" } },
						WinSeparator = { fg = colors.surface1 },
						CursorLineNr = { fg = colors.yellow, style = { "bold" } },
						LineNr = { fg = colors.surface1 },
						Visual = { bg = "#283248" },
						Search = { fg = colors.base, bg = colors.blue, style = { "bold" } },
						IncSearch = { fg = colors.base, bg = colors.yellow, style = { "bold" } },
						Pmenu = { fg = "#dce4ff", bg = "#181c2b" },
						PmenuSel = { fg = colors.base, bg = colors.blue, style = { "bold" } },
						CmpBorder = { fg = colors.surface2, bg = "#181c2b" },
						TelescopeSelection = { fg = "#dce4ff", bg = "#1e2639", style = { "bold" } },
						TelescopePromptPrefix = { fg = colors.sky },
						NeoTreeTitleBar = { fg = colors.base, bg = colors.sky, style = { "bold" } },
						DiagnosticVirtualTextError = { fg = colors.red, bg = "#24161f", style = { "italic" } },
						DiagnosticVirtualTextWarn = { fg = colors.yellow, bg = "#292313", style = { "italic" } },
						DiagnosticVirtualTextInfo = { fg = colors.sky, bg = "#12232c", style = { "italic" } },
						DiagnosticVirtualTextHint = { fg = colors.teal, bg = "#142624", style = { "italic" } },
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
				fill = { bg = "#0d1018" },
				background = { fg = "#6c7086", bg = "#11111b" },
				buffer_selected = { fg = "#dce4ff", bg = "#1e2639", bold = true, italic = false },
				separator = { fg = "#0d1018", bg = "#0d1018" },
				separator_selected = { fg = "#0d1018", bg = "#1e2639" },
				tab_selected = { fg = "#89dceb", bg = "#1e2639", bold = true },
				diagnostic_selected = { fg = "#f9e2af", bg = "#1e2639", bold = true },
				modified_selected = { fg = "#89dceb", bg = "#1e2639" },
				close_button_selected = { fg = "#f38ba8", bg = "#1e2639" },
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
				{ "<leader>f", group = "Find" },
				{ "<leader>g", group = "Git" },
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
						{ "", guifg = "#1e2639" },
						{ icon and (" " .. icon .. " ") or " 󰈔 ", guifg = color or "#89dceb", guibg = "#1e2639" },
						{ filename .. modified, gui = vim.bo[props.buf].modified and "bold" or "none", guifg = "#dce4ff", guibg = "#1e2639" },
						{ "", guifg = "#1e2639" },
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
				"                                                     ",
				"               .          .            *             ",
				"         *            .        .              .      ",
				"    .         .      .-=========-.       .           ",
				"                 .  .'  *   .   * '.                 ",
				"              .   /  .      |      .\\    *           ",
				"                 /        .-+-._     \\               ",
				"          *     |      .-'  |   '-.   |      .       ",
				"                |     /     |      \\  |              ",
				"        .       |     \\   NEOVIM   /  |        *     ",
				"                |      '-._____.-'   |              ",
				"                 \\   .      |      . /               ",
				"           .      '.   *    |   .  .'      .         ",
				"                    '-=========-'                   ",
				"              Deep space focus. Terminal speed.      ",
			}

			dashboard.section.buttons.val = {
				dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
				dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
				dashboard.button("g", "  Live grep", ":Telescope live_grep<CR>"),
				dashboard.button("e", "  Explorer", ":Neotree toggle filesystem reveal left<CR>"),
				dashboard.button("c", "  Config", ":e $MYVIMRC<CR>"),
				dashboard.button("m", "  Mason", ":Mason<CR>"),
				dashboard.button("q", "  Quit", ":qa<CR>"),
			}

			local tool_summary = {
				helpers.has("gopls") and "gopls" or "no gopls",
				helpers.has("typescript-language-server") and "tsls" or "no tsls",
				helpers.has("prettier") and "prettier" or "no prettier",
			}

			dashboard.section.footer.val = {
				"Orbit: " .. table.concat(tool_summary, " | "),
			}

			alpha.setup(dashboard.opts)
		end,
	},
}
