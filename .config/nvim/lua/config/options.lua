-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.have_nerd_font = true

vim.opt.breakindent = true
vim.opt.cmdheight = 0
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number,line"
vim.opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}
vim.opt.foldcolumn = "1"
vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.guifont = "JetBrainsMono Nerd Font:h15"
vim.opt.laststatus = 3
vim.opt.list = true
vim.opt.listchars = {
  tab = "  ",
  trail = "·",
  extends = "»",
  precedes = "«",
  nbsp = "␣",
}
vim.opt.pumblend = 10
vim.opt.scrolloff = 8
vim.opt.showmode = false
vim.opt.signcolumn = "yes"
vim.opt.smoothscroll = true
vim.opt.splitkeep = "screen"
vim.opt.termguicolors = true
vim.opt.winblend = 0
vim.opt.winborder = "rounded"
