return {
  -- Plugin Unreal Support
  {
    "goopey7/unreal-support.nvim",
    lazy = false, -- This plugin should load early to provide its features
    config = function()
      require("unreal-support").setup()
    end,
  },

  -- LSP clangd configuration for C++
  {
    "neovim/nvim-lspconfig",
    ft = { "cpp", "c", "h", "hpp" }, -- File types for C/C++
    opts = {
      servers = {
        clangd = {
          cmd = { "clangd", "--header-insertion=never", "--cross-file-rename=true" },
          -- Add any other clangd specific options here if needed
        },
      },
    },
  },

  -- Treesitter for C++
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "cpp", "c", "lua" }, -- Ensure C, C++, and Lua parsers are installed
      highlight = { enable = true },
    },
  },
}
