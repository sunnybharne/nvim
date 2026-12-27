return {
  {
    "tiagovla/scope.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    config = function()
      require("scope").setup({})

      -- Load scope extension for Telescope
      require("telescope").load_extension("scope")
    end,
    keys = {
      {
        "<leader>bs",
        "<cmd>Telescope scope buffers<cr>",
        desc = "Scope buffers (all tabs)",
      },
      {
        "<leader>bm",
        function()
          local tab_nr = vim.fn.input("Move buffer to tab: ")
          if tab_nr == "" then
            return
          end
          local n = tonumber(tab_nr)
          if n and n >= 1 and math.floor(n) == n then
            vim.cmd.ScopeMoveBuf(tostring(n))
          else
            vim.notify("Invalid tab number: " .. tab_nr, vim.log.levels.WARN)
          end
        end,
        desc = "Move buffer to tab",
      },
    },
  },
}
