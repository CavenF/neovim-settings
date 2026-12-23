local keymap = vim.keymap.set

-- 1. 基础编辑与 Leader 键
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
keymap("i", "jk", "<Esc>", { desc = "快速退出插入模式" })
keymap("n", "<leader>w", ":w<cr>", { desc = "保存文件" })
keymap("n", "<leader>q", function()
  local is_oil = vim.bo.buftype == "acwrite"
  -- 统计正常文件 buffer 数量（排除特殊 buffer）
  local buf_count = 0
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf) and vim.fn.buflisted(buf) then
      buf_count = buf_count + 1
    end
  end
  if buf_count <= 1 then
    -- 最后一个 buffer，退出 Neovim
    vim.cmd(is_oil and "q!" or "q")
  else
    -- 非最后 buffer，关闭当前 buffer
    vim.cmd(is_oil and "bd!" or "bd")
  end
end, { desc = "关闭当前 Buffer" })
keymap("n", "<leader>h", ":nohlsearch<cr>", { desc = "取消搜索高亮" })

-- 2. 窗口导航
keymap("n", "<C-h>", "<C-w>h", { desc = "左移窗口" })
keymap("n", "<C-j>", "<C-w>j", { desc = "下移窗口" })
keymap("n", "<C-k>", "<C-w>k", { desc = "上移窗口" })
keymap("n", "<C-l>", "<C-w>l", { desc = "右移窗口" })
-- <leader>e 由 oil.lua 中的 keys 定义处理（延迟加载）

-- 3. Buffer 管理
keymap("n", "<leader>bn", ":bnext<cr>", { desc = "下一个 Buffer" })
keymap("n", "<leader>bp", ":bprevious<cr>", { desc = "上一个 Buffer" })
keymap("n", "<leader>bd", ":bdelete<cr>", { desc = "关闭当前 Buffer" })

-- 4. 剪贴板
keymap({ "n", "v" }, "<leader>y", [["+y]], { desc = "复制到系统剪贴板" })
keymap({ "n", "v" }, "<leader>p", [["+p]], { desc = "从系统剪贴板粘贴" })

-- 5. 代码智能辅助 (LSP)
keymap("n", "<leader>d", vim.diagnostic.open_float, { desc = "查看诊断" })
keymap("n", "gd", vim.lsp.buf.definition, { desc = "跳转定义" })
keymap("n", "K", vim.lsp.buf.hover, { desc = "悬浮文档" })
keymap("n", "<leader>rn", vim.lsp.buf.rename, { desc = "重命名" })
keymap("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "代码操作" })
keymap("n", "gr", vim.lsp.buf.references, { desc = "查看引用" })
keymap("n", "<leader>f", function()
  require("conform").format({ async = true, lsp_format = "fallback", timeout_ms = 1000 })
end, { desc = "格式化" })
-- 【💥 完美契合的折叠快捷键】
-- 切换折叠（za 的逻辑：如果是闭合的则打开，如果是打开的则闭合）
vim.keymap.set("n", "<Tab>", "za", { desc = "折叠/展开当前代码块", noremap = true, silent = true })

-- 全部折叠 (zM)
vim.keymap.set("n", "<Leader>zm", "zM", { desc = "折叠所有代码块", noremap = true, silent = true })

-- 全部展开 (zR)
vim.keymap.set("n", "<Leader>zr", "zR", { desc = "展开所有代码块", noremap = true, silent = true })
-- 6. Git 工具
keymap("n", "<leader>gg", function()
  if vim.fn.executable("lazygit") == 1 then
    vim.cmd("LazyGit")
  else
    vim.notify("lazygit 未安装：请先安装 lazygit 再使用 <Space>gg", vim.log.levels.WARN)
  end
end, { desc = "打开 LazyGit" })

-- 7. <leader>tt 快速开关底部浮动终端
keymap("n", "<leader>tt", ":ToggleTerm<cr>", { desc = "开关浮动终端" })
-- 快速打开/切换到不同的终端
keymap("n", "<leader>t1", ":1ToggleTerm<cr>", { desc = "终端 1" })
keymap("n", "<leader>t2", ":2ToggleTerm<cr>", { desc = "终端 2" })
keymap("n", "<leader>t3", ":3ToggleTerm<cr>", { desc = "终端 3" })

-- 快速选择终端列表
-- keymap("n", "<leader>ts", ":ToggleTermSelect<cr>", { desc = "选择终端" })
-- 在终端模式下，按 Esc 快速回到普通模式
keymap("t", "<Esc>", [[<C-\><C-n>]], { desc = "退出终端插入模式" })
