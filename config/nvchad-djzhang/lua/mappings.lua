require "nvchad.mappings"

-- add yours here

-- Disable mappings
local nomap = vim.keymap.del

nomap("n", "<leader>b")

local map = vim.keymap.set

-- By default lazygit opens with <leader>gg, but I use it way too much, so need
-- something faster
if vim.fn.executable "lazygit" == 1 then
    -- vim.keymap.set("n", "<C-g>", function()
    --     Snacks.lazygit { cwd = LazyVim.root.git() }
    -- end, { desc = "Lazygit (Root Dir)" })

    vim.keymap.set("n", "<C-g>", "<cmd>LazyGit<cr>", { desc = "Lazygit (Root Dir)" })
end

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- tabufline
map("n", "<leader>be", "<cmd>enew<CR>", { desc = "buffer new" })
map("n", "<leader>bp", function()
    require("nvchad.tabufline").prev()
end, { desc = "buffer previous" })
map("n", "<leader>bn", function()
    require("nvchad.tabufline").next()
end, { desc = "buffer next" })
map("n", "<leader>bx", function()
    require("nvchad.tabufline").close_buffer()
end, { desc = "buffer close" })
map("n", "<leader>bo", function()
    require("nvchad.tabufline").closeAllBufs(false)
end, { desc = "buffer close others" })
map("n", "<leader>bl", function()
    require("nvchad.tabufline").closeBufs_at_direction "left"
end, { desc = "buffer close left" })
map("n", "<leader>br", function()
    require("nvchad.tabufline").closeBufs_at_direction "right"
end, { desc = "buffer close right" })
for i = 1, 9, 1 do
    vim.keymap.set("n", string.format("<leader>%s", i), function()
        -- vim.keymap.set("n", string.format("<leader>b%s", i), function()
        vim.api.nvim_set_current_buf(vim.t.bufs[i])
    end, { desc = string.format(" switch buffer %s", i), silent = true })
end

-- Quit or exit neovim, easier than to do <leader>qq
-- vim.keymap.set({ "n", "v", "i" }, "<M-q>", "<cmd>wqa<cr>", { desc = "[P]Quit All" })
-- vim.keymap.set({ "n", "v", "i" }, "<C-q>", "<cmd>wqa<cr>", { desc = "[P]Quit All" })
vim.keymap.set({ "n", "v", "i" }, "<C-b>", "<cmd>wqa<cr>", { desc = "[P]Quit All" })

vim.keymap.set("n", "<leader>yf", "<cmd>%y+<cr>", { desc = "Copy Whole File", silent = true })

-- -- use kj to exit insert mode
-- -- I auto save with
-- --  ~/github/dotfiles-latest/neovim/neobean/lua/plugins/auto-save.lua
vim.keymap.set("i", "kj", "<ESC>", { desc = "[P]Exit insert mode with kj" })

-- use gh to move to the beginning of the line in normal mode
-- use gl to move to the end of the line in normal mode
vim.keymap.set({ "n", "v" }, "gh", "^", { desc = "[P]Go to the beginning line" })
vim.keymap.set({ "n", "v" }, "gl", "$", { desc = "[P]go to the end of the line" })
--
-- I'm switching from gh to H and gl to L so that I can also use the same
-- bindings in tmux copy mode, because I can't use gh and gl there, I tried
-- Nope, disabled this as I use them for telescope buffers and snipe
-- vim.keymap.set({ "n", "v" }, "H", "^", { desc = "[P]Go to the beginning line" })
-- vim.keymap.set({ "n", "v" }, "L", "$", { desc = "[P]go to the end of the line" })

-- In visual mode, after going to the end of the line, come back 1 character
vim.keymap.set("v", "gl", "$h", { desc = "[P]Go to the end of the line" })

-- Optional: Map Ctrl+/ or <leader>/ to toggle comments using built-in 'gc'
-- vim.keymap.set("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment line" })
-- vim.keymap.set("v", "<leader>/", "gc", { remap = true, desc = "Toggle comment selection" })
