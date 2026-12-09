require("oil").setup({
    default_file_explorer = true,

    columns = {
        "icon",
    },

    view_options = {
        show_hidden = true,
    },

    float = {
        padding = 4,
        max_width = 90,
        max_height = 30,
        border = "rounded",

        win_options = {
            winblend = 0,
        },
    },

    keymaps = {
        ["<CR>"] = "actions.select",
        ["-"] = "actions.parent",
        ["q"] = "actions.close",
        ["g."] = "actions.toggle_hidden",
    },
})
