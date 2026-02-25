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
        vim.keymap.set("n", "<leader>lf", function()
            vim.lsp.buf.format({ bufnr = ev.buf })
        end)
    end
})

vim.diagnostic.config({ virtual_text = true, underline = true, signs = true })
