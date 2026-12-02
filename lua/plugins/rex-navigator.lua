-- Ctrl-h/j/k/l across Neovim windows and Rex panes (vim-tmux-navigator for Rex).
-- Needs the Rex companion loaded from ~/.config/rex/init.lua (rex/navigator.lua).
--
-- Ownership of Ctrl-h/j/k/l (mapped in lua/config/keymaps.lua):
--   inside tmux   -> nvim-tmux-navigation (even when tmux runs in a Rex pane)
--   inside Rex    -> rex-navigator
--   elsewhere     -> LazyVim's plain window navigation
return {
  {
    "baggiponte/rex-navigator.nvim",
    main = "rex-navigator",
    lazy = false,
    init = function()
      local in_tmux = (vim.env.TMUX or "") ~= ""
      -- Rex preview builds set REX_BLOCK but not REX_SESSION, which the plugin
      -- uses to detect Rex. A block ID also selects its session in the Rex CLI.
      if not in_tmux and (vim.env.REX_SESSION or "") == "" and (vim.env.REX_BLOCK or "") ~= "" then
        vim.env.REX_SESSION = vim.env.REX_BLOCK
      end
      if in_tmux then
        vim.env.REX_SESSION = nil -- nested tmux: let tmux own the keys
      end
    end,
    opts = {
      mappings = false, -- normal-mode keys live in lua/config/keymaps.lua
    },
  },
}
