return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = false,
      styles = { comments = { italic = true }, keywords = { italic = true } },
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight-night")
    end,
  },
  { "nvim-tree/nvim-web-devicons", opts = {} },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = { theme = "tokyonight", globalstatus = true },
      sections = {
        lualine_a = { "mode" }, lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "encoding", "filetype" },
        lualine_y = { "progress" }, lualine_z = { "location" },
      },
    },
  },
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { options = { diagnostics = "nvim_lsp", offsets = {
      { filetype = "neo-tree", text = "Dateien", highlight = "Directory", separator = true },
    } } },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "nvim-tree/nvim-web-devicons" },
    cmd = "Neotree",
    keys = {
      { "<C-b>", "<cmd>Neotree toggle<cr>", desc = "Dateibaum" },
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Dateibaum" },
    },
    opts = {
      close_if_last_window = true,
      filesystem = { follow_current_file = { enabled = true }, filtered_items = { hide_dotfiles = false } },
      window = { width = 32 },
    },
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      spec = {
        { "<leader>f", group = "Suchen / Formatieren" },
        { "<leader>g", group = "Git" },
        { "<leader>b", group = "Dateireiter" },
        { "<leader>c", group = "Code" },
        { "<leader>x", group = "Probleme" },
      },
    },
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    keys = {
      { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Dateien suchen" },
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Dateien suchen" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Text im Projekt suchen" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Offene Dateien" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Neovim-Hilfe" },
    },
    opts = { defaults = { layout_strategy = "horizontal", sorting_strategy = "ascending", layout_config = { prompt_position = "top" } } },
  },
}
