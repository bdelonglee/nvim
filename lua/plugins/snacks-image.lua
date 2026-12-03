-- Inline image rendering (kitty graphics protocol: ghostty, kitty, wezterm, rex).
-- Rex detection is handled in lua/config/options.lua (SNACKS_GHOSTTY).
return {
  {
    "folke/snacks.nvim",
    opts = {
      image = { enabled = true },
    },
  },
}
