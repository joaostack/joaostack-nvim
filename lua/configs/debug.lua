local M = {}

function M.setup()
  local dap = require("dap")
  local ui = require("dapui")
  ui.setup()
  local python = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "packages", "debugpy", "venv", "bin", "python")
  require("dap-python").setup(python)

  -- Open/close the debugging panes automatically, without replacing Base46.
  dap.listeners.after.event_initialized.neon_haze_ui = function() ui.open() end
  dap.listeners.before.event_terminated.neon_haze_ui = function() ui.close() end
  dap.listeners.before.event_exited.neon_haze_ui = function() ui.close() end

  vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
  vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticWarn" })
end

return M
