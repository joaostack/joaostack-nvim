require("nvchad.autocmds")
require("configs.treesitter").commands()

local group = vim.api.nvim_create_augroup("NeonHazeUi", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
  group = group,
  callback = function() vim.schedule(require("configs.palette").apply) end,
})
require("configs.palette").apply()
