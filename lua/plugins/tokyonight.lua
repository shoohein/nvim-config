return {
  "folke/tokyonight.nvim",
  lazy = true,
  opts = {
    style = "night",
    on_highlights = function(hl, _)
      hl.WinSeparator = { fg = "#9aa5ce" }
    end,
  },
}
