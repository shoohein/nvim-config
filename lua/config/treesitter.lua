local M = {}

local parsers = {
  "markdown",
  "markdown_inline",
  "go",
  "python",
  "c",
  "cpp",
  "bash",
  "lua",
}

function M.install()
  local ts = require("nvim-treesitter")
  assert(ts.install(parsers):wait(300000), "Failed to install Tree-sitter parsers")
  assert(ts.update():wait(300000), "Failed to update Tree-sitter parsers")
end

local function enable(args)
  local lang = vim.treesitter.language.get_lang(args.match)
  if not vim.list_contains(parsers, lang) or not vim.treesitter.language.add(lang) then
    return
  end

  vim.treesitter.start(args.buf, lang)
  if vim.treesitter.query.get(lang, "indents") then
    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

function M.setup()
  vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("treesitter", { clear = true }),
    callback = enable,
  })
end

return M
