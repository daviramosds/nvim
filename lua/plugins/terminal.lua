-- Terminal do snacks abre float no MEIO da tela (nao split de baixo).
-- Sem isso o default e position="bottom" quando nao passa comando (so toggle do shell).
-- Afeta <C-/> (LazyVim) e os <C-1>..<C-3> do keymaps.lua, que herdam esse config.
return {
  "folke/snacks.nvim",
  opts = {
    terminal = {
      win = {
        position = "float",
        width = 0.85,
        height = 0.85,
        border = "rounded",
      },
    },
  },
}
