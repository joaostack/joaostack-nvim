return {
  -- Disable the inherited Blink integration; only one completion engine owns mappings.
  { "saghen/blink.cmp", enabled = false },
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = { history = true, updateevents = "TextChanged,TextChangedI" },
    config = function(_, opts)
      require("luasnip").config.setup(opts)
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
  {
    "windwp/nvim-autopairs",
    opts = { disable_filetype = { "TelescopePrompt" } },
  },
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer", "hrsh7th/cmp-path",
      "saadparwaiz1/cmp_luasnip", "L3MON4D3/LuaSnip", "windwp/nvim-autopairs",
    },
    config = function() require("configs.completion").setup() end,
  },
}
