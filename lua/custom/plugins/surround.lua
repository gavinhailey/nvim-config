-- Add/change/delete surrounding delimiter pairs
-- https://github.com/kylechui/nvim-surround

vim.pack.add { { src = 'https://github.com/kylechui/nvim-surround', version = vim.version.range '*' } }

require('nvim-surround').setup {}
