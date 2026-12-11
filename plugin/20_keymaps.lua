vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

local function pick_config_files() MiniPick.builtin.files(nil, { source = { cwd = vim.fn.stdpath 'config' } }) end

local function grep_selection()
  local lines = vim.fn.getregion(vim.fn.getpos 'v', vim.fn.getpos '.', { type = vim.fn.mode() })
  MiniPick.builtin.grep { pattern = table.concat(lines, '\n'), method = 'plain' }
end

vim.keymap.set('n', '<leader>sh', '<Cmd>Pick help<CR>', { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sk', '<Cmd>Pick keymaps<CR>', { desc = '[S]earch [K]eymaps' })
vim.keymap.set('n', '<leader>sf', '<Cmd>Pick files<CR>', { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>ss', ':Pick ', { desc = '[S]earch [S]elect picker' })
vim.keymap.set('n', '<leader>sw', '<Cmd>Pick grep pattern="<cword>" method="plain"<CR>', { desc = '[S]earch current [W]ord' })
vim.keymap.set('x', '<leader>sw', grep_selection, { desc = '[S]earch selection' })
vim.keymap.set('n', '<leader>sg', '<Cmd>Pick grep_live<CR>', { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sd', '<Cmd>Pick diagnostic<CR>', { desc = '[S]earch [D]iagnostics' })
vim.keymap.set('n', '<leader>sr', '<Cmd>Pick resume<CR>', { desc = '[S]earch [R]esume' })
vim.keymap.set('n', '<leader>s.', '<Cmd>Pick oldfiles<CR>', { desc = '[S]earch Recent Files' })
vim.keymap.set('n', '<leader>sc', '<Cmd>Pick commands<CR>', { desc = '[S]earch [C]ommands' })
vim.keymap.set('n', '<leader>sn', pick_config_files, { desc = '[S]earch [N]eovim files' })
vim.keymap.set('n', '<leader>s/', '<Cmd>Pick buf_lines scope="all"<CR>', { desc = '[S]earch [/] in Open Files' })
vim.keymap.set('n', '<leader>/', '<Cmd>Pick buf_lines scope="current"<CR>', { desc = '[/] Fuzzily search in current buffer' })
vim.keymap.set('n', '<leader><leader>', '<Cmd>Pick buffers<CR>', { desc = '[ ] Find existing buffers' })

vim.keymap.set('n', 'grr', '<Cmd>Pick lsp scope="references"<CR>', { desc = '[G]oto [R]eferences' })
vim.keymap.set('n', 'gri', '<Cmd>Pick lsp scope="implementation"<CR>', { desc = '[G]oto [I]mplementation' })
vim.keymap.set('n', 'grd', '<Cmd>Pick lsp scope="definition"<CR>', { desc = '[G]oto [D]efinition' })
vim.keymap.set('n', 'grt', '<Cmd>Pick lsp scope="type_definition"<CR>', { desc = '[G]oto [T]ype Definition' })
vim.keymap.set('n', 'gO', '<Cmd>Pick lsp scope="document_symbol"<CR>', { desc = 'Open Document Symbols' })
vim.keymap.set('n', 'gW', '<Cmd>Pick lsp scope="workspace_symbol_live"<CR>', { desc = 'Open Workspace Symbols' })

local function toggle_explorer()
  if MiniFiles.close() ~= nil then return end
  local path = vim.api.nvim_buf_get_name(0)
  MiniFiles.open(vim.uv.fs_stat(path) and path or nil)
end
vim.keymap.set('n', '\\', toggle_explorer, { desc = 'File explorer at current file' })
