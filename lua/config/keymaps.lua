local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlight" })
map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save File" })
map("i", "<C-s>", "<Esc><cmd>w<CR>a", { desc = "Save File" })
map("v", "<C-s>", "<Esc><cmd>w<CR>gv", { desc = "Save File" })

map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete Buffer" })
map("n", "<leader>bD", "<cmd>bdelete!<cr>", { desc = "Force Delete Buffer" })
map("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Pin Buffer" })
map("n", "<leader>bo", "<cmd>%bd|e#|bd#<cr>", { desc = "Delete Other Buffers" })

map("n", "<C-h>", "<C-w>h", { desc = "Go Left" })
map("n", "<C-j>", "<C-w>j", { desc = "Go Down" })
map("n", "<C-k>", "<C-w>k", { desc = "Go Up" })
map("n", "<C-l>", "<C-w>l", { desc = "Go Right" })

map("n", "<leader>sv", "<C-w>v", { desc = "Split Vertical" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split Horizontal" })
map("n", "<leader>se", "<C-w>=", { desc = "Equalize Splits" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close Split" })

map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Height" })
map("n", "<C-Left>", "<cmd>vertical resize -3<cr>", { desc = "Decrease Width" })
map("n", "<C-Right>", "<cmd>vertical resize +3<cr>", { desc = "Increase Width" })

map("v", "<", "<gv", { desc = "Indent Left" })
map("v", ">", ">gv", { desc = "Indent Right" })

map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move Line Down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move Line Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Line Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Line Up" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move Selection Down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move Selection Up" })

map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev Diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next Diagnostic" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics to Loclist" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to Clipboard" })
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from Clipboard" })
map({ "n", "v" }, "<leader>P", '"+P', { desc = "Paste Before Cursor" })
map({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete to Void" })

map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })
map("n", "<leader>ww", "<cmd>wa<cr>", { desc = "Save All" })
map("n", "<leader>ur", "<cmd>Lazy reload nvim-treesitter<cr>", { desc = "Reload Treesitter" })
map("n", "<leader>ub", function()
	require("config.theme").toggle_transparency()
end, { desc = "Toggle Solid/Transparent Background" })
