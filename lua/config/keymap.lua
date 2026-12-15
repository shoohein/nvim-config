vim.g.mapleader = " "
vim.keymap.set("i", "jj", "<Cmd>stopinsert<CR>", { desc = "Exit insert mode" })

vim.keymap.set("n", "<leader>ut", "<Cmd>TransparentToggle<CR>", { desc = "Toggle transparency" })

vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

vim.api.nvim_create_autocmd("TermOpen", {
  callback = function(args)
    -- Yazi needs consecutive j presses for navigation.
    if vim.bo[args.buf].filetype == "yazi" then
      return
    end

    local function map(key, action, desc)
      vim.keymap.set("t", key, "<C-\\><C-n>" .. action, { buffer = args.buf, desc = desc })
    end

    map("<C-h>", "<C-w>h", "Move to left window")
    map("<C-j>", "<C-w>j", "Move to lower window")
    map("<C-k>", "<C-w>k", "Move to upper window")
    map("<C-l>", "<C-w>l", "Move to right window")
    map("<Esc>", "", "Exit terminal mode")
    map("jj", "", "Exit terminal mode")
  end,
})
