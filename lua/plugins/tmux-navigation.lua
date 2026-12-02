return {
  {
    'alexghergh/nvim-tmux-navigation',
    -- Only inside tmux; Rex panes use rex-navigator.nvim instead.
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
