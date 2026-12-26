-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "bearded-arc",
	transparency = true,
	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

M.ui = {
	statusline = {
		enabled = false, -- lualine owns the statusline
		theme = "minimal",
		separator_style = "round",
	},
	tabufline = { enabled = false }, -- bufferline owns the tabline
	telescope = { style = "bordered" },
}

return M
