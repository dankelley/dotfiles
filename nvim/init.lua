-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
-- require("lspconfig").julials.setup({})
--vim.lsp.enable('julials')
-- vim.cmd("colorscheme slate")
-- vim.cmd("colorscheme sorbet") -- spelling errors clearer on csv than slate
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
    pattern = "*vimgrep*",
    command = "copen",
})
vim.keymap.set('n', 'gl', vim.diagnostic.open_float, { desc = "View lsp error" })
