-- Leader unbedingt vor dem Laden von Plugins setzen.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.termguicolors = true
o.mouse = "a"
o.scrolloff = 6
o.sidescrolloff = 4
o.wrap = false
o.breakindent = true
o.expandtab = true
o.tabstop = 4
o.shiftwidth = 4
o.smartindent = true
o.ignorecase = true
o.smartcase = true
o.incsearch = true
o.hlsearch = true
o.splitright = true
o.splitbelow = true
o.undofile = true
o.updatetime = 250
o.timeoutlen = 400
o.completeopt = { "menu", "menuone", "noselect" }

-- System-Zwischenablage: y und p verwenden ebenfalls das + Register.
o.clipboard = "unnamedplus"

-- Podman Quadlets und INI-artige Systemd-Dateien.
vim.filetype.add({
  extension = {
    container = "dosini", pod = "dosini", volume = "dosini",
    network = "dosini", kube = "dosini", image = "dosini",
    build = "dosini", artifact = "dosini", service = "systemd",
    ini = "dosini",
  },
})

-- Neovim kann ohne Plugins schon Kommentare umschalten (gc).
-- Nur beim erstmaligen Start eines Parsers greifen wir auf Tree-sitter zurück.
