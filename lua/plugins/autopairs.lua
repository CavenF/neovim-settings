-- 自动闭合括号/引号（VSCode 的 auto closing brackets）
return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = false, -- 不依赖 treesitter，保证任何文件类型都能用
    },
  },
}
