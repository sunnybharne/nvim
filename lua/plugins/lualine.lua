return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    event = "VeryLazy",
    config = function()
      local lualine = require("lualine")

      lualine.setup({
        options = {
          icons_enabled = true,
          theme = "auto",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
          disabled_filetypes = {
            statusline = {},
            winbar = {},
          },
          ignore_focus = {},
          always_divide_middle = true,
          globalstatus = false,
          refresh = {
            statusline = 1000,
            tabline = 1000,
            winbar = 1000,
          },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { "filename" },
          lualine_x = { "encoding", "fileformat", { "filetype", colored = false } },
          lualine_y = { "progress" },
          lualine_z = { 
            function()
              local current_tab = vim.fn.tabpagenr()
              local total_tabs = vim.fn.tabpagenr("$")
              if total_tabs > 1 then
                return string.format("Tab %d/%d", current_tab, total_tabs)
              end
              return ""
            end,
            "location" 
          },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { "filename" },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },
        tabline = {},
        winbar = {},
        inactive_winbar = {},
        -- Remove unsupported extensions to avoid :LualineNotices warnings
        extensions = { "nvim-tree", "lazy" },
      })
    end,
  },
}
