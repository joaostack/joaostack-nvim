# joaostack-nvim

NvChad v2.5 with a VS Code-inspired IDE workflow and Neon Haze Noir interface accents.
The existing **bearded-arc** Base46 theme and transparency are intentionally
preserved. The UI palette complements the Blade Runner-inspired desktop;
no new colorscheme replaces the base.

## Install

Requires Neovim 0.12+ (tested on 0.13), Git, ripgrep, a C compiler, tree-sitter CLI,
curl, tar/unzip, Node/npm, Go, Python and the toolchains for the languages you use.
A Nerd Font is recommended, especially JetBrainsMono Nerd Font.

On Fedora, install missing dependencies with DNF (package names may vary):

```bash
sudo dnf install neovim git ripgrep gcc gcc-c++ make tree-sitter-cli curl tar unzip nodejs npm golang python3
```

Back up a pre-existing configuration before cloning a fresh copy.

```bash
git clone https://github.com/joaostack/joaostack-nvim ~/.config/nvim
nvim
```

In Neovim:

```vim
:Lazy install
:MasonInstallAll
:TSInstallAll
```

Mason-LSPConfig automatically installs missing LSP servers; MasonInstallAll
installs missing formatters and the Python debugger (debugpy) as well. Use :Mason to inspect progress. The
Treesitter parser list is curated rather than downloading every language.
Use :TSUpdate when upgrading Treesitter. Plugin revisions are pinned by
lazy-lock.json; use :Lazy restore to restore those revisions.

Existing C# support is retained through easy-dotnet.nvim. The .NET SDK is
required for C# project tooling. Rust and Go tooling may require their
respective compilers and SDKs. No credentials or personal paths are stored.

## Keymaps

| Key | Action |
| --- | --- |
| Ctrl+S | Save (normal, insert, visual) |
| Ctrl+B | Toggle explorer |
| Ctrl+P | Quick open file |
| Ctrl+Shift+F / Space f w | Search all project files |
| Ctrl+backtick / Space t t | Toggle integrated terminal |
| Ctrl+H/J/K/L | Navigate editor splits (normal mode) |
| gd | Go to definition |
| gr | References |
| K | Hover documentation |
| F2 / Space r n | Rename symbol |
| Ctrl+. / Space c a | Code actions |
| Alt+Shift+F / Space c f | Format document or selection |
| Ctrl+Space (insert) | Manually open suggestions |
| Enter (insert) | Confirm selected completion; otherwise newline |
| Tab / Shift+Tab (insert) | Navigate suggestions and snippet fields |
| Ctrl+B / Ctrl+F (insert) | Scroll completion documentation |
| Ctrl+E (insert) | Abort suggestions |
| Tab / Shift+Tab (normal) | Next / previous editor tab |
| Ctrl+Tab / Ctrl+Shift+Tab | Next / previous editor tab (if supported) |
| Space x | Close buffer (does not force unsaved changes) |
| Space u r | Toggle relative line numbers |
| Esc Esc (terminal) | Leave terminal insert mode |
| Space c d / Space c s | Diagnostics panel / document symbols (Trouble) |
| Space s t / ]t / [t | Search TODOs / next / previous TODO |
| Space g d / Space g h / Space g q | Review Git diff / file history / close diff |
| Space j | Flash jump to text |
| ysiw" / ds" / cs"' | Surround word / remove quotes / change quotes |
| Space u u | Visual undo history |
| F5 / F9 | Start or continue debugger / toggle breakpoint |
| F10 / F11 / F12 | Step over / step into / step out |
| Space d u / Space d t | Debug UI / stop debugger |

Space is the leader key. Some terminal emulators encode Ctrl+Shift+F,
Ctrl+backtick, Ctrl+. and Alt+Shift+F indistinguishably from other keys.
The documented leader alternatives are reliable. Ctrl+J stays available
for split navigation; there is no conflicting terminal toggle.

## Config layout

```text
init.lua                       NvChad and lazy.nvim bootstrap
lua/
  chadrc.lua                   Base46 theme and transparency (preserved)
  options.lua                  Editor preferences
  mappings.lua                 VS Code-inspired keymaps
  autocmds.lua                 Complementary UI and Treesitter commands
  configs/
    completion.lua             cmp + LuaSnip + friendly-snippets
    lspconfig.lua              Mason / LSP / diagnostics
    conform.lua                Formatting with LSP fallback
    treesitter.lua             Curated parser list
    palette.lua                Noir UI highlights; no colorscheme swap
    debug.lua                  Python debug adapter and debug panes
    lazy.lua                   Lazy settings
  plugins/
    init.lua                   Personal integrations
    completion.lua             Completion plugin specs
    lsp.lua                    LSP / Mason / formatting specs
    editor.lua                 Explorer, fuzzy finder, tabs, statusline, parsers
    workflow.lua               Trouble, TODO, Diffview, Flash, surround, undotree
    debug.lua                  DAP, debug UI and Python support
tests/smoke.lua                Headless IDE smoke checks
tests/workflow.lua             Workflow integration checks
tests/debug.lua                Real local Python debugger check
```

## Extra productivity and debugging

The workflow tools load on demand, with no colorscheme change. Use Trouble
for diagnostic navigation, TodoTelescope to search project TODOs, Diffview
to examine Git changes without staging, Flash for fast movement, surround
for editing delimiter pairs and undotree for persistent edit history.

For Python debugging, run `:MasonInstallAll` (or `:MasonInstall debugpy`).
Open a Python file, set a breakpoint with F9 and press F5 to run it. The
debug panes show scopes, watches, stack frames and output. Use Space d t
to stop. Debugpy runs in Mason's separate environment; it does not install
packages into the system Python. Other languages need their own adapters.

## Verify

After plugins and tools are installed, run:

```bash
cd ~/.config/nvim
nvim --headless --cmd 'lua vim.g.neon_haze_test = true' '+luafile tests/smoke.lua' '+qa!'
nvim --headless --cmd 'lua vim.g.neon_haze_test = true' '+luafile tests/workflow.lua' '+qa!'
nvim --headless --cmd 'lua vim.g.neon_haze_test = true' '+luafile tests/debug.lua' '+qa!'
```

The smoke test verifies theme preservation, cmp sources, keymaps,
the explorer, Telescope, lualine, bufferline, Treesitter Python parsing,
and real Pyright, TypeScript and JSON language-server connections to temporary projects.
It does not assert visual rendering in a specific terminal.

## Credits

- [NvChad](https://github.com/NvChad/NvChad) and its starter configuration.
- [LazyVim starter](https://github.com/LazyVim/starter).
- IDE-oriented configuration and original Neon Haze UI accents by @joaostack
  and Jarvis (OpenAI).
