vim.pack.add { 'https://github.com/nvim-mini/mini.nvim' }

if vim.g.have_nerd_font then
  require('mini.icons').setup()
  MiniIcons.mock_nvim_web_devicons()
end

require('mini.extra').setup()

require('mini.ai').setup {
  custom_textobjects = { I = MiniExtra.gen_ai_spec.indent() },
  -- nvim 0.12 owns `an`/`in` (treesitter selection), so "next" objects move to aa/ii.
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
  },
  n_lines = 500,
}

require('mini.surround').setup()

require('mini.pick').setup()

local statusline = require 'mini.statusline'
statusline.setup { use_icons = vim.g.have_nerd_font }
statusline.section_location = function() return '%2l:%-2v' end

require('mini.files').setup()

require('mini.diff').setup {
  view = { style = 'sign', signs = { add = '+', change = '~', delete = '_' } },
  -- Hunk keys live in 20_keymaps.lua; keep only the text object here.
  mappings = { apply = '', reset = '', textobject = 'ih', goto_first = '', goto_prev = '', goto_next = '', goto_last = '' },
}
require('mini.git').setup()

require('mini.pairs').setup()

-- Text objects off: indent scope is `iI`/`aI` via mini.ai, and `ii` is mini.ai's "inside next".
require('mini.indentscope').setup { mappings = { object_scope = '', object_scope_with_border = '' } }

local words = MiniExtra.gen_highlighter.words
require('mini.hipatterns').setup {
  highlighters = {
    fixme = words({ 'FIXME', 'FIX', 'BUG' }, 'MiniHipatternsFixme'),
    hack = words({ 'HACK', 'WARN', 'XXX' }, 'MiniHipatternsHack'),
    todo = words({ 'TODO' }, 'MiniHipatternsTodo'),
    note = words({ 'NOTE', 'INFO' }, 'MiniHipatternsNote'),
  },
}

require('mini.notify').setup()
vim.notify = MiniNotify.make_notify()

require('mini.move').setup()
require('mini.splitjoin').setup()
require('mini.align').setup()

require('mini.bufremove').setup()

require('mini.misc').setup()
MiniMisc.setup_restore_cursor()

local miniclue = require 'mini.clue'
miniclue.setup {
  window = { delay = 0 },
  clues = {
    Config.clue_groups,
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
  },
  triggers = {
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = { 'n', 'x' }, keys = 'g' },
    { mode = { 'n', 'x' }, keys = 's' },
    { mode = { 'n', 'x' }, keys = '[' },
    { mode = { 'n', 'x' }, keys = ']' },
    { mode = { 'n', 'x' }, keys = 'z' },
    { mode = { 'n', 'x' }, keys = "'" },
    { mode = { 'n', 'x' }, keys = '`' },
    { mode = { 'n', 'x' }, keys = '"' },
    { mode = { 'i', 'c' }, keys = '<C-r>' },
    { mode = 'n', keys = '<C-w>' },
    { mode = 'i', keys = '<C-x>' },
  },
}
