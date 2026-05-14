return {
  "adibhanna/laravel.nvim",
  dependencies = {
    "MunifTanjim/nui.nvim",
    "nvim-lua/plenary.nvim",
  },
  keys = {
    { "<leader>la", ":Artisan<cr>",      desc = "Laravel Artisan" },
    { "<leader>lc", ":Composer<cr>",     desc = "Composer" },
    { "<leader>lr", ":LaravelRoute<cr>", desc = "Laravel Routes" },
    { "<leader>lm", ":LaravelMake<cr>",  desc = "Laravel Make" },
  },
  config = function()
    require("laravel").setup(
      {
        notifications = true, -- enable/disable(true/false) notifications when Laravel project is detected
        debug = true,         -- Show completion error notifications for debugging
        sail = {
          enabled = false,    -- Enable Sail integration (default: true)
          auto_detect = true, -- Auto-detect when to use Sail (default: true)
        },
        keymaps = false,       -- if you want to Disable all default keymaps
      }
    )
    -- for completion go to completion.lua 
    --create your own custom keymaps
    -- vim.keymap.set('n', '<leader>a', ':Artisan<CR>')
    -- vim.keymap.set('n', '<leader>c', ':Composer<CR>')
    -- vim.keymap.set('n', '<leader>gk', function()
    --   require('laravel.navigate').goto_controller()
    -- end)
  end,
}
