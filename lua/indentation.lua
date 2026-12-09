-- -- python
--
-- vim.api.nvim_create_autocmd("FileType", {
--     pattern = "python",
--     callback = function()
--         vim.opt_local.shiftwidth = 4
--         vim.opt_local.tabstop = 4
--         vim.opt_local.softtabstop = 4
--     end,
-- })
--
-- -- C
-- vim.api.nvim_create_augroup("FileType", {
--     pattern = "c",
--     callback = function()
--         vim.opt_local_shiftwidth = 4
--         vim.opt_local.tabstop = 4
--         vim.opt_local.softtabstop = 4
--     end,
-- })

-- Default indentation
vim.opt.expandtab = true
vim.opt.autoindent = true

-- Python
vim.api.nvim_create_autocmd("FileType", {
    pattern = "python",
    callback = function()
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.softtabstop = 4
    end,
})

-- C
vim.api.nvim_create_autocmd("FileType", {
    pattern = "c",
    callback = function()
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.cindent = true
    end,
})
