-- noice.nvim：把 : 命令行、消息、搜索计数搬进圆角浮窗
-- 2026-12-15 试装，仅界面层，不碰 treesitter / LSP / cmp 的高亮配置
return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = { "MunifTanjim/nui.nvim" },
  opts = {
    cmdline = { view = "cmdline_popup" },
    presets = {
      long_message_to_split = true,
      lsp_doc_border = true,
    },
  },
}
