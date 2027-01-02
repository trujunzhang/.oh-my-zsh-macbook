require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

vim.opt.autoread = false

vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.shiftwidth = 4 -- indent step size
vim.opt.tabstop = 4 -- visual width of a tab character

-- Live File Sync. Enable vim.opt.autoread = true in your Neovim config (along with a FocusGained / BufEnter :checktime autocommand)
-- so Neovim automatically reloads files as Bionic edits them on disk.
vim.opt.autoread = true
