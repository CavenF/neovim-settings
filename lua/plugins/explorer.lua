-- 侧边栏文件树（VSCode 左侧 Explorer 的对应物）
-- <leader>e = Oil（在文件列表里直接改名/删除，偏编辑式）
-- <leader>E = neo-tree（固定侧栏，偏浏览式）
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<leader>E", "<cmd>Neotree toggle<cr>", desc = "文件树（侧边栏）" },
    },
    init = function()
      -- 启动时自动打开左侧文件树（VSCode 打开文件夹的效果）
      local function open_tree()
        -- 空启动交给 dashboard 启动页，不叠文件树；带文件参数时仍自动开侧栏
        if vim.fn.argc() == 0 then
          return
        end
        if #vim.api.nvim_list_wins() == 1 then
          pcall(vim.cmd, "Neotree show")
          pcall(vim.cmd, "wincmd l")
        end
      end
      vim.api.nvim_create_autocmd({ "VimEnter", "UIEnter" }, {
        group = vim.api.nvim_create_augroup("NeotreeStart", { clear = true }),
        callback = open_tree,
      })
    end,
    opts = {
      close_if_last_window = true,
      filesystem = {
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
      },
      window = { width = 30 },
    },
  },
}
