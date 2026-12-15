return {
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("nvim-ts-autotag").setup({
        -- 对以下文件类型启用自动闭合标签
        filetypes = {
          "html", "javascript", "typescript",
          "javascriptreact", "typescriptreact", -- React JSX/TSX
          "vue",                                  -- Vue SFC
          "xml",
          "markdown",
        },
      })
    end,
  },
}
