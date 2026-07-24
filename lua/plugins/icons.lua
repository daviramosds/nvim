-- Ícones estilo VSCode (material-icon-theme) via termicons, EM TODO LUGAR.
-- Problema que isto resolve: o snacks explorer/picker usa mini.icons, e o
-- nvim-tree usa nvim-web-devicons. termicons só sobrescreve nvim-web-devicons.
-- Solução: desligar mini.icons por completo -> snacks, nvim-tree, bufferline,
-- statusline etc. passam todos a usar nvim-web-devicons -> termicons.
-- (A fonte termicons precisa estar mapeada no terminal: kitty symbol_map /
--  fontconfig no GNOME.)
return {
  -- desliga o mini.icons do LazyVim (e o mock que ele instala)
  { "nvim-mini/mini.icons", enabled = false },

  -- provider real de ícones
  { "nvim-tree/nvim-web-devicons", lazy = false },

  -- termicons: troca os glyphs pelos ícones do material-icon-theme do VSCode
  {
    "mskelton/termicons.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    build = false,
    config = function()
      require("termicons").setup()
    end,
  },
}
