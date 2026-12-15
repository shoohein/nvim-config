return function()
  return vim.fs.root(0, ".git") or vim.fn.getcwd()
end
