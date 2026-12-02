-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- COMMAND replace
map("n", ";", ":", { noremap = true })
map("n", ":", ";", { noremap = true })
map("v", ";", ":", { noremap = true })
map("v", ":", ";", { noremap = true })

-- ESC radditional mappings for Esc
map("i", "jj", "<Esc>")
map("i", "kk", "<Esc>")

-- Search will center on the line it's found in
map("n", "N", "Nzz")
map("n", "n", "nzz")

-- TMUX / REX NAVIGATION --------------------------------------------------------
-- Ctrl+hjkl override LazyVim's window navigation only inside a multiplexer.
-- tmux wins when nested in Rex (rex-navigator.lua clears REX_SESSION there).
if (vim.env.TMUX or "") ~= "" then
  map("n", "<C-h>", function()
    require("nvim-tmux-navigation").NvimTmuxNavigateLeft()
  end, { desc = "Navigate Left (Tmux)" })
  map("n", "<C-j>", function()
    require("nvim-tmux-navigation").NvimTmuxNavigateDown()
  end, { desc = "Navigate Down (Tmux)" })
  map("n", "<C-k>", function()
    require("nvim-tmux-navigation").NvimTmuxNavigateUp()
  end, { desc = "Navigate Up (Tmux)" })
  map("n", "<C-l>", function()
    require("nvim-tmux-navigation").NvimTmuxNavigateRight()
  end, { desc = "Navigate Right (Tmux)" })
  map("n", "<C-\\>", function()
    require("nvim-tmux-navigation").NvimTmuxNavigateLastActive()
  end, { desc = "Navigate Last Active (Tmux)" })
  map("n", "<C-Space>", function()
    require("nvim-tmux-navigation").NvimTmuxNavigateNext()
  end, { desc = "Navigate Next (Tmux)" })
elseif (vim.env.REX_SESSION or "") ~= "" then
  map("n", "<C-h>", "<Plug>(RexNavigateLeft)", { desc = "Navigate Left (Rex)" })
  map("n", "<C-j>", "<Plug>(RexNavigateDown)", { desc = "Navigate Down (Rex)" })
  map("n", "<C-k>", "<Plug>(RexNavigateUp)", { desc = "Navigate Up (Rex)" })
  map("n", "<C-l>", "<Plug>(RexNavigateRight)", { desc = "Navigate Right (Rex)" })
end
