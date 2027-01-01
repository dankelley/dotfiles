return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        -- Force lazy loading to handle initialization cleanly
        lazy = false,
        config = function()
            -- Wrap inside a pcall to prevent it from crashing your entire config if it misbehaves
            local status, ts_configs = pcall(require, "nvim-treesitter.configs")
            if not status then
                return
            end

            ts_configs.setup({
                ensure_installed = { "lua", "cpp", "c", "vim", "vimdoc", "julia", "python" },
                auto_install = true,
                highlight = { enable = true },
            })
        end,
    },
}
