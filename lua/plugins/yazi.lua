local root = require("config.root")

return {
  "mikavilpas/yazi.nvim",
  version = "*",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    {
      "<leader>fy",
      function()
        require("yazi").yazi(nil, root())
      end,
      desc = "Browse repository with Yazi",
    },
  },
  opts = {},
}
