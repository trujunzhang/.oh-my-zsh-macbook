-- I manually created this file
-- return {
--   {
--     "LazyVim/LazyVim",
--     opts = {
--       -- catppuccin catppuccin-latte, catppuccin-frappe, catppuccin-macchiato, catppuccin-mocha
--       colorscheme = "catppuccin",
--       -- colorscheme = "eldritch",
--       -- colorscheme = "catppuccin-frappe",
--       -- colorscheme = "Duskfox",
--       -- colorscheme = "Nightfox",
--       -- colorscheme = "Carbonfox",
--       -- colorscheme = "gruvbox",
--     },
--   },
-- }

---@type NvPluginSpec
return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
}

