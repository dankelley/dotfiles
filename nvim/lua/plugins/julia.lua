return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                julials = {
                    cmd_env = { JULIAUP_CHANNEL = "1.12" },
                    settings = {
                        julia = {
                            lint = {
                                missingrefs = "none",
                            },
                        },
                    },
                },
            },
        },
    },

    { "saghen/blink.cmp", opts = { keymap = { preset = "super-tab" } } },

    --OLD -- Tab accepts the completion (so \div<Tab> -> ÷)
    --OLD {
    --OLD     "hrsh7th/nvim-cmp",
    --OLD     opts = function(_, opts)
    --OLD         local cmp = require("cmp")

    --OLD         opts.mapping = vim.tbl_extend("force", opts.mapping or {}, {
    --OLD             ["<Tab>"] = cmp.mapping(function(fallback)
    --OLD                 if cmp.visible() then
    --OLD                     cmp.confirm({ select = true }) -- accept the first/selected item
    --OLD                 else
    --OLD                     fallback()
    --OLD                 end
    --OLD             end, { "i", "s" }),
    --OLD         })
    --OLD     end,
    --OLD },
}
-- return {
--  {
--    "JuliaEditorSupport/julia-vim",
--    ft = "julia",
--    init = function()
--      vim.g.latex_to_unicode_tab = "insert"
--    end,
--  },
-- }
