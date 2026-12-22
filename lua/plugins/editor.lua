return {
  {
    "stevearc/conform.nvim",
    event = { "BufReadPost", "BufNewFile" },
    cmd = "ConformInfo",
    opts = {
      formatters_by_ft = {
        python = { "ruff_format" },
        javascript = { "prettier" }, javascriptreact = { "prettier" },
        typescript = { "prettier" }, typescriptreact = { "prettier" },
        json = { "prettier" }, jsonc = { "prettier" }, yaml = { "prettier" },
        html = { "prettier" }, css = { "prettier" },
        c = { "clang_format" }, cpp = { "clang_format" },
        rust = { "rustfmt" }, sh = { "shfmt" }, bash = { "shfmt" },
        toml = { "taplo" }, lua = { "stylua" },
      },
      default_format_opts = { lsp_format = "fallback" },
      -- Absichtlich kein Formatieren bei jedem Speichern.
      -- Dadurch verändern sich bestehende Projekte nicht ungefragt.
    },
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        mode = { "n", "x" }, desc = "Code formatieren" },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
    keys = {
      { "<leader>gb", "<cmd>Gitsigns blame_line<cr>", desc = "Git: Autor der Zeile" },
      { "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>", desc = "Git: Änderung ansehen" },
    },
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Alle Codeprobleme" },
      { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Probleme der Datei" },
    },
  },
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", event = { "BufReadPost", "BufNewFile" }, opts = {} },
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "TermExec" },
    opts = { direction = "horizontal", size = 14, shade_terminals = false },
    keys = { { "<leader>t", "<cmd>ToggleTerm<cr>", desc = "Terminal öffnen" } },
  },
}
