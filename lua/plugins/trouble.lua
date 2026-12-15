-- Problems 面板 / 符号大纲（VSCode 的底部 Problems、Ctrl+Shift+O）
return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Problems 面板（全部）" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Problems 面板（当前文件）" },
      { "<leader>xs", "<cmd>Trouble symbols toggle<cr>", desc = "符号大纲" },
      { "<leader>xl", "<cmd>Trouble lsp toggle<cr>", desc = "LSP 定义/引用" },
      -- TODO 列表由 todo-comments 的 <leader>xt 提供（Trouble v3 已移除 todo source）
    },
  },
}
