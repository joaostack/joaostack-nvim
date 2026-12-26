-- Complementary Noir UI accents. Never sets a colorscheme or replaces Normal.
local M = {}
M.colors = {
  bg = "#10151d",
  surface = "#171e29",
  card = "#202936",
  border = "#344050",
  fg = "#e6ebf0",
  muted = "#a4b0bf",
  amber = "#ffb86c",
  cyan = "#77dde0",
  pink = "#db96cc",
  red = "#ef6b81",
  green = "#a8d7a2",
}

function M.apply()
  local c = M.colors
  local hl = {
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.amber },
    DiagnosticInfo = { fg = c.cyan },
    DiagnosticHint = { fg = c.green },
    LspReferenceText = { bg = c.card },
    LspReferenceRead = { bg = c.card },
    LspReferenceWrite = { bg = c.card, underline = true },
    TelescopeBorder = { fg = c.border, bg = c.surface },
    TelescopeNormal = { fg = c.fg, bg = c.surface },
    TelescopeTitle = { fg = c.amber, bg = c.surface, bold = true },
    TelescopePromptTitle = { fg = c.bg, bg = c.amber, bold = true },
    TelescopePromptPrefix = { fg = c.amber },
    TelescopeSelection = { fg = c.fg, bg = c.card, bold = true },
    TelescopeSelectionCaret = { fg = c.amber, bg = c.card },
    TelescopeMatching = { fg = c.cyan, bold = true },
    NvimTreeFolderIcon = { fg = c.cyan },
    NvimTreeOpenedFolderName = { fg = c.amber, bold = true },
    NvimTreeRootFolder = { fg = c.amber, bold = true },
    NvimTreeGitDirty = { fg = c.amber },
    NvimTreeGitNew = { fg = c.green },
    NvimTreeGitDeleted = { fg = c.red },
    CmpItemAbbrMatch = { fg = c.amber, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.amber, bold = true },
    CmpItemKindFunction = { fg = c.cyan },
    CmpItemKindMethod = { fg = c.cyan },
    CmpItemKindVariable = { fg = c.pink },
    CmpItemKindSnippet = { fg = c.green },
    CmpItemMenu = { fg = c.muted },
    FloatBorder = { fg = c.border },
  }
  for name, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

function M.statusline()
  local c = M.colors
  local function mode(color)
    return {
      a = { fg = c.bg, bg = color, gui = "bold" },
      b = { fg = c.fg, bg = c.card },
      c = { fg = c.muted, bg = c.surface },
    }
  end
  return {
    normal = mode(c.amber), insert = mode(c.cyan), visual = mode(c.pink),
    replace = mode(c.red), command = mode(c.green),
    inactive = mode(c.border),
  }
end

return M
