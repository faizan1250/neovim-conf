local helpers = require("config.helpers")
local theme = require("config.theme")

vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("space-colors", { clear = true }),
	callback = theme.apply_space_highlights,
})

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight on yank",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank({ timeout = 180 })
	end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
	group = vim.api.nvim_create_augroup("trim-whitespace", { clear = true }),
	callback = function(args)
		local skip = {
			diff = true,
			markdown = true,
		}

		if not vim.bo[args.buf].modifiable or vim.bo[args.buf].binary or skip[vim.bo[args.buf].filetype] then
			return
		end

		local save = vim.fn.getpos(".")
		vim.cmd([[%s/\s\+$//e]])
		vim.fn.setpos(".", save)
	end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
	group = vim.api.nvim_create_augroup("last-loc", { clear = true }),
	callback = function(args)
		local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
		local line_count = vim.api.nvim_buf_line_count(args.buf)
		if mark[1] > 0 and mark[1] <= line_count then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("close-with-q", { clear = true }),
	pattern = { "qf", "help", "man", "lspinfo", "checkhealth", "notify", "lazy", "Mason" },
	callback = function(event)
		vim.bo[event.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
	end,
})

vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("terminal-behavior", { clear = true }),
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		helpers.set_terminal_keymaps()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("go-maps", { clear = true }),
	pattern = "go",
	callback = function(event)
		local opts = { buffer = event.buf }
		vim.keymap.set("n", "<leader>gi", "<cmd>GoIfErr<cr>", vim.tbl_extend("force", opts, { desc = "Go IfErr" }))
		vim.keymap.set("n", "<leader>gt", "<cmd>GoTestFunc<cr>", vim.tbl_extend("force", opts, { desc = "Go Test Func" }))
		vim.keymap.set("n", "<leader>gT", "<cmd>GoTestFile<cr>", vim.tbl_extend("force", opts, { desc = "Go Test File" }))
		vim.keymap.set("n", "<leader>ga", "<cmd>GoAlt<cr>", vim.tbl_extend("force", opts, { desc = "Go Alternate" }))
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("web-maps", { clear = true }),
	pattern = { "javascriptreact", "typescriptreact" },
	callback = function(event)
		vim.bo[event.buf].commentstring = "{/* %s */}"
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	group = vim.api.nvim_create_augroup("bun-files", { clear = true }),
	pattern = { "bun.lockb", "bunfig.toml" },
	callback = function()
		vim.bo.filetype = "toml"
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("rust-buffer-settings", { clear = true }),
	pattern = "rust",
	callback = function(event)
		vim.bo[event.buf].tabstop = 4
		vim.bo[event.buf].shiftwidth = 4
		vim.bo[event.buf].softtabstop = 4
		vim.bo[event.buf].expandtab = true
		vim.bo[event.buf].commentstring = "// %s"
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("cpp-buffer-settings", { clear = true }),
	pattern = { "c", "cpp", "objc", "objcpp" },
	callback = function(event)
		vim.bo[event.buf].tabstop = 4
		vim.bo[event.buf].shiftwidth = 4
		vim.bo[event.buf].softtabstop = 4
		vim.bo[event.buf].expandtab = true
		vim.bo[event.buf].commentstring = "// %s"

		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
		end

		map("n", "<A-o>", helpers.switch_source_header, "Switch Source/Header")
		map("n", "gs", helpers.switch_source_header, "Switch Source/Header")
		map("n", "<leader>Cs", helpers.switch_source_header, "Switch Source/Header")
		map("n", "<leader>Cb", helpers.cpp_build, "Build (CMake/Single File)")
		map("n", "<leader>Cr", helpers.cpp_run, "Run (CMake/Single File)")
		map("n", "<leader>Cd", helpers.cpp_debug, "Debug (CMake/Single File)")
	end,
})

-- Notify WezTerm terminal emulator of Neovim lifecycle for dynamic blurry/unblurred backgrounds
vim.api.nvim_create_autocmd({ "VimEnter", "FocusGained" }, {
	group = vim.api.nvim_create_augroup("wezterm-nvim-status", { clear = true }),
	callback = function()
		io.stdout:write("\027]1337;SetUserVar=IN_NVIM=MQ==\007")
	end,
})

vim.api.nvim_create_autocmd({ "VimLeavePre", "FocusLost" }, {
	group = "wezterm-nvim-status",
	callback = function()
		io.stdout:write("\027]1337;SetUserVar=IN_NVIM=MA==\007")
	end,
})

