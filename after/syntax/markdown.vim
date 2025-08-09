" ~/.config/nvim/after/syntax/markdown.vim

" Chiffres en vert
syntax match MyNumber /\d\+/

" Majuscules en rouge
syntax match MyUppercase /[A-Z]/

" Ponctuation en bleu (ex : , . ; : ! ? etc)
syntax match MyPunctuation /[.,;:!?]/

" Définir couleurs (ces couleurs fonctionnent bien dans un terminal)
highlight MyNumber guifg=Green ctermfg=Green
highlight MyUppercase guifg=Red ctermfg=Red
highlight MyPunctuation guifg=Blue ctermfg=Blue