require("mason").setup()

vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format Local buffer" })
vim.keymap.set("n", "df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.diagnostic.config({ virtual_text = true })

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("mini.completion").get_lsp_capabilities())

vim.lsp.config("*", { capabilities = capabilities })

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } },
        },
    },
})

vim.lsp.enable({
    "python-lsp-server",
    "qmlls",
    "pyright",
    "lua_ls",
    "typescript-language-server",
    "marksman",
    "gopls",
    "rust_analyzer",
    "clangd",
})

-- Lua Language Server

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },

            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
            },

            completion = {
                callSnippet = "Replace",
            },

            telemetry = {
                enable = false,
            },
        },
    },
})

vim.lsp.enable("lua_ls")

-- javascript/typescript

vim.lsp.config("ts_ls", {
    settings = {
        typescript = {
            preferences = {
                includeCompletionsForModuleExports = true,
            },
        },
        javascript = {
            preferences = {
                includeCompletionsForModuleExports = true,
            },
        },
    },
})

-- C/Cpp

vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
    },
})


