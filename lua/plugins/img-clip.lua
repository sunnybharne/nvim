return {
  "HakonHarnes/img-clip.nvim",
  event = "VeryLazy",
  opts = {
    default = {
      dir_path = "assets/images",
      relative_to_current_file = true,
      use_absolute_path = false,
    },
  },
  keys = {
    { "<leader>ip", "<cmd>PasteImage<cr>", desc = "Paste image from clipboard" },
    { "<leader>im", "<cmd>PasteImage<cr>", desc = "Paste image from clipboard" },
  },
}
