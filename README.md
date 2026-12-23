# neovim-settings

个人日常使用的 Neovim 配置，基于 [jievim](https://github.com/yvng-jie/jievim) 改造，重点面向 **前端（React / Vue / uni-app）+ Python**，同时补齐 Go、Java、Rust、C/C++ 的 LSP 与调试能力。

仓库只包含配置和锁文件，**不含任何 API Key、账号、密码或本机私有凭据**。需要联网的服务统一通过环境变量注入。

> Vim 9.2 配置：见 [`vim/`](./vim/README.md)（`vim-config` 分支）。`main` 分支仍是 Neovim 配置。

## 特点

- **接近 VSCode 的操作习惯**：`Ctrl+P` 找文件、`Ctrl+F` 当前文件搜索、`Ctrl+B` 侧边栏、`F2` 重命名、`F12` 跳转定义、`F5` 调试。
- **完整 LSP**：Mason 管理 Lua、TS/JS、Vue、Python、CSS、HTML、Emmet、Markdown、JSON、Tailwind、clangd、gopls、rust-analyzer、jdtls。
- **补全与片段**：`nvim-cmp` + `LuaSnip` + `cmp-nvim-lsp` / `cmp-buffer` / `cmp-path` / `cmp-cmdline`。
- **搜索与文件浏览**：Telescope（文件、全文、Buffer、帮助），oil（像编辑文本一样编辑目录），neo-tree（固定侧栏）。
- **Git**：gitsigns 行内标记、lazygit、diffview。
- **调试**：nvim-dap + dap-ui，内置 JS/TS 与 Python 配置。
- **保存即格式化**：conform.nvim（stylua / prettierd / ruff / black），ESLint 通过 nvim-lint 显示。
- **界面润色**：TokyoNight Storm 透明主题、lualine、bufferline、noice 居中命令行、dressing 浮窗、indent-blankline 缩进线、nvim-scrollbar 滚动条、dashboard 启动页。
- **启动页**：dashboard-nvim doom 主题；最近文件 5 条（`[0]`–`[4]` 直达）、快捷入口 `f/g/r/n/e/c/h/p/q`、Vim Startify 风格 footer。
- **Markdown**：render-markdown.nvim 实时渲染，`<leader>mt` 切换源码/渲染。
- **可选 AI 补全**：minuet-ai，只有在设置 `DEEPSEEK_API_KEY` 后才启用；配置文件里只保存环境变量名。

## 环境要求

| 依赖 | 说明 |
|---|---|
| Neovim | **0.11+**，当前开发环境为 0.13.0 |
| Git | 克隆配置与 lazy.nvim 安装插件 |
| Nerd Font | 图标显示（推荐 JetBrainsMono Nerd Font） |
| ripgrep | Telescope 全文搜索 |
| Node.js / Python | JS/TS、Python 的 LSP 与调试适配器 |
| lazygit（可选） | `<leader>gg` 打开终端 Git GUI |

Go、Java、Rust、C/C++ 的 LSP 按需安装；没有对应工具链时，相关 server 不会启动或只会在打开对应文件时提示。

## 安装

```bash
# 1. 备份原配置
mv ~/.config/nvim ~/.config/nvim.bak

# 2. 克隆（二选一）
git clone git@github.com:CavenF/neovim-settings.git ~/.config/nvim
# 或者
git clone https://github.com/CavenF/neovim-settings.git ~/.config/nvim

# 3. 启动，lazy.nvim 会自动装插件
nvim
```

首次启动后建议执行：

```vim
:Lazy sync
:Mason
:checkhealth
```

`lazy-lock.json` 已锁定当前验证过的插件版本；想升级时执行 `:Lazy update`，确认无问题后再提交锁文件。

## 目录结构

```text
.
├── init.lua                 # 入口：options / keymaps / lazy
├── lazy-lock.json           # 插件版本锁
├── GUIDE.md                 # 详细使用手册（VSCode 对照、键位总表）
├── .disabled/               # 未启用的示例配置，不影响启动
└── lua/
    ├── config/
    │   ├── options.lua      # 编辑器选项、诊断、保存行为
    │   ├── keymaps.lua      # 基础键位
    │   ├── keymaps-extra.lua# 诊断跳转、inlay hints
    │   ├── keymaps-vscode.lua # VSCode 风格快捷键
    │   └── lazy.lua         # lazy.nvim 引导与插件导入
    └── plugins/             # 按功能拆分的插件配置
```

## 常用快捷键

Leader 是**空格**。完整键位见 [GUIDE.md](./GUIDE.md)。

| 快捷键 | 功能 |
|---|---|
| `jk`（插入模式） | 退出插入模式 |
| `<Space>w` / `<Space>q` | 保存 / 关闭当前 Buffer |
| `<Space>h` | 取消搜索高亮 |
| `Ctrl+P` / `Ctrl+F` / `Ctrl+B` | 找文件 / 当前文件搜索 / 侧边栏 |
| `<Space>e` / `<Space>E` | oil 文件目录 / neo-tree 侧栏 |
| `<Space>ff` / `fg` / `fb` | 找文件 / 全局搜索 / Buffer 列表 |
| `gd` / `K` / `gr` | 跳转定义 / hover 文档 / 查看引用 |
| `<Space>rn` / `<Space>ca` / `<F2>` | 重命名 / 代码操作 / 重命名符号 |
| `<Space>f` | 格式化当前文件 |
| `<Space>xx` / `xX` / `xs` | Problems 全部 / 当前文件 / 符号大纲 |
| `<Space>gg` | 打开 lazygit |
| `<Space>gp` / `gs` / `gr` / `gb` | 预览 / 暂存 / 撤销改动 / 行 blame |
| `<Space>tt` / `t1` / `t2` | 浮动终端 / 终端 1 / 终端 2 |
| `F5` / `F10` / `F11` / `F7` | 启动或继续 / 单步跳过 / 单步进入 / 单步跳出 |
| `<Space>mt` | Markdown 渲染 / 源码切换 |
| `<Tab>` / `<Space>zm` / `<Space>zr` | 折叠当前块 / 全部折叠 / 全部展开 |

## 语言与 LSP

Mason 会自动安装以下 server（首次启动需要网络）：

`lua_ls`、`ts_ls`、`vue_ls`、`vtsls`、`pyright`、`cssls`、`html`、`emmet_ls`、`marksman`、`jsonls`、`tailwindcss`；另外使用系统 `clangd`，以及本机的 `gopls`、`rust-analyzer`、`jdtls-nvim`。

其中 Go / Java / Rust 的命令路径在 `lua/plugins/lsp.lua` 里指向作者本机目录：

- `~/JetBrainsProject/Go-Project/Go-Data/bin/gopls`
- `~/.local/share/jdtls/bin/jdtls-nvim`
- `~/.cargo/bin/rust-analyzer`

换机器时把这三处改成自己的路径，或直接改成 PATH 中的命令名。

Vue 配置额外识别 `manifest.json` / `pages.json`，适配 uni-app 项目；Tailwind 只在存在 tailwind/postcss 配置或 `package.json` 依赖 tailwindcss 时启动。

## 自定义

| 想改什么 | 文件 |
|---|---|
| 缩进、行号、搜索、保存行为 | `lua/config/options.lua` |
| 基础键位 | `lua/config/keymaps.lua` |
| VSCode 风格键位 | `lua/config/keymaps-vscode.lua` |
| 插件增删与参数 | `lua/plugins/*.lua` |
| 插件版本 | `lazy-lock.json`（由 Lazy 维护） |
| 界面细节 | `lua/plugins/ui.lua`、`ui-polish.lua`、`noice.lua` |

不建议直接改 `lazy-lock.json`；用 `:Lazy update` 更新后提交即可。

## AI 补全（可选）

`lua/plugins/ai.lua` 使用 minuet-ai，默认不请求任何服务。需要时在 shell 里设置：

```fish
set -Ux DEEPSEEK_API_KEY sk-你的key
```

然后重开 Neovim。配置里只写变量名 `DEEPSEEK_API_KEY`，不会把 key 写进仓库。也可以把 `MINUET_ENDPOINT` / `MINUET_MODEL` 指向其他兼容 OpenAI FIM 的服务。

## 安全说明

- 本仓库不包含 `.env`、API Key、SSH Key、token 或账号密码。
- `.gitignore` 已排除 `.env*`、swap 文件、系统临时文件。
- 提交前仍建议自查：

```bash
rg -n -i 'api[_-]?key|token|secret|password|BEGIN .*PRIVATE KEY' .
```

## 致谢

- 初始结构来自 [jievim](https://github.com/yvng-jie/jievim)，在其基础上做了大量本地化改造。
- 所有插件归各自作者所有，见 `lazy-lock.json` 与各插件仓库。

## License

MIT，见 [LICENSE](./LICENSE)。
