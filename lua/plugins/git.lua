return {
  -- 1. Gitsigns: 在代码侧边栏显示 Git 变更 (添加/修改/删除)
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "契" },
        topdelete = { text = "契" },
        changedelete = { text = "▎" },
      },
      -- VSCode 的“跳到下一个改动 / 预览 / 暂存 / 撤销”
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("]c", function()
          gs.nav_hunk("next")
        end, "下一个 Git 改动")
        map("[c", function()
          gs.nav_hunk("prev")
        end, "上一个 Git 改动")
        map("<leader>gp", gs.preview_hunk, "预览当前改动")
        map("<leader>gs", gs.stage_hunk, "暂存当前改动")
        map("<leader>gr", gs.reset_hunk, "撤销当前改动")
        map("<leader>gb", function()
          gs.blame_line({ full = true })
        end, "查看行 blame")
      end,
    },
  },

  -- 2. LazyGit: 最强大的终端内 Git GUI
  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },
}
