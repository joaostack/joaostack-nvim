-- Personal integrations: kept independent from the IDE modules.
return {
  { "vyfor/cord.nvim", cond = function() return not vim.g.neon_haze_test end },
  {
    "GustavEikaas/easy-dotnet.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "folke/snacks.nvim" },
    config = function()
      require("easy-dotnet").setup()
    end,
    lazy = false,
  },
}
