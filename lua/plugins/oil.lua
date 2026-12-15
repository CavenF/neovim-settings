return {
  {
    "stevearc/oil.nvim",
    lazy = true,
    keys = {
      { "<leader>e", "<cmd>Oil<cr>", desc = "打开文件目录" },
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      -- 注册自定义 git 状态列
      local columns = require("oil.columns")
      local git_cache = {}

      columns.register("git_status", {
        render = function(entry, conf, bufnr)
          local name = entry[require("oil.constants").FIELD_NAME]
          if not name then
            return { "   ", "OilSpecial" }
          end
          -- 从缓存中查找 git 状态
          local status = git_cache[name]
          if not status then
            return { "   ", "OilSpecial" }
          end
          local icons = {
            ["M"] = { "  ", "DiagnosticWarn" },   -- 修改
            ["A"] = { "  ", "DiagnosticOk" },      -- 新增
            ["D"] = { "  ", "DiagnosticError" },   -- 删除
            ["R"] = { "  ", "DiagnosticHint" },    -- 重命名
            ["?"] = { "  ", "DiagnosticInfo" },    -- 未跟踪
            ["!"] = { "  ", "DiagnosticWarn" },    -- 忽略
          }
          local icon = icons[status] or { "   ", "OilSpecial" }
          return icon
        end,
        parse = function(line, conf)
          return line:match("^(%S+)%s+(.*)$")
        end,
      })

      require("oil").setup({
        -- oil 将在此目录下打开，默认当前 buffer 所在目录
        default_file_explorer = true,
        -- 删除文件时送到回收站，而不是永久删除
        trash = true,
        -- 使用系统快捷键
        keymaps = {
          ["g?"] = "actions.show_help",
          ["<CR>"] = "actions.select",
          ["<C-v>"] = "actions.select_vsplit",
          ["<C-s>"] = "actions.select_split",
          ["<C-t>"] = "actions.select_tab",
          ["<C-p>"] = "actions.preview",
          ["<C-c>"] = "actions.close",
          ["<C-l>"] = "actions.refresh",
          ["-"] = "actions.parent",
          ["_"] = "actions.open_cwd",
          ["`"] = "actions.cd",
          ["~"] = "actions.tcd",
          ["g."] = "actions.toggle_hidden",
        },
        view_options = {
          -- 显示隐藏文件
          show_hidden = false,
          -- 对目录先按名称排序，再排文件
          sort = {
            { "type", "asc" },
            { "name", "asc" },
          },
        },
        -- 在文件列表中显示的列
        columns = {
          "icon",       -- 文件图标
          "git_status", -- Git 状态
        },
        -- 浮动窗口配置
        float = {
          padding = 2,
          max_width = 80,
          max_height = 0,
          border = "rounded",
          win_options = {
            winblend = 0,
          },
        },
      })

      -- 刷新 git 状态缓存
      local function update_git_cache()
        local ok, dir = pcall(require("oil").get_current_dir)
        if not ok or not dir then
          -- fallback: 从 buffer 名解析目录路径
          local bufnr = vim.api.nvim_get_current_buf()
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          dir = bufname:match("^oil:///(.+)$")
        end
        if not dir or dir == "" then
          return
        end
        local lines = vim.fn.systemlist("git -C " .. vim.fn.shellescape(dir) .. " status --porcelain 2>/dev/null")
        git_cache = {}
        for _, line in ipairs(lines) do
          if line ~= "" then
            local status = line:sub(1, 2):gsub("%s+", "")
            local filepath = line:sub(4)
            local filename = vim.fn.fnamemodify(filepath, ":t")
            local key = status:sub(1, 1)
            git_cache[filename] = key
          end
        end
      end

      -- 打开/刷新 oil 时更新 Git 状态
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "oil",
        callback = function()
          vim.opt_local.relativenumber = false
          vim.schedule(update_git_cache)
        end,
      })

      -- 手动刷新时也更新 Git 状态
      vim.api.nvim_create_autocmd("User", {
        pattern = "OilRefreshPost",
        callback = function()
          vim.schedule(update_git_cache)
        end,
      })
    end,
  },
}
