local M = {}

function M.has(bin)
	return vim.fn.executable(bin) == 1
end

function M.toggle_inlay_hints()
	if not vim.lsp.inlay_hint then
		return
	end

	local ok, enabled = pcall(vim.lsp.inlay_hint.is_enabled, { bufnr = 0 })
	if not ok then
		enabled = false
	end

	vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
end

function M.code_action(kind)
	return function()
		vim.lsp.buf.code_action({
			apply = true,
			context = { only = { kind }, diagnostics = {} },
		})
	end
end

function M.organize_imports()
	M.code_action("source.organizeImports")()
end

function M.set_terminal_keymaps()
	local opts = { buffer = 0 }
	vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], opts)
	vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
	vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
	vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
	vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
end

function M.neo_tree_copy_path(state)
	local node = state and state.tree and state.tree:get_node()
	if not node then
		return
	end

	local path = node.path or node:get_id()
	if not path or path == "" then
		return
	end

	vim.fn.setreg("+", path)
	vim.fn.setreg('"', path)
	vim.notify("Copied path: " .. path)
end

return M
