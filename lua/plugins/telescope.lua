local root = require("config.root")

return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    {
      "<leader>ff",
      function()
        require("telescope.builtin").find_files({ cwd = root(), hidden = true })
      end,
      desc = "Find repository files",
    },
    {
      "<leader>fg",
      function()
        require("telescope.builtin").live_grep({ cwd = root(), additional_args = { "--hidden", "--glob=!.git" } })
      end,
      desc = "Search repository text",
    },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help Tags" },
    { "<leader>gg", "<cmd>Telescope git_status<cr>", desc = "Git Status Files" },
  },
  opts = {
    defaults = {
      file_ignore_patterns = { "^%.git/" },
      mappings = {
        i = {
          ["<C-j>"] = "move_selection_next",
          ["<C-k>"] = "move_selection_previous",
        },
      },
    },
  },
}
