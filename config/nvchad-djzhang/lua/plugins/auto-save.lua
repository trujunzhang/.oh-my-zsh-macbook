
-- Autocommand for printing the autosaved message
local group = vim.api.nvim_create_augroup("autosave", {})
vim.api.nvim_create_autocmd("User", {
    pattern = "AutoSaveWritePost",
    group = group,
    callback = function(opts)
        if opts.data.saved_buffer ~= nil then
            -- print("AutoSaved at " .. vim.fn.strftime("%H:%M:%S"))
            print("AutoSaved")
            -- local lazypath = vim.fn.stdpath("config") .. "/snippets"
            -- vim.notify(lazypath, vim.log.levels.INFO)
        end
    end,
})


return {
{
  "okuuva/auto-save.nvim",
  cmd = "ASToggle", -- optional: allows toggling via :ASToggle
  event = { "InsertLeave", "TextChanged" },
  opts = {
    enabled = true,
    trigger_events = {
      immediate_save = { "BufLeave", "FocusLost" },
      defer_save = { "InsertLeave", "TextChanged" },
      cancel_deferred_save = { "InsertEnter" },
    },
    debounce_delay = 1000, -- wait 1 second after typing stops before saving
  },
},
}
