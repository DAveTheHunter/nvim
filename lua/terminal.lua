local M = {}

M.state = {
    buf = -1,
    win = -1,
}

function M.toggle()
    -- Close the terminal if it's already open
    if vim.api.nvim_win_is_valid(M.state.win) then
        vim.api.nvim_win_close(M.state.win, true)
        M.state.win = -1
        return
    end

    --Create buffer if needed
    if not vim.api.nvim_buf_is_valid(M.state.buf) then
        M.state.buf = vim.api.nvim_create_buf(false, true)
    end

    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.7)

    local opts = {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        style = "minimal",
        border = "rounded",
    }

    M.state.win = vim.api.nvim_open_win(M.state.buf,true, opts)

    -- start terminal if buffer is empty
    if vim.bo[M.state.buf].buftype ~= "terminal" then
        vim.fn.termopen(vim.o.shell)
    end

    vim.cmd("startinsert")
end

return M
