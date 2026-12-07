# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Common commands

- Apply all dotfiles via GNU Stow: `cd ~/dotfiles && stow .`
- Remove all symlinks: `cd ~/dotfiles && stow -D .`
- Install GNU Stow: `sudo pacman -S stow` (Arch) or `sudo apt install stow` (Debian/Ubuntu)
- Clone repository: `git clone https://github.com/haichannn/dots.git ~/dotfiles`
- Backup before first stow: copy existing `~/.config/<tool>` directories before running `stow .`
- Resolve conflicts: inspect `~/.config/` for conflicting files, move or delete them, then re-run `stow .`
- Build bat theme cache: `bat cache --build`
- Sync Neovim plugins: `nvim +Lazy sync` or `:Lazy sync` inside Neovim
- Update AstroNvim: `:AstroUpdate` inside Neovim
- Format Lua configs: `stylua` (configured via `nvim/.stylua.toml`)

## High-level architecture

- The repository manages personal dotfiles for Arch Linux using **GNU Stow**.
- Each tool resides in its own top-level directory (e.g., `nvim/`, `cava/`, `lazygit/`, `lazydocker/`, `superfile/`, `bat/`, `wezterm/`, `yazi/`, `fzf/`, `starship/`, `tmux/`).
- `stow` symlinks each tool directory into the appropriate target location under `$HOME`, primarily `$HOME/.config/`.
- **Neovim** uses **AstroNvim** as the framework with **Lazy.nvim** as plugin manager. Plugin definitions live in `nvim/lua/plugins/` and are locked via `nvim/lazy-lock.json`.
- Tool settings are stored in format-native files: TOML (`superfile/config.toml`, `superfile/hotkeys.toml`, `starship/starship.toml`, `yazi/yazi.toml`), YAML (`lazydocker/config.yml`, `lazygit/config.yml`), Lua (`wezterm/wezterm.lua`), shell (`fzf/catppuccin-mocha.sh`), and plain text (`brave-flags.conf`).
- Commit messages follow **Conventional Commits** (e.g., `feat:`, `chore:`, `docs:`, `fix:`).

## Important notes from README.md

- Backup existing `~/.config/<tool>` before the first `stow .` to avoid overwrites.
- `stow` creates symlinks from each tool directory into `$HOME/.config/` (or the appropriate target).
- To uninstall all symlinks: `cd ~/dotfiles && stow -D .`
