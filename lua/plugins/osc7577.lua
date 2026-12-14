-- Resume Neovim after a Rex restart (reboot, crash): reopens the same windows,
-- tabs and buffers in the same pane, via OSC 7577 (Program Resume).
-- Keeps its own session file per Neovim instance in ~/.local/state/nvim/osc7577
-- (persistence.nvim is unaffected). A deliberate :q clears it, so the pane
-- comes back as a plain shell. Rex trusts `nvim -S <file>` only for files in
-- that folder: see ~/.config/rex/init.lua (resume.trust.nvim).
-- Needs Neovim 0.12+. :checkhealth osc7577 shows what it reports.
return {
  { "jeffrom/nvim-osc7577", lazy = false },
}
