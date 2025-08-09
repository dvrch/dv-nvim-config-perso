vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text" },
  callback = function()
    vim.defer_fn(function()
      vim.cmd("syntax match MyNumber /\\d\\+/ ")
      vim.cmd("syntax match MyUppercase /[A-Z]/ ")
      vim.cmd("syntax match MyPunctuation /[.,;:!?]/  ")
      vim.cmd("highlight MyNumber guifg=Green ctermfg=Green")
      vim.cmd("highlight MyUppercase guifg=Red ctermfg=Red")
      vim.cmd("highlight MyPunctuation guifg=Blue ctermfg=Blue")
    end, 100)
  end,
})
