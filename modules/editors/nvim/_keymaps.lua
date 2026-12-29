vim.g.mapleader = " "

local map = vim.keymap.set

-- space space: find files
map("n", "<leader><leader>", "<cmd>Telescope find_files<cr>", { desc = "Find files" })

-- explorer
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Explorer" })

-- search and buffers
map("n", "<leader>/", "<cmd>Telescope live_grep<cr>", { desc = "Search text" })
map("n", "<leader>b", "<cmd>Telescope buffers<cr>", { desc = "Buffers" })
map("n", "<leader>r", "<cmd>Telescope oldfiles<cr>", { desc = "Recent files" })

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "<esc>", "<cmd>nohlsearch<cr>")

-- move between splits
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
