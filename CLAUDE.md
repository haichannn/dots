# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Common Commands

- **Setup**: `stow .` – symlink all dotfiles from `.config/` into `$HOME`
- **Uninstall**: `stow -D .` – remove all symlinks
- **Add new tool**: Create `.config/<tool>/` config, then `stow .`
- **Backup before stow**: Backup existing `~/.config/<tool>` before first `stow .`

## Project Architecture

This repository personal dotfiles for Arch Linux, managed with GNU Stow. Configuration lives under `.config/` and is symlinked into `$HOME` via `stow .`.

Each top-level directory inside `.config/` corresponds to one tool:
- `nvim/` — Neovim (AstroVim) configuration
- `cava/` — Audio visualizer config
- `lazygit/` — LazyGit UI config
- `lazydocker/` — LazyDocker config
- `superfile/` — Superfile file manager config
- `bat/` — bat themes & config
- `wezterm/` — WezTerm terminal config
- `brave-flags.conf` — Brave browser X11 flags

## Setup & Usage

```bash
# 1. Clone the repo
git clone <repo-url> ~/dotfiles

# 2. Install GNU Stow
sudo pacman -S stow        # Arch
# sudo apt install stow    # Debian/Ubuntu

# 3. Symlink everything
cd ~/dotfiles && stow .
```

To add a new tool, create `.config/<tool>/` with its config files, then re-run `stow .`.

## Coding Style & Conventions

- **Lua (Neovim):** 2-space indentation, 120-column width. Format with StyLua.
- **TOML / YAML configs:** Use defaults of respective tool; keep comments minimal and meaningful.
- **File naming:** Match upstream defaults (e.g., `init.lua`, `config.toml`). Neovim plugin files use lowercase kebab-case.

## Commit & Pull Request Guidelines

Commits follow **Conventional Commits**:

```
feat: add configuration batcat
chore: update configuration Superfile and LazyGit
docs: added Readme file on this dotfiles
```

- Type prefixes: `feat`, `chore`, `docs`, `fix`
- Scope (optional): tool name, e.g., `feat(nvim): add treesitter config`
- Keep messages short and descriptive; one logical change per commit

## Tips

- After editing Neovim plugins, open `nvim` and run `:Lazy sync` to install/update dependencies.
- Validate TOML/YAML with a linter before committing to avoid broken configs.
- Back up existing `~/.config/<tool>` before running `stow .` for the first time.
- To cabut semua symlink: `cd ~/dotfiles && stow -D .`
- AstroNvim Updates — Jalankan `:AstroUpdate` di dalam Neovim untuk update framework dan plugins.