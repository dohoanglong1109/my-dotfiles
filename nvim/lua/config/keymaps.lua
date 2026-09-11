-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.cmd("iabbrev pp # %%")
-- 1. Bấm 'x' để xóa ký tự mà không lưu vào bộ nhớ đệm (tránh rác register)
vim.keymap.set("n", "x", '"_x')

-- 2. Dán đè trong Visual Mode mà KHÔNG làm mất đoạn text đã copy trước đó
vim.keymap.set("x", "p", '"_dP')

-- 3. Chỉ copy ra Clipboard hệ thống (Wayland) khi CHỦ ĐỘNG bấm <Space> + y
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy ra clipboard hệ thống" })

-- 4. Dán từ Clipboard hệ thống vào Neovim khi bấm <Space> + p
vim.keymap.set("n", "<leader>p", '"+p', { desc = "Paste từ clipboard hệ thống" })
