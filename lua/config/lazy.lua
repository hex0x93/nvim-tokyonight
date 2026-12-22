-- lazy.nvim wird beim ersten Start aus dem offiziellen Repository geklont.
local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(path) then
  local output = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", path,
  })
  if vim.v.shell_error ~= 0 then
    error("lazy.nvim konnte nicht installiert werden:\n" .. output)
  end
end
vim.opt.rtp:prepend(path)

require("lazy").setup({
  spec = { { import = "plugins" } },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = { enabled = false }, -- Updates gezielt über :Lazy update.
  change_detection = { notify = false },
})
