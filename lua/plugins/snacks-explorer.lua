-- snacks.explorer com cara de VSCode:
--  * sidebar SEM a caixa de busca no topo (VSCode não tem filtro fixo);
--  * guias de indentação retas e contínuas (sem os conectores ├╴ └╴);
--  * cor da guia sutil vem de SnacksPickerTree (ajustada no tema min-dark).
-- Ícones de pasta abrem/fecham sozinhos (material-icon-theme via termicons).
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      icons = {
        tree = {
          vertical = "│ ", -- continuação do nível ancestral
          middle = "│ ", -- item no meio: guia reta, sem ├╴
          last = "│ ", -- último item: guia reta, sem └╴
        },
      },
      sources = {
        explorer = {
          -- layout tipo sidebar, mas sem a janela de input
          layout = {
            preview = false,
            layout = {
              backdrop = false,
              width = 40,
              min_width = 40,
              height = 0,
              position = "left",
              border = "none",
              box = "vertical",
              { win = "list", border = "none" },
            },
          },
        },
      },
    },
  },
}
