local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "autopep8" },
    -- cpp = { "clang_format" },
    -- c = { "clang_format" },
    -- go = { "gofumpt" },
    -- cs = { "csharpier" },
    yaml = { "yamlfmt" },
    css = { "prettier" },
    flow = { "prettier" },
    graphql = { "prettier" },
    html = { "prettier" },
    json = { "prettier" },
    javascriptreact = { "prettier" },
    javascript = { "prettier" },
    less = { "prettier" },
    markdown = { "prettier" },
    scss = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    vue = { "prettier" },
  },

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
