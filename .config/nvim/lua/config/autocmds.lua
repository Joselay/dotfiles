-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local ui_polish = vim.api.nvim_create_augroup("user_ui_polish", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = ui_polish,
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 160 })
  end,
})

vim.api.nvim_create_autocmd("VimResized", {
  group = ui_polish,
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})
