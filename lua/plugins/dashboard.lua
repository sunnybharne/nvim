return {
  "goolord/alpha-nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  lazy = false,
  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    local logo = {
      "███╗   ██╗██╗   ██╗██╗███╗   ███╗",
      "████╗  ██║██║   ██║██║████╗ ████║",
      "██╔██╗ ██║██║   ██║██║██╔████╔██║",
      "██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
      "██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║",
      "╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
      "",
      "        C O D E  |  R E C O R D  |  S H I P",
    }

    local function styled_button(shortcut, label, command)
      local button = dashboard.button(shortcut, label, command)
      button.opts.hl = "AlphaButtons"
      button.opts.hl_shortcut = "AlphaShortcut"
      return button
    end

    local function footer()
      local lazy_ok, lazy = pcall(require, "lazy")
      local stats = lazy_ok and lazy.stats() or { count = 0, startuptime = 0 }
      local version = vim.version()

      return string.format(
        "NVIM v%d.%d.%d  |  %d plugins  |  %s",
        version.major,
        version.minor,
        version.patch,
        stats.count or 0,
        os.date("%A, %b %d")
      )
    end

    dashboard.section.header.val = logo
    dashboard.section.header.opts.hl = "AlphaHeader"

    dashboard.section.buttons.val = {
      styled_button("f", "  Find file", "<cmd>FzfLua files<CR>"),
      styled_button("r", "  Recent files", "<cmd>FzfLua oldfiles<CR>"),
      styled_button("s", "  Search text", "<cmd>FzfLua live_grep<CR>"),
      styled_button("p", "  Projects", "<cmd>Telescope projects<CR>"),
      styled_button("g", "  Git studio", "<cmd>LazyGit<CR>"),
      styled_button("c", "  Edit config", "<cmd>edit ~/.config/nvim/init.lua<CR>"),
      styled_button("l", "󰒲  Plugin manager", "<cmd>Lazy<CR>"),
      styled_button("q", "󰅚  Quit", "<cmd>qa<CR>"),
    }
    dashboard.section.buttons.opts.spacing = 0

    dashboard.section.footer.val = footer()
    dashboard.section.footer.opts.hl = "AlphaFooter"

    dashboard.config.layout = {
      { type = "padding", val = 2 },
      dashboard.section.header,
      { type = "padding", val = 1 },
      dashboard.section.buttons,
      { type = "padding", val = 1 },
      dashboard.section.footer,
    }
    dashboard.config.opts.margin = 5

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "alpha",
      callback = function()
        vim.opt_local.cursorline = false
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
        vim.opt_local.signcolumn = "no"
      end,
    })

    alpha.setup(dashboard.config)
  end,
}
