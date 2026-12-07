# Dotfiles

Konfigurasi personal untuk Arch Linux, dikelola dengan [GNU Stow](https://www.gnu.org/software/stow/).
Repo ini dibuat supaya waktu fresh install Arch, tinggal clone dan apply — semua config langsung jalan.

## Tools

| Aplikasi | Deskripsi | Dokumentasi |
|----------|-----------|-------------|
| Neovim (AstroVim) | Text editor berbasis terminal dengan AstroNvim framework | [astronvim.com](https://astronvim.com/) |
| Cava | Audio visualizer untuk terminal | [github.com/karlstav/cava](https://github.com/karlstav/cava) |
| LazyGit | Git UI di terminal | [github.com/jesseduffield/lazygit](https://github.com/jesseduffield/lazygit) |
| LazyDocker | Docker UI di terminal | [github.com/jesseduffield/lazydocker](https://github.com/jesseduffield/lazydocker) |
| Superfile | File manager modern di terminal | [superfile.dev](https://superfile.dev/) |
| bat | Pengganti `cat` dengan syntax highlighting | [github.com/sharkdp/bat](https://github.com/sharkdp/bat) |
| Brave Browser | Chromium-based browser (config flag X11) | [brave.com](https://brave.com/) |
| GNU Stow | Symlink manager untuk dotfiles | [gnu.org/software/stow](https://www.gnu.org/software/stow/) |
| WezTerm | WezTerm is a powerful cross-platform terminal emulator and multiplexer implemented Rust | [WezTerm](https://wezterm.org/) |
| Yazi | Terminal file manager | [github.com/sxyazi/yazi](https://github.com/sxyazi/yazi) |
| fzf | Fuzzy finder with catppuccin-mocha theme | [github.com/junegunn/fzf](https://github.com/junegunn/fzf) |

## Prerequisites

Pastikan sudah ter-install:
- [ ] `git`
- [ ] `stow`

```bash
sudo pacman -S git stow
```

## Install Dependencies

Install semua tools sekaligus:

```bash
sudo pacman -S neovim lazygit lazydocker superfile bat cava wezterm less nodejs ripgrep npm yazi fzf 
```

> **Note:** `brave-bin` mungkin perlu di-install via AUR (yay/paru) (Optional):

```bash
yay -S brave-bin
```

## Clone & Apply Config

```bash
# 1. Clone repo
git clone https://github.com/haichannn/dots.git ~/dotfiles

# 2. Masuk ke direktori
cd ~/dotfiles

# 3. Apply semua config via stow
stow .
```

> Ini akan membuat symlink dari `~/dotfiles/*` ke `~/.*` (home directory).

## Post-Install

Setelah `stow .`, jalankan langkah berikut:

- [ ] **Neovim** — Buka `nvim`, AstroNvim akan otomatis install plugins. Tunggu proses selesai, lalu restart Neovim.
- [ ] **bat** — Build cache theme:
  ```bash
  bat cache --build
  ```

## Struktur Folder

```text
dotfiles/
├── bat/
│   └── themes/            # Catppuccin & custom themes
├── cava/
│   ├── config
│   ├── themes/
│   └── shaders/
├── fzf/
│   └── catppuccin-mocha.sh
├── lazydocker/
│   └── config.yml
├── lazygit/
│   └── config.yml
├── nvim/
│   ├── .gitignore
│   ├── .luarc.json
│   ├── .neoconf.json
│   ├── .stylua.toml
│   ├── init.lua
│   ├── lazy-lock.json
│   ├── lua/
│   │   ├── lazy_setup.lua
│   │   ├── polish.lua
│   │   ├── plugins/
│   │   │   ├── astrocore.lua    # Core keymaps & options
│   │   │   ├── astrolsp.lua     # LSP configurations
│   │   │   ├── astroui.lua      # UI customizations
│   │   │   ├── mason.lua        # LSP/formatter installer
│   │   │   ├── treesitter.lua   # Syntax highlighting
│   │   │   ├── none-ls.lua      # Linting & formatting
│   │   │   └── user.lua         # Custom user plugins
│   │   └── README.md
│   │
├── starship/
│   └── starship.toml
├── superfile/
│   ├── config.toml
│   ├── config.toml.bak-1841028024
│   ├── hotkeys.toml
│   └── hotkeys.toml.bak
├── tmux/
│   └── .tmux.conf
├── wezterm/
│   └── wezterm.lua
├── yazi/
│   ├── theme.toml
│   └── yazi.toml
└── README.md
```

## Neovim (AstroVim) Features

- **Framework:** AstroNvim - Distribution Neovim yang pre-configured
- **Plugin Manager:** Lazy.nvim
- **LSP:** Mason untuk auto-install language servers
- **Linting/Formatting:** none-ls dengan support multiple languages
- **Syntax:** Treesitter untuk highlighting
- **Plugins:** 7 custom configurations (astrocore, astrolsp, astroui, mason, treesitter, none-ls, user)

### Neovim Keybinds (Default AstroViv)

| Shortcut | Action |
|----------|--------|
| `<leader>ff` | Find files (Telescope) |
| `<leader>fw` | Find word (Telescope) |
| `<leader>e` | Toggle file explorer (Neo-tree) |
| `<leader>c` | Close buffer |
| `<leader>gg` | LazyGit |

> Lihat `lua/plugins/astrocore.lua` untuk custom keybinds.

## Catatan

- **Backup dulu** — Kalau sudah ada config lama di `~/dotfiles/`, backup sebelum `stow .` supaya tidak tertimpa.
- **Konflik stow** — Kalau ada error conflict, hapus/pindah file yang bentrok di `~/dotfiles/` lalu ulangi `stow .`.
- **Uninstall** — Untuk cabut semua symlink: `cd ~/dotfiles && stow -D .`
- **AstroNvim Updates** — Jalankan `:AstroUpdate` di dalam Neovim untuk update framework dan plugins.
