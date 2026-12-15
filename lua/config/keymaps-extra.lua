local map = vim.keymap.set

-- 诊断跳转（VSCode 的 F8 / Shift+F8）
map("n", "]d", function()
  vim.diagnostic.jump({ count = 1 })
end, { desc = "下一个诊断" })
map("n", "[d", function()
  vim.diagnostic.jump({ count = -1 })
end, { desc = "上一个诊断" })

-- 行内类型提示开关（VSCode 的 Inlay Hints）
map("n", "<leader>ih", function()
  local ok, on = pcall(vim.lsp.inlay_hint.is_enabled, { bufnr = 0 })
  vim.lsp.inlay_hint.enable(not (ok and on), { bufnr = 0 })
end, { desc = "切换行内类型提示" })

-- 跳转实现 / 类型定义（VSCode 的 Ctrl+F12 / 类型定义）
map("n", "gi", vim.lsp.buf.implementation, { desc = "跳转实现" })
map("n", "gy", vim.lsp.buf.type_definition, { desc = "跳转类型定义" })

-- 保存所有
map("n", "<leader>wa", ":wa<cr>", { desc = "保存所有文件" })
