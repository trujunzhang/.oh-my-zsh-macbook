return {
    {
        "milanglacier/minuet-ai.nvim",
        event = "InsertEnter",
        config = function()
            require("minuet").setup {
                -- Choose your provider: "gemini", "openai", "claude", "codestral", "openai_fim_compatible", etc.
                provider = "gemini",
                provider_options = {
                    gemini = {
                        model = "gemini-2.5-flash",
                        -- Defaults to os.getenv("GEMINI_API_KEY")
                        optional = {
                            generationConfig = {
                                maxOutputTokens = 256,
                            },
                        },
                    },
                },
                -- Optional: Inline ghost-text frontend
                virtualtext = {
                    auto_trigger_ft = { "*" },
                    keymap = {
                        accept = "<A-A>",
                        accept_line = "<A-a>",
                        accept_word = "<A-w>",
                        prev = "<A-[>",
                        next = "<A-]>",
                        dismiss = "<A-e>",
                    },
                },
            }
        end,
    },

    -- Integrate with NvChad's default blink.cmp menu
    {
        "saghen/blink.cmp",
        -- config = function()
        --     require("blink-cmp").setup {
        --         keymap = {
        --             -- Manually invoke minuet completion.
        --             ["<A-y>"] = require("minuet").make_blink_map(),
        --         },
        --         sources = {
        --             -- Enable minuet for autocomplete
        --             default = { "lsp", "path", "buffer", "snippets", "minuet" },
        --             -- For manual completion only, remove 'minuet' from default
        --             providers = {
        --                 minuet = {
        --                     name = "minuet",
        --                     module = "minuet.blink",
        --                     async = true,
        --                     -- Should match minuet.config.request_timeout * 1000,
        --                     -- since minuet.config.request_timeout is in seconds
        --                     timeout_ms = 3000,
        --                     score_offset = 50, -- Gives minuet higher priority among suggestions
        --                 },
        --             },
        --         },
        --         -- Recommended to avoid unnecessary request
        --         completion = { trigger = { prefetch_on_insert = false } },
        --     }
        -- end,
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
