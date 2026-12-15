-- VSCode 习惯键位（只放终端里可靠的键）
-- Ctrl+S / Ctrl+Z 在终端有流控和挂起风险，故意不映射。
local map = vim.keymap.set

map("n", "<C-p>", "<cmd>Telescope find_files<cr>", { desc = "查找文件（VSCode Ctrl+P）" })
map("n", "<C-f>", "<cmd>Telescope current_buffer_fuzzy_find<cr>", { desc = "文件内搜索（VSCode Ctrl+F）" })
map("n", "<C-b>", "<cmd>Neotree toggle<cr>", { desc = "开关侧边栏（VSCode Ctrl+B）" })
map({ "n", "x" }, "<C-d>", "<C-n>", { desc = "多光标（同 VSCode Ctrl+D）" })

map("n", "<C-a>", "ggVG", { desc = "全选（VSCode Ctrl+A）" })
map("n", "<C-y>", "<C-r>", { desc = "重做（VSCode Ctrl+Y）" })

map("n", "<F2>", function()
  pcall(vim.lsp.buf.rename)
end, { desc = "重命名符号（VSCode F2）" })

map("n", "<F12>", function()
  pcall(vim.lsp.buf.definition)
end, { desc = "跳转定义（VSCode F12）" })

map("n", "<S-F12>", function()
  pcall(vim.lsp.buf.references)
end, { desc = "查找引用（VSCode Shift+F12）" })
