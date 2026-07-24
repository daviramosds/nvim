-- Explorer com "Compact Middle Packages" (estilo IntelliJ) para projetos Java:
-- org/vaas/seilaoq/crud vira uma linha só. snacks.explorer e neo-tree não suportam isso.
return {
  {
    "nvim-tree/nvim-tree.lua",
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Explorer (nvim-tree)" },
      { "<leader>E", "<cmd>NvimTreeFindFileToggle<cr>", desc = "Explorer (reveal file)" },
    },
    opts = {
      renderer = {
        group_empty = true, -- diretório com um único filho colapsa na mesma linha
      },
      view = { width = 40 },
    },
  },

  -- solta só <leader>e / <leader>E do snacks explorer; resto dos keymaps do snacks fica
  {
    "folke/snacks.nvim",
    keys = function(_, keys)
      return vim.tbl_filter(function(k)
        return k[1] ~= "<leader>e" and k[1] ~= "<leader>E"
      end, keys)
    end,
  },
}
