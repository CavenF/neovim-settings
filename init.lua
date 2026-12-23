-- 加载基础设置
require("config.options")
require("config.keymaps")
require("config.keymaps-extra")
require("config.keymaps-vscode")
require("config.lazy")

-- 命令行直接带文件启动时，FileType 可能早于 init.lua 触发，
-- 导致该文件的 syntax / treesitter 高亮 / LSP 都没有启动。VimEnter 统一补一次。
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype ~= "" then
        pcall(function()
          vim.bo[buf].syntax = vim.bo[buf].filetype
        end)
        pcall(vim.treesitter.start, buf)
      end
    end

    -- 只对当前启动文件做 LSP 补启动：按 filetype 找到匹配的 server，
    -- enable 之后再触发一次 FileType，让 lspconfig 的 FileType 钩子真正跑起来
    local cur = vim.api.nvim_get_current_buf()
    local ft = vim.bo[cur].filetype
    if ft ~= "" then
      for _, name in ipairs({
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
        "clangd",
        "gopls",
        "rust_analyzer",
        "jdtls",
      }) do
        local cfg = vim.lsp.config[name]
        if cfg and cfg.filetypes and vim.tbl_contains(cfg.filetypes, ft) then
          pcall(vim.lsp.enable, name)
        end
      end
      pcall(vim.cmd, "doautocmd FileType " .. ft)
    end
  end,
})
