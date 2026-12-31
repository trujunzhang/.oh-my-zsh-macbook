return {

    -- These are some examples, uncomment them if you want to see them work!
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        -- opts = {
        --     servers = {
        --         bashls = {
        --             enabled = true,
        --             filetypes = { "sh", "zsh" },
        --         },
        --     },
        -- },
        config = function()
            -- require "configs.lspconfig"
            -- local on_attach = require("nvchad.configs.lspconfig").on_attach
            -- local on_init = require("nvchad.configs.lspconfig").on_init
            -- local capabilities = require("nvchad.configs.lspconfig").capabilities
            --
            -- local lspconfig = require "lspconfig"
            -- local servers = { "html", "cssls", "bashls" } -- Add "bashls" here
            --
            -- for _, lsp in ipairs(servers) do
            --     lspconfig[lsp].setup {
            --         on_attach = on_attach,
            --         on_init = on_init,
            --         capabilities = capabilities,
            --     }
            -- end

            vim.lsp.config("bashls", {
                -- Optional: customize settings passed to bash-language-server
                settings = {
                    bashIde = {
                        globPattern = "*@(.sh|.inc|.bash|.command)",
                    },
                },
            })
            vim.lsp.enable "bashls"
        end,
    },
}
