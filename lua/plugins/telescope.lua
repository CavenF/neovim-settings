return {
  "nvim-telescope/telescope.nvim",
  branch = "master", -- 使用主分支以适配最新 Neovim
  lazy = false,      -- 启动即加载，保证 <C-p>/<C-f> 和 :Telescope 随时可用
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Telescope 查找文件" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Telescope 全局搜索" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Telescope 查找 Buffer" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Telescope 查找帮助" },
    { "<leader>fd", "<cmd>Telescope find_files cwd=%:p:h<cr>", desc = "当前目录下搜索文件" },
    { "<leader>f.", "<cmd>Telescope live_grep cwd=%:p:h<cr>", desc = "当前目录下全文搜索" },
  },
  config = function()
    local telescope = require("telescope")

    -- 完全移除任何 buffer_previewer_maker 自定义逻辑
    -- 让插件完全回归默认，这样它就会使用它自己内置的、适配 0.11 的逻辑
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    telescope.setup({
      defaults = {
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
        mappings = {
          i = {
            ["<CR>"] = function(prompt_bufnr)
              local picker = action_state.get_current_picker(prompt_bufnr)
              -- grep 搜索后，跳转到文件时自动高亮搜索词
              if picker and picker.prompt_title:match("Grep") then
                local prompt = vim.api.nvim_buf_get_lines(prompt_bufnr, 0, 1, false)[1] or ""
                if prompt ~= "" then
                  vim.schedule(function()
                    vim.opt.hlsearch = true
                    vim.fn.setreg("/", prompt)
                  end)
                end
              end
              actions.select_default(prompt_bufnr)
            end,
          },
        },
      },
    })

    telescope.load_extension("fzf")
  end,
}
