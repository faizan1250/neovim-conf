return {
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "?" },
			},
			current_line_blame = true,
			current_line_blame_opts = {
				virt_text = true,
				virt_text_pos = "eol",
				delay = 400,
			},
			word_diff = true,
			on_attach = function(bufnr)
				local gs = package.loaded.gitsigns
				local map = function(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
				end
				map("]h", gs.next_hunk, "Next Hunk")
				map("[h", gs.prev_hunk, "Prev Hunk")
				map("<leader>gp", gs.preview_hunk, "Preview Hunk")
				map("<leader>gr", gs.reset_hunk, "Reset Hunk")
				map("<leader>gb", gs.blame_line, "Blame Line")
				map("<leader>gS", gs.stage_hunk, "Stage Hunk")
				map("<leader>gu", gs.undo_stage_hunk, "Undo Stage Hunk")
				map("<leader>gD", gs.diffthis, "Diff This")
			end,
		},
	},
	{
		"NeogitOrg/neogit",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"sindrets/diffview.nvim",
			"nvim-telescope/telescope.nvim",
		},
		cmd = "Neogit",
		keys = {
			{ "<C-g>", "<cmd>Neogit kind=tab<cr>", desc = "Git Dashboard" },
			{ "<leader>gg", "<cmd>Neogit kind=tab<cr>", desc = "Git Dashboard" },
			{ "<leader>gc", "<cmd>Neogit commit<cr>", desc = "Git Commit" },
			{ "<leader>gp", "<cmd>Neogit pull<cr>", desc = "Git Pull" },
			{ "<leader>gP", "<cmd>Neogit push<cr>", desc = "Git Push" },
			{ "<leader>gl", "<cmd>Neogit log<cr>", desc = "Git Log" },
		},
		opts = {
			kind = "tab",
			integrations = {
				diffview = true,
				telescope = true,
			},
			disable_line_numbers = false,
			graph_style = "unicode",
			sections = {
				untracked = { folded = false },
				unstaged = { folded = false },
				staged = { folded = false },
				stashes = { folded = true },
				unpulled = { folded = false },
				unmerged = { folded = false },
				recent = { folded = true },
			},
		},
	},
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory" },
		keys = {
			{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Git Diff View" },
			{ "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Git File History" },
		},
		opts = {},
	},
}
