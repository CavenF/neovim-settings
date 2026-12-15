-- 界面润色：缩进线、输入框、滚动条、启动页
-- 2026-12-15 加装。全部懒加载，不碰 treesitter / LSP / cmp 的高亮配置。
return {
  -- 缩进参考线 + 当前作用域高亮
  {
    "lukas-reineke/indent-blankline.nvim",
    lazy = false,
    opts = {
      indent = { char = "│", tab_char = "│" },
      scope = { enabled = true, show_start = false, show_end = false },
      exclude = {
        filetypes = {
          "help", "alpha", "dashboard", "neo-tree", "oil",
          "Trouble", "lazy", "mason", "notify", "toggleterm",
        },
      },
    },
    config = function(_, opts)
      vim.api.nvim_set_hl(0, "IblIndent", { fg = "#565f89" })
      vim.api.nvim_set_hl(0, "IblScope", { fg = "#7aa2f7" })
      require("ibl").setup(opts)
    end,
  },

  -- vim.ui.input / vim.ui.select 变浮窗（重命名、代码操作）
  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- 右侧滚动条，只留诊断、git、搜索标记，关掉光标位置以省开销
  {
    "petertriho/nvim-scrollbar",
    event = "VeryLazy",
    opts = {
      providers = { cursor = false, search = false, diagnostic = true, gitsigns = true },
      exclude = {
        filetypes = {
          "neo-tree", "oil", "Trouble", "lazy", "mason", "notify", "dashboard", "toggleterm",
        },
      },
    },
  },

  -- 空启动页
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      theme = "doom",
      config = {
        vertical_center = true,
        week_header = { enable = true },
        center = {
          { action = "Telescope find_files", desc = "查找文件  [f]", key = "f", key_format = " " },
          { action = "enew", desc = "新建文件  [n]", key = "n", key_format = " " },
          { action = "Telescope oldfiles", desc = "最近文件  [r]", key = "r", key_format = " " },
          { action = "qa", desc = "退出  [q]", key = "q", key_format = " " },
        },
      },
    },
  },
}
