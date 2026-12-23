-- 界面润色：缩进线、输入框、滚动条、启动页
-- 2026-12-15 加装。全部懒加载，不碰 treesitter / LSP / cmp 的高亮配置。

-- dashboard 图标：用 Nerd Font codepoint 生成，避免源码里直接粘私用区字符
local function db_icon(codepoint)
  return vim.fn.nr2char(codepoint) .. " "
end

-- dashboard 的占位字符在渲染后擦掉，保留 doom 已建立的行号/键位索引
local function clear_dashboard_gap(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  for i, line in ipairs(lines) do
    if line:match("^%s*i%s*$") then
      local modifiable = vim.api.nvim_get_option_value("modifiable", { buf = buf })
      -- 擦字符会让 buffer 变成 modified=true，退出时 :qa 会报 E37；改完要还原
      local modified = vim.api.nvim_get_option_value("modified", { buf = buf })
      vim.api.nvim_set_option_value("modifiable", true, { buf = buf })
      vim.api.nvim_buf_set_text(buf, i - 1, 0, i - 1, #line, { " " })
      vim.api.nvim_set_option_value("modifiable", modifiable, { buf = buf })
      vim.api.nvim_set_option_value("modified", modified, { buf = buf })
      break
    end
  end
end

-- 初始光标落在第一个可执行条目上（否则停在“最近文件 Recent”标题行，按 Enter 没反应）
local function focus_first_dashboard_item(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  local win = vim.fn.bufwinid(buf)
  if win == -1 then
    return
  end
  local db = require("dashboard")
  local center = db.opts and db.opts.config and db.opts.config.center
  if not center then
    return
  end
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  for _, item in ipairs(center) do
    if item.action and item.desc and item.desc ~= "" then
      for i, line in ipairs(lines) do
        if line:find(item.desc, 1, true) then
          local col = line:find("%w")
          if col then
            vim.api.nvim_win_set_cursor(win, { i, col - 1 })
            return
          end
        end
      end
    end
  end
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "dashboard",
  callback = function(args)
    vim.defer_fn(function()
      clear_dashboard_gap(args.buf)
      focus_first_dashboard_item(args.buf)
    end, 60)
  end,
})

-- 全屏/改窗口尺寸时 dashboard 会重绘，重绘后再擦一次占位字符
vim.api.nvim_create_autocmd("VimResized", {
  callback = function()
    vim.defer_fn(function()
      local buf = vim.api.nvim_get_current_buf()
      if vim.bo[buf].filetype == "dashboard" then
        clear_dashboard_gap(buf)
      end
    end, 80)
  end,
})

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
          "help",
          "alpha",
          "dashboard",
          "neo-tree",
          "oil",
          "Trouble",
          "lazy",
          "mason",
          "notify",
          "toggleterm",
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
          "neo-tree",
          "oil",
          "Trouble",
          "lazy",
          "mason",
          "notify",
          "dashboard",
          "toggleterm",
        },
      },
    },
  },

  -- 空启动页：沿用 dashboard-nvim 的 doom 主题，补上 Vim Startify 的最近文件/快捷入口
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      -- 组间留白：doom 每个条目固定跟一个空行，这里用一个带 ASCII 字符的占位条目
      -- 再撑开一行；先让 doom 正常建立行号/键位索引，渲染完后再把占位字符擦掉。
      local function group_gap()
        return { desc = "  i" }
      end

      local function recent_files(limit)
        local entries = {}
        local seen = {}
        for _, file in ipairs(vim.v.oldfiles) do
          if #entries >= limit then
            break
          end
          if file ~= "" and not seen[file] and not file:match("^term://") and vim.fn.filereadable(file) == 1 then
            seen[file] = true
            local label = vim.fn.fnamemodify(file, ":~")
            local chars = vim.fn.strchars(label)
            if chars > 54 then
              label = vim.fn.strcharpart(label, 0, 25) .. "…" .. vim.fn.strcharpart(label, chars - 25)
            end
            local index = #entries
            entries[#entries + 1] = {
              icon = db_icon(0xf15b),
              desc = label,
              key = tostring(index),
              key_format = " [%s]",
              action = "edit " .. vim.fn.fnameescape(file),
            }
          end
        end
        return entries
      end

      local center = {
        { icon = db_icon(0xf017), desc = "最近文件  Recent", desc_hl = "DashboardHeader" },
      }
      vim.list_extend(center, recent_files(5))
      if #center == 1 then
        center[#center + 1] = { icon = db_icon(0xf15b), desc = "暂无最近文件", desc_hl = "Comment" }
      end

      center[#center + 1] = group_gap()
      center[#center + 1] = { icon = db_icon(0xf0e7), desc = "快捷入口  Actions", desc_hl = "DashboardHeader" }
      vim.list_extend(center, {
        {
          icon = db_icon(0xf002),
          desc = "查找文件  Find files",
          key = "f",
          key_format = " [%s]",
          action = "Telescope find_files",
        },
        {
          icon = db_icon(0xf002),
          desc = "全文搜索  Live grep",
          key = "g",
          key_format = " [%s]",
          action = "Telescope live_grep",
        },
        {
          icon = db_icon(0xf017),
          desc = "最近文件  Oldfiles",
          key = "r",
          key_format = " [%s]",
          action = "Telescope oldfiles",
        },
        { icon = db_icon(0xf067), desc = "新建文件  New", key = "n", key_format = " [%s]", action = "enew" },
        {
          icon = db_icon(0xf07b),
          desc = "文件树  Neo-tree",
          key = "e",
          key_format = " [%s]",
          action = "Neotree toggle",
        },
        {
          icon = db_icon(0xf013),
          desc = "编辑配置  init.lua",
          key = "c",
          key_format = " [%s]",
          action = "edit ~/.config/nvim/init.lua",
        },
        {
          icon = db_icon(0xf059),
          desc = "帮助  Help tags",
          key = "h",
          key_format = " [%s]",
          action = "Telescope help_tags",
        },
        { icon = db_icon(0xf1b2), desc = "插件管理  Lazy", key = "p", key_format = " [%s]", action = "Lazy" },
        { icon = db_icon(0xf011), desc = "退出  Quit", key = "q", key_format = " [%s]", action = "qa" },
      })

      return {
        theme = "doom",
        config = {
          vertical_center = true,
          week_header = { enable = true },
          center = center,
          footer = {
            "",
            "  <Space>ff 找文件   <Space>fg 全文搜索   <Space>e 文件树   :q 退出",
            "     ~/.config/nvim/init.lua",
          },
        },
      }
    end,
  },
}
