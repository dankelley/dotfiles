return {
  {
    "nvim-mini/mini.hues",
    version = "*",
    config = function()
      -- Automatically set up mini.hues
      require("mini.hues").setup({
        -- Optional configuration:
        background = "#1a1a1a",
        foreground = "#e0e0e0",
      })
      -- Activate the colorscheme
      vim.cmd("colorscheme minispring")
    end,
  },
}
