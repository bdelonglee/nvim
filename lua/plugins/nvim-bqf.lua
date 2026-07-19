return {
  'kevinhwang91/nvim-bqf',
  ft = 'qf',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    {
      'junegunn/fzf',
      build = './install --bin',
    },
  },
  opts = {
    preview = {
      win_height = 25,
      win_vheight = 25,
      winblend = 05,
    },
  },
}
