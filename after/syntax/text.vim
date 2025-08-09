" ~/.config/nvim/after/syntax/text.vim

syntax match MyNumber /\d\+/
syntax match MyUppercase /[A-Z]/
syntax match MyPunctuation /[.,;:!?]/

highlight MyNumber guifg=Green ctermfg=Green
highlight MyUppercase guifg=Red ctermfg=Red
highlight MyPunctuation guifg=Blue ctermfg=Blue