local M = {}
local title = " 󰆍  Terminal "

M.opts = {
  direction = "float",
  start_in_insert = true,
  persist_mode = false,
  persist_size = false,
  size = function(term)
    if term.direction == "vertical" then
      return math.floor(vim.o.columns * 0.4)
    end
    return math.floor(vim.o.lines * 0.4)
  end,
  shade_terminals = false,
  highlights = {
    Normal = { guibg = "#181818" },
    NormalFloat = { guibg = "#181818" },
    FloatBorder = { guifg = "#007ACC", guibg = "#181818" },
    WinBar = { guifg = "#9CDCFE", guibg = "#181818" },
  },
  -- TermOpen runs only once, but each layout creates a new window.
  on_open = function(term)
    if term:is_split() then
      vim.wo[term.window].winbar = title .. "%=" .. vim.fn.fnamemodify(vim.o.shell, ":t") .. " "
    end
  end,
  float_opts = {
    border = "rounded",
    title_pos = "center",
    width = function() return math.floor(vim.o.columns * 0.85) end,
    height = function() return math.floor(vim.o.lines * 0.75) end,
  },
}

function M.toggle(direction)
  local toggleterm = require("toggleterm")
  local term = require("toggleterm.terminal").get(1)
  -- ToggleTerm ignores direction when closing an open terminal.
  -- Hide it first, then reopen the same terminal in the new layout.
  if direction and term and term:is_open() and term.direction ~= direction then
    toggleterm.toggle(1)
  end
  toggleterm.toggle(1, nil, nil, direction, title)
end

return M
