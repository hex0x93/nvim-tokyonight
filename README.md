# Neovim – Tokyo Night IDE

A modular, lightweight Neovim configuration for Arch Linux, featuring a Tokyo Night color scheme and a modern IDE-like development experience while preserving the traditional Vim workflow.

Designed to be easy to understand, customize, and extend.

## Features

- Tokyo Night colorscheme
- Modular Lua configuration
- Plugin management with lazy.nvim
- LSP integration and autocompletion
- Language server and formatter management with Mason
- Tree-sitter syntax highlighting
- File explorer and fuzzy finding
- Code formatting and diagnostics
- Integrated terminal
- System clipboard integration
- Keybinding discovery with which-key

## Requirements

- Neovim 0.11.3 or newer
- Git
- Arch Linux or an Arch-based distribution
- Nerd Font (recommended)

Install the required dependencies:

```bash
sudo pacman -S --needed neovim git base-devel curl unzip ripgrep fd nodejs npm python python-pip tree-sitter-cli
```

For clipboard support, install `wl-clipboard` on Wayland or `xclip` on X11.

Additional language-specific toolchains may be required depending on your development environment.

## Installation

Clone the repository as a separate Neovim profile:

```bash
git clone https://git.hex0x.tech/hex0x/neovim-tokyo-night.git ~/.config/nvim-tokyonight
```

Launch Neovim with the new configuration:

```bash
env NVIM_APPNAME=nvim-tokyonight nvim
```

This keeps your existing Neovim configuration untouched.

Plugins, language servers, formatters, and syntax parsers are installed automatically during the initial setup. An internet connection is required.

Restart Neovim once the installation is complete.

## Keybindings

The leader key is `Space`.

| Keybinding | Action |
|---|---|
| `Ctrl + S` | Save file |
| `Ctrl + B` | Toggle file explorer |
| `Ctrl + P` | Find files |
| `<leader>fg` | Search project |
| `<leader>bn` | Next buffer |
| `<leader>bp` | Previous buffer |
| `<leader>bd` | Close buffer |
| `<leader>cf` | Format code |
| `<leader>ca` | Code actions |
| `<leader>cd` | Diagnostic details |
| `<leader>xx` | Show diagnostics |
| `<leader>t` | Open terminal |
| `<leader>v` | Visual block mode |
| `F2` | Rename symbol |
| `F12` / `gd` | Go to definition |
| `K` | Show documentation |
| `gr` | Find references |

Press `Space` to discover additional keybindings through which-key.

## Useful Commands

| Command | Description |
|---|---|
| `:Lazy` | Manage plugins |
| `:Mason` | Manage language servers and tools |
| `:checkhealth` | Check configuration health |
| `:LspInfo` | Inspect active language servers |
| `:ConformInfo` | Inspect available formatters |

## Customization

The configuration is organized into modular Lua files, making it easy to modify plugins, keybindings, editor settings, and language-specific options.

Configuration comments are currently written in German.

Plugin versions are tracked through `lazy-lock.json` to improve reproducibility across installations. Updates are performed manually.

## Compatibility

This configuration primarily targets Arch Linux and Arch-based distributions. Other Linux distributions may work with the appropriate dependencies.

Tree-sitter and language-specific tools may require additional setup depending on your installed Neovim version.

## Philosophy

A modern development environment without sacrificing the simplicity, flexibility, and keyboard-driven workflow of Neovim.

**Happy coding!**


## Screenshots

| Editor Overview | File Explorer | Keybinding Discovery |
| :---: | :---: | :---: |
| ![Editor](screenshots/overview.png) | ![Explorer](screenshots/explorer.png) | ![Which-key](screenshots/which-key.png) |
