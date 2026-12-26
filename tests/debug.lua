-- Real debugpy session for a harmless local Python fixture.
local function smoke()
  require("lazy").load({ plugins = { "nvim-dap" } })
  local dap = require("dap")
  assert(dap.adapters.python, "Python adapter is not configured")
  local temp = vim.fn.tempname()
  vim.fn.mkdir(temp, "p")
  local file = temp .. "/fixture.py"
  vim.fn.writefile({ "value = 1", "value += 2", "print(value)" }, file)
  vim.cmd("edit " .. vim.fn.fnameescape(file))
  vim.api.nvim_win_set_cursor(0, { 2, 0 })
  dap.toggle_breakpoint()
  local stopped, ended = false, false
  dap.listeners.after.event_stopped.smoke = function() stopped = true end
  dap.listeners.after.event_terminated.smoke = function() ended = true end
  dap.listeners.after.event_exited.smoke = function() ended = true end
  dap.run({
    name = "Smoke test", type = "python", request = "launch", program = file,
    pythonPath = vim.fn.exepath("python3"), console = "internalConsole",
  })
  assert(vim.wait(20000, function() return stopped and dap.session() and dap.session().stopped_thread_id ~= nil end, 100), "Debugpy did not stop at the breakpoint")
  print("PASS Python debugger reached breakpoint")
  dap.continue()
  assert(vim.wait(10000, function() return ended end, 100), "Debug session did not exit")
  print("PASS Python debugger continued and finished")
end
local ok, err = xpcall(smoke, debug.traceback)
if not ok then vim.api.nvim_err_writeln(err); vim.cmd("cquit 1") end
