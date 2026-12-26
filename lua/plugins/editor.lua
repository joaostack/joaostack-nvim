return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    opts = { ensure_installed = require("configs.treesitter").parsers },
    config = function() require("configs.treesitter").setup() end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      opts.view.width = 32
      opts.update_focused_file.enable = true
      opts.renderer.indent_markers.enable = true
      return opts
    end,
    config = function(_, opts)
      require("nvim-tree").setup(opts)
      require("configs.palette").apply()
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    opts = function(_, opts)
      opts.defaults.prompt_prefix = "   "
      opts.defaults.selection_caret = "▸ "
      opts.defaults.layout_config.width = 0.90
      opts.defaults.layout_config.height = 0.84
      return opts
    end,
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      for _, extension in ipairs(opts.extensions_list or {}) do
        pcall(telescope.load_extension, extension)
      end
      require("configs.palette").apply()
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      return {
        options = {
          theme = require("configs.palette").statusline(),
          globalstatus = true, component_separators = { left = "│", right = "│" },
          section_separators = { left = "", right = "" },
          disabled_filetypes = { statusline = { "NvimTree" } },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { { "filename", path = 1 } },
          lualine_x = { "encoding", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      }
    end,
  },
  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      local c = require("configs.palette").colors
      return {
        options = {
          mode = "buffers", diagnostics = "nvim_lsp", separator_style = "thin",
          show_buffer_close_icons = true, show_close_icon = false,
          offsets = { { filetype = "NvimTree", text = "EXPLORER", text_align = "left", separator = true } },
        },
        highlights = {
          fill = { bg = c.bg }, background = { fg = c.muted, bg = c.surface },
          buffer_selected = { fg = c.fg, bg = c.card, bold = true, italic = false },
          indicator_selected = { fg = c.amber, bg = c.card },
          separator = { fg = c.border, bg = c.surface },
        },
      }
    end,
  },
}
