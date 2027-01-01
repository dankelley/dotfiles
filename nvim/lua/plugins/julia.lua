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


    -- Tab accepts the completion (so \div<Tab> -> ÷)
    {
        "hrsh7th/nvim-cmp",
        opts = function(_, opts)
            local cmp = require("cmp")

            opts.mapping = vim.tbl_extend("force", opts.mapping or {}, {
                ["<Tab>"] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.confirm({ select = true }) -- accept the first/selected item
                    else
                        fallback()
                    end
                end, { "i", "s" }),
            })
        end,
    },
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
