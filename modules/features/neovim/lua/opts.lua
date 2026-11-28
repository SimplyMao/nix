local g = vim.g
local o = vim.opt

g.mapleader = " "

o.number = true
o.relativenumber = true
o.confirm = true
o.cmdheight = 0
o.clipboard = "unnamedplus"

o.swapfile = true
o.undofile = true

o.ignorecase = true
o.smartcase = true
o.hlsearch = true
o.incsearch = true

o.wrap = false
o.tabstop = 4
o.shiftwidth = 4
o.expandtab = true

o.scrolloff = 9
o.scroll = 6
o.cursorline = true
o.signcolumn = "yes"
o.laststatus = 3
o.splitbelow = true
o.splitright = true
o.winborder = "single"
o.pumheight = 16
o.updatetime = 300

o.encoding = "utf-8"
o.hidden = true
o.termguicolors = true
o.mouse = "a"

o.langmap =
    [[ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz]]
