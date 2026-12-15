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

-- MULTICURSOR (nvim 0.13): <BS> clears cursors (<C-l> is used for pane navigation)
map("n", "<BS>", function()
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { desc = "Clear multicursors" })

-- <C-n>: add a cursor here and jump to the next match (like VS Code Cmd+D).
-- First press (no cursors yet) searches the word under the cursor.
map("n", "<C-n>", function()
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  if #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, { limit = 1 }) == 0 then
    vim.fn.setreg("/", "\\<" .. vim.fn.expand("<cword>") .. "\\>")
    vim.o.hlsearch = true
  end
  return "1Qn"
end, { expr = true, desc = "Multicursor: add + next match" })

-- Search will center on the line it's found in
map("n", "N", "Nzz")
map("n", "n", "nzz")

-- TMUX / REX NAVIGATION --------------------------------------------------------
-- Ctrl+hjkl override LazyVim's window navigation only inside a multiplexer.
-- tmux wins when nested in Rex: its branch is checked first.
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
elseif (vim.env.REX_BLOCK or "") ~= "" then -- Rex sets REX_BLOCK in every pane
  -- Move between Neovim windows first. At an edge, hand off to Rex's
  -- `pane_focus_smart` action (~/.config/rex/init.lua): it picks the most
  -- recently used pane on that side, sharing its memory with alt+cmd+arrow.
  local rex_bin = vim.env.REX_BIN_DIR and (vim.env.REX_BIN_DIR .. "/rex") or "rex"
  local function rex_navigate(key, direction)
    return function()
      if vim.fn.getcmdwintype() ~= "" then return end
      local win = vim.api.nvim_get_current_win()
      vim.cmd.wincmd(key)
      if vim.api.nvim_get_current_win() ~= win then return end
      vim.system({
        rex_bin, "--autostart=false", "--timeout", "2s",
        "do", "-b", vim.env.REX_BLOCK, -- the block also selects its session
        "pane_focus_smart", "direction=" .. direction,
      }, { text = true }, function(res)
        if res.code ~= 0 then
          vim.schedule(function()
            vim.notify("Rex navigation: " .. (res.stderr or "failed"), vim.log.levels.WARN)
          end)
        end
      end)
    end
  end
  map("n", "<C-h>", rex_navigate("h", "left"), { desc = "Navigate Left (Rex)" })
  map("n", "<C-j>", rex_navigate("j", "down"), { desc = "Navigate Down (Rex)" })
  map("n", "<C-k>", rex_navigate("k", "up"), { desc = "Navigate Up (Rex)" })
  map("n", "<C-l>", rex_navigate("l", "right"), { desc = "Navigate Right (Rex)" })
end
