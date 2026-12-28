-- LSP keymaps and diagnostics

local group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(event)
        local opts = { buffer = event.buf, silent = true }
        local map = vim.keymap.set

        map("n", "gd", vim.lsp.buf.definition, opts)
        map("n", "gD", vim.lsp.buf.declaration, opts)
        map("n", "gr", vim.lsp.buf.references, opts)
        map("n", "gi", vim.lsp.buf.implementation, opts)
        map("n", "K", vim.lsp.buf.hover, opts)

        map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        map("n", "<leader>cd", function()
            vim.diagnostic.open_float({
                scope = "line",
                border = "rounded",
                source = true,
                focusable = true,
                wrap = true,
            })
        end, opts)
        map("n", "<leader>rn", vim.lsp.buf.rename, opts)
        map("n", "<leader>f", function()
            vim.lsp.buf.format({ async = true })
        end, opts)

        map("n", "[d", vim.diagnostic.goto_prev, opts)
        map("n", "]d", vim.diagnostic.goto_next, opts)
        map("n", "<leader>d", vim.diagnostic.open_float, opts)
        map("n", "<leader>qf", vim.diagnostic.setloclist, opts)
    end,
})

-- Diagnostic display
vim.diagnostic.config({
    virtual_text = {
        spacing = 4,
        source = "if_many",
        prefix = "●",
    },

    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,

    float = {
        border = "rounded",
        source = true,
        header = "Diagnostics",
        focusable = true,
        wrap = true,
    },
})

-- GDScript LSP
vim.lsp.config("gdscript", {
    cmd = { "nc", "127.0.0.1", "6005" },
    filetypes = { "gdscript" },
    root_markers = { "project.godot" },
})

vim.lsp.enable("gdscript", "lua_ls")
