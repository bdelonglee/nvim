-- Ghostty config syntax highlighting, filetype detection and :make validation.
-- Uses the vim files bundled inside Ghostty.app (kept in sync with the installed version).
local ghostty_site = "/Applications/Ghostty.app/Contents/Resources/nvim/site"

return {
  {
    dir = ghostty_site,
    name = "ghostty",
    lazy = false,
    cond = vim.fn.isdirectory(ghostty_site) == 1,
  },
}
