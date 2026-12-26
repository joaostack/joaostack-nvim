local M = {}

function M.setup()
  local cmp = require("cmp")
  local luasnip = require("luasnip")
  require("luasnip.loaders.from_vscode").lazy_load()
  local icons = {
    Text = "󰉿", Method = "󰆧", Function = "󰊕", Constructor = "",
    Field = "󰜢", Variable = "󰀫", Class = "󰠱", Interface = "",
    Module = "", Property = "󰜢", Unit = "󰑭", Value = "󰎠",
    Enum = "", Keyword = "󰌋", Snippet = "", Color = "󰏘",
    File = "󰈙", Reference = "󰈇", Folder = "󰉋",
    EnumMember = "", Constant = "󰏿", Struct = "󰙅",
    Event = "", Operator = "󰆕", TypeParameter = "󰊄",
  }

  cmp.setup({
    preselect = cmp.PreselectMode.None,
    completion = { completeopt = "menu,menuone,noselect" },
    snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
    window = {
      completion = cmp.config.window.bordered(),
      documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<C-b>"] = cmp.mapping.scroll_docs(-4),
      ["<C-f>"] = cmp.mapping.scroll_docs(4),
      ["<C-e>"] = cmp.mapping.abort(),
      ["<CR>"] = cmp.mapping.confirm({ select = false }),
      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then cmp.select_next_item()
        elseif luasnip.expand_or_locally_jumpable() then luasnip.expand_or_jump()
        else fallback() end
      end, { "i", "s" }),
      ["<S-Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then cmp.select_prev_item()
        elseif luasnip.locally_jumpable(-1) then luasnip.jump(-1)
        else fallback() end
      end, { "i", "s" }),
    }),
    sources = cmp.config.sources({
      { name = "nvim_lsp" }, { name = "luasnip" }, { name = "path" },
    }, { { name = "buffer", keyword_length = 3 } }),
    formatting = {
      fields = { "kind", "abbr", "menu" },
      format = function(entry, item)
        item.kind = (icons[item.kind] or "") .. " " .. item.kind
        item.menu = ({
          nvim_lsp = "[LSP]", luasnip = "[Snippet]", path = "[Path]", buffer = "[Buffer]",
        })[entry.source.name]
        item.abbr = vim.fn.strcharpart(item.abbr, 0, 60)
        return item
      end,
    },
  })
  cmp.event:on("confirm_done", require("nvim-autopairs.completion.cmp").on_confirm_done())
  require("configs.palette").apply()
end

return M
