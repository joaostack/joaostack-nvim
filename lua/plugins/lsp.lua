return {
  {
    "mason-org/mason.nvim",
    lazy = false,
    opts = function(_, opts)
      opts.PATH = "prepend"
      return opts
    end,
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "mason-org/mason.nvim", "mason-org/mason-lspconfig.nvim", "hrsh7th/cmp-nvim-lsp",
    },
    config = function() require("configs.lspconfig").setup() end,
  },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = require("configs.conform"),
  },
}
