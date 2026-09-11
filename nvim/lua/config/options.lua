-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
local opt = vim.opt

opt.shiftwidth = 4 -- Số lượng space khi nhấn >> hoặc <<
opt.tabstop = 4 -- Số lượng space mà một ký tự Tab hiển thị
opt.softtabstop = 4 -- Số lượng space khi bạn nhấn phím Tab trong Insert mode
opt.expandtab = true -- Tự động chuyển ký tự Tab thành các dấu cách (Space)
vim.opt.clipboard = ""
