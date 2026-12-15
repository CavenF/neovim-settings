return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    lazy = false,
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
      heading = { enabled = true, sign = false, position = "overlay" },
      bullet = { enabled = true },
      checkbox = { enabled = true },
      code = { enabled = true, style = "full", border = "thin", left_pad = 1, right_pad = 1 },
      table = { enabled = true },
      quote = { enabled = true },
      link = { enabled = true, image = "🖼" },
      dash = { enabled = true },
      indent = { enabled = true },
      win_options = { conceallevel = { default = 3 } },
    },
    keys = {
      { "<leader>mt", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown 渲染/源码切换" },
    },
  },
}
