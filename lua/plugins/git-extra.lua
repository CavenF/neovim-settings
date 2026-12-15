-- Git 增强：diff 视图（VSCode 的源代码管理 diff）
return {
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewFocusFiles" },
    opts = {},
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "查看工作区改动" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "当前文件历史" },
      { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "关闭 diff 视图" },
    },
  },
}
