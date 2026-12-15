return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<leader>tt", function() require("config.toggleterm").toggle() end, desc = "Toggle terminal" },
    { "<leader>th", function() require("config.toggleterm").toggle("horizontal") end, desc = "Terminal below" },
    { "<leader>tv", function() require("config.toggleterm").toggle("vertical") end, desc = "Terminal on the right" },
    { "<leader>tf", function() require("config.toggleterm").toggle("float") end, desc = "Floating terminal" },
  },
  opts = function()
    return require("config.toggleterm").opts
  end,
}
