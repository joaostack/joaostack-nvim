-- Extra IDE tools, loaded only when needed.
return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {},
    keys = {
      { "<leader>cd", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics panel" },
      { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Document symbols" },
    },
  },
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TodoTelescope", "TodoTrouble", "TodoQuickFix" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      { "<leader>st", "<cmd>TodoTelescope<cr>", desc = "Find TODOs and FIXMEs" },
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous TODO" },
    },
  },
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {},
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Review Git changes" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Git file history" },
      { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Close Git diff" },
    },
  },
  {
    "folke/flash.nvim",
    opts = { modes = { search = { enabled = false }, char = { enabled = false } } },
    keys = {
      { "<leader>j", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Jump to text" },
    },
  },
  {
    "kylechui/nvim-surround",
    version = "^4.0.0",
    event = "VeryLazy",
    opts = {},
  },
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    init = function() vim.opt.undofile = true end,
    keys = {
      { "<leader>uu", "<cmd>UndotreeToggle<cr>", desc = "Visual undo history" },
    },
  },
}
