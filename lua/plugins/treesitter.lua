-- Tree-sitter（nvim-treesitter main 分支，适配 Neovim 0.11+ 的内置高亮/缩进）
-- 旧配置用的是 master 分支的 `nvim-treesitter.configs.setup({ensure_installed=...})`，
-- 但当前装的是 main 分支：它的 setup() 只认 install_dir，ensure_installed/highlight/indent
-- 全部被忽略，所以除 Markdown 外一个 parser 都没装上。
-- main 分支的正确做法：setup() 初始化 + install() 装 parser，高亮交给 Neovim 内置。
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup()

      -- Neovim 0.12 只对少数内置 filetype 自动开启高亮，
      -- TS/HTML/Vue 等需要显式 start（没有 parser 的 buffer 用 pcall 静默跳过）
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("UserTreesitterStart", { clear = true }),
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })

      -- 折叠保持 indent（性能最好，也最稳），不启用 treesitter 折叠
      vim.opt.foldmethod = "indent"
      vim.opt.foldlevel = 99
      vim.opt.foldlevelstart = 99
      vim.opt.foldenable = true
    end,
  },
}
