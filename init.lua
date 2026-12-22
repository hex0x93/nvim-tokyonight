-- Einstiegspunkt: Erst Grundlagen, dann die Plugins laden.
if vim.fn.has("nvim-0.11.3") ~= 1 then
  vim.notify("Diese Konfiguration benötigt Neovim 0.11.3 oder neuer.", vim.log.levels.ERROR)
  return
end

require("config.options")
require("config.keymaps")
require("config.lazy")
