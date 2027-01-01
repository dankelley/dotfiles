return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                julials = {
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
