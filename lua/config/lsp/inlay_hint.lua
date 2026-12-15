local M = {}

function M.toggle()
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients({ bufnr = bufnr })
  if #clients == 0 then
    vim.notify("Inlay Hints: no LSP attached to this buffer", vim.log.levels.WARN)
    return
  end

  for _, client in ipairs(clients) do
    if client:supports_method("textDocument/inlayHint", bufnr) then
      local filter = { bufnr = bufnr }
      local enabled = not vim.lsp.inlay_hint.is_enabled(filter)
      vim.lsp.inlay_hint.enable(enabled, filter)
      vim.notify("Inlay Hints: " .. (enabled and "ON" or "OFF"))
      return
    end
  end

  local names = vim.tbl_map(function(client) return client.name end, clients)
  vim.notify("Inlay Hints: not supported by " .. table.concat(names, ", "), vim.log.levels.WARN)
end

return M
