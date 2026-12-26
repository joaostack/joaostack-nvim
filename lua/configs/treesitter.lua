local M = {}
M.parsers = {
  "bash", "c", "c_sharp", "css", "go", "html", "javascript", "json", "lua",
  "luadoc", "markdown", "markdown_inline", "printf", "python", "rust", "tsx",
  "typescript", "vim", "vimdoc", "yaml", "toml",
}

function M.setup()
  require("nvim-treesitter").setup()
  if not vim.g.neon_haze_test then
    -- Current Treesitter API: installs only missing parsers.
    vim.schedule(function() require("nvim-treesitter").install(M.parsers) end)
  end
end

function M.commands()
  vim.api.nvim_create_user_command("TSInstallAll", function()
    require("nvim-treesitter").install(M.parsers)
  end, { force = true, desc = "Install the IDE parser set" })
end
return M
