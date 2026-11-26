local M = {}

local state_file = vim.fn.stdpath("state") .. "/colorscheme.txt"

-- Saving the theme

local function save_theme(theme)
    vim.fn.mkdir(vim.fn.fnamemodify(statefile, ":h"), "p")
    
    local file = io.open(state_file, "w")

    if file then
        file:write(theme)
        file:close()

    end
end

function M.transparent()
    local groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "FloatBorder",
        "SignColumn",
        "EndOfBuffer",
        "LineNr",
        "CursorLineNr",
        "FoldColumn",
        "VertSplit",
        "WinSeparator",
        "StatusLine",
        "StatusLineNC",
        "TabLine",
        "TabLineFill",
        "TabLineSel",
        "Pmenu",
        "PmenuSel",
    } 

    for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, {
            bg = "none",
        })
    end
end


function M.load()
    local file = io.open(state_file, "r")

    if not file then
        return 
    end

    local theme = file:read("*l")
    file:close()

    if theme and theme ~= "" then
        pcall(vim.cmd.colorscheme, theme)
        M.transparent()
    end
end

function M.select()
    local builtin = require("telescope.builtin")
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    builtin.colorscheme({

        enable_preview = true,

        attach_mapping = function(prompt_bufnr, map)
            
            actions.select_default:replace(function()
               local selection = action_state.get_selected_entry()

               if not selection then 
                   return 
               end
               
               local theme = selection.value

               actions.close(prompt_bufnr)

               vim.cmd.colorscheme(theme)
               M.transparent()
               save_theme(theme)
            end)
            return true
        end,
    })
end

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        M.transparent()
    end,
})

return M
