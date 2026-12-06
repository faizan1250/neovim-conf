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

function M.cpp_build()
	if vim.fn.filereadable(vim.fn.getcwd() .. "/CMakeLists.txt") == 1 then
		vim.cmd("CMakeBuild")
		return
	end

	local file = vim.fn.expand("%:p")
	local ext = vim.fn.expand("%:e")
	if file == "" or (ext ~= "cpp" and ext ~= "cxx" and ext ~= "cc" and ext ~= "c") then
		vim.notify("Not a C/C++ file or CMake project", vim.log.levels.WARN)
		return
	end

	local bin = vim.fn.expand("%:p:r")
	local compiler = (ext == "c") and (M.has("clang") and "clang" or "gcc") or (M.has("clang++") and "clang++" or "g++")
	local std_flag = (ext == "c") and "-std=c17" or "-std=c++20"
	local cmd = string.format("%s %s -O2 -Wall -Wextra -g %s -o %s", compiler, std_flag, vim.fn.shellescape(file), vim.fn.shellescape(bin))

	vim.notify("Compiling " .. vim.fn.fnamemodify(file, ":t") .. "...", vim.log.levels.INFO)
	vim.fn.jobstart(cmd, {
		on_exit = function(_, code)
			if code == 0 then
				vim.notify("Build successful: " .. vim.fn.fnamemodify(bin, ":t"), vim.log.levels.INFO)
			else
				vim.notify("Build failed with code " .. code, vim.log.levels.ERROR)
			end
		end,
		stdout_buffered = true,
		stderr_buffered = true,
		on_stderr = function(_, data)
			if data and #data > 0 and data[1] ~= "" then
				vim.notify(table.concat(data, "\n"), vim.log.levels.ERROR)
			end
		end,
	})
end

function M.cpp_run()
	if vim.fn.filereadable(vim.fn.getcwd() .. "/CMakeLists.txt") == 1 then
		vim.cmd("CMakeRun")
		return
	end

	local file = vim.fn.expand("%:p")
	local ext = vim.fn.expand("%:e")
	if file == "" or (ext ~= "cpp" and ext ~= "cxx" and ext ~= "cc" and ext ~= "c") then
		vim.notify("Not a C/C++ file or CMake project", vim.log.levels.WARN)
		return
	end

	local bin = vim.fn.expand("%:p:r")
	local compiler = (ext == "c") and (M.has("clang") and "clang" or "gcc") or (M.has("clang++") and "clang++" or "g++")
	local std_flag = (ext == "c") and "-std=c17" or "-std=c++20"
	local full_cmd = string.format("%s %s -O2 -Wall -Wextra -g %s -o %s && %s", compiler, std_flag, vim.fn.shellescape(file), vim.fn.shellescape(bin), vim.fn.shellescape(bin))

	if vim.fn.exists(":TermExec") == 2 then
		vim.cmd(string.format('TermExec cmd="%s"', full_cmd:gsub('"', '\\"')))
	else
		vim.cmd("botright split | resize 12 | terminal " .. full_cmd)
	end
end

function M.cpp_debug()
	if vim.fn.filereadable(vim.fn.getcwd() .. "/CMakeLists.txt") == 1 then
		vim.cmd("CMakeDebug")
		return
	end

	local file = vim.fn.expand("%:p")
	local ext = vim.fn.expand("%:e")
	if file == "" or (ext ~= "cpp" and ext ~= "cxx" and ext ~= "cc" and ext ~= "c") then
		vim.notify("Not a C/C++ file or CMake project", vim.log.levels.WARN)
		return
	end

	local bin = vim.fn.expand("%:p:r")
	local compiler = (ext == "c") and (M.has("clang") and "clang" or "gcc") or (M.has("clang++") and "clang++" or "g++")
	local std_flag = (ext == "c") and "-std=c17" or "-std=c++20"
	local compile_cmd = string.format("%s %s -g %s -o %s", compiler, std_flag, vim.fn.shellescape(file), vim.fn.shellescape(bin))

	vim.notify("Compiling with debug symbols...", vim.log.levels.INFO)
	vim.fn.jobstart(compile_cmd, {
		on_exit = function(_, code)
			if code == 0 then
				vim.schedule(function()
					local dap = require("dap")
					dap.run({
						name = "Debug " .. vim.fn.fnamemodify(bin, ":t"),
						type = "codelldb",
						request = "launch",
						program = bin,
						cwd = vim.fn.getcwd(),
						stopOnEntry = false,
						runInTerminal = false,
					})
				end)
			else
				vim.notify("Compilation failed for debugging", vim.log.levels.ERROR)
			end
		end,
	})
end

function M.switch_source_header()
	local ok, ext = pcall(require, "clangd_extensions.switch_source_header")
	if ok and ext and ext.switch_source_header then
		ext.switch_source_header()
		return
	end

	if vim.fn.exists(":ClangdSwitchSourceHeader") == 2 then
		vim.cmd("ClangdSwitchSourceHeader")
	elseif vim.fn.exists(":LspClangdSwitchSourceHeader") == 2 then
		vim.cmd("LspClangdSwitchSourceHeader")
	else
		vim.notify("Clangd switch source/header not available", vim.log.levels.WARN)
	end
end

return M
