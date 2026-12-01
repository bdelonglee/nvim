-- LuaLS type definitions for the Rex Lua API (~/.config/rex).
-- Not a runtime plugin: lazy.nvim only installs/updates it (never loaded).
-- ~/.config/rex/.luarc.json points LuaLS at the installed copy:
--   "runtime.plugin":    "~/.local/share/nvim/lazy/rex-types/plugin.lua"
--   "workspace.library": ["~/.local/share/nvim/lazy/rex-types/types"]
local rex_config = vim.fs.normalize("~/.config/rex")

return {
  {
    "jocades/rex-types",
    lazy = true,
  },
  {
    -- Keep Neovim runtime/plugin types out of the Rex workspace.
    "folke/lazydev.nvim",
    opts = {
      enabled = function(root_dir)
        if root_dir and vim.fs.normalize(root_dir) == rex_config then
          return false
        end
        return vim.g.lazydev_enabled == nil and true or vim.g.lazydev_enabled
      end,
    },
  },
}
