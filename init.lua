package.path = package.path .. ";" .. vim.fn.stdpath("config") .. "/lua/?.lua"
-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.env.PATH = vim.env.PATH .. ":/home/dv/.nvm/versions/node/v24.5.0/bin"
vim.opt.clipboard:append("unnamedplus")
require("config.spell")
require("custom_syntax")
