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
}
