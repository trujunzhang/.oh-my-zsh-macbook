-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
    -- theme = "onedark",
    -- theme = "onelight",
    -- theme = "catppuccin",

    -- hl_override = {
    -- 	Comment = { italic = true },
    -- 	["@comment"] = { italic = true },
    -- },

    theme = "eldritch", -- replace with your light theme

    transparency = true,

    --   hl_override = {
    --     Visual = {
    --       bg = "#d8dee9", -- light gray-blue highlight; adjust hex to taste
    --     },
    --     -- Optional: restore cursor line and search highlights if also missing
    --     CursorLine = {
    --       bg = "#eceff4",
    --     },
    --     Search = {
    --       bg = "#ebcb8b",
    --       fg = "#2e3440",
    --     },
    --   },

    hl_override = {
        -- "one_bg" or "one_bg2" dynamically pulls a subtle shade from your active theme [1.2.3, 1.2.5]
        -- CursorLine = { bg = "#ff0000" },
        -- Visual = {
        --     bg = "#00ff00", -- optional: fixes visual mode row selection if also missing
        -- },
        -- TelescopeSelection = {
        --     bg = "#dcdcdc", -- Set a darker gray/accent hex that stands out on your light bg
        --     fg = "#000000", -- Optional: ensure text stays readable
        --     bold = true,
        -- },

        -- Targets JSON, YAML, and Lua table keys
        ["@property"] = { fg = "nord_blue" },
        ["@field"] = { fg = "nord_blue" },

        -- Fallback for older/non-treesitter syntax or specific filetypes (like YAML/TOML)
        ["@label"] = { fg = "nord_blue" },
        Identifier = { fg = "nord_blue" },

        ["@variable"] = { fg = "#e06c75" }, -- Standard variables
        ["@variable.builtin"] = { fg = "#e5c07b" }, -- Built-in variables (self, this)
        ["@variable.parameter"] = { fg = "#d19a66" }, -- Function parameters
        ["@variable.member"] = { fg = "#61afef" }, -- Object/struct fields
        ["@lsp.type.variable"] = { fg = "#e06c75" }, -- LSP semantic variables

        RainbowDelimiterRed = { fg = "#e06c75" },
        RainbowDelimiterYellow = { fg = "#e5c07b" },
        RainbowDelimiterBlue = { fg = "#61afef" },
        RainbowDelimiterOrange = { fg = "#d19a66" },
        RainbowDelimiterGreen = { fg = "#98c379" },
        RainbowDelimiterViolet = { fg = "#c678dd" },
        RainbowDelimiterCyan = { fg = "#56b6c2" },
    },
}

M.nvdash = {
    load_on_startup = true,
    header = {
        "                                  ",
        "            NVChad                ",
        "                                  ",
        "                                  ",
        "        djzhang' nvchad           ",
        "                                  ",
    },

    buttons = {
        { txt = "  Find File", keys = "f", cmd = "Telescope find_files" },
        { txt = "  Recent Files", keys = "r", cmd = "Telescope oldfiles" },
        { txt = "    Find Word", keys = "w", cmd = "Telescope live_grep" },
        { txt = "    Themes", keys = "t", cmd = ":lua require('nvchad.themes').open()" },
        { txt = "  Mappings", keys = "m", cmd = "NvCheatsheet" },
        -- { txt = "    Lazy", keys = "lz", cmd = "Lazy" },
        { txt = "    Lazy", keys = "lz", cmd = "Lazy update" },

        { txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },

        {
            txt = function()
                local stats = require("lazy").stats()
                local ms = math.floor(stats.startuptime) .. " ms"
                return "  Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms
            end,
            hl = "NvDashFooter",
            no_gap = true,
        },

        { txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
    },
}
M.ui = {
    tabufline = {
        lazyload = false,
    },
}

return M
