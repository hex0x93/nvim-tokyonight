-- LSP = Language Server Protocol. Neovim ist der Client; die Server
-- analysieren den Code und liefern z.B. Vorschläge, Fehler und Definitionen.
local servers = {
  "basedpyright", "ts_ls", "clangd", "rust_analyzer",
  "jsonls", "bashls", "yamlls", "taplo", "lua_ls",
}
return {
  {
    "saghen/blink.cmp",
    version = "1.*", -- Stabile API statt des experimentellen Hauptbranches.
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = { preset = "super-tab" },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 250 },
        menu = { auto_show = true },
        ghost_text = { enabled = false },
      },
      signature = { enabled = true },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
      fuzzy = { implementation = "lua" }, -- Keine Rust-Kompilierung für das Plugin.
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "saghen/blink.cmp",
      { "mason-org/mason.nvim", version = "^2.0.0", opts = {} },
      { "mason-org/mason-lspconfig.nvim", version = "^2.0.0" },
      "WhoIsSethDaniel/mason-tool-installer.nvim",
    },
    config = function()
      local caps = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", { capabilities = caps })
      vim.lsp.config("lua_ls", {
        settings = { Lua = { runtime = { version = "LuaJIT" }, diagnostics = { globals = { "vim" } }, telemetry = { enable = false } } },
      })

      require("mason-lspconfig").setup({ ensure_installed = servers, automatic_enable = servers })
      require("mason-tool-installer").setup({
        ensure_installed = { "ruff", "prettier", "shfmt", "stylua", "clang-format" },
        auto_update = false, run_on_start = true,
      })

      vim.diagnostic.config({
        virtual_text = { spacing = 3, source = "if_many" },
        signs = true, underline = true, severity_sort = true,
        float = { border = "rounded", source = true },
        update_in_insert = false,
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("TokyoLspMaps", { clear = true }),
        callback = function(args)
          local function b(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
          end
          b("gd", vim.lsp.buf.definition, "Gehe zur Definition")
          b("<F12>", vim.lsp.buf.definition, "Gehe zur Definition")
          b("<F2>", vim.lsp.buf.rename, "Symbol umbenennen")
          b("K", vim.lsp.buf.hover, "Dokumentation")
          b("gr", vim.lsp.buf.references, "Referenzen")
          b("<leader>ca", vim.lsp.buf.code_action, "Code-Aktion")
          b("<leader>cd", vim.diagnostic.open_float, "Fehlerdetails")
        end,
      })
    end,
  },
}
