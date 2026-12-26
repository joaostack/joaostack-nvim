local M = {}

M.servers = { "lua_ls", "html", "cssls", "ts_ls", "jsonls", "rust_analyzer", "gopls", "pyright" }
M.tools = {
  "lua-language-server", "html-lsp", "css-lsp", "typescript-language-server",
  "json-lsp", "rust-analyzer", "gopls", "pyright", "stylua", "prettier", "goimports", "debugpy",
}

function M.setup()
  require("nvchad.configs.lspconfig").defaults()
  local capabilities = require("cmp_nvim_lsp").default_capabilities()
  vim.lsp.config("*", { capabilities = capabilities })
  require("mason-lspconfig").setup({
    ensure_installed = vim.g.neon_haze_test and {} or M.servers,
    automatic_enable = M.servers,
  })
  vim.lsp.enable(M.servers)

  -- Keep the familiar command but use an explicit, valid package list.
  vim.api.nvim_create_user_command("MasonInstallAll", function()
    local registry = require("mason-registry")
    registry.refresh(function()
      vim.schedule(function()
        local missing = {}
        for _, tool in ipairs(M.tools) do
          if registry.has_package(tool) and not registry.get_package(tool):is_installed() then
            table.insert(missing, tool)
          elseif not registry.has_package(tool) then
            vim.notify("Mason package unavailable: " .. tool, vim.log.levels.WARN)
          end
        end
        if #missing == 0 then
          vim.notify("IDE tools already installed")
        else
          vim.cmd("MasonInstall " .. table.concat(missing, " "))
        end
      end)
    end)
  end, { force = true, desc = "Install IDE language servers, formatters and debugger" })

  local group = vim.api.nvim_create_augroup("NeonHazeLsp", { clear = true })
  vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(args)
      local function map(lhs, rhs, desc, modes)
        vim.keymap.set(modes or "n", lhs, rhs, { buffer = args.buf, desc = desc })
      end
      map("gd", vim.lsp.buf.definition, "Go to definition")
      map("gr", vim.lsp.buf.references, "References")
      map("K", vim.lsp.buf.hover, "Hover documentation")
      map("<F2>", vim.lsp.buf.rename, "Rename symbol")
      map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
      map("<C-.>", vim.lsp.buf.code_action, "Code action", { "n", "x" })
      map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
    end,
  })
  vim.diagnostic.config({ severity_sort = true, virtual_text = { spacing = 2 }, underline = true,
    float = { border = "rounded", source = "if_many" } })
  require("configs.palette").apply()
end

return M
