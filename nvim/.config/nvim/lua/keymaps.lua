local map = vim.keymap.set

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Right window" })

-- Buffers
map("n", "<S-h>", ":bprevious<CR>", { desc = "Prev buffer", silent = true })
map("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer", silent = true })

-- Clear search
map("n", "<Esc>", ":noh<CR>", { silent = true })

-- Better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Move lines
map("v", "J", ":m '>+1<CR>gv=gv", { silent = true })
map("v", "K", ":m '<-2<CR>gv=gv", { silent = true })

-- File explorer
map("n", "<leader>e", ":Neotree toggle<CR>", { desc = "File explorer", silent = true })

-- Telescope
map("n", "<leader>ff", ":Telescope find_files<CR>", { desc = "Find files", silent = true })
map("n", "<leader>fg", ":Telescope live_grep<CR>", { desc = "Live grep", silent = true })
map("n", "<leader>fb", ":Telescope buffers<CR>", { desc = "Buffers", silent = true })
map("n", "<leader>fh", ":Telescope help_tags<CR>", { desc = "Help", silent = true })
