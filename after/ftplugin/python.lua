-- Python blocks have no closing line (`end`/`}`), so only the header counts as the scope border.
vim.b.miniindentscope_config = { options = { border = 'top' } }
