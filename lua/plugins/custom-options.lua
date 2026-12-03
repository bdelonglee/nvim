return {
  -- add more treesitter parsers
  {
    "nvim-treesitter/nvim-treesitter",
    -- Recompile ALL installed parsers after every plugin update so that
    -- query files (.scm) and the compiled parser binaries (.so) never
    -- drift out of sync (the cause of "Invalid node type" errors on quit).
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "bash",
        "css",
        "html",
        "json",
        "latex",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "regex",
        "typescript",
        "yaml",
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = { style = "night" },
  },
}
