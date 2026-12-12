vim.pack.add { 'https://github.com/nvim-mini/mini.nvim' }

if vim.g.have_nerd_font then
  require('mini.icons').setup()
  MiniIcons.mock_nvim_web_devicons()
end

require('mini.extra').setup()

require('mini.ai').setup {
  -- nvim 0.12 owns `an`/`in` (treesitter selection); aN/iN keep `aa` (argument) and `ii` (indentscope) free.
  mappings = {
    around_next = 'aN',
    inside_next = 'iN',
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

require('mini.indentscope').setup { symbol = '▏' }

local words = MiniExtra.gen_highlighter.words
require('mini.hipatterns').setup {
  highlighters = {
    fixme = words({ 'FIXME', 'FIX', 'BUG' }, 'MiniHipatternsFixme'),
    hack = words({ 'HACK', 'WARN', 'XXX' }, 'MiniHipatternsHack'),
    todo = words({ 'TODO' }, 'MiniHipatternsTodo'),
    note = words({ 'NOTE', 'INFO' }, 'MiniHipatternsNote'),
  },
}

-- `HH:MM:SS message`, continuation lines aligned under the message. LSP progress messages already start with `client:`.
local function notify_format(notif)
  local time = vim.fn.strftime('%H:%M:%S', math.floor(notif.ts_update))
  return time .. ' ' .. notif.msg:gsub('\n', '\n' .. string.rep(' ', #time + 1))
end
-- Min width so the ' Notifications ' title isn't truncated on short messages.
local function notify_window_config(buf_id)
  local widths = vim.tbl_map(vim.fn.strdisplaywidth, vim.api.nvim_buf_get_lines(buf_id, 0, -1, true))
  local max_width = math.floor(MiniNotify.config.window.max_width_share * vim.o.columns)
  return { width = math.min(math.max(20, unpack(widths)), max_width) }
end
require('mini.notify').setup {
  content = { format = notify_format },
  -- winblend 0: with a transparent float, blending let CursorLine bleed into the title row.
  window = { config = notify_window_config, winblend = 0 },
}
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
