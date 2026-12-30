require "nvchad.autocmds"

-- To make pressing q quit Neovim when on the NvChad dashboard
vim.api.nvim_create_autocmd("FileType", {
    pattern = "nvdash",
    callback = function()
        vim.keymap.set("n", "q", "<cmd>qa<CR>", {
            buffer = true,
            silent = true,
            desc = "Quit Neovim from dashboard",
        })
    end,
})
