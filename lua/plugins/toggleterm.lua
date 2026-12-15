return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,                -- 终端大小
      open_mapping = [[<c-\>]], -- 呼出终端的快捷键，按 Ctrl+\ 呼出
      hide_numbers = false,      -- 隐藏行号
      shade_terminals = true,   -- 给终端增加阴影效果
      direction = "float",      -- 默认为浮动窗口 (也可以设为 'horizontal' 或 'vertical')
      float_opts = {
        border = "curved",      -- 窗口边框样式
      },
    })
  end,
}
