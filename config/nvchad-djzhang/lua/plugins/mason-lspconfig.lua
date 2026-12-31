return {
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            {
                "mason-org/mason.nvim",
                opts = {
                    ensure_installed = {
                        "lua-language-server",
                        "html-lsp",
                        "prettier",
                        "stylua",
                    },
                },
            },
            "neovim/nvim-lspconfig",
        },
        opts = {
            ensure_installed = {
                "bashls",
                "lua_ls",
                "ts_ls",
                "pyright",
                "yamlls",
                "jsonls",
                "eslint",
                "pyright",
            },
            automatic_installation = true, -- Auto-installs any server configured via lspconfig
        },
    },
}

