-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>fp", 'O# <C-r>=expand("%:p")<CR><Esc>', { desc = "Insert (commented) file path" })
vim.keymap.set("n", "<leader>dS", function()
    Snacks.dashboard.open()
end, { desc = "Open Dashboard" })
