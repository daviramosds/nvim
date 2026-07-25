-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- LazyVim usa 10 (popup translúcido). Com o bg escuro do min-dark isso deixa o
-- menu de completion quase invisível.
vim.opt.pumblend = 0

-- Numeração absoluta. LazyVim liga relativenumber por padrão.
vim.opt.number = true
vim.opt.relativenumber = false

-- Explorer padrao = neo-tree (troca o snacks explorer). Manda <leader>e/<leader>E,
-- <leader>fe/<leader>fE, <leader>ge, <leader>be pro neo-tree automaticamente.
vim.g.lazyvim_explorer = "neo-tree"
