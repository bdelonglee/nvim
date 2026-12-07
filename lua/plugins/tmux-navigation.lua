return {
  {
    'alexghergh/nvim-tmux-navigation',
    -- Only inside tmux; Rex panes use the Rex mappings in lua/config/keymaps.lua.
    cond = (vim.env.TMUX or '') ~= '',
    config = function()
      local nvim_tmux_nav = require 'nvim-tmux-navigation'

      nvim_tmux_nav.setup {
        disable_when_zoomed = true, -- defaults to false
      }

      -- Keybindings moved to lua/keymaps.lua
    end,
  },
}
