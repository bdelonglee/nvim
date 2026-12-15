-- Colorscheme switch. Rollback to the previous theme: set THEME = "tokyonight"
-- (its style is set in custom-options.lua). Match Rex
-- (`rex -C <client> do client.theme.change name=tokyo-night-storm`) and
-- Starship (`palette =` in ~/.config/starship.toml).
local THEME = "tokyonight" -- "mellifluous" | "kanagawa" | "tokyonight"

return {
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {
      theme = "wave", -- wave | dragon (darker, neutral gray) | lotus (light)
      background = { dark = "wave", light = "lotus" },
    },
  },
  {
    "ramojus/mellifluous.nvim",
    lazy = true,
    opts = {},
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = THEME },
  },
}
