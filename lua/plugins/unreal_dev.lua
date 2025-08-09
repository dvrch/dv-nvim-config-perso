return {
  -- LSP et clangd pour C++
  {
    "neovim/nvim-lspconfig",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      require("lspconfig").clangd.setup {
        cmd = { "clangd", "--header-insertion=never", "--cross-file-rename" },
        capabilities = capabilities,
      }
    end,
  },

  -- Treesitter pour C++
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = { "cpp", "lua", "cmake", "markdown", "markdown_inline" },
        highlight = { enable = true },
        indent = { enable = true },
      }
    end,
  },

  -- Autocomplétion
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
    },
    config = function()
      local cmp = require("cmp")
      cmp.setup {
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm { select = true },
          ["<Tab>"] = cmp.mapping.select_next_item(),
          ["<S-Tab>"] = cmp.mapping.select_prev_item(),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      }
    end,
  },

  -- Intégration Unreal
  {
    "goopey7/unreal-support.nvim",
    config = function()
      require("unreal-support").setup({
        -- Répertoire racine de ton UE (facultatif si autodétecté)
        unreal_engine_path = "/home/dv/Bureau/Linux_Unreal_Engine_5.6.0",
      })
    end,
  },
}