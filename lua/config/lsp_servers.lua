-- 共享 LSP server 名单：init.lua 的 VimEnter 补启动与 lsp.lua 的 Mason 安装共用。
local mason = {
  "lua_ls",
  "ts_ls",
  "vue_ls",
  "vtsls",
  "pyright",
  "cssls",
  "html",
  "emmet_ls",
  "marksman",
  "jsonls",
  "tailwindcss",
}

local manual = {
  "clangd",
  "gopls",
  "rust_analyzer",
  "jdtls",
}

local all = {}
for _, name in ipairs(mason) do
  table.insert(all, name)
end
for _, name in ipairs(manual) do
  table.insert(all, name)
end

return {
  mason = mason,
  manual = manual,
  all = all,
}
