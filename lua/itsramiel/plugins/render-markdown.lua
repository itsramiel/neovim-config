return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = "markdown",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    heading = {
      backgrounds = { "RenderMarkdownHeadingUnderline" },
      width = "block",
      position = "inline",
    },
    latex = { enabled = false },
  },
  config = function(_, opts)
    vim.api.nvim_set_hl(0, "RenderMarkdownHeadingUnderline", { underline = true })
    require("render-markdown").setup(opts)
  end,
}
