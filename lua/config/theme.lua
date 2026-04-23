local M = {}

local function set_hl(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

function M.apply_space_highlights()
	local groups = {
		Normal = { fg = "#d9e0ee", bg = "#11111b" },
		NormalNC = { fg = "#bac2de", bg = "#11111b" },
		NormalFloat = { fg = "#dce4ff", bg = "#181c2b" },
		FloatBorder = { fg = "#7aa2f7", bg = "#181c2b" },
		FloatTitle = { fg = "#89dceb", bg = "#181c2b", bold = true },
		WinSeparator = { fg = "#31354f" },
		CursorLine = { bg = "#181c2b" },
		CursorLineNr = { fg = "#f9e2af", bold = true },
		LineNr = { fg = "#454b68" },
		Visual = { bg = "#283248" },
		Search = { fg = "#11111b", bg = "#89b4fa", bold = true },
		IncSearch = { fg = "#11111b", bg = "#f9e2af", bold = true },
		MatchParen = { fg = "#11111b", bg = "#89dceb", bold = true },
		DiagnosticVirtualTextError = { fg = "#f38ba8", bg = "#24161f", italic = true },
		DiagnosticVirtualTextWarn = { fg = "#f9e2af", bg = "#292313", italic = true },
		DiagnosticVirtualTextInfo = { fg = "#89dceb", bg = "#12232c", italic = true },
		DiagnosticVirtualTextHint = { fg = "#94e2d5", bg = "#142624", italic = true },
		DiagnosticUnderlineError = { undercurl = true, sp = "#f38ba8" },
		DiagnosticUnderlineWarn = { undercurl = true, sp = "#f9e2af" },
		DiagnosticUnderlineInfo = { undercurl = true, sp = "#89dceb" },
		DiagnosticUnderlineHint = { undercurl = true, sp = "#94e2d5" },
		Pmenu = { fg = "#dce4ff", bg = "#181c2b" },
		PmenuSel = { fg = "#11111b", bg = "#89b4fa", bold = true },
		PmenuThumb = { bg = "#7aa2f7" },
		PmenuSbar = { bg = "#1e2235" },
		NeoTreeNormal = { fg = "#cdd6f4", bg = "#10131f" },
		NeoTreeNormalNC = { fg = "#bac2de", bg = "#10131f" },
		NeoTreeFloatBorder = { fg = "#7aa2f7", bg = "#10131f" },
		NeoTreeWinSeparator = { fg = "#2b3046", bg = "#10131f" },
		NeoTreeTitleBar = { fg = "#11111b", bg = "#89dceb", bold = true },
		TelescopeBorder = { fg = "#31354f", bg = "#11111b" },
		TelescopePromptBorder = { fg = "#7aa2f7", bg = "#151a28" },
		TelescopePromptNormal = { fg = "#dce4ff", bg = "#151a28" },
		TelescopePromptTitle = { fg = "#11111b", bg = "#89dceb", bold = true },
		TelescopeResultsTitle = { fg = "#11111b", bg = "#7aa2f7", bold = true },
		TelescopePreviewTitle = { fg = "#11111b", bg = "#f9e2af", bold = true },
		TelescopeSelection = { fg = "#dce4ff", bg = "#1e2639", bold = true },
		StatusLine = { fg = "#dce4ff", bg = "#151a28" },
		StatusLineNC = { fg = "#6c7086", bg = "#11111b" },
		TabLineSel = { fg = "#dce4ff", bg = "#1e2639", bold = true },
		TabLine = { fg = "#7f849c", bg = "#11111b" },
		WinBar = { fg = "#b8c0e0", bg = "#11111b" },
		WinBarNC = { fg = "#6c7086", bg = "#11111b" },
	}

	for group, opts in pairs(groups) do
		set_hl(group, opts)
	end
end

function M.lualine_space_theme()
	return {
		normal = {
			a = { fg = "#11111b", bg = "#89dceb", gui = "bold" },
			b = { fg = "#dce4ff", bg = "#1e2639" },
			c = { fg = "#b8c0e0", bg = "#151a28" },
		},
		insert = {
			a = { fg = "#11111b", bg = "#89b4fa", gui = "bold" },
			b = { fg = "#dce4ff", bg = "#1e2639" },
		},
		visual = {
			a = { fg = "#11111b", bg = "#cba6f7", gui = "bold" },
			b = { fg = "#dce4ff", bg = "#1e2639" },
		},
		replace = {
			a = { fg = "#11111b", bg = "#f38ba8", gui = "bold" },
			b = { fg = "#dce4ff", bg = "#1e2639" },
		},
		command = {
			a = { fg = "#11111b", bg = "#f9e2af", gui = "bold" },
			b = { fg = "#dce4ff", bg = "#1e2639" },
		},
		inactive = {
			a = { fg = "#6c7086", bg = "#11111b" },
			b = { fg = "#6c7086", bg = "#11111b" },
			c = { fg = "#6c7086", bg = "#11111b" },
		},
	}
end

return M
