# Vim 9.2 配置

个人日常使用的 Vim 配置。它参考同仓库 Neovim 配置的操作习惯，但保留 Vim 的轻量和终端友好：不引入 LSP 全家桶，启动约 70 ms。

> 这份配置在 `vim-config` 分支；仓库 `main` 分支仍然是 Neovim 配置。

## 文件

- `vim/vimrc`：完整配置，使用 vim-plug 管理插件。
- 插件默认安装到 `~/.vim/plugged`。
- 主题：TokyoNight Storm，透明背景；状态栏 airline `night_owl`。
- 启动页：Startify 居中 boxed 字标，带最近文件、快捷入口和底部键位提示。
- 命令行：输入 `:` / `/` / `?` 时在屏幕中央显示一个 popup 预览框。
- 代码缩进线：indentLine。

## 安装

```bash
git clone --branch vim-config --single-branch \
  git@github.com:CavenF/neovim-settings.git ~/vim-settings

# 先确认自己有没有 ~/.vimrc；不要直接覆盖自己的配置
ln -sf ~/vim-settings/vim/vimrc ~/.vimrc

vim +PlugInstall
```

如果不用软链接，也可以把 `vim/vimrc` 复制到 `~/.vimrc`。安装完成后执行 `:PlugStatus` 检查插件状态。

## 依赖

| 依赖 | 用途 |
|---|---|
| Vim 9.2+ | 需要 `+terminal`、`+job`、`+clipboard_provider` |
| Git / curl | vim-plug 安装插件 |
| fzf、ripgrep | 文件查找、全文搜索 |
| Nerd Font | devicons、airline、NERDTree 图标 |
| wl-clipboard | Wayland 下的 `wl-copy` / `wl-paste` |
| fcitx5 | 可选，插入模式自动切输入法 |

本配置的剪贴板 provider 针对 Wayland 编写；在 X11 或其他环境里，删掉 `~/.vimrc` 中 `Wayland 剪贴板` 段，或改用 `xclip`。

## 常用键位

Leader 是空格。

| 键位 | 功能 |
|---|---|
| `jk` | 退出插入模式 |
| `<Space>w` / `<Space>q` | 保存 / 退出 |
| `Ctrl-h/j/k/l` | 在窗口间移动 |
| `<Space>e` / `<Space>E` | 打开 / 关闭 NERDTree |
| `Ctrl-p` / `Ctrl-f` / `Ctrl-b` | fzf 文件 / 全文搜索 / Buffer |
| `<Space>ff` / `<Space>fg` | 文件 / 全文搜索 |
| `<Space>y` / `<Space>p` | 系统剪贴板复制 / 粘贴 |
| `]c` / `[c` | 下一个 / 上一个 Git hunk |
| `<Space>tt` | 下方打开 12 行终端 |
| `<Space>ss` / `<Space>sl` | 保存 / 加载 Startify 会话 |

## 外观微调

| 想改什么 | 位置 |
|---|---|
| 缩进、搜索、折叠、剪贴板、键位 | `vim/vimrc` |
| 插件清单 | `vim/vimrc` 的 `call plug#begin` 段 |
| Startify 标题、最近文件、快捷入口 | `g:startify_*` |
| 居中命令框宽度 / 边框 / 高亮 | `s:CmdPopupShow()`、`hi PmenuBorder` |
| 缩进线字符 / 颜色 / 排除项 | `g:indentLine_*` |
| airline 主题 | `g:airline_theme` |
| TokyoNight 变体 | `g:tokyonight_style`（`storm` / `night`） |

## 限制

- Vim 9 没有内置 LSP；补全以 `omnifunc`、`auto-pairs`、fzf 为主。需要完整 LSP 时用 Neovim，或另装 coc/vim-lsp。
- Vim 9.2 没有 `winborder`，浮窗边框不能用 Neovim 的圆角配置。
- `vim-sleuth` 可能把 Markdown 识别为 4 空格；全局默认是 2 空格。
- 居中命令框是 popup 预览，不是替换原生命令行；底部原生 command line 仍会显示。Vim 没有提供完全隐藏原生 cmdline 的接口。
- 配置不含任何 API Key、账号、密码或本机私有凭据。

## License

MIT，见仓库根目录 [LICENSE](../LICENSE)。
