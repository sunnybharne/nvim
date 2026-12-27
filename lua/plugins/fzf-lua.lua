return {
  {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "FzfLua",
    keys = {
      -- Namespaced under <leader>F* to avoid colliding with Telescope's <leader>f* bindings
      -- File pickers
      { "<leader>Ff", "<cmd>FzfLua files<cr>", desc = "Find files (fzf)" },
      { "<leader>Fr", "<cmd>FzfLua oldfiles<cr>", desc = "Recent files (fzf)" },
      { "<leader>Fb", "<cmd>FzfLua buffers<cr>", desc = "Buffers (fzf)" },

      -- Search
      { "<leader>Fs", "<cmd>FzfLua live_grep<cr>", desc = "Live grep (fzf)" },
      { "<leader>Fw", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word under cursor (fzf)" },
      { "<leader>FW", "<cmd>FzfLua grep_cWORD<cr>", desc = "Grep WORD under cursor (fzf)" },
      { "<leader>Fv", "<cmd>FzfLua grep_visual<cr>", desc = "Grep visual selection (fzf)", mode = "v" },

      -- Git
      { "<leader>Fgc", "<cmd>FzfLua git_commits<cr>", desc = "Git commits (fzf)" },
      { "<leader>Fgb", "<cmd>FzfLua git_branches<cr>", desc = "Git branches (fzf)" },
      { "<leader>Fgs", "<cmd>FzfLua git_status<cr>", desc = "Git status (fzf)" },

      -- LSP
      { "<leader>Fld", "<cmd>FzfLua lsp_definitions<cr>", desc = "LSP definitions (fzf)" },
      { "<leader>Flr", "<cmd>FzfLua lsp_references<cr>", desc = "LSP references (fzf)" },
      { "<leader>Fli", "<cmd>FzfLua lsp_implementations<cr>", desc = "LSP implementations (fzf)" },
      { "<leader>Fls", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "LSP symbols (fzf)" },
      { "<leader>Flw", "<cmd>FzfLua lsp_workspace_symbols<cr>", desc = "LSP workspace symbols (fzf)" },
      { "<leader>Fla", "<cmd>FzfLua lsp_code_actions<cr>", desc = "LSP code actions (fzf)" },

      -- Misc
      { "<leader>Fh", "<cmd>FzfLua help_tags<cr>", desc = "Help tags (fzf)" },
      { "<leader>Fk", "<cmd>FzfLua keymaps<cr>", desc = "Keymaps (fzf)" },
      { "<leader>Fc", "<cmd>FzfLua commands<cr>", desc = "Commands (fzf)" },
      { "<leader>FC", "<cmd>FzfLua colorschemes<cr>", desc = "Colorschemes (fzf)" },
      { "<leader>F:", "<cmd>FzfLua command_history<cr>", desc = "Command history (fzf)" },
      { "<leader>F/", "<cmd>FzfLua search_history<cr>", desc = "Search history (fzf)" },
      { "<leader>Fm", "<cmd>FzfLua marks<cr>", desc = "Marks (fzf)" },
      { "<leader>Fj", "<cmd>FzfLua jumps<cr>", desc = "Jumps (fzf)" },

      -- Resume
      { "<leader>F.", "<cmd>FzfLua resume<cr>", desc = "Resume last picker (fzf)" },
    },
    opts = function()
      return {
        -- Use telescope-like configuration
        defaults = {
          -- file_icons = true,
          -- git_icons = true,
          color_icons = true,
        },
        winopts = {
          height = 0.85,
          width = 0.80,
          row = 0.35,
          col = 0.50,
          border = "rounded",
          preview = {
            default = "bat",
            border = "border",
            wrap = "nowrap",
            hidden = "nohidden",
            vertical = "down:45%",
            horizontal = "right:60%",
            layout = "flex",
            flip_columns = 120,
          },
        },
        fzf_opts = {
          ["--layout"] = "reverse",
          ["--info"] = "inline",
        },
      }
    end,
  },
}
