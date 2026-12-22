-- Das Tree-sitter-Projekt hat zwei unterschiedliche APIs.
-- Neovim 0.11 nutzt den eingefrorenen master-Branch, 0.12+ die neue main-API.
local modern = vim.fn.has("nvim-0.12") == 1
local parsers = {
  "bash", "c", "cpp", "rust", "python", "javascript", "typescript", "tsx",
  "json", "jsonc", "yaml", "toml", "lua", "vim", "vimdoc", "markdown",
  "markdown_inline", "html", "css", "dockerfile", "diff", "regex", "ini",
}
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = modern and "main" or "master",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      if modern then
        local ts = require("nvim-treesitter")
        ts.setup({})
        ts.install(parsers)
        vim.api.nvim_create_autocmd("FileType", {
          group = vim.api.nvim_create_augroup("TokyoTreesitter", { clear = true }),
          callback = function(args)
            -- Ein fehlender Parser soll nie verhindern, dass eine Datei geöffnet wird.
            pcall(vim.treesitter.start, args.buf)
          end,
        })
      else
        require("nvim-treesitter.configs").setup({
          ensure_installed = parsers,
          sync_install = false,
          highlight = { enable = true },
          indent = { enable = false }, -- Neovims normale Einrückung bleibt aktiv.
        })
      end
    end,
  },
}
