# Neovim Configuration — Cyberpunk Edgerunners (Lucy) IDE

A modular, lockfile-pinned Neovim configuration built on `lazy.nvim`, tailored for **Go**, **Rust**, **C/C++/CMake**, **TypeScript/JavaScript/React**, **Lua**, **HTML/CSS/Tailwind**, and **JSON/YAML/TOML/Markdown**.

Styled with a high-contrast **Cyberpunk Edgerunners (Lucy)** HUD palette (`catppuccin-mocha` base + custom neon highlights and toggleable transparent/solid background), tested on **Neovim 0.12.2** with core `0.10+` compatibility and `vim.lsp.config` support on `0.11+`.

---

## Table of Contents

- [Highlights](#highlights)
- [Repository Structure](#repository-structure)
- [Requirements & Installation](#requirements--installation)
- [Core Configuration, Options, Commands & Autocmds](#core-configuration-options-commands--autocmds)
- [Plugin Stack (65 Pinned Plugins)](#plugin-stack-65-pinned-plugins)
- [LSP, Completion, Formatting, Debugging & Testing](#lsp-completion-formatting-debugging--testing)
- [Complete Keymaps Reference](#complete-keymaps-reference)
- [Health Check & Verification](#health-check--verification)

---

## Highlights

- **Multi-Language IDE Support**:
  - **Go**: `gopls` (with `gofumpt`, `staticcheck`, codelenses, inlay hints, analyses), `go.nvim`, `nvim-dap-go` (`dlv`), `neotest-golang`, `gofumpt` + `goimports`.
  - **Rust**: `rustaceanvim` (`rust-analyzer` with Clippy on save, proc-macro support, all-features indexing, inlay hints, hover/code actions, `codelldb` debuggables, `neotest` integration), `crates.nvim` (`Cargo.toml` LSP & completions), `taplo`, `rustfmt`.
  - **C / C++ / CMake**: `clangd` (background index, `clang-tidy`, `iwyu`, `utf-16` offset encoding), `clangd_extensions.nvim` (inlay hints, AST viewer, type hierarchy, memory usage, symbol info, cmp scoring), `cmake-tools.nvim`, standalone single-file build/run/debug fallback, `codelldb`, `neotest-gtest`, `clang-format`, `cmake_format`.
  - **TypeScript / JavaScript / Web**: `ts_ls`, `html`, `cssls`, `jsonls`, `tailwindcss`, `emmet_ls`, `nvim-ts-autotag`, JSX/TSX commentstring, `prettierd`/`prettier`, `nvim-dap-vscode-js` + `vscode-js-debug`, `neotest-vitest`.
  - **Lua / Config / Docs**: `lua_ls` + `neodev.nvim`, `stylua`, `taplo` (including `bun.lockb` and `bunfig.toml` as `toml`), `nvim-colorizer.lua`, `todo-comments.nvim`.
- **Cyberpunk Edgerunners (Lucy) Aesthetic**:
  - `catppuccin-mocha` base palette overridden with Sandevistan Cyan (`#00f0ff`), Razor Magenta (`#ff2e97`), Solar Yellow (`#ffe600` / `#f5e642`), Collar Crimson (`#ff3355`), Neon Mint (`#3dffb0`), and Lucy Hair Lilac (`#c4b5fd` / `#d8b4fe`).
  - Toggleable transparent wallpaper mode vs. solid obsidian (`#080a14`) mode via `<leader>ub` or `:ToggleBg` in [`lua/config/theme.lua`](lua/config/theme.lua).
  - Coordinated UI chrome across `lualine.nvim` (`lualine_space_theme()`), `bufferline.nvim`, `incline.nvim`, `noice.nvim`, `nvim-notify`, `dressing.nvim`, `which-key.nvim`, `zen-mode.nvim`, and an `alpha-nvim` dashboard showing binary availability for `rust-analyzer`, `gopls`, `typescript-language-server`, and `prettier`.
  - **WezTerm Integration**: Emits OSC 1337 `IN_NVIM` user variable (`MQ==` on enter/focus, `MA==` on leave/blur) for dynamic terminal background/blur switching.
- **Reproducible Setup**: All 65 plugins are pinned in [`lazy-lock.json`](lazy-lock.json), paired with symlink and toolchain bootstrap scripts in [`scripts/`](scripts).

---

## Repository Structure

All 22 tracked files in the repository:

```text
.
├── .gitignore                      # Ignores .codex, .DS_Store, and *.log
├── README.md                       # Setup, architecture, plugins, and keymaps guide
├── init.lua                        # Entry point loading config.{options,lazy,keymaps,commands,autocmds}
├── lazy-lock.json                  # Lockfile pinning all 65 lazy.nvim plugins
├── lua
│   ├── config
│   │   ├── autocmds.lua            # Colorscheme hook, yank HL, whitespace trim, terminal/ft maps, WezTerm OSC 1337
│   │   ├── commands.lua            # :FormatDisable[!], :FormatEnable, :DevToolsInstall, :ToggleBg
│   │   ├── helpers.lua             # Executable check, inlay hints, organize imports, neo-tree copy, C/C++ build/run/debug
│   │   ├── keymaps.lua             # Core editing, buffers, splits, resizing, diagnostics, clipboard, UI toggles
│   │   ├── lazy.lua                # lazy.nvim bootstrap and runtimepath plugin exclusions
│   │   ├── options.lua             # Leader keys, 0.10+ & WSL clipboard shims, editor/UI options
│   │   └── theme.lua               # Edgerunners (Lucy) palette, transparency toggle, Treesitter/HUD highlights, lualine theme
│   └── plugins
│       ├── coding.lua              # Treesitter, nvim-cmp, LuaSnip, conform.nvim, Comment, autopairs, neoscroll, colorizer, ibl, rainbow, todo
│       ├── debug.lua               # nvim-dap, dap-ui, virtual-text, dap-go, dap-vscode-js, vscode-js-debug, codelldb
│       ├── git.lua                 # gitsigns.nvim, neogit, diffview.nvim
│       ├── lang.lua                # go.nvim (+ guihua.lua), rustaceanvim, crates.nvim, clangd_extensions.nvim, cmake-tools.nvim
│       ├── lsp.lua                 # nvim-lspconfig, mason, mason-lspconfig, fidget, neodev, diagnostic config, 10 LSP servers
│       ├── navigation.lua          # neo-tree.nvim, telescope.nvim (+ fzf-native), trouble.nvim, persistence.nvim
│       ├── terminal.lua            # toggleterm.nvim (float, horizontal, vertical)
│       ├── test.lua                # neotest + golang, vitest, rustaceanvim, and gtest adapters
│       └── ui.lua                  # catppuccin, lualine, bufferline, devicons, notify, noice, dressing, which-key, incline, zen-mode, alpha
└── scripts
    ├── install-dev-tools.sh        # Installs/links Rust, Go, npm, CMake, and C/C++ CLI tools into ~/.local/bin
    └── install.sh                  # Symlinks repo to ${XDG_CONFIG_HOME:-$HOME/.config}/nvim with timestamped backup
```

---

## Requirements & Installation

### 1. Core Prerequisites

| Tool | Purpose | Notes |
| --- | --- | --- |
| **Neovim `0.11+`** (`0.10+` core) | Editor runtime | Tested on `v0.12.2`; uses `vim.lsp.config` / `vim.lsp.enable` on `0.11+` with `lspconfig` fallback |
| `git` | Plugin & repo management | Required by `lazy.nvim` |
| `make` | Native extensions | Required to build `telescope-fzf-native.nvim` |
| `curl`, `tar`, `unzip` | Archive extraction | Used by `mason.nvim` and `scripts/install-dev-tools.sh` |
| `ripgrep` (`rg`) | Fuzzy text search | Required by Telescope `live_grep` and `grep_string` |
| **Nerd Font** | Icons & glyphs | e.g., `JetBrainsMono Nerd Font` (`vim.g.have_nerd_font = true`) |
| **C/C++ Compiler** (`gcc` / `clang` / `g++`) | Treesitter & single-file C/C++ | Required for Treesitter parsers and `helpers.cpp_*` compilation |
| `node` & `npm` | JS debug adapter & CLI tools | Required to build `vscode-js-debug` and install npm language/format tools |
| `tree-sitter-cli` | Treesitter parser builds | Installed globally via `npm` by `install-dev-tools.sh` |

### 2. Language, Formatter & Debugger Tools

Expected by [`scripts/install-dev-tools.sh`](scripts/install-dev-tools.sh), [`lua/plugins/lsp.lua`](lua/plugins/lsp.lua), [`lua/plugins/coding.lua`](lua/plugins/coding.lua), [`lua/plugins/debug.lua`](lua/plugins/debug.lua), [`lua/plugins/lang.lua`](lua/plugins/lang.lua), and [`lua/plugins/test.lua`](lua/plugins/test.lua):

- **Rust**: `rustup`, `rustc`, `cargo`, `rust-analyzer`, `rust-src`, `clippy`, `rustfmt`
- **Go**: `go`, `gopls`, `gofumpt`, `goimports`, `dlv`
- **TypeScript / JavaScript / Web**: `typescript` (`tsc`), `typescript-language-server`, `prettier`, `@fsouza/prettierd` (`prettierd`), plus Mason-managed `html`, `cssls`, `jsonls`, `tailwindcss`, `emmet_ls`
- **C / C++ / CMake**: `clangd`, `clang-format`, `cmake`, `ctest`, `codelldb` (plus `cmake_format` for CMake formatting in `conform.nvim`)
- **Lua / TOML**: `lua_ls`, `stylua`, `taplo`

> [!NOTE]
> `scripts/install-dev-tools.sh` installs tools into `~/.local/bin` (and CMake `3.30.5` x86_64 Linux into `~/.local/opt/cmake` if `cmake` is absent), runs `rustup component add rust-analyzer rust-src clippy rustfmt` when `rustup` is available, and symlinks Mason's `clangd` and `codelldb` into `~/.local/bin` if present. Ensure `~/.local/bin` is on your `PATH`. Tools not covered by `install-dev-tools.sh` (such as `stylua`, `cmake_format`, or `codelldb` before first Mason install) can be installed via `:Mason` or your system package manager.

### 3. Step-by-Step Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/faizan1250/neovim-conf.git ~/repos/neovim-conf
   cd ~/repos/neovim-conf
   ```

2. **Symlink into Neovim's config directory**:
   ```bash
   chmod +x scripts/install.sh
   ./scripts/install.sh
   ```
   This links the repo to `${XDG_CONFIG_HOME:-$HOME/.config}/nvim` and backs up any existing config to `${TARGET_DIR}.backup.<YYYYMMDD_HHMMSS>`.

3. **Launch Neovim to install plugins and LSPs**:
   ```bash
   nvim
   ```
   On first startup:
   - `lazy.nvim` clones itself if missing and installs all **65** pinned plugins from `lazy-lock.json`.
   - `mason-lspconfig` installs the **10** configured LSP servers (`clangd`, `gopls`, `lua_ls`, `ts_ls`, `html`, `cssls`, `jsonls`, `tailwindcss`, `emmet_ls`, `taplo`).
   - `nvim-treesitter` installs the configured language parsers.
   - Optionally install `codelldb` / formatters in `:Mason` (e.g. `:MasonInstall codelldb stylua`).

4. **Install / link external dev tools**:
   Run from shell:
   ```bash
   chmod +x scripts/install-dev-tools.sh
   ./scripts/install-dev-tools.sh
   ```
   Or directly inside Neovim:
   ```vim
   :DevToolsInstall
   ```

### 4. Updating

```bash
cd ~/repos/neovim-conf
git pull
nvim
```

Inside Neovim:

```vim
:Lazy sync
:Mason
:TSUpdate
```

---

## Core Configuration, Options, Commands & Autocmds

### Leader & Core Defaults ([`lua/config/options.lua`](lua/config/options.lua), [`lua/config/lazy.lua`](lua/config/lazy.lua))

- **Leader / Localleader**: `<Space>` (`" "`)
- **Indentation**:
  - Default: `expandtab = false`, `tabstop = 4`, `shiftwidth = 4`, `softtabstop = 4`, `smartindent = true`, `breakindent = true`
  - **Rust** & **C/C++/ObjC/ObjC++** overrides (`autocmds.lua`): `expandtab = true`, 4-space tab/shift/softtab, `commentstring = "// %s"`
  - **JSX / TSX** (`autocmds.lua`): `commentstring = "{/* %s */}"`
- **UI & Window Behavior**:
  - `number = true`, `relativenumber = true`, `numberwidth = 4`, `signcolumn = "yes"`, `cursorline = true`
  - `laststatus = 3` (global statusline), `cmdheight = 0`, `showmode = false`, `showtabline = 2`
  - `pumheight = 12`, `pumblend = 10`, `winblend = 10`, `conceallevel = 2`, `termguicolors = true`
  - `splitbelow = true`, `splitright = true`, `splitkeep = "screen"`, `scrolloff = 8`, `sidescrolloff = 8`
  - `smoothscroll = true` and `winborder = "rounded"` enabled on Neovim `0.10+`
  - Treesitter expression folding (`foldmethod = "expr"`, `foldexpr = "v:lua.vim.treesitter.foldexpr()"`, `foldcolumn = "1"`, `foldlevel = 99`, `foldlevelstart = 99`)
- **Files, Search & Clipboard**:
  - `undofile = true`, `swapfile = false`, `backup = false`, `writebackup = false`, `confirm = true`
  - `ignorecase = true`, `smartcase = true`, `inccommand = "split"`, `incsearch = true`, `hlsearch = true`
  - `clipboard = "unnamedplus"`, with automatic WSL clipboard integration via `clip.exe` and `powershell.exe` when `vim.fn.has("wsl") == 1`
  - `vim.tbl_flatten` compatibility shim using `vim.iter` when available
  - Built-in `netrw` disabled (`loaded_netrw = 1`, `loaded_netrwPlugin = 1`), alongside `lazy.nvim` disabled rtp plugins (`gzip`, `matchit`, `matchparen`, `netrwPlugin`, `tarPlugin`, `tohtml`, `tutor`, `zipPlugin`).

### Custom User Commands ([`lua/config/commands.lua`](lua/config/commands.lua))

| Command | Description |
| --- | --- |
| `:FormatDisable` | Disables `conform.nvim` format-on-save globally (`vim.g.disable_autoformat = true`) |
| `:FormatDisable!` | Disables `conform.nvim` format-on-save for the current buffer only (`vim.b.disable_autoformat = true`) |
| `:FormatEnable` | Re-enables both buffer-local and global autoformatting |
| `:DevToolsInstall` | Opens a 14-row bottom split running `bash <config>/scripts/install-dev-tools.sh` |
| `:ToggleBg` | Toggles between transparent (Lucy artwork) and solid obsidian (`#080a14`) background |

### Key Autocmds ([`lua/config/autocmds.lua`](lua/config/autocmds.lua))

- **`space-colors` (`ColorScheme`)**: Re-applies `theme.apply_space_highlights()` whenever a colorscheme loads.
- **`highlight-yank` (`TextYankPost`)**: Briefly highlights yanked text (`timeout = 180` ms).
- **`trim-whitespace` (`BufWritePre`)**: Strips trailing whitespace on modifiable, non-binary buffers, skipping `diff` and `markdown`.
- **`last-loc` (`BufReadPost`)**: Restores the cursor to the last exit mark (`"`) if within buffer line bounds.
- **`close-with-q` (`FileType`)**: Sets `buflisted = false` and binds `q` to `<cmd>close<cr>` in `qf`, `help`, `man`, `lspinfo`, `checkhealth`, `notify`, `lazy`, and `Mason`.
- **`terminal-behavior` (`TermOpen`)**: Hides line numbers locally and applies terminal navigation mappings (`helpers.set_terminal_keymaps()`).
- **`go-maps`, `web-maps`, `rust-buffer-settings`, `cpp-buffer-settings`**: Applies filetype indentation, commentstrings, and Go / C / C++ buffer-local shortcuts.
- **`bun-files` (`BufRead`, `BufNewFile`)**: Sets `filetype = "toml"` for `bun.lockb` and `bunfig.toml`.
- **`wezterm-nvim-status` (`VimEnter`, `FocusGained`, `VimLeavePre`, `FocusLost`)**: Sends OSC 1337 `SetUserVar=IN_NVIM` (`MQ==` active, `MA==` inactive) to WezTerm.

---

## Plugin Stack (65 Pinned Plugins)

All 65 plugins recorded in [`lazy-lock.json`](lazy-lock.json), organized by module:

### Plugin Manager

| Plugin | Repository | Role |
| --- | --- | --- |
| `lazy.nvim` | `folke/lazy.nvim` | Plugin manager & lockfile runtime ([`lua/config/lazy.lua`](lua/config/lazy.lua)) |

### Core & UI ([`lua/plugins/ui.lua`](lua/plugins/ui.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `catppuccin` | `catppuccin/nvim` | Base `mocha` colorscheme with Cyberpunk Edgerunners overrides |
| `lualine.nvim` | `nvim-lualine/lualine.nvim` | Global statusline with custom `lualine_space_theme()`, macro REC, and active LSP |
| `bufferline.nvim` | `akinsho/bufferline.nvim` | Ordinal slanted buffer tabs with LSP diagnostics & Neo-tree offset |
| `nvim-web-devicons` | `nvim-tree/nvim-web-devicons` | Filetype icons across UI components |
| `nvim-notify` | `rcarriga/nvim-notify` | Compact fade/slide notification manager (`vim.notify`) |
| `noice.nvim` | `folke/noice.nvim` | Floating cmdline palette, bottom search, and LSP markdown doc borders |
| `nui.nvim` | `MunifTanjim/nui.nvim` | UI component library (shared by `noice.nvim` & `neo-tree.nvim`) |
| `dressing.nvim` | `stevearc/dressing.nvim` | Rounded `vim.ui.input` & Telescope-backed `vim.ui.select` |
| `which-key.nvim` | `folke/which-key.nvim` | Modern rounded keybind popup with 12 `<leader>` group labels |
| `incline.nvim` | `b0o/incline.nvim` | Floating top-right filename & modified indicator pills per window |
| `zen-mode.nvim` | `folke/zen-mode.nvim` | Distraction-free 110-column centered view (`<leader>uz`) |
| `alpha-nvim` | `goolord/alpha-nvim` | Edgerunners / Lucy Netrunner start dashboard with tool availability footer |

### Navigation & Sessions ([`lua/plugins/navigation.lua`](lua/plugins/navigation.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `neo-tree.nvim` | `nvim-neo-tree/neo-tree.nvim` | File/buffer/git-status explorer (`v3.x`) with `libuv` watcher & path copy |
| `telescope.nvim` | `nvim-telescope/telescope.nvim` | Horizontal fuzzy finder for files, grep, LSP symbols, diagnostics, and git |
| `telescope-fzf-native.nvim` | `nvim-telescope/telescope-fzf-native.nvim` | Native C FZF sorter compiled via `make` |
| `plenary.nvim` | `nvim-lua/plenary.nvim` | Shared Lua utility library (`neo-tree`, `telescope`, `neogit`, `neotest`, `cmake-tools`, `todo-comments`) |
| `trouble.nvim` | `folke/trouble.nvim` | Diagnostics, quickfix, location list, and document symbols drawer |
| `persistence.nvim` | `folke/persistence.nvim` | Automatic workspace session saving & restoration |

### Coding, Completion, Formatting & Treesitter ([`lua/plugins/coding.lua`](lua/plugins/coding.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `nvim-treesitter` | `nvim-treesitter/nvim-treesitter` | Syntax highlighting, indentation, folding, incremental selection (27 parsers) |
| `nvim-ts-autotag` | `windwp/nvim-ts-autotag` | Auto-close and auto-rename HTML/XML/JSX/TSX tags |
| `nvim-cmp` | `hrsh7th/nvim-cmp` | Autocompletion engine with ghost text, `clangd` scoring, and filetype tuning |
| `cmp-nvim-lsp` | `hrsh7th/cmp-nvim-lsp` | LSP completion source and client capabilities |
| `cmp-buffer` | `hrsh7th/cmp-buffer` | Buffer word completion source |
| `cmp-path` | `hrsh7th/cmp-path` | Filesystem path completion source |
| `cmp-nvim-lsp-signature-help` | `hrsh7th/cmp-nvim-lsp-signature-help` | Function parameter signature completion source |
| `LuaSnip` | `L3MON4D3/LuaSnip` | Snippet engine |
| `cmp_luasnip` | `saadparwaiz1/cmp_luasnip` | `nvim-cmp` adapter for `LuaSnip` |
| `friendly-snippets` | `rafamadriz/friendly-snippets` | VSCode-style community snippet collection |
| `lspkind.nvim` | `onsails/lspkind.nvim` | Pictograms and `[LSP]`/`[Snip]`/`[Crate]` source tags in `nvim-cmp` |
| `conform.nvim` | `stevearc/conform.nvim` | Formatter runner with `format_on_save` and toggleable autoformat |
| `Comment.nvim` | `numToStr/Comment.nvim` | Line and block comment toggling (`gcc`, `gbc`, etc.) |
| `nvim-autopairs` | `windwp/nvim-autopairs` | Treesitter-aware automatic bracket/quote pairing |
| `neoscroll.nvim` | `karb94/neoscroll.nvim` | Quadratic smooth scrolling for `<C-u/d/b/f>` and `zt`/`zz`/`zb` |
| `nvim-colorizer.lua` | `norcalli/nvim-colorizer.lua` | Inline hex, RGB, and CSS named color previews |
| `indent-blankline.nvim` | `lukas-reineke/indent-blankline.nvim` | Indent guides (`│`) and active scope highlight (`ibl`) |
| `rainbow-delimiters.nvim` | `HiPhish/rainbow-delimiters.nvim` | Treesitter-powered rainbow parentheses/braces |
| `todo-comments.nvim` | `folke/todo-comments.nvim` | Highlighted `TODO`/`FIXME`/`NOTE` comments + Telescope & jump integration |

### LSP & Tooling ([`lua/plugins/lsp.lua`](lua/plugins/lsp.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `nvim-lspconfig` | `neovim/nvim-lspconfig` | Server configurations and fallback setup |
| `mason.nvim` | `williamboman/mason.nvim` | Portable package manager for LSPs, DAPs, and formatters |
| `mason-lspconfig.nvim` | `williamboman/mason-lspconfig.nvim` | Auto-installs the 10 configured LSP servers |
| `fidget.nvim` | `j-hui/fidget.nvim` | Non-intrusive LSP progress and notification UI |
| `neodev.nvim` | `folke/neodev.nvim` | Neovim Lua API type definitions and completion for `lua_ls` |

### Language Packs ([`lua/plugins/lang.lua`](lua/plugins/lang.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `go.nvim` | `ray-x/go.nvim` | Go utilities (`GoIfErr`, `GoTestFunc`, `GoTestFile`, `GoAlt`, Trouble integration) |
| `guihua.lua` | `ray-x/guihua.lua` | Floating UI helper dependency for `go.nvim` |
| `rustaceanvim` | `mrcjkb/rustaceanvim` | Complete Rust IDE (`rust-analyzer`, Clippy, inlay hints, `codelldb` DAP, `neotest`) |
| `crates.nvim` | `saecki/crates.nvim` | `Cargo.toml` dependency version badges, actions, and `nvim-cmp` source |
| `clangd_extensions.nvim` | `p00f/clangd_extensions.nvim` | Inlay hints, AST viewer, type hierarchy, memory usage, symbol info, cmp scores |
| `cmake-tools.nvim` | `Civitasv/cmake-tools.nvim` | CMake configure, build, run, debug, target/variant selection, `compile_commands.json` |

### Git ([`lua/plugins/git.lua`](lua/plugins/git.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `gitsigns.nvim` | `lewis6991/gitsigns.nvim` | Gutter diff signs, word diff, inline blame (`400ms`), and hunk actions |
| `neogit` | `NeogitOrg/neogit` | Magit-style Git interface integrated with `diffview` and `telescope` |
| `diffview.nvim` | `sindrets/diffview.nvim` | Side-by-side diff and file history viewer |

### Debugging ([`lua/plugins/debug.lua`](lua/plugins/debug.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `nvim-dap` | `mfussenegger/nvim-dap` | Debug Adapter Protocol client (`dlv`, `codelldb`, `pwa-*`) |
| `nvim-dap-ui` | `rcarriga/nvim-dap-ui` | Auto-opening debugger panes (scopes, breakpoints, stacks, watches, REPL, console) |
| `nvim-nio` | `nvim-neotest/nvim-nio` | Async IO dependency for `nvim-dap-ui` |
| `nvim-dap-virtual-text` | `theHamsta/nvim-dap-virtual-text` | Inline variable value annotations while debugging |
| `nvim-dap-go` | `leoluz/nvim-dap-go` | Delve (`dlv`) adapter and `<leader>dt` Go test debugging |
| `nvim-dap-vscode-js` | `mxsdev/nvim-dap-vscode-js` | `nvim-dap` bridge for JS/TS adapters |
| `vscode-js-debug` | `microsoft/vscode-js-debug` | Node & Chrome debugger (`npm install --ignore-scripts --legacy-peer-deps`) |

### Testing ([`lua/plugins/test.lua`](lua/plugins/test.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `neotest` | `nvim-neotest/neotest` | Async test runner framework with summary, watch, and DAP integration |
| `FixCursorHold.nvim` | `antoinemadec/FixCursorHold.nvim` | CursorHold event fix for `neotest` |
| `neotest-golang` | `fredrikaverpil/neotest-golang` | Go test adapter (`-v -race -count=1`, `dap_go_enabled = true`) |
| `neotest-vitest` | `marilari88/neotest-vitest` | Vitest adapter (skips `node_modules`) |
| `neotest-gtest` | `alfaix/neotest-gtest` | Google Test adapter for C++ |

### Terminal ([`lua/plugins/terminal.lua`](lua/plugins/terminal.lua))

| Plugin | Repository | Role |
| --- | --- | --- |
| `toggleterm.nvim` | `akinsho/toggleterm.nvim` | Persistent floating, horizontal (`16` rows), and vertical (`42%` width) terminals |

---

## LSP, Completion, Formatting, Debugging & Testing

### LSP Servers

10 servers are declared in `mason-lspconfig` `ensure_installed` ([`lua/plugins/lsp.lua`](lua/plugins/lsp.lua)) and registered via `vim.lsp.config` + `vim.lsp.enable` on Neovim `0.11+` (falling back to `lspconfig[server].setup` on `0.10`), plus `rust-analyzer` via `rustaceanvim` and `crates.nvim` for `Cargo.toml`:

| Server | Source | Key Configuration Highlights |
| --- | --- | --- |
| `clangd` | Mason | `--background-index`, `--clang-tidy`, `--header-insertion=iwyu`, `--completion-style=detailed`, `--function-arg-placeholders`, `--fallback-style=llvm`, `utf-16` offset encoding |
| `gopls` | Mason | `gofumpt = true`, `staticcheck = true`, `completeUnimported = true`, `usePlaceholders = true`, full inlay hints, codelenses (`generate`, `run_govulncheck`, `test`, `tidy`, `upgrade_dependency`, `vendor`), analyses |
| `lua_ls` | Mason | `LuaJIT` runtime, `vim` global, Neovim runtime library, `callSnippet = "Replace"`, inlay hints enabled, telemetry disabled |
| `ts_ls` | Mason | `single_file_support = false`, auto-update imports on file move, `completeFunctionCalls = true`, full TS & JS inlay hints |
| `html` | Mason | `html`/`htm`, embedded `css` & `javascript`, `provideFormatter = true` |
| `cssls` | Mason | Default CSS/SCSS/LESS language server |
| `jsonls` | Mason | Default JSON/JSONC language server |
| `tailwindcss` | Mason | Rooted on Tailwind/PostCSS config, `package.json`, or `.git` |
| `emmet_ls` | Mason | HTML, CSS/SCSS/SASS/LESS, JSX/TSX with `bem.enabled = true` |
| `taplo` | Mason | TOML language server (also triggered for `bun.lockb` and `bunfig.toml`) |
| `rust-analyzer` | `rustaceanvim` (`rustup`) | `cargo.allFeatures = true`, `buildScripts.enable = true`, `checkOnSave` with `clippy --no-deps`, `procMacro.enable = true`, experimental diagnostics, type/chaining/closure/lifetime/parameter/reborrow inlay hints |
| `crates.nvim` | Plugin LSP | In-process `Cargo.toml` hover, actions, and `nvim-cmp` completions |

Shared `on_attach` behavior: automatically enables `vim.lsp.inlay_hint` when supported by the server, refreshes `codelens` on `BufEnter`/`CursorHold`/`InsertLeave`, and sets `CursorHold`/`CursorMoved` document highlight autocmds. Diagnostics use rounded floats with `source = "always"`, `severity_sort = true`, and `E`/`W`/`H`/`I` gutter signs.

### Completion (`nvim-cmp` in [`lua/plugins/coding.lua`](lua/plugins/coding.lua))

- **Selection Safety**: `PreselectMode.None` with `completeopt = "menu,menuone,noinsert,noselect"`; `<CR>` uses `select = false` so pressing Enter inserts a newline unless you explicitly select an item.
- **Sources & Priorities**:
  - Default: `nvim_lsp` (1000), `nvim_lsp_signature_help` (900), `luasnip` (300), `path` (250), `buffer` (200)
  - Go (`go`, `gomod`, `gowork`, `gosum`): boosts `luasnip` to priority `800` and sets `keyword_length` (`3` for `path`, `4` for `buffer`)
  - TOML (`toml`): `crates` (1000), `nvim_lsp` (900), `luasnip` (750), `path` (500), `buffer` (250)
- **Sorting & Display**: Integrates `clangd_extensions.cmp_scores` ahead of `cmp.config.compare.score`, renders `lspkind` `symbol_text` icons with `[LSP]`, `[Snip]`, `[Path]`, `[Buf]`, `[Sig]`, and `[Crate]` labels, and enables `experimental.ghost_text = true`.

### Formatting (`conform.nvim` in [`lua/plugins/coding.lua`](lua/plugins/coding.lua))

Format on save is active by default (`timeout_ms = 1500`, `lsp_fallback = true`) unless toggled off via `<leader>uF` or `:FormatDisable[!]`.

| Filetypes | Formatters | Notes |
| --- | --- | --- |
| `go` | `gofumpt`, `goimports` | Runs sequentially |
| `lua` | `stylua` | — |
| `rust` | `rustfmt` | `lsp_fallback = "fallback"` |
| `c`, `cpp` | `clang-format` | `lsp_fallback = "fallback"` |
| `cmake` | `cmake_format` | `lsp_fallback = "fallback"` |
| `toml` | `taplo` | — |
| `javascript`, `typescript`, `javascriptreact`, `typescriptreact`, `json`, `jsonc`, `html`, `css`, `scss`, `markdown`, `yaml` | `prettierd`, `prettier` | `stop_after_first = true` |

### Debugging (`nvim-dap` in [`lua/plugins/debug.lua`](lua/plugins/debug.lua) & [`lua/plugins/lang.lua`](lua/plugins/lang.lua))

- **Go**: `nvim-dap-go` configured with `dlv` (`<leader>dt` for nearest test, `<F5>`/`<leader>dc` for launch).
- **C / C++ / Rust**: `codelldb` resolved from Mason (`codelldb/extension/adapter/codelldb`) with `PATH` fallback. Supports interactive launch/attach in `c`/`cpp`, CMake targets (`<leader>Cd` / `:CMakeDebug`), standalone single-file C/C++ debug compilation (`helpers.cpp_debug`), and Rust debuggables via `rustaceanvim` (`<leader>rd`).
- **JS / TS / React**: `nvim-dap-vscode-js` + `vscode-js-debug` (`pwa-node` launch/attach, `pwa-chrome` at `http://localhost:3000`) when `vsDebugServer.js` is built.
- **DAP UI**: Opens automatically on session initialization and closes on termination/exit, displaying scopes/breakpoints/stacks/watches on the left (`44` cols) and REPL/console at the bottom (`25%`).

### Testing (`neotest` in [`lua/plugins/test.lua`](lua/plugins/test.lua))

Configured adapters:
- `neotest-golang` (`go_test_args = { "-v", "-race", "-count=1" }`, `dap_go_enabled = true`)
- `neotest-vitest` (filters out `node_modules`)
- `rustaceanvim.neotest` (when loaded)
- `neotest-gtest` (when loaded)

---

## Complete Keymaps Reference

`<leader>` is `<Space>`.

### General, File & Buffer Management

| Mode | Keymap | Action | Source |
| --- | --- | --- | --- |
| `n` | `<Esc>` | Clear search highlight | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n`, `i`, `v` | `<C-s>` | Save current file | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>ww` | Save all buffers (`:wa`) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>qq` | Quit all (`:qa`) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<S-h>` / `<S-l>` | Previous / Next buffer (`BufferLineCyclePrev` / `Next`) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>bd` / `<leader>bD` | Delete buffer / Force delete buffer | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>bp` | Pin / Unpin buffer | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>bo` | Delete other buffers | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n`, `v` | `<leader>y` | Yank to system clipboard (`"+y`) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n`, `v` | `<leader>p` / `<leader>P` | Paste after / before from system clipboard (`"+p` / `"+P`) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n`, `v` | `<leader>d` | Delete to void register (`"_d`) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>ur` | Reload `nvim-treesitter` | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>ub` | Toggle transparent / solid obsidian background | [`keymaps.lua`](lua/config/keymaps.lua) |

### Windows, Splits, Scrolling, Line Moving & Treesitter Selection

| Mode | Keymap | Action | Source |
| --- | --- | --- | --- |
| `n` | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move to Left / Down / Up / Right split | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>sv` / `<leader>sh` | Split Vertical / Split Horizontal | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<leader>se` / `<leader>sx` | Equalize splits / Close split | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<C-Up>` / `<C-Down>` | Increase / Decrease split height (`2` rows) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n` | `<C-Left>` / `<C-Right>` | Decrease / Increase split width (`3` cols) | [`keymaps.lua`](lua/config/keymaps.lua) |
| `v` | `<` / `>` | Indent left / right and reselect | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n`, `i`, `v` | `<A-j>` / `<A-k>` | Move current line or selection down / up | [`keymaps.lua`](lua/config/keymaps.lua) |
| `n`, `v` | `<C-u>`, `<C-d>`, `<C-b>`, `<C-f>`, `zt`, `zz`, `zb` | Smooth quadratic scrolling (`neoscroll.nvim`) | [`coding.lua`](lua/plugins/coding.lua) |
| `n`, `x` | `gnn` / `grn` / `grc` / `grm` | Treesitter init / increment node / increment scope / decrement node | [`coding.lua`](lua/plugins/coding.lua) |
| `n` | `]t` / `[t` | Next / Previous TODO comment | [`coding.lua`](lua/plugins/coding.lua) |

### File Explorer (`neo-tree`), Telescope, Trouble, Sessions & Zen Mode

| Context / Mode | Keymap | Action | Source |
| --- | --- | --- | --- |
| Global (`n`) | `<leader>e` | Toggle Neo-tree filesystem left | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>o` | Focus Neo-tree filesystem left | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>ge` | Toggle Neo-tree Git status float | [`navigation.lua`](lua/plugins/navigation.lua) |
| Neo-tree buffer (`n`) | `l` / `h` / `Y` | Open node / Close node / Copy full path to `+` & `"` registers (`<Space>` disabled) | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader><leader>` / `<leader>ff` | Telescope Find Files (includes hidden) | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fg` | Telescope Live Grep (includes hidden, ignores `.git`) | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fw` | Telescope Find Word under cursor (`grep_string`) | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fb` | Telescope Open Buffers | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fh` | Telescope Help Tags | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fr` | Telescope Recent Files (`oldfiles`) | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fc` | Telescope Commands | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fk` | Telescope Keymaps | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fs` / `<leader>fS` | Telescope LSP Document / Workspace Symbols | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>fd` / `<leader>fD` | Telescope Buffer / Workspace Diagnostics | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>gc` / `<leader>gs` | Telescope Git Commits* / Git Status | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>ft` | Telescope TODO Comments (`TodoTelescope`) | [`coding.lua`](lua/plugins/coding.lua) |
| Telescope prompt (`i`) | `<C-j>` / `<C-k>` / `<C-q>` | Next item / Previous item / Send to Quickfix & open | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>xx` / `<leader>xd` | Trouble Workspace / Buffer Diagnostics | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>xq` / `<leader>xl` / `<leader>xs` | Trouble Quickfix / Loclist / Symbols | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>qs` / `<leader>qS` / `<leader>ql` | Persistence Restore / Select / Restore Last Session | [`navigation.lua`](lua/plugins/navigation.lua) |
| Global (`n`) | `<leader>uz` | Toggle Zen Mode | [`ui.lua`](lua/plugins/ui.lua) |

> \*See [Git Keymap Overlap Notes](#git) regarding `<leader>gc` and `<leader>gp`.

### LSP, Completion & Formatting

| Context / Mode | Keymap | Action | Source |
| --- | --- | --- | --- |
| Global (`n`) | `[d` / `]d` | Previous / Next diagnostic | [`keymaps.lua`](lua/config/keymaps.lua) |
| Global (`n`) | `<leader>q` | Send diagnostics to location list | [`keymaps.lua`](lua/config/keymaps.lua) |
| Global (`n`) | `<leader>cd` | Open line diagnostics float (overridden in `Cargo.toml` by `crates.nvim`) | [`keymaps.lua`](lua/config/keymaps.lua) |
| LSP attached (`n`) | `gd` / `gr` / `gI` / `gD` / `<leader>D` | Definition / Telescope References / Implementation / Declaration / Type Definition | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`n`) | `K` / `gK` | Hover (Rust Hover Actions in `.rs`) / Signature Help | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`i`) | `<C-k>` | Signature Help | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`n`) | `<leader>rn` | Rename symbol | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`n`, `v`) | `<leader>ca` | Code Action (`RustLsp("codeAction")` in `.rs`) | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`n`) | `<leader>cl` / `<leader>cL` | Run CodeLens / Refresh CodeLens | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`n`) | `<leader>ci` | Organize Imports (`source.organizeImports`) | [`lsp.lua`](lua/plugins/lsp.lua) |
| LSP attached (`n`) | `<leader>cf` | Format buffer via `conform.nvim` (overridden in `Cargo.toml` by `crates.nvim`) | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`n`) | `<leader>ch` | Toggle Inlay Hints (overridden in `Cargo.toml` by `crates.nvim`) | [`lsp.lua`](lua/plugins/lsp.lua), [`lang.lua`](lua/plugins/lang.lua) |
| LSP attached (`n`) | `<leader>wa` / `<leader>wr` / `<leader>wl` | Add / Remove / List workspace folders | [`lsp.lua`](lua/plugins/lsp.lua) |
| Global (`n`) | `<leader>f` | Format buffer via `conform.nvim` | [`coding.lua`](lua/plugins/coding.lua) |
| Global (`n`) | `<leader>uF` | Toggle global autoformat on save | [`coding.lua`](lua/plugins/coding.lua) |
| `nvim-cmp` (`i`) | `<C-n>` / `<C-p>` | Next / Previous completion item | [`coding.lua`](lua/plugins/coding.lua) |
| `nvim-cmp` (`i`) | `<C-b>` / `<C-f>` | Scroll completion docs up / down (`4` lines) | [`coding.lua`](lua/plugins/coding.lua) |
| `nvim-cmp` (`i`) | `<C-j>` / `<C-Space>` / `<C-@>` | Manually trigger completion menu | [`coding.lua`](lua/plugins/coding.lua) |
| `nvim-cmp` (`i`) | `<C-e>` / `<CR>` | Abort menu / Confirm only explicitly selected item (`select = false`) | [`coding.lua`](lua/plugins/coding.lua) |
| `nvim-cmp` (`i`, `s`) | `<Tab>` / `<S-Tab>` | Expand/jump `LuaSnip`, cycle items, or trigger completion | [`coding.lua`](lua/plugins/coding.lua) |

### Git

| Context / Mode | Keymap | Action | Source |
| --- | --- | --- | --- |
| Buffer (`n`, `gitsigns`) | `]h` / `[h` | Next / Previous Git hunk | [`git.lua`](lua/plugins/git.lua) |
| Buffer (`n`, `gitsigns`) | `<leader>gp` | Preview Git hunk (buffer-local override of global Neogit Pull) | [`git.lua`](lua/plugins/git.lua) |
| Buffer (`n`, `gitsigns`) | `<leader>gr` / `<leader>gb` | Reset hunk / Blame line | [`git.lua`](lua/plugins/git.lua) |
| Buffer (`n`, `gitsigns`) | `<leader>gS` / `<leader>gu` / `<leader>gD` | Stage hunk / Undo stage hunk / `diffthis` | [`git.lua`](lua/plugins/git.lua) |
| Global (`n`, `neogit`) | `<C-g>` / `<leader>gg` | Open Neogit dashboard (`tab`) | [`git.lua`](lua/plugins/git.lua) |
| Global (`n`, `neogit`) | `<leader>gc` | Neogit Commit* | [`git.lua`](lua/plugins/git.lua) |
| Global (`n`, `neogit`) | `<leader>gp` / `<leader>gP` / `<leader>gl` | Neogit Pull (non-Git buffers) / Push / Log | [`git.lua`](lua/plugins/git.lua) |
| Global (`n`, `diffview`) | `<leader>gd` / `<leader>gh` | Open Diffview / Current file Diffview history | [`git.lua`](lua/plugins/git.lua) |

> [!NOTE]
> **Keymap Precedence Notes**:
> - **`<leader>gp`**: Globally mapped to `Neogit pull`, while inside Git-tracked buffers `gitsigns` binds buffer-local `<leader>gp` to `Preview Hunk` (buffer-local wins).
> - **`<leader>gc`**: Defined globally in both [`navigation.lua`](lua/plugins/navigation.lua) (`Telescope git_commits`) and [`git.lua`](lua/plugins/git.lua) (`Neogit commit`), both lazy-loaded on key trigger; once `neogit` loads (or in default lazy-spec registration order), `Neogit commit` handles `<leader>gc`, while `Telescope git_commits` remains available via `<leader>fc` or `:Telescope git_commits`.

### Debugging (`nvim-dap`)

| Mode | Keymap | Action | Source |
| --- | --- | --- | --- |
| `n` | `<F5>` / `<leader>dc` | Debug Continue / Start | [`debug.lua`](lua/plugins/debug.lua) |
| `n` | `<F10>` / `<F11>` / `<F12>` | Step Over / Step Into / Step Out | [`debug.lua`](lua/plugins/debug.lua) |
| `n` | `<leader>db` / `<leader>dB` | Toggle breakpoint / Conditional breakpoint | [`debug.lua`](lua/plugins/debug.lua) |
| `n` | `<leader>dr` / `<leader>du` | Toggle DAP REPL / Toggle DAP UI | [`debug.lua`](lua/plugins/debug.lua) |
| `n` | `<leader>dt` | Debug nearest Go test (`dap-go`) | [`debug.lua`](lua/plugins/debug.lua) |

### Testing (`neotest`) & Terminal (`toggleterm`)

| Context / Mode | Keymap | Action | Source |
| --- | --- | --- | --- |
| Global (`n`) | `<leader>tt` / `<leader>tT` | Run nearest test / Run current test file | [`test.lua`](lua/plugins/test.lua) |
| Global (`n`) | `<leader>td` | Debug nearest test (`strategy = "dap"`) | [`test.lua`](lua/plugins/test.lua) |
| Global (`n`) | `<leader>ts` / `<leader>to` / `<leader>tw` | Toggle Test Summary / Open Output / Watch File | [`test.lua`](lua/plugins/test.lua) |
| Global (`n`) | `<C-\>` | Toggle floating terminal | [`terminal.lua`](lua/plugins/terminal.lua) |
| Global (`n`) | `<leader>th` / `<leader>tv` | Toggle horizontal (`16` rows) / vertical (`42%`) terminal | [`terminal.lua`](lua/plugins/terminal.lua) |
| Terminal (`t`) | `<Esc><Esc>` | Exit terminal insert mode (`<C-\><C-n>`) | [`helpers.lua`](lua/config/helpers.lua) |
| Terminal (`t`) | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Navigate splits directly from terminal | [`helpers.lua`](lua/config/helpers.lua) |

### Go (`go.nvim`)

Active in `go` buffers ([`lua/config/autocmds.lua`](lua/config/autocmds.lua)):

| Mode | Keymap | Action |
| --- | --- | --- |
| `n` | `<leader>gi` | `:GoIfErr` |
| `n` | `<leader>gt` | `:GoTestFunc` |
| `n` | `<leader>gT` | `:GoTestFile` |
| `n` | `<leader>ga` | `:GoAlt` (switch between implementation and `_test.go`) |

### Rust (`rustaceanvim`) & `Cargo.toml` (`crates.nvim`)

Active in Rust buffers via `rustaceanvim` `on_attach` ([`lua/plugins/lang.lua`](lua/plugins/lang.lua)):

| Mode | Keymap | Action |
| --- | --- | --- |
| `n` | `<leader>rr` | `RustLsp("runnables")` |
| `n` | `<leader>rd` | `RustLsp("debuggables")` (launches via `codelldb`) |
| `n` | `<leader>rt` | `RustLsp("testables")` |
| `n` | `<leader>re` | `RustLsp("explainError")` |
| `n` | `<leader>rm` | `RustLsp("expandMacro")` |
| `n` | `<leader>rc` | `RustLsp("openCargo")` |
| `n` | `<leader>ro` | `RustLsp("openDocs")` |
| `n` | `<leader>rp` | `RustLsp("parentModule")` |
| `n` | `<leader>rh` | `RustLsp({ "hover", "actions" })` |
| `n`, `v` | `<leader>ra` | `RustLsp("codeAction")` |
| `n` | `<leader>rf` / `<leader>rF` | `RustLsp({ "flyCheck", "run" })` / `clear` |
| `n` | `<leader>rR` | `RustLsp("reloadWorkspace")` |
| `n` | `<leader>rj` | `RustLsp("joinLines")` |
| `n` | `<leader>rs` | `RustLsp("syntaxTree")` |

Active in `Cargo.toml` via `crates.nvim` ([`lua/plugins/lang.lua`](lua/plugins/lang.lua)):

| Mode | Keymap | Action |
| --- | --- | --- |
| `n` | `<leader>ct` / `<leader>cr` | Toggle crate info / Reload crates |
| `n` | `<leader>cv` / `<leader>cf` / `<leader>cd` | Show Versions / Features / Dependencies popup |
| `n`, `v` | `<leader>cu` / `<leader>cU` | Update crate(s) / Upgrade crate(s) |
| `n` | `<leader>ca` / `<leader>cA` | Update all crates / Upgrade all crates |
| `n` | `<leader>ch` / `<leader>co` / `<leader>cC` | Open Homepage / Docs.rs / Crates.io |

### C / C++ & CMake (`autocmds.lua`, `lsp.lua`, `lang.lua`)

| Context / Mode | Keymap | Action |
| --- | --- | --- |
| C/C++/clangd (`n`) | `<A-o>`, `gs`, `<leader>Cs` | Switch Source/Header (`clangd_extensions` / `ClangdSwitchSourceHeader`) |
| C/C++ buffer (`n`) | `<leader>Cb` | Build (`:CMakeBuild` if `CMakeLists.txt` in cwd, else single-file `clang`/`gcc` `-std=c17` or `clang++`/`g++` `-std=c++20` `-O2 -Wall -Wextra -g`) |
| C/C++ buffer (`n`) | `<leader>Cr` | Run (`:CMakeRun` or compile & run single file via `:TermExec` / terminal split) |
| C/C++ buffer (`n`) | `<leader>Cd` | Debug (`:CMakeDebug` or compile `-g` & launch via `nvim-dap` `codelldb`) |
| `clangd` / `cmake-tools` (`n`) | `<leader>Ct` / `<leader>Ca` / `<leader>Cm` / `<leader>Ci` | `ClangdTypeHierarchy` / `ClangdAST` / `ClangdMemoryUsage` / `ClangdSymbolInfo` |
| `cmake-tools` (`n`) | `<leader>CT` / `<leader>CB` | `CMakeSelectLaunchTarget` / `CMakeSelectBuildType` |
| `cmake-tools` (`n`) | `<leader>Cc` / `<leader>CC` / `<leader>Cq` | `CMakeGenerate` / `CMakeClean` / `CMakeStopRunner` |

---

## Health Check & Verification

Run these inside Neovim after setup to confirm everything is healthy:

```vim
:checkhealth
:LspInfo
:checkhealth vim.lsp
:Lazy
:Mason
:ConformInfo
```

Press `<leader>` (`<Space>`) in Normal mode and pause briefly to browse all registered keymap groups interactively via `which-key.nvim`.
