require "nvchad.autocmds"

local autocmd = vim.api.nvim_create_autocmd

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

-- To make NvChad remember your last cursor position after restarting Neovim, add an autocmd for BufReadPost to your lua/autocmds.lua file.
autocmd("BufReadPost", {
    pattern = "*",
    callback = function()
        local line = vim.fn.line "'\""
        if
            line > 1
            and line <= vim.fn.line "$"
            and vim.bo.filetype ~= "commit"
            and vim.fn.index({ "xxd", "gitrebase" }, vim.bo.filetype) == -1
        then
            vim.cmd 'normal! g`"zz'
        end
    end,
})
