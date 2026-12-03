-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- No Perl plugins in use: skip the Perl provider (silences its checkhealth warning).
vim.g.loaded_perl_provider = 0

-- Rex is built on libghostty and supports the kitty graphics protocol, but it
-- reports itself as "rex", so snacks.image doesn't detect it. Treat it as ghostty.
if vim.env.TERM_PROGRAM == "rex" then
  vim.env.SNACKS_GHOSTTY = "1"
end
