vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

if vim.fn.has("gui_running") == 1 then
	vim.opt.guifont = "JetBrainsMono Nerd Font:h13"
end

if vim.iter then
	vim.tbl_flatten = function(t)
		return vim.iter(t):flatten(math.huge):totable()
	end
end

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 4
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.updatetime = 200
vim.opt.timeoutlen = 300
vim.opt.completeopt = "menu,menuone,noselect"
vim.opt.expandtab = false
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.cursorline = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.mouse = "a"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.clipboard = "unnamedplus"
vim.opt.wrap = false
vim.opt.linebreak = true
vim.opt.list = true
vim.opt.listchars = {
	tab = "» ",
	trail = "·",
	nbsp = "␣",
	extends = "›",
	precedes = "‹",
}
vim.opt.inccommand = "split"
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.showmode = false
vim.opt.cmdheight = 0
vim.opt.laststatus = 3
vim.opt.pumheight = 12
vim.opt.pumblend = 10
vim.opt.winblend = 10
vim.opt.confirm = true
vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.opt.conceallevel = 2
vim.opt.showtabline = 2
vim.opt.splitkeep = "screen"
vim.opt.title = true
vim.opt.titlestring = "nvim %t"
vim.opt.fillchars = {
	eob = " ",
	fold = " ",
	foldopen = "v",
	foldclose = ">",
	foldsep = " ",
	diff = "/",
}
vim.opt.sessionoptions = {
	"buffers",
	"curdir",
	"folds",
	"globals",
	"help",
	"localoptions",
	"tabpages",
	"terminal",
	"winsize",
}
vim.opt.shortmess:append("c")

if vim.fn.has("nvim-0.10") == 1 then
	vim.opt.smoothscroll = true
	vim.opt.winborder = "rounded"
end

if vim.fn.has("wsl") == 1 then
	vim.g.clipboard = {
		name = "WslClipboard",
		copy = { ["+"] = "clip.exe", ["*"] = "clip.exe" },
		paste = {
			["+"] = 'powershell.exe -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
			["*"] = 'powershell.exe -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
		},
		cache_enabled = 0,
	}
end
