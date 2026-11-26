vim.g.mapleader = " "

vim.keymap.set("n", "E", "<cmd> NvimTreeToggle<CR>", { desc = "Toggle NvimTree file explorer" })


vim.keymap.set("n", "vs", "<cmd> vsplit <CR>", { desc = "Vertical split" })
vim.keymap.set("n", "hs", "<cmd> split <CR>", { desc = "Horizontal split" })
