-- Filename: ~/github/dotfiles-latest/neovim/neobean/lua/config/keymaps.lua
-- ~/github/dotfiles-latest/neovim/neobean/lua/config/keymaps.lua

local M = {}

-- By default lazygit opens with <leader>gg, but I use it way too much, so need
-- something faster
-- if vim.fn.executable("lazygit") == 1 then
--     vim.keymap.set("n", "<M-g>", function()
--         Snacks.lazygit({ cwd = LazyVim.root.git() })
--     end, { desc = "Lazygit (Root Dir)" })
-- end

-- switch buffers with bufferline
vim.keymap.set("n", "<leader>1", "<cmd>BufferLineGoToBuffer 1<cr>", { desc = "Switch to Buffer 1", silent = true })
vim.keymap.set("n", "<leader>2", "<cmd>BufferLineGoToBuffer 2<cr>", { desc = "Switch to Buffer 2", silent = true })
vim.keymap.set("n", "<leader>3", "<cmd>BufferLineGoToBuffer 3<cr>", { desc = "Switch to Buffer 3", silent = true })
vim.keymap.set("n", "<leader>4", "<cmd>BufferLineGoToBuffer 4<cr>", { desc = "Switch to Buffer 4", silent = true })
vim.keymap.set("n", "<leader>5", "<cmd>BufferLineGoToBuffer 5<cr>", { desc = "Switch to Buffer 5", silent = true })
vim.keymap.set("n", "<leader>6", "<cmd>BufferLineGoToBuffer 6<cr>", { desc = "Switch to Buffer 6", silent = true })

-- tabs toggle
vim.keymap.set("n", "<leader><Tab>", "<cmd>b#<cr>", { desc = " Tab Previous", silent = true })

-- Quit or exit neovim, easier than to do <leader>qq
-- vim.keymap.set({ "n", "v", "i" }, "<M-q>", "<cmd>wqa<cr>", { desc = "[P]Quit All" })
vim.keymap.set({ "n", "v", "i" }, "<C-q>", "<cmd>wqa<cr>", { desc = "[P]Quit All" })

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

-- HACK: Upload images from Neovim to Imgur
-- https://youtu.be/Lzl_0SzbUBo
--
-- Open image under cursor in the Preview app (macOS)
vim.keymap.set("n", "<leader>io", function()
    local function get_image_path()
        -- Get the current line
        local line = vim.api.nvim_get_current_line()
        -- Pattern to match image path in Markdown
        local image_pattern = "%[.-%]%((.-)%)"
        -- Extract relative image path
        local _, _, image_path = string.find(line, image_pattern)
        return image_path
    end
    -- Get the image path
    local image_path = get_image_path()
    if image_path then
        -- Check if the image path starts with "http" or "https"
        if string.sub(image_path, 1, 4) == "http" then
            print("URL image, use 'gx' to open it in the default browser.")
        else
            -- Construct absolute image path
            local current_file_path = vim.fn.expand("%:p:h")
            local absolute_image_path = current_file_path .. "/" .. image_path
            -- Construct command to open image in Preview
            local command = "open -a Preview " .. vim.fn.shellescape(absolute_image_path)
            -- Execute the command
            local success = os.execute(command)
            if success then
                print("Opened image in Preview: " .. absolute_image_path)
            else
                print("Failed to open image in Preview: " .. absolute_image_path)
            end
        end
    else
        print("No image found under the cursor")
    end
end, { desc = "[P](macOS) Open image under cursor in Preview" })

-- Optional: Map Ctrl+/ or <leader>/ to toggle comments using built-in 'gc'
vim.keymap.set("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment line" })
vim.keymap.set("v", "<leader>/", "gc", { remap = true, desc = "Toggle comment selection" })
