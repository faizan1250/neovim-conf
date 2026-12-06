vim.api.nvim_create_user_command("FormatDisable", function(args)
	if args.bang then
		vim.b.disable_autoformat = true
	else
		vim.g.disable_autoformat = true
	end
end, { bang = true })

vim.api.nvim_create_user_command("FormatEnable", function()
	vim.b.disable_autoformat = false
	vim.g.disable_autoformat = false
end, {})

vim.api.nvim_create_user_command("DevToolsInstall", function()
	local config_root = vim.fn.stdpath("config")
	local script = config_root .. "/scripts/install-dev-tools.sh"

	if vim.fn.filereadable(script) == 0 then
		vim.notify("Missing bootstrap script: " .. script, vim.log.levels.ERROR)
		return
	end

	vim.cmd("botright split")
	vim.cmd("resize 14")
	vim.cmd("terminal bash " .. vim.fn.fnameescape(script))
end, {})

vim.api.nvim_create_user_command("ToggleBg", function()
	require("config.theme").toggle_transparency()
end, { desc = "Toggle Solid and Transparent Background" })

