-- LSP：只保留一套配置来源。
-- 之前同时写了「手写 vim.lsp.config」和「mason-lspconfig ensure_installed」，
-- 且手写那套用的是 Mason 包名（typescript-language-server / css-lsp 等），
-- nvim-lspconfig 里并不存在这些 server 名，导致同一语言被挂载两次（诊断翻倍）。
-- 现在统一交给 mason-lspconfig 自动启用，只在需要个性化时覆盖。
local lsp_servers = require("config.lsp_servers")

return {
  {
    "williamboman/mason.nvim",
    opts = {
      -- 格式化/检查工具；LSP 之外的二进制在这里装
      ensure_installed = { "prettierd", "stylua", "ruff", "eslint_d" },
    },
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = lsp_servers.mason,
    },
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = { "hrsh7th/cmp-nvim-lsp", "b0o/SchemaStore.nvim" },
    config = function()
      -- rust-analyzer 的默认 root_dir 会检查 cargo 是否在 PATH；
      -- rustup 装在 ~/.cargo/bin，但桌面启动的 nvim 往往没有这个 PATH，先补上
      vim.env.PATH = vim.fn.expand("~/.cargo/bin") .. ":" .. vim.env.PATH

      -- 优先使用本机固定路径，不存在时回退到 PATH 中的同名命令，便于换机迁移
      local function resolve_executable(local_path, fallback)
        local expanded = vim.fn.expand(local_path)
        if vim.fn.executable(expanded) == 1 then
          return expanded
        end
        if vim.fn.executable(fallback) == 1 then
          return fallback
        end
        return expanded
      end

      -- 所有 server 共用 cmp 的补全能力（含 snippet 支持）
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- 只对 lua_ls 做个性化；其余 server 交给 nvim-lspconfig 的默认配置
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
          },
        },
      })

      -- JSON：接 SchemaStore，package.json / tsconfig 等会有字段校验和补全
      -- 放在 before_init 里，只有 jsonls 真正启动时才加载 catalog，不占启动时间
      vim.lsp.config("jsonls", {
        before_init = function(_, config)
          local ok, schemastore = pcall(require, "schemastore")
          if ok then
            config.settings = config.settings or {}
            config.settings.json = config.settings.json or {}
            config.settings.json.schemas = schemastore.json.schemas()
          end
        end,
        settings = {
          json = { validate = { enable = true } },
        },
      })

      -- Vue：vue_ls 负责模板/CSS/HTML，script 里的 TS 交给 vtsls
      -- 默认 root_markers 只有 package.json，uni-app 项目没有 package.json，
      -- 会导致 vue_ls 永远不启动，所以把 uni-app 的 manifest.json / pages.json 也加进来。
      vim.lsp.config("vue_ls", {
        root_markers = {
          "package.json",
          "manifest.json",
          "pages.json",
          "tsconfig.json",
          "jsconfig.json",
          "vite.config.js",
          "vite.config.ts",
          ".git",
        },
      })

      -- Tailwind 默认把 .git 当成 v4 的 root 标记，任何 Git 项目都会起一个
      -- tailwindcss server。这里改成只认 tailwind/postcss 配置，
      -- 或 package.json 里真的依赖 tailwindcss 的项目。
      vim.lsp.config("tailwindcss", {
        root_dir = function(bufnr, on_dir)
          local markers = {
            "tailwind.config.js",
            "tailwind.config.cjs",
            "tailwind.config.mjs",
            "tailwind.config.ts",
            "postcss.config.js",
            "postcss.config.cjs",
            "postcss.config.mjs",
            "postcss.config.ts",
          }
          local root = vim.fs.root(bufnr, markers)
          if root then
            on_dir(root)
            return
          end
          local fname = vim.api.nvim_buf_get_name(bufnr)
          local pkg = vim.fs.find("package.json", { path = fname, upward = true })[1]
          if pkg then
            local ok, data = pcall(vim.json.decode, table.concat(vim.fn.readfile(pkg), "\n"))
            if ok and data then
              local deps = vim.tbl_keys(data.dependencies or {})
              local dev = vim.tbl_keys(data.devDependencies or {})
              if vim.tbl_contains(deps, "tailwindcss") or vim.tbl_contains(dev, "tailwindcss") then
                on_dir(vim.fs.dirname(pkg))
              end
            end
          end
        end,
      })

      -- vtsls 默认会接管所有 TS/JS，这里限制成只在 .vue 文件启动，避免和 ts_ls 重复
      local vue_ls_path = vim.fn.stdpath("data")
        .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
      vim.lsp.config("vtsls", {
        filetypes = { "vue" },
        settings = {
          vtsls = {
            tsserver = {
              globalPlugins = {
                {
                  name = "@vue/typescript-plugin",
                  location = vue_ls_path,
                  languages = { "vue" },
                  configNamespace = "typescript",
                },
              },
            },
          },
        },
      })

      -- C/C++：系统 clangd（/usr/bin/clangd）已经装好，不用 Mason 再下一份
      vim.lsp.config("clangd", {
        cmd = { "clangd" },
      })

      -- Go：优先使用 Go-Data/bin，缺失时回退 PATH
      vim.lsp.config("gopls", {
        cmd = { resolve_executable("~/JetBrainsProject/Go-Project/Go-Data/bin/gopls", "gopls") },
        settings = {
          gopls = {
            analyses = { unusedparams = true },
            staticcheck = true,
          },
        },
      })

      -- Rust：优先使用 rustup 安装的 ~/.cargo/bin，缺失时回退 PATH
      vim.lsp.config("rust_analyzer", {
        cmd = { resolve_executable("~/.cargo/bin/rust-analyzer", "rust-analyzer") },
        -- 默认 root_dir 依赖 cargo 在 PATH，这里直接用 Cargo.toml 找项目根
        root_dir = function(bufnr, on_dir)
          local root = vim.fs.root(bufnr, { "Cargo.toml", "Cargo.lock", ".git" })
          if root then
            on_dir(root)
          end
        end,
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = true,
            check = { command = "clippy" },
            cargo = { allFeatures = true },
            inlayHints = { bindingModeHints = { enable = true } },
          },
        },
      })

      -- Java：jdtls 1.63 的 Eclipse 运行时要求 Java 25+，
      -- 用 wrapper 固定 jdk-26，避免默认 java 17 起不来；wrapper 缺失时回退 PATH 的 jdtls
      vim.lsp.config("jdtls", {
        cmd = { resolve_executable("~/.local/share/jdtls/bin/jdtls-nvim", "jdtls") },
        root_dir = function(bufnr, on_dir)
          -- 多模块 Maven 优先用仓库根（.git），否则退回最近的 pom.xml
          local root = vim.fs.root(bufnr, { ".git" })
            or vim.fs.root(bufnr, {
              "pom.xml",
              "build.gradle",
              "build.gradle.kts",
              "settings.gradle",
              "settings.gradle.kts",
            })
          if root then
            on_dir(root)
          end
        end,
        settings = {
          java = {
            configuration = {
              updateBuildConfiguration = "automatic",
            },
            maven = { downloadSources = true },
            implementationsCodeLens = { enabled = true },
            referencesCodeLens = { enabled = true },
          },
        },
      })

      -- 打开文件时默认展示行内类型提示（可用 <leader>ih 关闭）
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if not client then
            return
          end
          if client.server_capabilities.inlayHintProvider then
            vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
          end
          -- VSCode 风格的语义高亮：变量/函数/类型用 LSP 的 semantic tokens 上色，
          -- 补足 treesitter 只有语法高亮、没有语义区分的问题
          if client.server_capabilities.semanticTokensProvider then
            pcall(vim.lsp.semantic_tokens.enable, true, { bufnr = args.buf })
          end
        end,
      })
    end,
  },
}
