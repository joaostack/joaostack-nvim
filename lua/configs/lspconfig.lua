require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "stylua", "easy-dotnet", "rust_analyzer", "gopls", "goimports" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
