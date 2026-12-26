-- Run with the normal config after :Lazy install. No network installations in test mode.
local function smoke()
  local cfg = require("nvconfig")
  assert(cfg.base46.theme == "bearded-arc", "base theme must be unchanged")
  assert(cfg.base46.transparency, "existing transparency must be unchanged")
  assert(vim.wait(3000, function() return vim.fn.maparg("<C-p>", "n") ~= "" end))
  print("PASS theme preserved and mappings loaded")

  require("lazy").load({ plugins = { "nvim-cmp", "nvim-tree.lua", "telescope.nvim", "lualine.nvim", "bufferline.nvim" } })
  local cmp = require("cmp").get_config()
  local sources = {}
  for _, source in ipairs(cmp.sources) do sources[source.name] = true end
  for _, source in ipairs({ "nvim_lsp", "buffer", "path", "luasnip" }) do
    assert(sources[source], "missing completion source: " .. source)
  end
  assert(cmp.mapping["<CR>"] and cmp.mapping["<C-Space>"])
  assert(require("luasnip"))
  print("PASS cmp sources, confirmation and snippets")

  for _, key in ipairs({ "<C-s>", "<C-b>", "<C-p>", "<leader>fw", "<leader>tt", "<C-h>", "<C-j>", "<C-k>", "<C-l>", "gd", "<F2>", "<leader>rn", "<leader>ca", "<leader>cf" }) do
    assert(vim.fn.maparg(key, "n") ~= "", "missing mapping: " .. key)
  end
  for _, cmd in ipairs({ "MasonInstallAll", "TSInstallAll", "Telescope", "NvimTreeToggle", "BufferLineCycleNext" }) do
    assert(vim.fn.exists(":" .. cmd) == 2, "missing command: " .. cmd)
  end
  assert(vim.o.statusline:find("lualine"), "lualine inactive")
  assert(vim.o.tabline:find("bufferline"), "bufferline inactive")
  assert(require("telescope.builtin").find_files)
  vim.cmd("NvimTreeToggle")
  assert(vim.bo.filetype == "NvimTree", "Explorer did not open")
  vim.cmd("NvimTreeToggle")
  print("PASS explorer, Telescope, statusline, tabs and IDE shortcuts")

  local temp = vim.fn.tempname()
  vim.fn.mkdir(temp, "p")
  vim.fn.writefile({ "[tool.pyright]", "typeCheckingMode = 'basic'" }, temp .. "/pyproject.toml")
  vim.fn.writefile({ "def example(value: int) -> int:", "    return value + 1", "", "example(1)" }, temp .. "/main.py")
  vim.cmd("edit " .. vim.fn.fnameescape(temp .. "/main.py"))
  assert(vim.treesitter.get_parser(0, "python"):parse()[1], "Python parsing failed")
  local attached = vim.wait(15000, function()
    return #vim.lsp.get_clients({ bufnr = 0, name = "pyright" }) > 0
  end, 100)
  assert(attached, "Pyright failed to attach")
  local client = vim.lsp.get_clients({ bufnr = 0, name = "pyright" })[1]
  assert(client.server_capabilities.completionProvider, "Pyright completion unavailable")
  print("PASS Python Treesitter parser and Pyright LSP attached")

  vim.fn.writefile({ '{"compilerOptions":{"strict":true}}' }, temp .. "/tsconfig.json")
  vim.fn.writefile({ "const label: string = 'Neon Haze';", "console.log(label);" }, temp .. "/main.ts")
  vim.cmd("edit " .. vim.fn.fnameescape(temp .. "/main.ts"))
  assert(vim.treesitter.get_parser(0, "typescript"):parse()[1], "TypeScript parsing failed")
  assert(vim.wait(15000, function() return #vim.lsp.get_clients({ bufnr = 0, name = "ts_ls" }) > 0 end, 100),
    "TypeScript LSP failed to attach")
  print("PASS TypeScript Treesitter parser and ts_ls attached")

  vim.fn.writefile({ '{"theme":"noir","enabled":true}' }, temp .. "/settings.json")
  vim.cmd("edit " .. vim.fn.fnameescape(temp .. "/settings.json"))
  assert(vim.treesitter.get_parser(0, "json"):parse()[1], "JSON parsing failed")
  assert(vim.wait(15000, function() return #vim.lsp.get_clients({ bufnr = 0, name = "jsonls" }) > 0 end, 100),
    "JSON LSP failed to attach")
  print("PASS JSON Treesitter parser and jsonls attached")

  print("PASS all Neovim smoke checks")
end

local ok, err = xpcall(smoke, debug.traceback)
if not ok then
  vim.api.nvim_err_writeln(err)
  vim.cmd("cquit 1")
end
