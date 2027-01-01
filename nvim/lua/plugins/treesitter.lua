return {
    { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "cpp", "julia" } } },
}

--(OLD) return {
--(OLD)     {
--(OLD)         "nvim-treesitter/nvim-treesitter",
--(OLD)         build = ":TSUpdate",
--(OLD)         -- Force lazy loading to handle initialization cleanly
--(OLD)         lazy = false,
--(OLD)         config = function()
--(OLD)             -- Wrap inside a pcall to prevent it from crashing your entire config if it misbehaves
--(OLD)             local status, ts_configs = pcall(require, "nvim-treesitter.configs")
--(OLD)             if not status then
--(OLD)                 return
--(OLD)             end
--(OLD)
--(OLD)             ts_configs.setup({
--(OLD)                 ensure_installed = { "lua", "cpp", "c", "vim", "vimdoc", "julia", "python" },
--(OLD)                 auto_install = true,
--(OLD)                 highlight = { enable = true },
--(OLD)             })
--(OLD)         end,
--(OLD)     },
--(OLD) }
