return {
  -- 1. Tokyonight 配色方案
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "storm", -- 显式设置样式为 storm
        transparent = true, -- 如果你想背景透明，可以设为 true
      })
      vim.cmd([[colorscheme tokyonight-storm]])

      -- 自定义搜索高亮：更鲜艳的黄色背景
      vim.api.nvim_set_hl(0, "Search", { bg = "#e0af68", fg = "#1a1b26", bold = true })
      vim.api.nvim_set_hl(0, "CurSearch", { bg = "#ff966c", fg = "#1a1b26", bold = true })
    end,
  },
  -- 2. 图标支持 (状态栏必备)
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- 3. Lualine 状态栏
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require('lualine').setup({
        options = {
          theme = 'tokyonight', -- 自动匹配主题颜色
          component_separators = { left = '', right = ''},
          section_separators = { left = '', right = ''},
          disabled_filetypes = {
            statusline = {},
            winbar = {},
          },
        },
        sections = {
          lualine_a = {'mode'},
          lualine_b = {'branch', 'diff', 'diagnostics'},
          lualine_c = {'filename'},
          lualine_x = {'encoding', 'fileformat', 'filetype'},
          lualine_y = {'progress'},
          lualine_z = {'location'}
        },
      })
    end,
  },
}
