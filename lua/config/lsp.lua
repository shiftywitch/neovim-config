vim.pack.add {
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/mason-org/mason.nvim' },
    { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
    { src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
}

require('mason').setup()
require('mason-lspconfig').setup {
    ensure_installed = {
        "lua_ls",
        "ts_ls"
    },
    automatic_enable = {
        "lua_ls",
        "ts_ls"
    }
}

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client:supports_method('textDocument/completion') then
            vim.opt.completeopt = { 'menu', 'menuone', 'noinsert', 'fuzzy', 'popup' }
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
            vim.keymap.set("i", "<C-space>", function()
                vim.lsp.completion.get()
            end)
        end

        vim.keymap.set("n", "<leader>lf", function()
            vim.lsp.buf.format({ bufnr = ev.buf })
        end)
    end
})

vim.diagnostic.config({ virtual_lines = { current_line = false } })
