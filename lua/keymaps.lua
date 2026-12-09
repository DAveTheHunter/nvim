vim.g.mapleader = " "

vim.keymap.set("n", "E", "<cmd> NvimTreeToggle<CR>", { desc = "Toggle NvimTree file explorer" })


vim.keymap.set("n", "vs", "<cmd> vsplit <CR>", { desc = "Vertical split" })
vim.keymap.set("n", "hs", "<cmd> split <CR>", { desc = "Horizontal split" })


-- Oil

vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>", {
    desc = "Open Oil file explorer",
})

vim.keymap.set("n", "E", function()
     require("oil").open_float()
end, { desc = "Open Oil floating window"})


--floating terminal

vim.keymap.set("n", "<leader>t", function()
    require("terminal").toggle()
end, {desc = "Toggle floating terminal"})
