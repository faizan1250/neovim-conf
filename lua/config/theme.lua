local M = {}

local function set_hl(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- =============================================================================
-- ⚡ CYBERPUNK EDGERUNNERS (LUCY) ULTRA-LUMINOUS PALETTE
-- =============================================================================
local C = {
	bg = "NONE",
	bg_solid = "#080a14", -- Deep obsidian foundation for solid mode
	bg_float = "#0c1024",
	bg_popup = "#0f142e",
	bg_cursorline = "#141b38",
	bg_visual = "#263675",

	-- Max Contrast Foreground (Pure white on dark backing)
	fg = "#ffffff",
	fg_dim = "#d0d8f0",
	fg_subtle = "#7e8ebf",

	-- Lucy Neon Accents (Bright & High Saturation)
	cyan = "#00f0ff",      -- Neon Sandevistan Cyan (Functions, Normal Mode)
	cyan_soft = "#8be9fd", -- Hair Tip Cyan
	magenta = "#ff2e97",   -- Lucy Razor Magenta (Keywords, Operators, Insert Mode)
	yellow = "#ffe600",    -- Bright Solar Yellow (Strings, Warnings, Visual Mode)
	danger = "#ff3355",    -- Collar Crimson (Errors, Danger, Command Mode)
	success = "#3dffb0",   -- Neon Mint (Numbers, Booleans, Success)
	lavender = "#d8b4fe",  -- Lucy Hair Lilac (Types, Structures)

	-- Super Luminous Comment Color (Bold & bright lavender - NEVER dull or muddy!)
	comment = "#b8c5f8",
	comment_doc = "#c8d4ff",
}

local is_transparent = true

function M.apply_space_highlights()
	local current_bg = is_transparent and "NONE" or C.bg_solid
	local current_nc = is_transparent and "NONE" or "#060810"

	local groups = {
		-- Base editor background
		Normal = { fg = C.fg, bg = current_bg },
		NormalNC = { fg = C.fg_dim, bg = current_nc },
		SignColumn = { bg = current_bg },
		FoldColumn = { bg = current_bg },
		EndOfBuffer = { fg = "#162040", bg = current_bg },

		-- Cursor line with neon starlight glow
		CursorLine = { bg = C.bg_cursorline },
		CursorLineNr = { fg = C.cyan, bold = true },
		LineNr = { fg = C.fg_subtle },

		-- Selection & search
		Visual = { bg = C.bg_visual },
		Search = { fg = "#070914", bg = C.cyan, bold = true },
		IncSearch = { fg = "#070914", bg = C.yellow, bold = true },
		MatchParen = { fg = "#070914", bg = C.cyan_soft, bold = true },

		-- Floating windows (Telescope, Hover, Autocomplete) - solid, opaque for 100% legibility
		NormalFloat = { fg = C.fg, bg = C.bg_float },
		FloatBorder = { fg = C.cyan, bg = C.bg_float },
		FloatTitle = { fg = C.magenta, bg = C.bg_float, bold = true },

		-- Windows separator (Hot Magenta)
		WinSeparator = { fg = C.magenta, bg = "NONE" },

		-- Diagnostics (Max Contrast)
		DiagnosticError = { fg = C.danger, bold = true },
		DiagnosticWarn = { fg = C.yellow, bold = true },
		DiagnosticInfo = { fg = C.cyan, bold = true },
		DiagnosticHint = { fg = C.success, bold = true },
		DiagnosticVirtualTextError = { fg = C.danger, bg = "#291018", bold = true, italic = true },
		DiagnosticVirtualTextWarn = { fg = C.yellow, bg = "#292410", bold = true, italic = true },
		DiagnosticVirtualTextInfo = { fg = C.cyan, bg = "#0c1b2e", bold = true, italic = true },
		DiagnosticVirtualTextHint = { fg = C.success, bg = "#0c261e", bold = true, italic = true },
		DiagnosticUnderlineError = { undercurl = true, sp = C.danger },
		DiagnosticUnderlineWarn = { undercurl = true, sp = C.yellow },
		DiagnosticUnderlineInfo = { undercurl = true, sp = C.cyan },
		DiagnosticUnderlineHint = { undercurl = true, sp = C.success },

		-- Completion popup menu
		Pmenu = { fg = C.fg, bg = C.bg_popup },
		PmenuSel = { fg = "#070914", bg = C.cyan, bold = true },
		PmenuThumb = { bg = C.cyan },
		PmenuSbar = { bg = "#141c38" },
		CmpBorder = { fg = C.cyan, bg = C.bg_popup },

		-- NeoTree (file explorer)
		NeoTreeNormal = { fg = C.fg, bg = current_bg },
		NeoTreeNormalNC = { fg = C.fg_dim, bg = current_nc },
		NeoTreeFloatBorder = { fg = C.cyan, bg = C.bg_float },
		NeoTreeWinSeparator = { fg = C.magenta, bg = "NONE" },
		NeoTreeTitleBar = { fg = "#070914", bg = C.cyan, bold = true },
		NeoTreeDirectoryIcon = { fg = C.cyan },
		NeoTreeDirectoryName = { fg = C.cyan_soft, bold = true },
		NeoTreeFileName = { fg = C.fg },
		NeoTreeGitModified = { fg = C.yellow },
		NeoTreeGitUntracked = { fg = C.magenta },

		-- Telescope (Fuzzy Finder)
		TelescopeBorder = { fg = C.cyan, bg = C.bg_float },
		TelescopePromptBorder = { fg = C.magenta, bg = C.bg_popup },
		TelescopePromptNormal = { fg = C.fg, bg = C.bg_popup },
		TelescopePromptTitle = { fg = "#070914", bg = C.magenta, bold = true },
		TelescopeResultsTitle = { fg = "#070914", bg = C.cyan, bold = true },
		TelescopePreviewTitle = { fg = "#070914", bg = C.yellow, bold = true },
		TelescopeSelection = { fg = "#ffffff", bg = C.bg_visual, bold = true },

		-- Statusline & Tabs
		StatusLine = { fg = C.fg, bg = "#0d1124" },
		StatusLineNC = { fg = C.fg_subtle, bg = "NONE" },
		TabLineSel = { fg = C.cyan, bg = "#181236", bold = true },
		TabLine = { fg = C.fg_subtle, bg = "#070914" },
		WinBar = { fg = C.fg, bg = "NONE" },
		WinBarNC = { fg = C.fg_subtle, bg = "NONE" },

		-- =========================================================================
		-- ⚡ TREESITTER SYNTAX HIGHLIGHTS (ULTRA-LUMINOUS HIGH CONTRAST)
		-- =========================================================================
		-- Functions: Neon Cyan (Bold, Radiant)
		["@function"] = { fg = C.cyan, bold = true },
		["@function.call"] = { fg = C.cyan, bold = true },
		["@function.builtin"] = { fg = C.cyan_soft, bold = true },
		["@function.macro"] = { fg = C.cyan_soft, bold = true },
		["@method"] = { fg = C.cyan, bold = true },
		["@method.call"] = { fg = C.cyan, bold = true },

		-- Keywords & Operators: Hot Magenta (Bold, Italic, Razor Sharp)
		["@keyword"] = { fg = C.magenta, bold = true, italic = true },
		["@keyword.function"] = { fg = C.magenta, bold = true, italic = true },
		["@keyword.return"] = { fg = C.magenta, bold = true },
		["@keyword.operator"] = { fg = C.magenta, bold = true },
		["@conditional"] = { fg = C.magenta, bold = true, italic = true },
		["@repeat"] = { fg = C.magenta, bold = true, italic = true },
		["@operator"] = { fg = C.magenta, bold = true },

		-- Strings: Bright Solar Yellow (Luminous & Eye-catching)
		["@string"] = { fg = C.yellow, bold = true },
		["@string.regex"] = { fg = C.success, bold = true },
		["@string.escape"] = { fg = C.success, bold = true },
		["@string.special"] = { fg = C.cyan_soft, bold = true },

		-- Numbers, Booleans, Constants: Neon Mint & Electric Yellow
		["@number"] = { fg = C.success, bold = true },
		["@float"] = { fg = C.success, bold = true },
		["@boolean"] = { fg = C.success, bold = true },
		["@constant"] = { fg = C.yellow, bold = true },
		["@constant.builtin"] = { fg = C.yellow, bold = true },

		-- Types & Structures: Lucy Lavender Hair (Soft Lilac Glow)
		["@type"] = { fg = C.lavender, bold = true },
		["@type.builtin"] = { fg = C.lavender, bold = true },
		["@type.qualifier"] = { fg = C.magenta, bold = true, italic = true },
		["@structure"] = { fg = C.lavender, bold = true },

		-- Variables & Identifiers: Pure Crisp Starlight White
		["@variable"] = { fg = C.fg },
		["@variable.builtin"] = { fg = C.magenta, bold = true, italic = true },
		["@variable.parameter"] = { fg = "#e2e8f0", italic = true },
		["@field"] = { fg = "#e0e7ff" },
		["@property"] = { fg = "#e0e7ff" },

		-- Comments: Super Luminous Lavender-White (NEVER DULL OR HARD TO READ!)
		["@comment"] = { fg = C.comment, bold = true, italic = true },
		["@comment.documentation"] = { fg = C.comment_doc, bold = true, italic = true },
		["@comment.todo"] = { fg = "#070914", bg = C.yellow, bold = true },
		["@comment.note"] = { fg = "#070914", bg = C.cyan, bold = true },
		["@comment.warning"] = { fg = "#070914", bg = C.yellow, bold = true },
		["@comment.danger"] = { fg = "#ffffff", bg = C.danger, bold = true },

		-- Punctuation & Delimiters: Hair Tip Glowing Cyan
		["@punctuation"] = { fg = C.cyan_soft },
		["@punctuation.delimiter"] = { fg = C.cyan_soft },
		["@punctuation.bracket"] = { fg = C.cyan, bold = true },
		["@punctuation.special"] = { fg = C.magenta, bold = true },

		-- Alpha Dashboard Cyberpunk Theme
		AlphaHeader = { fg = C.cyan, bold = true },
		AlphaButtons = { fg = C.magenta },
		AlphaShortcut = { fg = C.yellow, bold = true },
		AlphaFooter = { fg = C.comment, italic = true },
	}

	for group, opts in pairs(groups) do
		set_hl(group, opts)
	end
end

-- Toggle between Transparent (Lucy Wallpaper) and Solid Obsidian (Max Contrast)
function M.toggle_transparency()
	is_transparent = not is_transparent
	M.apply_space_highlights()
	local mode_str = is_transparent and "Transparent (Lucy Artwork)" or "Solid Obsidian (Maximum Contrast)"
	vim.notify("Editor Background: " .. mode_str, vim.log.levels.INFO, { title = "Cyberpunk HUD" })
end

-- =============================================================================
-- 🌌 LUALINE CYBERPUNK EDGERUNNERS (LUCY) THEME
-- =============================================================================
function M.lualine_space_theme()
	return {
		normal = {
			a = { fg = "#070914", bg = C.cyan, gui = "bold" },
			b = { fg = C.fg, bg = "#182048" },
			c = { fg = C.fg_dim, bg = "#090d20" },
		},
		insert = {
			a = { fg = "#070914", bg = C.magenta, gui = "bold" },
			b = { fg = C.fg, bg = "#251230" },
			c = { fg = C.fg_dim, bg = "#090d20" },
		},
		visual = {
			a = { fg = "#070914", bg = C.yellow, gui = "bold" },
			b = { fg = C.fg, bg = "#282312" },
			c = { fg = C.fg_dim, bg = "#090d20" },
		},
		command = {
			a = { fg = "#ffffff", bg = C.danger, gui = "bold" },
			b = { fg = C.fg, bg = "#28121a" },
			c = { fg = C.fg_dim, bg = "#090d20" },
		},
		replace = {
			a = { fg = "#070914", bg = "#fb923c", gui = "bold" },
			b = { fg = C.fg, bg = "#251b14" },
			c = { fg = C.fg_dim, bg = "#090d20" },
		},
		inactive = {
			a = { fg = C.fg_subtle, bg = "#070914" },
			b = { fg = C.fg_subtle, bg = "#070914" },
			c = { fg = C.fg_subtle, bg = "#070914" },
		},
	}
end

return M
