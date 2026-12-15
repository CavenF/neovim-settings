-- VSCode 式界面增强：顶部标签栏、通知、LSP 进度、粘性函数头、TODO 高亮
return {
  -- 顶部 buffer 标签栏（VSCode 的 tab）
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode = "buffers",
        diagnostics = "nvim_lsp",
        show_close_icon = false,
        show_buffer_close_icons = false,
        separator_style = "thin",
        always_show_bufferline = false,
        offsets = {
          {
            filetype = "oil",
            text = "文件",
            text_align = "left",
            separator = true,
          },
        },
      },
    },
  },

  -- 通知（替代默认的 :messages 堆叠）
  {
    "rcarriga/nvim-notify",
    event = "VeryLazy",
    opts = {
      timeout = 3000,
      max_height = function()
        return math.floor(vim.o.lines * 0.75)
      end,
      max_width = function()
        return math.floor(vim.o.columns * 0.4)
      end,
    },
  },

  -- LSP 加载进度（右下角小进度条，VSCode 的 “正在加载...”）
  {
    "j-hui/fidget.nvim",
    event = "LspAttach",
    opts = {},
  },

  -- 粘性函数头（VSCode 的 sticky scroll）
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "VeryLazy",
    opts = {
      max_lines = 3,
      multiline_threshold = 20,
    },
  },

  -- TODO / FIXME / HACK 高亮与列表
  {
    "folke/todo-comments.nvim",
    lazy = false,
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      {
        "<leader>xt",
        function()
          vim.cmd("TodoQuickFix")
          vim.cmd("copen")
        end,
        desc = "TODO 列表（quickfix）",
      },
    },
  },
}
