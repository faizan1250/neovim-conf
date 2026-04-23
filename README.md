# Neovim Config

Personal Neovim setup extracted into a modular `lazy.nvim` layout so it can be cloned onto a fresh machine and used directly.

## Structure

```text
.
├── init.lua
├── lazy-lock.json
├── lua
│   ├── config
│   │   ├── autocmds.lua
│   │   ├── commands.lua
│   │   ├── helpers.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   ├── options.lua
│   │   └── theme.lua
│   └── plugins
│       ├── coding.lua
│       ├── debug.lua
│       ├── git.lua
│       ├── lang.lua
│       ├── lsp.lua
│       ├── navigation.lua
│       ├── terminal.lua
│       ├── test.lua
│       └── ui.lua
└── scripts
    └── install.sh
```

## Requirements

- `neovim` 0.10+ recommended
- `git`
- `ripgrep`
- `make`
- A Nerd Font such as `JetBrainsMono Nerd Font`

Optional but expected by parts of this config:

- `node` and `npm`
- `go` and `dlv`
- `stylua`
- `gofumpt`
- `goimports`
- `prettierd` or `prettier`

## Install On A New System

1. Clone this repo anywhere you want, for example:

```bash
git clone https://github.com/faizan1250/neovim-conf.git ~/projects/neovim-conf
cd ~/projects/neovim-conf
```

2. Link it into your Neovim config path:

```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

3. Start Neovim:

```bash
nvim
```

On first launch:

- `lazy.nvim` will install plugins automatically
- `mason.nvim` will install configured LSP servers
- `Treesitter` parsers will install as needed

## Updating

```bash
cd ~/projects/neovim-conf
git pull
nvim
```

Inside Neovim you can then run:

```vim
:Lazy sync
:Mason
:TSUpdate
```

## Notes

- `lazy-lock.json` is committed so plugin versions stay reproducible.
- The repo is designed to be symlinked into `~/.config/nvim`.
- WSL clipboard support is enabled automatically when Neovim detects WSL.
