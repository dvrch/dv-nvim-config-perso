
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text" },
  callback = function()
    vim.cmd("source ~/.config/nvim/after/syntax/" .. vim.bo.filetype .. ".vim")
  end,
})
