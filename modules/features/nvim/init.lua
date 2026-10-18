-- Options
vim.g.mapleader = ' '

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.confirm = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.clipboard = "unnamedplus"
vim.opt.cmdheight = 0

-- Keymaps
vim.keymap.set('n', '<leader><space>', function() require('fff').find_files() end, { desc = 'Find Files' })
vim.keymap.set({ 'n', 'x', 'o' }, 's', function() require('flash').jump() end, { desc = 'Flash' })

vim.keymap.set('n', '<leader>tn', '<cmd>tabnew<cr>', { desc = 'New Tab' })
vim.keymap.set('n', '<leader>tc', '<cmd>tabclose<cr>', { desc = 'Close Tab' })
vim.keymap.set('n', '<S-h>', '<cmd>tabprev<cr>', { desc = 'Prev Tab' })
vim.keymap.set('n', '<S-l>', '<cmd>tabnext<cr>', { desc = 'Next Tab' })

vim.keymap.set('n', '<A-j>', "<cmd>execute 'move .+' . v:count1<cr>==", { desc = 'Move Line Down' })
vim.keymap.set('n', '<A-k>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = 'Move Line Up' })
vim.keymap.set('i', '<A-j>', '<esc><cmd>m .+1<cr>==gi', { desc = 'Move Line Down' })
vim.keymap.set('i', '<A-k>', '<esc><cmd>m .-2<cr>==gi', { desc = 'Move Line Up' })
vim.keymap.set('v', '<A-j>', [[:<C-u>execute "'<,'>move '>+" . v:count1<cr>gv=gv]], { desc = 'Move Selection Down' })
vim.keymap.set('v', '<A-k>', [[:<C-u>execute "'<,'>move '<-" . (v:count1 + 1)<cr>gv=gv]], { desc = 'Move Selection Up' })

-- Plugins
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'fff' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then vim.cmd.packadd('fff') end
      require('fff.download').download_or_build_binary()
    end
  end,
})

vim.pack.add {
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/windwp/nvim-autopairs',
  'https://github.com/folke/flash.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/dmtrKovalenko/fff',
  'https://github.com/goolord/alpha-nvim',
  'https://github.com/nvim-mini/mini.base16',
}

-- Colors (generated from the wallpaper by `theme`)
pcall(dofile, vim.fn.expand('~/.local/state/theme/nvim.lua'))

require('nvim-treesitter').setup()
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

vim.lsp.enable { 'lua_ls', 'nil_ls' }

require('nvim-autopairs').setup()
require('flash').setup()

local dashboard = require('alpha.themes.dashboard')
local header_gap = 2

dashboard.section.header.val = vim.split([[
⠀⠀⠀⠀⠀⠀⢀⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢀⣾⣿⡇⠀⠀⠀⠀⠀⢀⣼⡇⠀⠀
⠀⠀⠀⠀⠀⣸⣿⣿⣿⠀⠀⠀⠀⣴⣿⣿⠇⠀⠀
⠀⠀⠀⠀⢠⣿⣿⣿⣇⠀⠀⢀⣾⣿⣿⣿⠀⠀⠀
⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀
⠀⠀⢰⡿⠉⠀⡜⣿⣿⣿⡿⠿⢿⣿⣿⡃⠀⠀⠀
⠒⠒⠸⣿⣄⡘⣃⣿⣿⡟⢰⠃⠀⢹⣿⡇⠀⠀⠀
⠚⠉⠀⠊⠻⣿⣿⣿⣿⣿⣮⣤⣤⣿⡟⠁⠘⠠⠁
⠀⠀⠀⠠⠀⠀⠈⠙⠛⠛⠛⠛⠛⠁⠀⠒⠤⠀⠀]], '\n')
dashboard.section.buttons.val = {
  dashboard.button('f', 'λ > Find File', "<cmd>lua require('fff').find_files()<cr>"),
  dashboard.button('n', 'λ > New File', '<cmd>ene | startinsert<cr>'),
  dashboard.button('q', 'λ > Quit', '<cmd>qa<cr>'),
}
for _, button in ipairs(dashboard.section.buttons.val) do
  button.opts.width = 22
end

dashboard.config.layout = {
  {
    type = 'padding',
    val = function()
      local content = #dashboard.section.header.val + header_gap + #dashboard.section.buttons.val * 2 - 1
      return math.max(0, math.floor((vim.fn.winheight(0) - content) / 2))
    end,
  },
  dashboard.section.header,
  { type = 'padding', val = header_gap },
  dashboard.section.buttons,
}
require('alpha').setup(dashboard.config)
