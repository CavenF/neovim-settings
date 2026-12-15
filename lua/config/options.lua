local opt = vim.opt

--------------------------------------------------
-- 基础缩进 (通用)
--------------------------------------------------

opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true

--------------------------------------------------
-- UI 与 视觉优化
-------------------------------------------------

opt.number = true
opt.relativenumber = false -- VSCode 风格：只显示绝对行号
opt.cursorline = true
opt.termguicolors = true
-- 传统正则高亮兜底：Neovim 0.12 默认不再自动启用 syntax，
-- 这里打开后即使某个文件没有 treesitter parser 也仍然有颜色。
vim.cmd("syntax on")
opt.signcolumn = "yes:1" -- 限制宽度，防止闪烁
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.fillchars = { eob = " ", fold = " ", foldopen = "", foldclose = "" } -- 美化折叠符号

--------------------------------------------------
-- 搜索
--------------------------------------------------

opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

--------------------------------------------------
-- 系统与持久化
--------------------------------------------------

opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.swapfile = false
opt.undofile = true
opt.updatetime = 200 -- 结合 LSP 诊断延迟
opt.timeoutlen = 300 -- 减小映射触发延迟

--------------------------------------------------
-- 分屏与折叠 (核心优化)
--------------------------------------------------

opt.splitbelow = true
opt.splitright = true

-- 折叠配置（由 treesitter.lua 管理）

opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true

--------------------------------------------------
-- 补全与显示
--------------------------------------------------

opt.completeopt = { "menu", "menuone", "noselect" }
opt.wildmode = "longest:full,full" -- 命令行补全优化
opt.list = true
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }

--------------------------------------------------
-- 自动命令 (保持简洁)
--------------------------------------------------

local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- 补齐 syntax：0.12 默认不再自动设置，没有对应语法文件时静默跳过
-- 直接同步设置，避免 vim.schedule 在 headless / 批量打开时被跳过
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  callback = function(args)
    if not vim.api.nvim_buf_is_valid(args.buf) then
      return
    end
    local ft = vim.bo[args.buf].filetype
    if ft ~= "" then
      pcall(function()
        vim.bo[args.buf].syntax = ft
      end)
    end
  end,
})

-- Python 缩进

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = "python",
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
  end,
})

-- Markdown/Text 优化

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "markdown", "text" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

-- 高亮 yank 内容 (增强体验)

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function() vim.highlight.on_yank({ higroup = "Visual", timeout = 200 }) end,
})

--------------------------------------------------
-- VSCode 观感与保存行为
--------------------------------------------------

opt.pumheight = 12        -- 补全菜单最多 12 行
opt.winborder = "rounded" -- 所有浮窗圆角（补全、hover、LSP 文档）
opt.shortmess:append("c") -- 补全时不再刷 “match 1 of 3” 消息

-- 保存时去掉行尾空白（Markdown 除外：行尾两个空格是硬换行）
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  callback = function(args)
    if vim.bo[args.buf].filetype == "markdown" then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

-- 诊断显示：行内文字 + 波浪下划线，接近 VSCode
vim.diagnostic.config({
  virtual_text = { spacing = 2, prefix = "●" },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

