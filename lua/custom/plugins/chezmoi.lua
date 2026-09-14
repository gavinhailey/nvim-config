-- Edit chezmoi-managed dotfiles in place
-- https://github.com/xvzc/chezmoi.nvim

vim.pack.add {
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/xvzc/chezmoi.nvim',
}

require('chezmoi').setup {}
