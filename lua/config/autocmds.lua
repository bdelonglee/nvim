-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Disable autoformat for .md files
vim.api.nvim_create_autocmd({ "FileType" }, {
  pattern = { "markdown" },
  callback = function()
    vim.b.autoformat = false
  end,
})

-- Clean up stale ShaDa temp files on startup.
--
-- When Neovim is killed abruptly (SIGKILL from closing a terminal, killing a
-- tmux session, etc.) it cannot remove the temporary file it was writing to.
-- These files accumulate at ~/.local/state/nvim/shada/main.shada.tmp.{a-z}.
-- Once all 26 slots are taken, every subsequent clean exit fails with:
--   E138: All main.shada.tmp.X files exist, cannot write ShaDa file!
--
-- This autocmd removes leftover temp files at startup, before Neovim tries to
-- read or write ShaDa. It is safe: temp files are only ever created and owned
-- by the Neovim instance that is currently starting, and since we are at the
-- very beginning of startup, no such file can exist yet for this session.
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    local dir = vim.fn.stdpath("state") .. "/shada/"
    for _, f in ipairs(vim.fn.glob(dir .. "main.shada.tmp.*", false, true)) do
      vim.fn.delete(f)
    end
  end,
})
