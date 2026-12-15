-- Entry point. Config lives in plugin/*.lua, sourced in name order after this file.
vim.loader.enable()

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Shared between plugin/*.lua files (e.g. clue groups defined in keymaps, used by mini.clue).
_G.Config = {}

-- Registered before any vim.pack.add so install/update hooks fire.
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name ~= 'nvim-treesitter' or (kind ~= 'install' and kind ~= 'update') then return end
    if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
    vim.cmd 'TSUpdate'
  end,
})

