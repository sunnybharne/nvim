# Repository Instructions

This is a public Neovim configuration repository (`lazy.nvim`-based) with companion dotfiles and an installer script.

## Structure
- `init.lua`: Entrypoint loading options, colorscheme, keymaps, and `lazy.nvim`.
- `lua/config/`: Core options, keymaps, and plugin manager bootstrap.
- `lua/plugins/`: Individual `lazy.nvim` plugin specifications.
- `lua/snippets/`: Custom LuaSnip snippet definitions (never commit personal emails, internal org/resource names, or secrets).
- `dotfiles/`: Shared terminal/tmux dotfiles (`.tmux.conf`, `.ghostty`).
- `install.sh`: macOS bootstrap script (keep remote scripts commit-pinned and checksum-verified).
- `servers.json`: MCP server template (use `$HOME`/placeholder paths and pinned package versions).

## Guidelines
- Keep plugin specs minimal and avoid overlapping `<leader>` keymaps across plugins.
- Guard optional extensions and external calls with `pcall` or explicit exit-code checks.
- Validate Lua syntax (`luajit -bl <file> /dev/null` or `nvim --headless`), shell scripts (`bash -n install.sh`), and JSON (`python3 -m json.tool servers.json`) before committing.
