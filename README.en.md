# neovim-settings

A personal Neovim configuration based on [jievim](https://github.com/yvng-jie/jievim), tuned for **frontend development (React / Vue / uni-app) + Python**, with LSP and debugging support for Go, Java, Rust, and C/C++ as well.

This repository contains configuration and lock files only. **No API keys, tokens, passwords, or machine-specific credentials are committed**; optional online services are configured through environment variables.

## Highlights

- VSCode-like keybindings (`Ctrl+P`, `Ctrl+F`, `Ctrl+B`, `F2`, `F12`, `F5`).
- LSP via Mason + nvim-lspconfig for Lua, TypeScript/JavaScript, Vue, Python, CSS, HTML, Emmet, Markdown, JSON, Tailwind, clangd, gopls, rust-analyzer, and jdtls.
- Completion with nvim-cmp + LuaSnip, Telescope, oil.nvim, neo-tree, gitsigns, lazygit, diffview.
- Debugging with nvim-dap + dap-ui for JS/TS and Python.
- Format-on-save with conform.nvim (stylua / prettierd / ruff / black) and ESLint diagnostics.
- UI polish: TokyoNight Storm, lualine, bufferline, noice, dressing, indent-blankline, nvim-scrollbar, dashboard.
- Dashboard: 5 recent files (`[0]`–`[4]`), quick actions `f/g/r/n/e/c/h/p/q`, and a Vim Startify-style footer.
- Optional minuet-ai completion; only reads `DEEPSEEK_API_KEY` from the environment.

## Requirements

Neovim **0.11+** (developed on 0.13.0), Git, a Nerd Font, ripgrep, Node.js/Python for language tooling, and optionally lazygit.

## Install

```bash
mv ~/.config/nvim ~/.config/nvim.bak
git clone git@github.com:CavenF/neovim-settings.git ~/.config/nvim
nvim
```

Then run `:Lazy sync`, `:Mason`, and `:checkhealth`.

The detailed guide and the full keymap are in [GUIDE.md](./GUIDE.md) (Chinese). See [README.md](./README.md) for the complete Chinese documentation.

## Notes

Go, Java, and Rust commands in `lua/plugins/lsp.lua` point to the author's local paths:

- `~/JetBrainsProject/Go-Project/Go-Data/bin/gopls`
- `~/.local/share/jdtls/bin/jdtls-nvim`
- `~/.cargo/bin/rust-analyzer`

Adjust them for your machine, or replace them with commands available on `PATH`.

## License

MIT. See [LICENSE](./LICENSE). Plugin copyrights belong to their respective authors.
