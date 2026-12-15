-- 全局搜索替换（VSCode 的 Ctrl+Shift+H），带实时预览
return {
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    opts = {
      headerMaxLines = 10,
    },
    keys = {
      { "<leader>sr", "<cmd>GrugFar<cr>", desc = "全局搜索替换" },
      {
        "<leader>sR",
        function()
          local word = vim.fn.expand("<cword>")
          require("grug-far").open({ prefills = { search = word } })
        end,
        desc = "替换当前光标下的词",
      },
    },
  },
}
