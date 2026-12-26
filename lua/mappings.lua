require("nvchad.mappings")
local map = vim.keymap.set

-- Keep personal shortcuts; IDE alternatives also work in ordinary terminals.
map("n", ";", ":", { desc = "Enter command mode" })
map("i", "jk", "<Esc>", { desc = "Leave insert mode" })
map({ "n", "i", "x" }, "<C-s>", function() vim.cmd.update() end, { desc = "Save file" })
map("n", "<C-b>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle explorer" })
map("n", "<C-p>", "<cmd>Telescope find_files<CR>", { desc = "Quick open file" })
map("n", "<C-S-f>", "<cmd>Telescope live_grep<CR>", { desc = "Global search" })
map("n", "<leader>fw", "<cmd>Telescope live_grep<CR>", { desc = "Global search" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })

local function terminal()
  require("nvchad.term").toggle({ pos = "sp", id = "neonHazeIDE" })
end
map({ "n", "t" }, "<C-`>", terminal, { desc = "Toggle integrated terminal" })
map("n", "<leader>tt", terminal, { desc = "Toggle integrated terminal" })
for _, k in ipairs({ "h", "j", "k", "l" }) do
  map("n", "<C-" .. k .. ">", "<C-w>" .. k, { desc = "Navigate split " .. k })
end
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Leave terminal mode" })

map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>ur", "<cmd>set relativenumber!<CR>", { desc = "Toggle relative numbers" })
map({ "n", "x" }, "<C-.>", vim.lsp.buf.code_action, { desc = "Code action" })
map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
local format = function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end
map({ "n", "x" }, "<A-S-f>", format, { desc = "Format document" })
map({ "n", "x" }, "<leader>cf", format, { desc = "Format document" })

map("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next editor tab" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous editor tab" })
map("n", "<C-Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next editor tab" })
map("n", "<C-S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous editor tab" })
map("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Close editor tab" })
