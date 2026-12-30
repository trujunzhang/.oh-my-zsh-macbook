local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "autopep8" },
    -- cpp = { "clang_format" },
    -- c = { "clang_format" },
    -- go = { "gofumpt" },
    -- cs = { "csharpier" },
    yaml = { "prettier" },
    -- yaml = { "yamlfmt" },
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
    sh = { "shfmt" },
    bash = { "shfmt" },
  },

  formatters = {
    prettier = {
      prepend_args = { "--tab-width", "4" },
    },
    stylua = {
      prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
    },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 1500,
    lsp_fallback = true,
  },
}

return options
