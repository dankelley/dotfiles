-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- vim.g.lazyvim_python_lsp = "pyright"
-- vim.g.lazyvim_python_ruff = "ruff_lsp"
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.g.maplocalleader = ","        -- NOTE 1
vim.opt.wrap = true               -- NOTE 2
vim.opt.clipboard = "unnamedplus" -- NOTE 3
vim.g.minipairs_disable = true    -- NOTE 4
vim.opt.conceallevel = 0
--vim.api.nvim_set_hl(0, "SpellBad", { fg = "#FF0000", sp = "#FF0000", bold = true, undercurl = true })
--vim.api.nvim_set_hl(0, "SpellBad", { fg = "#ff0000", underline = true })
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        vim.api.nvim_set_hl(0, "SpellBad", { fg = "#ff0000", undercurl = true })
    end,
})
-- vim.g.lazyvim_cmp = "nvim-cmp"
-- vim.opt.completeopt = { "menu", "menuone", "noselect" }
