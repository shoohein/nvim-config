vim.opt.number = true
vim.opt.termguicolors = true
vim.opt.updatetime = 300
vim.opt.clipboard = "unnamedplus"

-- Reserve a row below the statusline only while typing a command or search.
vim.opt.cmdheight = 0
vim.api.nvim_create_autocmd({ "CmdlineEnter", "CmdlineLeave" }, {
  callback = function(args)
    if vim.v.event.cmdlevel == 1 then
      vim.o.cmdheight = args.event == "CmdlineEnter" and 1 or 0
    end
  end,
})

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

vim.g.python_indent = {
  open_paren = "shiftwidth()",
  closed_paren_align_last_line = false,
}
