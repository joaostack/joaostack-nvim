-- Test the actual plugins using a throwaway repository and local diagnostics.
local function smoke()
  assert(require("nvconfig").base46.theme == "bearded-arc")
  assert(require("nvconfig").base46.transparency)
  require("lazy").load({ plugins = {
    "trouble.nvim", "todo-comments.nvim", "diffview.nvim", "flash.nvim", "nvim-surround", "undotree",
  } })
  local temp = vim.fn.tempname()
  vim.fn.mkdir(temp, "p")
  local function git(args)
    local cmd = { "git", "-C", temp }
    vim.list_extend(cmd, args)
    local result = vim.system(cmd, { text = true }):wait()
    assert(result.code == 0, result.stderr)
  end
  git({ "init", "--quiet" })
  vim.fn.writefile({ "# TODO: review", "value = 1" }, temp .. "/example.py")
  git({ "add", "example.py" })
  git({ "-c", "user.name=Test", "-c", "user.email=test@example.invalid", "commit", "--quiet", "-m", "fixture" })
  vim.fn.writefile({ "# TODO: review", "value = 2" }, temp .. "/example.py")
  vim.cmd("cd " .. vim.fn.fnameescape(temp))
  vim.cmd("edit example.py")
  local ns = vim.api.nvim_create_namespace("workflow-smoke")
  vim.diagnostic.set(ns, 0, { { lnum = 1, col = 0, message = "fixture warning", severity = vim.diagnostic.severity.WARN } })
  vim.cmd("Trouble diagnostics open")
  assert(vim.wait(4000, function() return require("trouble").is_open() end, 50), "Trouble panel did not open")
  vim.cmd("Trouble close")
  assert(vim.wait(3000, function() return require("todo-comments.config").loaded end, 50), "TODO setup did not complete")
  vim.cmd("TodoQuickFix")
  assert(vim.wait(4000, function() return #vim.fn.getqflist() > 0 end, 50), "No TODO matches found")
  vim.cmd("cclose")
  vim.cmd("DiffviewOpen")
  assert(vim.wait(4000, function() return require("diffview.lib").get_current_view() ~= nil end, 50), "Diffview did not open")
  vim.cmd("DiffviewClose")
  assert(type(require("flash").jump) == "function", "Flash unavailable")
  vim.cmd("enew")
  vim.api.nvim_buf_set_lines(0, 0, -1, false, { "hello" })
  vim.api.nvim_win_set_cursor(0, { 1, 0 })
  vim.cmd('normal ysiw"')
  assert(vim.api.nvim_get_current_line() == '"hello"', "Surround failed")
  vim.cmd("UndotreeToggle")
  assert(vim.wait(3000, function()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "undotree" then return true end
    end
    return false
  end, 50), "Undo tree did not open")
  vim.cmd("UndotreeToggle")
  for _, key in ipairs({ "<leader>cd", "<leader>cs", "<leader>st", "<leader>gd", "<leader>gh", "<leader>j", "<leader>uu", "<F5>", "<F9>", "<F10>", "<F11>", "<F12>" }) do
    assert(vim.fn.maparg(key, "n") ~= "", "Missing shortcut: " .. key)
  end
  print("PASS diagnostics, TODO search, real Git diff, surround, undo tree, Flash and workflow shortcuts")
end
local ok, err = xpcall(smoke, debug.traceback)
if not ok then vim.api.nvim_err_writeln(err); vim.cmd("cquit 1") end
