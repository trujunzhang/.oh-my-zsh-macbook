return {
    {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  },
  opts = {
    ensure_installed = { "lua_ls", "ts_ls", "pyright" },
    automatic_installation = true, -- Auto-installs any server configured via lspconfig
  },
}

}