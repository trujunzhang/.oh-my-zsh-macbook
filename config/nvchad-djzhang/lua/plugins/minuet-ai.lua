return {
    {
        "milanglacier/minuet-ai.nvim",
        event = "InsertEnter",
        config = function()
            require("minuet").setup {
                provider = "openai_fim_compatible",
                n_completions = 1,
                context_window = 512,
                provider_options = {
                    openai_fim_compatible = {
                        api_key = "TERM", -- Any non-empty env var name works for local servers
                        end_point = "http://localhost:1234/v1/completions",
                        model = "qwen2.5-coder-7b-instruct-mlx",
                    },
                },
                virtualtext = {
                    auto_trigger_ft = { "*" },
                    -- keymap = { accept = "<A-A>", accept_line = "<A-a>", dismiss = "<A-e>" },
                    keymap = { accept = "<right>", accept_line = "<A-a>", dismiss = "<A-e>" },
                },
            }
        end,
    },

    -- Integrate with NvChad's default blink.cmp menu
    {
        "saghen/blink.cmp",
        opts = function(_, opts)
            opts.keymap = opts.keymap or {}
            -- opts.keymap["<A-y>"] = {
            opts.keymap["<C-h>"] = {
                function(cmp)
                    cmp.show { providers = { "minuet" } }
                end,
            }

            opts.sources = opts.sources or {}
            opts.sources.default = opts.sources.default or { "lsp", "path", "snippets", "buffer" }
            table.insert(opts.sources.default, "minuet")

            opts.sources.providers = opts.sources.providers or {}
            opts.sources.providers.minuet = {
                name = "minuet",
                module = "minuet.blink",
                async = true,
                timeout_ms = 3000,
                score_offset = 50,
            }

            opts.completion = opts.completion or {}
            opts.completion.trigger = { prefetch_on_insert = false }
        end,
    },
}
