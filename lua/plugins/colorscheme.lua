return {
  -- Ajoute le plugin gruvbox
  { "ellisonleao/gruvbox.nvim" },

  -- Configure LazyVim pour utiliser gruvbox par défaut
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },
}