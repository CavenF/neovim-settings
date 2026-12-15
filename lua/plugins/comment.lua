return {
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("Comment").setup({
        --- 在注释块前后添加空格
        padding = true,
        --- 是否粘滞（始终使用 // 风格）
        sticky = true,
        --- 忽略空行
        ignore_blank_line = false,
        --- 注释符号映射
        opleader = {
          line = "gc",  -- gcc 注释当前行, gc{motion} 注释选中范围
          block = "gb", -- gbc 块注释, gb{motion} 块注释选中范围
        },
        mappings = {
          basic = true,  -- 启用 gcc/gbc/gc/gb 映射
          extra = false, -- 不启用额外的 gco/gcg 映射
        },
      })
    end,
  },
}
