-- Reload configuration
vim.keymap.set("n", "<Leader>rr", function()
  -- Clear and reload the options module to ensure clean state
  package.loaded["config.options"] = nil
  require("config.options")
  -- Reload the rest of the configuration
  vim.cmd("source ~/.config/nvim/init.lua")
  vim.notify("Configuration reloaded!", vim.log.levels.INFO)
end, { desc = "Reload configuration" })

-- Markdown preview keymaps
vim.keymap.set("n", "<Leader>mp", ":MarkdownPreview<CR>", { desc = "Start markdown preview" })
vim.keymap.set("n", "<Leader>ms", ":MarkdownPreviewStop<CR>", { desc = "Stop markdown preview" })
vim.keymap.set("n", "<Leader>mt", ":MarkdownPreviewToggle<CR>", { desc = "Toggle markdown preview" })

vim.api.nvim_set_keymap("v", "<", "<gv", { noremap = true }) -- Indent left and reselect
vim.api.nvim_set_keymap("v", ">", ">gv", { noremap = true }) -- Indent right and reselect

-- Enhanced Clipboard Operations
-- Copy to system clipboard explicitly
vim.keymap.set("v", "<Leader>y", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<Leader>y", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<Leader>Y", '"+Y', { desc = "Copy line to system clipboard" })

-- Paste from system clipboard
vim.keymap.set("n", "<Leader>p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set("n", "<Leader>P", '"+P', { desc = "Paste before from system clipboard" })

-- Copy entire file to clipboard
vim.keymap.set("n", "<Leader>ca", ":%y+<CR>", { desc = "Copy entire file to clipboard" })

-- Paste in insert mode from system clipboard
vim.keymap.set("i", "<C-v>", '<Esc>"+pa', { desc = "Paste from system clipboard in insert mode" })

-- Window navigation is handled by vim-tmux-navigator plugin
-- See lua/plugins/tmux-navigator.lua for configuration

-- Window splitting keymaps
vim.keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>wh", "<C-w>s", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>we", "<C-w>=", { desc = "Make splits equal size" })
vim.keymap.set("n", "<leader>wx", "<cmd>close<CR>", { desc = "Close current split" })

-- Window resizing
vim.keymap.set("n", "<leader>w>", "<C-w>5>", { desc = "Increase width" })
vim.keymap.set("n", "<leader>w<", "<C-w>5<", { desc = "Decrease width" })
vim.keymap.set("n", "<leader>w+", "<C-w>5+", { desc = "Increase height" })
vim.keymap.set("n", "<leader>w-", "<C-w>5-", { desc = "Decrease height" })

-- Smart quit keybindings (handles NvimTree)
vim.keymap.set("n", "<Leader>q", function()
  pcall(function()
    local api = require("nvim-tree.api")
    if api.tree.is_visible() then
      api.tree.close()
    end
  end)
  vim.cmd("q")
end, { desc = "Smart quit (closes NvimTree)" })

vim.keymap.set("n", "<Leader>Q", function()
  pcall(function()
    require("nvim-tree.api").tree.close()
  end)
  vim.cmd("qa!")
end, { desc = "Force quit everything" })

-- Reserve <Leader>e for NvimTree (set in plugin config)

-- Project management keymaps (using <Leader>pr to avoid conflict with paste commands)
vim.keymap.set("n", "<Leader>pr", ":Telescope projects<CR>", { desc = "Open project picker" })
vim.keymap.set("n", "<Leader>pR", ":ProjectRoot<CR>", { desc = "Change to project root" })
-- Removed <Leader>f mapping - conflicts with telescope <leader>ff, <leader>fg, etc.
-- Telescope keymaps are defined in telescope.lua plugin config

-- Git helper: stage all, amend last commit, and push sequentially with error checks
vim.keymap.set("n", "<leader>ga", function()
  local function notify_err(step, res)
    local msg = (res.stderr and res.stderr ~= "" and res.stderr)
      or (res.stdout and res.stdout ~= "" and res.stdout)
      or ("exit code " .. tostring(res.code))
    vim.schedule(function()
      vim.notify(string.format("%s failed: %s", step, vim.trim(msg)), vim.log.levels.ERROR)
    end)
  end

  vim.system({ "git", "add", "." }, { text = true }, function(add_res)
    if add_res.code ~= 0 then
      notify_err("git add", add_res)
      return
    end
    vim.system({ "git", "commit", "--amend", "--no-edit" }, { text = true }, function(commit_res)
      if commit_res.code ~= 0 then
        notify_err("git commit --amend", commit_res)
        return
      end
      vim.system({ "git", "push" }, { text = true }, function(push_res)
        if push_res.code ~= 0 then
          notify_err("git push", push_res)
          return
        end
        vim.schedule(function()
          vim.notify("Staged, amended last commit, and pushed!", vim.log.levels.INFO)
        end)
      end)
    end)
  end)
end, { desc = "Stage all + Amend last commit + Push" })
