local map = vim.keymap.set
local opts = { silent = true }
local function bind(mode, lhs, rhs, desc)
  map(mode, lhs, rhs, vim.tbl_extend("force", opts, { desc = desc }))
end

-- Strg+C nur bei einer Auswahl, damit Abbrechen weiterhin funktioniert.
bind("x", "<C-c>", '"+y', "Auswahl kopieren")
bind("n", "<C-v>", '"+p', "Zwischenablage einfügen")
bind("x", "<C-v>", '"+P', "Auswahl durch Zwischenablage ersetzen")
bind("i", "<C-v>", "<C-r>+", "Zwischenablage einfügen")
-- Strg+V war früher der Blockmodus. Er bleibt unter Leader+v erreichbar.
bind("n", "<leader>v", "<C-v>", "Visueller Blockmodus")
bind("n", "<C-s>", "<cmd>update<cr>", "Speichern")
bind("i", "<C-s>", "<C-o><cmd>update<cr>", "Speichern")
bind("n", "<C-z>", "u", "Rückgängig")
bind("n", "<leader>r", "<C-r>", "Wiederholen")
bind("n", "<leader>w", "<cmd>update<cr>", "Speichern")
bind("n", "<leader>q", "<cmd>confirm quit<cr>", "Fenster schließen")
bind("n", "<Esc>", "<cmd>noh<cr>", "Suchmarkierungen ausblenden")
bind("n", "<leader>bn", "<cmd>bnext<cr>", "Nächste Datei")
bind("n", "<leader>bp", "<cmd>bprevious<cr>", "Vorherige Datei")
bind("n", "<leader>bd", "<cmd>confirm bdelete<cr>", "Datei schließen")
-- Fensterwechsel, ohne die HJKL-Bewegungen zu ersetzen.
for _, key in ipairs({ "h", "j", "k", "l" }) do
  bind("n", "<C-" .. key .. ">", "<C-w>" .. key, "Fenster wechseln")
end
